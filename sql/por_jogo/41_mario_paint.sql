-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Mario Paint
-- ID no Catalogo: 864 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: NULL (sem categoria definida)
-- Ano: 1992 | Desenvolvedora: Nintendo R&D1 / Intelligent Systems
-- Arquivo: sql/por_jogo/41_mario_paint.sql
-- Conteudos: 2 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (864, 'mario-paint', 'Mario Paint', NULL, NULL, 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-07-14', '1992-08-17', '1992-12-10', 'Nintendo R&D1 / Intelligent Systems', 'Nintendo', 1, 'Software criativo para SNES Mouse com desenho, animacao, compositor musical e o minigame Gnat Attack. Sem genero de jogo tradicional (tipo_jogo = NULL).');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (864, 1, 'SNES Mouse (Modo Pintura)', 'Rotacao de Carimbos e Voltar Paleta', 'habilidade', 'Botao Direito do Mouse (apos desbloquear nos creditos)', 'Apos ativar codigo na letra N dos creditos', 'Habilita girar carimbos em 90 graus e retroceder cores na paleta usando o botao direito do SNES Mouse.'),
    (864, 1, 'Gnat Attack (Minigame)', 'Mata-Moscas e Pausa', 'habilidade', 'Botao Esquerdo (Bater) | Botao Direito (Pausar)', 'Dentro do minigame Gnat Attack', 'Controla o mata-moscas para eliminar moscas, vespas e o chefe King Watinga sem acertar bombas prestes a explodir.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (864, 2, 'Easter Eggs das Letras "MARIO PAINT"', 'Tela de Titulo', 'SNES Mouse', 'Clicar individualmente em cada letra de MARIO PAINT (M: tamanho do Mario; A: cai na cabeca; R: cria olho e anda; I/O: muda cores e musica; A de Paint: Yoshi)', 'Animacao e som unicos para cada letra', 'Transforma a tela de titulo em um playground interativo cheio de animacoes secretas.'),
    (864, 2, 'Codigo dos Creditos (Rotacao de Carimbos e Botao Direito)', 'Tela de Titulo -> Clicar na letra "N" de PAINT', 'SNES Mouse', 'Durante os creditos, quando aparecer "PROGRAMMER: NORIAKI TERAMOTO", segurar Botao Direito e clicar na letra "N" com o Botao Esquerdo', 'Som de confirmacao nos creditos', 'Desbloqueia a rotacao de carimbos em 90 graus e funcoes extras do botao direito na sessao atual.'),
    (864, 2, 'Musica Secreta Totaka''s Song', 'Tela de Titulo', 'SNES Mouse', 'Aguardar ocioso ate Mario virar de costas e clicar sobre ele', 'Mario assobia/canta a melodia secreta de Kazumi Totaka', 'Ativa a famosa melodia oculta presente em varios jogos classicos da Nintendo.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (864, 3, 'Detonado do Minigame Gnat Attack (Niveis 1 a 3 e King Watinga)', 1, 'Gnat Attack (3 Fases + Loop de 15 Icones)', 'medio', '1. Cada nivel possui 100 insetos comuns (moscas, vespas vermelhas e bombas voadoras) seguidos pelo chefe.\n2. Prioridade de alvos: Elimine imediatamente as vespas vermelhas rapidas que miram sua mao e NUNCA acerte as bombas quando estiverem piscando em vermelho.\n3. Chefe King Watinga: Foque seus cliques diretamente no corpo da mosca robotica gigante enquanto desvia dos misseis e moscas menores. Ele muda de cor conforme recebe dano e explode apos cerca de 20 acertos diretos.\n4. Apos vencer o Nivel 3, o jogo reinicia mais rapido e concede um icone permanente no canto superior esquerdo (ate 15 ciclos completos).', 'Use o botao direito do mouse para pausar rapidamente caso a tela fique lotada de vespas e bombas.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (864, 4, 'Tutorial do Compositor Musical e Ferramenta de Animacao', 'iniciante', 'Criacao de Musica e Animacao', 'No Compositor Musical (icone de clave de sol), voce seleciona ate 15 timbres representados por icones divertidos (cogumelo, cachorro, gato, estrela, Yoshi, barco, etc.) e posiciona notas na pauta musical, ajustando o andamento (tempo) e repeticao (loop).\nNa Ferramenta de Animacao (icone de claquete), desenhe quadros em sequencia (4, 6 ou 9 frames), utilize carimbos personalizados criados no editor de stamps e combine sua animacao com a trilha sonora criada no compositor!', 'SNES Mouse: Botao Esquerdo (Desenhar/Posicionar Nota) | Icone de Borracha/Cachorro (Desfazer)');
