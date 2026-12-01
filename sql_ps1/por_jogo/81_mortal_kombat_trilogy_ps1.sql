-- ============================================================================
-- JOGO PLAYSTATION 1: Mortal Kombat Trilogy
-- ID no Catalogo PS1: 2184 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1996 | Desenvolvedora: Avalanche Software / Midway
-- Arquivo: sql_ps1/por_jogo/81_mortal_kombat_trilogy_ps1.sql
-- Conteudos: 6 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2184, 'mortal-kombat-trilogy-ps1', 'Mortal Kombat Trilogy', 'MKT (PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1996, '1998-04-02', '1996-10-01', '1996-12-09', 'Avalanche Software / Midway', 'Midway', 2, 'Edicao definitiva da era classica 2D no PlayStation 1 (MKT), reunindo mais de 30 lutadores (incluindo chefes Goro, Kintaro, Motaro, Shao Kahn e Chameleon), Brutalities e barra Aggressor.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2184, 1, 'Chameleon (Ninja Secreto PS1)', 'Alternancia de Todos os 7 Ninjas Masculinos', 'tecnica_secreta', 'Selecionar qualquer ninja masculino (Scorpion, Reptile, Classic Sub-Zero, Rain, Ermac, Noob Saibot ou Human Smoke) -> P1 segurar ← + □ + △ + L1 + L2 (P2: → + □ + △ + L1 + L2) ate a luta iniciar', 'Exclusivo da versao PlayStation 1', 'Transforma-se em Chameleon semitransparente, ciclando poderes de todos os ninjas durante o combate!'),
    (2184, 1, 'Scorpion / Sub-Zero / Noob Saibot / Ermac / Rain / Reptile / Smoke', 'Especiais e Fatalities dos Ninjas Classicos', 'fatality', 'Scorpion Spear: ←← + LP | Sub-Zero Freeze: ↓→ + LP | Noob Shadow Throw: →→ + HP | Ermac Tele-Slam: ↓← + HP | Rain Super Kick: ← + HK | Reptile Acid: →→ + HP | Smoke Spear: ←← + LP', 'Versoes classicas e MK3 presentes', 'Todo o panteao de ninjas com Fatalities, Babalities, Animalities e Brutalities.'),
    (2184, 1, 'Goro / Kintaro / Motaro / Shao Kahn (Chefes Jogaveis!)', 'Golpes Devastadores dos 4 Chefes', 'golpe_especial', 'Goro: Fireball (←←← + LP), Stomp (←→↓ + HK) | Kintaro: Fireball (←←→ + HP), Tele-Stomp (↓↑) | Motaro: Fireball (→↓← + HP), Teleport (↓↑) | Shao Kahn: Hammer (←→ + HP), Shoulder Charge (→→ + LP)', 'Todos os 4 chefes sao jogaveis no PS1!', 'Diferente dos arcades, todos os chefes de MK1, MK2 e MK3 sao diretamente selecionaveis.'),
    (2184, 1, 'Kitana / Mileena / Jade / Sonya / Sindel / Sheeva', 'Especiais das Guerreiras de MK2/MK3', 'golpe_especial', 'Kitana Fan: →→ + HP+LP | Mileena Sai: segurar HP 2s | Jade Boomerang: ←→ + LP | Sonya Rings: ↓→ + LP | Sindel Scream: →→→ + HP | Sheeva Tele-Stomp: ↓↑', 'No chao / No ar', 'Elenco feminino completo de MK2 e MK3 reunido em um unico disco.'),
    (2184, 1, 'Liu Kang / Kung Lao / Raiden / Johnny Cage / Baraka / Jax / Shang Tsung', 'Especiais dos Veteranos MK1/MK2/MK3 (incl. Versoes Classicas)', 'golpe_especial', 'Aperte Select sobre Raiden, Kano, Jax ou Kung Lao para alternar para suas versoes classicas MK1/MK2! | Barra Aggressor: enche atacando/bloqueando e aumenta velocidade e dano', 'Versoes duplas via botao Select', 'Permite alternar entre encarnacoes antigas e novas dos campeoes da Terra.'),
    (2184, 1, 'Todos os Lutadores', 'Brutality (11-Hit Finisher) e One-Button Fatalities', 'fatality', 'Com menu secreto "?" ativado (One-Button Fatalities ON) durante "Finish Him/Her": HK = Fatality 1 | LK = Fatality 2 | HP = Brutality | LP = Babality | Run = Animality | Block = Friendship', 'Na tela "Finish Him/Her"', 'Brutality explosivo de 11 golpes e atalho oficial de 1 botao pelo menu secreto!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2184, 2, 'Menu Secreto "?" (One-Button Fatalities, Instant Aggressor e Mais)', 'Menu Options -> Destacar caixa "Konfigure Kombat"', 'Controle 1', 'Segurar ↑ + L1 + L2 + R1 + R2 simultaneamente ate a tela tremer', 'Som de explosao e icone "?" aparece nas opcoes', 'Libera Fatalities com 1 botao, Barra Aggressor instantanea, recuperacao de vida e dano normal nos chefes!'),
    (2184, 2, 'Jogar com o Ninja Secreto Chameleon', 'Tela de Selecao de Personagem', 'Controle 1 ou 2', 'Escolher qualquer ninja masculino e segurar antes da luta comecar: P1 = ← + □ + △ + L1 + L2 | P2 = → + □ + △ + L1 + L2', 'Personagem explode e vira Chameleon', 'Desbloqueia o lendario ninja oculto da versao PS1.'),
    (2184, 2, 'Alternar Versoes Classicas (MK1/MK2) na Selecao', 'Tela de Selecao de Personagem', 'Controle 1 ou 2', 'Destacar Raiden, Kano, Jax ou Kung Lao e pressionar Select (ou cima/baixo na caixa)', 'Retrato muda para versao classica MK1/MK2', 'Permite jogar com as versoes classicas dos personagens com golpes originais.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2184, 3, 'Detonado das Torres de Desafio ate Motaro e Shao Kahn', 1, 'Novice / Warrior / Master / Champion Towers', 'dificil', '1. Ative a barra Aggressor constantemente (ela enche atacando e bloqueando): quando acende, voce fica mais rapido e causa dano extra massivo.\n2. Contra Motaro (imune a projeteis!), abuse de chutes voadores e combos fisicos curtos; com Noob Saibot ou Rain e facil controlar o ritmo.\n3. Contra Shao Kahn, mantenha-se em meia distancia aguardando as provocacoes dele para encaixar combos completos ou use Goro/Kintaro no modo livre.', 'Usar o menu secreto "?" e excelente para testar todos os Fatalities e Brutalities dos mais de 30 personagens.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2184, 4, 'Tutorial da Barra Aggressor e Mapeamento de 6 Botoes no Controle PS1', 'iniciante', 'Sistema MKT PS1', 'Mortal Kombat Trilogy introduziu a barra "AGGRESSOR" sob a barra de vida: conforme voce pressiona o adversario, ela enche ate acender, garantindo velocidade aumentada e dano amplificado por alguns segundos!\nO controle do PlayStation acomoda perfeitamente os 6 botoes: LP, HP, LK, HK, Block e Run.', 'Menu Options -> Konfigure Kombat (↑ + L1 + L2 + R1 + R2)');
