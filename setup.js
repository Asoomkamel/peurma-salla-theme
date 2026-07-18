// ==============================================
// Peurma Theme - Cross-Platform Setup (Windows/Mac/Linux)
// ==============================================
// Usage: node setup.js
// Or:    pnpm run setup
// Or:    npm run setup

const { spawnSync } = require('child_process');
const os = require('os');

const isWindows = os.platform() === 'win32';

function run(cmd, args) {
  console.log(`\n\x1b[36m> ${cmd} ${args.join(' ')}\x1b[0m`);
  const result = spawnSync(cmd, args, { stdio: 'inherit', shell: isWindows });
  if (result.status !== 0) {
    console.log(`\x1b[31m  Command failed: ${cmd} ${args.join(' ')}\x1b[0m`);
    return false;
  }
  return true;
}

function check(cmd, versionFlag = '--version') {
  try {
    const result = spawnSync(cmd, [versionFlag], { encoding: 'utf-8', shell: isWindows });
    return result.stdout ? result.stdout.trim() : (result.stderr || '').trim();
  } catch {
    return null;
  }
}

console.log('\n\x1b[32m============================================\x1b[0m');
console.log('\x1b[32m  Peurma Theme - Peurma بيورما\x1b[0m');
console.log('\x1b[32m  Salla Twilight Theme Setup\x1b[0m');
console.log('\x1b[32m============================================\x1b[0m\n');

// 1) Node.js
console.log('\x1b[36m[1/4] Checking Node.js...\x1b[0m');
const nodeVersion = check('node');
if (!nodeVersion) {
  console.log('\x1b[31m  Node.js is not installed.\x1b[0m');
  console.log('\x1b[33m  Please install Node.js v22.18.0 or >= 24.11.0 from https://nodejs.org\x1b[0m');
  process.exit(1);
}
console.log(`\x1b[32m  Node.js: ${nodeVersion}\x1b[0m`);

// 2) pnpm
console.log('\n\x1b[36m[2/4] Checking pnpm...\x1b[0m');
let pnpmVersion = check('pnpm');
if (!pnpmVersion) {
  console.log('\x1b[33m  pnpm not found. Installing pnpm globally...\x1b[0m');
  if (run('npm', ['install', '-g', 'pnpm'])) {
    pnpmVersion = check('pnpm');
  }
}
if (pnpmVersion) {
  console.log(`\x1b[32m  pnpm: ${pnpmVersion}\x1b[0m`);
}

// 3) Salla CLI
console.log('\n\x1b[36m[3/4] Checking Salla CLI...\x1b[0m');
let sallaVersion = check('salla');
if (!sallaVersion) {
  console.log('\x1b[33m  Salla CLI not found. Installing Salla CLI globally...\x1b[0m');
  if (run('npm', ['install', '-g', '@salla.sa/cli'])) {
    sallaVersion = check('salla');
  }
}
if (sallaVersion) {
  console.log(`\x1b[32m  Salla CLI: ${sallaVersion}\x1b[0m`);
}

// 4) Install dependencies
console.log('\n\x1b[36m[4/4] Installing project dependencies...\x1b[0m');
if (!run('pnpm', ['install'])) {
  console.log('\x1b[33m  pnpm install failed, falling back to npm...\x1b[0m');
  run('npm', ['install']);
}

// 5) Build theme
console.log('\n\x1b[36m[*] Building theme (development)...\x1b[0m');
run('pnpm', ['run', 'development']) || run('npm', ['run', 'development']);

// 6) Done
console.log('\n\x1b[32m============================================\x1b[0m');
console.log('\x1b[32m  Setup Complete!\x1b[0m');
console.log('\x1b[32m============================================\x1b[0m\n');
console.log('\x1b[33mNext Steps:\x1b[0m');
console.log('  1. \x1b[37msalla login\x1b[0m            # link your Salla partner account');
console.log('  2. \x1b[37mpnpm run watch\x1b[0m        # auto-rebuild on file changes');
console.log('  3. \x1b[37mpnpm run salla:preview\x1b[0m # preview the theme on your store');
console.log('\n\x1b[36mTip: Open this folder in VSCode by typing: code .\x1b[0m\n');
