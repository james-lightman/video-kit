// Builds video/index.html from video/scenes.tpl, video/settings.json and the voice's word times.
// Run with:  npm run build      (npm run render does this for you)
import { readFileSync, writeFileSync, mkdirSync, copyFileSync, existsSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join } from 'node:path';

export const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const V = join(ROOT, 'video');

function stop(msg) { console.error('\n  ✗ ' + msg + '\n'); process.exit(1); }
const norm = w => w.toLowerCase().replace(/[\u2018\u2019]/g, "'").replace(/[^a-z0-9']/g, '');
const esc = s => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');

// How long the voice recording is, read from the WAV file itself.
function wavSeconds(path) {
  const b = readFileSync(path);
  if (b.toString('ascii', 0, 4) !== 'RIFF' || b.toString('ascii', 8, 12) !== 'WAVE') stop('video/voice.wav is not a WAV file.');
  let p = 12, byteRate = 0;
  while (p + 8 <= b.length) {
    const id = b.toString('ascii', p, p + 4), size = b.readUInt32LE(p + 4);
    if (id === 'fmt ') byteRate = b.readUInt32LE(p + 16);
    if (id === 'data') return Math.min(size, b.length - p - 8) / byteRate;
    p += 8 + size + (size % 2);
  }
  stop('Could not read the length of video/voice.wav.');
}

export function build() {
  for (const f of ['scenes.tpl', 'settings.json', 'words.json', 'voice.wav'])
    if (!existsSync(join(V, f))) stop(`video/${f} is missing.`);

  let settings;
  try { settings = JSON.parse(readFileSync(join(V, 'settings.json'), 'utf8')); }
  catch (e) { stop('video/settings.json has a typing mistake in it: ' + e.message); }
  const headline = String(settings.headline ?? '').trim();
  const accent = String(settings.accent ?? '').trim();
  if (!headline) stop('settings.json needs a "headline".');
  if (!/^(#[0-9a-fA-F]{3}|#[0-9a-fA-F]{6}|[a-zA-Z]+)$/.test(accent))
    stop(`settings.json: "${accent}" is not a colour. Use a name like "gold" or a code like "#ff4534".`);

  // words.json is a list of [start seconds, end seconds, "word"]
  const words = JSON.parse(readFileSync(join(V, 'words.json'), 'utf8')).map(([s, e, w]) => [s, e, norm(w)]).filter(w => w[2]);
  const toks = words.map(w => w[2]);
  const said = phrase => {
    const [text, nth] = phrase.split('|');
    const p = text.trim().split(/\s+/).map(norm).filter(Boolean);
    const n = nth ? parseInt(nth, 10) : 1;
    if (!(n >= 1 && n <= p.length)) stop(`{{${phrase}}}: the phrase has ${p.length} words, so |${nth} does not exist.`);
    for (let i = 0; i + p.length <= toks.length; i++)
      if (p.every((w, j) => toks[i + j] === w)) return words[i + n - 1][0];
    stop(`The scenes use {{${phrase}}}, but the voice never says "${text.trim()}".\n    Check the spelling against video/script.txt, or record that line.`);
  };

  const dur = Math.round((Math.max(wavSeconds(join(V, 'voice.wav')), words.at(-1)[1]) + 0.6) * 100) / 100;
  let tpl = readFileSync(join(V, 'scenes.tpl'), 'utf8');
  tpl = tpl.replace(/<!--[\s\S]*?-->/g, m => (m.includes('{{') ? '' : m));   // the notes at the top are not scenes
  tpl = tpl.replaceAll('{{DUR}}', String(dur)).replaceAll('{{HEADLINE}}', esc(headline))
           .replaceAll('{{ACCENT}}', accent).replaceAll('{{CREDIT}}', esc(settings.credit ?? ''));
  let cues = 0;
  tpl = tpl.replace(/\{\{([^}]+)\}\}/g, (_, phrase) => { cues++; return String(said(phrase)); });
  writeFileSync(join(V, 'index.html'), tpl);

  // the animation library and the fonts come from the packages npm installed
  const nm = join(ROOT, 'node_modules');
  const copies = [
    ['gsap/dist/gsap.min.js', 'lib/gsap.min.js'],
    ['@fontsource/instrument-serif/files/instrument-serif-latin-400-normal.woff2', 'lib/fonts/display.woff2'],
    ['@fontsource/instrument-serif/files/instrument-serif-latin-400-italic.woff2', 'lib/fonts/display-italic.woff2'],
    ['@fontsource-variable/geist/files/geist-latin-wght-normal.woff2', 'lib/fonts/text.woff2'],
    ['@fontsource/caveat/files/caveat-latin-700-normal.woff2', 'lib/fonts/hand.woff2'],
  ];
  mkdirSync(join(V, 'lib', 'fonts'), { recursive: true });
  for (const [from, to] of copies) {
    if (!existsSync(join(nm, from))) stop('The kit\'s packages are not installed yet. Run:  npm install');
    copyFileSync(join(nm, from), join(V, to));
  }
  return { dur, cues, words: words.length, headline, accent };
}

if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) {
  const r = build();
  console.log(`  ✓ Built video/index.html: ${r.dur} seconds, ${r.cues} cues timed from ${r.words} spoken words.`);
  console.log(`    Headline: "${r.headline}"   Accent colour: ${r.accent}`);
}
