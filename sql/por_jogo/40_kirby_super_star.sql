-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Kirby Super Star
-- ID no Catalogo: 750 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1996 | Desenvolvedora: HAL Laboratory
-- Arquivo: sql/por_jogo/40_kirby_super_star.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (750, 'kirby-super-star', 'Kirby Super Star', 'Kirby''s Fun Pak (PAL) / Hoshi no Kirby Super Deluxe (JP)', 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1996, '1996-03-21', '1996-09-20', '1997-01-23', 'HAL Laboratory', 'Nintendo', 2, 'Coletanea "8 jogos em 1" no SNES usando o chip SA-1 (Spring Breeze, Dyna Blade, Gourmet Race, Great Cave Offensive, Revenge of Meta Knight, Milky Way Wishes e The Arena), com golpes estilo jogo de luta para cada poder.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (750, 1, 'Kirby', 'Criar Ajudante (Helper Co-op) e Guarda (Guard)', 'habilidade', 'X (Transformar poder atual em Helper controlado pela IA ou P2!) | L ou R (Bloquear ataques)', 'Com qualquer habilidade copiada', 'Permite jogar cooperativamente a 2 jogadores e bloquear ataques de chefes com L/R!'),
    (750, 1, 'Kirby (Habilidades)', 'Comandos Avancados de Poderes (Suplex, Fighter, Plasma, Sword, Hammer)', 'golpe_especial', 'Cada poder possui multiplos golpes com D-Pad + Y (ex: Plasma: sacudir D-Pad para carregar raio maximo; Fighter: Hadouken; Hammer: ↑ + Y chama gigante)', 'Com habilidade equipada', 'Kirby Super Star foi o primeiro jogo da serie a dar listas completas de golpes (pressione Start para ver os comandos do poder atual!).');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (750, 2, 'Desbloquear The Arena e Sound Test', 'Menu Principal (Selecao de Jogos)', 'Controle 1', 'Concluir Milky Way Wishes (o modo final) libera "The Arena" (19 chefes seguidos) e completar 100% libera o Sound Test completo', 'Novos modos surgem no menu principal', 'The Arena e o desafio definitivo de chefes de Kirby Super Star.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (750, 3, 'Detonado: Great Cave Offensive (60 Tesouros) e Milky Way Wishes', 1, '8 Modos (Spring Breeze ate The Arena)', 'medio', '1. The Great Cave Offensive: Explore Sub-Tree, Crystal, Old Tower e Garden buscando todos os 60 tesouros (incluindo referencias a Triforce, Mr. Saturn, Screw Attack e Koopa Shell).\n2. Milky Way Wishes: Neste modo voce NAO copia poderes engolindo inimigos — colete os pedestais permanentes "Deluxe Copy Essence" em cada planeta (pegue Plasma, Wing e Hammer cedo!) para trocar de poder quando quiser apertando Start ou Select!\n3. The Arena: Equipe Hammer ou Plasma + um Helper (como Rocky/Stone ou Plasma Wisp) e economize os 5 Maxim Tomatoes entre os 19 chefes.', 'O poder Stone (Pedra) deixa Kirby completamente invencivel enquanto transformado, otimo para chefes dificeis como Marx e Computer Virus.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (750, 4, 'Tutorial de Guard (L/R), Helpers (X) e Lista de Golpes no Pausa', 'iniciante', 'Mecanicas Kirby Super Star', 'Sempre que copiar uma nova habilidade, aperte Start para conferir na hora todos os comandos exclusivos daquele poder.\nSegurar L ou R ativa o escudo Guard, reduzindo drasticamente ou anulando ataques de chefes que parecem impossiveis de desviar.', 'Y (Sugar/Atacar) | B (Pular/Voar) | X (Criar Helper) | L/R (Guard)');
