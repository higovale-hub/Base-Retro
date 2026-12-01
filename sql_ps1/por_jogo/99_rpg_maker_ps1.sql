-- ============================================================================
-- JOGO PLAYSTATION 1: RPG Maker
-- ID no Catalogo PS1: 2941 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA
-- Tipo do Jogo: NULL (sem categoria definida)
-- Ano: 1997 | Desenvolvedora: Kuusou Kagaku / ASCII
-- Arquivo: sql_ps1/por_jogo/99_rpg_maker_ps1.sql
-- Conteudos: 1 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2941, 'rpg-maker-ps1', 'RPG Maker', 'RPG Tsukuru 3 (JP)', NULL, 'PlayStation 1 (Multirregião)', 'JP, NA', 'Oficial Retail', 1997, '1997-11-27', '2000-09-19', NULL, 'Kuusou Kagaku / ASCII', 'Agetec', 1, 'Software criativo de desenvolvimento de RPGs no PlayStation 1 (sem genero de jogo tradicional -> tipo_jogo = NULL), permitindo criar mapas, sprites (Anime Maker), musicas, eventos e jogos inteiros salvos no Memory Card.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2941, 1, 'Ferramentas de Criacao (Map, Event, Monster e Anime Maker)', 'Criacao Completa de RPGs 2D no Console', 'habilidade', 'Map Editor (cidades, masmorras e mapa mundi) | Event Editor (dialogos, lojas, chefes, switches) | Anime Maker (desenhar sprites e efeitos quadro a quadro) | Sample Game "Goblin''s Crown" incluido!', 'Requer Memory Card para salvar projetos', 'Permite criar e compartilhar RPGs completos diretamente no PlayStation 1!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2941, 2, 'Jogar o RPG Completo de Exemplo (Goblin''s Crown)', 'Menu Principal -> Play Game -> Sample Game', 'Controle 1', 'Carregar o jogo de demonstracao incluido no disco para estudar como eventos, switches, bau e batalhas sao montados na pratica', 'Inicia o RPG de exemplo completo', 'Melhor forma de aprender a programar eventos complexos no RPG Maker de PS1.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2941, 3, 'Guia Rapido para Criar seu Primeiro RPG no PlayStation 1', 1, 'Database -> Mapas -> Eventos -> Teste no Memory Card', 'facil', '1. Comece configurando seus Herois, Magias, Itens e Monstros no menu Database.\n2. Desenhe uma vila inicial e uma masmorra no Map Editor, ligando-as com eventos de teleporte (Move Location).\n3. Use Switches (interruptores logicos ON/OFF) para controlar baus ja abertos, chefes derrotados e progresso da historia!', 'Reserve um Memory Card inteiro dedicado aos seus projetos, pois jogos completos consomem varios blocos!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2941, 4, 'Tutorial de Switches (Variaveis Logicas) para Eventos de RPG', 'iniciante', 'Design de Jogos PS1', 'Para que um bau de tesouro nao de itens infinitos: na Pagina 1 do evento, entregue o item e ative "Switch 001 = ON"; na Pagina 2, coloque a condicao "Switch 001 = ON" e mude o grafico para bau aberto!', 'Pagina 1: Dar Item + Switch ON -> Pagina 2: Condicao Switch ON (Bau aberto)');
