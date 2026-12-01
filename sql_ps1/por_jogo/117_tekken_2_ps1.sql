-- ============================================================================
-- JOGO PLAYSTATION 1: Tekken 2
-- ID no Catalogo PS1: 3588 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1996 | Desenvolvedora: Namco
-- Arquivo: sql_ps1/por_jogo/117_tekken_2_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3588, 'tekken-2-ps1', 'Tekken 2', 'Tekken 2 (Namco PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1996, '1996-03-29', '1996-10-02', '1996-08-27', 'Namco', 'Namco / Sony', 2, 'Obra-prima cultuada do PS1 com 25 lutadores (incluindo Jun, Lei, Baek, Roger/Alex, Kazuya, Devil e Angel), contra-ataques (Reversals), Multi-Throws de King, modos Survival/Team Battle e cheats de Cabecao e Wireframe.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3588, 1, 'Kazuya, Devil, Angel & Jun Kazama', 'Laser de Devil/Angel, Wind God Fist e Reversal de Jun', 'golpe_especial', 'Devil / Angel — Inferno Laser (em pe): □ + △ | Laser Aereo: ↗ + □ + △ | Wind God Fist: →, N, ↓, ↘ + △\nJun Kazama — Attack Reversal (Contra-ataque!): ← + □ + ✕ (ou ← + △ + ○) no instante do golpe inimigo!', 'Elenco expandido com 25 personagens', 'O Laser de Devil/Angel acerta a tela inteira (e pode ser esquivado agachando!) — otimo para pressionar a distancia!'),
    (3588, 1, 'Lei Wulong, Baek, King e Paul (Reversals & Multi-Throws)', 'Posturas Animais de Lei, Multi-Agarroes de King e Reversal de Nina/Paul', 'combo_tecnica', 'Lei Wulong — Play Dead (Deitar no chao!): ↓ + ✕ + ○ | Drunken Master: ← + ✕ + ○ | King — Arm Breaker -> Chicken Wing -> Dragon Sleeper (cadeia de agarrões!) | Paul & Nina — Reversal: ← + □ + ✕ / ← + △ + ○', 'Tekken 2 introduziu contra-ataques e esquivas laterais (Sidestep de Kazuya!)', 'Dominar o Attack Reversal com Jun, Paul ou Nina transforma oponentes agressivos em vitimas faceis!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3588, 2, 'Desbloquear TODOS os Lutadores (Roger/Alex, Kazuya, Devil e Angel!)', 'Arcade Mode + Tela de Selecao de Personagens', 'Controle 1', '• SUB-CHEFES: Zere o Arcade Mode com os 10 personagens iniciais para destravar seus sub-chefes (Lei -> Bruce, Jun -> Wang, Baek -> Lee, Jack-2 -> P. Jack, Michelle -> Kunimitsu, Nina -> Anna, King -> Armor King, Paul -> Kuma, Law -> Ganryu, Heihachi -> Kazuya)!\n• ROGER & ALEX (Canguru e Velociraptor!): Na 3ª luta do Arcade Mode, vença o 1º round normalmente e no 2º round deixe sua vida cair para menos de 5% (GREAT!) -> a 4ª luta sera contra Roger/Alex (vença-o para destravar!). Para escolher ALEX, destaque ROGER e aperte ○!\n• DEVIL & ANGEL: Zere o Arcade Mode com KAZUYA! Para escolher ANGEL, destaque DEVIL e aperte ○!', 'Elenco completo com todos os 25 lutadores!', 'Selecionar Roger com ○ escolhe o dinossauro Alex; selecionar Devil com ○ escolhe Angel!'),
    (3588, 2, 'Codigos Visuais Secretos: Modo Cabecao, Lutadores Gigantes, Modo Gordinho e Wireframe!', 'Tela de Selecao de Personagem (Manter pressionado ate a luta comecar!)', 'Controle 1', '• MODO CABECAO (Big Head): Segure SELECT ao escolher o lutador ate a luta iniciar!\n• LUTADORES GIGANTES (Big Mode): Segure SELECT + ✕ ao escolher o lutador no Arcade!\n• MODO GORDINHO (Fat/Plump): Segure SELECT pouco antes da tela "VS" carregar!\n• MODO WIREFRAME (Aramado 3D — apos liberar todos os lutadores!): Segure L1 + L2 ao escolher o personagem ate a luta comecar!', 'Efeito visual imediato na arena!', 'O Modo Wireframe (L1 + L2) revela todos os poligonos 3D brutos do motor de Tekken 2!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3588, 3, 'Detonado do Arcade Mode: Como Derrotar Kazuya e Devil (Estagio 9 e 10)', 1, '8 Lutas -> Kazuya Mishima -> Devil (Espelho das Sombras)', 'medio', '1. Para liberar Roger/Alex logo na sua primeira campanha, deixe o inimigo da 3ª luta reduzir seu HP quase ao fim no 2º round e vire o round com "GREAT!" — voce enfrentara o canguru na 4ª luta!\n2. Contra Kazuya (Estagio 9), evite pular (ele pune com Dragon Uppercut!) e puna os golpes baixos dele bloqueando agachado.\n3. Contra Devil (Chefe Final), FIQUE ATENTO AO LASER: assim que ele recuar e carregar os olhos, AGACHE imediatamente para o raio passar por cima da sua cabeca e avance com um golpe baixo/medio!', 'Zerar o Arcade Mode com cada personagem libera seu filme CG final exclusivo no modo Theater!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3588, 4, 'Tutorial de Reversals, 10-Hit Combos e Modo Practice', 'iniciante', 'Dominando Tekken 2', 'Tekken 2 foi o primeiro jogo da serie a incluir o Modo Practice completo para treinar 10-Hit Combos e Timing de Reversals!\nSe voce cair no chao, aperte ✕ ou ○ para chutar levantando ou ← para rolar para tras e escapar da pressao.', '□/△ (Socos) | ✕/○ (Chutes) | ← + □+✕ (Reversal com Jun/Paul/Nina) | L1+L2 (Wireframe)');
