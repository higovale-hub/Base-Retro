-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: King of the Monsters 2
-- ID no Catalogo: 746 | Sistema: SNES / Super Famicom | Regioes: JP, NA
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Takara / SNK
-- Arquivo: sql/por_jogo/39_king_of_the_monsters_2.sql
-- Conteudos: 11 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (746, 'king-of-the-monsters-2', 'King of the Monsters 2', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA', 'Oficial Retail', 1993, '1993-12-22', '1994-06', NULL, 'Takara / SNK', 'Takara', 2, 'Diferente da versao arcade de acao lateral, o port de SNES de King of the Monsters 2 foi reconstruido como um jogo de luta 1v1 entre monstros gigantes (kaiju)!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (746, 1, 'Super Geon', 'Fire Breath e Magma Beam (Niveis 1 a 3)', 'golpe_especial', 'Segurar botao de Ataque e soltar: Nv1 Sopro de Fogo | Nv2 Bola de Magma | Nv3 Raio Flamejante | Clinch + Suplex', 'Coletar itens "P" na arena', 'Dinossauro gigante estilo Godzilla com baforadas de fogo e arremessos sismicos.'),
    (746, 1, 'Cyber Woo', 'Rocket Punch e Plasma Missiles (Niveis 1 a 3)', 'golpe_especial', 'Segurar botao de Ataque e soltar: Nv1 Soco Foguete | Nv2 Misseis | Nv3 Barragem de Plasma | Clinch + Piledriver', 'Coletar itens "P" na arena', 'Gorila cibernetico com punhos foguete e mísseis teleguiados de longo alcance.'),
    (746, 1, 'Atomic Guy', 'Atomic Beam e Energy Slicer (Niveis 1 a 3)', 'golpe_especial', 'Segurar botao de Ataque e soltar: Nv1 Raio Atomico | Nv2 Disco de Energia | Nv3 Mega Raio | Clinch + Arremesso', 'Coletar itens "P" na arena', 'Heroi estilo Ultraman com agilidade superior e raios de energia rapidissimos.'),
    (746, 1, 'Huge Frogger (Chefe / VS)', 'Tongue Lash e Acid Bubbles (Niveis 1 a 3)', 'golpe_especial', 'Segurar Ataque e soltar: Bolhas Acidas / Lingua de Longo Alcance | Salto Esmagador', 'Jogavel no modo VS SNES', 'Sapo mutante gigante capaz de prender rivais de longe com a lingua.'),
    (746, 1, 'Eiffelyte (Chefe / VS)', 'Electric Whip e Shockwave (Niveis 1 a 3)', 'golpe_especial', 'Segurar Ataque e soltar: Descarga Eletrica / Onda de Choque | Chicote de Metal', 'Jogavel no modo VS SNES', 'Monstro eletrico inspirado na Torre Eiffel com ataques de raio de alta prioridade.'),
    (746, 1, 'Clawhead (Chefe / VS)', 'Sand Storm e Claw Drill (Niveis 1 a 3)', 'golpe_especial', 'Segurar Ataque e soltar: Rajada de Areia / Broca Giratoria | Agarrao com Pincas', 'Jogavel no modo VS SNES', 'Criatura crustacea do deserto com pincas gigantes e ataques giratorios.'),
    (746, 1, 'Beetle Mania (Chefe / VS)', 'Sonic Buzz e Horn Charge (Niveis 1 a 3)', 'golpe_especial', 'Segurar Ataque e soltar: Onda Sonica / Investida Voadora com Chifre', 'Jogavel no modo VS SNES', 'Besouro colossal voador com investidas rapidas dificeis de interceptar.'),
    (746, 1, 'Aqua Slug (Chefe / VS)', 'Hydro Blast e Slime Wave (Niveis 1 a 3)', 'golpe_especial', 'Segurar Ataque e soltar: Jato de Agua / Onda de Gosma Corrosiva', 'Jogavel no modo VS SNES', 'Monstro aquatico gelatinoso resistente com projeteis amplos.'),
    (746, 1, 'Lavicus (Chefe / VS)', 'Magma Eruption e Lava Pillars (Niveis 1 a 3)', 'golpe_especial', 'Segurar Ataque e soltar: Erupcao de Magma / Colunas de Lava pelo solo', 'Jogavel no modo VS SNES', 'Criatura vulcanica de dano massivo que cobre o chao com lava.'),
    (746, 1, 'Famardy (Chefe Final / VS)', 'Alien Laser, Tentacle Grab e Mega Beam (Niveis 1 a 3)', 'golpe_especial', 'Segurar Ataque e soltar: Raio Alienigena Multiplo / Mega Beam | Clinch Alienigena', 'Jogavel no modo VS SNES', 'Lider invasor alienigena com alcance brutal e disparos de tela inteira.'),
    (746, 1, 'Todos os Monstros', 'Clinch (Queda de Braco) e Arremesso de Kaiju', 'habilidade', 'Aproximar-se para travar bracos (Grapple) -> apertar botoes rapidamente + direcao', 'Curta distancia', 'Imobiliza o monstro rival e aplica arremessos sismicos que destroem predios e derrubam itens "P".');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (746, 2, 'Codigos de Poder e Tempo (Game Genie / Action Replay)', 'SNES / Emulador', 'Controle 1', 'Game Genie: AVAT-AA6L (Tempo infinito) | 25LA-FT6E (Super Geon HP infinito) | PAR: 7E1CB402 (Sempre 2 Power-ups)', 'Modificadores ativos em combate', 'Permite praticar golpes de Nivel 3 imediatamente ou treinar contra chefes sem limite de tempo.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (746, 3, 'Detonado da Invasao Alienigena ate Famardy', 1, 'Batalhas 1v1 contra os Monstros Chefes -> Famardy', 'medio', '1. Colete os icones "P" que caem quando predios e veiculos militares sao destruidos na arena para liberar seus ataques especiais de Nivel 2 e 3.\n2. Em duelos de agarramento (Clinch), aperte os botoes mais rapido que a CPU para vencer a queda de braco e aplicar suplexes de altissimo dano.\n3. Contra o chefe final Famardy, evite ficar encurralado nas bordas eletricas e abuse dos projeteis de Nivel 3.', 'No port de SNES voce pode jogar com todos os monstros chefes no modo Versus!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (746, 4, 'Tutorial de Combate Kaiju: Destruicao de Cenario e Power-Ups', 'iniciante', 'Mecanicas Exclusivas SNES', 'A versao SNES de King of the Monsters 2 e exclusivamente um jogo de luta 1 contra 1. Destruir predios e tanques ao fundo revela itens de cura e Power-Ups ("P") que destravam golpes especiais mais fortes — disputar esses itens com o adversario e parte central da estrategia.', 'Segurar Ataque (Carregar Especial) | Agarrar + apertar rapido (Vencer Clinch)');
