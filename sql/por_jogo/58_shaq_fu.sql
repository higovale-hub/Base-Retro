-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Shaq Fu
-- ID no Catalogo: 1280 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Delphine Software
-- Arquivo: sql/por_jogo/58_shaq_fu.sql
-- Conteudos: 7 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1280, 'shaq-fu', 'Shaq Fu', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1994, NULL, '1994-10-28', '1994-10-28', 'Delphine Software', 'Electronic Arts', 2, 'Curioso jogo de luta estrelado pelo astro da NBA Shaquille O''Neal transportado para outra dimensao, trazendo 7 lutadores jogaveis na versao SNES e codigos no menu Options.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1280, 1, 'Shaq (Shaquille O''Neal)', 'Shaquriken, Shaq Kick e Teleport Slam', 'golpe_especial', 'Shaquriken (Projetil): ↓↘→ + P | Shaq Kick: ↓↘→ + K | Teleport Slam: ←↙↓↘→ + K | Taunt/Kata: R | Move Boost: L', 'Protagonista', 'Shaq dispara shurikens de energia, voadora reta e teleporte esmagador.'),
    (1280, 1, 'Krazy Kaori', 'Cat''s Claw, Cyclone, Energy Bomb e Teleport Kick', 'golpe_especial', 'Cat''s Claw: ↓↙← + B (FK) | Cyclone: ↓↙← + A (PK, segurar para manter) | Energy Bomb: ←↙↓↘→ + B | Teleport Kick: ←↙↓↘→ + A', 'Elenco completo SNES (7 lutadores)', 'Guerreira felina velocissima com ciclone giratorio e teleporte em fumaca.'),
    (1280, 1, 'Beast', 'Sonic Roar, Spitfire e Thermal Blast', 'golpe_especial', 'Sonic Roar (acerta em toda a tela!): →↓←→ + X (PP) | Spitfire (Fogo): ↓→ + Y (FP) | Thermal Blast: ↓← + Y', 'Disponivel no modo Duel / Music Test 3', 'Fera brutal cujo rugido sonico atinge o inimigo em qualquer ponto da tela.'),
    (1280, 1, 'Sett Ra (Chefe Final)', 'Mummy Wrap e Wedge Charge', 'golpe_especial', 'Mummy Wrap (Faixas de Mumia): →↓← + B (FK) | Wedge Charge: →↓→ + A (PK)', 'Chefe final da historia / Modo Duel', 'Mumia farao com faixas de medio alcance e investida energizada veloz.'),
    (1280, 1, 'Mephis', 'Lightning Arc, Lightning Jaws e Burning Touch', 'golpe_especial', 'Lightning Arc (Raio em toda a tela!): ←↙↓↘→ + A (PK) | Lightning Jaws: ↓↘→ + B (FK) | Burning Touch: ↓↙← + B', 'Disponivel no modo Duel / Music Test 5', 'Feiticeiro eletrico capaz de invocar relampagos direto sobre o rival.'),
    (1280, 1, 'Voodoo', 'Eagle Claw e Voodoo Doll', 'golpe_especial', 'Eagle Claw: ←↙↓↘→ + Y/X | Voodoo Doll: ↓↙← + A (PK) -> apertar ataque para espetar o boneco e ferir o rival de longe!', 'Disponivel no modo Duel', 'Sacerdotisa mistica que causa dano a distancia espetando seu boneco de vodu.'),
    (1280, 1, 'Rajah', 'Scimitar Spiral, Sword Shockwave e Thunder Clap', 'golpe_especial', 'Scimitar Spiral: →↓← + B (FK) | Sword Shockwave: ←↓← + A (PK) | Thunder Clap: →↓→ + B (FK)', 'Disponivel no modo Duel / Music Test 7', 'Guerreiro armado com duas cimitarras que giram pela arena e geram ondas de choque.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1280, 2, 'Jogar com Chefes / Personagens Secretos do Story Mode', 'Menu Options -> Music Test', 'Controle 1', 'Selecionar o numero da musica do personagem desejado (ex: 3 = Beast, 5 = Mephis, 7 = Rajah) e apertar: ↑, ↓, B, ←, →, B, Start', 'Inicia o jogo com o personagem secreto selecionado', 'Permite controlar os chefes do Modo Historia diretamente.'),
    (1280, 2, 'Ativar Modo Sangue (Blood Code)', 'Menu Options', 'Controle 1', 'Y, X, B, A, L, R', 'Confirmacao sonora no menu', 'Habilita efeitos de sangue nos impactos durante os combates.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1280, 3, 'Detonado do Modo Historia: Resgatando Nezu de Sett-Ra', 1, 'Mapa da Dimensao -> Kaori, Beast, Mephis, Voodoo, Rajah -> Sett-Ra', 'medio', '1. No modo Historia, voce caminha pelo mapa enfrentando cada guardiao antes da batalha final contra a mumia Sett-Ra.\n2. Como os sprites sao menores e o cenario e bem largo, aproveite o longo alcance das pernas do Shaq e abuse de chutes voadores recuados contra a CPU.\n3. Contra Sett-Ra, mantenha-se proximo apos bloquear suas faixas para interromper seus golpes lentos.', 'No SNES a versao possui exatamente 7 personagens jogaveis (elenco reduzido em comparacao ao Mega Drive), alem dos modos Duel e Tournament.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1280, 4, 'Tutorial de Espacamento e Botoes em Shaq Fu (SNES)', 'iniciante', 'Combate e Espacamento', 'Por usar animacoes rotoscopadas da Delphine Software (mesma produtora de Flashback), os golpes tem animacao mais longa: evite apertar botoes sem parar e priorize chutes de longo alcance e especial no contra-ataque. O botao L aciona o Move Boost e R executa o Kata/Taunt.', 'Y (FP) | X (PP) | B (FK) | A (PK) | L (Move Boost) | R (Taunt/Kata)');
