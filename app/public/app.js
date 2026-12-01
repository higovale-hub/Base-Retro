// ============================================================================
// ARQUIVO RETRÔ — LÓGICA MULTI-CONSOLE (SNES & PLAYSTATION 1)
// Lista sempre ordenada alfabeticamente (A -> Z) em todas as visualizações.
// ============================================================================

const CONSOLE_CONFIG = {
  snes: {
    id: 'snes',
    pageTitle: 'Arquivo 16-Bit — Super Nintendo & Super Famicom',
    stamp: 'ARQUIVO 16-BIT • EDIÇÃO COLECIONADOR',
    titleHtml: 'SUPER NINTENDO <span class="amp">&amp;</span> SUPER FAMICOM',
    subtitle:
      'Enciclopédia retrô da biblioteca completa — comandos, poderes, macetes de tela, detonados e tutoriais em ordem alfabética.',
    placeholder: 'Ex.: Street Fighter, Top Gear, Hadouken, MKU, Konami, Zelda...',
    allSystemsLabel: 'Todos os Sistemas (SNES & SFC)',
    tableName: 'jogos (SNES)',
    emptyTabMsg:
      'Este título está catalogado na biblioteca completa de SNES / Super Famicom, mas ainda não possui registros cadastrados nesta aba.',
  },
  ps1: {
    id: 'ps1',
    pageTitle: 'Arquivo 32-Bit — PlayStation 1 (PS1 / PSX)',
    stamp: 'ARQUIVO 32-BIT • PLAYSTATION 1 (PSX)',
    titleHtml: 'PLAYSTATION 1 <span class="amp">•</span> PSX ARCHIVE',
    subtitle:
      'Base de dados PlayStation 1 nos mesmos moldes do SNES — golpes completos, códigos de tela, senhas, detonados e tutoriais em ordem alfabética.',
    placeholder: 'Ex.: Tekken 3, Castlevania SOTN, Crash, FF7, MGS, Resident Evil, GT2...',
    allSystemsLabel: 'Todos os Sistemas (PlayStation 1)',
    tableName: 'jogos_ps1 (PlayStation 1)',
    emptyTabMsg:
      'Este título está catalogado na biblioteca de PlayStation 1, mas ainda não possui registros cadastrados nesta aba.',
  },
};

const state = {
  console: 'snes',
  q: '',
  inicial: '',
  tipo: '',
  conteudo: '',
  sistema: '',
  page: 1,
  limit: 60,
  meta: null,
  currentGame: null,
  activeModalTab: 'poderes_comandos',
};

const CONTENT_OPTIONS = [
  { slug: '', label: 'Catálogo Completo', icon: '▤' },
  { slug: 'poderes_comandos', label: 'Poderes e Comandos', icon: '⚡' },
  { slug: 'macetes_tela', label: 'Macetes de Tela', icon: '★' },
  { slug: 'detonados', label: 'Detonados', icon: '⚑' },
  { slug: 'tutoriais', label: 'Tutoriais', icon: '✎' },
];

const els = {
  consoleSwitcher: document.getElementById('consoleSwitcher'),
  headerStamp: document.getElementById('headerStamp'),
  headerTitle: document.getElementById('headerTitle'),
  headerSubtitle: document.getElementById('headerSubtitle'),
  footerText: document.getElementById('footerText'),
  statTotalJogos: document.getElementById('statTotalJogos'),
  statComGuias: document.getElementById('statComGuias'),
  statTotalConteudos: document.getElementById('statTotalConteudos'),
  statSemCat: document.getElementById('statSemCat'),
  searchInput: document.getElementById('searchInput'),
  clearSearchBtn: document.getElementById('clearSearchBtn'),
  systemSelect: document.getElementById('systemSelect'),
  contentButtons: document.getElementById('contentButtons'),
  categoryButtons: document.getElementById('categoryButtons'),
  toggleCategoriesBtn: document.getElementById('toggleCategoriesBtn'),
  toggleMobileFiltersBtn: document.getElementById('toggleMobileFiltersBtn'),
  mobileFiltersBadge: document.getElementById('mobileFiltersBadge'),
  advancedFiltersPanel: document.getElementById('advancedFiltersPanel'),
  alphabetBar: document.getElementById('alphabetBar'),
  activeInitialHint: document.getElementById('activeInitialHint'),
  resultsSummary: document.getElementById('resultsSummary'),
  resetAllBtn: document.getElementById('resetAllBtn'),
  gamesGrid: document.getElementById('gamesGrid'),
  paginationBar: document.getElementById('paginationBar'),
  gameModal: document.getElementById('gameModal'),
  closeModalBtn: document.getElementById('closeModalBtn'),
  modalBadges: document.getElementById('modalBadges'),
  modalTitle: document.getElementById('modalTitle'),
  modalAlt: document.getElementById('modalAlt'),
  modalMeta: document.getElementById('modalMeta'),
  modalDesc: document.getElementById('modalDesc'),
  modalTabs: document.getElementById('modalTabs'),
  modalTabBody: document.getElementById('modalTabBody'),
};

function esc(str) {
  return String(str ?? '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}

function sortAlphabetical(list) {
  return [...list].sort((a, b) =>
    a.titulo.localeCompare(b.titulo, 'pt-BR', { sensitivity: 'base' })
  );
}

function applyConsoleTheme(consoleId) {
  const cfg = CONSOLE_CONFIG[consoleId] || CONSOLE_CONFIG.snes;
  document.body.classList.toggle('theme-ps1', cfg.id === 'ps1');
  document.body.classList.toggle('theme-snes', cfg.id === 'snes');
  document.title = cfg.pageTitle;
  els.headerStamp.textContent = cfg.stamp;
  els.headerTitle.innerHTML = cfg.titleHtml;
  els.headerSubtitle.textContent = cfg.subtitle;
  els.searchInput.placeholder = cfg.placeholder;

  const themeMeta = document.querySelector('meta[name="theme-color"]');
  if (themeMeta) {
    themeMeta.setAttribute('content', cfg.id === 'ps1' ? '#2c3d4f' : '#6f6456');
  }

  for (const btn of els.consoleSwitcher.querySelectorAll('[data-console]')) {
    const active = btn.dataset.console === cfg.id;
    btn.classList.toggle('active', active);
    btn.setAttribute('aria-selected', String(active));
  }
}

async function loadConsoleData(consoleId) {
  const cfg = CONSOLE_CONFIG[consoleId] || CONSOLE_CONFIG.snes;
  state.console = cfg.id;
  state.q = '';
  state.inicial = '';
  state.tipo = '';
  state.conteudo = '';
  state.sistema = '';
  state.page = 1;
  els.searchInput.value = '';

  applyConsoleTheme(cfg.id);

  try {
    localStorage.setItem('retrogames_console', cfg.id);
  } catch {
    // ignore storage errors
  }

  state.meta = await window.RetroDataClient.getMeta(cfg.id);

  if (cfg.id !== 'snes' && state.meta.console !== cfg.id) {
    els.resultsSummary.innerHTML =
      '<strong>Servidor desatualizado em execução na porta 3000!</strong> Feche a janela antiga do terminal e execute <code>iniciar_app.bat</code> novamente para carregar a base do PlayStation 1.';
    els.gamesGrid.innerHTML = `
      <div class="empty-state">
        <h3>Servidor antigo ainda está rodando na porta 3000</h3>
        <p>A interface já foi atualizada para o PlayStation 1, mas o processo anterior do <code>node app/server.mjs</code> ainda está em memória servindo apenas a base antiga do SNES.</p>
        <p><strong>Solução:</strong> execute novamente o arquivo <code>iniciar_app.bat</code> (ele agora encerra automaticamente a instância antiga e inicia a nova com SNES + PlayStation 1) e recarregue esta página.</p>
      </div>
    `;
    els.paginationBar.innerHTML = '';
    els.statTotalJogos.textContent = '—';
    els.statComGuias.textContent = '—';
    els.statTotalConteudos.textContent = '—';
    els.statSemCat.textContent = '—';
    return;
  }

  els.statTotalJogos.textContent = state.meta.resumo.total_jogos.toLocaleString('pt-BR');
  els.statComGuias.textContent = state.meta.resumo.total_com_guias.toLocaleString('pt-BR');
  els.statTotalConteudos.textContent = state.meta.resumo.total_conteudos.toLocaleString('pt-BR');
  els.statSemCat.textContent = state.meta.resumo.total_sem_categoria.toLocaleString('pt-BR');

  els.footerText.innerHTML = `${esc(cfg.stamp)} • Base MySQL <code>snes_retrogames</code> / tabela <code>${esc(cfg.tableName)}</code> • ${state.meta.resumo.total_jogos.toLocaleString('pt-BR')} jogos • Lista sempre ordenada de A a Z.`;

  // Populate systems dropdown
  els.systemSelect.innerHTML = `<option value="">${esc(cfg.allSystemsLabel)}</option>`;
  for (const sys of state.meta.sistemas) {
    const opt = document.createElement('option');
    opt.value = sys;
    opt.textContent = sys;
    els.systemSelect.appendChild(opt);
  }
  els.systemSelect.value = '';

  renderContentButtons();
  renderCategoryButtons();
  renderAlphabetBar({});
  await loadGames();
}

async function init() {
  const urlConsole = new URLSearchParams(window.location.search).get('console');
  let initialConsole = 'snes';
  if (urlConsole && CONSOLE_CONFIG[urlConsole]) {
    initialConsole = urlConsole;
  } else {
    try {
      const saved = localStorage.getItem('retrogames_console');
      if (saved && CONSOLE_CONFIG[saved]) initialConsole = saved;
    } catch {
      // ignore
    }
  }

  bindEvents();
  await loadConsoleData(initialConsole);
}

function renderContentButtons() {
  const countsBySlug = new Map(
    state.meta.categorias_conteudo.map((c) => [c.slug, c.total_registros])
  );
  els.contentButtons.innerHTML = CONTENT_OPTIONS.map((opt) => {
    const isActive = state.conteudo === opt.slug;
    const count =
      opt.slug === ''
        ? state.meta.resumo.total_jogos
        : countsBySlug.get(opt.slug) || 0;
    return `
      <button
        type="button"
        class="btn-content ${isActive ? 'active' : ''}"
        data-conteudo="${esc(opt.slug)}"
      >
        <span>${opt.icon} ${esc(opt.label)}</span>
        <span class="pill-count">${count.toLocaleString('pt-BR')}</span>
      </button>
    `;
  }).join('');
}

function renderCategoryButtons() {
  const allBtn = `
    <button type="button" class="btn-cat ${state.tipo === '' ? 'active' : ''}" data-tipo="">
      <span>Todas</span>
      <span class="pill-count">${state.meta.resumo.total_jogos}</span>
    </button>
  `;

  const genreBtns = state.meta.tipos_jogo
    .map((t) => {
      const isNull = t.nome === 'NULL';
      const label = isNull ? 'Sem Categoria (NULL)' : t.nome;
      const isActive = state.tipo === t.nome;
      return `
        <button
          type="button"
          class="btn-cat ${isNull ? 'cat-null' : ''} ${isActive ? 'active' : ''}"
          data-tipo="${esc(t.nome)}"
          title="${esc(t.descricao)}"
        >
          <span>${esc(label)}</span>
          <span class="pill-count">${t.total}</span>
        </button>
      `;
    })
    .join('');

  els.categoryButtons.innerHTML = allBtn + genreBtns;
}

function renderAlphabetBar(contagemIniciais = {}) {
  const letters = ['0-9', ...'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('')];
  const allActive = state.inicial === '';
  const allBtn = `
    <button type="button" class="btn-letter ${allActive ? 'active' : ''}" data-inicial="">
      Todas
    </button>
  `;

  const btns = letters
    .map((letra) => {
      const count = contagemIniciais[letra];
      const hasCount = typeof count === 'number';
      const disabled = hasCount && count === 0 && state.inicial !== letra;
      const isActive = state.inicial === letra;
      const title = hasCount ? `Inicial "${letra}": ${count} jogo(s)` : `Filtrar pela inicial "${letra}"`;
      return `
        <button
          type="button"
          class="btn-letter ${isActive ? 'active' : ''}"
          data-inicial="${letra}"
          title="${esc(title)}"
          ${disabled ? 'disabled' : ''}
        >
          ${letra}
        </button>
      `;
    })
    .join('');

  els.alphabetBar.innerHTML = allBtn + btns;
  els.activeInitialHint.textContent = state.inicial
    ? `Filtrando jogos que começam com "${state.inicial}"`
    : 'Mostrando todas as iniciais (0–9 e A–Z)';
}

function updateMobileFiltersBadge() {
  if (!els.mobileFiltersBadge) return;
  let activeCount = 0;
  if (state.tipo) activeCount++;
  if (state.inicial) activeCount++;
  els.mobileFiltersBadge.textContent = String(activeCount);
  els.mobileFiltersBadge.classList.toggle('hidden', activeCount === 0);
}

async function loadGames() {
  updateMobileFiltersBadge();
  const data = await window.RetroDataClient.getGames(state.console, {
    q: state.q,
    inicial: state.inicial,
    tipo: state.tipo,
    conteudo: state.conteudo,
    sistema: state.sistema,
    page: state.page,
    limit: state.limit,
  });

  renderAlphabetBar(data.contagem_iniciais);

  // Enforce strict alphabetical ordering client-side as well
  const jogosOrdenados = sortAlphabetical(data.jogos);

  const parts = [];
  if (state.conteudo) {
    const opt = CONTENT_OPTIONS.find((o) => o.slug === state.conteudo);
    parts.push(`Conteúdo: ${opt ? opt.label : state.conteudo}`);
  }
  if (state.tipo) {
    parts.push(`Categoria: ${state.tipo === 'NULL' ? 'Sem Categoria (NULL)' : state.tipo}`);
  }
  if (state.inicial) parts.push(`Inicial: "${state.inicial}"`);
  if (state.sistema) parts.push(`Sistema: ${state.sistema}`);
  if (state.q.trim()) parts.push(`Busca: "${state.q.trim()}"`);

  const filterNote = parts.length ? ` • ${parts.join(' | ')}` : ' • Biblioteca completa';
  els.resultsSummary.innerHTML = `<strong>${data.total.toLocaleString('pt-BR')}</strong> jogo(s) encontrado(s)${esc(filterNote)}`;

  renderGamesGrid(jogosOrdenados);
  renderPagination(data.page, data.total_pages, data.total);
}

function renderContentPreview(jogo) {
  if (!state.conteudo || !Array.isArray(jogo.itens_conteudo) || !jogo.itens_conteudo.length) {
    return '';
  }
  const preview = jogo.itens_conteudo.slice(0, 2);
  const more = jogo.itens_conteudo.length - preview.length;

  const itemsHtml = preview
    .map((item) => {
      if (state.conteudo === 'poderes_comandos') {
        return `
          <div>
            <div class="preview-item-title">${esc(item.personagem_ou_item)} — ${esc(item.nome_poder)}</div>
            <span class="preview-code">${esc(item.comando_botoes)}</span>
          </div>
        `;
      }
      if (state.conteudo === 'macetes_tela') {
        return `
          <div>
            <div class="preview-item-title">${esc(item.nome_macete)} (${esc(item.tela_aplicacao)})</div>
            <span class="preview-code">${esc(item.codigo_ou_sequencia)}</span>
          </div>
        `;
      }
      if (state.conteudo === 'detonados') {
        return `
          <div>
            <div class="preview-item-title">⚑ ${esc(item.titulo)}</div>
            <div>${esc(item.parte_ou_mundo)} • Dificuldade: ${esc(item.dificuldade)}</div>
          </div>
        `;
      }
      return `
        <div>
          <div class="preview-item-title">✎ ${esc(item.titulo)}</div>
          <div>${esc(item.topico)} • Nível: ${esc(item.nivel)}</div>
        </div>
      `;
    })
    .join('');

  return `
    <div class="content-preview-box">
      ${itemsHtml}
      ${more > 0 ? `<div class="section-hint">+ ${more} registro(s) na ficha completa...</div>` : ''}
    </div>
  `;
}

function renderGamesGrid(jogos) {
  if (!jogos.length) {
    els.gamesGrid.innerHTML = `
      <div class="empty-state">
        <h3>Nenhum jogo encontrado para esta combinação de filtros.</h3>
        <p>Tente escolher outra inicial, alterar a categoria ou limpar a busca por palavra-chave.</p>
      </div>
    `;
    return;
  }

  els.gamesGrid.innerHTML = jogos
    .map((j) => {
      const genreBadge =
        j.tipo_jogo === null
          ? `<span class="badge badge-null">tipo: NULL</span>`
          : `<span class="badge badge-genre">${esc(j.tipo_jogo)}</span>`;

      const yearBadge = j.ano_lancamento
        ? `<span class="badge badge-year">${j.ano_lancamento}</span>`
        : '';

      const guideChips =
        j.totais.total > 0
          ? `
            <span class="guide-chip">⚡ ${j.totais.poderes_comandos} poderes</span>
            <span class="guide-chip">★ ${j.totais.macetes_tela} macetes</span>
            <span class="guide-chip">⚑ ${j.totais.detonados} detonados</span>
            <span class="guide-chip">✎ ${j.totais.tutoriais} tutoriais</span>
          `
          : `<span class="guide-chip empty">Ficha catalográfica • Clique para detalhes</span>`;

      return `
        <article class="game-card" data-slug="${esc(j.slug)}" tabindex="0" role="button" aria-label="Abrir ficha de ${esc(j.titulo)}">
          <div class="game-card-top">
            <div>
              <h3 class="game-title">${esc(j.titulo)}</h3>
              ${j.titulo_alternativo ? `<p class="game-alt">${esc(j.titulo_alternativo)}</p>` : ''}
            </div>
            <span class="game-initial-tag">${esc(j.inicial)}</span>
          </div>

          <div class="badge-row">
            ${genreBadge}
            <span class="badge badge-system">${esc(j.sistema)}</span>
            ${yearBadge}
          </div>

          ${renderContentPreview(j)}

          <div class="game-meta-line">
            <strong>Dev:</strong> ${esc(j.desenvolvedora)} • <strong>Regiões:</strong> ${esc(j.regioes || 'N/D')}
          </div>

          <div class="guide-chips">${guideChips}</div>
        </article>
      `;
    })
    .join('');
}

function renderPagination(page, totalPages, total) {
  if (totalPages <= 1) {
    els.paginationBar.innerHTML = '';
    return;
  }
  els.paginationBar.innerHTML = `
    <button type="button" class="btn-retro btn-secondary" data-page="1" ${page === 1 ? 'disabled' : ''}>« Primeira</button>
    <button type="button" class="btn-retro btn-secondary" data-page="${page - 1}" ${page === 1 ? 'disabled' : ''}>‹ Anterior</button>
    <span class="page-info">Página <strong>${page}</strong> de <strong>${totalPages}</strong> (${total.toLocaleString('pt-BR')} jogos em A–Z)</span>
    <button type="button" class="btn-retro btn-secondary" data-page="${page + 1}" ${page === totalPages ? 'disabled' : ''}>Próxima ›</button>
    <button type="button" class="btn-retro btn-secondary" data-page="${totalPages}" ${page === totalPages ? 'disabled' : ''}>Última »</button>
  `;
}

async function openGameModal(slug) {
  const jogo = await window.RetroDataClient.getGame(state.console, slug);
  if (!jogo) return;
  state.currentGame = jogo;
  state.activeModalTab = state.conteudo || 'poderes_comandos';

  els.modalTitle.textContent = jogo.titulo;
  els.modalAlt.textContent = jogo.titulo_alternativo || '';

  const genreBadge =
    jogo.tipo_jogo === null
      ? `<span class="badge badge-null">tipo_jogo: NULL</span>`
      : `<span class="badge badge-genre">${esc(jogo.tipo_jogo)}</span>`;

  els.modalBadges.innerHTML = `
    <span class="game-initial-tag">Inicial ${esc(jogo.inicial)}</span>
    ${genreBadge}
    <span class="badge badge-system">${esc(jogo.sistema)}</span>
    <span class="badge">${esc(jogo.tipo_lancamento)}</span>
  `;

  els.modalMeta.innerHTML = `
    <div class="meta-cell"><strong>Desenvolvedora</strong>${esc(jogo.desenvolvedora)}</div>
    <div class="meta-cell"><strong>Publicadora</strong>${esc(jogo.publicadora)}</div>
    <div class="meta-cell"><strong>Ano / Regiões</strong>${esc(jogo.ano_lancamento || 'N/D')} (${esc(jogo.regioes || 'N/D')})</div>
    <div class="meta-cell"><strong>Datas JP / NA / PAL</strong>JP: ${esc(jogo.lancamento_jp || '—')} | NA: ${esc(jogo.lancamento_na || '—')} | PAL: ${esc(jogo.lancamento_pal || '—')}</div>
  `;

  els.modalDesc.textContent = jogo.descricao;
  renderModalTabs();
  renderModalTabBody();

  els.gameModal.classList.remove('hidden');
  document.documentElement.style.overflow = 'hidden';
  document.body.style.overflow = 'hidden';
}

function closeGameModal() {
  els.gameModal.classList.add('hidden');
  document.documentElement.style.overflow = '';
  document.body.style.overflow = '';
}

function renderModalTabs() {
  const j = state.currentGame;
  const tabs = [
    { slug: 'poderes_comandos', label: `⚡ Poderes & Comandos (${j.totais.poderes_comandos})` },
    { slug: 'macetes_tela', label: `★ Macetes de Tela (${j.totais.macetes_tela})` },
    { slug: 'detonados', label: `⚑ Detonados (${j.totais.detonados})` },
    { slug: 'tutoriais', label: `✎ Tutoriais (${j.totais.tutoriais})` },
  ];
  els.modalTabs.innerHTML = tabs
    .map(
      (t) => `
      <button type="button" class="modal-tab ${state.activeModalTab === t.slug ? 'active' : ''}" data-tab="${t.slug}">
        ${esc(t.label)}
      </button>
    `
    )
    .join('');
}

function renderModalTabBody() {
  const j = state.currentGame;
  const tab = state.activeModalTab;
  const items = j.conteudos[tab] || [];
  const cfg = CONSOLE_CONFIG[state.console] || CONSOLE_CONFIG.snes;

  if (!items.length) {
    els.modalTabBody.innerHTML = `
      <div class="empty-state">
        <p>${esc(cfg.emptyTabMsg)}</p>
      </div>
    `;
    return;
  }

  if (tab === 'poderes_comandos') {
    els.modalTabBody.innerHTML = items
      .map(
        (p) => `
        <div class="entry-card">
          <div class="entry-header">
            <span class="entry-title">${esc(p.personagem_ou_item)} — ${esc(p.nome_poder)}</span>
            <span class="badge">${esc(p.subtipo)}</span>
          </div>
          <div class="entry-command">${esc(p.comando_botoes)}</div>
          ${p.condicao_uso ? `<div class="section-hint">Condição: ${esc(p.condicao_uso)}</div>` : ''}
          <p class="entry-text">${esc(p.efeito_descricao)}</p>
        </div>
      `
      )
      .join('');
    return;
  }

  if (tab === 'macetes_tela') {
    els.modalTabBody.innerHTML = items
      .map(
        (m) => `
        <div class="entry-card">
          <div class="entry-header">
            <span class="entry-title">${esc(m.nome_macete)}</span>
            <span class="badge">${esc(m.controle_usado)}</span>
          </div>
          <div class="section-hint">Onde inserir: ${esc(m.tela_aplicacao)}</div>
          <div class="entry-command">${esc(m.codigo_ou_sequencia)}</div>
          <p class="entry-text">${esc(m.efeito_descricao)}</p>
          ${m.confirmacao_esperada ? `<div class="entry-note"><strong>Confirmação esperada:</strong> ${esc(m.confirmacao_esperada)}</div>` : ''}
        </div>
      `
      )
      .join('');
    return;
  }

  if (tab === 'detonados') {
    const bookUrl = `/detonado.html?console=${encodeURIComponent(state.console)}&slug=${encodeURIComponent(j.slug)}`;
    const sortedChapters = [...items].sort((a, b) => (a.ordem_secao || 0) - (b.ordem_secao || 0));

    const chapterListHtml = sortedChapters
      .map(
        (d, idx) => `
        <div class="book-chapter-row">
          <div class="book-chapter-info">
            <span class="book-chapter-num">Cap. ${idx + 1}</span>
            <div>
              <div class="book-chapter-title">${esc(d.titulo)}</div>
              <div class="section-hint">${esc(d.parte_ou_mundo)} • Dificuldade: ${esc(d.dificuldade)}</div>
            </div>
          </div>
          <a
            href="${bookUrl}&cap=${idx + 1}"
            target="_blank"
            rel="noopener"
            class="btn-chapter-open"
          >
            Ler capítulo ▸
          </a>
        </div>
      `
      )
      .join('');

    els.modalTabBody.innerHTML = `
      <div class="detonado-book-box">
        <div class="detonado-book-hero">
          <div class="detonado-book-icon" aria-hidden="true">📖</div>
          <div class="detonado-book-meta">
            <div class="detonado-book-kicker">LIVRO DE DETONADO ILUSTRADO • ${sortedChapters.length} CAPÍTULO(S)</div>
            <h3 class="detonado-book-title">${esc(j.titulo)} — Guia Completo</h3>
            <p class="detonado-book-desc">
              Abra este detonado no modo <strong>Livro Interativo</strong> com folhas ilustradas, mapas de progressão, estratégias de chefes e animação de virar página (clique no canto direito para avançar ou esquerdo para voltar).
            </p>
            <div class="detonado-book-actions">
              <a
                href="${bookUrl}"
                target="_blank"
                rel="noopener"
                class="btn-open-book"
              >
                📖 Abrir Livro do Detonado
              </a>
            </div>
          </div>
        </div>

        <div class="book-chapters-preview">
          <div class="book-chapters-heading">Índice de Capítulos Disponíveis</div>
          ${chapterListHtml}
        </div>
      </div>
    `;
    return;
  }

  els.modalTabBody.innerHTML = items
    .map(
      (t) => `
      <div class="entry-card">
        <div class="entry-header">
          <span class="entry-title">${esc(t.titulo)}</span>
          <span class="badge">Nível: ${esc(t.nivel)}</span>
        </div>
        <div class="section-hint">Tópico: ${esc(t.topico)}</div>
        <p class="entry-text">${esc(t.conteudo_tutorial)}</p>
        ${t.comandos_relacionados ? `<div class="entry-command">${esc(t.comandos_relacionados)}</div>` : ''}
      </div>
    `
    )
    .join('');
}

function bindEvents() {
  els.consoleSwitcher.addEventListener('click', (e) => {
    const btn = e.target.closest('[data-console]');
    if (!btn) return;
    const target = btn.dataset.console;
    if (target === state.console) return;
    closeGameModal();
    loadConsoleData(target);
  });

  let debounceTimer = null;
  els.searchInput.addEventListener('input', () => {
    clearTimeout(debounceTimer);
    debounceTimer = setTimeout(() => {
      state.q = els.searchInput.value;
      state.page = 1;
      loadGames();
    }, 180);
  });

  els.clearSearchBtn.addEventListener('click', () => {
    els.searchInput.value = '';
    state.q = '';
    state.page = 1;
    loadGames();
    els.searchInput.focus();
  });

  els.systemSelect.addEventListener('change', () => {
    state.sistema = els.systemSelect.value;
    state.page = 1;
    loadGames();
  });

  els.contentButtons.addEventListener('click', (e) => {
    const btn = e.target.closest('[data-conteudo]');
    if (!btn) return;
    state.conteudo = btn.dataset.conteudo;
    state.page = 1;
    renderContentButtons();
    loadGames();
  });

  els.categoryButtons.addEventListener('click', (e) => {
    const btn = e.target.closest('[data-tipo]');
    if (!btn) return;
    state.tipo = btn.dataset.tipo;
    state.page = 1;
    renderCategoryButtons();
    loadGames();
  });

  els.toggleCategoriesBtn.addEventListener('click', () => {
    els.categoryButtons.classList.toggle('collapsed');
  });

  if (els.toggleMobileFiltersBtn && els.advancedFiltersPanel) {
    els.toggleMobileFiltersBtn.addEventListener('click', () => {
      const isOpen = els.advancedFiltersPanel.classList.toggle('is-open');
      els.toggleMobileFiltersBtn.setAttribute('aria-expanded', String(isOpen));
      els.toggleMobileFiltersBtn.classList.toggle('is-open', isOpen);
    });
  }

  els.alphabetBar.addEventListener('click', (e) => {
    const btn = e.target.closest('[data-inicial]');
    if (!btn || btn.disabled) return;
    state.inicial = btn.dataset.inicial;
    state.page = 1;
    loadGames();
  });

  els.resetAllBtn.addEventListener('click', () => {
    state.q = '';
    state.inicial = '';
    state.tipo = '';
    state.conteudo = '';
    state.sistema = '';
    state.page = 1;
    els.searchInput.value = '';
    els.systemSelect.value = '';
    renderContentButtons();
    renderCategoryButtons();
    loadGames();
  });

  els.gamesGrid.addEventListener('click', (e) => {
    const card = e.target.closest('[data-slug]');
    if (!card) return;
    openGameModal(card.dataset.slug);
  });

  els.gamesGrid.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' || e.key === ' ') {
      const card = e.target.closest('[data-slug]');
      if (!card) return;
      e.preventDefault();
      openGameModal(card.dataset.slug);
    }
  });

  els.paginationBar.addEventListener('click', (e) => {
    const btn = e.target.closest('[data-page]');
    if (!btn || btn.disabled) return;
    state.page = Number(btn.dataset.page);
    loadGames();
    window.scrollTo({ top: 0, behavior: 'smooth' });
  });

  els.closeModalBtn.addEventListener('click', closeGameModal);
  els.gameModal.addEventListener('click', (e) => {
    if (e.target === els.gameModal) closeGameModal();
  });
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && !els.gameModal.classList.contains('hidden')) {
      closeGameModal();
    }
  });

  els.modalTabs.addEventListener('click', (e) => {
    const btn = e.target.closest('[data-tab]');
    if (!btn) return;
    state.activeModalTab = btn.dataset.tab;
    renderModalTabs();
    renderModalTabBody();
  });
}

init();
