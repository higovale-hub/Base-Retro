-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Street Fighter II Turbo: Hyper Fighting
-- ID no Catalogo: 1393 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/63_street_fighter_ii_turbo.sql
-- Conteudos: 12 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1393, 'street-fighter-ii-turbo', 'Street Fighter II Turbo: Hyper Fighting', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-07-10', '1993-08', '1993-10', 'Capcom', 'Capcom', 2, 'Versao turbinada do classico de luta da Capcom para SNES, adicionando velocidade ajustavel, novos golpes e todos os 12 lutadores jogaveis (8 World Warriors + 4 chefes).');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1393, 1, 'Ryu', 'Hadouken, Shoryuken e Tatsumaki (Chao e Ar)', 'golpe_especial', 'Hadouken: ↓, ↘, → + Soco | Shoryuken: →, ↓, ↘ + Soco | Tatsumaki: ↓, ↙, ← + Chute (funciona no ar!)', 'No chao ou no ar (Tatsumaki)', 'Em SF2 Turbo, Ryu ganha Tatsumaki aereo para escapar de cantos e cruzar adversarios.'),
    (1393, 1, 'Ken', 'Hadouken, Shoryuken e Tatsumaki (Chao e Ar)', 'golpe_especial', 'Hadouken: ↓, ↘, → + Soco | Shoryuken: →, ↓, ↘ + Soco | Tatsumaki: ↓, ↙, ← + Chute (funciona no ar!)', 'No chao ou no ar (Tatsumaki)', 'Shoryuken com soco forte atravessa grande distancia horizontal e derruba voadoras.'),
    (1393, 1, 'Chun-Li', 'Kikoken, Hyakuretsukyaku e Spinning Bird Kick', 'golpe_especial', 'Kikoken: segurar ← 2s, → + Soco | Lightning Kick: tocar Chute rapido | Spinning Bird Kick: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Ganha o projetil Kikoken na edicao Turbo para controlar o solo.'),
    (1393, 1, 'E. Honda', 'Hundred Hand Slap, Sumo Headbutt e Sumo Smash', 'golpe_especial', 'Slap: tocar Soco rapido | Headbutt: segurar ← 2s, → + Soco | Sumo Smash: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Ganha o salto esmagador Sumo Smash na edicao Turbo para vencer projeteis.'),
    (1393, 1, 'Blanka', 'Electric Thunder, Rolling Attack e Vertical Roll', 'golpe_especial', 'Thunder: tocar Soco rapido | Rolling: segurar ← 2s, → + Soco | Vertical Roll: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Ganha o ataque giratorio antiaereo Vertical Roll na edicao Turbo.'),
    (1393, 1, 'Guile', 'Sonic Boom e Flash Kick', 'golpe_especial', 'Sonic Boom: segurar ← 2s, → + Soco | Flash Kick: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Estilo defensivo perfeito segurando a diagonal ↙ para carregar ambos os golpes juntos.'),
    (1393, 1, 'Zangief', 'Double Lariat, Quick Lariat e Spinning Piledriver', 'golpe_especial', 'Double Lariat: 3 Socos | Quick Lariat: 3 Chutes | Spinning Piledriver: giro 360° + Soco (de perto)', 'No chao / curta distancia', 'Quick Lariat passa por cima de rasteiras e Spinning Piledriver ignora bloqueio.'),
    (1393, 1, 'Dhalsim', 'Yoga Fire, Yoga Flame e Yoga Teleport', 'golpe_especial', 'Fire: ↓, ↘, → + Soco | Flame: ←, ↙, ↓, ↘, → + Soco | Teleport: →, ↓, ↘ (ou ←, ↓, ↙) + 3 Socos ou 3 Chutes', 'No chao ou no ar (Teleport)', 'Ganha o Yoga Teleport no Turbo para escapar de pressao no canto.'),
    (1393, 1, 'Balrog', 'Dash Straight, Dash Uppercut e Turn Punch', 'golpe_especial', 'Dash Straight: segurar ← 2s, → + Soco | Dash Upper: segurar ← 2s, → + Chute | Turn Punch: segurar 3 Socos ou 3 Chutes e soltar', 'Carregamento de 2 segundos', 'Boxeador veloz de avancos rapidos; quanto mais tempo segurar Turn Punch, maior o dano.'),
    (1393, 1, 'Vega', 'Rolling Crystal Flash, Flying Barcelona e Scarlet Terror', 'golpe_especial', 'Crystal Flash: segurar ← 2s, → + Soco | Wall Leap / Barcelona: segurar ↓ 2s, ↑ + Chute (Soco perto do rival) | Scarlet Terror: segurar ↙ 2s, ↘ + Chute', 'Carregamento de 2 segundos', 'Mobilidade extrema usando as paredes da arena e ataques cortantes de longo alcance com a garra.'),
    (1393, 1, 'Sagat', 'High/Low Tiger Shot, Tiger Uppercut e Tiger Knee', 'golpe_especial', 'High Tiger: ↓, ↘, → + Soco | Low Tiger: ↓, ↘, → + Chute | Tiger Uppercut: →, ↓, ↘ + Soco | Tiger Knee: ↓, ↘, →, ↗ + Chute', 'No chao', 'Domina toda a tela alternando projeteis altos e baixos com antiaereo devastador.'),
    (1393, 1, 'M. Bison', 'Psycho Crusher, Double Knee Press e Head Press', 'golpe_especial', 'Psycho Crusher: segurar ← 2s, → + Soco | Scissor Kick: segurar ← 2s, → + Chute | Head Press: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Avancos psiquicos de alta prioridade que atravessam a arena inteira.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1393, 2, 'Velocidade Turbo 10 Estrelas', 'Tela do logo Street Fighter II (fundo preto, apos logo Capcom)', 'Controle 2', '↓, R, ↑, L, Y, B', 'Som de sino/confirmacao caracteristico', 'Libera ate 10 estrelas de velocidade no modo Turbo (acima do limite padrao de 4 estrelas).'),
    (1393, 2, 'Desativar Golpes Especiais', 'Tela de selecao de modo (VS Battle)', 'Controle 1', '↓, R, ↑, L, Y, B (no Controle 1 na tela de titulo/selecao)', 'Opcao de desligar especiais no menu', 'Permite disputar lutas apenas com golpes normais e agarroes no modo Versus.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1393, 3, 'Rota do Modo Arcade: Derrotando os 4 Chefes Finais', 1, 'Modo Arcade (Balrog, Vega, Sagat e M. Bison)', 'dificil', '1. Balrog: Mantenha distancia media e use rasteiras ou projeteis baixos para punir o Dash Straight.\n2. Vega: Quando ele subir na grade, espere o salto e puna com antiaereo (Shoryuken, Flash Kick ou chute forte abaixado).\n3. Sagat: Alterne pulos calculados sobre Low Tiger Shots e bloqueie os High Tiger Shots; nunca pule sem previsao perto dele por causa do Tiger Uppercut.\n4. M. Bison: Bloqueie o Psycho Crusher agachado ou em pe e contra-ataque imediatamente na aterrissagem com arremesso ou combo curto.', 'Na velocidade Turbo (4+ estrelas), ataques de recuperacao rapida como jabs e chutes medios sao mais seguros que golpes pesados telegrafados.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1393, 4, 'Tutorial de Golpes de Carga (Charge Moves) e Cancelamento (2-in-1)', 'intermediario', 'Fundamentos de Combate', 'Para personagens de carga (Guile, Chun-Li, Blanka, E. Honda, M. Bison, Balrog, Vega), segure a direcao diagonal inferior-tras (↙): isso carrega simultaneamente golpes horizontais (← -> →) e verticais (↓ -> ↑) enquanto mantem defesa agachada!\nCancelamento (2-in-1): Acerte um golpe normal cancelavel (como soco medio abaixado do Ryu) e finalize o comando do Hadouken exatamente no instante do impacto para emendar os dois ataques sem chance de defesa.', 'Segurar ↙ por 2s -> → + Soco ou ↑ + Chute | Normal + ↓, ↘, → + Soco');
