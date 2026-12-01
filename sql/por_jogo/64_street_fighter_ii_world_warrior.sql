-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Street Fighter II: The World Warrior
-- ID no Catalogo: 1395 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1992 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/64_street_fighter_ii_world_warrior.sql
-- Conteudos: 8 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1395, 'street-fighter-ii-world-warrior', 'Street Fighter II: The World Warrior', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-06-10', '1992-07-15', '1992-10-05', 'Capcom', 'Capcom', 2, 'Primeiro port de Street Fighter II para o SNES, marco historico dos jogos de luta 1v1 com todos os 8 World Warriors classicos e os 4 chefes da Shadaloo.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1395, 1, 'Ryu', 'Hadouken, Shoryuken e Tatsumaki Senpukyaku', 'golpe_especial', 'Hadouken: ↓, ↘, → + Soco | Shoryuken: →, ↓, ↘ + Soco | Tatsumaki: ↓, ↙, ← + Chute', 'Personagem virado para a direita', 'Kit classico equilibrado de projetil, antiaereo e chute giratorio.'),
    (1395, 1, 'Ken', 'Hadouken, Shoryuken e Tatsumaki Senpukyaku', 'golpe_especial', 'Hadouken: ↓, ↘, → + Soco | Shoryuken: →, ↓, ↘ + Soco | Tatsumaki: ↓, ↙, ← + Chute', 'Personagem virado para a direita', 'Versao mais ofensiva com Shoryuken forte de maior alcance horizontal e arremessos rapidos.'),
    (1395, 1, 'Chun-Li', 'Hyakuretsukyaku e Spinning Bird Kick', 'golpe_especial', 'Lightning Kick: tocar Chute rapidamente | Spinning Bird Kick: segurar ↓ 2s, ↑ + Chute', 'No chao', 'Sequencia rapidissima de chutes continuos e giro invertido horizontal.'),
    (1395, 1, 'E. Honda', 'Hundred Hand Slap e Sumo Headbutt', 'golpe_especial', 'Hundred Hand Slap: tocar Soco rapidamente | Sumo Headbutt: segurar ← 2s, → + Soco', 'No chao', 'Tapas multiplos de altissimo dano e cabecada voadora que cruza a tela.'),
    (1395, 1, 'Blanka', 'Electric Thunder e Rolling Attack', 'golpe_especial', 'Electric Thunder: tocar Soco rapidamente | Rolling Attack: segurar ← 2s, → + Soco', 'No chao', 'Descarga eletrica defensiva de curto alcance e bola giratoria de ataque veloz.'),
    (1395, 1, 'Guile', 'Sonic Boom e Flash Kick', 'golpe_especial', 'Sonic Boom: segurar ← 2s, → + Soco | Flash Kick: segurar ↓ 2s, ↑ + Chute', 'Carregamento de 2 segundos', 'Projetil de recuperacao rapidissima e mortal invertido antiaereo.'),
    (1395, 1, 'Zangief', 'Double Lariat e Spinning Piledriver (360)', 'golpe_especial', 'Double Lariat: 3 Socos juntos | Spinning Piledriver: giro 360° no D-Pad + Soco (de perto)', 'No chao / curta distancia', 'Giro invencivel contra projeteis e agarrao giratorio devastador.'),
    (1395, 1, 'Dhalsim', 'Yoga Fire e Yoga Flame', 'golpe_especial', 'Yoga Fire: ↓, ↘, → + Soco | Yoga Flame: ←, ↙, ↓, ↘, → + Soco', 'No chao', 'Bola de fogo de controle de espaco e baforada multi-hit de media distancia.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1395, 2, 'Mesmo Personagem no Modo VS (Mirror Match)', 'Tela do Logo da Capcom (abertura)', 'Controle 1', '↓, R, ↑, L, Y, B (versao japonesa: ↓, R, ↑, L, Y, B, X, A)', 'Som de confirmacao caracteristico', 'Permite que ambos os jogadores escolham o mesmo lutador no modo Versus com paleta alternativa de cor.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1395, 3, 'Detonado Arcade: Os 8 World Warriors e os 4 Chefes da Shadaloo', 1, 'Modo 1P Arcade (ate M. Bison)', 'medio', '1. Nos 8 lutadores iniciais, explore o espacamento: puna voadoras da CPU com Shoryuken, Flash Kick ou rasteira forte.\n2. Balrog: Bloqueie agachado e puna o Dash Punch com agarrao ou rasteira.\n3. Vega: Espere o mergulho da grade e acerte-o no ar com soco/chute forte.\n4. Sagat: Salte sobre Tiger Shots baixos e bloqueie os altos; evite pular de perto.\n5. M. Bison: Defenda o Psycho Crusher e contra-ataque assim que ele tocar o chao.', 'Zerar o jogo no nivel maximo (7 estrelas) sem perder nenhum round exibe os creditos completos com a foto de grupo secreta dos lutadores.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1395, 4, 'Tutorial de Fundamentos de Street Fighter II: Footsies e Agarroes', 'iniciante', 'Fundamentos 1v1', 'Em Street Fighter II: The World Warrior, os golpes normais de longo alcance (como chute medio agachado de Ryu/Ken ou socos longos de Dhalsim) ditam o ritmo da luta.\nSempre que o oponente bloquear uma voadora profunda, voce pode aplicar um agarrao (← ou → + Soco Medio/Forte de perto) ou cancelar um golpe baixo em especial (2-in-1).', '← ou → + Soco Medio/Forte (Agarrao) | Segurar ← (Defesa Alta) | Segurar ↙ (Defesa Baixa)');
