-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Tuff E Nuff
-- ID no Catalogo: 1790 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Jaleco
-- Arquivo: sql/por_jogo/84_tuff_e_nuff.sql
-- Conteudos: 10 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1790, 'tuff-e-nuff', 'Tuff E Nuff', 'Dead Dance (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-03-26', '1993-09', '1993', 'Jaleco', 'Jaleco', 2, 'Conhecido como Dead Dance no Japao, apresenta lutadores pos-apocalipticos que evoluem o nivel dos seus poderes especiais conforme vencem lutas na torre.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1790, 1, 'Syoh', 'Seiraiken, Soukouha e Ryugekiha', 'golpe_especial', 'Seiraiken (Projetil): ↓↘→ + P | Soukouha (Antiaereo): →↓↘ + P | Ryugekiha (Chute Giratorio): →↓↘ + K', 'Evolui de nivel no modo Historia', 'Protagonista equilibrado cujos especiais crescem em tamanho e dano ao longo da torre.'),
    (1790, 1, 'Zazi', 'Ball of Energy, Lightning Break e Blue Thunder Punch', 'golpe_especial', 'Ball of Energy: ↓↘→ + P | Lightning Break: →↓↘ + P | Blue Thunder Punch: →↓↘ + K', 'Evolui de nivel no modo Historia', 'Lutador agil com golpes eletricos velozes e projetil rapido.'),
    (1790, 1, 'Kotono', 'Kuki Double Edge, Mist Slash e Special Kick', 'golpe_especial', 'Kuki Double Edge: ←(2s), → + P | Mist Slash: ↓↘→ + P | Special Kick: ↓(2s), ↑ + K', 'Evolui de nivel no modo Historia', 'Guerreira ninja com ataques cortantes de alta velocidade e excelente alcance.'),
    (1790, 1, 'Vortz', 'Climb Axes, Muscle Bomber e Lightning Tackle', 'golpe_especial', 'Climb Axes: ↓(2s), ↑ + P | Muscle Bomber (perto): 360° + P | Lightning Tackle: ←(2s), → + P/K', 'Evolui de nivel no modo Historia', 'Lutador pesado de forca bruta com investidas blindadas e agarrao devastador.'),
    (1790, 1, 'Rei (Chefe)', 'Flame Emperor, Thunder Punch, Snake Punch e Water Dragon', 'golpe_especial', 'Flame Emperor: ↓↘→ + P | Thunder Punch: →↓↘ + P | Snake Punch: ←↙↓↘→ + P | Water Dragon: ←(2s), → + K', 'Chefe / Jogavel no VS via codigo', 'Mestre de artes marciais com repertorio elementar completo de fogo e agua.'),
    (1790, 1, 'Gajet (Chefe)', 'Brutal Axes e Frankensteiner', 'golpe_especial', 'Brutal Axes: ←(2s), → + P | Frankensteiner (perto): →↓↘ + K', 'Chefe / Jogavel no VS via codigo', 'Lutador acrobatico perigoso com agarrao aereo Frankensteiner.'),
    (1790, 1, 'Sirou (Chefe)', 'Tornado Slash e Boost Slash', 'golpe_especial', 'Tornado Slash: ↓↘→ + P | Boost Slash: ←(2s), → + P | Golpe Giratorio: →↓↘ + K', 'Chefe / Jogavel no VS via codigo', 'Guerreiro veloz de golpes cortantes e pressao constante.'),
    (1790, 1, 'Beans (Chefe)', 'Crazy Knuckle e Dropkick Dash', 'golpe_especial', 'Crazy Knuckle: ←(2s), → + P | Dropkick Dash: ←(2s), → + K', 'Chefe / Jogavel no VS via codigo', 'Gigante brutal especialista em investidas diretas de altissimo impacto.'),
    (1790, 1, 'Dolf (Chefe)', 'Bazooka Blast e Heavy Charge', 'golpe_especial', 'Bazooka Blast: ←(2s), → + P | Investida Pesada: ←(2s), → + K', 'Chefe / Jogavel no VS via codigo', 'Mercenario armado com bazuca de longo alcance que controla toda a tela.'),
    (1790, 1, 'Jade (Chefe Final)', 'Vertical Hunter e Axes Buster', 'golpe_especial', 'Vertical Hunter: ↓↘→ + P | Axes Buster: ←(2s), → + K (ou ↓(2s), ↑ + K)', 'Chefe Final / Jogavel no VS via codigo', 'Imperador da torre com golpes de enorme prioridade vertical e dano extremo.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1790, 2, 'Liberar Chefes no Modo VS (Codigo Game Genie / Versao JP)', 'Modo VS / Game Genie', 'Controle 1', 'Game Genie: DDAE-CDA5 (libera selecao dos 6 chefes no modo VS, incluindo Beans, Dolf e Jade)', 'Chefes surgem selecionaveis', 'Permite controlar os seis chefes da torre (Rei, Gajet, Sirou, Beans, Dolf e Jade) em batalhas Versus.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1790, 3, 'Detonado da Torre de Jade (Modo Historia)', 1, 'Andares 1 ao 6 -> Rei, Gajet, Sirou, Beans, Dolf e Jade', 'medio', '1. No modo Historia voce escolhe entre os 4 herois iniciais (Syoh, Vortz, Kotono ou Zazi). A cada chefe derrotado, seus golpes especiais ficam mais fortes!\n2. Beans e Dolf: Fique atento ao alcance da bazuca de Dolf e as investidas de carga de Beans; bloqueie e responda imediatamente com golpes rapidos.\n3. Jade (Chefe Final): Possui golpes com enorme prioridade vertical; evite pular de longe e controle o combate no chao com especiais ja evoluídos.', 'Se quiser aprender todos os movimentos com facilidade, Syoh possui comandos muito proximos ao padrao de Ryu/Ken.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1790, 4, 'Tutorial do Sistema de Evolucao de Golpes Especiais', 'iniciante', 'Progressao em Combate', 'Uma mecanica unica de Tuff E Nuff e que no modo Historia seus golpes especiais sobem de nivel conforme voce derrota os chefes da torre, ganhando mais acertos, dano e efeitos visuais maiores. Ja no modo Versus os lutadores entram com seu repertorio equilibrado.', 'Completar lutas no Story Mode -> Power-up automatico nos especiais');
