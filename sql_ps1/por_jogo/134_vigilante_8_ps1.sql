-- ============================================================================
-- JOGO PLAYSTATION 1: Vigilante 8
-- ID no Catalogo PS1: 4010 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA
-- Tipo do Jogo: ação
-- Ano: 1998 | Desenvolvedora: Luxoflux
-- Arquivo: sql_ps1/por_jogo/134_vigilante_8_ps1.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (4010, 'vigilante-8-ps1', 'Vigilante 8', 'V8 (PS1)', 'ação', 'PlayStation 1 (Ocidente NA/PAL)', 'NA', 'Oficial Retail', 1998, '1998-09-23', '1998-05-31', '1998-07-01', 'Luxoflux', 'Activision', 2, 'Combate veicular setentista cultuado no PS1 (Vigilante 8), com arenas totalmente destrutiveis, ataques especiais combinados (Combos de Armas), o alienigena secreto Y e passwords secretos.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (4010, 1, 'Vigilantes & Coyotes (Incl. "Y" o Alienigena)', 'Weapon Combos (Super Ataques de Cada Arma)', 'combo_tecnica', 'Com qualquer arma padrao selecionada (Misseis, Foguetes, Morteiro, Minas, Canhao), execute sequencias curtas de D-Pad + Tiro (ex: ↑↑↑, ↑↓↑, ←→↓ + Tiro) para disparar versoes devastadoras como Stampede, Turtle Turnover e Crater Maker!', 'Consome municao extra da arma', 'Cada arma secundaria possui 3 ataques secretos que viram qualquer duelo!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (4010, 2, 'Passwords Mestres (Desbloquear Tudo, Invencibilidade e Rodas Gigantes)', 'Options -> Game Status -> Segurar L1 + L2', 'Controle 1', 'Liberar Tudo (incl. Alienigena "Y" e todas as arenas): WMNNWLHTSCUCLH | Invencibilidade: I_WILL_NOT_DIE | Misseis Mortais: DEADLY_MISSILE | Rodas Monstro: MONSTER_WHEELS | Ver todos os videos: SEE_ALL_MOVIES', 'Confirmacao na tela de Game Status', 'A senha WMNNWLHTSCUCLH libera imediatamente todos os personagens, arenas e o disco voador de Y!'),
    (4010, 2, 'Passwords de Missoes do Quest Mode', 'Options -> Game Status -> Segurar L1 + L2', 'Controle 1', 'John Torque M3: IBXGFDQBSNISJQ | Chassey Blue M4: HGFTDDNMUBXRLV | Slick Clyde M3: FYLYRFKEAHGGAW | Sheila M2: HSDNTZSGVOGCLP', 'Salta direto para a missao escolhida', 'Permite ir diretamente as fases avancadas do modo Quest.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (4010, 3, 'Detonado do Quest Mode (Vigilantes vs Coyotes)', 1, '8 Arenas Destrutiveis nos EUA dos anos 70', 'medio', '1. Cada arena possui objetivos secundarios e estruturas interativas (como a represa de Hoover Dam, o foguete na base ou o trem no canyon) que podem ser destruidos ou usados contra rivais!\n2. Use as chaves inglesas verdes (Wrench) espalhadas para reparar danos antes de enfrentar os ultimos carros.\n3. Quando um inimigo ficar em estado "Totaled", destrua-o rapido para faturar bonus de recuperacao.', 'Curiosidade de PS1: voce pode abrir a tampa do PS1 durante o jogo e colocar qualquer CD de musica para tocar como trilha sonora!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (4010, 4, 'Tutorial de Combos de Armas e Troca de CD de Musica no PS1', 'iniciante', 'Mecanicas Vigilante 8', 'Alem do especial unico de cada carro, todas as armas coletaveis possuem combos direcionais (ex: fazer o rival capotar ou disparar rajadas de morteiros). Fique atento tambem ao radar para coletar o icone de Especial dourado.', 'Options -> Game Status -> L1 + L2 (Inserir Passwords)');
