-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: World Heroes 2
-- ID no Catalogo: 1892 | Sistema: SNES / Super Famicom | Regioes: JP, NA
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: ADK / Saurus
-- Arquivo: sql/por_jogo/89_world_heroes_2.sql
-- Conteudos: 17 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1892, 'world-heroes-2', 'World Heroes 2', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA', 'Oficial Retail', 1994, '1994-07-01', '1994-09', NULL, 'ADK / Saurus', 'Takara', 2, 'Sequencia expandida com 14 lutadores, sistema de reflexao de projeteis no tempo exato, contra-agarroes e os chefes Dio e Neo Geegus destravaveis por codigo.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1892, 1, 'Hanzo Hattori', 'Rekko Zan, Koh-Ryu Ha, Korin Kazan e Leg Lariat', 'golpe_especial', 'Rekko Zan: ↓↘→ + P | Koh-Ryu Ha: →↓↘ + P | Korin Kazan: ↓↙← + K | Leg Lariat: ↓↘→ + K | Pulo Duplo: ↑ no ar', 'No chao / No ar', 'Arsenal ninja ampliado com chute duplo giratorio e pulo duplo.'),
    (1892, 1, 'Fuuma Kotaro', 'Reppu Zan, En Ryu Ha (Chao/Ar) e Furin Kazan', 'golpe_especial', 'Reppu Zan: ↓↘→ + P | En Ryu Ha (Chao/Ar): →↓↘ + P | Furin Kazan: ↓↙← + K | Pulo Duplo: ↑ no ar', 'No chao / No ar', 'Ninja de chamas capaz de usar seu dragon punch inclusive no ar.'),
    (1892, 1, 'Kim Dragon', 'Dragon Kick, Hundred Blows e Leaping Foot Slice', 'golpe_especial', 'Dragon Kick: ↓↘→ + K | Hundred Blows: tocar P rapido | Leaping Foot Slice: P + K | Triangle Jump na parede', 'No chao / Parede', 'Velocidade extrema com socos multiplos e chutes flamejantes.'),
    (1892, 1, 'Janne D''Arc', 'Aura Bird, Flash Sword e Sliding', 'golpe_especial', 'Aura Bird: ↓↘→ + P | Flash Sword: ←(2s), → + P | Slide: ↓↘→ + K | Air Down Sword: ↓ + P no ar', 'No chao / No ar', 'Combina controle de tela com Aura Bird e rasteira rapida.'),
    (1892, 1, 'J. Carn', 'Mongolian Tiger Flash e Mongolian Dynamite', 'golpe_especial', 'Tiger Flash: ←(2s), → + P | Dynamite: ↓(2s), ↑ + P | Air Hand Dive: ↓ + P no ar', 'Carregamento de 2 segundos', 'Forca bruta mongol com ombrada incendiaria e antiaereo vertical.'),
    (1892, 1, 'Muscle Power', 'Muscle Bomber, Tornado Breaker, Giant Swing e Drop Kick', 'golpe_especial', 'Muscle Bomber: ↓↘→ + P | Tornado Breaker: 360° + P | Giant Swing: 360° + K | Super Drop Kick: ←(2s), → + K', 'Curta e media distancia', 'Dois arremessos 360 devastadores alem do lariat pesado.'),
    (1892, 1, 'Brocken', 'Rocket Punch, German Missile, Spark Thunder e Hurricane Arm', 'golpe_especial', 'Rocket Punch: ↓↘→ + P | German Missile: ↓↘→ + K | Spark Thunder: tocar P rapido | Hurricane Arm: →↓↘ + P', 'No chao', 'Ganha gancho antiaereo Hurricane Arm alem do missil e braco extensivel.'),
    (1892, 1, 'Rasputin', 'Fireball (Chao/Ar), Thunder Ball, Cossack Dance e Axle Spin', 'golpe_especial', 'Fireball (Chao/Ar): ↓↘→ + P | Thunder Ball: ↓↙← + P | Cossack Dance: ↓↘→ + K | Axle Spin: ←(2s), → + K', 'No chao / No ar', 'Projeteis aereos e chutes baixos giratorios de grande alcance.'),
    (1892, 1, 'Mudman', 'Mudman Attack, Mud Cutter e Mud Gyro', 'golpe_especial', 'Mudman Attack (Totem): ↓↘→ + P | Mud Cutter: ←(2s), → + P | Mud Gyro: ↓(2s), ↑ + P', 'No chao', 'Guerreiro tribal com projeteis de mascara e giros rapidos de lama.'),
    (1892, 1, 'Shura', 'Tiger Fang, Tiger Claw, Weightless Knee e Tiger Punch', 'golpe_especial', 'Tiger Fang: ↓↘→ + P | Tiger Claw: ←(2s), → + P | Weightless Knee: ↓↘→ + K | Tiger Punch: ↓(2s), ↑ + P', 'No chao', 'Campeao de Muay Thai com projetil baixo e joelhada voadora.'),
    (1892, 1, 'Erick', 'Impaling Horn, Arm Press e Viking Crush', 'golpe_especial', 'Impaling Horn (Raio/Chifre): ↓↘→ + P | Arm Press: ←(2s), → + P | Viking Crush (perto): ↓↘→ + K', 'No chao', 'Viking poderoso com projetil eletrico e agarrao esmagador.'),
    (1892, 1, 'Johnny Maximum', 'Mach Punch, Maximum Upper e Hurricane Kick', 'golpe_especial', 'Mach Punch: tocar P rapido | Maximum Upper: ↓↘→ + P | Hurricane Kick: ↓↘→ + K', 'No chao', 'Jogador de futebol americano com investidas blindadas e socos rapidos.'),
    (1892, 1, 'Captain Kidd', 'Shark Upper, Shark Kick e Hyper Heave-Ho', 'golpe_especial', 'Shark Upper (Tubarao): ↓↘→ + P | Shark Kick (Barco): ↓↘→ + K | Hyper Heave-Ho: arremesso especial de perto', 'No chao', 'Pirata com dois projeteis iconicos (tubarao de energia e navio pirata).'),
    (1892, 1, 'Ryoko Izumo', 'Hand of God, Crunch Kick e DD Shoulder Throw', 'golpe_especial', 'Hand of God: ↓↘→ + P | Crunch Kick: ↓↘→ + K | DD Shoulder Throw (perto): ↓↘→ + P | Triangle Jump na parede', 'No chao / Parede', 'Judoca extremamente veloz especialista em arremessos e contra-golpes.'),
    (1892, 1, 'Neo Geegus (Sub-Chefe Secreto)', 'Metamorfose Total e Ataques Liquidos', 'golpe_especial', 'Alterna instantaneamente entre golpes de todos os 14 lutadores + ataque liquido de perto', 'Codigo Titulo -> segurar Select + R na selecao', 'Versao aprimorada de Geegus liberavel por codigo na tela titulo.'),
    (1892, 1, 'Dio (Chefe Final Secreto)', 'Laminas Eletricas, Flash Dash e Teleporte', 'golpe_especial', 'Lamina de Energia: ↓↘→ + P | Investida Eletrica: ←(2s), → + P | Mergulho Aereo: ↓↘→ + K', 'Codigo Titulo -> segurar Select + L na selecao', 'Chefe final velocissimo com golpes cortantes e altissima prioridade.'),
    (1892, 1, 'Todos os Lutadores', 'Reflexao de Projeteis e Contra-Arremesso', 'tecnica_secreta', 'Rebater Projetil: apertar ← no exato impacto | Contra-Arremesso: apertar Arremesso + direcao no instante em que e agarrado', 'A qualquer momento da luta', 'Devolve magias diretamente contra o rival e inverte agarroes inimigos!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1892, 2, 'Jogar com os Chefes Dio e Neo Geegus', 'Tela de Titulo -> Tela de Selecao de Personagem', 'Controle 1', '1) Na Tela de Titulo: Select, A, ↑, R, ↑, Select | 2) Na Selecao: segurar Select + L (para Dio) ou Select + R (para Neo Geegus) ao confirmar', 'Som de sino confirma o codigo na tela titulo', 'Libera ambos os chefes finais (Dio e Neo Geegus) como lutadores jogaveis.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1892, 3, 'Detonado ate Neo Geegus e Dio', 1, '14 Lutadores -> Neo Geegus -> Dio', 'dificil', '1. No Death Match de World Heroes 2, a barra de vida funciona como cabo-de-guerra (quem empurra a barra ate o extremo vence!).\n2. Neo Geegus: Ele alterna rapidamente entre formas de outros lutadores; abuse da reflexao de projeteis quando ele copiar Hanzo ou Mudman.\n3. Chefe Final Dio: Extremamente veloz e agressivo. Defenda as investidas aereas e puna no pouso com golpes rapidos ou arremessos.', 'Dominar a reflexao de projeteis transforma lutas dificeis contra Captain Kidd, Mudman e Ryoko em vitorias tranquilas.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1892, 4, 'Tutorial de Reflexao de Magias e Cabo-de-Guerra no Death Match', 'intermediario', 'Mecanicas de World Heroes 2', 'World Heroes 2 foi pioneiro ao popularizar o "parry" de projeteis: em vez de segurar ← o tempo todo, aperte ← no exato frame do impacto para rebater a magia!\nNo modo Death Match, os danos nao zeram duas barras separadas — eles empurram uma unica barra central de equilibrio ate nocautear o adversario.', '← no instante do impacto (Rebater Projetil) | Arremesso no impacto (Contra-Arremesso)');
