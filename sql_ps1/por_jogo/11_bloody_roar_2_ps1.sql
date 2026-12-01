-- ============================================================================
-- JOGO PLAYSTATION 1: Bloody Roar 2
-- ID no Catalogo PS1: 362 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1999 | Desenvolvedora: Eighting / Raizing
-- Arquivo: sql_ps1/por_jogo/11_bloody_roar_2_ps1.sql
-- Conteudos: 11 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (362, 'bloody-roar-2-ps1', 'Bloody Roar 2', 'Bloody Roar 2: Bringer of the New Age', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-01-28', '1999-01-05', '1999-07', 'Eighting / Raizing', 'Sony Computer Entertainment / Hudson Soft', 2, 'Um dos jogos de luta 3D mais rapidos e estilosos do PS1, onde todos os 11 lutadores se transformam em feras (zoantropos) para regenerar vida e disparar Beast Drives cinematicos.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (362, 1, 'Yugo (O Lobo)', 'Spiral Fang e Beast Drive (Spiral Fang Rush)', 'combo_tecnica', 'Transformar em Fera: ○ (ou L2) com barra Beast | Beast Drive (na forma Fera): ↓↘→↓↘→ + ○ (ou atalho L1!)', 'Transformacao recupera barra azul de vida', 'Boxeador lobisomem equilibrado com combos rapidissimos de socos.'),
    (362, 1, 'Alice (O Coelho)', 'Rabbit Somersault e Beast Drive', 'combo_tecnica', 'Chutes acrobaticos rapidos + Beast Drive: ↓↘→↓↘→ + ○ (ou L1 na forma Fera)', 'Altissima velocidade aerea', 'Velocidade absurda e chutes multiplos em saltos.'),
    (362, 1, 'Long (O Tigre)', 'Ring Combos (10+ Hits) e Beast Drive (Six-Combo Tiger)', 'combo_tecnica', 'Cadeia de Artes Marciais (Ring Combo): sequencias direcionais de P/K | Beast Drive: ↓↘→↓↘→ + ○ (ou L1)', 'Mestre chines com os maiores combos', 'Um dos personagens mais tecnicos do jogo com cadeia fluida de golpes.'),
    (362, 1, 'Stun (O Besouro)', 'Command Throws e Beast Drive (Bug Piledriver)', 'golpe_especial', 'Agarroes esmagadores e ataques blindados + Beast Drive: ↓↘→↓↘→ + ○ (ou L1)', 'Peso-pesado grappler', 'Forca brutal com arremessos que atravessam o chao da arena.'),
    (362, 1, 'Bakuryu (A Toupeira)', 'Teleporte Ninja, Clone de Fumaca e Beast Drive', 'combo_tecnica', 'Desaparece em fumaca para atacar pelas costas + Beast Drive: ↓↘→↓↘→ + ○ (ou L1)', 'Ninja extremamente agil', 'Confunde qualquer defesa com teleportes instantaneos e garras velozes.'),
    (362, 1, 'Shina (O Leopardo)', 'Ataques Militares e Beast Drive (Cross Slash)', 'combo_tecnica', 'Combos diretos de forca e velocidade + Beast Drive: ↓↘→↓↘→ + ○ (ou L1)', 'Filha adotiva de Gado', 'Excelente alcance e ataques cortantes letais em forma de leopardo.'),
    (362, 1, 'Jenny (O Morcego)', 'Voo Curto, Chutes Altos e Beast Drive (Crimson Glider)', 'combo_tecnica', 'Golpes de perna longuissimos + planar como morcego + Beast Drive: ↓↘→↓↘→ + ○ (ou L1)', 'Maior alcance de chutes', 'Estilo elegante focado em chutes de longa distancia e pressao aerea.'),
    (362, 1, 'Uriko (A Meia-Fera / Gato)', 'Surprise Combos e Beast Drive (Cat Rampage)', 'combo_tecnica', 'Ataques baixos rapidissimos e saltos comicos + Beast Drive: ↓↘→↓↘→ + ○ (ou L1)', 'Hitbox pequena', 'Extremamente rapida e dificil de acertar com golpes altos.'),
    (362, 1, 'Busuzima (O Camaleao)', 'Invisibilidade, Lingua Longa e Beast Drive', 'tecnica_secreta', 'Fica invisivel na forma de camaleao! Ataques com lingua de alcance gigante + Beast Drive: ↓↘→↓↘→ + ○ (ou L1)', 'Unico com camuflagem invisivel', 'Cientista louco que fica invisivel e ataca de longe com a lingua.'),
    (362, 1, 'Gado (O Leao — Secreto)', 'Golpes Pesados de Leao e Beast Drive (G-Cannon)', 'golpe_especial', 'Desbloqueado zerando Arcade 1 vez | Golpes de altissimo impacto + Beast Drive explosivo (L1 na forma Fera)', 'Chefe / Jogavel apos 1ª conclusao', 'Dano absurdo por acerto com garras flamejantes de leao.'),
    (362, 1, 'Shenlong (O Tigre Clone — Chefe Secreto)', 'Ring Combos Sombrios e Beast Drive Mortal', 'combo_tecnica', 'Desbloqueado zerando Arcade SEM usar Continue e derrotando Shenlong na fase extra | Combos do estilo Long ainda mais agressivos + Beast Drive (L1)', 'Chefe secreto sem Continues', 'Clone sombrio de Long com prioridade altissima e combos devastadores.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (362, 2, 'Desbloquear Gado e Shenlong', 'Modo Arcade', 'Controle 1', 'Gado: zerar Arcade com qualquer lutador | Shenlong: zerar Arcade SEM perder/usar Continue e derrotar Shenlong na luta final secreta', 'Novos retratos adicionados na tela de selecao', 'Libera ambos os chefes secretos do jogo no PS1.'),
    (362, 2, 'Atalho de 1 Botao para Beast Drive e Modo Custom', 'Durante a Luta (Forma Fera)', 'Controle 1', 'Com a barra de Fera cheia e transformado, pressionar L1 executa o Beast Drive instantaneamente! Zerar o modo Story tambem libera opcoes extras (No Walls, Big Head, Kid Mode)', 'Beast Drive cinematico dispara na hora', 'Permite disparar o golpe definitivo sem errar a meia-lua dupla.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (362, 3, 'Detonado do Modo Arcade sem Continues ate Shenlong', 1, '8 Lutas -> Gado -> Batalha Secreta Shenlong', 'dificil', '1. Para liberar Shenlong, voce NAO pode usar nenhum Continue durante o Arcade Mode. Escolha Yugo, Bakuryu ou Shina pela velocidade.\n2. Sempre transforme-se em Fera (○) quando estiver com barra azul de vida acumulada: a transformacao recupera toda a porcao azul!\n3. Contra Shenlong, use a esquiva lateral (Guard + direcao / Sidestep) e guarde seu Beast Drive (L1) para punir as recuperacoes dele.', 'Tambem ha um Modo Historia (Story Mode) completo com ilustracoes de anime explicando a trama de cada zoantropo.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (362, 4, 'Tutorial de Transformacao Fera, Recuperacao de Vida e Quebra de Paredes', 'iniciante', 'Mecanicas Bloody Roar 2', 'Diferente de outros jogos 3D, a barra de vida em Bloody Roar 2 deixa uma porcao azul temporaria apos voce levar dano — ao se transformar em Fera (○), voce RECUPERA essa vida!\nOs golpes tambem podem arremessar o rival atraves das paredes eletricas (Ring Out / Wall Break) garantindo vantagem imediata.', '□ (Soco) | △ (Chute) | ○ (Fera/Transformar) | ✕ (Defesa) | L1 (Beast Drive)');
