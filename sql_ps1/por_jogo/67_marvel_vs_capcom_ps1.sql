-- ============================================================================
-- JOGO PLAYSTATION 1: Marvel vs. Capcom: Clash of Super Heroes
-- ID no Catalogo PS1: 1994 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1999 | Desenvolvedora: Capcom
-- Arquivo: sql_ps1/por_jogo/67_marvel_vs_capcom_ps1.sql
-- Conteudos: 5 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1994, 'marvel-vs-capcom-ps1', 'Marvel vs. Capcom: Clash of Super Heroes', 'MvC: EX Edition (PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-11-11', '2000-01-31', '2000-01-30', 'Capcom', 'Capcom', 2, 'Famoso crossover Marvel vs. Capcom no PS1, trazendo Hyper Combos explosivos, parceiros de assistencia, modos exclusivos e sendo a UNICA versao onde o chefe Onslaught e jogavel!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1994, 1, 'Ryu / Chun-Li / Mega Man / Morrigan / Captain Commando / Strider Hiryu / Jin / Zangief', 'Hyper Combos do Time Capcom', 'combo_tecnica', 'Ryu Shinku Hadouken (ou mudar estilo para Ken/Akuma: ↓↙← + 2K!) | Mega Man Hyper Mega Man: ↓↘→ + 2P | Strider Legion: ↓↘→ + 2P | Captain Sword: ↓↘→ + 2P | Jin Blodia Vulcan: ↓↘→ + 2P', 'Barra de Hyper Combo (Nv 1 a 3)', 'Ryu pode alternar no meio da luta para estilos Ken e Akuma!'),
    (1994, 1, 'Spider-Man / Wolverine / Captain America / Hulk / Venom / Gambit / War Machine', 'Hyper Combos do Time Marvel', 'combo_tecnica', 'Spider-Man Maximum Spider: ↓↘→ + 2P | Wolverine Berserker Barrage X: ↓↘→ + 2P | Captain Final Justice: ↓↘→ + 2P | Hulk Gamma Crush: ↓↙← + 2P | Venom Web: ↓↘→ + 2P | War Machine Proton Cannon: ↓↘→ + 2P', 'Barra de Hyper Combo', 'Super-herois da Marvel com lancadores aereos e Supers que enchem a tela.'),
    (1994, 1, 'Onslaught (Chefe Final — Exclusivo Jogavel no PS1!)', 'Hyper Grav, Magnetic Tempest e Forma Gigante', 'tecnica_secreta', 'Unica versao de console onde Onslaught e selecionavel! Possui super armadura, raios mentais, golpes magneticos de tela inteira e transformacao', 'Apos liberar todos os requisitos/zerar no PS1', 'Controle direto do temivel chefe final de duas formas da Marvel.'),
    (1994, 1, 'Shadow Lady / Roll / Lilith / Gold War Machine / Red Venom / Orange Hulk', 'Personagens Secretos na Tela de Selecao', 'tecnica_secreta', 'Apos zerar com o personagem base: Shadow Lady (↓ em Gambit) | Roll (→ em Mega Man) | Lilith (↓ em War Machine) | Gold War Machine (↑ em Zangief)', 'Liberados vencendo Arcade com os respectivos personagens', 'Shadow Lady (Chun-Li ciborgue com misseis) e Gold War Machine (super armadura) sao destaque no PS1.'),
    (1994, 1, 'Todos os Lutadores', 'Advancing Guard (Pushblock), Launcher e Special Partner', 'habilidade', 'Advancing Guard: 2P durante defesa (empurra o inimigo) | Special Partner (Assistencia): HP + HK juntos | Duo Team Attack: ↓↘→ + HP+HK (2 barras)', 'Mecanicas essenciais MvC', 'Empurrar a pressao inimiga com Advancing Guard e chamar assistencias define o ritmo das lutas.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1994, 2, 'Desbloquear Shadow Lady, Roll, Lilith e Gold War Machine', 'Modo Arcade -> Tela de Selecao de Personagem', 'Controle 1', '1) Zerar com Chun-Li -> ↓ em Gambit (Shadow Lady) | 2) Zerar com Mega Man -> → em Mega Man (Roll) | 3) Zerar com Morrigan -> ↓ em War Machine (Lilith) | 4) Zerar com War Machine -> ↑ em Zangief (Gold War Machine)', 'Cursor move para slot oculto revelando o personagem secreto', 'Libera as variacoes secretas mais famosas de Marvel vs. Capcom no PS1!'),
    (1994, 2, 'Desbloquear o Chefe Final Onslaught (Exclusivo PS1)', 'Modo Arcade / Cross Over Mode', 'Controle 1', 'Concluir o jogo no modo Arcade liberando o modo Onslaught / salvar progresso no Memory Card', 'Onslaught aparece disponivel para jogar', 'Unico port oficial de MvC onde e possivel jogar com Onslaught.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1994, 3, 'Detonado do Modo Arcade ate Onslaught (Formas 1 e 2)', 1, '7 Lutas -> Onslaught Forma 1 -> Onslaught Gigante', 'dificil', '1. Devido a memoria RAM do PS1, o modo padrao usa um lutador + Special Partner (mas o modo Cross Over permite tag real com lutadores identicos!).\n2. Onslaught Forma 1: Defenda os raios e use Super Jumps (↓, ↑) para punir nas costas com Hyper Combos.\n3. Onslaught Forma 2 (Gigante): Apenas a cabeca dele recebe dano! Abuse de Hyper Combos verticais ou de tela inteira (como Proton Cannon, Hyper Mega Man e Maximum Spider).', 'Use Advancing Guard (2 Socos ao defender) para escapar dos lasers de Onslaught sem sofrer tanto dano na defesa.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1994, 4, 'Tutorial de Super Jump, Air Combos e Advancing Guard', 'intermediario', 'Fundamentos MvC', 'Os combos de Marvel vs. Capcom seguem a "Magic Series" (Fraco -> Medio -> Forte -> Launcher -> Super Jump ↓↑ -> Air Combo -> Hyper Combo).\nNa defesa, pressione dois socos juntos ao defender um golpe para empurrar o adversario para longe (Advancing Guard).', 'Super Jump: ↓, ↑ | Assistencia: HP + HK | Advancing Guard: 2P defendendo');
