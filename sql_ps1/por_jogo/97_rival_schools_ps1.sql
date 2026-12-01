-- ============================================================================
-- JOGO PLAYSTATION 1: Rival Schools: United by Fate
-- ID no Catalogo PS1: 2904 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1998 | Desenvolvedora: Capcom
-- Arquivo: sql_ps1/por_jogo/97_rival_schools_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2904, 'rival-schools-ps1', 'Rival Schools: United by Fate', 'Shiritsu Justice Gakuen (JP)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1998-07-30', '1998-09-30', '1998', 'Capcom', 'Capcom', 2, 'Aclamado jogo de luta 3D escolar da Capcom em 2 discos no PS1 (Arcade Disc + Evolution Disc com minigames), estrelado por Batsu, Kyosuke, Hinata, Sakura (de SF) e Team-Up Combos.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2904, 1, 'Taiyo High (Batsu, Hinata, Kyosuke) + Sakura (Convidada Street Fighter)', 'Burning Vigor Attacks e Team-Up Combos', 'combo_tecnica', 'Batsu Super Guts Bullet: ↓↘→↓↘→ + P | Kyosuke Cross Cutter: ↓↘→↓↘→ + P | Sakura Shinku Hadouken: ↓↘→↓↘→ + P | TEAM-UP ATTACK (2 barras): P + K do mesmo nivel (ou L1/R1)', 'Barra Vigor (ate 9 niveis!)', 'Ataques combinados cinematograficos em dupla (alguns ate curam sua vida!).'),
    (2904, 1, 'Gorin, Pacific, Gedo e Justice High (Shoma, Natsu, Roberto, Roy, Tiffany, Boman, Edge, Gan, Akira, Hideo, Kyoko, Raizo, Hyo)', 'Elenco Completo das 5 Escolas + Chefes Raizo e Hyo', 'combo_tecnica', 'Todos usam comandos classicos Capcom (↓↘→, ↓↙←, →↓↘ + P/K) + Air Bursts (↓ + P+K lanca o rival para cima para combo aereo!) | Raizo e Hyo liberaveis no Arcade', '20+ lutadores no disco PS1', 'Inclui estilos unicos de beisebol, volei, futebol, motoqueira (Akira) e kendo (Hyo).');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2904, 2, 'Desbloquear Sakura, Raizo, Hyo e Versoes Extras (Evolution Disc)', 'Arcade Disc -> Evolution Disc', 'Controle 1', 'Zerar o Arcade Disc com diferentes escolas destrava Raizo, Hyo e roupas alternativas; o Disco 2 (Evolution) inclui minigames de esporte (Home Run, Volei, Penaltis) e o modo Liga', 'Novos personagens e extras salvos no Memory Card', 'Aproveite os dois CDs completos da edicao PS1!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2904, 3, 'Detonado do Modo Historia ate o Chefe Final Hyo Imawano', 1, 'Lutas Escolares -> Raizo -> Hyo Imawano', 'medio', '1. Monte duplas estrategicas: personagens como Hinata e Kyoko possuem Team-Up Attacks que RECUPERAM sua vida durante a luta!\n2. Use o lancador (Air Burst) para levar o inimigo ao ar e encadear combos aereos seguros.\n3. Contra Hyo (chefe final), bloqueie os cortes rapidos da espada e puna imediatamente com Team-Up Attack (L1).', 'Cada dupla de personagens possui dialogos e finais proprios no Modo Historia.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2904, 4, 'Tutorial de Sistema de 4 Botoes, Air Burst e Team-Up Attacks', 'iniciante', 'Mecanicas Rival Schools', 'Rival Schools mistura a agilidade de Marvel vs. Capcom com arenas 3D: usa 4 botoes (LP, HP, LK, HK) com barra Vigor de ate 9 niveis.\nPressionar o botao de Team-Up chama seu parceiro para um ataque duplo (ou cura/buff dependendo do parceiro)!', 'LP+LK / HP+HK (Team-Up) | Sidestep rapido: ↑↑ ou ↓↓');
