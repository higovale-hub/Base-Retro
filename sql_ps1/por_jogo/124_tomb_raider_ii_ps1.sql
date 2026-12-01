-- ============================================================================
-- JOGO PLAYSTATION 1: Tomb Raider II
-- ID no Catalogo PS1: 3841 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação/aventura
-- Ano: 1997 | Desenvolvedora: Core Design
-- Arquivo: sql_ps1/por_jogo/124_tomb_raider_ii_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3841, 'tomb-raider-ii-ps1', 'Tomb Raider II', 'Tomb Raider II: Starring Lara Croft', 'ação/aventura', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1997, '1998-01-22', '1997-11-21', '1997-11-21', 'Core Design', 'Eidos Interactive', 1, 'Um dos jogos de acao e aventura mais vendidos do PS1, levando Lara Croft da Grande Muralha da China a Veneza, plataforma de petroleo, navio Maria Doria e Tibete atras da Adaga de Xian.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3841, 1, 'Lara Croft (Novas Habilidades e Veiculos)', 'Escalar Paredes, Sinalizadores (Flares), Lancha de Veneza e Snowmobile', 'habilidade', 'Acender Flare (iluminar cavernas): L2 | Pulo com Mortal 180° (Roll no ar): ○ durante salto | Escalar escadas/paredes texturizadas: ✕ + ↑ | Turbo na Lancha (Veneza): segurar ✕ | Subir/Sair de veiculos: ✕ perto / Roll + direcao para sair', 'Novidades em relacao ao Tomb Raider 1', 'O salto com giro de 180° no ar (Roll) e essencial para desviar de tigres, cultistas e atirar recuando!'),
    (3841, 1, 'Arsenal Completo de Lara', 'Pistolas Duplas, Automatic Pistols, Uzis, M16, Shotgun, Harpoon e Grenade Launcher', 'magia_item', 'Coletar os 3 Dragoes Secretos (Pedra, Jade e Ouro) em cada fase concede bonus gigantes de municao de Uzi, M16 e Grenade Launcher!', 'Bonus ao achar os 3 dragoes da fase', 'O Grenade Launcher e a M16 dizimam os guardioes de jade e o Dragao final em Xian!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3841, 2, 'Todas as Armas/Municao e Pular de Fase (Coreografia do Passo + Giro)', 'Durante a jogabilidade (em pe em terreno plano)', 'Controle 1', 'VERSAO NTSC (Americana): segure R1 (Walk) e dê 1 passo ←, 1 passo →, 1 passo ←, 1 passo ↓, 1 passo ↑ -> solte R1 -> gire 3 voltas completas (360° x3) -> dê um SALTO PARA TRAS (todas as armas/municao/flares!) ou SALTO PARA FRENTE (pular de fase!)\nVERSAO PAL (Europeia): acenda um Flare (L2), segure R1 e dê 1 passo ↑, 1 passo ↓ -> solte R1 -> gire 3 voltas completas -> SALTO PARA TRAS (armas) ou PARA FRENTE (pular fase)!', 'Som de confirmacao (ou tela de fim de fase)', 'A coreografia secreta mais famosa da franquia Tomb Raider no PS1!'),
    (3841, 2, 'Trancar o Mordomo Winston no Freezer da Mansao Croft', 'Croft Manor (Fase de Treino)', 'Controle 1', 'Atraia o mordomo Winston ate a cozinha, entre no freezer aberto, espere ele entrar seguindo voce, saia rapidamente e aperte o botao na parede para trancar a porta!', 'Winston fica preso no freezer sem seguir Lara', 'Easter egg lendario que todo jogador de PS1 fez nos anos 90!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3841, 3, 'Detonado Completo: Grande Muralha -> Veneza -> Maria Doria -> Tibete -> Dragao de Xian', 1, '18 Fases + Home Sweet Home (Invasao a Mansao)', 'dificil', '1. Grande Muralha & Veneza: use a lancha para quebrar barreiras e ativar os portoes temporizados antes de cruzar a linha de chegada.\n2. Offshore Rig & Maria Doria: economize municao de Harpoon debaixo d''agua e sempre acenda Flares em corredores escuros para achar alavancas.\n3. Tibete & Temple of Xian: atenção maxima as armadilhas de espinhos e laminas — salve antes de cada sequencia longa de saltos (nao ha mais limite de cristais de save no TR2!).\n4. Dragon''s Lair: derrube o Dragao com a M16/Uzis e corra imediatamente ate a barriga dele para arrancar a Adaga de Xian antes que ele se levante! Em seguida, sobreviva a fase final "Home Sweet Home" na Mansao Croft.', 'No TR2 de PS1 voce pode salvar livremente a qualquer momento pelo menu do Passaporte — use isso antes de saltos perigosos!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3841, 4, 'Tutorial de Salto Preciso em Grade (Grid Platforming)', 'iniciante', 'Movimentacao Classica Core Design', 'Todo o cenario de Tomb Raider II e construido em blocos (quadrados). Para um salto com corrida perfeito: encoste na beirada usando R1 (Walk), dê exatamente 1 pulo curto para tras (↓ + □) e depois corra e pule (↑ + □) — Lara saltara no ultimo pixel da beirada!', 'R1 (Andar sem cair) | □ (Pular) | ✕ (Agarrar/Acao) | ○ (Rolar 180°) | △ (Sacar Armas)');
