// Renders the sample video:  npm run render      (npm run draft = quicker, for a slow computer)
//   1. checks the computer   2. builds the page from the scenes and the voice
//   3. films the page, frame by frame   4. adds the voice and the music   ->  out/sample.mp4
import { spawnSync } from 'node:child_process';
import { mkdirSync, readFileSync, existsSync, rmSync, statSync } from 'node:fs';
import { join } from 'node:path';
import { check } from './check.mjs';
import { build, ROOT } from './build.mjs';

const draft = process.argv.includes('--draft');
const V = join(ROOT, 'video'), OUT = join(ROOT, 'out');
const stop = msg => { console.error('\n  ✗ ' + msg + '\n'); process.exit(1); };
const t0 = Date.now();

if (!check({ quiet: true })) { check(); process.exit(1); }

const b = build();
console.log(`\n  1/3  Built the page: ${b.dur} seconds, headline "${b.headline}", accent ${b.accent}`);

mkdirSync(OUT, { recursive: true });
const silent = join(OUT, 'picture-only.mp4');
const final = join(OUT, draft ? 'sample-draft.mp4' : 'sample.mp4');
const hfPkg = join(ROOT, 'node_modules', 'hyperframes');
const hfBin = join(hfPkg, JSON.parse(readFileSync(join(hfPkg, 'package.json'), 'utf8')).bin.hyperframes);

console.log(`  2/3  Filming the page at ${draft ? 30 : 60} frames a second. This is the slow part: a minute or two.`);
const r = spawnSync(process.execPath, [hfBin, 'render', '--resolution', 'landscape', '--fps', draft ? '30' : '60',
  ...(draft ? ['--quality', 'draft'] : []), '-o', silent], {
  cwd: V, stdio: ['ignore', 'pipe', 'pipe'], encoding: 'utf8', maxBuffer: 64 * 1024 * 1024,
  env: { ...process.env, HF_CAPTURE_PARALLEL_STREAM: 'true' },
});
if (r.status !== 0 || !existsSync(silent)) {
  console.error((r.stdout + '\n' + r.stderr).trim().split('\n').slice(-25).join('\n'));
  stop('The renderer stopped. Show Claude the lines above and say: "Work out the cause before you change anything."');
}

console.log('  3/3  Adding the voice and the music');
const music = join(V, 'assets', 'music.wav');
const args = ['-v', 'error', '-y', '-i', silent, '-i', join(V, 'voice.wav')];
const LOUD = 'loudnorm=I=-14:TP=-1.5:LRA=11[a]';   // the loudness YouTube plays at
let filter = '[1:a]apad,' + LOUD;
if (existsSync(music)) { args.push('-i', music); filter = '[1:a]apad[v];[2:a]volume=0.10[m];[v][m]amix=inputs=2:duration=first:normalize=0,' + LOUD; }
args.push('-filter_complex', filter,
  '-map', '0:v', '-map', '[a]', '-c:v', 'copy', '-c:a', 'aac', '-b:a', '192k', '-ar', '48000', '-t', String(b.dur), '-movflags', '+faststart', final);
const m = spawnSync('ffmpeg', args, { encoding: 'utf8' });
if (m.status !== 0 || !existsSync(final)) { console.error(m.stderr); stop('ffmpeg could not add the sound.'); }
rmSync(silent, { force: true });

const mb = (statSync(final).size / 1048576).toFixed(1);
console.log(`\n  ✓ Done in ${Math.round((Date.now() - t0) / 1000)} seconds:  ${final}  (${mb} MB)\n`);
