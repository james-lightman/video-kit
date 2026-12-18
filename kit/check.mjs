// Checks this computer has the three things the kit needs. Run with:  npm run check
// It only looks. It never installs or changes anything.
import { spawnSync } from 'node:child_process';
import { existsSync, readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join } from 'node:path';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const NEED_NODE = [22, 19, 0];

function nodeOk() {
  const v = process.versions.node.split('.').map(Number);
  for (let i = 0; i < 3; i++) { if (v[i] > NEED_NODE[i]) return true; if (v[i] < NEED_NODE[i]) return false; }
  return true;
}
function ffmpegVersion() {
  let version = '';
  for (const tool of ['ffmpeg', 'ffprobe']) {
    const r = spawnSync(tool, ['-version'], { encoding: 'utf8' });
    if (r.error || r.status !== 0) return { ok: false, missing: tool };
    if (tool === 'ffmpeg') version = (r.stdout.split('\n')[0] || '').replace(/^ffmpeg version\s+/, '').split(' ')[0];
  }
  return { ok: true, version };
}
function packages() {
  const need = ['hyperframes', 'gsap', '@fontsource/instrument-serif', '@fontsource-variable/geist', '@fontsource/caveat'];
  const missing = need.filter(p => !existsSync(join(ROOT, 'node_modules', p, 'package.json')));
  if (missing.length) return { ok: false, missing };
  return { ok: true, version: JSON.parse(readFileSync(join(ROOT, 'node_modules', 'hyperframes', 'package.json'), 'utf8')).version };
}

export function check({ quiet = false } = {}) {
  const say = quiet ? () => {} : s => console.log(s);
  let passed = 0;
  say('\n  Checking this computer for the video kit\n');

  if (nodeOk()) { passed++; say(`  ✓ Node.js ${process.versions.node}`); }
  else say(`  ✗ Node.js ${process.versions.node} is too old. The kit needs ${NEED_NODE.join('.')} or newer.\n      Ask Claude: "Update Node.js to the current LTS version."`);

  const f = ffmpegVersion();
  if (f.ok) { passed++; say(`  ✓ ffmpeg ${f.version}`); }
  else say(`  ✗ ${f.missing} was not found. It joins the picture and the sound into one video file.\n      Ask Claude: "Install ffmpeg and make sure this folder's terminal can find it."`);

  const p = packages();
  if (p.ok) { passed++; say(`  ✓ The kit's own packages (renderer ${p.version}, fonts, animation)`); }
  else say(`  ✗ The kit's own packages are not installed yet (${p.missing.join(', ')}).\n      Ask Claude: "Run npm install in this folder."`);

  if (ROOT.length > 90)
    say(`\n  ! This folder's path is ${ROOT.length} characters long. Long paths break some tools on Windows.\n      Move the kit somewhere short, such as C:\\video-kit, if a render fails.`);

  say(passed === 3 ? '\n  3 of 3. Ready to render:  npm run render\n' : `\n  ${passed} of 3. Fix the lines marked ✗, then run the check again.\n`);
  return passed === 3;
}

if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) process.exit(check() ? 0 : 1);
