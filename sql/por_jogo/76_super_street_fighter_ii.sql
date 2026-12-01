-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Super Street Fighter II: The New Challengers
-- ID no Catalogo: 1590 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/76_super_street_fighter_ii.sql
-- Conteudos: 16 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1590, 'super-street-fighter-ii', 'Super Street Fighter II: The New Challengers', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-06-25', '1994-07', '1994-12-02', 'Capcom', 'Capcom', 2, 'Expansao com todos os 16 lutadores (os 12 de SF2 Turbo + Cammy, Fei Long, Dee Jay e T. Hawk), contador de combos e modos Tournament Battle e Group Battle.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1590, 1, 'Ryu', 'Hadouken, Shoryuken e Tatsumaki (Chao e Ar)', 'golpe_especial', 'Hadouken: ↓, ↘, → + Soco | Shoryuken: →, ↓, ↘ + Soco | Tatsumaki: ↓, ↙, ← + Chute (funciona no ar!)', 'No chao ou no ar (Tatsumaki)', 'Em SF2 Turbo, Ryu ganha Tatsumaki aereo para escapar de cantos e cruzar adversarios.'),
    (1590, 1, 'Ken', 'Hadouken, Shoryuken e Tatsumaki (Chao e Ar)', 'golpe_especial', 'Hadouken: ↓, ↘, → + Soco | Shoryuken: →, ↓, ↘ + Soco | Tatsumaki: ↓, ↙, ← + Chute (funciona no ar!)', 'No chao ou no ar (Tatsumaki)', 'Shoryuken com soco forte atravessa grande distancia horizontal e derruba voadoras.'),
    (1590, 1, 'Chun-Li', 'Kikoken, Hyakuretsukyaku e Spinning Bird Kick', 'golpe_especial', 'Kikoken: segurar ← 2s, → + Soco | Lightning Kick: tocar Chute rapido | Spinning Bird Kick: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Ganha o projetil Kikoken na edicao Turbo para controlar o solo.'),
    (1590, 1, 'E. Honda', 'Hundred Hand Slap, Sumo Headbutt e Sumo Smash', 'golpe_especial', 'Slap: tocar Soco rapido | Headbutt: segurar ← 2s, → + Soco | Sumo Smash: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Ganha o salto esmagador Sumo Smash na edicao Turbo para vencer projeteis.'),
    (1590, 1, 'Blanka', 'Electric Thunder, Rolling Attack e Vertical Roll', 'golpe_especial', 'Thunder: tocar Soco rapido | Rolling: segurar ← 2s, → + Soco | Vertical Roll: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Ganha o ataque giratorio antiaereo Vertical Roll na edicao Turbo.'),
    (1590, 1, 'Guile', 'Sonic Boom e Flash Kick', 'golpe_especial', 'Sonic Boom: segurar ← 2s, → + Soco | Flash Kick: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Estilo defensivo perfeito segurando a diagonal ↙ para carregar ambos os golpes juntos.'),
    (1590, 1, 'Zangief', 'Double Lariat, Quick Lariat e Spinning Piledriver', 'golpe_especial', 'Double Lariat: 3 Socos | Quick Lariat: 3 Chutes | Spinning Piledriver: giro 360° + Soco (de perto)', 'No chao / curta distancia', 'Quick Lariat passa por cima de rasteiras e Spinning Piledriver ignora bloqueio.'),
    (1590, 1, 'Dhalsim', 'Yoga Fire, Yoga Flame e Yoga Teleport', 'golpe_especial', 'Fire: ↓, ↘, → + Soco | Flame: ←, ↙, ↓, ↘, → + Soco | Teleport: →, ↓, ↘ (ou ←, ↓, ↙) + 3 Socos ou 3 Chutes', 'No chao ou no ar (Teleport)', 'Ganha o Yoga Teleport no Turbo para escapar de pressao no canto.'),
    (1590, 1, 'Balrog', 'Dash Straight, Dash Uppercut e Turn Punch', 'golpe_especial', 'Dash Straight: segurar ← 2s, → + Soco | Dash Upper: segurar ← 2s, → + Chute | Turn Punch: segurar 3 Socos ou 3 Chutes e soltar', 'Carregamento de 2 segundos', 'Boxeador veloz de avancos rapidos; quanto mais tempo segurar Turn Punch, maior o dano.'),
    (1590, 1, 'Vega', 'Rolling Crystal Flash, Flying Barcelona e Scarlet Terror', 'golpe_especial', 'Crystal Flash: segurar ← 2s, → + Soco | Wall Leap / Barcelona: segurar ↓ 2s, ↑ + Chute (Soco perto do rival) | Scarlet Terror: segurar ↙ 2s, ↘ + Chute', 'Carregamento de 2 segundos', 'Mobilidade extrema usando as paredes da arena e ataques cortantes de longo alcance com a garra.'),
    (1590, 1, 'Sagat', 'High/Low Tiger Shot, Tiger Uppercut e Tiger Knee', 'golpe_especial', 'High Tiger: ↓, ↘, → + Soco | Low Tiger: ↓, ↘, → + Chute | Tiger Uppercut: →, ↓, ↘ + Soco | Tiger Knee: ↓, ↘, →, ↗ + Chute', 'No chao', 'Domina toda a tela alternando projeteis altos e baixos com antiaereo devastador.'),
    (1590, 1, 'M. Bison', 'Psycho Crusher, Double Knee Press e Head Press', 'golpe_especial', 'Psycho Crusher: segurar ← 2s, → + Soco | Scissor Kick: segurar ← 2s, → + Chute | Head Press: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Avancos psiquicos de alta prioridade que atravessam a arena inteira.'),
    (1590, 1, 'Cammy', 'Spiral Arrow, Cannon Spike e Hooligan Combination', 'golpe_especial', 'Spiral Arrow: ↓, ↘, → + Chute | Cannon Spike: →, ↓, ↘ + Chute | Spin Knuckle: ←, ↙, → + Soco', 'No chao', 'Estilo ofensivo agil com investida rasante, antiaereo veloz e golpe que atravessa projeteis.'),
    (1590, 1, 'Fei Long', 'Rekka Ken (3x), Flame Kick e Chicken Wing', 'golpe_especial', 'Rekka Ken: ↓, ↘, → + Soco (ate 3x) | Flame Kick: ←, ↓, ↙ + Chute | Chicken Wing: ←, ↙, ↓, ↘, → + Chute', 'Curta e media distancia', 'Sequencia de 3 socos flamejantes encadeaveis, chute antiaereo de fogo e voadora giratoria.'),
    (1590, 1, 'Dee Jay', 'Air Slasher, Machine Gun Upper e Double Rolling Sobat', 'golpe_especial', 'Air Slasher: segurar ← 2s, → + Soco | Machine Gun Upper: segurar ↓ 2s, ↑ + Soco (tocar rapido) | Sobat: segurar ← 2s, → + Chute', 'Carregamento de 2 segundos', 'Projetil sonico rapido, sequencia de socos rapidos e chutes duplos de avanco.'),
    (1590, 1, 'T. Hawk', 'Tomahawk Buster, Condor Dive e Mexican Typhoon (360)', 'golpe_especial', 'Tomahawk: →, ↓, ↘ + Soco | Condor Dive: 3 Socos no ar | Mexican Typhoon: giro 360° + Soco (de perto)', 'No chao / No ar', 'Mergulho aereo veloz, antiaereo ascendente e agarrao giratorio de alcance gigante.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1590, 2, 'Personagens Duplicados no Group Battle', 'Tela de Selecao de Modo (antes de entrar em Group Battle)', 'Controle 2', 'A, B, A, B, A, B, B, A', 'Confirmacao sonora no menu', 'Permite montar equipes com lutadores repetidos no modo Group Battle.'),
    (1590, 2, 'Paleta de 8 Cores por Lutador', 'Tela de Selecao de Personagem', 'Controle 1 e 2', 'Escolher o lutador usando Y, X, L, B, A, R, Start ou segurando botao por 1s', 'Troca de cor do traje', 'Permite escolher entre 8 esquemas de cores distintos para cada um dos 16 personagens.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1590, 3, 'Detonado dos Novos Desafiantes e Modo Tournament Battle', 1, 'New Challengers (Cammy, Fei Long, Dee Jay, T. Hawk)', 'medio', '1. Cammy e Fei Long exigem estilo ofensivo de curta distancia; use Spiral Arrow ou Rekka Ken cancelados a partir de chutes baixos.\n2. Dee Jay controla bem a tela com Air Slasher e chutes rasteiros.\n3. T. Hawk pune voadoras com Tomahawk Buster (→, ↓, ↘ + Soco) e fecha o combate com Mexican Typhoon.\n4. No Tournament Battle de 8 jogadores, escolha personagens consistentes contra projeteis para nao perder vida desnecessaria nas chaves iniciais.', 'No SNES, o modo Time Challenge permite treinar velocidade de eliminacao contra a CPU cronometrada.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1590, 4, 'Tutorial de Sistema de Contagem de Combos e Reversal', 'intermediario', 'Novas Mecanicas Super SF2', 'Super Street Fighter II introduziu o contador oficial de Hits na tela e o aviso de "First Attack" e "Reversal".\nPara executar um Reversal, finalize o comando de um golpe invencivel (como Shoryuken ou Cannon Spike) no exato frame em que seu lutador se levanta do chao ou sai do bloqueio, interrompendo a pressao adversaria.', 'Especial executado no ultimo frame de recuperacao -> aviso "REVERSAL"');
