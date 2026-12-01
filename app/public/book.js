// ============================================================================
// LEITOR DE DETONADO EM FORMATO DE LIVRO 3D — ARQUIVO RETRÔ (SNES & PS1)
// Pagina capítulos, imagens retrô, diagramas de rota e notas de chefes em
// folhas duplas com animação realista de virar página nos cantos esq./dir.
// ============================================================================

const ILLUSTRATIONS = {
  bof4: {
    src: '/assets/book/bof4_desert_dragon.jpg',
    caption: 'Ilustração — O acidente do Sandflier no deserto e o despertar do espírito dragão.',
  },
  rpg: {
    src: '/assets/book/rpg_world_sanctum.jpg',
    caption: 'Ilustração — Santuário ancestral, cristais de mana e caminhos para o chefe final.',
  },
  horror: {
    src: '/assets/book/horror_puzzle_manor.jpg',
    caption: 'Ilustração — Corredor nebuloso, piano antigo e medalhões de enigmas clássicos.',
  },
  adventure: {
    src: '/assets/book/retro_adventure_temple.jpg',
    caption: 'Ilustração — Templo antigo, espada lendária no pedestal e segredos ocultos.',
  },
  scifi: {
    src: '/assets/book/sci_fi_mecha_station.jpg',
    caption: 'Ilustração — Hangar militar nevado, corredores de segurança e silhueta mecânica.',
  },
  gothic: {
    src: '/assets/book/castle_gothic_moon.jpg',
    caption: 'Ilustração — Castelo gótico sob lua cheia, vitrais antigos e escadaria de pedra.',
  },
};

const bookState = {
  consoleId: 'snes',
  game: null,
  pages: [],       // Array de objetos { html, label, chapterIndex }
  spreadIndex: 0,  // Desktop: cada spread exibe pages[spreadIndex * 2] (esq) e pages[spreadIndex * 2 + 1] (dir)
  pageIndex: 0,    // Mobile (<= 860px): exibe 1 página nítida por vez
  chapterToSpread: new Map(),
  chapterToPage: new Map(),
  isFlipping: false,
  lastSingleMode: false,
};

function isSinglePageMode() {
  return window.matchMedia('(max-width: 860px)').matches;
}

const dom = {
  backToCatalogLink: document.getElementById('backToCatalogLink'),
  consoleBadge: document.getElementById('consoleBadge'),
  barBookTitle: document.getElementById('barBookTitle'),
  chapterJump: document.getElementById('chapterJump'),
  btnPrev: document.getElementById('btnPrev'),
  btnNext: document.getElementById('btnNext'),
  pageIndicator: document.getElementById('pageIndicator'),
  loadingBanner: document.getElementById('loadingBanner'),
  bookContainer: document.getElementById('bookContainer'),
  bookInstruction: document.getElementById('bookInstruction'),
  stackLeft: document.getElementById('stackLeft'),
  stackRight: document.getElementById('stackRight'),
  bookStage: document.getElementById('bookStage'),
  leftPageSlot: document.getElementById('leftPageSlot'),
  rightPageSlot: document.getElementById('rightPageSlot'),
  flipSheet: document.getElementById('flipSheet'),
  flipFront: document.getElementById('flipFront'),
  flipBack: document.getElementById('flipBack'),
  cornerPrev: document.getElementById('cornerPrev'),
  cornerNext: document.getElementById('cornerNext'),
};

function esc(str) {
  return String(str ?? '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}

function pickPrimaryArt(game) {
  const slug = String(game.slug || '').toLowerCase();
  const title = String(game.titulo || '').toLowerCase();
  const genre = String(game.tipo_jogo || '').toLowerCase();

  if (slug.includes('breath-of-fire') || title.includes('breath of fire')) {
    return ILLUSTRATIONS.bof4;
  }
  if (
    slug.includes('castlevania') ||
    slug.includes('vagrant-story') ||
    slug.includes('medievil') ||
    slug.includes('soul-reaver') ||
    slug.includes('final-fantasy-tactics') ||
    slug.includes('nightmare-creatures') ||
    slug.includes('sol-divide') ||
    slug.includes('mortal-kombat-mythologies') ||
    slug.includes('dracula') ||
    slug.includes('diablo') ||
    slug.includes('valkyrie-profile')
  ) {
    return ILLUSTRATIONS.gothic;
  }
  if (
    slug.includes('metal-gear') ||
    slug.includes('super-metroid') ||
    slug.includes('xenogears') ||
    slug.includes('dino-crisis') ||
    slug.includes('parasite-eve') ||
    slug.includes('mega-man') ||
    slug.includes('doom') ||
    slug.includes('command-and-conquer') ||
    slug.includes('thunder-force') ||
    slug.includes('galerians') ||
    slug.includes('fear-effect') ||
    slug.includes('covert-ops') ||
    slug.includes('007-') ||
    slug.includes('metal-slug')
  ) {
    return ILLUSTRATIONS.scifi;
  }
  if (
    slug.includes('silent-hill') ||
    slug.includes('resident-evil') ||
    slug.includes('evil-dead') ||
    slug.includes('alone-in-the-dark')
  ) {
    return ILLUSTRATIONS.horror;
  }
  if (
    slug.includes('zelda') ||
    slug.includes('alundra') ||
    slug.includes('tomb-raider') ||
    slug.includes('legend-of-mana') ||
    slug.includes('secret-of-mana') ||
    slug.includes('goof-troop') ||
    slug.includes('super-mario-world') ||
    slug.includes('the-grinch') ||
    slug.includes('a-bugs-life') ||
    slug.includes('brave-fencer-musashi') ||
    slug.includes('crash-') ||
    slug.includes('spider-man') ||
    slug.includes('tony-hawks') ||
    genre.includes('aventura') ||
    genre.includes('plataforma')
  ) {
    return ILLUSTRATIONS.adventure;
  }
  return ILLUSTRATIONS.rpg;
}

function pickChapterArt(game, chapterIdx) {
  const primary = pickPrimaryArt(game);
  const pool = [primary];
  for (const key of ['rpg', 'gothic', 'scifi', 'adventure', 'horror', 'bof4']) {
    if (ILLUSTRATIONS[key] !== primary) pool.push(ILLUSTRATIONS[key]);
  }
  return pool[chapterIdx % pool.length];
}

// Gera um diagrama retrô em SVG representando o mapa de rota daquele capítulo
function buildRouteMapSvg(routeText, chapterNumber, consoleId) {
  const nodes = String(routeText || 'Início -> Exploração -> Chefe')
    .split(/\s*(?:->|→|,)\s*/)
    .map((s) => s.trim())
    .filter(Boolean)
    .slice(0, 5);

  if (nodes.length < 2) return '';

  const ink = consoleId === 'ps1' ? '#2c3d4f' : '#4a3619';
  const accent = consoleId === 'ps1' ? '#567391' : '#9a7935';
  const fill = consoleId === 'ps1' ? '#e3eaf2' : '#f1e4c2';

  const width = 460;
  const height = 108;
  const stepX = (width - 76) / Math.max(1, nodes.length - 1);

  const lines = [];
  const circles = [];

  nodes.forEach((label, idx) => {
    const x = Math.round(38 + idx * stepX);
    const y = idx % 2 === 0 ? 44 : 62;

    if (idx < nodes.length - 1) {
      const nx = Math.round(38 + (idx + 1) * stepX);
      const ny = (idx + 1) % 2 === 0 ? 44 : 62;
      lines.push(
        `<line x1="${x}" y1="${y}" x2="${nx}" y2="${ny}" stroke="${accent}" stroke-width="2.2" stroke-dasharray="5 3" />`
      );
    }

    const shortLabel = label.length > 18 ? `${label.slice(0, 17)}…` : label;
    const isLast = idx === nodes.length - 1;
    const textY = idx % 2 === 0 ? 22 : 90;

    circles.push(`
      <g>
        <circle cx="${x}" cy="${y}" r="${isLast ? 11 : 9}" fill="${isLast ? accent : fill}" stroke="${ink}" stroke-width="2" />
        <text x="${x}" y="${y + 3.5}" text-anchor="middle" font-family="Consolas, monospace" font-size="9.5" font-weight="bold" fill="${isLast ? '#ffffff' : ink}">${idx + 1}</text>
        <text x="${x}" y="${textY}" text-anchor="middle" font-family="Trebuchet MS, sans-serif" font-size="9.5" font-weight="bold" fill="${ink}">${esc(shortLabel)}</text>
      </g>
    `);
  });

  return `
    <figure class="book-figure">
      <svg viewBox="0 0 ${width} ${height}" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Mapa de progressão do capítulo ${chapterNumber}">
        <rect x="0" y="0" width="${width}" height="${height}" fill="none" />
        <path d="M8 8 H${width - 8} V${height - 8} H8 Z" fill="none" stroke="${accent}" stroke-opacity="0.35" stroke-width="1" />
        ${lines.join('')}
        ${circles.join('')}
      </svg>
      <figcaption>Fig. ${chapterNumber} — Mapa de Rota do Capítulo: ${esc(routeText)}</figcaption>
    </figure>
  `;
}

// Quebra um bloco longo de texto em unidades de parágrafo/passos
function parseWalkthroughBlocks(text) {
  const rawLines = String(text || '')
    .split(/\n+/)
    .map((l) => l.trim())
    .filter(Boolean);

  const blocks = [];
  for (const line of rawLines) {
    const stepMatch = line.match(/^(\d+\.|\•|-)\s*(.+)$/);
    if (stepMatch) {
      const marker = stepMatch[1];
      const body = stepMatch[2];
      const colonIdx = body.indexOf(':');
      let formatted;
      if (colonIdx > 0 && colonIdx <= 68) {
        formatted = `<strong>${esc(marker)} ${esc(body.slice(0, colonIdx + 1))}</strong>${esc(body.slice(colonIdx + 1))}`;
      } else {
        formatted = `<strong>${esc(marker)}</strong> ${esc(body)}`;
      }
      blocks.push({
        type: 'step',
        weight: Math.max(95, line.length + 32),
        html: `<p class="book-step">${formatted}</p>`,
      });
    } else {
      blocks.push({
        type: 'para',
        weight: Math.max(90, line.length + 26),
        html: `<p class="book-para">${esc(line)}</p>`,
      });
    }
  }
  return blocks;
}

function wrapLeaf(runningLeft, runningRight, bodyHtml, pageNum) {
  return `
    <div class="leaf">
      <div class="leaf-running-head">
        <span>${esc(runningLeft)}</span>
        <span>${esc(runningRight)}</span>
      </div>
      <div class="leaf-body">${bodyHtml}</div>
      <div class="leaf-footer">— ${pageNum} —</div>
    </div>
  `;
}

// Monta todas as folhas do livro (Capa, Sumário, Capítulos ilustrados, Apêndice e Contracapa)
function buildBookPages(game, consoleId) {
  const detonados = [...(game.conteudos?.detonados || [])].sort(
    (a, b) => (a.ordem_secao || 0) - (b.ordem_secao || 0)
  );
  const consoleName = consoleId === 'ps1' ? 'PlayStation 1 (PSX)' : 'Super Nintendo / SFC';
  const coverArt = pickPrimaryArt(game);

  const rawContentPages = []; // Páginas a partir do índice 4 (após Capa + Sumário/Intro)
  const tocEntries = [];
  const chapterStartPage = new Map();

  // 1) Paginar todos os capítulos do detonado
  detonados.forEach((det, idx) => {
    const capNum = idx + 1;
    const startPageNumber = 5 + rawContentPages.length; // Páginas 1-2 capa, 3-4 sumário/intro
    chapterStartPage.set(capNum, startPageNumber);
    tocEntries.push({
      capNum,
      title: det.titulo,
      route: det.parte_ou_mundo,
      dificuldade: det.dificuldade,
      pageNum: startPageNumber,
    });

    const blocks = parseWalkthroughBlocks(det.conteudo_passo_a_passo);
    const showArtOnFirst = idx === 0 || idx % 2 === 0;
    const art = pickChapterArt(game, idx);
    const figureHtml = showArtOnFirst
      ? `
        <figure class="book-figure">
          <img src="${art.src}" alt="${esc(det.titulo)}" loading="lazy" />
          <figcaption>Lâmina ${capNum} — ${esc(det.parte_ou_mundo || art.caption)}</figcaption>
        </figure>
      `
      : buildRouteMapSvg(det.parte_ou_mundo, capNum, consoleId);

    const bannerHtml = `
      <div class="chapter-banner">
        <div class="chapter-eyebrow">
          <span>Capítulo ${capNum} de ${detonados.length}</span>
          <span>Dificuldade: ${esc(det.dificuldade || 'médio')}</span>
        </div>
        <h2 class="chapter-title">${esc(det.titulo)}</h2>
        ${det.parte_ou_mundo ? `<p class="chapter-route">${esc(det.parte_ou_mundo)}</p>` : ''}
      </div>
    `;

    const tipHtml = det.dicas_chefes_ou_segredos
      ? `
        <div class="book-callout">
          <div class="book-callout-title">⚑ Dicas de Chefes, Puzzles &amp; Segredos</div>
          <div>${esc(det.dicas_chefes_ou_segredos)}</div>
        </div>
      `
      : '';

    const PAGE_BUDGET = 1060;
    let currentHtml = bannerHtml + figureHtml;
    let currentWeight = showArtOnFirst ? 560 : 410;

    // Se o capítulo tem blocos, distribui sem transbordar a folha
    for (const blk of blocks) {
      if (currentWeight + blk.weight > PAGE_BUDGET && currentWeight > 280) {
        rawContentPages.push({
          runningLeft: game.titulo,
          runningRight: `Capítulo ${capNum}`,
          bodyHtml: currentHtml,
          chapterIndex: capNum,
        });
        currentHtml = '';
        currentWeight = 0;
      }
      currentHtml += blk.html;
      currentWeight += blk.weight;
    }

    // Se o capítulo teve imagem na 1ª folha e sobrou espaço na última, adiciona mapa de rota opcional
    if (showArtOnFirst && det.parte_ou_mundo && currentWeight + 310 <= PAGE_BUDGET && rawContentPages.length > 0) {
      const routeSvg = buildRouteMapSvg(det.parte_ou_mundo, capNum, consoleId);
      if (routeSvg) {
        currentHtml += routeSvg;
        currentWeight += 260;
      }
    }

    if (tipHtml) {
      const tipWeight = Math.max(180, (det.dicas_chefes_ou_segredos?.length || 0) + 80);
      if (currentWeight + tipWeight > PAGE_BUDGET + 60 && currentWeight > 250) {
        rawContentPages.push({
          runningLeft: game.titulo,
          runningRight: `Capítulo ${capNum}`,
          bodyHtml: currentHtml,
          chapterIndex: capNum,
        });
        currentHtml = tipHtml;
      } else {
        currentHtml += tipHtml;
      }
    }

    rawContentPages.push({
      runningLeft: game.titulo,
      runningRight: `Capítulo ${capNum}`,
      bodyHtml: currentHtml,
      chapterIndex: capNum,
    });
  });

  // 2) Página de Apêndice (Macetes & Comandos essenciais do jogo)
  const macetes = (game.conteudos?.macetes_tela || []).slice(0, 4);
  const poderes = (game.conteudos?.poderes_comandos || []).slice(0, 3);
  if (macetes.length || poderes.length) {
    const appendixParts = [];
    if (macetes.length) {
      appendixParts.push('<h3 class="toc-heading">Apêndice — Macetes &amp; Segredos</h3>');
      for (const m of macetes) {
        appendixParts.push(`
          <div class="appendix-card">
            <h4>★ ${esc(m.nome_macete)}</h4>
            <code class="appendix-code">${esc(m.codigo_ou_sequencia)}</code>
            <p class="appendix-desc">${esc(m.tela_aplicacao)} — ${esc(m.efeito_descricao)}</p>
          </div>
        `);
      }
    } else if (poderes.length) {
      appendixParts.push('<h3 class="toc-heading">Apêndice — Poderes &amp; Habilidades</h3>');
      for (const p of poderes) {
        appendixParts.push(`
          <div class="appendix-card">
            <h4>⚡ ${esc(p.personagem_ou_item)} — ${esc(p.nome_poder)}</h4>
            <code class="appendix-code">${esc(p.comando_botoes)}</code>
            <p class="appendix-desc">${esc(p.efeito_descricao)}</p>
          </div>
        `);
      }
    }

    rawContentPages.push({
      runningLeft: game.titulo,
      runningRight: 'Apêndice de Segredos',
      bodyHtml: appendixParts.join(''),
      chapterIndex: -1,
    });
  }

  // 3) Monta array final de folhas garantindo número PAR de folhas (pares esq/dir)
  const pages = [];

  // Folha 1 (Esquerda da Capa): Ex-Libris / Ficha Editorial
  pages.push({
    chapterIndex: 0,
    html: `
      <div class="ex-libris">
        <div class="ex-libris-box">
          <div class="ex-libris-kicker">EX LIBRIS • BIBLIOTECA RETRÔ</div>
          <h2 class="ex-libris-heading">Guia Estratégico Oficial</h2>
          <p class="book-para" style="text-align:center; margin-bottom:0;">
            Exemplar catalogado na enciclopédia de <strong>${esc(consoleName)}</strong>.
            Este volume reúne o detonado passo a passo, mapas de progressão, estratégias de chefes e segredos de <strong>${esc(game.titulo)}</strong>.
          </p>
          <div class="ex-libris-grid">
            <div class="ex-libris-cell"><strong>Console</strong>${esc(game.sistema || consoleName)}</div>
            <div class="ex-libris-cell"><strong>Gênero</strong>${esc(game.tipo_jogo || 'Clássico')}</div>
            <div class="ex-libris-cell"><strong>Desenvolvedora</strong>${esc(game.desenvolvedora || 'N/D')}</div>
            <div class="ex-libris-cell"><strong>Ano / Regiões</strong>${esc(game.ano_lancamento || 'N/D')} (${esc(game.regioes || 'N/D')})</div>
          </div>
        </div>
        <div style="font-family:var(--font-mono); font-size:0.74rem; color:var(--ink-muted);">
          <span class="cta-desktop">Clique no canto direito da capa ao lado para abrir o livro ▸</span>
          <span class="cta-mobile">Deslize ou toque em Próxima abaixo para abrir o livro ▸</span>
        </div>
      </div>
    `,
  });

  // Folha 2 (Direita da Capa): Capa Ilustrada
  pages.push({
    chapterIndex: 0,
    html: `
      <div class="leaf-cover">
        <div>
          <div class="cover-kicker">${esc(consoleName)} • DETONADO COMPLETO</div>
          <h2 class="cover-title">${esc(game.titulo)}</h2>
          ${game.titulo_alternativo ? `<p class="cover-subtitle">${esc(game.titulo_alternativo)}</p>` : ''}
        </div>

        <div class="cover-art-frame">
          <img src="${coverArt.src}" alt="Capa ilustrada de ${esc(game.titulo)}" />
        </div>

        <div class="cover-footer">
          <div class="cover-meta-pills">
            <span class="cover-pill">${detonados.length} Capítulo(s)</span>
            <span class="cover-pill">${rawContentPages.length + 4} Páginas</span>
            <span class="cover-pill">${esc(game.tipo_jogo || 'Guia')}</span>
          </div>
          <div class="cover-turn-cta">
            <span class="cta-desktop">CLIQUE NO CANTO DIREITO PARA ABRIR ▸</span>
            <span class="cta-mobile">DESLIZE OU TOQUE EM PRÓXIMA ▸</span>
          </div>
        </div>
      </div>
    `,
  });

  // Folha 3: Sumário Interativo (Índice)
  const tocHtml = `
    <h2 class="toc-heading">Sumário do Detonado</h2>
    <p class="book-para" style="font-size:0.82rem; color:var(--ink-sub); margin-bottom:10px;">
      Selecione qualquer capítulo abaixo para folhear diretamente até a página correspondente, ou avance pelo canto direito.
    </p>
    <ul class="toc-list">
      ${tocEntries
        .map(
          (entry) => `
          <li>
            <button type="button" class="toc-item-btn" data-jump-page="${entry.pageNum}">
              <span><strong>Cap. ${entry.capNum}.</strong> ${esc(entry.title)}</span>
              <span class="toc-item-page">p. ${entry.pageNum}</span>
            </button>
          </li>
        `
        )
        .join('')}
    </ul>
  `;
  pages.push({
    chapterIndex: 0,
    html: wrapLeaf(game.titulo, 'Sumário', tocHtml, 3),
  });

  // Folha 4: Introdução & Guia de Sobrevivência (Descrição + Tutorial)
  const firstTutorial = (game.conteudos?.tutoriais || [])[0];
  const introHtml = `
    <h2 class="toc-heading">Sobre esta Aventura</h2>
    <p class="book-para dropcap">${esc(game.descricao || 'Guia completo passo a passo para concluir este clássico.')}</p>
    <figure class="book-figure">
      <img src="${pickChapterArt(game, 1).src}" alt="Ilustração introdutória" />
      <figcaption>${esc(pickChapterArt(game, 1).caption)}</figcaption>
    </figure>
    ${
      firstTutorial
        ? `
        <div class="book-callout">
          <div class="book-callout-title">✎ Preparação: ${esc(firstTutorial.titulo)}</div>
          <div>${esc(firstTutorial.conteudo_tutorial)}</div>
          ${firstTutorial.comandos_relacionados ? `<code class="appendix-code" style="margin-top:6px;">${esc(firstTutorial.comandos_relacionados)}</code>` : ''}
        </div>
      `
        : ''
    }
  `;
  pages.push({
    chapterIndex: 0,
    html: wrapLeaf(game.titulo, 'Introdução', introHtml, 4),
  });

  // Folhas de conteúdo (páginas 5..N)
  rawContentPages.forEach((p, i) => {
    const pageNum = 5 + i;
    pages.push({
      chapterIndex: p.chapterIndex,
      html: wrapLeaf(p.runningLeft, p.runningRight, p.bodyHtml, pageNum),
    });
  });

  // Garante fechamento com Contracapa na folha direita (total sempre par)
  if (pages.length % 2 === 1) {
    // Adiciona Contracapa à direita fechando o par
    pages.push({
      chapterIndex: 999,
      html: buildBackCoverHtml(game, consoleId, consoleName),
    });
  } else {
    // Adiciona folha de Notas do Jogador à esquerda + Contracapa à direita
    const notesPageNum = pages.length + 1;
    pages.push({
      chapterIndex: 999,
      html: wrapLeaf(
        game.titulo,
        'Notas do Explorador',
        `
          <h2 class="toc-heading">Fim do Guia</h2>
          <p class="book-para">
            Parabéns por acompanhar o livro completo de <strong>${esc(game.titulo)}</strong>!
            Você pode voltar a qualquer capítulo usando o seletor no topo ou clicando no canto esquerdo da folha.
          </p>
          <div class="book-callout">
            <div class="book-callout-title">Checklist de Conclusão</div>
            <div>• Total de capítulos neste volume: <strong>${detonados.length}</strong><br/>
            • Macetes cadastrados na ficha: <strong>${game.totais?.macetes_tela || 0}</strong><br/>
            • Poderes &amp; comandos na ficha: <strong>${game.totais?.poderes_comandos || 0}</strong></div>
          </div>
        `,
        notesPageNum
      ),
    });
    pages.push({
      chapterIndex: 999,
      html: buildBackCoverHtml(game, consoleId, consoleName),
    });
  }

  // Mapeia cada capítulo para o índice de spread (desktop) e página exata (mobile)
  const chapterToSpread = new Map();
  const chapterToPage = new Map();
  chapterToSpread.set(0, 0);
  chapterToPage.set(0, pages.length > 1 ? 1 : 0); // No mobile, Capa Ilustrada é a pág. 2 (índice 1)
  for (const [capNum, pageNum] of chapterStartPage.entries()) {
    const pageIdx = pageNum - 1;
    chapterToSpread.set(capNum, Math.floor(pageIdx / 2));
    chapterToPage.set(capNum, pageIdx);
  }

  return { pages, tocEntries, chapterToSpread, chapterToPage };
}

function buildBackCoverHtml(game, consoleId, consoleName) {
  return `
    <div class="leaf-cover">
      <div class="cover-kicker">ARQUIVO RETRÔ • EDIÇÃO DE COLECIONADOR</div>
      <div>
        <h2 class="cover-title">${esc(game.titulo)}</h2>
        <p class="cover-subtitle">Fim do Detonado — ${esc(consoleName)}</p>
      </div>
      <div style="display:flex; flex-direction:column; gap:10px; align-items:center;">
        <button type="button" class="reader-btn" data-jump-spread="0">↺ Voltar à Capa do Livro</button>
        <a href="/?console=${encodeURIComponent(consoleId)}" class="reader-btn reader-btn-primary">← Retornar ao Catálogo</a>
      </div>
      <div class="cover-kicker">OBRIGADO POR LER • PRESS START</div>
    </div>
  `;
}

// ============================================================================
// RENDERIZAÇÃO & ANIMAÇÃO 3D DE TROCA DE PÁGINA
// ============================================================================
function totalSpreads() {
  return Math.max(1, Math.ceil(bookState.pages.length / 2));
}

function getSpreadHtml(spreadIdx) {
  const left = bookState.pages[spreadIdx * 2]?.html || '';
  const right = bookState.pages[spreadIdx * 2 + 1]?.html || '';
  return { left, right };
}

function updateControls() {
  const single = isSinglePageMode();

  if (single) {
    const maxPage = Math.max(0, bookState.pages.length - 1);
    const idx = Math.max(0, Math.min(maxPage, bookState.pageIndex));
    dom.btnPrev.disabled = idx <= 0;
    dom.btnNext.disabled = idx >= maxPage;
    dom.cornerPrev.disabled = true;
    dom.cornerNext.disabled = true;

    if (idx === 0) {
      dom.pageIndicator.textContent = `Ficha (1/${bookState.pages.length})`;
    } else if (idx === 1) {
      dom.pageIndicator.textContent = `Capa (2/${bookState.pages.length})`;
    } else if (idx === maxPage) {
      dom.pageIndicator.textContent = `Contracapa`;
    } else {
      dom.pageIndicator.textContent = `Pág. ${idx + 1} / ${bookState.pages.length}`;
    }

    const activeCap = bookState.pages[idx]?.chapterIndex ?? 0;
    const selectVal = activeCap > 0 && activeCap < 999 ? activeCap : 0;
    if ([...dom.chapterJump.options].some((o) => Number(o.value) === selectVal)) {
      dom.chapterJump.value = String(selectVal);
    }
    return;
  }

  const maxSpread = totalSpreads() - 1;
  const idx = bookState.spreadIndex;

  dom.btnPrev.disabled = idx <= 0;
  dom.btnNext.disabled = idx >= maxSpread;
  dom.cornerPrev.disabled = idx <= 0;
  dom.cornerNext.disabled = idx >= maxSpread;

  if (idx === 0) {
    dom.pageIndicator.textContent = 'Capa';
  } else if (idx === maxSpread) {
    dom.pageIndicator.textContent = `Contracapa`;
  } else {
    const pLeft = idx * 2 + 1;
    const pRight = idx * 2 + 2;
    dom.pageIndicator.textContent = `Págs. ${pLeft}–${pRight} / ${bookState.pages.length}`;
  }

  // Atualiza espessura visual das pilhas de papel na esquerda e direita
  const ratio = maxSpread > 0 ? idx / maxSpread : 0;
  dom.stackLeft.style.width = `${Math.round(4 + ratio * 10)}px`;
  dom.stackRight.style.width = `${Math.round(14 - ratio * 10)}px`;

  // Sincroniza o seletor de capítulo
  const leftChapter = bookState.pages[idx * 2]?.chapterIndex ?? 0;
  const rightChapter = bookState.pages[idx * 2 + 1]?.chapterIndex ?? 0;
  const activeCap = leftChapter > 0 && leftChapter < 999
    ? leftChapter
    : rightChapter > 0 && rightChapter < 999
      ? rightChapter
      : 0;
  if ([...dom.chapterJump.options].some((o) => Number(o.value) === activeCap)) {
    dom.chapterJump.value = String(activeCap);
  }
}

function renderSinglePage(pageIdx, direction = '') {
  const maxPage = Math.max(0, bookState.pages.length - 1);
  const safeIdx = Math.max(0, Math.min(maxPage, pageIdx));
  bookState.pageIndex = safeIdx;
  bookState.spreadIndex = Math.floor(safeIdx / 2);

  dom.leftPageSlot.innerHTML = bookState.pages[safeIdx]?.html || '';
  dom.rightPageSlot.innerHTML = '';

  if (direction) {
    dom.leftPageSlot.classList.remove('mobile-turn-next', 'mobile-turn-prev');
    void dom.leftPageSlot.offsetWidth;
    dom.leftPageSlot.classList.add(direction === 'prev' ? 'mobile-turn-prev' : 'mobile-turn-next');
  }

  updateControls();
}

function renderStaticSpread(spreadIdx) {
  if (isSinglePageMode()) {
    const targetPage = spreadIdx === 0 && bookState.pages.length > 1 ? 1 : spreadIdx * 2;
    renderSinglePage(targetPage);
    return;
  }
  const { left, right } = getSpreadHtml(spreadIdx);
  dom.leftPageSlot.innerHTML = left;
  dom.rightPageSlot.innerHTML = right;
  bookState.spreadIndex = spreadIdx;
  bookState.pageIndex = spreadIdx * 2;
  updateControls();
}

function turnToPage(targetPage, direction) {
  const maxPage = Math.max(0, bookState.pages.length - 1);
  const safeTarget = Math.max(0, Math.min(maxPage, targetPage));
  if (safeTarget === bookState.pageIndex) return;
  const dir = direction || (safeTarget > bookState.pageIndex ? 'next' : 'prev');
  renderSinglePage(safeTarget, dir);
  window.scrollTo({ top: 0, behavior: 'smooth' });
}

function turnToSpread(targetSpread, direction) {
  if (isSinglePageMode()) {
    const targetPage = targetSpread === 0 && bookState.pages.length > 1 ? 1 : targetSpread * 2;
    turnToPage(targetPage, direction);
    return;
  }

  const maxSpread = totalSpreads() - 1;
  const safeTarget = Math.max(0, Math.min(maxSpread, targetSpread));
  if (safeTarget === bookState.spreadIndex || bookState.isFlipping) return;

  const dir = direction || (safeTarget > bookState.spreadIndex ? 'next' : 'prev');
  const current = getSpreadHtml(bookState.spreadIndex);
  const next = getSpreadHtml(safeTarget);

  bookState.isFlipping = true;

  // Prepara a folha animada 3D
  dom.flipSheet.className = `flip-sheet dir-${dir}`;
  if (dir === 'next') {
    // Folha vira da direita para a esquerda:
    // Frente = direita atual | Verso = esquerda nova | Abaixo (direita) já mostra direita nova
    dom.flipFront.innerHTML = current.right;
    dom.flipBack.innerHTML = next.left;
    dom.rightPageSlot.innerHTML = next.right;
  } else {
    // Folha vira da esquerda para a direita:
    // Frente = esquerda atual | Verso = direita nova | Abaixo (esquerda) já mostra esquerda nova
    dom.flipFront.innerHTML = current.left;
    dom.flipBack.innerHTML = next.right;
    dom.leftPageSlot.innerHTML = next.left;
  }

  dom.flipSheet.classList.remove('hidden');

  let finished = false;
  const finishFlip = () => {
    if (finished) return;
    finished = true;
    dom.flipSheet.removeEventListener('transitionend', onEnd);
    dom.leftPageSlot.innerHTML = next.left;
    dom.rightPageSlot.innerHTML = next.right;
    dom.flipSheet.className = 'flip-sheet hidden';
    dom.flipFront.innerHTML = '';
    dom.flipBack.innerHTML = '';
    bookState.spreadIndex = safeTarget;
    bookState.isFlipping = false;
    updateControls();
  };

  const onEnd = (ev) => {
    if (ev.target === dom.flipSheet && ev.propertyName === 'transform') {
      finishFlip();
    }
  };

  dom.flipSheet.addEventListener('transitionend', onEnd);

  // Duplo rAF garante que o navegador registre o estado inicial rotateY(0deg) antes de animar
  requestAnimationFrame(() => {
    requestAnimationFrame(() => {
      dom.flipSheet.classList.add('is-turning');
    });
  });

  // Fallback de segurança caso transitionend não dispare (ex.: aba em segundo plano)
  setTimeout(finishFlip, 820);
}

function nextSpread() {
  if (isSinglePageMode()) {
    turnToPage(bookState.pageIndex + 1, 'next');
    return;
  }
  turnToSpread(bookState.spreadIndex + 1, 'next');
}

function prevSpread() {
  if (isSinglePageMode()) {
    turnToPage(bookState.pageIndex - 1, 'prev');
    return;
  }
  turnToSpread(bookState.spreadIndex - 1, 'prev');
}

// ============================================================================
// INICIALIZAÇÃO E EVENTOS
// ============================================================================
function populateChapterSelect(tocEntries) {
  const opts = ['<option value="0">Capa &amp; Sumário</option>'];
  for (const entry of tocEntries) {
    const shortTitle = entry.title.length > 44 ? `${entry.title.slice(0, 43)}…` : entry.title;
    opts.push(`<option value="${entry.capNum}">Cap. ${entry.capNum}: ${esc(shortTitle)}</option>`);
  }
  dom.chapterJump.innerHTML = opts.join('');
}

function bindBookEvents() {
  dom.btnNext.addEventListener('click', nextSpread);
  dom.btnPrev.addEventListener('click', prevSpread);
  dom.cornerNext.addEventListener('click', nextSpread);
  dom.cornerPrev.addEventListener('click', prevSpread);

  dom.chapterJump.addEventListener('change', () => {
    const cap = Number(dom.chapterJump.value);
    if (isSinglePageMode()) {
      const targetPage = bookState.chapterToPage.get(cap) ?? 0;
      turnToPage(targetPage);
      return;
    }
    const target = bookState.chapterToSpread.get(cap) ?? 0;
    turnToSpread(target);
  });

  // Cliques nos botões internos das páginas (Sumário interativo e Contracapa)
  dom.bookStage.addEventListener('click', (e) => {
    const jumpPageBtn = e.target.closest('[data-jump-page]');
    if (jumpPageBtn) {
      const pageNum = Number(jumpPageBtn.dataset.jumpPage);
      if (isSinglePageMode()) {
        turnToPage(pageNum - 1);
      } else {
        const targetSpread = Math.floor((pageNum - 1) / 2);
        turnToSpread(targetSpread);
      }
      return;
    }

    const jumpSpreadBtn = e.target.closest('[data-jump-spread]');
    if (jumpSpreadBtn) {
      turnToSpread(Number(jumpSpreadBtn.dataset.jumpSpread));
    }
  });

  // Adapta automaticamente caso o usuário gire o smartphone entre retrato e paisagem
  window.addEventListener('resize', () => {
    const nowSingle = isSinglePageMode();
    if (nowSingle === bookState.lastSingleMode || !bookState.pages.length) return;
    bookState.lastSingleMode = nowSingle;
    if (nowSingle) {
      renderSinglePage(bookState.pageIndex);
    } else {
      renderStaticSpread(Math.floor(bookState.pageIndex / 2));
    }
  });

  // Gestos de deslizar (swipe esquerda/direita) para leitura em smartphone
  let touchStartX = 0;
  let touchStartY = 0;
  dom.bookStage.addEventListener(
    'touchstart',
    (e) => {
      if (e.touches.length !== 1) return;
      touchStartX = e.touches[0].clientX;
      touchStartY = e.touches[0].clientY;
    },
    { passive: true }
  );
  dom.bookStage.addEventListener(
    'touchend',
    (e) => {
      if (!e.changedTouches.length) return;
      const dx = e.changedTouches[0].clientX - touchStartX;
      const dy = e.changedTouches[0].clientY - touchStartY;
      if (Math.abs(dx) > 55 && Math.abs(dx) > Math.abs(dy) * 1.4) {
        if (dx < 0) nextSpread();
        else prevSpread();
      }
    },
    { passive: true }
  );

  // Navegação pelo teclado (← e →)
  document.addEventListener('keydown', (e) => {
    if (e.target && (e.target.tagName === 'SELECT' || e.target.tagName === 'INPUT')) return;
    if (e.key === 'ArrowRight' || e.key === 'PageDown') {
      e.preventDefault();
      nextSpread();
    } else if (e.key === 'ArrowLeft' || e.key === 'PageUp') {
      e.preventDefault();
      prevSpread();
    } else if (e.key === 'Home') {
      e.preventDefault();
      turnToSpread(0, 'prev');
    } else if (e.key === 'End') {
      e.preventDefault();
      turnToSpread(totalSpreads() - 1, 'next');
    }
  });
}

async function initBook() {
  const params = new URLSearchParams(window.location.search);
  const consoleId = (params.get('console') || 'snes').toLowerCase() === 'ps1' ? 'ps1' : 'snes';
  const slug = params.get('slug') || '';
  const initialCap = Number(params.get('cap') || 0);

  bookState.consoleId = consoleId;
  document.body.classList.toggle('theme-ps1', consoleId === 'ps1');
  document.body.classList.toggle('theme-snes', consoleId === 'snes');
  const themeMeta = document.querySelector('meta[name="theme-color"]');
  if (themeMeta) {
    themeMeta.setAttribute('content', consoleId === 'ps1' ? '#2c3d4f' : '#5b4528');
  }
  dom.consoleBadge.textContent = consoleId === 'ps1' ? 'PLAYSTATION 1 • PSX' : 'SUPER NINTENDO • 16-BIT';
  dom.backToCatalogLink.href = `/?console=${encodeURIComponent(consoleId)}`;

  if (!slug) {
    dom.loadingBanner.innerHTML =
      'Nenhum jogo foi informado na URL. <a href="/">Voltar ao catálogo retrô</a>.';
    return;
  }

  try {
    const game = await window.RetroDataClient.getGame(consoleId, slug);
    if (!game) throw new Error('Jogo não encontrado');
    const detonados = game.conteudos?.detonados || [];

    if (!detonados.length) {
      dom.loadingBanner.innerHTML =
        `O jogo <strong>${esc(game.titulo)}</strong> ainda não possui detonado cadastrado. <a href="/?console=${encodeURIComponent(consoleId)}">Voltar ao catálogo</a>.`;
      return;
    }

    bookState.game = game;
    document.title = `Livro de Detonado — ${game.titulo}`;
    dom.barBookTitle.textContent = `${game.titulo} — Detonado`;

    const built = buildBookPages(game, consoleId);
    bookState.pages = built.pages;
    bookState.chapterToSpread = built.chapterToSpread;
    bookState.chapterToPage = built.chapterToPage;
    bookState.lastSingleMode = isSinglePageMode();

    populateChapterSelect(built.tocEntries);
    bindBookEvents();

    if (isSinglePageMode()) {
      const startPage =
        initialCap > 0 && built.chapterToPage.has(initialCap)
          ? built.chapterToPage.get(initialCap)
          : built.chapterToPage.get(0) ?? 0;
      renderSinglePage(startPage);
    } else {
      const startSpread =
        initialCap > 0 && built.chapterToSpread.has(initialCap)
          ? built.chapterToSpread.get(initialCap)
          : 0;
      renderStaticSpread(startSpread);
    }

    dom.loadingBanner.classList.add('hidden');
    dom.bookContainer.classList.remove('hidden');
    dom.bookInstruction.classList.remove('hidden');
  } catch (err) {
    dom.loadingBanner.innerHTML =
      `Não foi possível carregar o detonado (${esc(err.message)}). <a href="/?console=${encodeURIComponent(consoleId)}">Voltar ao catálogo</a>.`;
  }
}

initBook();
