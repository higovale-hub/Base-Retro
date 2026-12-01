-- ============================================================================
-- JOGO PLAYSTATION 1: Street Fighter EX Plus α
-- ID no Catalogo PS1: 3452 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1997 | Desenvolvedora: Arika
-- Arquivo: sql_ps1/por_jogo/109_street_fighter_ex_plus_alpha_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3452, 'street-fighter-ex-plus-alpha-ps1', 'Street Fighter EX Plus α', 'Street Fighter EX Plus Alpha (Arika / Capcom PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1997, '1997-07-17', '1997-09-30', '1997', 'Arika', 'Capcom', 2, 'O primeiro Street Fighter 3D no PlayStation 1, eternizado pela trilha sonora lendaria, o genial sistema de Super Cancels (emendar ate 3 Super Combos seguidos!), modo Expert Trial, Garuda, Skullomania, Evil Ryu, Bloody Hokuto e Cycloid Beta/Gamma!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3452, 1, 'Ryu, Ken, Chun-Li, Guile, Akuma & Personagens EX (Skullomania, Garuda, Kairi, Doctrine Dark)', 'Super Combos, Super Cancels (3 Supers em 1 Combo!) e Guard Break', 'combo_tecnica', '• GUARD BREAK (Quebra de Defesa): Soco + Chute da MESMA forca (ex: □+✕ ou △+○) — consome 1 barra de Super e atordoa qualquer oponente defendendo!\n• SUPER CANCEL (Marca registrada da serie EX!): execute um Super Combo (ex: Shinku Hadoken ↓↘→↓↘→+S) e, no meio dos hits, digite outro Super Combo diferente (ex: Shinku Tatsumaki ↓↙←↓↙←+C) para cancelar um Super direto em outro (ate 3 barras!)!\n• Akuma (Gouki) — Shun Goku Satsu (Raging Demon — 3 Barras!): Soco Fraco, Soco Fraco, →, Chute Fraco, Soco Forte!', 'Funciona com todo o elenco (classicos + lutadores EX da Arika)', 'Skullomania (Skullo Dream), Garuda (Kienbu) e Doctrine Dark (EX-Plosive) tem alguns dos Super Cancels mais estilosos do PS1!'),
    (3452, 1, 'Elenco Secreto Gigante (Evil Ryu, Bloody Hokuto, Blair, Allen, Kairi, Akuma, Garuda e Cycloids!)', '23 Lutadores Totais na Versao PS1', 'tecnica_secreta', 'A versao PS1 adiciona personagens exclusivos em relacao ao arcade: Sakura (exclusiva PS1!), Dhalsim, Evil Ryu, Bloody Hokuto, Allen Snider, Blair Dame, Kairi, Darun, Garuda, M. Bison, Akuma e os wireframes Cycloid Beta e Cycloid Gamma (que copiam golpes de todo o elenco)!', 'Desbloqueados completando modos ou via codigo secreto na tela de modos!', 'Enfrentar Shin-Akuma (chefe secreto): chegue ate M. Bison no Arcade Mode SEM perder nenhum round!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3452, 2, 'Codigo da Tela de Modos: Destravar Personagens Secretos e Fase Bonus dos Barris!', 'Tela de Selecao de Modos -> Destacar a opcao "Practice"', 'Controle 1', 'Destaque "PRACTICE" no menu de modos e aperte rapidamente:\nSelect, ↑, →, ↓, →, Select (ou Start no lugar de Select dependendo da regiao!)\nA mensagem "Here comes a bonus game!" / "Here comes a new challenger!" confirma o desbloqueio (desbloqueia o minigame classico de quebrar barris e ajuda a liberar secretos; tambem zere o Arcade/Expert para salvar TODOS os 23 personagens no Memory Card!)', 'Mensagem "Here Comes a New Challenger / Bonus Game!" na tela!', 'Para enfrentar SHIN-AKUMA (chefe oculto): vença todas as lutas do Arcade ate M. Bison SEM perder nenhum round!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3452, 3, 'Detonado do Arcade Mode e Modo Expert (Trials de Super Cancel)', 1, 'Arcade (Garuda -> Bison -> Shin-Akuma) + Expert Mode (16 Desafios por Lutador)', 'medio', '1. No Arcade Mode, vença com cada lutador para ir liberando os personagens secretos (Kairi, Allen, Blair, Darun, Garuda, M. Bison, Evil Ryu, Bloody Hokuto e Cycloids) e salve no Memory Card.\n2. Use Guard Break (Soco + Chute juntos) sempre que a CPU ficar na defesa fechada — ela fica tonta permitindo um combo completo com Super Cancel!\n3. No Modo Expert, cumpra os 16 desafios tecnicos de cada personagem (especialmente combos de Cancelamento de Super) para dominar a mecanica da Arika.', 'O sistema de Super Cancel exige emendar um Super Combo DIFERENTE do anterior (nao da para cancelar Shinku Hadoken em outro Shinku Hadoken — cancele em Shinku Tatsumaki ou Shin Shoryuken!).');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3452, 4, 'Tutorial de Guard Break e Super Cancel (Nivel 1 -> 2 -> 3)', 'intermediario', 'Mecanicas Street Fighter EX', 'O segredo de Street Fighter EX Plus Alpha e a barra de 3 niveis: 1 barra permite Guard Break (S+C juntos) ou Super Combo; 2 ou 3 barras permitem emendar um Super direto no outro sem pausa ("Super Cancel!").\nTreine primeiro com Ryu: Soco Forte -> Hadoken (↓↘→+S) -> Shinku Hadoken (↓↘→↓↘→+S) -> Shinku Tatsumaki (↓↙←↓↙←+C)!', '□/△/R1 (Socos Fraco/Medio/Forte) | ✕/○/R2 (Chutes) | S+C mesma forca (Guard Break)');
