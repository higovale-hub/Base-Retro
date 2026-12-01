-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Super Mario Kart
-- ID no Catalogo: 1527 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1992 | Desenvolvedora: Nintendo EAD
-- Arquivo: sql/por_jogo/70_super_mario_kart.sql
-- Conteudos: 3 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1527, 'super-mario-kart', 'Super Mario Kart', NULL, 'corrida', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-08-27', '1992-09', '1993-01-21', 'Nintendo EAD', 'Nintendo', 2, 'Precursor dos jogos de corrida de kart usando Mode 7 no SNES, com itens, copas ate 150cc e codigos secretos de tela.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1527, 1, 'Todos os Pilotos', 'Rocket Start (Largada Turbo)', 'habilidade', 'Segurar B (Acelerador) entre a 1ª e a 2ª luz vermelha do Lakitu', 'Contagem regressiva da largada', 'Garante uma arrancada explosiva na largada sem patinar o motor.'),
    (1527, 1, 'Todos os Pilotos', 'Pulo e Derrapagem (Power Slide)', 'habilidade', 'Pressionar R ou L + direcionar curva no D-Pad', 'Em curvas fechadas ou para saltar obstaculos', 'Salta sobre manchas de oleo/cascos e permite contornar curvas fechadas mantendo alta velocidade.'),
    (1527, 1, 'Item Pena (Feather)', 'Salto de Atalho', 'magia_item', 'Pressionar A com a Pena no inventario', 'Especialmente em Ghost Valley e Koopa Beach', 'Lanca o kart bem alto no ar, permitindo pular muros, abismos e cortar grandes trechos da pista.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1527, 2, 'Personagem Encolhido (Mini Racer)', 'Tela de Selecao de Piloto (Grand Prix)', 'Controle 1', 'Destacar o piloto, segurar Y e pressionar A', 'O piloto encolhe na tela de selecao', 'Inicia a corrida em tamanho minusculo (mesma velocidade maxima, mas pode ser esmagado pelos rivais; pegar Cogumelo restaura o tamanho).'),
    (1527, 2, 'Liberar Special Cup Imediatamente', 'Tela de Selecao de Copa (Time Trial ou 2P Match Race)', 'Controle 1', 'Com o cursor em Mushroom Cup, pressionar: L, R, L, R, L, L, R, R, A', 'A Special Cup aparece liberada para selecao', 'Desbloqueia instantaneamente as pistas da Special Cup (incluindo Rainbow Road) sem precisar vencer a 100cc.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1527, 3, 'Detonado das Copas (Mushroom, Flower, Star e Special Cup 150cc)', 1, 'Grand Prix 50cc, 100cc e 150cc', 'medio', '1. Mushroom e Flower Cup: Foque em coletar 10 moedas logo na primeira volta para atingir velocidade maxima e evitar rodar ao encostar nos rivais.\n2. Star Cup (100cc): Domine o pulo com R/L em Koopa Beach e Ghost Valley para cortar curvas; vencer Ouro nas 3 copas em 100cc libera a Special Cup.\n3. Special Cup (150cc): Em Donut Plains 3 e Vanilla Lake 2, evite blocos de gelo e agua; em Rainbow Road, nunca use derrapagem exagerada perto das bordas sem mureta — prefira soltar brevemente o acelerador nas curvas de 90 graus.', 'Na 150cc os rivais de CPU usam habilidades exclusivas (como ovos de Yoshi e estrelas de Mario); guarde um Casco Verde ou Banana atras do kart segurando A ou use a Pena para atalhos.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1527, 4, 'Tutorial de Classes de Pilotos, Moedas e Derrapagem Controlada', 'iniciante', 'Mecanicas de Corrida', 'Os 8 pilotos dividem-se em 4 classes ocultas:\n- Equilibrados (Mario e Luigi): Bons em tudo.\n- Aceleracao (Toad e Koopa Troopa): Recuperam rapido apos colisoes e fazem curvas com facilidade.\n- Direcao/Manobra (Princesa e Yoshi): Otimo controle em pistas sinuosas.\n- Pesados (Bowser e Donkey Kong Jr.): Maior velocidade final, mas aceleracao lenta.\nRegra de Ouro das Moedas: Sempre tente carregar 10 moedas — elas aumentam sua velocidade maxima. Se ficar com 0 moedas e encostar em outro kart, voce rodara na pista automaticamente!', 'B (Acelerar) | R/L (Pular/Derrapar) | A (Usar Item)');
