-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: World Heroes
-- ID no Catalogo: 1891 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: ADK / Sunsoft
-- Arquivo: sql/por_jogo/88_world_heroes.sql
-- Conteudos: 9 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1891, 'world-heroes', 'World Heroes', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-08-12', '1993-09', '1993', 'ADK / Sunsoft', 'Sunsoft', 2, 'Torneio historico com guerreiros de diferentes epocas (Hanzo, Fuuma, Rasputin, Jeanne, Brocken), modo Death Match com armadilhas e o chefe metamorfo Geegus.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1891, 1, 'Hanzo Hattori', 'Rekko Zan, Koh-Ryu Ha e Ninpo Korin Kazan', 'golpe_especial', 'Rekko Zan: ↓↘→ + P | Koh-Ryu Ha: →↓↘ + P | Ninpo Korin Kazan: ↓↙← + K | Pulo Duplo: ↑ no ar', 'No chao / No ar', 'Lamina eletrica, dragon punch ninja, chute giratorio e pulo duplo.'),
    (1891, 1, 'Fuuma Kotaro', 'Reppu Zan, En Ryu Ha e Ninpo Furin Kazan', 'golpe_especial', 'Reppu Zan: ↓↘→ + P | En Ryu Ha: →↓↘ + P | Ninpo Furin Kazan: ↓↙← + K | Pulo Duplo: ↑ no ar', 'No chao / No ar', 'Ninja rival de Hanzo com golpes de fogo mais fortes e velozes.'),
    (1891, 1, 'Kim Dragon', 'Dragon Kick e Hundred Blows', 'golpe_especial', 'Dragon Kick (Chute Flamejante): ↓↘→ + K | Hundred Blows: tocar P rapidamente | Pulo na parede', 'No chao', 'Homenagem a Bruce Lee com sequencia rapidissima de socos e chute voador de fogo.'),
    (1891, 1, 'Janne D''Arc', 'Aura Bird e Flash Sword', 'golpe_especial', 'Aura Bird (Projetil): ↓↘→ + P | Flash Sword (Corte Duplo): ←(2s), → + P | Espada Aerea: ↓ + P no ar', 'No chao / No ar', 'Guerreira com espada de longo alcance, projetil passaro e investida veloz.'),
    (1891, 1, 'J. Carn', 'Mongolian Tiger Flash e Mongolian Dynamite', 'golpe_especial', 'Mongolian Tiger Flash: ←(2s), → + P | Mongolian Dynamite: ↓(2s), ↑ + P | Air Hand Dive: ↓ + P no ar', 'Carregamento de 2 segundos', 'Conquistador mongol bruto com investida flamejante e cabecada antiaerea.'),
    (1891, 1, 'Muscle Power', 'Muscle Bomber, Tornado Breaker e Super Drop Kick', 'golpe_especial', 'Muscle Bomber: ↓↘→ + P | Tornado Breaker: 360° + P (perto) | Super Drop Kick: ←(2s), → + K', 'Curta e media distancia', 'Lutador de wrestling gigante com lariat esmagador e pilao giratorio.'),
    (1891, 1, 'Brocken', 'Rocket Punch, German Missile e Spark Thunder', 'golpe_especial', 'Rocket Punch: ↓↘→ + P | German Missile: ←(2s), → + K | Spark Thunder: tocar P rapido', 'No chao', 'Ciborgue militar com braco extensivel, missil humano e choques eletricos.'),
    (1891, 1, 'Rasputin', 'Fireball, Thunder Ball e Maos Gigantes', 'golpe_especial', 'Fireball: ↓↘→ + P (funciona no ar) | Thunder Ball: ↓↙← + P | Maos/Pes gigantes com ataques fortes', 'No chao / No ar', 'Controle de espaco com magias e membros gigantes de alcance enorme.'),
    (1891, 1, 'Geegus (Chefe Final)', 'Metamorfose Mimica e Liquid Wave', 'golpe_especial', 'Transforma-se em qualquer um dos 8 guerreiros copiando todos os seus golpes + Onda Liquida imparavel de perto', 'Chefe final / via PAR 7E0BC308', 'Metamorfo de metal liquido que alterna estilos no meio do combate.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1891, 2, 'Modo Death Match (Arenas com Armadilhas)', 'Menu Principal -> Selecao de Modo', 'Controle 1', 'Selecionar "Death Match" em vez de "Normal Game"', 'Cenarios ganham minas, espinhos, cordas eletricas e fogo', 'Altera radicalmente a estrategia das lutas, permitindo arremessar adversarios em armadilhas da arena.'),
    (1891, 2, 'Controle do Chefe Geegus (Codigo PAR/Emulador)', 'Modo 1P/VS com dispositivo PAR/Emulador', 'Controle 1', 'Pro Action Replay: 7E0BC308 (P1 controla Geegus)', 'P1 inicia a luta como Geegus', 'Permite controlar o chefe metamorfo Geegus, capaz de copiar a forma e golpes de outros guerreiros.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1891, 3, 'Detonado do Modo Normal e Chefe Geegus', 1, '8 Guerreiros Historicos -> Geegus', 'medio', '1. Controle de forca pelo tempo de pressao: segurar o botao de ataque por uma fracao de segundo aplica golpes fortes; toques rapidos aplicam golpes fracos.\n2. Contra Janne e Rasputin, feche distancia apos bloquear projeteis.\n3. Chefe Geegus: Ele assume formas dos outros lutadores em sequencia e usa uma onda liquida imparavel de perto. Puna sempre na transicao de forma dele.', 'No Death Match, personagens com bons agarroes (como Muscle Power e Hanzo) vencem rapidamente jogando o rival nas minas ou cordas eletrificadas.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1891, 4, 'Tutorial dos Botoes Sensitivos a Pressao (Curto vs Longo)', 'iniciante', 'Controles ADK', 'O arcade original de World Heroes usava apenas 3 botoes (Soco, Chute e Arremesso) onde a duracao do toque decidia entre golpe fraco ou forte. No SNES, voce tambem pode mapear botoes dedicados nas opcoes para facilitar combos e especiais sem depender do tempo de pressao.', 'Menu Options -> Configurar botoes dedicados para Fraco e Forte');
