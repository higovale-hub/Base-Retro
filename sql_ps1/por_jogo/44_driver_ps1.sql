-- ============================================================================
-- JOGO PLAYSTATION 1: Driver
-- ID no Catalogo PS1: 887 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1999 | Desenvolvedora: Reflections Interactive
-- Arquivo: sql_ps1/por_jogo/44_driver_ps1.sql
-- Conteudos: 1 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (887, 'driver-ps1', 'Driver', 'Driver: You Are the Wheelman (PS1)', 'corrida', 'PlayStation 1 (Ocidente NA/PAL)', 'NA, PAL', 'Oficial Retail', 1999, '2000-03-09', '1999-06-30', '1999-06-25', 'Reflections Interactive', 'GT Interactive', 1, 'Classico de perseguicoes policiais em mundo aberto 3D no PS1 (Miami, San Francisco, Los Angeles e Nova York), inesquecivel pelo temido teste da garagem e codigos de trapaça no menu principal.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (887, 1, 'Tanner (Manobras da Garagem)', 'Burnout, Handbrake, Slalom, 180°, 360° e Reverse 180°', 'habilidade', 'Burnout: segurar ✕ + R1 (queimar pneu) | Handbrake: △ | 360°: girar parado com ✕ + direcao + △ | Reverse 180° ("J-Turn"): dar re forte com □, soltar e virar todo o volante + ✕ para frente! | Slalom: zigue-zague entre 4 pilares sem bater', 'Checklist obrigatorio de 60 segundos na garagem inicial!', 'Dominar o Reverse 180° (J-Turn) e o segredo para passar do lendario tutorial da garagem!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (887, 2, 'Codigos Oficiais no Menu Principal (Invencibilidade, Sem Policia e Mais)', 'Menu Principal -> Ir em "Cheats" apos digitar', 'Controle 1', 'Invencibilidade: L2, L2, R2, R2, L2, R2, L2, L1, R2, R1, L2, L1, L1 | Imunidade (Sem Policia): L1, L2, R1, R1, R1, R1, L2, L2, R1, R1, L1, L1, R2 | Mini Cars: R1, R2, R1, R2, L1, L2, R1, R2, L1, R1, L2, L2, L2 | Suspensao Alta: R2, L2, R1, R2, L2, L1, R2, R2, L2, L2, L1, R2, R1 | Rodas Traseiras Direcionaveis: R1, R1, R1, R2, L2, R1, R2, L2, L1, R2, R1, L2, L1', 'Som confirma e libera a opcao dentro do menu Cheats!', 'Salva vidas na missao final brutal "The President''s Run"!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (887, 3, 'Detonado: Superando a Garagem ate "The President''s Run" (Nova York)', 1, 'Garagem -> Miami -> San Francisco -> Los Angeles -> Nova York', 'dificil', '1. Teste da Garagem (60s): faca primeiro o Slalom entre os pilares do meio, execute o 180° e o Reverse 180° na reta, finalize com 360° e Burnout sem bater nos pilares!\n2. Perseguicoes: corte esquinas em 90 graus usando o freio de mao (△) — os carros da policia derrapam e batem em postes atras de voce.\n3. Missao Final (The President''s Run): a perseguicao mais dificil do PS1! Evite avenidas retas onde viaturas bloqueiam de frente; corte por ruas paralelas em alta velocidade usando o modo Film Director para estudar o trajeto.', 'Sempre leia a lista de manobras na garagem — muitas pessoas travavam por confundir Slalom com Lap ou Reverse 180°!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (887, 4, 'Tutorial de Fuga Policial e Manobras com Freio de Mao (△)', 'iniciante', 'Direcao Cinematografica', 'Pressionar ○ (ou L1) ativa a camera de acao e △ puxa o freio de mao para curvas fechadas em 90 graus.\nDica vital: passar em alta velocidade por lombadas e ladeiras de San Francisco lanca as viaturas perseguidoras para fora da rota!', '✕ (Acelerar) | □ (Freio/Re) | △ (Freio de Mao) | R1 (Burnout)');
