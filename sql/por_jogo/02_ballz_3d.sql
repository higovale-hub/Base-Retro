-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Ballz 3D: Fighting at Its Finest
-- ID no Catalogo: 85 | Sistema: SNES / Super Famicom | Regioes: JP, NA
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: PF.Magic
-- Arquivo: sql/por_jogo/02_ballz_3d.sql
-- Conteudos: 10 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (85, 'ballz-3d', 'Ballz 3D: Fighting at Its Finest', '3 Jigen Kakuto: Ballz (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA', 'Oficial Retail', 1994, '1995-04-28', '1994-11-18', NULL, 'PF.Magic', 'Accolade', 2, 'Jogo de luta pseudo-3D estrelado por 8 lutadores + 5 chefes construidos inteiramente por esferas (bolas), usando o chip DSP-1 no SNES, repleto de codigos de texto e Morph Moves.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (85, 1, 'Boomer (O Palhaco)', 'Jack-in-the-Box, Telescoping Arms, Handstand e Self-Destruct', 'golpe_especial', 'Jack-in-the-Box: ↑ + P | Telescoping Arms: ↓ + P + K | Power Kick: ↓→ + K | Handstand: ←← + K ou →→ + K | Self-Destruct: →↓←↑ + P', 'P = Y/L, K = B/R, J = X/A', 'Palhaco com bracos telescópicos e ataque explosivo kamikaze.'),
    (85, 1, 'Bruiser (O Fisiculturista)', 'Duck Uppercut, Buckle Heave, Buckle Toss, Buckle Kick e Sweep', 'golpe_especial', 'Duck Uppercut: ↓ + K + J | Buckle Heave: ↓↑ + P | Buckle Toss: ←→ + P | Buckle Kick: ←→ + K | Sweep (perto): ↓ + P + K', 'Forte em curta distancia', 'Fisiculturista musculoso com arremessos e ganchos pesados.'),
    (85, 1, 'Crusher (O Rinoceronte)', 'Horn Goring, Heavy Ground Slam e Rhinoceros Charge', 'golpe_especial', 'Horn Goring: →→ + P | Heavy Ground Slam: Pulo -> ↓ + K | Rhinoceros Charge: segurar → e soltar P/K', 'Peso-pesado blindado', 'Rinoceronte de esferas focado em investidas frontais de grande massa.'),
    (85, 1, 'Divine (A Bailarina)', 'Spinning Twirl, Leaping Pirouette e High Ballerina Kick', 'golpe_especial', 'Spinning Twirl: girar D-Pad / tocar → rapido + P | Leaping Pirouette: Pulo + → + K | High Ballerina Kick: ↑ + K', 'Agilidade elevada', 'Movimentos giratorios velozes e chutes altos acrobaticos.'),
    (85, 1, 'Kronk (O Homem das Cavernas)', 'Club Smash, Prehistoric Pounce e Headbutt Charge', 'golpe_especial', 'Club Smash: →→ + P | Prehistoric Pounce: Pulo + ↓ + K | Headbutt Charge: segurar ←, → + P', 'Dano alto por golpe', 'Homem pre-historico com esmagamentos de clava e cabecada.'),
    (85, 1, 'Tsunami (O Sumo)', 'Sumo Slam, Foot Stomp e Sumo Push', 'golpe_especial', 'Sumo Slam / Belly Flop: Pulo -> ↓ + P + K | Foot Stomp: ↓↓ + K | Sumo Push: →→ + P', 'Grande alcance de impacto', 'Lutador de sumo esferico com saltos sismicos esmagadores.'),
    (85, 1, 'Turbo (O Super-Heroi)', 'Torpedo Dash, Uppercut, Arm Wind-Up, Hovering e Spinning Piledriver', 'golpe_especial', 'Torpedo Dash: ←→ + J | Uppercut: →← + P | Arm Wind-Up: ←→ + P | Hovering: tocar J repetido no ar | Spinning Piledriver (perto): K + P + J', 'Pode planar no ar!', 'Heroi futurista capaz de flutuar no ar e aplicar pilao giratorio.'),
    (85, 1, 'Yoko (O Macaco)', 'Pole Swing, Backflip, Leg Swing e Stun Fart', 'golpe_especial', 'Pole/Tree Swing: →↑↑ | Backflip: ↑ + K | Leg Swing: ↓ + K | Stun Fart (Atordoa!): ←←←', 'Unico com golpe atordoador comico', 'Macaco super acrobatico com backflips e ataque gasoso atordoador.'),
    (85, 1, 'Chefes Ocultos (Guggler, Bounder, T-Wrecks, Lamprey e The Jester)', 'Arsenal dos 5 Chefes Liberaveis', 'golpe_especial', 'Digite o codigo "BALL CRAC ALL" em combate para liberar Guggler (avestruz), Bounder (canguru), T-Wrecks (dinossauro), Lamprey (enguia) e The Jester (chefe final)', 'Apos codigo BALL CRAC ALL', 'Libera todos os 5 chefes gigantes para controle direto.'),
    (85, 1, 'Todos os Lutadores', 'Controle Aereo, Taunt, Morph Move e "Begging" (Curar Vida)', 'tecnica_secreta', 'Taunt: P + K + J juntos | Begging (Recupera vida critica!): tocar ↓ rapido com vida piscando | Morph (Transformar em outro lutador!): →← + P + J', 'A qualquer momento da luta', 'Permite implorar de joelhos para recuperar vida e ate se transformar em outro personagem no meio do round!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (85, 2, 'Modo Hyper Speed', 'Tela de Titulo', 'Controle 1', 'Pressionar o botao A 9 vezes na tela de titulo', 'Velocidade do jogo aumenta', 'Acelera toda a acao das lutas 3D.'),
    (85, 2, 'Codigos Secretos em Combate (Chefes e Efeitos Visuais)', 'Durante a Luta (usando letras mapeadas nos botoes)', 'Controle 1', 'BALL CRAC ALL (Libera todos os chefes) | BALL LARD BALL (Bolas gigantes) | BALL RADAR LULU (Encolhe) | BALL BLUR BALL (Translucido) | BALL DRAB BALL (Preto e branco)', 'Efeito visual ou desbloqueio imediato', 'Libera todos os chefes para controle do jogador e ativa modos graficos hilarios.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (85, 3, 'Detonado da Arena 3D ate o Chefe Final The Jester', 1, '8 Lutadores -> Chefes (Guggler, Bounder, T-Wrecks, Lamprey) -> The Jester', 'medio', '1. A profundidade 3D permite circular em volta do adversario na arena. Use o pulo longo (segurando X/A) e direcione no ar para cair nas costas do inimigo.\n2. Quando sua vida ficar critica, tente recuar e tocar ↓ rapidamente (Begging) para recuperar um pouco de energia.\n3. Contra The Jester (chefe final), evite ataques frontais previsiveis e use arremessos e chutes giratorios.', 'O cartucho utiliza o coprocessador DSP-1 (o mesmo de Super Mario Kart) para calcular a perspectiva das esferas no SNES.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (85, 4, 'Tutorial de Movimentacao 3D e Pulo Controlavel', 'iniciante', 'Controles Ballz 3D', 'Segurar o botao de pulo (X ou A) faz seu lutador saltar mais alto, e o D-Pad permite ajustar a direcao no ar para pousar sobre ou atras do adversario.\nY/L aplicam socos e B/R aplicam chutes; combinacoes com o direcional acionam os golpes especiais de cada criatura.', 'Y/L (Soco) | B/R (Chute) | X/A (Pulo) | ↓ rapido com pouca vida (Begging)');
