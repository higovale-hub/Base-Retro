-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Top Gear 2
-- ID no Catalogo: 1766 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1993 | Desenvolvedora: Gremlin Graphics
-- Arquivo: sql/por_jogo/82_top_gear_2.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1766, 'top-gear-2', 'Top Gear 2', 'Top Racer 2 (JP)', 'corrida', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-12-22', '1993-08', '1993', 'Gremlin Graphics', 'Kemco', 2, 'Sequencia de enorme sucesso no Brasil e no mundo, adicionando loja de upgrades (motor, cambio, pneus de chuva/seco, armadura e nitro), danos no carro, mudanca climatica e 16 paises.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1766, 1, 'Carro Customizavel', 'Nitro e Troca de Marcha / Upgrades da Loja', 'habilidade', 'Acionar Nitro (Y/L) nas retas | Comprar upgrades de Motor, Cambio, Pneus Seco/Chuva e Armadura entre corridas', 'Com dinheiro ganho nas posicoes e sacos de "$" na pista', 'Evolui gradualmente o carro para suportar pistas molhadas, neve e adversarios muito mais velozes.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1766, 2, 'Password Carro 100% Equipado (Max Upgrades no Inicio)', 'Menu Principal -> Continue Game', 'Controle 1', '4N85 BJR6 6HJ5 8#H65 RNM##', 'Inicia na Australasia com o carro totalmente tunado e muito dinheiro', 'Permite começar a campanha ja no limite maximo de motor, cambio, pneus, armadura e nitro!'),
    (1766, 2, 'Truque de Escolher Qualquer Pais com Carro 100% Tunado', 'Continue Game -> Pausa -> Continue Country', 'Controle 1', '1) Usar o password 4N85 BJR6 6HJ5 8#H65 RNM## e iniciar a corrida | 2) Pausar e apertar L + R + Start | 3) Ir em Continue Country, escolher qualquer pais e apertar A ("Invalid Password" -> Start) | 4) Voltar em Continue Game e iniciar', 'Carrega o pais escolhido mantendo o carro 100% equipado', 'Famoso macete de memoria do cartucho para correr em qualquer um dos 16 paises com upgrade maximo.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1766, 3, 'Detonado da Loja de Upgrades e 16 Paises (64 Pistas)', 1, 'Australasia ate USA (16 Paises)', 'medio', '1. Prioridade de compra na loja: (1) Pneus de Chuva/Seco conforme o clima da proxima pista (sempre confira o icone de previsao do tempo!); (2) Motor (Engine) e Cambio (Gearbox) para velocidade maxima; (3) Armadura para resistir a batidas no trafego.\n2. Colete os icones "N" (Nitro extra), "$" (Dinheiro) e "S" (Speed Boost) espalhados pelas pistas.\n3. Em pistas de neve ou chuva forte, reduza antes das curvas fechadas se ainda nao tiver comprado os pneus Wet Weather de nivel mais alto.', 'Se o carro sofrer muito dano na barra de armadura, sua velocidade maxima cai drasticamente — evite colisoes traseiras no trafego.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1766, 4, 'Tutorial de Clima, Pneus e Economia de Nitro em Top Gear 2', 'iniciante', 'Estrategia Top Gear 2', 'Diferente do primeiro Top Gear, em Top Gear 2 NAO existe parada de Pit Stop para gasolina — em vez disso voce gerencia a integridade da Armadura e escolhe entre pneus de pista seca ou molhada antes de cada pais.', 'L + R + Start pausado (Voltar ao menu) | Conferir clima antes de comprar pneus');
