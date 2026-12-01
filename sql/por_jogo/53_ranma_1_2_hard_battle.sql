-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Ranma 1/2: Hard Battle
-- ID no Catalogo: 1166 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1992 | Desenvolvedora: Atelier Double
-- Arquivo: sql/por_jogo/53_ranma_1_2_hard_battle.sql
-- Conteudos: 12 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1166, 'ranma-1-2-hard-battle', 'Ranma 1/2: Hard Battle', 'Ranma ½ (PAL) / Ranma Nibun-no-Ichi: Bakuretsu Rantōhen (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-12-25', '1993-11', '1993-11-12', 'Atelier Double', 'DTMC / Masaya', 2, 'Classico jogo de luta baseado no anime Ranma 1/2 (Bakuretsu Ranto Hen), lancado no Ocidente mantendo os personagens originais e com chefes destravaveis.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1166, 1, 'Ranma Saotome (Masculino)', 'Amaguriken, Hiryu Shotenha, Roaring Tiger e Spinning Kick', 'golpe_especial', 'Amaguriken (Socos Rapidos): apertar Y ou B rapido | Hiryu Shotenha (Tornado): Y + B | Roaring Tiger: segurar ←/→ + soltar B | Spinning Kick: segurar ↓ + soltar B | Pulo Duplo: X no auge do salto', 'Layout padrao: Y = Fraco, B = Forte, X = Pulo', 'Forma masculina com excelente equilibrio entre velocidade, tornado antiaereo e pulo duplo.'),
    (1166, 1, 'Ranma Saotome (Feminino)', 'Amaguriken, Hiryu Shotenha, Roaring Tiger e Spinning Elbow', 'golpe_especial', 'Amaguriken: apertar Y ou B rapido | Hiryu Shotenha: Y + B | Roaring Tiger: segurar ←/→ + soltar B | Spinning Elbow: segurar ↓ + soltar B | Pulo Duplo: X no ar', 'Hitbox menor e mais agil', 'Mais veloz e acrobatica que a forma masculina, trocando o chute giratorio por cotovelada rapida.'),
    (1166, 1, 'Ryoga Hibiki', 'Bandana Boomerang, Breaking Point Dash e Exploding Heart', 'golpe_especial', 'Rolling Attack: → + B | Bandana Boomerang: segurar ←/→ + soltar B (mais carga = varias bandanas!) | Breaking Point Dash: Y + B | Exploding Heart: segurar ↓ + soltar B', 'Dano fisico altissimo', 'Arremessa multiplas bandanas afiadas e aplica investidas explosivas de alta prioridade.'),
    (1166, 1, 'Shampoo', 'Dragon Sky Kick, Fury Charge e Blossom Multi-Kicks', 'golpe_especial', 'Directional Double Jump: tocar X no ar + ←/→ | Heel Drop: ↘ + B | Dragon Sky Kick: Y + B | Fury Charge: segurar ←/→ + soltar B | Blossom Multi-Kicks: segurar ↓ + soltar B', 'Mobilidade aerea superior', 'Extremamente rapida com pulo duplo direcionavel e chutes velozes.'),
    (1166, 1, 'Akane Tendo', 'Dust Devil Uppercut, Rolling Gust Punch e Ground Slam', 'golpe_especial', '2-Step Whip Kick: → + B | Dust Devil Uppercut: Y + B | Rolling Gust Punch: segurar ←/→ + soltar B | Air Toss / Ground Slam: segurar ↓ + soltar B', 'Forte em curta distancia', 'Gancho ciclone de alta prioridade e socos pesados diretos.'),
    (1166, 1, 'Mousse', '100 Weapon Strike, Flying Egg Bomb e Takazumaken', 'golpe_especial', 'Sword Strike: → + B | 100 Weapon Strike: apertar Y ou B rapido | Flying Egg Bomb: segurar ←/→ + soltar B | Takazumaken (Garras no ar): ↓ + B no ar', 'Grande variedade de armas ocultas', 'Esconde bombas de ovo, espadas e garras nas mangas para dominar qualquer distancia.'),
    (1166, 1, 'Ukyo Kuonji', 'Kansai Spatula Toss, Tempura/Pepper Bomb e Spatula Smash', 'golpe_especial', 'Toughness Chop: → + B | Spatula Toss: segurar ←/→ + soltar B | Tempura & Pepper Bomb: segurar ↓ + soltar B | Spiritual Spatula Smash: Y + B', 'Longo alcance com a espatula gigante', 'Controla a arena com espatulas arremessaveis e bombas de farinha/pimenta.'),
    (1166, 1, 'Genma Saotome (Panda)', 'Panda Hundred-Hand Punch e Father''s Fury', 'golpe_especial', 'Heavy Rolling Slam: ↓ + B | Panda Hundred-Hand: apertar Y ou B rapido | Father''s Fury (Investida): segurar ←/→ + soltar B | Father''s Fury (Agarrao): Y + B de perto', 'Peso-pesado resistente', 'Tanque pesado com rajada de patadas e investida imparavel.'),
    (1166, 1, 'Hikaru Gosunkugi', 'Voodoo Straw Doll Smash e Candle Hex / Spike Drop', 'golpe_especial', 'Hammer Poke / Downward Stake: B ou ↓ + B no ar | Voodoo Doll Smash: Y + B | Candle Hex / Spike Drop: segurar ↓ ou ←/→ + soltar B', 'Estilo comico e imprevisivel', 'Usa bonecos de palha, velas e martelos em ataques de alcance estranho.'),
    (1166, 1, 'Gambling King (King)', 'Card Deck Slash, Roulette Spin e Casino Chip Blast', 'golpe_especial', 'Cane Swipe: → + B | Card Deck Slash: apertar Y ou B rapido | Roulette Wheel Spin: segurar ←/→ + soltar B | Casino Chip Blast: Y + B', 'Chefe / Jogavel no VS', 'Atira baralhos e fichas em rajadas rapidas com giros de roleta.'),
    (1166, 1, 'Pantyhose Taro (Humano)', 'Windmill Kick, Super Rush e Ground Stomp', 'golpe_especial', 'Flying Knee Thrust: → + B | Windmill Kick: segurar ←/→ + soltar B | Pantyhose Super Rush: Y + B | Ground Stomp: segurar ↓ + soltar B', 'Apos codigo L + R + Start em Story Mode', 'Forma humana veloz do chefe final com joelhadas e investida furiosa.'),
    (1166, 1, 'Pantyhose Taro (Transformado / Quimera)', 'Beast Fire Breath, Demon Body Slam e Earthquake Stomp', 'golpe_especial', 'Horn Gore: → + B | Beast Fire Breath: segurar ←/→ + soltar B | Demon Body Slam: Y + B | Earthquake Stomp: segurar ↓ + soltar B', 'Chefe Final (L + R + Start em Story Mode)', 'Forma monstruosa gigante com alcance colossal, baforada e terremoto.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1166, 2, 'Jogar com os Chefes (Gambling King e Pantyhose Taro)', 'Menu Principal -> Destacar "Story Mode"', 'Controle 1', 'Segurar L + R e pressionar Start', 'Chefes passam a aparecer selecionaveis', 'Libera os chefes ocultos do modo historia para controle direto.'),
    (1166, 2, 'Modo Visual / Cenas Ocultas', 'Tela de Selecao de Modo de Jogo', 'Controle 1', 'Select, X, ↑, ←, ↓, →, ↑', 'Nomes dos personagens aparecem no topo da tela', 'Abre um menu oculto para visualizar cenas e telas de historia dos personagens.'),
    (1166, 2, 'Tela de Configuracao Secreta', 'Tela de Continue apos a luta', 'Controle 1', 'Segurar R + X + A ate a proxima luta carregar', 'Menu de configuracao extra aparece', 'Permite ajustar parametros ocultos de partida entre confrontos.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1166, 3, 'Detonado do Modo Historia ate Pantyhose Taro', 1, 'Elenco de Ranma 1/2 -> Gambling King -> Pantyhose Taro', 'medio', '1. Diferente de Street Fighter, muitos especiais em Ranma 1/2: Hard Battle usam combinacoes simples de botoes (como B + Y ou carregar direcao + B), o que torna o combate muito acessivel.\n2. Contra Gosunkugi e Gambling King, bloqueie os projeteis comicos e avance com voadora.\n3. Pantyhose Taro (Chefe Final): Possui enorme alcance e dano; mantenha distancia media, pule por cima de seus avancos e puna nas costas.', 'Use o codigo L + R + Start em Story Mode para experimentar jogar com o poderoso Pantyhose Taro!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1166, 4, 'Tutorial de Sistema de Comandos Simplificados em Ranma 1/2', 'iniciante', 'Controles do Jogo', 'Em Ranma 1/2: Hard Battle, o botao de pulo (X) e dedicado e os ataques especiais dependem de combinacoes de 2 botoes (Y + B), toques rapidos (mash) ou carregar direcao + soltar B, dispensando meias-luas complexas.', 'Y (Fraco) | B (Forte) | X (Pulo) | Y + B (Especial) | Segurar direcao + soltar B (Carga)');
