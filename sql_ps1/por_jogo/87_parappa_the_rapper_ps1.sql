-- ============================================================================
-- JOGO PLAYSTATION 1: PaRappa the Rapper
-- ID no Catalogo PS1: 2578 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: musical
-- Ano: 1996 | Desenvolvedora: NanaOn-Sha
-- Arquivo: sql_ps1/por_jogo/87_parappa_the_rapper_ps1.sql
-- Conteudos: 1 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2578, 'parappa-the-rapper-ps1', 'PaRappa the Rapper', 'パラッパラッパー (JP)', 'musical', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1996, '1996-12-06', '1997-11-19', '1997-09-26', 'NanaOn-Sha', 'Sony Computer Entertainment', 1, 'O pionero absoluto dos jogos de ritmo no PlayStation 1, com visual de papel 2D em cenarios 3D, musicas inesqueciveis (Chop Chop Master Onion!) e sistema secreto de Freestyle (Modo COOL).');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2578, 1, 'PaRappa', 'Ritmo dos 6 Botoes e Modo Freestyle (COOL!)', 'habilidade', 'Repetir a sequencia do mestre usando △, ○, ✕, □, L1 e R1 no compasso exato da batida! | Apos zerar 1 vez, improvisar batidas sincronizadas fora da linha padrao eleva o medidor de GOOD para COOL (o mestre sai de cena e voce manda um solo livre!)', 'Medidor: Awful -> Bad -> Good -> COOL', 'O Modo COOL libera letras exclusivas, pontuacoes gigantes e animacoes secretas!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2578, 2, 'Desbloquear o Modo COOL (Freestyle) e Musicas Bonus', 'Apos concluir as 6 fases pela 1ª vez', 'Controle 1', 'Zere as 6 fases uma vez para desbloquear a avaliacao COOL (Freestyle) em todas as fases; atingir COOL em todas libera musicas bonus no menu!', 'Indicador passa de GOOD para COOL piscando', 'Transforma o jogo em um verdadeiro desafio de improviso musical!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2578, 3, 'Detonado das 6 Fases Musicais ("I Gotta Believe!")', 1, 'Dojo (Onion) -> Autoescola (Mooselini) -> Feira (Flea) -> Cozinha (Cheap Cheap) -> Banheiro -> Show Final', 'medio', '1. Fase 4 (Cheap Cheap the Cooking Chicken) e famosa pelo timing exigente: foque no pulso da bateria de fundo em vez de olhar apenas os icones!\n2. Fase 5 (Banheiro): voce reencontra os 4 professores anteriores em sequencia rapida — prepare-se para mudancas de ritmo.\n3. Fase 6 (Show Final): improvise no final para levantar a plateia e conquistar Sunny Funny.', 'Jogar em TVs/emuladores com baixa latencia de audio faz toda a diferenca para acertar o tempo exato de PaRappa!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2578, 4, 'Tutorial de Como Atingir o Modo COOL no Freestyle', 'intermediario', 'Ritmo e Improviso', 'Diferente de jogos ritmicos posteriores, PaRappa premia improvisacao ritmica (apos zerar a 1ª vez): adicione toques extras dos mesmos botoes da linha nos tempos intermediarios (colcheias) mantendo o ritmo firme para subir para COOL!', '△, ○, ✕, □, L1, R1 no pulso da batida');
