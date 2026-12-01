-- ============================================================================
-- JOGO PLAYSTATION 1: Spyro the Dragon
-- ID no Catalogo PS1: 3402 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1998 | Desenvolvedora: Insomniac Games
-- Arquivo: sql_ps1/por_jogo/106_spyro_the_dragon_ps1.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3402, 'spyro-the-dragon-ps1', 'Spyro the Dragon', 'スパイロ・ザ・ドラゴン (JP)', 'plataforma', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1999-04-01', '1998-09-10', '1998-10-23', 'Insomniac Games', 'Sony Computer Entertainment', 1, 'Classico colorido de plataforma 3D da Insomniac Games no PS1, onde o pequeno dragao roxo Spyro liberta 80 dragoes cristalizados e enfrenta Gnasty Gnorc com liberdade de voo planado.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3402, 1, 'Spyro', 'Chama, Investida (Charge), Planagem (Glide) e Rolamento Lateral', 'habilidade', 'Pulo: ✕ (apertar ✕ de novo no ar para Planagem/Glide!) | Chama: ○ | Investida (Charge): □ | Rolamento Esquiva: L1 / R1 | Camera 1ª Pessoa: △', 'Spark (libelula) indica sua vida (Amarelo -> Azul -> Verde -> Some)', 'Inimigos com armadura metalica so sao derrotados pela Investida (□); inimigos grandes exigem Chama (○)!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3402, 2, 'Codigo de 99 Vidas', 'Menu Pause -> Inventario / Atlas', 'Controle 1', '□, □, □, □, □, □, ○, ↑, ○, ←, ○, →, ○', 'Sair do inventario e ver 99 vidas no contador!', 'Garante vidas maximas para explorar fases dificeis como Tree Tops sem pressao.'),
    (3402, 2, 'Demo Secreto de Crash Bandicoot: Warped', 'Tela de Titulo de Spyro', 'Controle 1', 'Segurar L1 + △ (ou sequencia na tela titulo conforme regiao NTSC)', 'Abre a demo jogavel de Crash Bandicoot: Warped', 'Parceria invertida entre Insomniac e Naughty Dog no PS1!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3402, 3, 'Detonado dos 6 Mundos ate Gnasty''s Loot (120%)', 1, 'Artisans -> Peace Keepers -> Magic Crafters -> Beast Makers -> Dream Weavers -> Gnasty''s World', 'facil', '1. Colete todos os 80 Dragoes, 12 Ovos de Dragao (perseguindo os ladroes azuis com Investida □) e 12.000 Gemas nos 6 mundos.\n2. Na famosa fase Tree Tops (Beast Makers), use duas rampas de Supercharge consecutivas virando a esquerda no salto para alcancar as ilhas isoladas!\n3. Ao atingir 100% (80 dragoes, 12 ovos e 12.000 gemas), abre-se o portal secreto Gnasty''s Loot em Gnasty''s World, que eleva o placar final para 120%!', 'Mantenha Sparx sempre dourado derrotando pequenos bichinhos (ovelhas, sapos) para liberar borboletas de cura!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3402, 4, 'Tutorial de Planagem Maxima e Radar de Gemas', 'iniciante', 'Exploracao 3D', 'Para atingir a maior distancia possivel planando, pressione ✕ novamente no PONTO MAIS ALTO do seu salto (nao na descida!).\nA cor da libelula Sparx mostra quantos golpes Spyro aguenta: Dourado (3), Azul (2), Verde (1) e Sem Sparx (proximo golpe derrota).', '✕ -> ✕ no topo do pulo (Glide maximo) | □ (Supercharge nas rampas)');
