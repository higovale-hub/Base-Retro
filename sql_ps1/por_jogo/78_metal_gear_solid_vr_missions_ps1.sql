-- ============================================================================
-- JOGO PLAYSTATION 1: Metal Gear Solid: VR Missions
-- ID no Catalogo PS1: 2065 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA, PAL
-- Tipo do Jogo: NULL (sem categoria definida)
-- Ano: 1999 | Desenvolvedora: Konami Computer Entertainment Japan
-- Arquivo: sql_ps1/por_jogo/78_metal_gear_solid_vr_missions_ps1.sql
-- Conteudos: 1 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2065, 'metal-gear-solid-vr-missions-ps1', 'Metal Gear Solid: VR Missions', 'Metal Gear Solid: Special Missions (PAL) / Integral Disc 3', NULL, 'PlayStation 1 (Ocidente NA/PAL)', 'NA, PAL', 'Oficial Retail', 1999, '1999-06-24', '1999-10-12', '1999-10-29', 'Konami Computer Entertainment Japan', 'Konami', 1, 'Disco especial de treinamento e desafios mistos (sem categoria fixa -> tipo_jogo = NULL) com 300 missoes de furtividade, tiro, quebra-cabecas de assassinato, fotografia e 3 missoes jogaveis com o Cyborg Ninja (Gray Fox)!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2065, 1, 'Cyborg Ninja (Gray Fox — Desbloqueavel!)', 'Espada Katana, Camuflagem Otica e Pulo Ninja', 'golpe_especial', 'Desbloqueado ao atingir 85%+ de conclusao total! | Katana corta balas e inimigos em 1 golpe | Stealth ativo | Salto acrobatico de longa distancia', '3 missoes exclusivas do Ninja no VR Missions', 'Unica oportunidade oficial no PS1 de controlar diretamente o lendario Cyborg Ninja Gray Fox!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2065, 2, 'Desbloquear as 3 Missoes do Ninja (Gray Fox), Modo Fotografia e Arte Secreta', 'Progresso Geral nas 300 Missoes', 'Controle 1', 'Completar categorias libera: Modo Mystery (detetive), Variety (incluindo Genome Soldier Gigante!), Photo Shoot (Mei Ling e Naomi) e, acima de 85%, as 3 missoes jogaveis com o Cyborg Ninja!', 'Novos blocos VR destravados no menu principal', 'Recompensa definitiva para mestres de Metal Gear Solid no PS1.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2065, 3, 'Guia das 300 Missoes VR (Sneaking, Weapon, Advanced, Special e Ninja)', 1, '300 Desafios VR + Missoes Misterio e Ninja', 'dificil', '1. Nos desafios de Sneaking, observe sempre o cone de visao no Radar e use batidas na parede para desviar a rota dos guardas.\n2. Nos desafios Mystery, examine o rastro de sangue, posicoes dos guardas e use a visao em 1ª pessoa (△) para apontar o culpado sem errar.\n3. Ao completar 100% das 300 missoes, e exibida uma ilustracao secreta especial (Metal Gear Ray — teaser de MGS2)!', 'Por misturar puzzle, tiro ao alvo, fotografia, detetive e stealth puro em simulacao, recebe tipo_jogo = NULL na base!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2065, 4, 'Tutorial de Precisao em Tempo Recorde (1st Place)', 'intermediario', 'Treinamento VR', 'Nos modos Weapon (especialmente PSG-1 e Nikita), antecipe o movimento dos alvos mirando ligeiramente a frente da trajetoria. Nos desafios de C4, plante a bomba diretamente nas costas dos soldados patrulheiros!', '△ (1ª Pessoa) | □ + movimento (Atirar correndo em certas armas)');
