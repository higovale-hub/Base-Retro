-- ============================================================================
-- JOGO PLAYSTATION 1: Medal of Honor
-- ID no Catalogo PS1: 2020 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA, PAL
-- Tipo do Jogo: tiro
-- Ano: 1999 | Desenvolvedora: DreamWorks Interactive
-- Arquivo: sql_ps1/por_jogo/68_medal_of_honor_ps1.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2020, 'medal-of-honor-ps1', 'Medal of Honor', 'MoH (PS1)', 'tiro', 'PlayStation 1 (Ocidente NA/PAL)', 'NA, PAL', 'Oficial Retail', 1999, NULL, '1999-10-31', '1999', 'DreamWorks Interactive', 'Electronic Arts', 2, 'FPS historico da Segunda Guerra Mundial criado com Steven Spielberg no PS1, trazendo trilha orquestrada de Michael Giacchino, missoes de infiltracao OSS e dezenas de codigos na maquina Enigma.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2020, 1, 'Tenente Jimmy Patterson', 'Mira de Precisao, Disfarce (Papeis) e Granadas Cronometradas', 'habilidade', 'Mirar com Zoom/Precisao: segurar L1 | Trocar Arma: △ | Recarregar: ○ | Mostrar Papeis de Disfarce nas missoes furtivas: selecionar Papers no inventario', 'Tiro na cabeca derruba o capacete ou abate em 1 tiro', 'Atirar no pe ou na mao faz inimigos derrubarem armas ou pularem de dor!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2020, 2, 'Codigos Mestres na Maquina Enigma (Desbloquear Tudo, Invencibilidade e Municao Infinita)', 'Menu Principal -> Options -> Password (Maquina Enigma)', 'Controle 1', 'DESBLOQUEAR TUDO: digitar SMPSMDMILK e depois URLINGAMBE | Invencibilidade: MOSTMEDALS | Municao Infinita: BADCOPSHOW | Tiro 4x Rapido: ICOSIDODEC | Tiros Ricocheteando: GOBLUE | Modo Wireframe: TRACERON | (Ativar depois em Secret Codes!)', 'Maquina Enigma pisca em VERDE confirmando', 'Libera todos os cheats, videos de Making Of e fases do jogo!'),
    (2020, 2, 'Personagens Secretos no Multiplayer (Incl. Velociraptor!) e Senhas das 8 Missoes', 'Menu Principal -> Options -> Password (Maquina Enigma)', 'Controle 1', 'Velociraptor (Spielberg!): SSPIELBERG | Cachorro Bismark: BIGFATMAN | Otto: HERRZOMBIE | Missoes 1-8: RETTUNG, ZERSTOREN, BOOTSINKT, SENFGAS, SCHWERES, SICHERUNG, GESAMTHEIT, EINSICKERN', 'Luz verde na maquina Enigma', 'Permite jogar o modo 2P tela dividida ate como um Velociraptor ou cachorro!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2020, 3, 'Detonado das 7 Operacoes da OSS (1944–1945)', 1, 'Resgate do G3 -> Railgun Greta -> U-Boat -> Fort Schmerzen -> V2 Rocket', 'medio', '1. Nas missoes de disfarce (como o U-Boat e o navio), so saque a pistola silenciada quando nao houver oficiais olhando — oficiais de patente alta desconfiam dos seus papeis!\n2. Use sempre o modo de mira precisa (L1) em quinas de paredes para eliminar atiradores de elite e metralhadoras MG-42 sem levar dano.\n3. Na operacao final da base de foguetes V2, proteja sua barra de vida limpando cada sala com granadas antes de avancar.', 'Mude o esquema de controles nas opcoes para um layout que use analogicos (DualShock) caso prefira mira moderna.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2020, 4, 'Tutorial de Controles DualShock e Maquina Enigma', 'iniciante', 'FPS no PlayStation 1', 'Nas opcoes de controle de Medal of Honor voce pode escolher layouts que facilitam muito a movimentacao lateral (strafe) e mira com os dois analogicos.\nLembre-se: apos digitar um codigo na maquina Enigma, ative-o na tela "Secret Codes"!', 'Options -> Password (Enigma) -> Secret Codes (Ativar)');
