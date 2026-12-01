import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

import { jogosOutrosGeneros } from '../data/base_catalog.mjs';
import { lutaLote01 } from '../data/luta/lote_01_capcom_midway_rare.mjs';
import { lutaLote02 } from '../data/luta/lote_02_snk_adk_arcades.mjs';
import { lutaLote03 } from '../data/luta/lote_03_anime_super_famicom.mjs';
import { lutaLote04 } from '../data/luta/lote_04_ocidentais_classicos.mjs';
import { classicosLote01 } from '../data/classicos/lote_01_plataformas_e_acao.mjs';
import { classicosLote02 } from '../data/classicos/lote_02_rpg_aventura_corrida_esporte.mjs';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const WORKSPACE = path.resolve(__dirname, '..');
const SCRATCH = 'C:\\Users\\higov\\.gemini\\antigravity\\brain\\9365e9ce-cdc1-48cf-a8bf-e1d4dce3cec1\\scratch';

// ----------------------------------------------------------------------------
// WIKITEXT CLEANING UTILITIES
// ----------------------------------------------------------------------------
function decodeEntities(str) {
  return str
    .replace(/&nbsp;/gi, ' ')
    .replace(/&amp;/gi, '&')
    .replace(/&quot;/gi, '"')
    .replace(/&#39;|&apos;/gi, "'")
    .replace(/&ndash;/gi, '–')
    .replace(/&mdash;/gi, '—')
    .replace(/&times;/gi, '×')
    .replace(/&lt;/gi, '<')
    .replace(/&gt;/gi, '>');
}

function stripTemplatesRecursive(str) {
  let s = str;
  let prev = '';
  let guard = 0;
  while (s !== prev && guard++ < 25) {
    prev = s;
    s = s.replace(/\{\{ill\|([^{}]+)\}\}/gi, (_, inner) => {
      const parts = inner.split('|').filter((p) => !p.startsWith('vertical-align='));
      const lt = parts.find((p) => p.startsWith('lt='));
      if (lt) return lt.slice(3);
      return parts[0] || '';
    });
    s = s.replace(/\{\{nihongo(?: foot| krt|3)?\|([^{}]+)\}\}/gi, (_, inner) => {
      const parts = inner.split('|').filter((p) => !/^[a-z_-]+=/.test(p.trim()));
      const eng = (parts[0] || '').trim();
      const kanji = (parts[1] || '').trim();
      const romaji = (parts[2] || '').trim();
      if (eng) return eng;
      if (romaji) return romaji;
      return kanji;
    });
    s = s.replace(/\{\{(?:vgrtbl|vgrelease|vgr)\|([^{}]+)\}\}/gi, (_, inner) => {
      const parts = inner.split('|').map((p) => p.trim()).filter(Boolean);
      const out = [];
      for (let i = 0; i < parts.length; i += 2) {
        if (i + 1 < parts.length) out.push(`${parts[i + 1]} (${parts[i]})`);
        else out.push(parts[i]);
      }
      return out.join(' / ');
    });
    s = s.replace(/\{\{(?:hlist|ubl|unbulleted list|flatlist|plainlist|collapsible list)\|([^{}]+)\}\}/gi, (_, inner) => {
      return inner
        .split('|')
        .map((p) => p.trim())
        .filter((p) => p && !/^[a-z_-]+=/i.test(p))
        .join(', ');
    });
    s = s.replace(/\{\{dts\|([^{}]+)\}\}/gi, (_, inner) => {
      const parts = inner.split('|').map((p) => p.trim()).filter((p) => /^\d+$/.test(p));
      if (parts.length >= 3) return `${parts[0]}-${parts[1].padStart(2, '0')}-${parts[2].padStart(2, '0')}`;
      if (parts.length === 2) return `${parts[0]}-${parts[1].padStart(2, '0')}`;
      if (parts.length === 1) return parts[0];
      return inner.split('|').filter((p) => !p.includes('=')).join(' ');
    });
    s = s.replace(/\{\{sort\|[^|{}]+\|([^{}]+)\}\}/gi, '$1');
    s = s.replace(/\{\{hs\|[^{}]+\}\}/gi, '');
    s = s.replace(/\{\{abbr\|([^|{}]+)\|[^{}]+\}\}/gi, '$1');
    s = s.replace(/\{\{lang\|[^|{}]+\|([^{}]+)\}\}/gi, '$1');
    s = s.replace(/\{\{transl\|[^|{}]+\|(?:[^|{}]+\|)?([^{}]+)\}\}/gi, '$1');
    s = s.replace(/\{\{(?:unreleased|n\/a|na|tba|tbd|unknown|unk|\?)(?:\|[^{}]*)?\}\}/gi, '');
    s = s.replace(/\{\{(?:efn|noteTag|refn|cite [^{}]+|webarchive|sfn)\|([^{}]*)\}\}/gi, '');
    s = s.replace(/\{\{nowrap\|([^{}]+)\}\}/gi, '$1');
    s = s.replace(/\{\{small\|([^{}]+)\}\}/gi, '$1');
    s = s.replace(/\{\{sup\|([^{}]+)\}\}/gi, ' ($1)');
    s = s.replace(/\{\{·\}\}|\{\{•\}\}/gi, ' / ');
    s = s.replace(/\{\{[^{}]+\}\}/g, '');
  }
  return s;
}

function cleanWikiText(raw) {
  if (!raw) return '';
  let s = String(raw);
  s = s.replace(/<!--[\s\S]*?-->/g, '');
  s = s.replace(/<ref\b[^>]*>[\s\S]*?<\/ref>/gi, '');
  s = s.replace(/<ref\b[^>]*\/>/gi, '');
  s = s.replace(/^\s*(?:(?:id|data-sort-value|align|style|scope|rowspan|colspan|class)\s*=\s*(?:"[^"]*"|'[^']*'|[^\s|]+)\s*)+\|/i, '');
  s = s.replace(/<sup>([^<]+)<\/sup>/gi, ' ($1)');
  // Resolve wiki links BEFORE expanding {{vgrtbl|...}} / {{hlist|...}} so inner pipes don't split template args
  s = s.replace(/\[\[(?:[^\]|]*\|)?([^\]]+)\]\]/g, '$1');
  s = stripTemplatesRecursive(s);
  s = s.replace(/\[\[(?:[^\]|]*\|)?([^\]]+)\]\]/g, '$1');
  s = s.replace(/\[https?:\/\/[^\s\]]+\s+([^\]]+)\]/g, '$1');
  s = s.replace(/\[https?:\/\/[^\s\]]+\]/g, '');
  s = s.replace(/'{2,5}/g, '');
  s = s.replace(/<br\s*\/?>/gi, ' | ');
  s = s.replace(/<\/?[a-z][^>]*>/gi, '');
  s = decodeEntities(s);
  s = s.replace(/\s+/g, ' ').trim();
  return s;
}

function cleanDate(raw) {
  let s = cleanWikiText(raw);
  if (!s) return null;
  // Handle Wikipedia hidden sort prefix like "&1997-08-31August 31, 1997"
  const mIsoPrefix = s.match(/^&(\d{4}-\d{2}-\d{2})/);
  if (mIsoPrefix) return mIsoPrefix[1];
  s = s.replace(/^&\d{4}(?:-\d{2})?(?:-\d{2})?/, '').trim();
  // Keep clean short date (max 30 chars for MySQL column)
  if (s.length > 30) {
    const firstDate = s.match(/\d{4}-\d{2}-\d{2}|\d{4}-\d{2}|(?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[a-z]*\s+\d{1,2},?\s+\d{4}|\d{4}/i);
    if (firstDate) return firstDate[0];
    return s.slice(0, 30).trim();
  }
  return s || null;
}

function parseTitleAndAlt(rawCell) {
  let s = String(rawCell || '');
  s = s.replace(/<!--[\s\S]*?-->/g, '');
  s = s.replace(/<ref\b[^>]*>[\s\S]*?<\/ref>/gi, '');
  s = s.replace(/<ref\b[^>]*\/>/gi, '');
  s = s.replace(/^\s*(?:(?:id|data-sort-value|align|style|scope|rowspan|colspan|class)\s*=\s*(?:"[^"]*"|'[^']*'|[^\s|]+)\s*)+\|/i, '');

  const parts = s
    .split(/<br\s*\/?>/i)
    .map((p) => cleanWikiText(p).replace(/^[•·*]\s*/, '').trim())
    .filter(Boolean);
  const primary = parts[0] || '';
  const alts = parts.slice(1);
  return {
    titulo: primary,
    titulo_alternativo: alts.length ? alts.join(' / ').slice(0, 250) : null,
    allNames: [
      primary,
      ...alts.map((a) =>
        a
          .replace(/\s*\((?:JP|NA|PAL|EU|AU|US|UK|FR|DE|IT|ES|BR|KR|WW|JP\/PAL|NA\/PAL|EU\/AU|JP\/EU|NA\/EU)\)\s*/gi, '')
          .trim()
      ),
    ].filter(Boolean),
  };
}

function extractYear(dateStr) {
  if (!dateStr) return null;
  const m = String(dateStr).match(/\b(198\d|199\d|200\d|201\d|202\d)\b/);
  return m ? Number(m[1]) : null;
}

function splitDoublePipe(str) {
  const out = [];
  let cur = '';
  let sq = 0;
  let br = 0;
  for (let i = 0; i < str.length; i++) {
    const ch = str[i];
    const next = str[i + 1];
    if (ch === '[' && next === '[') { sq++; cur += '[['; i++; continue; }
    if (ch === ']' && next === ']') { sq = Math.max(0, sq - 1); cur += ']]'; i++; continue; }
    if (ch === '{' && next === '{') { br++; cur += '{{'; i++; continue; }
    if (ch === '}' && next === '}') { br = Math.max(0, br - 1); cur += '}}'; i++; continue; }
    if (ch === '|' && next === '|' && sq === 0 && br === 0) {
      out.push(cur);
      cur = '';
      i++;
      continue;
    }
    cur += ch;
  }
  out.push(cur);
  return out;
}

function splitWikiTableRows(tableText) {
  const rows = [];
  const rawRows = tableText.split(/\n\|-[^\n]*/);
  for (let i = 1; i < rawRows.length; i++) {
    let r = rawRows[i];
    const endIdx = r.indexOf('\n|}');
    if (endIdx >= 0) r = r.slice(0, endIdx);
    const trimmed = r.trim();
    if (!trimmed || trimmed.startsWith('!')) continue;

    const cells = [];
    const lines = r.split('\n');
    for (const line of lines) {
      const l = line.trim();
      if (!l || (l.startsWith('<!--') && l.endsWith('-->'))) continue;
      if (l.startsWith('!')) continue;
      if (l.startsWith('|')) {
        cells.push(...splitDoublePipe(l.slice(1)));
      } else if (cells.length > 0) {
        cells[cells.length - 1] += '\n' + l;
      }
    }
    if (cells.length > 0) rows.push(cells);
  }
  return rows;
}

function getSection(wiki, headingRegex) {
  const m = wiki.match(headingRegex);
  if (!m) return '';
  const start = m.index + m[0].length;
  const rest = wiki.slice(start);
  const next = rest.match(/\n==[^=]/);
  return next ? rest.slice(0, next.index) : rest;
}

function makeSlug(str) {
  return String(str || '')
    .replace(/×/g, 'x')
    .replace(/½/g, '1-2')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .replace(/&/g, 'and')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 72);
}

function normKeys(str) {
  const base = String(str || '')
    .replace(/×/g, 'x')
    .replace(/½/g, ' 1 2 ')
    .replace(/\([^)]*\)/g, ' ');
  const romajiOu = base
    .replace(/[āĀ]/g, 'aa')
    .replace(/[īĪ]/g, 'ii')
    .replace(/[ūŪ]/g, 'uu')
    .replace(/[ēĒ]/g, 'ee')
    .replace(/[ōŌ]/g, 'ou');
  const romajiOo = base
    .replace(/[āĀ]/g, 'aa')
    .replace(/[īĪ]/g, 'ii')
    .replace(/[ūŪ]/g, 'uu')
    .replace(/[ēĒ]/g, 'ee')
    .replace(/[ōŌ]/g, 'oo');

  const variants = new Set();
  for (const v of [base, romajiOu, romajiOo]) {
    const clean = v
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .toLowerCase()
      .replace(/&/g, ' and ')
      .replace(/[^a-z0-9]+/g, ' ')
      .replace(/\b(the|a|an)\b/g, ' ')
      .replace(/\s+/g, ' ')
      .trim();
    if (clean) {
      variants.add(clean);
      const arab = clean
        .replace(/\bviii\b/g, '8')
        .replace(/\bvii\b/g, '7')
        .replace(/\bvi\b/g, '6')
        .replace(/\biv\b/g, '4')
        .replace(/\biii\b/g, '3')
        .replace(/\bii\b/g, '2')
        .replace(/\bv\b/g, '5');
      variants.add(arab);
      variants.add(arab.replace(/\s+/g, ''));
    }
  }
  return [...variants];
}

// ----------------------------------------------------------------------------
// 1. LOAD LIBRETRO GENRE INDEX
// ----------------------------------------------------------------------------
const LIBRETRO_GENRE_MAP = {
  'Fighting': 'luta',
  'Racing': 'corrida',
  'Platform': 'plataforma',
  'Action': 'ação',
  'Adventure': 'ação/aventura',
  'Role-playing (RPG)': 'RPG',
  "Beat'em Up": "beat 'em up",
  'Sports': 'esporte',
  'Sports with Animals': 'esporte',
  'Hunting and Fishing': 'esporte',
  'Shooter': 'tiro',
  "Shoot'em Up": "shoot 'em up",
  'Lightgun Shooter': 'tiro',
  'Puzzle': 'puzzle',
  'Strategy': 'estratégia',
  'Simulation': 'simulação',
  'Board': 'tabuleiro/cartas',
  'Card': 'tabuleiro/cartas',
  'Gambling': 'tabuleiro/cartas',
  'Pinball': 'pinball',
  'Quiz': 'quiz',
  'Educational': 'educativo',
  'Music / Dancing': 'musical',
  'Compilation': null,
  'Various': null,
  'Casual Game': null,
  'Adult': null,
};

const genreDat = fs.readFileSync(`${SCRATCH}\\libretro_snes_genre.dat`, 'utf8');
const genreIndex = new Map();
for (const m of genreDat.matchAll(/comment\s+"([^"]+)"[\s\S]*?genre\s+"([^"]+)"/g)) {
  const romName = m[1];
  const rawGenre = m[2];
  const mapped = rawGenre in LIBRETRO_GENRE_MAP ? LIBRETRO_GENRE_MAP[rawGenre] : null;
  const swapThe = romName.replace(/^([^,(]+),\s*The\b/i, 'The $1');
  for (const k of [...normKeys(romName), ...normKeys(swapThe)]) {
    if (!genreIndex.has(k)) genreIndex.set(k, mapped);
  }
}

// Extra verified Super Famicom fighting games overrides (where Libretro tags generic Action)
const KNOWN_SFC_FIGHTERS = new Set([
  'art of fighting 2',
  'ryuuko no ken 2',
  'battle master',
  'battle tycoon flash hiders sfx',
  'bishoujo senshi sailor moon supers zenin sanka shuyaku soudatsusen',
  'cho aniki bakuretsu rantou hen',
  'chou aniki bakuretsu rantou hen',
  'fighters history mizoguchi kiki ippatsu',
  'hana no keiji kumo no kanata ni',
  'hiryuu no ken s golden fighter',
  'hiryuu no ken s hyper version',
  'hokuto no ken 6 gekitou denshouken haou e no michi',
  'hokuto no ken 7 seiken retsuden denshousha e no michi',
  'kidou butouden g gundam',
  'mobile fighter g gundam',
  'kinnikuman dirty challenger',
  'makeruna makendou 2 kimero youkai souridaijin',
  'matsumura kunihiro den saikyou no rekishi o nurikaero',
  'natsuki crisis battle',
  'ossu karatebu',
  'ranma 1 2 chougi ranbu hen',
  'ranma 1 2 chogi ranbu hen',
  'sd hiryuu no ken',
  'seifuku densetsu pretty fighter',
  'sougou kakutougi astral bout',
  'sougou kakutougi astral bout 2 total fighters',
  'sougou kakutougi rings astral bout 3',
  'super bikkuriman',
  'super chinese fighter',
  'super variable geo',
  'super vg',
  'uchuu no kishi tekkaman blade',
  'yu yu hakusho 2 kakutou no shou',
  'yu yu hakusho final makai saikyou retsuden',
  'shin kidou senki gundam wing endless duel',
  'mobile suit gundam wing endless duel',
]);

// ----------------------------------------------------------------------------
// 2. PARSE ALL WIKIPEDIA TABLES
// ----------------------------------------------------------------------------
const mainWiki = JSON.parse(fs.readFileSync(`${SCRATCH}\\wiki_snes_main.json`, 'utf8')).parse.wikitext['*'];
const rawCatalog = [];

// 2A. Retail releases
const retailSec = getSection(mainWiki, /==\s*Retail releases\s*==/);
for (const c of splitWikiTableRows(retailSec)) {
  if (c.length < 6) continue;
  const { titulo, titulo_alternativo, allNames } = parseTitleAndAlt(c[0]);
  if (!titulo) continue;
  const dev = (cleanWikiText(c[1]) || 'Desconhecida').slice(0, 100);
  const pub = (cleanWikiText(c[2]) || 'Desconhecida').slice(0, 100);
  const jp = cleanDate(c[3]);
  const na = cleanDate(c[4]);
  const pal = cleanDate(c[5]);

  const regioesArr = [];
  if (jp) regioesArr.push('JP');
  if (na) regioesArr.push('NA');
  if (pal) regioesArr.push('PAL');
  const sistema = jp && (na || pal) ? 'SNES / Super Famicom' : jp ? 'Super Famicom' : 'SNES';
  const years = [extractYear(jp), extractYear(na), extractYear(pal)].filter(Boolean);
  rawCatalog.push({
    titulo: titulo.slice(0, 150),
    titulo_alternativo,
    allNames,
    dev,
    pub,
    lancamento_jp: jp,
    lancamento_na: na,
    lancamento_pal: pal,
    regioes: regioesArr.join(', ') || null,
    sistema,
    tipo_lancamento: 'Oficial Retail',
    ano: years.length ? Math.min(...years) : null,
  });
}

// 2B. Limited Editions / Promotional Giveaways
const promoSec = getSection(mainWiki, /==\s*Limited Editions\/Promotional Giveaways\s*==/);
for (const c of splitWikiTableRows(promoSec)) {
  if (c.length < 4) continue;
  const { titulo, titulo_alternativo, allNames } = parseTitleAndAlt(c[0]);
  if (!titulo) continue;
  const dev = (cleanWikiText(c[1]) || 'Desconhecida').slice(0, 100);
  const pub = (cleanWikiText(c[2]) || 'Desconhecida').slice(0, 100);
  const dt = cleanDate(c[3]);
  rawCatalog.push({
    titulo: titulo.slice(0, 150),
    titulo_alternativo,
    allNames,
    dev,
    pub,
    lancamento_jp: dt,
    lancamento_na: null,
    lancamento_pal: null,
    regioes: 'JP',
    sistema: 'Super Famicom',
    tipo_lancamento: 'Promocional / Edição Limitada',
    ano: extractYear(dt),
  });
}

// 2C. Championship games
const champSec = getSection(mainWiki, /==\s*Championship games\s*==/);
for (const c of splitWikiTableRows(champSec)) {
  if (c.length < 3) continue;
  const { titulo, titulo_alternativo, allNames } = parseTitleAndAlt(c[0]);
  if (!titulo) continue;
  const dev = (cleanWikiText(c[1]) || 'Nintendo').slice(0, 100);
  const dt = cleanDate(c[2]);
  const isPalToo = /Starwing/i.test(titulo_alternativo || '');
  rawCatalog.push({
    titulo: titulo.slice(0, 150),
    titulo_alternativo,
    allNames,
    dev,
    pub: 'Nintendo',
    lancamento_jp: null,
    lancamento_na: dt,
    lancamento_pal: isPalToo ? dt : null,
    regioes: isPalToo ? 'NA, PAL' : 'NA',
    sistema: 'SNES',
    tipo_lancamento: 'Campeonato Oficial',
    ano: extractYear(dt),
  });
}

// 2D. Other non-retail releases
const otherSec = getSection(mainWiki, /==\s*Other non-retail releases\s*==/);
for (const c of splitWikiTableRows(otherSec)) {
  if (c.length < 4) continue;
  const { titulo, titulo_alternativo, allNames } = parseTitleAndAlt(c[0]);
  if (!titulo) continue;
  const dev = (cleanWikiText(c[1]) || 'Desconhecida').slice(0, 100);
  const jp = cleanDate(c[2]);
  const na = cleanDate(c[3]);
  const regioesArr = [];
  if (jp) regioesArr.push('JP');
  if (na) regioesArr.push('NA');
  const years = [extractYear(jp), extractYear(na)].filter(Boolean);
  rawCatalog.push({
    titulo: titulo.slice(0, 150),
    titulo_alternativo,
    allNames,
    dev,
    pub: dev,
    lancamento_jp: jp,
    lancamento_na: na,
    lancamento_pal: null,
    regioes: regioesArr.join(', ') || 'JP',
    sistema: jp && na ? 'SNES / Super Famicom' : jp ? 'Super Famicom' : 'SNES',
    tipo_lancamento: 'Não-Comercial Oficial',
    ano: years.length ? Math.min(...years) : null,
  });
}

// 2E. Non-game software
const nonGameSec = getSection(mainWiki, /==\s*Non-game software\s*==/);
for (const c of splitWikiTableRows(nonGameSec)) {
  if (c.length < 4) continue;
  const { titulo, titulo_alternativo, allNames } = parseTitleAndAlt(c[0]);
  if (!titulo) continue;
  const dev = (cleanWikiText(c[1]) || 'Desconhecida').slice(0, 100);
  const pub = (cleanWikiText(c[2]) || 'Desconhecida').slice(0, 100);
  const jp = cleanDate(c[3]);
  rawCatalog.push({
    titulo: titulo.slice(0, 150),
    titulo_alternativo,
    allNames,
    dev,
    pub,
    lancamento_jp: jp,
    lancamento_na: null,
    lancamento_pal: null,
    regioes: 'JP',
    sistema: 'Super Famicom',
    tipo_lancamento: 'Software Não-Jogo',
    ano: extractYear(jp),
    forceNullType: true,
  });
}

// 2F. Unlicensed games
const unlicSec = getSection(mainWiki, /==\s*Unlicensed games\s*==/);
for (const c of splitWikiTableRows(unlicSec)) {
  if (c.length < 5) continue;
  const { titulo, titulo_alternativo, allNames } = parseTitleAndAlt(c[0]);
  if (!titulo) continue;
  const dev = (cleanWikiText(c[1]) || 'Desconhecida').slice(0, 100);
  const pub = (cleanWikiText(c[2]) || 'Desconhecida').slice(0, 100);
  const dt = cleanDate(c[3]);
  const regs = cleanWikiText(c[4]) || 'NA';
  const hasJP = /\bJP\b/i.test(regs);
  const hasNA = /\bNA\b|\bUS\b/i.test(regs);
  const hasPAL = /\bPAL\b|\bEU\b/i.test(regs);
  rawCatalog.push({
    titulo: titulo.slice(0, 150),
    titulo_alternativo,
    allNames,
    dev,
    pub,
    lancamento_jp: hasJP ? dt : null,
    lancamento_na: hasNA ? dt : null,
    lancamento_pal: hasPAL ? dt : null,
    regioes: regs.slice(0, 40),
    sistema: hasJP && (hasNA || hasPAL) ? 'SNES / Super Famicom' : hasJP ? 'Super Famicom' : 'SNES',
    tipo_lancamento: 'Não-Licenciado',
    ano: extractYear(dt),
  });
}

// 2G. SuFami Turbo (13 official Bandai add-on games)
const sufamiWiki = JSON.parse(fs.readFileSync(`${SCRATCH}\\wiki_sufami_turbo.json`, 'utf8')).parse.wikitext['*'];
const sufamiSec = getSection(sufamiWiki, /==\s*Games\s*==/);
for (const c of splitWikiTableRows(sufamiSec)) {
  if (c.length < 2) continue;
  const { titulo, titulo_alternativo, allNames } = parseTitleAndAlt(c[0]);
  if (!titulo || /^Title$/i.test(titulo)) continue;
  const dt = cleanDate(c[1]);
  rawCatalog.push({
    titulo: titulo.slice(0, 150),
    titulo_alternativo,
    allNames,
    dev: 'Bandai',
    pub: 'Bandai',
    lancamento_jp: dt,
    lancamento_na: null,
    lancamento_pal: null,
    regioes: 'JP',
    sistema: 'Super Famicom (SuFami Turbo)',
    tipo_lancamento: 'SuFami Turbo',
    ano: extractYear(dt) || 1996,
  });
}

// 2H. Satellaview (BS-X Broadcast games)
const satWiki = JSON.parse(fs.readFileSync(`${SCRATCH}\\wiki_satellaview.json`, 'utf8')).parse.wikitext['*'];
const satSec = getSection(satWiki, /==\s*Broadcast game list\s*==/);
for (const c of splitWikiTableRows(satSec)) {
  if (c.length < 4) continue;
  const eng = cleanWikiText(c[0]);
  const jpTitle = cleanWikiText(c[1]);
  const dt = cleanDate(c[3]);
  const titulo = (eng || jpTitle).slice(0, 150);
  if (!titulo || /^Lit\.\s*English/i.test(titulo)) continue;
  rawCatalog.push({
    titulo,
    titulo_alternativo: jpTitle && jpTitle !== titulo ? `${jpTitle} (JP)`.slice(0, 250) : null,
    allNames: [titulo, jpTitle].filter(Boolean),
    dev: 'Nintendo / St.GIGA',
    pub: 'Nintendo / St.GIGA',
    lancamento_jp: dt,
    lancamento_na: null,
    lancamento_pal: null,
    regioes: 'JP',
    sistema: 'Super Famicom (Satellaview)',
    tipo_lancamento: 'Satellaview (BS-X)',
    ano: extractYear(dt),
  });
}

// ----------------------------------------------------------------------------
// 3. MERGE WITH OUR 62 HAND-CURATED GAMES (ZERO DUPLICATES!)
// ----------------------------------------------------------------------------
const curatedList = [
  ...lutaLote01,
  ...lutaLote02,
  ...lutaLote03,
  ...lutaLote04,
  ...classicosLote01,
  ...classicosLote02,
  ...jogosOutrosGeneros,
];

// Manual aliases for curated titles whose Wikipedia heading uses slightly different spelling/subtitle
const CURATED_ALIASES = {
  'street-fighter-ii-turbo': ['Street Fighter II Turbo', 'Street Fighter II Turbo: Hyper Fighting'],
  'super-street-fighter-ii': ['Super Street Fighter II', 'Super Street Fighter II: The New Challengers'],
  'fatal-fury': ['Fatal Fury', 'Fatal Fury: King of Fighters'],
  'ballz-3d': ['Ballz', 'Ballz 3D', 'Ballz 3D: Fighting at Its Finest', '3 Jigen Kakuto: Ballz'],
  'gundam-wing-endless-duel': ['Mobile Suit Gundam Wing: Endless Duel', 'Shin Kidō Senki Gundam W: Endless Duel'],
  'yu-yu-hakusho-final': ['Yu Yu Hakusho Final: Makai Saikyō Retsuden', 'Yū Yū Hakusho Final: Makai Saikyō Retsuden', 'Yu Yu Hakusho Final'],
  'sailor-moon-s-shuyaku-soudatsusen': ['Bishōjo Senshi Sailor Moon S: Jōgai Rantō!? Shuyaku Sōdatsusen', 'Sailor Moon S: Jōgai Rantō!? Shuyaku Sōdatsusen', 'Bishoujo Senshi Sailor Moon S: Jougai Rantou!? Shuyaku Soudatsusen'],
  'ranma-1-2-hard-battle': ['Ranma ½: Hard Battle', 'Ranma 1/2: Hard Battle'],
  'dragon-ball-z-super-butoden': ['Dragon Ball Z: Super Butōden', 'Dragon Ball Z: Super Butoden'],
  'dragon-ball-z-super-butoden-2': ['Dragon Ball Z: Super Butōden 2', 'Dragon Ball Z: Super Butoden 2'],
  'dragon-ball-z-super-butoden-3': ['Dragon Ball Z: Super Butōden 3', 'Dragon Ball Z: Super Butoden 3'],
  'tmnt-iv-turtles-in-time': ['Teenage Mutant Ninja Turtles IV: Turtles in Time', 'Teenage Mutant Ninja Turtles: Turtles in Time'],
  'mighty-morphin-power-rangers-fighting-edition': ['Mighty Morphin Power Rangers: The Fighting Edition', 'Power Rangers: The Fighting Edition'],
  'clayfighter-2-judgment-clay': ['ClayFighter 2: Judgment Clay', 'C2: Judgment Clay'],
  'final-fantasy-vi': ['Final Fantasy III', 'Final Fantasy VI'],
  'final-fantasy-iv': ['Final Fantasy II', 'Final Fantasy IV'],
  'disneys-aladdin': ["Disney's Aladdin", 'Aladdin'],
  'the-lion-king': ['The Lion King', "Disney's The Lion King"],
  'rock-n-roll-racing': ["Rock n' Roll Racing", "Rock N' Roll Racing"],
  'super-mario-rpg': ['Super Mario RPG', 'Super Mario RPG: Legend of the Seven Stars'],
  'super-mario-world-2-yoshis-island': ["Super Mario World 2: Yoshi's Island", "Yoshi's Island"],
  'donkey-kong-country-2': ["Donkey Kong Country 2: Diddy's Kong Quest", 'Donkey Kong Country 2'],
  'donkey-kong-country-3': ["Donkey Kong Country 3: Dixie Kong's Double Trouble!", "Donkey Kong Country 3: Dixie Kong's Double Trouble"],
  'super-punch-out': ['Super Punch-Out!!', 'Super Punch-Out'],
  'star-fox': ['Star Fox', 'Starwing'],
};

const curatedByNormKey = new Map();
for (const c of curatedList) {
  const names = [c.titulo, ...(CURATED_ALIASES[c.slug] || [])];
  for (const n of names) {
    for (const k of normKeys(n)) {
      if (!curatedByNormKey.has(k)) curatedByNormKey.set(k, c);
    }
  }
}

const matchedCuratedSlugs = new Set();
const usedSlugs = new Set();
const finalCatalog = [];

for (const item of rawCatalog) {
  // Match curated only for Retail / official main releases (not Satellaview duplicates)
  let curatedMatch = null;
  if (item.tipo_lancamento === 'Oficial Retail') {
    for (const n of item.allNames) {
      for (const k of normKeys(n)) {
        const hit = curatedByNormKey.get(k);
        if (hit && !matchedCuratedSlugs.has(hit.slug)) {
          curatedMatch = hit;
          break;
        }
      }
      if (curatedMatch) break;
    }
  }

  let slug;
  let tipo_jogo;
  let descricao;
  let jogadores = 2;
  let curated_slug = null;

  if (curatedMatch) {
    matchedCuratedSlugs.add(curatedMatch.slug);
    slug = curatedMatch.slug;
    tipo_jogo = curatedMatch.tipo_jogo;
    descricao = curatedMatch.descricao;
    jogadores = curatedMatch.jogadores;
    curated_slug = curatedMatch.slug;
  } else {
    // Generate unique slug
    let baseSlug = makeSlug(item.titulo) || 'snes-game';
    if (item.tipo_lancamento === 'Satellaview (BS-X)') baseSlug = `${baseSlug}-satellaview`.slice(0, 76);
    else if (item.tipo_lancamento === 'SuFami Turbo') baseSlug = `${baseSlug}-sufami-turbo`.slice(0, 76);
    else if (item.tipo_lancamento === 'Promocional / Edição Limitada') baseSlug = `${baseSlug}-promo`.slice(0, 76);

    slug = baseSlug;
    let suffix = 2;
    while (usedSlugs.has(slug)) {
      slug = `${baseSlug.slice(0, 74)}-${suffix++}`;
    }

    // Determine genre via Libretro + verified SFC fighters
    if (item.forceNullType) {
      tipo_jogo = null;
    } else {
      let found = undefined;
      for (const n of item.allNames) {
        for (const k of normKeys(n)) {
          if (KNOWN_SFC_FIGHTERS.has(k)) {
            found = 'luta';
            break;
          }
        }
        if (found !== undefined) break;
      }
      if (found === undefined) {
        for (const n of item.allNames) {
          for (const k of normKeys(n)) {
            if (genreIndex.has(k)) {
              found = genreIndex.get(k);
              break;
            }
          }
          if (found !== undefined) break;
        }
      }
      tipo_jogo = found === undefined ? null : found;
    }

    const regInfo = item.regioes ? ` Regioes: ${item.regioes}.` : '';
    const altInfo = item.titulo_alternativo ? ` Tambem conhecido como: ${item.titulo_alternativo}.` : '';
    descricao = `Lancamento ${item.tipo_lancamento} para ${item.sistema}.${regInfo}${altInfo}`;
  }

  usedSlugs.add(slug);

  finalCatalog.push({
    slug,
    curated_slug,
    titulo: curatedMatch ? curatedMatch.titulo : item.titulo,
    titulo_alternativo: item.titulo_alternativo,
    tipo_jogo,
    sistema: item.sistema,
    regioes: item.regioes,
    tipo_lancamento: item.tipo_lancamento,
    ano: curatedMatch ? (item.ano || curatedMatch.ano) : item.ano,
    lancamento_jp: item.lancamento_jp,
    lancamento_na: item.lancamento_na,
    lancamento_pal: item.lancamento_pal,
    dev: curatedMatch ? curatedMatch.dev : item.dev,
    pub: curatedMatch ? curatedMatch.pub : item.pub,
    jogadores,
    descricao,
  });
}

// Verify if any curated game did not match Wikipedia
const unmatchedCurated = curatedList.filter((c) => !matchedCuratedSlugs.has(c.slug)).map((c) => ({ slug: c.slug, titulo: c.titulo }));

// If any curated game missed matching, add it so zero guides are lost (we'll inspect and fix aliases first!)
for (const c of curatedList) {
  if (!matchedCuratedSlugs.has(c.slug)) {
    finalCatalog.push({
      slug: c.slug,
      curated_slug: c.slug,
      titulo: c.titulo,
      titulo_alternativo: null,
      tipo_jogo: c.tipo_jogo,
      sistema: 'SNES / Super Famicom',
      regioes: 'JP, NA',
      tipo_lancamento: 'Oficial Retail',
      ano: c.ano,
      lancamento_jp: null,
      lancamento_na: String(c.ano),
      lancamento_pal: null,
      dev: c.dev,
      pub: c.pub,
      jogadores: c.jogadores,
      descricao: c.descricao,
    });
  }
}

// Sort cleanly: alphabetical by titulo
finalCatalog.sort((a, b) => a.titulo.localeCompare(b.titulo, 'en', { sensitivity: 'base' }));

// Assign deterministic IDs
finalCatalog.forEach((g, idx) => { g.id = idx + 1; });

fs.writeFileSync(
  path.join(WORKSPACE, 'data', 'catalogo_completo_snes_sfc.json'),
  JSON.stringify(finalCatalog, null, 2),
  'utf8'
);

const byGenre = {};
const bySystem = {};
const byTipoLanc = {};
for (const g of finalCatalog) {
  const gk = g.tipo_jogo === null ? 'NULL' : g.tipo_jogo;
  byGenre[gk] = (byGenre[gk] || 0) + 1;
  bySystem[g.sistema] = (bySystem[g.sistema] || 0) + 1;
  byTipoLanc[g.tipo_lancamento] = (byTipoLanc[g.tipo_lancamento] || 0) + 1;
}

const dirtyCheck = finalCatalog.filter(
  (g) =>
    /[\{\}\[\]<>]/.test(g.titulo) ||
    /[\{\}\[\]<>]/.test(g.dev) ||
    /[\{\}\[\]<>]/.test(g.pub) ||
    /&19\d\d/.test(g.lancamento_jp || '')
);

console.log(
  JSON.stringify(
    {
      total_games: finalCatalog.length,
      curated_matched: matchedCuratedSlugs.size,
      curated_total: curatedList.length,
      unmatchedCurated,
      dirtyRecords: dirtyCheck.length,
      dirtySample: dirtyCheck.slice(0, 5),
      bySystem,
      byTipoLanc,
      byGenre,
    },
    null,
    2
  )
);
