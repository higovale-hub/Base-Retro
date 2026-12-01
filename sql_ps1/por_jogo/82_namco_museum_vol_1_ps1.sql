-- ============================================================================
-- JOGO PLAYSTATION 1: Namco Museum Vol. 1
-- ID no Catalogo PS1: 2241 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: NULL (sem categoria definida)
-- Ano: 1995 | Desenvolvedora: Namco
-- Arquivo: sql_ps1/por_jogo/82_namco_museum_vol_1_ps1.sql
-- Conteudos: 1 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2241, 'namco-museum-vol-1-ps1', 'Namco Museum Vol. 1', 'ナムコミュージアム VOL.1 (JP)', NULL, 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-11-22', '1996-06-10', '1996-08-17', 'Namco', 'Namco', 2, 'Coletanea interativa em museu 3D (sem genero unico -> tipo_jogo = NULL) reunindo 7 classicos de arcade emulados com fidelidade (Pac-Man, Galaga, Rally-X, New Rally-X, Pole Position, Bosconian e Toy Pop).');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2241, 1, '7 Arcades Classicos + Museu 3D Interativo', 'Modos de Tela Vertical (TATE) e Dip Switches de Arcade', 'habilidade', 'Cada gabinete permite configurar vidas, dificuldade, modo de tela vertical (TATE) e explorar salas do museu com flyers, artes conceituais e historico original dos arcades!', 'Coletanea multigenero (tipo_jogo = NULL)', 'Permite jogar Pac-Man, Galaga, Pole Position e Rally-X com opcoes autenticas de placa arcade.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2241, 2, 'Desbloquear Salas Secretas e Trofeus do Museu 3D', 'Exploracao do Museu + Recordes nos 7 Jogos', 'Controle 1', 'Alcancando pontuacoes-chave nos 7 arcades, novas vitrines, modelos 3D e curiosidades de desenvolvimento sao abertos dentro do predio do museu', 'Novas salas e exibicoes liberadas', 'Incentiva explorar todos os 7 jogos da coletanea.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2241, 3, 'Guia dos 7 Classicos da Coletanea (Pac-Man, Galaga, Pole Position e Mais)', 1, 'Museu 3D -> 7 Gabinetes Arcade', 'facil', '1. Galaga: deixe um chefe Boss Galaga capturar sua nave com o raio trator e depois abata o chefe enquanto ele mergulha para resgatar sua nave e formar a Nave Dupla (tiro dobrado!).\n2. Pac-Man: decore o padrao de cada fantasma (Blinky persegue direto, Pinky corta pela frente) e use os tuneis laterais para despistar.\n3. Pole Position: troque para marcha alta (High) logo apos atingir velocidade na arrancada para classificar na pole!', 'Por reunir corrida, tiro, labirinto e acao alem do museu virtual 3D, este titulo recebe tipo_jogo = NULL na base!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2241, 4, 'Tutorial de Configuracao de Dip Switches nos Gabinetes', 'iniciante', 'Coletanea Arcade', 'Antes de iniciar cada maquina no museu, abra o menu de configuracao (Select/Options) para ajustar numero de vidas, pontuacao de vida extra e rotacao da tela para o formato vertical original de arcade.', 'Select/Options no gabinete -> Dip Switches');
