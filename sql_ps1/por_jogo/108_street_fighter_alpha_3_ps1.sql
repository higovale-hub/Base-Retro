-- ============================================================================
-- JOGO PLAYSTATION 1: Street Fighter Alpha 3
-- ID no Catalogo PS1: 3448 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1998 | Desenvolvedora: Capcom
-- Arquivo: sql_ps1/por_jogo/108_street_fighter_alpha_3_ps1.sql
-- Conteudos: 4 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3448, 'street-fighter-alpha-3-ps1', 'Street Fighter Alpha 3', 'Street Fighter Zero 3 (JP) / SFA3', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1998-12-23', '1999-04-30', '1999-06-25', 'Capcom', 'Capcom', 2, 'Considerada uma das maiores conversoes de arcade da historia no PS1, expandindo o elenco para mais de 30 lutadores com o viciante modo RPG World Tour e 3 estilos ISM (X, A e V).');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3448, 1, 'Ryu / Ken / Akuma / Sakura / Dan', 'Hadouken, Shoryuken, Super Combos e Shun Goku Satsu', 'combo_tecnica', 'Ryu Shinku Hadouken: ↓↘→↓↘→ + P | Ken Shinryuken: ↓↘→↓↘→ + K | Akuma Shun Goku Satsu (Lv3): LP, LP, →, LK, HP | Sakura Shinku Hadouken: ↓↘→↓↘→ + P', 'A-ISM (3 niveis), X-ISM (1 super forte), V-ISM (Custom Combo)', 'Nucleo Shoto completo com acesso a Shin Akuma e Evil Ryu no PS1.'),
    (3448, 1, 'Chun-Li / Cammy / Karin / R. Mika / Rose / Juni / Juli', 'Especiais e Super Combos das Lutadoras', 'combo_tecnica', 'Chun-Li Hoyokusen: ↓↘→↓↘→ + K | Cammy Spin Drive Smasher: ↓↘→↓↘→ + K | Karin Kanzuki-ryu Hadorokushiki | R. Mika Peach Assault: 720° + P | Rose Aura Soul Spark', '3 estilos ISM selecionaveis', 'Elenco feminino marcante estreando Karin Kanzuki e Rainbow Mika.'),
    (3448, 1, 'Guile / Evil Ryu / Shin Akuma (Exclusivos PS1 via World Tour)', 'Sonic Hurricane, Raging Demon e Tecnicas Ocultas', 'tecnica_secreta', 'Guile (Nv30 World Tour): Sonic Boom ←(2s)→ + P, Flash Kick ↓(2s)↑ + K, Sonic Hurricane ←→←→ + P | Evil Ryu (Nv31): Raging Demon + Hadouken | Shin Akuma (Nv32): destacar Akuma, segurar L2 + X (Hadouken duplo no ar!)', 'Desbloqueados no World Tour Mode', 'Tres personagens secretos icônicos exclusivos dos ports caseiros!'),
    (3448, 1, 'M. Bison / Sagat / Vega / Balrog / Zangief / Dhalsim / Blanka / E. Honda / Cody / Guy / Nash / Rolento / Sodom / Gen / Adon / Birdie / Fei Long / Dee Jay / T. Hawk', 'Arsenal Completo dos Mais de 30 Lutadores + Sistemas ISM', 'combo_tecnica', 'X-ISM: barra unica estilo Super Turbo (sem defesa aerea, dano altissimo) | A-ISM: 3 niveis de Super Combo + Alpha Counter | V-ISM: P+K do mesmo nivel ativa Custom Combo (sombra livre!)', 'Todos os lutadores possuem 3 estilos', 'O maior elenco de Street Fighter 2D no PS1 com profundidade competitiva infinita.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3448, 2, 'Desbloquear Guile, Evil Ryu e Shin Akuma (World Tour Mode)', 'Modo World Tour (PS1)', 'Controle 1', 'Subir lutador customizado no World Tour: Nivel 30 -> vencer Guile (Bonus 2) | Nivel 31 -> vencer Evil Ryu (Bonus 1) | Nivel 32 -> vencer Shin Akuma (Bonus Final) | Selecionar Shin Akuma: destacar Akuma, segurar L2 + X', 'Personagens destravados permanentemente no Memory Card', 'Libera os tres lendarios lutadores secretos e o modo Dramatic Battle 2v1!'),
    (3448, 2, 'Ativar Modo Classic, Saikyo (Dan) e Mazi', 'Tela de Selecao de Modo (apos destravar extras)', 'Controle 1', 'Apos liberar no World Tour, configurar em Extra Options modos como Dramatic Battle (2 jogadores vs CPU), Final Battle (direto contra M. Bison) e Survival', 'Novos modos disponiveis no menu principal', 'Expande enormemente o fator replay da versao PlayStation 1.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3448, 3, 'Detonado do Modo World Tour ate Nivel 32 (Shin Akuma)', 1, 'Mapa Mundial -> Bonus Guile (Lv30), Evil Ryu (Lv31) e Shin Akuma (Lv32)', 'dificil', '1. Escolha um personagem confortavel (como Ryu ou Akuma) e conclua todas as missoes do mapa equipando ISMs de habilidade (como Guard Power Up, Auto-Guard e Super Gauge Plus).\n2. Repita fases finais de alta experiencia (como a batalha contra M. Bison/Vega) ate atingir os niveis 30, 31 e 32.\n3. Ao atingir cada nivel-chave, novas fases bonus surgem no mapa permitindo derrotar e destravar Guile, Evil Ryu e Shin Akuma!', 'Equipar a habilidade "Auto-Guard" + "Vampire" no World Tour facilita drasticamente vencer Shin Akuma!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3448, 4, 'Tutorial dos 3 Estilos ISM (X-ISM, A-ISM e V-ISM) e Guard Crush', 'intermediario', 'Sistemas Alpha 3', 'Antes de cada luta voce escolhe seu estilo:\n- A-ISM (Padrao): 3 niveis de Super Combo, Defesa Aerea e Alpha Counter (→ + P+K ao bloquear).\n- V-ISM (Avancado): Troca Supers por Custom Combo (P+K do mesmo nivel) criando combos de sombra absurdos.\n- X-ISM (Classico): 1 Super poderoso, sem defesa aerea, maior dano base.\nAtençao a barra Guard Gauge: defender demais quebra sua guarda (Guard Crush)!', 'Alpha Counter: → + MP+MK ao bloquear | V-ISM: LP+LK / MP+MK / HP+HK');
