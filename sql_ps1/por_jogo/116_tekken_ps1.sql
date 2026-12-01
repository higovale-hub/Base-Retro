-- ============================================================================
-- JOGO PLAYSTATION 1: Tekken
-- ID no Catalogo PS1: 3587 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Namco
-- Arquivo: sql_ps1/por_jogo/116_tekken_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3587, 'tekken-ps1', 'Tekken', 'Tekken 1 (Namco PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-03-31', '1995-11-08', '1995-11-07', 'Namco', 'Namco / Sony', 2, 'O jogo de luta 3D revolucionario que vendeu o primeiro milhao de copias no PlayStation 1, apresentando os 4 botoes por membro (□/△/✕/○), 8 sub-chefes destravaveis, Heihachi, Devil Kazuya e o minigame jogavel de Galaga no loading!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3587, 1, 'Kazuya Mishima & Heihachi Mishima', 'Wind God Fist, Dragon Uppercut, Spinning Demon e 10-Hit Combos', 'golpe_especial', 'Kazuya — Wind God Fist: →, N, ↓, ↘ + △ | Spinning Demon (Hell Sweep): →, N, ↓, ↘ + ○, ○ | Tsunami Kick: →, → + ○, ○ | Rising Sun: ↖ + ○, ○, ○, ○\nHeihachi — Dragon Uppercut: →, N, ↓, ↘ + △ | Demon Breath: □ + △', 'Controle de 4 membros (□ Esq. Soco, △ Dir. Soco, ✕ Esq. Chute, ○ Dir. Chute)', 'Kazuya ja trazia no Tekken 1 o lendario golpe da familia Mishima (Wind God Fist) e o combo de 10 golpes!'),
    (3587, 1, 'Paul Phoenix, Law, King, Nina & Yoshimitsu', 'Phoenix Smasher, Somersault Kick, Multi-Throws e Espada', 'combo_tecnica', 'Paul — Phoenix Smasher (Soco Mortal): ↓, ↘, → + △ | Marshall Law — Somersault Kick: ↓, ↙, ← + ○ (ou ↑ + ○) | King — Giant Swing: →, ↙, ↓, ↘, → + □ | Yoshimitsu — Unblockable Sword: ←, ← + □ | Nina — Arm Breaker: ↓, ↘, → + □ + ✕', 'Golpes assinatura de cada lutador', 'O Phoenix Smasher de Paul ja tirava mais da metade da barra de vida em contra-ataque desde 1995!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3587, 2, 'Desbloquear TODOS os Sub-Chefes, Heihachi e DEVIL KAZUYA (Minigame Galaga!)', 'Arcade Mode / Tela de Loading (Galaga)', 'Controle 1', '• SUB-CHEFES: Zere o Arcade Mode com cada personagem base para destravar seu rival: Kazuya -> Lee | Paul -> Kuma | King -> Armor King | Yoshimitsu -> Ganryu | Michelle -> Kunimitsu | Law -> Wang | Nina -> Anna | Jack -> Prototype Jack!\n• HEIHACHI MISHIMA: Zere o Arcade Mode com qualquer lutador em menos de 5m30s SEM usar Continues!\n• DEVIL KAZUYA: Vença TODAS as 8 fases do minigame GALAGA na tela de abertura (usando ao menos 1 continue se precisar) -> depois destaque Kazuya no Arcade Mode e aperte START!', 'Personagens secretos aparecem na tela de selecao!', 'Truque no Galaga (Nave Dupla!): segure ↑ + L1 + △ + ✕ no Controle 2 enquanto o jogo inicia para jogar Galaga com nave dupla e liberar Devil Kazuya muito mais facil!'),
    (3587, 2, 'Nomes Reais dos Lutadores na Tela de Selecao', 'Menu Principal (Ao escolher Arcade Mode)', 'Controle 1', 'Segure L1 + R1 enquanto seleciona "Arcade Mode" no menu principal!', 'Mostra os nomes dos lutadores em vez dos retratos', 'Curiosidade classica da versao PS1 de Tekken 1!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3587, 3, 'Detonado do Torneio King of Iron Fist 1: Como Vencer Heihachi e Liberar Todo o Elenco', 1, '8 Lutas Arcade -> Sub-Chefe -> Heihachi Mishima', 'medio', '1. No Tekken 1, saltos sao muito altos (gravidade lunar!) e ataques baixos (↓ + ○) pegam a IA com extrema facilidade.\n2. Contra Heihachi (chefe final), bloqueie seus golpes medios em pe (nao segure nada ou ←) e contra-ataque imediatamente com combos rapidos (ex: □, □, △ ou Phoenix Smasher de Paul).\n3. Zere com os 8 personagens iniciais para liberar os 8 sub-chefes + Heihachi e finalize o Galaga inicial (com o truque da Nave Dupla no Controle 2!) para conquistar Devil Kazuya!', 'Segurar ↓ + ✕/○ durante o levantamento ajuda a sair da pressao de Heihachi!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3587, 4, 'Tutorial do Sistema de 4 Membros (Namco Standard)', 'iniciante', 'Fundamentos Tekken', 'Todo Tekken usa o mesmo mapeamento intuitivo: □ (Soco Esquerdo), △ (Soco Direito), ✕ (Chute Esquerdo) e ○ (Chute Direito).\nAgarrar e feito com □ + ✕ ou △ + ○; defender ataques altos/medios e automatico ficando parado (ou segurando ←), e defender ataques baixos exige segurar ↙/↓.', '□ (LP) | △ (RP) | ✕ (LK) | ○ (RK) | □+✕ ou △+○ (Agarrao)');
