import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

import { ps1Lote01Luta } from '../data/ps1/lote_01_luta_ps1.mjs';
import { ps1Lote02Acao } from '../data/ps1/lote_02_acao_terror_plataforma.mjs';
import { ps1Lote03Classicos } from '../data/ps1/lote_03_rpg_corrida_esporte_outros.mjs';
import { ps1Lote04LutaExtra } from '../data/ps1/lote_04_luta_ps1_extra.mjs';
import { ps1Lote05PlataformaAcao } from '../data/ps1/lote_05_plataforma_acao_aventura.mjs';
import { ps1Lote06RpgEstrategia } from '../data/ps1/lote_06_rpg_estrategia_ps1.mjs';
import { ps1Lote07CorridaEsporteTiro } from '../data/ps1/lote_07_corrida_esporte_tiro_cult.mjs';
import { ps1Lote08UniaoGamers } from '../data/ps1/lote_08_uniaogamers_ps1.mjs';
import { ps1Lote09RevolutionArena } from '../data/ps1/lote_09_revolution_arena_ps1.mjs';
import { ps1Lote10FinalFaqs } from '../data/ps1/lote_10_finalfaqs_ps1.mjs';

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
    s = s.replace(/\{\{anchor\|[^{}]+\}\}/gi, '');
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
    s = s.replace(/\{\{(?:efn|noteTag|refn|cite [^{}]+|webarchive|sfn|cn|citation needed)\|?([^{}]*)\}\}/gi, '');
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
  s = s.replace(/\[\[(?:[^\]|]*\|)?([^\]]+)\]\]/g, '$1');
  s = stripTemplatesRecursive(s);
  s = s.replace(/\[\[(?:[^\]|]*\|)?([^\]]+)\]\]/g, '$1');
  s = s.replace(/\[https?:\/\/[^\s\]]+\s+([^\]]+)\]/g, '$1');
  s = s.replace(/\[https?:\/\/[^\s\]]+\]/g, '');
  s = s.replace(/'{2,5}/g, '');
  s = s.replace(/<br\s*\/?>/gi, ' | ');
  s = s.replace(/<\/?[a-z][^>]*>/gi, '');
  s = decodeEntities(s);
  s = s.replace(/[\{\}\[\]<>]/g, '');
  s = s.replace(/\s+/g, ' ').trim();
  return s;
}

function cleanDate(raw) {
  let s = cleanWikiText(raw);
  if (!s) return null;
  if (/^(?:unreleased|n\/a|—|-|–|unknown|\?)$/i.test(s)) return null;
  const mIsoPrefix = s.match(/^&(\d{4}-\d{2}-\d{2})/);
  if (mIsoPrefix) return mIsoPrefix[1];
  s = s.replace(/^&\d{4}(?:-\d{2})?(?:-\d{2})?/, '').trim();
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
  // Resolve links first so {{ubl|...}} / {{plainlist|...}} inner pipes split cleanly into separate lines
  s = s.replace(/\[\[(?:[^\]|]*\|)?([^\]]+)\]\]/g, '$1');
  s = s.replace(/\{\{(?:ubl|unbulleted list|plainlist|hlist|flatlist)\|([^{}]+)\}\}/gi, (_, inner) =>
    inner
      .split('|')
      .map((p) => p.trim())
      .filter((p) => p && !/^[a-z_-]+=/i.test(p))
      .join('<br>')
  );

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
  const m = String(dateStr).match(/\b(199\d|200\d|201\d)\b/);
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

function getTableById(sectionText, tableId) {
  const re = new RegExp(`\\{\\|[^\\n]*id="${tableId}"[\\s\\S]*?\\n\\|\\}`);
  const m = sectionText.match(re);
  return m ? m[0] : sectionText;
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
        .replace(/\bix\b/g, '9')
        .replace(/\bv\b/g, '5');
      variants.add(arab);
      variants.add(arab.replace(/\s+/g, ''));
    }
  }
  return [...variants];
}

// ----------------------------------------------------------------------------
// 1. LOAD GAMEDB-PSX GENRE & METADATA INDEX (11,894 serials)
// ----------------------------------------------------------------------------
function mapPsxGenres(genreList) {
  if (!genreList) return undefined;
  const arr = (Array.isArray(genreList) ? genreList : [genreList])
    .map((g) => String(g || '').replace(/\.+$/, '').trim().toLowerCase())
    .filter(Boolean);
  if (!arr.length) return undefined;

  const has = (...terms) => arr.some((g) => terms.some((t) => g === t || g.includes(t)));

  // Explicit NULL / non-single-genre categories
  if (has('compilation', 'various', 'utility', 'data', 'pictures', 'laser disc', 'sampler', 'demo')) {
    return null;
  }

  // Specific genres first
  if (has('fighting', 'fighter')) return 'luta';
  if (has("beat'em up", 'beat em up', 'brawler')) return "beat 'em up";
  if (has("shoot'em up", 'shoot em up', 'shmup')) return "shoot 'em up";
  if (has('pinball')) return 'pinball';
  if (has('quiz', 'trivia')) return 'quiz';
  if (has('music', 'dancing', 'rhythm')) return 'musical';
  if (has('educational', 'colouring book', 'coloring', 'learning')) return 'educativo';
  if (has('racing', 'driving', 'motocross', 'rally', 'kart')) return 'corrida';
  if (has('tactical rpg', 'strategy', 'soccer manager', 'real-time strategy', 'turn-based strategy')) return 'estratégia';
  if (has('rpg', 'role-playing', 'role playing')) return 'RPG';
  if (has('board', 'card', 'mahjong', 'shogi', 'chess', 'hanafuda', 'igo', 'gambling', 'pachinko', 'casino', 'table')) return 'tabuleiro/cartas';
  if (has('first person shooter', 'shooter', 'shooting', 'gun', 'lightgun')) return 'tiro';
  if (has('survival horror')) return 'ação/aventura';
  if (has('action') && has('platformer', 'platform', 'plataformer')) return 'ação/plataforma';
  if (has('platformer', 'platform', 'plataformer')) return 'plataforma';
  if (has('sports', 'soccer', 'basketball', 'baseball', 'football', 'tennis', 'golf', 'bowling', 'hockey', 'boxing', 'wrestling', 'fishing', 'snowboard', 'skateboard', 'billiard', 'pool', 'olympic', 'volleyball', 'dodgeball', 'cricket', 'surf', 'skating', 'horse racing', 'horse ride', 'athletics', 'cycling', 'rugby')) return 'esporte';
  if (has('puzzle', 'breakout', 'jigsaw', 'maze', 'tetris')) return 'puzzle';
  if (has('simulation', 'dating', 'breeding', 'constructing', 'building', 'flight simulator', 'train', 'life')) return 'simulação';
  if (has('adventure', 'interactive movie', 'sound novel', 'interactive comic', 'visual novel')) return 'ação/aventura';
  if (has('action')) return 'ação';
  if (has('mini games', 'party')) return null;

  return undefined;
}

const gamedbRaw = JSON.parse(fs.readFileSync(`${SCRATCH}\\gamedb_psx.json`, 'utf8'));
const genreIndex = new Map();
for (const serial of Object.keys(gamedbRaw)) {
  const entry = gamedbRaw[serial];
  const mapped = mapPsxGenres(entry.genre);
  if (mapped === undefined) continue;

  const candidates = [];
  const addCandidate = (rawName) => {
    if (!rawName) return;
    candidates.push(rawName);
    candidates.push(rawName.replace(/^([^,(]+),\s*The\b/i, 'The $1'));
    const noPrefix = rawName.replace(/^(?:Disney(?:'s|\s*-\s*Pixar|\s*\/\s*Pixar)?|Pixar(?:'s)?|Tom Clancy's|Sid Meier's|EA Sports|Konami's|Namco's|Capcom's)\s+/i, '').trim();
    if (noPrefix && noPrefix !== rawName) candidates.push(noPrefix);
  };
  if (entry.title) addCandidate(entry.title);
  if (entry.release_name) {
    const cleanRel = entry.release_name.replace(/\s*\([^)]*\)/g, '').trim();
    addCandidate(cleanRel);
  }

  for (const name of candidates) {
    for (const k of normKeys(name)) {
      // Prefer non-null specific genre if multiple discs disagree, otherwise store first
      if (!genreIndex.has(k) || (genreIndex.get(k) === null && mapped !== null)) {
        genreIndex.set(k, mapped);
      }
    }
  }
}

// ----------------------------------------------------------------------------
// 2. PARSE ALL WIKIPEDIA PS1 TABLES (A-L and M-Z)
// ----------------------------------------------------------------------------
const wikiAL = JSON.parse(fs.readFileSync(`${SCRATCH}\\wiki_ps1_al.json`, 'utf8')).parse.wikitext['*'];
const wikiMZ = JSON.parse(fs.readFileSync(`${SCRATCH}\\wiki_ps1_mz.json`, 'utf8')).parse.wikitext['*'];

const rawCatalog = [];

function parsePs1Table(sectionText, tableId, tipoLancamento, forceNullType = false) {
  if (!sectionText) return;
  const tbl = getTableById(sectionText, tableId);
  for (const c of splitWikiTableRows(tbl)) {
    if (c.length < 6) continue;
    const { titulo, titulo_alternativo, allNames } = parseTitleAndAlt(c[0]);
    if (!titulo || /^Title$/i.test(titulo)) continue;

    const dev = (cleanWikiText(c[1]) || 'Desconhecida').slice(0, 100);
    const pub = (cleanWikiText(c[2]) || 'Desconhecida').slice(0, 100);
    // Wikipedia PS1 columns: Japan (3), Europe/PAL (4), North America (5)
    const jp = cleanDate(c[3]);
    const pal = cleanDate(c[4]);
    const na = cleanDate(c[5]);

    const regioesArr = [];
    if (jp) regioesArr.push('JP');
    if (na) regioesArr.push('NA');
    if (pal) regioesArr.push('PAL');

    let sistema;
    if (jp && (na || pal)) sistema = 'PlayStation 1 (Multirregião)';
    else if (jp) sistema = 'PlayStation 1 (Japão)';
    else if (na || pal) sistema = 'PlayStation 1 (Ocidente NA/PAL)';
    else sistema = 'PlayStation 1';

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
      tipo_lancamento: tipoLancamento,
      ano: years.length ? Math.min(...years) : null,
      forceNullType,
    });
  }
}

parsePs1Table(getSection(wikiAL, /==\s*Games list \(A–L\)\s*==/), 'softwarelist', 'Oficial Retail', false);
parsePs1Table(getSection(wikiMZ, /==\s*Games list \(M–Z\)\s*==/), 'softwarelist', 'Oficial Retail', false);
parsePs1Table(getSection(wikiAL, /==\s*Applications List \(A-L\)\s*==/), 'applist', 'Software Não-Jogo', true);
parsePs1Table(getSection(wikiMZ, /==\s*Applications List \(M-Z\)\s*==/), 'applist', 'Software Não-Jogo', true);
parsePs1Table(getSection(wikiAL, /==\s*Bundles List \(A-L\)\s*==/), 'bundlelist', 'Coletânea / Bundle', true);
parsePs1Table(getSection(wikiMZ, /==\s*Bundles List \(M-Z\)\s*==/), 'bundlelist', 'Coletânea / Bundle', true);

// ----------------------------------------------------------------------------
// 3. MERGE WITH OUR 143 HAND-CURATED PS1 GAMES (ZERO DUPLICATES!)
// ----------------------------------------------------------------------------
const curatedList = [
  ...ps1Lote01Luta,
  ...ps1Lote02Acao,
  ...ps1Lote03Classicos,
  ...ps1Lote04LutaExtra,
  ...ps1Lote05PlataformaAcao,
  ...ps1Lote06RpgEstrategia,
  ...ps1Lote07CorridaEsporteTiro,
  ...ps1Lote08UniaoGamers,
  ...ps1Lote09RevolutionArena,
  ...ps1Lote10FinalFaqs,
];

const CURATED_ALIASES = {
  'tekken-3-ps1': ['Tekken 3'],
  'mortal-kombat-trilogy-ps1': ['Mortal Kombat Trilogy'],
  'street-fighter-alpha-3-ps1': ['Street Fighter Alpha 3', 'Street Fighter Zero 3'],
  'marvel-vs-capcom-ps1': ['Marvel vs. Capcom: Clash of Super Heroes', 'Marvel vs. Capcom: Clash of Super Heroes EX Edition'],
  'bloody-roar-2-ps1': ['Bloody Roar II', 'Bloody Roar 2', 'Bloody Roar II: Bringer of the New Age', 'Bloody Roar 2: The New Breed'],
  'soul-blade-ps1': ['Soul Blade', 'Soul Edge'],
  'rival-schools-ps1': ['Rival Schools', 'Rival Schools: United by Fate', 'Shiritsu Justice Gakuen: Legion of Heroes'],
  'darkstalkers-3-ps1': ['Darkstalkers 3', 'Vampire Savior: EX Edition'],
  'castlevania-symphony-of-the-night-ps1': ['Castlevania: Symphony of the Night', 'Akumajou Dracula X: Gekka no Yasoukyoku'],
  'metal-gear-solid-ps1': ['Metal Gear Solid'],
  'resident-evil-ps1': ['Resident Evil', 'Biohazard'],
  'resident-evil-2-ps1': ['Resident Evil 2', 'Biohazard 2'],
  'resident-evil-3-nemesis-ps1': ['Resident Evil 3: Nemesis', 'Biohazard 3: Last Escape'],
  'silent-hill-ps1': ['Silent Hill'],
  'dino-crisis-ps1': ['Dino Crisis'],
  'crash-bandicoot-ps1': ['Crash Bandicoot'],
  'crash-bandicoot-3-warped-ps1': ['Crash Bandicoot: Warped', 'Crash Bandicoot 3: Warped'],
  'spyro-the-dragon-ps1': ['Spyro the Dragon'],
  'tomb-raider-ps1': ['Tomb Raider'],
  'mega-man-x4-ps1': ['Mega Man X4', 'Rockman X4'],
  'final-fantasy-vii-ps1': ['Final Fantasy VII'],
  'final-fantasy-viii-ps1': ['Final Fantasy VIII'],
  'final-fantasy-ix-ps1': ['Final Fantasy IX'],
  'final-fantasy-tactics-ps1': ['Final Fantasy Tactics'],
  'chrono-cross-ps1': ['Chrono Cross'],
  'digimon-world-ps1': ['Digimon World'],
  'crash-team-racing-ps1': ['Crash Team Racing', 'CTR: Crash Team Racing'],
  'gran-turismo-2-ps1': ['Gran Turismo 2'],
  'driver-ps1': ['Driver', 'Driver: You Are the Wheelman'],
  'need-for-speed-iii-hot-pursuit-ps1': ['Need for Speed III: Hot Pursuit', 'Over Drivin\' III: Hot Pursuit'],
  'twisted-metal-2-ps1': ['Twisted Metal 2', 'Twisted Metal 2: World Tour'],
  'vigilante-8-ps1': ['Vigilante 8'],
  'tony-hawks-pro-skater-2-ps1': ["Tony Hawk's Pro Skater 2"],
  'winning-eleven-2002-ps1': ['World Soccer Winning Eleven 2002', 'ISS Pro Evolution 2', 'Pro Evolution Soccer', 'World Soccer: Winning Eleven 2002', 'Winning Eleven 2002'],
  'yu-gi-oh-forbidden-memories-ps1': ['Yu-Gi-Oh! Forbidden Memories', 'Yu-Gi-Oh! Shin Duel Monsters'],
  'syphon-filter-ps1': ['Syphon Filter'],
  'medal-of-honor-ps1': ['Medal of Honor'],
  'parappa-the-rapper-ps1': ['PaRappa the Rapper'],
  'namco-museum-vol-1-ps1': ['Namco Museum Vol. 1', 'Namco Museum Volume 1'],
  'metal-gear-solid-vr-missions-ps1': [
    'Metal Gear Solid: VR Missions',
    'Metal Gear Solid: Special Missions',
    'Metal Gear Solid: VR Missions, Metal Gear Solid: Special Missions',
  ],
  'rpg-maker-ps1': ['RPG Maker', 'RPG Tsukuru 3'],
  // Lote 04 (Luta Extra)
  'tekken-ps1': ['Tekken'],
  'tekken-2-ps1': ['Tekken 2'],
  'dead-or-alive-ps1': ['Dead or Alive'],
  'bushido-blade-ps1': ['Bushido Blade'],
  'bushido-blade-2-ps1': ['Bushido Blade 2'],
  'bloody-roar-ps1': ['Bloody Roar', 'Bloody Roar: Hyper Beast Duel'],
  'street-fighter-ex-plus-alpha-ps1': ['Street Fighter EX Plus α', 'Street Fighter EX Plus Alpha'],
  'street-fighter-ex2-plus-ps1': ['Street Fighter EX2 Plus'],
  'x-men-vs-street-fighter-ps1': ['X-Men vs. Street Fighter', 'X-Men vs. Street Fighter EX Edition'],
  'marvel-super-heroes-vs-street-fighter-ps1': ['Marvel Super Heroes vs. Street Fighter', 'Marvel Super Heroes vs. Street Fighter EX Edition'],
  'dragon-ball-gt-final-bout-ps1': ['Dragon Ball GT: Final Bout', 'Dragon Ball: Final Bout'],
  'wwf-smackdown-2-know-your-role-ps1': ['WWF SmackDown! 2: Know Your Role'],
  // Lote 05 (Plataforma, Acao, Aventura, Terror)
  'crash-bandicoot-2-ps1': ['Crash Bandicoot 2: Cortex Strikes Back'],
  'crash-bash-ps1': ['Crash Bash', 'Crash Bandicoot Carnival'],
  'spyro-2-riptos-rage-ps1': ["Spyro 2: Ripto's Rage!", 'Spyro 2: Gateway to Glimmer', 'Spyro x Sparx: Tondemo Tours'],
  'spyro-year-of-the-dragon-ps1': ['Spyro: Year of the Dragon'],
  'ape-escape-ps1': ['Ape Escape', 'Saru! Get You!'],
  'medievil-ps1': ['MediEvil'],
  'legacy-of-kain-soul-reaver-ps1': ['Legacy of Kain: Soul Reaver'],
  'spider-man-ps1': ['Spider-Man'],
  'spider-man-2-enter-electro-ps1': ['Spider-Man 2: Enter Electro'],
  'tomb-raider-ii-ps1': ['Tomb Raider II', 'Tomb Raider II: Starring Lara Croft'],
  'tomb-raider-iii-ps1': ['Tomb Raider III', 'Tomb Raider III: Adventures of Lara Croft'],
  'dino-crisis-2-ps1': ['Dino Crisis 2'],
  'parasite-eve-ps1': ['Parasite Eve'],
  'parasite-eve-ii-ps1': ['Parasite Eve II', 'Parasite Eve 2'],
  'tenchu-stealth-assassins-ps1': ['Tenchu: Stealth Assassins', 'Rittai Ninja Katsugeki Tenchu'],
  'mega-man-x5-ps1': ['Mega Man X5', 'Rockman X5'],
  // Lote 06 (RPGs e Estrategia)
  'xenogears-ps1': ['Xenogears'],
  'suikoden-ps1': ['Suikoden', 'Genso Suikoden'],
  'suikoden-ii-ps1': ['Suikoden II', 'Genso Suikoden II'],
  'the-legend-of-dragoon-ps1': ['The Legend of Dragoon', 'Legend of Dragoon'],
  'vagrant-story-ps1': ['Vagrant Story'],
  'breath-of-fire-iii-ps1': ['Breath of Fire III', 'Breath of Fire 3'],
  'breath-of-fire-iv-ps1': ['Breath of Fire IV', 'Breath of Fire 4'],
  'wild-arms-ps1': ['Wild Arms', 'Wild ARMs'],
  'valkyrie-profile-ps1': ['Valkyrie Profile'],
  'legend-of-mana-ps1': ['Legend of Mana', 'Seiken Densetsu: Legend of Mana'],
  'grandia-ps1': ['Grandia'],
  'persona-2-eternal-punishment-ps1': ['Persona 2: Eternal Punishment', 'Persona 2: Batsu'],
  'alundra-ps1': ['Alundra', 'The Adventures of Alundra'],
  'command-and-conquer-red-alert-ps1': ['Command & Conquer: Red Alert'],
  // Lote 07 (Corrida, Esporte, Tiro e Cult)
  'grand-theft-auto-ps1': ['Grand Theft Auto'],
  'grand-theft-auto-2-ps1': ['Grand Theft Auto 2'],
  'driver-2-ps1': ['Driver 2', 'Driver 2: Back on the Streets', 'Driver 2: The Wheelman Is Back'],
  'gran-turismo-ps1': ['Gran Turismo'],
  'r4-ridge-racer-type-4-ps1': ['R4: Ridge Racer Type 4', 'Ridge Racer Type 4'],
  'wipeout-3-ps1': ['Wipeout 3', 'Wip3out'],
  'need-for-speed-high-stakes-ps1': ['Need for Speed: High Stakes', 'Need for Speed: Road Challenge'],
  'road-rash-jailbreak-ps1': ['Road Rash: Jailbreak'],
  'twisted-metal-4-ps1': ['Twisted Metal 4'],
  'vigilante-8-2nd-offense-ps1': ['Vigilante 8: 2nd Offense', 'Vigilante 8: Second Offense'],
  'tony-hawks-pro-skater-ps1': ["Tony Hawk's Pro Skater", "Tony Hawk's Skateboarding"],
  'dave-mirra-freestyle-bmx-ps1': ['Dave Mirra Freestyle BMX'],
  'medal-of-honor-underground-ps1': ['Medal of Honor: Underground'],
  'doom-ps1': ['Doom'],
  'duke-nukem-time-to-kill-ps1': ['Duke Nukem: Time to Kill'],
  'oddworld-abes-oddysee-ps1': ["Oddworld: Abe's Oddysee"],
  'pepsiman-ps1': ['Pepsiman'],
  'mega-man-legends-ps1': ['Mega Man Legends', 'Rockman DASH'],
  // Lote 08 (Uniao Gamers — 6 novos curados)
  'arc-the-lad-iii-ps1': ['Arc the Lad III', 'Arc the Lad 3'],
  'dragon-quest-vii-ps1': ['Dragon Quest VII', 'Dragon Warrior VII'],
  'legend-of-legaia-ps1': ['Legend of Legaia'],
  'mega-man-x6-ps1': ['Mega Man X6', 'Rockman X6'],
  'tales-of-eternia-ps1': ['Tales of Eternia', 'Tales of Destiny II'],
  'wild-arms-2-ps1': ['Wild Arms 2', 'Wild ARMs 2'],
  // Lote 09 (Revolution Arena — 15 novos curados)
  'galerians-ps1': ['Galerians'],
  'the-grinch-ps1': ['The Grinch'],
  'civilization-ps1': ['Civilization', "Sid Meier's Civilization"],
  'mega-man-x3-ps1': ['Mega Man X3', 'Rockman X3'],
  'tales-of-phantasia-ps1': ['Tales of Phantasia'],
  'chrono-trigger-ps1': ['Chrono Trigger'],
  'final-fantasy-iv-ps1': ['Final Fantasy IV'],
  'final-fantasy-v-ps1': ['Final Fantasy V'],
  'final-fantasy-vi-ps1': ['Final Fantasy VI'],
  'mortal-kombat-mythologies-sub-zero-ps1': ['Mortal Kombat Mythologies: Sub-Zero'],
  'thunder-force-v-ps1': ['Thunder Force V', 'Thunder Force V: Perfect System'],
  'sol-divide-ps1': ['Sol Divide', 'Sol Divide: Sword of Darkness'],
  'digimon-world-3-ps1': ['Digimon World 3', 'Digimon World 2003'],
  'nightmare-creatures-ii-ps1': ['Nightmare Creatures II', 'Nightmare Creatures 2'],
  'evil-dead-hail-to-the-king-ps1': ['Evil Dead: Hail to the King'],
  // Lote 10 (FinalFAQs — 21 novos curados)
  '007-racing-ps1': ['007 Racing'],
  '007-the-world-is-not-enough-ps1': ['007: The World Is Not Enough'],
  'a-bugs-life-ps1': ["A Bug's Life"],
  'alone-in-the-dark-the-new-nightmare-ps1': ['Alone in the Dark: The New Nightmare'],
  'alundra-2-ps1': ['Alundra 2: A New Legend Begins', 'Alundra 2'],
  'beyond-the-beyond-ps1': ['Beyond the Beyond'],
  'brave-fencer-musashi-ps1': ['Brave Fencer Musashi', 'Brave Fencer Musashiden'],
  'covert-ops-nuclear-dawn-ps1': ['Covert Ops: Nuclear Dawn', 'Chase the Express'],
  'diablo-ps1': ['Diablo'],
  'digimon-world-2-ps1': ['Digimon World 2'],
  'dracula-resurrection-ps1': ['Dracula: Resurrection', 'Dracula: The Resurrection'],
  'dracula-2-the-last-sanctuary-ps1': ['Dracula 2: The Last Sanctuary', 'Dracula: The Last Sanctuary'],
  'dragon-ball-z-legends-ps1': ['Dragon Ball Z: Idainaru Dragon Ball Densetsu', 'Dragon Ball Z: Legends', 'Dragon Ball Z: The Legend'],
  'dragon-quest-iv-ps1': ['Dragon Quest IV', 'Dragon Quest IV: Michibikareshi Monotachi'],
  'fear-effect-ps1': ['Fear Effect'],
  'final-fantasy-i-ps1': ['Final Fantasy I'],
  'mega-man-battle-and-chase-ps1': ['Mega Man: Battle & Chase', 'Rockman: Battle & Chase'],
  'metal-slug-ps1': ['Metal Slug'],
  'resident-evil-survivor-ps1': ['Resident Evil Survivor', 'Resident Evil: Survivor', 'Biohazard Gun Survivor'],
  'tony-hawks-pro-skater-3-ps1': ["Tony Hawk's Pro Skater 3"],
  'tony-hawks-pro-skater-4-ps1': ["Tony Hawk's Pro Skater 4"],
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
  let curatedMatch = null;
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
    let baseSlug = makeSlug(item.titulo) || 'ps1-game';
    if (item.tipo_lancamento === 'Software Não-Jogo') baseSlug = `${baseSlug}-app`.slice(0, 72);
    else if (item.tipo_lancamento === 'Coletânea / Bundle') baseSlug = `${baseSlug}-bundle`.slice(0, 72);
    baseSlug = `${baseSlug}-ps1`.slice(0, 76);

    slug = baseSlug;
    let suffix = 2;
    while (usedSlugs.has(slug)) {
      slug = `${baseSlug.slice(0, 73)}-${suffix++}`;
    }

    if (item.forceNullType) {
      tipo_jogo = null;
    } else {
      let found = undefined;
      for (const n of item.allNames) {
        for (const k of normKeys(n)) {
          if (genreIndex.has(k)) {
            found = genreIndex.get(k);
            break;
          }
        }
        if (found !== undefined) break;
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
    titulo_alternativo: curatedMatch
      ? (curatedMatch.titulo_alternativo || item.titulo_alternativo)
      : item.titulo_alternativo,
    tipo_jogo,
    sistema: item.sistema,
    regioes: item.regioes || (curatedMatch ? curatedMatch.regioes : null),
    tipo_lancamento: item.tipo_lancamento,
    ano: curatedMatch ? (item.ano || curatedMatch.ano) : item.ano,
    lancamento_jp: item.lancamento_jp || (curatedMatch ? curatedMatch.lancamento_jp : null),
    lancamento_na: item.lancamento_na || (curatedMatch ? curatedMatch.lancamento_na : null),
    lancamento_pal: item.lancamento_pal || (curatedMatch ? curatedMatch.lancamento_pal : null),
    dev: curatedMatch ? curatedMatch.dev : item.dev,
    pub: curatedMatch ? curatedMatch.pub : item.pub,
    jogadores,
    descricao,
  });
}

const unmatchedCurated = curatedList
  .filter((c) => !matchedCuratedSlugs.has(c.slug))
  .map((c) => ({ slug: c.slug, titulo: c.titulo }));

for (const c of curatedList) {
  if (!matchedCuratedSlugs.has(c.slug)) {
    finalCatalog.push({
      slug: c.slug,
      curated_slug: c.slug,
      titulo: c.titulo,
      titulo_alternativo: c.titulo_alternativo || null,
      tipo_jogo: c.tipo_jogo,
      sistema: 'PlayStation 1 (Multirregião)',
      regioes: c.regioes,
      tipo_lancamento: c.tipo_lancamento || 'Oficial Retail',
      ano: c.ano,
      lancamento_jp: c.lancamento_jp,
      lancamento_na: c.lancamento_na,
      lancamento_pal: c.lancamento_pal,
      dev: c.dev,
      pub: c.pub,
      jogadores: c.jogadores,
      descricao: c.descricao,
    });
  }
}

finalCatalog.sort((a, b) => a.titulo.localeCompare(b.titulo, 'pt-BR', { sensitivity: 'base' }));
finalCatalog.forEach((g, idx) => { g.id = idx + 1; });

fs.writeFileSync(
  path.join(WORKSPACE, 'data', 'catalogo_completo_ps1.json'),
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
    /&19\d\d/.test(g.lancamento_jp || '') ||
    /&19\d\d/.test(g.lancamento_na || '') ||
    /&19\d\d/.test(g.lancamento_pal || '')
);

console.log(
  JSON.stringify(
    {
      total_games_ps1: finalCatalog.length,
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
