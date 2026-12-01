-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Dragon: The Bruce Lee Story
-- ID no Catalogo: 360 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Virgin Interactive
-- Arquivo: sql/por_jogo/25_dragon_the_bruce_lee_story.sql
-- Conteudos: 4 poderes/comandos | 4 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (360, 'dragon-the-bruce-lee-story', 'Dragon: The Bruce Lee Story', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1995, NULL, '1995-07', '1995-02-23', 'Virgin Interactive', 'Acclaim Entertainment', 3, 'Baseado no filme biografico de Bruce Lee, combina lutas 1v1 (e modo para ate 3 jogadores com Multitap!), 3 posturas via barra de Chi (Normal, Fighter e Nunchaku) e codigos no menu Options.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (360, 1, 'Bruce Lee (Modo Normal)', 'Socos Rapidos, Chutes Direcionais e Esquiva', 'habilidade', 'Soco (Y), Chute (B), Bloqueio/Esquiva (L/R), Voadora (Pulo + B), Rasteira (↓ + B)', 'Inicio da luta com barra Chi baixa', 'Estilo basico focado em acumular Chi golpeando e bloqueando ataques.'),
    (360, 1, 'Bruce Lee (Modo Fighter)', 'Chute Voador Duplo, Golpes de Furia e Velocidade Extra', 'golpe_especial', 'Com barra de Chi na metade, ativar Modo Fighter (botao dedicado): desbloqueia chutes aereos multiplos, combos mais velozes e maior dano', 'Barra de Chi >= 50%', 'Aumenta drasticamente a agilidade e desbloqueia tecnicas classicas de Jeet Kune Do.'),
    (360, 1, 'Bruce Lee (Modo Nunchaku)', 'Golpes de Longo Alcance com Nunchaku (Chi Maximo)', 'combo_tecnica', 'Com barra de Chi cheia (100%), ativar Modo Nunchaku: combos giratorios de longo alcance, defesa expandida e dano massivo contra multiplos inimigos', 'Barra de Chi em 100% (ou codigo Chi Infinito)', 'Estado supremo de Bruce Lee capaz de encerrar lutas contra chefes em poucos acertos.'),
    (360, 1, 'Oponentes da Campanha (Marinheiros, Cozinheiros, Johnny Sun e Phantom)', 'Estrategias Contra os Chefes e Lutas 1 vs 2', 'habilidade', 'Marinheiros/Cozinheiros (2v1): saltar por cima para manter ambos do mesmo lado | Johnny Sun: punir chutes altos | Phantom (Chefe Final): guardar Nunchaku para quebrar sua guarda demoniaca', 'Campanha Story Mode (e modo 2P/3P)', 'No modo Multiplayer (ate 3 jogadores com Multitap), todos controlam versoes de Bruce Lee em batalhas simultaneas.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (360, 2, 'Selecao de Fases (Level Select)', 'Menu Options -> Destacar "Sound Test"', 'Controle 1', 'B, A, R, B, A, R, A', 'Ao iniciar Story Mode permite escolher qualquer fase', 'Libera saltar diretamente para qualquer luta da historia de Bruce Lee.'),
    (360, 2, 'Chi Infinito (Infinite Chi)', 'Menu Options -> Destacar "Sound"', 'Controle 1', 'Select, A, L, A, R, Y', 'Confirmacao no menu', 'Mantem a barra de Chi sempre cheia para usar golpes especiais e Nunchakus a vontade.'),
    (360, 2, 'Modo Sangue e Menu Debug', 'Menu Options -> Destacar "Difficulty"', 'Controle 1', 'Sangue: B, L, A, ↓, ↓, Y | Debug: L, A, R, R, Y', 'Opcoes extras liberadas', 'Habilita efeitos de sangue ou menu oculto de depuracao.'),
    (360, 2, 'Camera Lenta e Modo Screenshot', 'Durante o Jogo (Pausado)', 'Controle 1', 'Pausar e apertar: B, A, B, Y, ↓, ↑, L, L', 'Menu de pausa extra aparece', 'Permite ativar camera lenta ou ocultar textos da tela.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (360, 3, 'Detonado da Historia de Bruce Lee ate o Phantom (Demonio)', 1, 'Marinheiros -> Cozinheiros -> Johnny Sun -> Phantom', 'dificil', '1. Muitas lutas do Story Mode colocam Bruce contra 2 inimigos simultaneamente: nunca fique entre os dois! Salte sobre um deles para manter ambos do mesmo lado da tela.\n2. Encha sua barra de Chi e ative o Nunchaku assim que possivel para derrubar oponentes resistentes rapidamente.\n3. Chefe Final Phantom (o demonio dos pesadelos): Extremamente resistente e rapido; abuse do Nunchaku e chutes voadores bem cronometrados.', 'Se ficar travado em alguma fase, use o codigo B, A, R, B, A, R, A no Sound Test para treinar fases especificas.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (360, 4, 'Tutorial da Barra de Chi e Modos de Combate de Bruce Lee', 'iniciante', 'Sistema de Chi', 'Em Dragon: The Bruce Lee Story, a barra de Chi e o coracao da jogabilidade: ela determina se Bruce esta no modo basico, no modo Fighter (mais agil e com golpes extras) ou com os Nunchakus equipados. Sofrer muitos golpes seguidos drena seu Chi.', 'Menu Options (Sound): Select, A, L, A, R, Y (Chi Infinito para treino)');
