-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Sunset Riders
-- ID no Catalogo: 1405 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: tiro
-- Ano: 1993 | Desenvolvedora: Konami
-- Arquivo: sql/por_jogo/65_sunset_riders.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1405, 'sunset-riders', 'Sunset Riders', NULL, 'tiro', 'SNES', 'NA, PAL', 'Oficial Retail', 1993, NULL, '1993-10', '1993-10', 'Konami', 'Konami', 2, 'Classico arcade de faroeste da Konami no SNES com os 4 pistoleiros (Steve, Billy, Bob e Cormano), fases a cavalo e trem, chefes inesqueciveis e codigos de selecao de fases.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1405, 1, 'Steve / Billy (Revolveres) vs Bob / Cormano (Espingardas)', 'Tiro Continuo, Escorregao (Slide) e Troca de Andares', 'habilidade', 'Y (Atirar em 8 direcoes) | B (Pular) | ↓ + B (Slide/Rasteira invencivel curta) | ↑ + B (Subir varandas)', 'A qualquer momento', 'Steve/Billy tem tiro mais rapido; Bob/Cormano usam espingarda com leque mais largo (facilita acertar inimigos!).');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1405, 2, 'Codigo de Vidas / Continues / Dificuldade Extra', 'Tela de Titulo (com "1 PLAYER / 2 PLAYERS / OPTION" visivel)', 'Controle 1', 'R, L, R, L, R, L, A, R, L, R, L, R, L, Y', 'Som de confirmacao', 'Libera ajustes extras de dificuldade e vidas no menu.'),
    (1405, 2, 'Selecao de Fases e Sound Test', 'Tela de Selecao de Personagem', 'Controle 1', 'L, L, L, L, L, R, R, R, R, R', 'Abre selecao de fases / som', 'Permite praticar qualquer um dos 8 chefes do velho oeste diretamente.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1405, 3, 'Detonado dos 8 Procurados (Simon Greedwell ate Sir Richard Rose)', 1, 'Fases 1 a 8 (Velho Oeste)', 'medio', '1. Pegue sempre os dois distintivos nas portas/barris: Estrela de Ouro (Tiro Rapido automatico) e Estrela de Prata (Tiro Duplo).\n2. Chefes principais:\n   - Simon Greedwell (Fase 1): Destrua os barris e atire nele enquanto corre.\n   - Hawkeye Hank Hatfield (Fase 2): Esconda-se atras das caixas quando ele sair do saloon.\n   - Dark Horse (Fase 3): Atire constantemente cavalgando e pule sobre os disparos baixos.\n   - El Greco (Fase 5 — Trem): Use o chicote como aviso, pule para cima do vagao e puna com tiro diagonal.\n   - Chief Scalpem (Fase 6): Pule as facas rasteiras e agache nas facas altas.\n   - Sir Richard Rose (Fase 8): Fique atras das estatuas de leao e cuidado: quando ele cair a primeira vez, a placa de metal no peito dele quebra e a luta continua!', 'Cormano e o personagem favorito para jogar sozinho porque o tiro aberto de espingarda + tiro duplo cobre quase toda a tela!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1405, 4, 'Tutorial de Uso do Slide (↓ + B) e Escolha de Pistoleiro', 'iniciante', 'Dicas Sunset Riders', 'O Slide (↓ + B) e sua melhor ferramenta defensiva: alem de desviar de tiros altos, permite sair rapidamente debaixo de dinamites (que tambem podem ser jogadas de volta apertando Y perto delas antes de explodirem!).', '↓ + B (Slide) | Y perto de dinamite (Jogar de volta) | ↑ + B (Subir telhado)');
