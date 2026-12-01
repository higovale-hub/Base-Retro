-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Killer Instinct
-- ID no Catalogo: 741 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Rare
-- Arquivo: sql/por_jogo/38_killer_instinct.sql
-- Conteudos: 12 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (741, 'killer-instinct', 'Killer Instinct', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1995, NULL, '1995-08-30', '1995-09-21', 'Rare', 'Nintendo', 2, 'Jogo de luta com visuais pre-renderizados da Rare, com TODOS os 11 lutadores completos (10 principais + chefe secreto Eyedol), Ultra Combos, No Mercies e Combo Breakers.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (741, 1, 'Jago', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Endokuken: ↓↘→ + P | Wind Kick: ↓↙← + K | Laser Sword: ↓↙← + P | Tiger Fury: →↓↘ + P | ULTRA: ←←← + L (no combo) | No Mercy 1 (perto): ←←← + X | No Mercy 2 (sweep): ↓↓↓ + A', 'Ultra no "Danger!" dentro de combo', 'Monge equilibrado ideal para aprender Openers, Linkers e Enders.'),
    (741, 1, 'Fulgore', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Plasma Slice: →↓↘ + Y | Laser Storm: ↓↘→ + Y | Blade Dash: ←(2s), → + Y | Eye Spark: ↓↙← + A | Teleport: ←↓← + Y/A | ULTRA: →↓→ + L | No Mercy 1 (perto): →↓← + X | No Mercy 2 (pulo): ←↓→ + A', 'Ultra no "Danger!" dentro de combo', 'Ciborgue completo com teleporte, reflexao de magias e metralhadora/laser nos No Mercies.'),
    (741, 1, 'Orchid', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Flick Flack: ↓↘→ + K | Fire Cat: ↓↙← + P | Flash: →↓↘ + K | Lasaken: ↓↘→ + P | ULTRA: ↓↓↓ + R | No Mercy 1 (perto): ↓↓→ + X | No Mercy 2 (longe): ←←↓ + X', 'Ultra no "Danger!" dentro de combo', 'Agilidade extrema e alguns dos maiores combos do jogo.'),
    (741, 1, 'Sabrewulf', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Sabrewulf Rush / Spinning Claw: ←(2s), → + P/K | Overhead Swipe: ↓↘→ + P | Howl: →→ + X | ULTRA: ↓↓↓ + X | No Mercy 1 (perto): ↓↓← + A | No Mercy 2 (sweep): →→→ + X', 'Ultra no "Danger!" dentro de combo', 'Lobisomem de carga com avancos rapidissimos que atravessam a tela.'),
    (741, 1, 'Glacius', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Puddle Punch: ↓↓ + P | Shockwave: ↓↘→ + P | Cold Shoulder: ←(2s), → + K | Ice Lance: ↓↘→ + K | ULTRA: ←←← + X | No Mercy 1 (perto): →→→ + A | No Mercy 2 (longe): ↓↓↓ + A', 'Ultra no "Danger!" dentro de combo', 'Alienigena de gelo capaz de derreter no chao (Puddle Punch) escapando de projeteis.'),
    (741, 1, 'Spinal', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Skeleport: ↓↓ + K | Skull Fireball: ↓↘→ + P | Shield Reflector: ↓↙← + P | Power Devour: segurar ← + L | ULTRA: →→→ + L | No Mercy 1 (perto): →↓← + A | No Mercy 2 (longe): ↑↑↑ + A', 'Ultra no "Danger!" dentro de combo', 'Absorve projeteis com o escudo para carregar cranios e dispara teleportes constantes.'),
    (741, 1, 'Chief Thunder', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Phoenix: ↓↘→ + P | Sammich: →↓↘ + P | Tomahawk Slash: ↓↙← + P | ULTRA: →↓→ + R | No Mercy 1 (perto): ←↓→ + X | No Mercy 2 (sweep): ←←← + A', 'Ultra no "Danger!" dentro de combo', 'Machados de alto dano e controle aereo com a ave de fogo Phoenix.'),
    (741, 1, 'Cinder', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Trailblazer: ↓↘→ + K | Heat Fist: ↓↘→ + P | Fireflash: →↓↘ + P | Mirage (invisivel): ↓↓ + P | ULTRA: ↓↓↓ + L | No Mercy 1 (meia tela): ←←← + A | No Mercy 2 (meia tela): ↓↓→ + A', 'Ultra no "Danger!" dentro de combo', 'Extremamente veloz e facil para iniciar combos longos com Trailblazer.'),
    (741, 1, 'Riptor', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Flame Breath: ↓↘→ + P | Tail Swipe: ↓↙← + P | Charge: ←(2s), → + P | ULTRA: ↓↓↓ + A | No Mercy 1 (perto): →→→ + Y | No Mercy 2 (longe): ←←← + X', 'Ultra no "Danger!" dentro de combo', 'Velociraptor feroz com baforada flamejante e cauda de longo alcance.'),
    (741, 1, 'TJ Combo', 'Especiais, Ultra Combo e No Mercies', 'combo_tecnica', 'Cyclone: ↓↘→ + P (tocar P) | Dash Punch: ←(2s), → + P | Flying Knee: ↓↘→ + K | ULTRA: ←←← + L | No Mercy 1 (perto): →→→ + X | No Mercy 2 (longe): ←↓→ + A', 'Ultra no "Danger!" dentro de combo', 'Boxeador pesado com investidas devastadoras de curta distancia.'),
    (741, 1, 'Eyedol (Chefe Secreto)', 'Especiais completos de Chefe', 'golpe_especial', 'Fireball: ↓↘→ + P | Headbutt Charge: ←, → + L | Golf Swing (reflete magias): ←, → + X | Jump Swing: ←, → + K | Horn Gore: tocar X repetidamente de perto', 'Apos destravar Eyedol com Cinder + → + L, R, X, B, Y, A', 'Chefe final de duas cabecas capaz de regenerar vida batendo a clava e refletir projeteis.'),
    (741, 1, 'Todos os Lutadores', 'Combo Breaker (Interrupcao de Combo)', 'combo_tecnica', 'Executar comando de Breaker com forca superior/oposta ao Linker do rival (Fraco vence Medio, Medio vence Forte, Forte vence Fraco)', 'Durante um combo sofrido', 'Interrompe o combo do oponente com o grito "C-C-C-Combo Breaker!" e impede o Ultra.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (741, 2, 'Jogar com o Chefe Secreto Eyedol', 'Tela de Selecao de Personagem -> Tela VS', 'Controle 1', 'Destacar Cinder, segurar → e apertar L, R, X, B, Y, A na tela VS', 'Locutor grita "Eyedol!"', 'Substitui Cinder pelo chefe final Eyedol, tornando-o jogavel.'),
    (741, 2, 'Combo Breaker Facilitado', 'Tela de configuracao / VS (2 jogadores)', 'Controle 1', 'Segurar ↓ + Start simultaneamente', 'Locutor grita "C-c-c-combo breaker!"', 'Facilita a execucao de Combo Breakers usando parametros simplificados durante a partida.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (741, 3, 'Detonado do Modo Arcade ate o Chefe Final Eyedol', 1, 'Modo 1P Arcade (10 Lutadores + Eyedol)', 'dificil', '1. Primeiras lutas: Pratique sequencias basicas de Opener -> Auto-Double -> Ender para manter pressao constante.\n2. Lutas avancadas (Fulgore, Cinder, Spinal): Nao abuse de projeteis contra Spinal (que absorve com o escudo) ou Fulgore (que reflete/teleporta).\n3. Chefe Final Eyedol: Ele regenera vida batendo a clava no chao — interrompa imediatamente com projetil ou ataque rapido. Bloqueie a investida Headbutt e puna logo apos o recuo; mantenha combos curtos para evitar que ele aplique Combo Breaker.', 'Sempre que o locutor avisar "Danger!" na segunda barra de vida do adversario, substitua o Ender comum pelo comando de Ultra Combo.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (741, 4, 'Tutorial da Estrutura de Combos (Opener, Auto-Double, Linker e Ender) e Botoes SNES', 'avancado', 'Sistema de Combos KI', 'Mapeamento padrao SNES: L = Quick Punch, Y = Medium Punch, X = Fierce Punch, R = Quick Kick, B = Medium Kick, A = Fierce Kick.\nTodo combo longo segue: Opener -> Auto-Double -> Linker -> Ender (ou Ultra Combo quando a barra rival piscar em vermelho "Danger!").', 'L/Y/X (Socos Fraco/Medio/Forte) | R/B/A (Chutes Fraco/Medio/Forte)');
