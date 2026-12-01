-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Justice League Task Force
-- ID no Catalogo: 700 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Blizzard Entertainment / Sunsoft
-- Arquivo: sql/por_jogo/37_justice_league_task_force.sql
-- Conteudos: 9 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (700, 'justice-league-task-force', 'Justice League Task Force', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-10-27', '1995-06', '1995-07', 'Blizzard Entertainment / Sunsoft', 'Acclaim Entertainment', 2, 'Jogo de luta 1v1 da Liga da Justica desenvolvido pela Blizzard (antes de Warcraft II/Diablo) no SNES, com Superman, Batman, Mulher-Maravilha, Flash, Aquaman, Arqueiro Verde, Cheetah, Despero e Darkseid.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (700, 1, 'Superman', 'Laser Beam, Freeze Blow e Flying Blow', 'golpe_especial', 'Laser Beam: ↓↘→ + P | Freeze Blow (Congela!): →↓↙← + P | Flying Blow: ←↙↓↘→ + K', 'No chao', 'Visao de calor, sopro congelante que paralisa o rival e investida voadora potente.'),
    (700, 1, 'Batman', 'Bat Throw (Batarang), Grappling Hook e Diving Kick', 'golpe_especial', 'Batarang: ↓↘→ + K | Grappling Hook: →↓↙← + K | Diving Kick: ↓↙← + K', 'No chao / No ar', 'Controle de espaco com Batarangues, gancho puxador e voadora em mergulho.'),
    (700, 1, 'The Flash', 'Tornado e Speed Warp', 'golpe_especial', 'Tornado: ↓→ + P | Speed Warp (Teleporte): →↓← + K', 'No chao', 'Gera furacoes de supervelocidade e atravessa a tela instantaneamente para confundir a defesa.'),
    (700, 1, 'Mulher-Maravilha (Wonder Woman)', 'Lasso, Shield e Flip Kick', 'golpe_especial', 'Lasso da Verdade: ↓→ + P | Shield: ↓← + P | Flip Kick: ↓→ + K', 'No chao', 'Puxa inimigos com o Laco da Verdade, rebate ataques com o escudo e aplica chutes acrobaticos.'),
    (700, 1, 'Aquaman', 'Water Spray, Diving Slam, Double Punches e Slide Kick', 'golpe_especial', 'Water Spray / Water Ball: ↓↘→ + P | Diving Slam: ↓↙← + P | Double Punches: ←↙↓↘→ + P | Slide Kick: ←↙↓↘→ + K', 'No chao', 'Rei dos mares com jato aquatico de longo alcance e rasteira veloz.'),
    (700, 1, 'Arqueiro Verde (Green Arrow)', 'Flaming Arrow, Ice Arrow e Jumping Arrows', 'golpe_especial', 'Flaming Arrow: ↓→ + P (ou ↓↘→ + P) | Ice Arrow: ↓→ + K | Jumping Arrow: ↓← + P | Jumping Power Arrow: ↓← + K', 'No chao / Salto', 'Domina longa distancia alternando flechas flamejantes, congelantes e aereas.'),
    (700, 1, 'Cheetah', 'Rolling Claw e Flying Punch', 'golpe_especial', 'Rolling Claw: ↓← + P | Flying Punch: ←↓→ + K', 'Disponivel no modo VS / Sub-Chefe', 'Extremamente veloz no chao com garras giratorias e saltos felinos.'),
    (700, 1, 'Despero', 'Green Flaming Ball e Jumping Kick', 'golpe_especial', 'Green Flaming Ball: ↓→ + P | Jumping Kick: ↓← + K', 'Disponivel no modo VS / Sub-Chefe', 'Projetil psiquico poderoso e golpes fisicos de alto impacto.'),
    (700, 1, 'Darkseid (Chefe Final)', 'Omega Eye Beams, The Stomp, Arm Swing e Knee Crush', 'golpe_especial', 'Eye Beams (Raios Omega): ↓→ + P (ou ↓↘→ + P) | The Stomp: ←↓→ + K | Arm Swing: ←↓→ + P | Knee Crush: ↓↘→↓↘→ + K', 'Disponivel no modo VS / Chefe Final', 'Lider de Apokolips com Raios Omega de longo alcance e esmagamento brutal.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (700, 2, 'Escolha Livre da Ordem das Fases no Story Mode', 'Mapa Mundi (Modo Historia)', 'Controle 1', 'Selecionar qualquer base no mapa antes de enfrentar Cheetah, Despero e Darkseid', 'Permite escolher qual heroi/clone enfrentar primeiro', 'Permite deixar os confrontos mais dificeis por ultimo enquanto se acostuma com os comandos do heroi escolhido.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (700, 3, 'Detonado da Campanha: Clones da Liga -> Cheetah -> Despero -> Darkseid', 1, '6 Herois Clones -> Cheetah -> Despero -> Darkseid', 'medio', '1. Na historia, Darkseid criou clones roboticos dos membros da Liga da Justica; escolha seu heroi favorito (Superman e Flash sao os mais fortes para iniciantes).\n2. Cheetah e muito veloz no chao: bloqueie suas investidas baixas e puna com projeteis (Laser Beam/Batarang).\n3. Despero e Darkseid: Ambos tem projeteis fortes (Omega Beams de Darkseid). Salte no tempo certo ou use o sopro congelante do Superman / teleporte do Flash para fechar a distancia.', 'Os cenarios tem varios objetos interativos e destrutiveis que podem bloquear ou distrair durante o combate.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (700, 4, 'Tutorial de Mapeamento de 6 Botoes em Justice League Task Force', 'iniciante', 'Controles Blizzard SNES', 'O esquema padrao no SNES divide os 3 Socos em X, Y e L, e os 3 Chutes em B, A e R.\nOs comandos de especiais sao generosos (muitos exigem apenas ↓, → + botao), facilitando combos rapidos com The Flash e Wonder Woman.', 'Socos: Y, X, L | Chutes: B, A, R');
