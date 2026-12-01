-- ============================================================================
-- JOGO PLAYSTATION 1: Dragon Ball GT: Final Bout
-- ID no Catalogo PS1: 869 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1997 | Desenvolvedora: TOSE
-- Arquivo: sql_ps1/por_jogo/40_dragon_ball_gt_final_bout_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (869, 'dragon-ball-gt-final-bout-ps1', 'Dragon Ball GT: Final Bout', 'Dragon Ball: Final Bout (Bandai PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1997, '1997-08-25', '1997-07-29', '1997-11-06', 'TOSE', 'Bandai', 2, 'Um dos jogos mais nostálgicos da infancia no PlayStation 1! Lutas 3D de Dragon Ball Z e GT com duelos de Kamehameha (Meteor Smash/Beam Struggle), modo Build-Up (evolucao de personagem), Oozaru Baby dourado e o lendario codigo do Goku Super Saiyajin 4!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (869, 1, 'Goku, Vegeta, Trunks, Gohan, Piccolo, Vegito, Pan, Cell, Buu & Goku SSJ4', 'Kamehameha, Final Flash, Big Bang Attack, Meteor Smash e Beam Struggle!', 'golpe_especial', 'Comandos universais (Quase todos os personagens seguem o mesmo padrao!):\n• KI BLAST / ESFERA BASICA: ↓, ↘, → + ○ (ou △)\n• GOLPE ESPECIAL PRINCIPAL (Kamehameha / Final Flash / Masenko!): ↓, ↙, ←, → + ○ (exige Ki!)\n• SUPER ESPECIAL (Super Kamehameha / 10x Kamehameha SSJ4 / Final Flash Max!): →, ↘, ↓, ↙, ←, → + ○!\n• VOAR (Bukujutsu): L1 + R1 (ou ✕+□) | CARREGAR KI: segurar □ + △ (ou R1)!', 'Batalha de Raios (Beam Struggle): aperte ○ freneticamente quando dois raios colidirem!', 'Quando o inimigo disparar um Kamehameha, voce tem 3 opcoes no instante do impacto: Defender, Rebater (←, → + ○), Desviar ou Contra-Atacar com seu proprio Super Raio iniciando o BEAM STRUGGLE!'),
    (869, 1, 'Meteor Smash (Combo Cinematografico de Teleporte!) e Modo Build-Up', 'Sequencias Aereas de Teleporte + Evolucao de Status no Memory Card', 'combo_tecnica', '• METEOR SMASH: inicie acertando o golpe de lancamento (ex: →, → + □ ou sequencia rapida de socos/chutes no alcance certo -> o jogo entra em camera cinematografica de teleporte onde cada toque de botao encaixa golpes seguidos ate o golpe final!)\n• MODO BUILD-UP: crie e treine seu proprio lutador subindo Forca, Velocidade, Ki e Poder de Ataque salvando no Memory Card para duelos 2P!', 'Marca registrada da trilogia de luta DBZ/GT no PS1', 'Um Goku SSJ4 ou Vegito treinado no modo Build-Up ate o limite fica imparavel contra amigos!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (869, 2, 'Codigo Lendario da Tela de Titulo: LIBERAR TODOS OS PERSONAGENS + GOKU SSJ4!', 'Tela de Titulo ("Press Start Button" — Antes de apertar Start!)', 'Controle 1', '• LIBERAR TODOS OS 6 PERSONAGENS SECRETOS (SSJ Goku, SSJ Trunks, Super Vegito, Super Vegeta, SSJ3/Kid Goku etc.):\nNa Tela de Titulo, digite rapidamente: →, ←, ↓, ↑, →, ←, ↓, ↑, Start!\n• LIBERAR GOKU SUPER SAIYAJIN 4 (SSJ4) DIRETAMENTE (Apos o codigo acima ou na tela de titulo!):\n  - VERSAO AMERICANA (US): △ (9 vezes), □ (9 vezes)!\n  - VERSAO JAPONESA (JP): △ (5 vezes), ✕ (9 vezes)!\n• SOUND TEST (Ouvir todas as musicas e "The Biggest Fight!"): Na Tela de Titulo, aperte L1 + R1 + L2 + R2 juntos!', 'Som caracteristico de energia ("Ping!" / grito do Goku!) confirma que funcionou!', 'O codigo "→, ←, ↓, ↑, →, ←, ↓, ↑" + "△x9, □x9" (US) ou "△x5, ✕x9" (JP) e um dos codigos mais memorizados pelos fas brasileiros de PS1!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (869, 3, 'Detonado do Arcade Mode: Como Derrotar o Chefe Gigante GOLDEN GREAT APE BABY (Oozaru)!', 1, '8 Lutas -> Super Baby Vegeta -> Golden Oozaru Baby (Macaco Dourado Gigante)', 'dificil', '1. Nas lutas normais, carregue Ki sempre que derrubar o inimigo e use o golpe de raio (↓↙←→ + ○) ou Meteor Smash para derrubar a barra de vida rapidamente.\n2. CONTRA GOLDEN OOZARU BABY (Chefe Final Gigante!): Voce NAO pode agarra-lo nem fazer Meteor Smash nele! Fique a media distancia, PULE sobre os pisoes e ondas de choque dele, e dispare raios carregados (Kamehameha / Final Flash / Big Bang) diretamente no peito/rosto dele enquanto ele recupera de ataques!\n3. Se ele disparar o Super Galick Gun pela boca, defenda ou pule voando alto para escapar da linha de fogo!', 'Com Goku SSJ4 (liberado pelo codigo), o 10x Kamehameha drena quase 40% da barra gigante do Oozaru Baby por acerto!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (869, 4, 'Tutorial de Defesa de Raios (Rebater / Contra-Atacar) e Voo', 'iniciante', 'Fundamentos DBGT Final Bout', 'O jogo tem ritmo mais cadenciado que jogos 2D — nunca aperte botoes sem parar! Observe a animacao do inimigo e reaja com contra-ataques.\nNos duelos de raio (Beam Struggle), esmague o botao ○ o mais rapido possivel (gire o polegar sobre ○) para empurrar o Kamehameha de volta na cara do rival!', '□ (Soco) | △ (Chute) | ○ (Ki / Especial) | ✕ (Defesa / Dash) | R1 (Carregar Ki)');
