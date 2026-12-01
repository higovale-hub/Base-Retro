-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Mega Man X3
-- ID no Catalogo: 893 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação/plataforma
-- Ano: 1995 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/44_mega_man_x3.sql
-- Conteudos: 3 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (893, 'mega-man-x3', 'Mega Man X3', 'Rockman X3 (JP)', 'ação/plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-12-01', '1996-01', '1996-05-15', 'Capcom', 'Capcom', 1, 'Terceiro episodio de Mega Man X no SNES com Zero jogavel pela primeira vez, 4 Ride Armors, 4 Chips especiais, a lendaria Gold Armor (Hyper Chip) e o Z-Saber!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (893, 1, 'X (Com Z-Saber)', 'Z-Saber (Espada de Energia de Zero)', 'tecnica_secreta', 'Carregar o X-Buster ao maximo -> disparar os tiros carregados e apertar Y novamente para o corte de sabre', 'Apos Zero entregar o Z-Saber em Doppler Stage 2', 'Onda cortante verde devastadora que elimina chefes em 2 a 3 golpes (inclusive Kaiser Sigma!).'),
    (893, 1, 'X (Gold Armor / Hyper Chip)', 'Armadura Dourada (Todos os 4 Chips Simultaneos)', 'habilidade', 'Air Dash duplo (inclusive vertical ↑ + A), escudo de reducao de dano, regeneracao de vida ao ficar parado e localizador de itens', 'Coletar capsula dourada secreta em Doppler Stage 1 SEM ter pegado nenhum chip rosa antes', 'Combina todos os poderes das 4 capsulas de chip de uma unica vez, tornando X praticamente imparavel.'),
    (893, 1, 'Zero (Troca de Personagem)', 'Chamar Zero na Fase', 'habilidade', 'Menu Start -> Call Zero (1 vez por fase fora de chefes)', 'Enquanto Zero nao tiver sido derrotado', 'Permite controlar Zero com sabre de energia e tiros duplos de altissimo dano (se Zero morrer, ele sai do resto da campanha!).');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (893, 2, 'Passwords Completos (Tudo + Gold Armor + Z-Saber)', 'Menu Principal -> Tela de Password', 'Controle 1', '5414 6585 6872 3112 (Todos upgrades, Ride Armors e pronto para Doppler Stage 1) | 1454 3535 6162 7162 (Fase final com Gold Armor e Z-Saber!)', 'Carrega na fortaleza do Dr. Doppler completamente equipado', 'Permite experimentar a Gold Armor e o Z-Saber imediatamente na reta final.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (893, 3, 'Detonado: Ordem dos 8 Mavericks, Gold Armor e Z-Saber', 1, '8 Mavericks -> Bit, Byte e Vile -> Fortaleza Doppler', 'dificil', '1. Ordem ideal de fraquezas:\n   - Blizzard Buffalo (X-Buster) -> ganha Frost Shield\n   - Toxic Seahorse (fraco a Frost Shield) -> ganha Acid Burst\n   - Tunnel Rhino (fraco a Acid Burst) -> ganha Tornado Fang\n   - Volt Catfish (fraco a Tornado Fang) -> ganha Triad Thunder\n   - Crush Crawfish (fraco a Triad Thunder) -> ganha Spinning Blade\n   - Neon Tiger (fraco a Spinning Blade) -> ganha Ray Splasher\n   - Gravity Beetle (fraco a Ray Splasher) -> ganha Gravity Well\n   - Blast Hornet (fraco a Gravity Well) -> ganha Parasitic Bomb.\n2. Gold Armor: NAO pegue nenhuma das 4 capsulas de Chips rosa durante o jogo! Com todas as 4 armaduras, 8 Heart Tanks, 4 Sub-Tanks e 4 Ride Armors, entre em Doppler Stage 1, caia no primeiro abismo apos a bola de espinhos com vida cheia e deslize na parede esquerda para entrar na capsula dourada!\n3. Z-Saber: Derrote Vile com a fraqueza dele (Spinning Blade ou Ray Splasher) na fase secreta; em Doppler Stage 2, chame Zero antes da porta do sub-chefe mosquito (Vajurila/Mosquitus) e derrote-o com Zero para herdar o Z-Saber!', 'Kaiser Sigma tem uma caixa de acerto minuscula na cabeca: a onda do Z-Saber facilita enormemente o combate final!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (893, 4, 'Tutorial de Air Dash Vertical, Ride Armors e Cuidados com Zero', 'intermediario', 'Sistemas de Mega Man X3', '1. As botas de X3 permitem Air Dash para CIMA (↑ + A no ar), essencial para alcancar varios Heart Tanks.\n2. Para usar as 4 Ride Armors (Chimera, Kangaroo, Hawk, Frog), voce precisa primeiro encontrar a Chimera na fase de Blast Hornet.\n3. Se quiser pegar a Gold Armor, ignore deliberadamente as 4 capsulas rosas de chips — se pegar uma delas, a capsula dourada em Doppler Stage 1 nao aparecera!', '↑ + A no ar (Air Dash Vertical) | Start -> Call Zero');
