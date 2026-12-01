-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Castlevania: Dracula X
-- ID no Catalogo: 212 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação
-- Ano: 1995 | Desenvolvedora: Konami
-- Arquivo: sql/por_jogo/08_castlevania_dracula_x.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (212, 'castlevania-dracula-x', 'Castlevania: Dracula X', 'Castlevania: Vampire''s Kiss (PAL) / Akumajō Dracula XX (JP)', 'ação', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-07-21', '1995-09', '1996-02-22', 'Konami', 'Konami', 1, 'Adaptacao de Rondo of Blood para o SNES estrelada por Richter Belmont, apresentando Item Crashes devastadores, caminhos alternativos e resgate de Maria e Annet para o melhor final.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (212, 1, 'Richter Belmont', 'Item Crash (Super Magia da Sub-Arma)', 'magia_item', 'Pressionar X com coracoes suficientes (consome 10 a 20 coracoes)', 'Equipado com qualquer sub-arma (ou sem arma para chicote flamejante)', 'Libera ataques massivos como Hydro Storm (Agua Benta) ou Grand Cross (Cruz), essenciais para derreter chefes.'),
    (212, 1, 'Richter Belmont', 'Backflip (Salto Mortal para Tras)', 'habilidade', 'Pressionar B duas vezes rapidamente (ou botao de salto reverso)', 'No chao', 'Esquiva acrobatica rapida que permite pular para tras escapando de ataques diretos e alcancar beiradas.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (212, 2, 'Passwords de Fases e Melhor Final (Grade de Icones)', 'Tela de Password', 'Controle 1', 'Fase 2: Vazio, Agua, Machado, Machado, Machado, Machado, Machado, Agua, Agua | Fase 3: Agua, Vazio, Vazio, Machado, Machado, Vazio, Vazio, Agua, Agua | Fase 4: Machado, Machado, Machado, Vazio, Agua, Agua, Machado, Coracao, Coracao | Ultima Fase (Melhor Final): Coracao, Machado, Agua, Fogo, Fogo, Fogo, Machado, Agua, Fogo', 'Carrega na fase escolhida (com Maria e Annet salvas no ultimo codigo)', 'Permite saltar direto para qualquer estagio ou para a batalha final com o melhor final garantido.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (212, 3, 'Detonado do Melhor Final: Resgatando Maria e Annet ate Dracula', 1, 'Fases 1 a 7 (Rotas Alternativas -> Dracula)', 'dificil', '1. Para obter o Melhor Final, voce precisa resgatar Maria Renard (na fase 3 alternativa usando a Chave no lugar da sub-arma sem perde-la!) e Annet (na fase 4 alternativa/masmorra com a Chave).\n2. Na fase 2, caia deliberadamente no buraco especifico para acessar a rota subterranea onde a Chave e encontrada.\n3. Chefe Final Dracula: A batalha acontece sobre pilares acima de um abismo! Tenha cuidado extremo para nao ser derrubado pelo recuo (knockback) — use o Item Crash da Cruz ou Machado e acerte a cabeca de Dracula quando ele teleportar.', 'Nunca troque a Chave por outra sub-arma antes de abrir a cela de Maria ou Annet!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (212, 4, 'Tutorial de Item Crash e Sobrevivencia nos Pilares de Dracula', 'intermediario', 'Tecnicas de Richter', 'A chave para vencer Castlevania: Dracula X e economizar coracoes para usar o Item Crash (X) nos chefes (especialmente Hydro Storm da Agua Benta e Grand Cross da Cruz, que da invencibilidade breve durante a animacao).', 'Y (Chicote) | ↑ + Y (Sub-arma) | X (Item Crash) | B, B (Backflip)');
