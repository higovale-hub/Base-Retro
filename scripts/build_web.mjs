// ============================================================================
// BUILD DE PRODUÇÃO ESTÁTICO (dist/) — BASE-RETRO (AWS AMPLIFY HOSTING / PWA)
// Empacota HTML/CSS/JS, ativos PWA, ilustrações do livro e bancos JSON SNES+PS1
// em dist/ com validação de integridade.
// ============================================================================

import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const WORKSPACE = path.resolve(__dirname, '..');
const PUBLIC_DIR = path.join(WORKSPACE, 'app', 'public');
const DATA_DIR = path.join(WORKSPACE, 'app', 'data');
const DIST_DIR = path.join(WORKSPACE, 'dist');

function copyDirRecursive(src, dest) {
  fs.mkdirSync(dest, { recursive: true });
  for (const entry of fs.readdirSync(src, { withFileTypes: true })) {
    const srcPath = path.join(src, entry.name);
    const destPath = path.join(dest, entry.name);
    if (entry.isDirectory()) {
      copyDirRecursive(srcPath, destPath);
    } else if (entry.isFile()) {
      fs.copyFileSync(srcPath, destPath);
    }
  }
}

function listFilesRecursive(dir, base = dir) {
  const out = [];
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) out.push(...listFilesRecursive(full, base));
    else if (entry.isFile()) out.push(path.relative(base, full).replace(/\\/g, '/'));
  }
  return out;
}

fs.rmSync(DIST_DIR, { recursive: true, force: true });
copyDirRecursive(PUBLIC_DIR, DIST_DIR);

const distDataDir = path.join(DIST_DIR, 'data');
fs.mkdirSync(distDataDir, { recursive: true });

for (const dbFile of ['snes_db.json', 'ps1_db.json']) {
  const src = path.join(DATA_DIR, dbFile);
  if (!fs.existsSync(src)) {
    throw new Error(`Arquivo de dados ausente: ${src}`);
  }
  const raw = fs.readFileSync(src, 'utf8');
  JSON.parse(raw); // Valida JSON íntegro antes de publicar
  fs.writeFileSync(path.join(distDataDir, dbFile), raw, 'utf8');
}

const requiredFiles = [
  'index.html',
  'detonado.html',
  'styles.css',
  'book.css',
  'data-client.js',
  'app.js',
  'book.js',
  'manifest.webmanifest',
  'sw.js',
  'favicon.svg',
  'icon-192.png',
  'icon-512.png',
  'icon-512-maskable.png',
  'apple-touch-icon.png',
  'data/snes_db.json',
  'data/ps1_db.json',
];

const missing = requiredFiles.filter((rel) => !fs.existsSync(path.join(DIST_DIR, rel)));
if (missing.length) {
  throw new Error(`Build incompleto! Arquivos obrigatórios ausentes em dist/: ${missing.join(', ')}`);
}

// Valida manifest.webmanifest JSON e meta viewport nas páginas HTML
JSON.parse(fs.readFileSync(path.join(DIST_DIR, 'manifest.webmanifest'), 'utf8'));
for (const htmlFile of ['index.html', 'detonado.html']) {
  const html = fs.readFileSync(path.join(DIST_DIR, htmlFile), 'utf8');
  if (!html.includes('name="viewport"') || !html.includes('width=device-width')) {
    throw new Error(`Meta viewport ausente em dist/${htmlFile}`);
  }
}

const allFiles = listFilesRecursive(DIST_DIR);
const totalBytes = allFiles.reduce((acc, rel) => acc + fs.statSync(path.join(DIST_DIR, rel)).size, 0);

console.log(
  JSON.stringify(
    {
      status: 'BUILD_OK',
      distDir: DIST_DIR,
      fileCount: allFiles.length,
      totalMB: Number((totalBytes / (1024 * 1024)).toFixed(2)),
      files: allFiles,
    },
    null,
    2
  )
);
