import fs from 'node:fs';
import path from 'node:path';
import zlib from 'node:zlib';
import { fileURLToPath } from 'node:url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const WORKSPACE = path.resolve(__dirname, '..');

const catalog = JSON.parse(
  fs.readFileSync(path.join(WORKSPACE, 'data', 'catalogo_completo_snes_sfc.json'), 'utf8')
);

// ----------------------------------------------------------------------------
// 1. EXPORT CSV (UTF-8 BOM, semicolon delimiter for PT-BR Excel compatibility)
// ----------------------------------------------------------------------------
function csvCell(val) {
  if (val === null || val === undefined) return '';
  const s = String(val).replace(/\r?\n/g, ' ');
  if (/[;"\n\r]/.test(s)) {
    return `"${s.replace(/"/g, '""')}"`;
  }
  return s;
}

const headers = [
  'ID',
  'Nome do Jogo',
  'Título Alternativo (JP / PAL / NA)',
  'Tipo do Jogo',
  'Sistema',
  'Regiões',
  'Tipo de Lançamento',
  'Ano',
  'Lançamento JP',
  'Lançamento NA',
  'Lançamento PAL',
  'Desenvolvedora',
  'Publicadora',
  'Guias/Macetes na Base',
];

function gameToRow(g) {
  return [
    g.id,
    g.titulo,
    g.titulo_alternativo || '',
    g.tipo_jogo === null ? 'NULL' : g.tipo_jogo,
    g.sistema,
    g.regioes || '',
    g.tipo_lancamento,
    g.ano === null ? '' : g.ano,
    g.lancamento_jp || '',
    g.lancamento_na || '',
    g.lancamento_pal || '',
    g.dev,
    g.pub,
    g.curated_slug ? 'Sim' : 'Não',
  ];
}

const csvLines = [headers.map(csvCell).join(';')];
for (const g of catalog) {
  csvLines.push(gameToRow(g).map(csvCell).join(';'));
}
const csvPath = path.join(WORKSPACE, 'planilha_jogos_snes_super_famicom.csv');
fs.writeFileSync(csvPath, '\uFEFF' + csvLines.join('\r\n') + '\r\n', 'utf8');

// ----------------------------------------------------------------------------
// 2. PURE-JS OOXML (.xlsx) GENERATOR (ZERO DEPENDENCIES)
// ----------------------------------------------------------------------------
function xmlEscape(val) {
  return String(val ?? '')
    .replace(/[\x00-\x08\x0B\x0C\x0E-\x1F\uFFFE\uFFFF]/g, '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&apos;');
}

function colName(idx) {
  let n = idx + 1;
  let s = '';
  while (n > 0) {
    const r = (n - 1) % 26;
    s = String.fromCharCode(65 + r) + s;
    n = Math.floor((n - 1) / 26);
  }
  return s;
}

function buildWorksheetXml({ headers: sheetHeaders, rows, colWidths, freezeHeader = true, autoFilter = true }) {
  const numCols = sheetHeaders.length;
  const lastCol = colName(numCols - 1);
  const lastRow = rows.length + 1;

  const colsXml = colWidths
    .map((w, i) => `<col min="${i + 1}" max="${i + 1}" width="${w}" customWidth="1"/>`)
    .join('');

  const xmlRows = [];

  // Header row (style 1 = bold white on dark navy)
  const headerCells = sheetHeaders
    .map((h, cIdx) => {
      const ref = `${colName(cIdx)}1`;
      return `<c r="${ref}" t="inlineStr" s="1"><is><t>${xmlEscape(h)}</t></is></c>`;
    })
    .join('');
  xmlRows.push(`<row r="1" ht="22" customHeight="1">${headerCells}</row>`);

  // Data rows
  for (let rIdx = 0; rIdx < rows.length; rIdx++) {
    const rNum = rIdx + 2;
    const row = rows[rIdx];
    const isAlt = rIdx % 2 === 1;
    const cells = row
      .map((val, cIdx) => {
        const ref = `${colName(cIdx)}${rNum}`;
        if (typeof val === 'number' && Number.isFinite(val)) {
          const styleId = isAlt ? 3 : 2;
          return `<c r="${ref}" s="${styleId}"><v>${val}</v></c>`;
        }
        const str = val === null || val === undefined ? '' : String(val);
        if (!str) {
          const styleId = isAlt ? 3 : 2;
          return `<c r="${ref}" s="${styleId}"/>`;
        }
        const styleId = str === 'NULL' ? 4 : isAlt ? 3 : 2;
        return `<c r="${ref}" t="inlineStr" s="${styleId}"><is><t>${xmlEscape(str)}</t></is></c>`;
      })
      .join('');
    xmlRows.push(`<row r="${rNum}">${cells}</row>`);
  }

  const sheetViews = freezeHeader
    ? `<sheetViews><sheetView workbookViewId="0"><pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" state="frozen"/></sheetView></sheetViews>`
    : `<sheetViews><sheetView workbookViewId="0"/></sheetViews>`;

  const filterXml = autoFilter ? `<autoFilter ref="A1:${lastCol}${lastRow}"/>` : '';

  return `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
  <dimension ref="A1:${lastCol}${lastRow}"/>
  ${sheetViews}
  <sheetFormatPr defaultRowHeight="18"/>
  <cols>${colsXml}</cols>
  <sheetData>
    ${xmlRows.join('\n    ')}
  </sheetData>
  ${filterXml}
</worksheet>`;
}

// Summary data for Sheet 3
const bySystem = new Map();
const byLanc = new Map();
const byGenre = new Map();
for (const g of catalog) {
  bySystem.set(g.sistema, (bySystem.get(g.sistema) || 0) + 1);
  byLanc.set(g.tipo_lancamento, (byLanc.get(g.tipo_lancamento) || 0) + 1);
  const gk = g.tipo_jogo === null ? 'NULL' : g.tipo_jogo;
  byGenre.set(gk, (byGenre.get(gk) || 0) + 1);
}

const summaryRows = [
  ['TOTAL GERAL', 'Todos os jogos SNES & Super Famicom', catalog.length],
  ['COM GUIAS/MACETES', 'Jogos com poderes, macetes, detonados e tutoriais na base MySQL', catalog.filter((g) => g.curated_slug).length],
  ['SEM CATEGORIA (NULL)', 'Jogos com tipo_jogo = NULL', catalog.filter((g) => g.tipo_jogo === null).length],
  ['', '', ''],
  ['POR SISTEMA', 'Sistema / Plataforma', 'Quantidade'],
  ...[...bySystem.entries()].sort((a, b) => b[1] - a[1]).map(([k, v]) => ['Sistema', k, v]),
  ['', '', ''],
  ['POR TIPO DE LANÇAMENTO', 'Classificação de Lançamento', 'Quantidade'],
  ...[...byLanc.entries()].sort((a, b) => b[1] - a[1]).map(([k, v]) => ['Lançamento', k, v]),
  ['', '', ''],
  ['POR TIPO DE JOGO (GÊNERO)', 'Categoria / Gênero', 'Quantidade'],
  ...[...byGenre.entries()].sort((a, b) => b[1] - a[1]).map(([k, v]) => ['Tipo de Jogo', k, v]),
];

const fightingGames = catalog.filter((g) => g.tipo_jogo === 'luta');
const mainColWidths = [7, 44, 38, 18, 26, 14, 28, 8, 14, 14, 14, 28, 30, 22];

const sheet1Xml = buildWorksheetXml({
  headers,
  rows: catalog.map(gameToRow),
  colWidths: mainColWidths,
});

const sheet2Xml = buildWorksheetXml({
  headers,
  rows: fightingGames.map(gameToRow),
  colWidths: mainColWidths,
});

const sheet3Xml = buildWorksheetXml({
  headers: ['Agrupamento', 'Descrição', 'Total de Jogos'],
  rows: summaryRows,
  colWidths: [28, 52, 18],
  freezeHeader: true,
  autoFilter: false,
});

const stylesXml = `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
  <fonts count="3">
    <font><sz val="11"/><name val="Calibri"/></font>
    <font><b/><sz val="11"/><color rgb="FFFFFFFF"/><name val="Calibri"/></font>
    <font><i/><sz val="11"/><color rgb="FF666666"/><name val="Calibri"/></font>
  </fonts>
  <fills count="4">
    <fill><patternFill patternType="none"/></fill>
    <fill><patternFill patternType="gray125"/></fill>
    <fill><patternFill patternType="solid"><fgColor rgb="FF1F4E78"/><bgColor indexed="64"/></patternFill></fill>
    <fill><patternFill patternType="solid"><fgColor rgb="FFF2F6FC"/><bgColor indexed="64"/></patternFill></fill>
  </fills>
  <borders count="2">
    <border><left/><right/><top/><bottom/><diagonal/></border>
    <border>
      <left style="thin"><color rgb="FFD9E1F2"/></left>
      <right style="thin"><color rgb="FFD9E1F2"/></right>
      <top style="thin"><color rgb="FFD9E1F2"/></top>
      <bottom style="thin"><color rgb="FFD9E1F2"/></bottom>
      <diagonal/>
    </border>
  </borders>
  <cellStyleXfs count="1">
    <xf numFmtId="0" fontId="0" fillId="0" borderId="0"/>
  </cellStyleXfs>
  <cellXfs count="5">
    <xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>
    <xf numFmtId="0" fontId="1" fillId="2" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment vertical="center"/></xf>
    <xf numFmtId="0" fontId="0" fillId="0" borderId="1" xfId="0" applyBorder="1"/>
    <xf numFmtId="0" fontId="0" fillId="3" borderId="1" xfId="0" applyFill="1" applyBorder="1"/>
    <xf numFmtId="0" fontId="2" fillId="0" borderId="1" xfId="0" applyFont="1" applyBorder="1"/>
  </cellXfs>
</styleSheet>`;

const contentTypesXml = `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml" ContentType="application/xml"/>
  <Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>
  <Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>
  <Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
  <Override PartName="/xl/worksheets/sheet2.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
  <Override PartName="/xl/worksheets/sheet3.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
</Types>`;

const rootRelsXml = `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>
</Relationships>`;

const workbookXml = `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <sheets>
    <sheet name="Todos os Jogos (${catalog.length})" sheetId="1" r:id="rId1"/>
    <sheet name="Jogos de Luta (${fightingGames.length})" sheetId="2" r:id="rId2"/>
    <sheet name="Resumo Estatistico" sheetId="3" r:id="rId3"/>
  </sheets>
</workbook>`;

const workbookRelsXml = `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>
  <Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet2.xml"/>
  <Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet3.xml"/>
  <Relationship Id="rId4" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>
</Relationships>`;

// Pure JS ZIP builder (deflate level 6 + CRC32)
const crcTable = new Uint32Array(256);
for (let i = 0; i < 256; i++) {
  let c = i;
  for (let k = 0; k < 8; k++) c = (c & 1) ? (0xedb88320 ^ (c >>> 1)) : (c >>> 1);
  crcTable[i] = c >>> 0;
}
function crc32(buf) {
  let c = 0xffffffff;
  for (let i = 0; i < buf.length; i++) c = crcTable[(c ^ buf[i]) & 0xff] ^ (c >>> 8);
  return (c ^ 0xffffffff) >>> 0;
}

function buildZip(entries) {
  const localParts = [];
  const centralParts = [];
  let offset = 0;

  for (const { name, content } of entries) {
    const nameBuf = Buffer.from(name, 'utf8');
    const rawBuf = Buffer.isBuffer(content) ? content : Buffer.from(content, 'utf8');
    const compBuf = zlib.deflateRawSync(rawBuf, { level: 6 });
    const crc = crc32(rawBuf);

    const localHeader = Buffer.alloc(30);
    localHeader.writeUInt32LE(0x04034b50, 0); // signature
    localHeader.writeUInt16LE(20, 4);         // version needed
    localHeader.writeUInt16LE(0, 6);          // flags
    localHeader.writeUInt16LE(8, 8);          // method = deflate
    localHeader.writeUInt16LE(0, 10);         // mod time
    localHeader.writeUInt16LE(0, 12);         // mod date
    localHeader.writeUInt32LE(crc, 14);
    localHeader.writeUInt32LE(compBuf.length, 18);
    localHeader.writeUInt32LE(rawBuf.length, 22);
    localHeader.writeUInt16LE(nameBuf.length, 26);
    localHeader.writeUInt16LE(0, 28);

    localParts.push(localHeader, nameBuf, compBuf);

    const centralHeader = Buffer.alloc(46);
    centralHeader.writeUInt32LE(0x02014b50, 0);
    centralHeader.writeUInt16LE(20, 4);
    centralHeader.writeUInt16LE(20, 6);
    centralHeader.writeUInt16LE(0, 8);
    centralHeader.writeUInt16LE(8, 10);
    centralHeader.writeUInt16LE(0, 12);
    centralHeader.writeUInt16LE(0, 14);
    centralHeader.writeUInt32LE(crc, 16);
    centralHeader.writeUInt32LE(compBuf.length, 20);
    centralHeader.writeUInt32LE(rawBuf.length, 24);
    centralHeader.writeUInt16LE(nameBuf.length, 28);
    centralHeader.writeUInt16LE(0, 30);
    centralHeader.writeUInt16LE(0, 32);
    centralHeader.writeUInt16LE(0, 34);
    centralHeader.writeUInt16LE(0, 36);
    centralHeader.writeUInt32LE(0, 38);
    centralHeader.writeUInt32LE(offset, 42);

    centralParts.push(centralHeader, nameBuf);
    offset += localHeader.length + nameBuf.length + compBuf.length;
  }

  const centralBuf = Buffer.concat(centralParts);
  const eocd = Buffer.alloc(22);
  eocd.writeUInt32LE(0x06054b50, 0);
  eocd.writeUInt16LE(0, 4);
  eocd.writeUInt16LE(0, 6);
  eocd.writeUInt16LE(entries.length, 8);
  eocd.writeUInt16LE(entries.length, 10);
  eocd.writeUInt32LE(centralBuf.length, 12);
  eocd.writeUInt32LE(offset, 16);
  eocd.writeUInt16LE(0, 20);

  return Buffer.concat([...localParts, centralBuf, eocd]);
}

const xlsxBuf = buildZip([
  { name: '[Content_Types].xml', content: contentTypesXml },
  { name: '_rels/.rels', content: rootRelsXml },
  { name: 'xl/workbook.xml', content: workbookXml },
  { name: 'xl/_rels/workbook.xml.rels', content: workbookRelsXml },
  { name: 'xl/styles.xml', content: stylesXml },
  { name: 'xl/worksheets/sheet1.xml', content: sheet1Xml },
  { name: 'xl/worksheets/sheet2.xml', content: sheet2Xml },
  { name: 'xl/worksheets/sheet3.xml', content: sheet3Xml },
]);

const xlsxPath = path.join(WORKSPACE, 'planilha_jogos_snes_super_famicom.xlsx');
fs.writeFileSync(xlsxPath, xlsxBuf);

console.log(
  JSON.stringify(
    {
      csv_file: csvPath,
      csv_bytes: fs.statSync(csvPath).size,
      csv_rows: catalog.length,
      xlsx_file: xlsxPath,
      xlsx_bytes: xlsxBuf.length,
      sheets: [
        `Todos os Jogos (${catalog.length})`,
        `Jogos de Luta (${fightingGames.length})`,
        'Resumo Estatistico',
      ],
    },
    null,
    2
  )
);
