-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Disney's Aladdin
-- ID no Catalogo: 313 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1993 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/15_disneys_aladdin.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (313, 'disneys-aladdin', 'Disney''s Aladdin', NULL, 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-11-26', '1993-11-15', '1994-01-27', 'Capcom', 'Capcom', 1, 'Classico de plataforma da Capcom (dirigido por Shinji Mikami) com animacao fluida, acrobacias em toldos e barras, fuga no Tapete Magico, Gemas Vermelhas e passwords por retratos.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (313, 1, 'Aladdin', 'Pulo Acrobatico, Planagem com Lenco e Arremesso de Macas', 'habilidade', 'R no ar (Planar com o lenco) | Y (Jogar Maca para atordoar inimigos) | B sobre guardas (Quicar na cabeca)', 'A qualquer momento', 'Permite planar com precisao entre plataformas estreitas, derrubar guardas e acionar interruptores distantes.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (313, 2, 'Passwords de Todas as Fases (Retratos de Personagens)', 'Menu Principal -> Password', 'Controle 1', 'Fase 2 (Caverna): Genie - Abu - Aladdin - Sultan | Fase 3 (Fuga): Jafar - Abu - Jasmine - Genie | Fase 4 (Lampada): Genie - Jafar - Aladdin - Abu | Fase 5 (Piramide): Abu - Aladdin - Genie - Jasmine | Fase 6 (Palacio): Jafar - Jasmine - Aladdin - Jafar | Fase 7 (Jafar Final): Aladdin - Jasmine - Abu - Sultan | Bonus Tapete: Jasmine - Jafar - Sultan - Jasmine', 'Salta diretamente para a fase escolhida', 'Lista completa dos passwords oficiais de 4 retratos da versao Capcom de SNES.'),
    (313, 2, 'Selecao de Fases (Stage Select)', 'Menu Options', 'Controle 2', 'No Controle 2 pressionar: L, R, Start, Select, X, Y, A, B', 'Libera escolha direta de fase', 'Permite acessar qualquer estagio diretamente pelo menu de opcoes.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (313, 3, 'Detonado das 7 Fases, 70 Gemas Vermelhas e Batalha contra Jafar Cobra', 1, 'Agrabah -> Caverna -> Lampada do Genio -> Jafar', 'medio', '1. Colete os Escaravelhos Dourados (Golden Scarabs) em cada fase para girar a roleta do Genio ao final e ganhar vidas e continues.\n2. Colete todas as 70 Gemas Vermelhas (10 por fase) para ver o final estendido especial de Aladdin e Jasmine!\n3. Fuga da Caverna (Fase 3): Memorize os avisos de pedras caindo e ondas de lava; mantenha o Tapete no terco esquerdo da tela para ter tempo de reacao.\n4. Chefe Final Jafar: Na forma humana, quique sobre a cabeca dele e desvie dos raios; na forma de Cobra Gigante, pule sobre o fogo no chao, acerte a cabeca com pulos ou macas quando ela baixar.', 'Diferente da versao de Mega Drive (onde Aladdin usa espada), no SNES Aladdin e focado em acrobacias, saltos e macas!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (313, 4, 'Tutorial de Pulo com Impulso em Barras e Planagem com o Lenco', 'iniciante', 'Acrobacias em Aladdin', 'Segurar R no ar abre o lenco de Aladdin para desacelerar a queda — essencial nas fases da Lampada do Genio e da Piramide. Ao girar em barras horizontais, solte no angulo superior para ganhar impulso extra ate areas secretas.', 'B (Pular) | R no ar (Planar) | Y (Maca) | X/A (Correr/Agarrar)');
