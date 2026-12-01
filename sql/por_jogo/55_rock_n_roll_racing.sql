-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Rock n' Roll Racing
-- ID no Catalogo: 1189 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1993 | Desenvolvedora: Silicon & Synapse (Blizzard)
-- Arquivo: sql/por_jogo/55_rock_n_roll_racing.sql
-- Conteudos: 1 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1189, 'rock-n-roll-racing', 'Rock n'' Roll Racing', NULL, 'corrida', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1994-01-03', '1993-06', '1994-03-31', 'Silicon & Synapse (Blizzard)', 'Interplay', 2, 'Classico cult de combate veicular isometrico criado pela Blizzard com trilha de rock classico (Black Sabbath, Deep Purple, Steppenwolf), narrador Larry "Supermouth" Huffman e o piloto secreto Olaf!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1189, 1, 'Todos os Veiculos', 'Armas Frontais, Minas Traseiras e Nitro/Jump', 'habilidade', 'Y (Disparar arma frontal — Plasma/Misseis) | X (Soltar Mina/Oleo atras) | A (Nitro ou Salto Jump conforme o carro)', 'Recarregam automaticamente a cada nova volta!', 'Cada volta concluida recarrega todas as cargas de armas, minas e nitro — use-as agressivamente antes de cruzar a linha de chegada!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1189, 2, 'Desbloquear o Piloto Secreto Olaf (de The Lost Vikings)', 'Tela de Selecao de Piloto', 'Controle 1', 'Segurar L + R + Select simultaneamente e mover o D-Pad alem dos pilotos normais (destacar Tarquinn e apertar → segurando L + R + Select)', 'Olaf aparece com todos os atributos aprimorados!', 'Libera o viking Olaf com +1 em Velocidade, Aceleracao, Pulo e Curva — o melhor piloto do jogo!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1189, 3, 'Detonado das Divisoes Planetarias: Chem VI ate Inferno', 1, 'Chem VI -> Drakonis -> Bogmire -> New Mojave -> NHO -> Inferno', 'medio', '1. Comece escolhendo Olaf (usando o codigo L + R + Select) ou Snake Sanders/Jake Badlands.\n2. Ordem de carros recomendada: junte dinheiro para trocar o Marauder pelo Dirt Devil, depois Air Blade (pula obstaculos!) e finalmente o Havac (flutua sobre terrenos dificeis!).\n3. Em toda corrida, gaste TODOS os seus tiros, minas e nitros antes de cruzar a linha de chegada, pois eles sao 100% recarregados na volta seguinte!\n4. Junte pontos suficientes para subir da Divisao B para a Divisao A em cada planeta e avançar ate Inferno.', 'Alem de vencer corridas, destruir adversarios ("is in another time zone!") rende dinheiro bonus extra para tunar seu carro mais rapido!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1189, 4, 'Tutorial de Upgrade de Carros e Regra da Recarga por Volta', 'iniciante', 'Estrategia Rock n Roll Racing', 'Nunca guarde Nitro ou Armas de uma volta para outra: ao passar pela linha de largada, todo seu estoque e restaurado ao maximo! Priorize comprar primeiro Motor, Pneus e Nitro antes de gastar tudo em armadura.', 'Selecao de Piloto: L + R + Select + → (Olaf) | Y (Arma) | X (Mina) | A (Nitro/Jump)');
