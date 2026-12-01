-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Power Moves
-- ID no Catalogo: 1131 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1992 | Desenvolvedora: Kaneko
-- Arquivo: sql/por_jogo/51_power_moves.sql
-- Conteudos: 8 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1131, 'power-moves', 'Power Moves', 'Power Athlete (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-11-27', '1993-01', '1993-10-04', 'Kaneko', 'Kaneko', 2, 'Lancado como Power Athlete no Japao, coloca o jogador no controle de Joe (ou todos os 7 lutadores + chefe Ranker no modo VS) subindo em poder e atributos apos cada luta.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1131, 1, 'Joe', 'Projetil de Energia, Chute Voador e Combo Equilibrado', 'golpe_especial', 'Especiais via direcional + Soco/Chute (evolui Forca, Velocidade e Resistencia no 1P) | Movimentacao livre em profundidade no ringue', 'Protagonista (1P e VS)', 'Artista marcial americano equilibrado que sobe de nivel a cada oponente vencido.'),
    (1131, 1, 'Nick', 'Chutes Velozes e Ataques Acrobaticos', 'golpe_especial', 'Especiais de chutes rapidos com direcional + Chute | Grande velocidade de deslocamento no eixo vertical', 'Jogavel no modo VS', 'Lutador agil especializado em chutes velozes e esquivas laterais.'),
    (1131, 1, 'Bobby', 'Agarroes Poderosos e Investida de Luta Livre', 'golpe_especial', 'Agarroes de curta distancia + investidas pesadas com direcional + Soco', 'Jogavel no modo VS', 'Lutador de forca bruta focado em impactos diretos de alto dano.'),
    (1131, 1, 'Gai', 'Golpes Ninjas e Projeteis Rapidos', 'golpe_especial', 'Projeteis e ataques cortantes velozes via direcional + Soco/Chute', 'Jogavel no modo VS', 'Ninja tradicional com excelente mobilidade e golpes surpresa.'),
    (1131, 1, 'Gran', 'Socos Colosssais e Pressao Blindada', 'golpe_especial', 'Golpes pesados de altissimo dano com direcional + Soco forte', 'Jogavel no modo VS', 'Gigante brutal com enorme resistencia fisica.'),
    (1131, 1, 'Ushi', 'Empurrao de Sumo e Esmagamento Sismico', 'golpe_especial', 'Investida de sumo + salto esmagador com direcional + Soco/Chute', 'Jogavel no modo VS', 'Lutador inspirado no sumo capaz de dominar o centro do ringue.'),
    (1131, 1, 'Reiji', 'Tecnicas Balanceadas de Artes Marciais', 'golpe_especial', 'Combina velocidade de chutes com projetil/contra-ataques precisos', 'Jogavel no modo VS', 'Rival tecnico muito equilibrado entre forca e agilidade.'),
    (1131, 1, 'Ranker (Chefe Final)', 'Golpes Supremos do Campeao', 'golpe_especial', 'Password para jogar com Ranker no VS: EYV G9DG 2Q7 | Especiais de altissimo alcance e dano maximo', 'Chefe Final / Jogavel no VS via password', 'Campeao mundial final com atributos superiores liberavel por password.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1131, 2, 'Passwords de Chefe, Poder Maximo e Salas Bonus', 'Tela de Password', 'Controle 1', 'Fase Final / Poder Maximo: MPV XRPO JM7 | Jogar com Chefe Ranker no VS: EYV G9DG 2Q7 | Chefe Final 1P: EVA FG0O N97 | Bonus 1: CC5P92G$K$ | Bonus 2: K:6HJ&HF17', 'Carrega diretamente no estado escolhido', 'Libera jogar com o chefe Ranker no Versus, ir direto ao ultimo chefe com poder maximo ou testar salas bonus.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1131, 3, 'Detonado Mundial de Joe ate o Chefe Ranker', 1, '7 Desafiantes Internacionais -> Chefe Final Ranker', 'medio', '1. No modo 1P voce comeca apenas com Joe e ganha pontos de experiencia (Forca, Velocidade, Resistencia) ao vencer cada oponente.\n2. Aproveite a profundidade da arena (pequena movimentacao para cima/baixo semelhante a um ringue) para esquivar de investidas lineares.\n3. Contra o chefe final Ranker, use o password de poder maximo se quiser testar o combate no limite dos atributos.', 'No modo Versus todos os 7 lutadores ficam liberados e o password EYV G9DG 2Q7 tambem destrava Ranker!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1131, 4, 'Tutorial de Movimentacao no Ringue e Passwords de Atributos', 'iniciante', 'Mecanicas Power Moves', 'Power Moves utiliza um ringue com leve profundidade no eixo vertical, permitindo desviar para o fundo/frente alem de pular e bloquear. Anote sempre o password de 10 caracteres apos cada luta para preservar os upgrades de Joe.', 'Passwords de 10 caracteres na tela inicial (ex: MPV XRPO JM7)');
