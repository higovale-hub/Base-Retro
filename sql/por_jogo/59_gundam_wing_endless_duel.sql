-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Shin Kidou Senki Gundam Wing: Endless Duel
-- ID no Catalogo: 1291 | Sistema: Super Famicom | Regioes: JP
-- Tipo do Jogo: luta
-- Ano: 1996 | Desenvolvedora: Natsume
-- Arquivo: sql/por_jogo/59_gundam_wing_endless_duel.sql
-- Conteudos: 11 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1291, 'gundam-wing-endless-duel', 'Shin Kidou Senki Gundam Wing: Endless Duel', NULL, 'luta', 'Super Famicom', 'JP', 'Oficial Retail', 1996, '1996-03-29', NULL, NULL, 'Natsume', 'Bandai', 2, 'Um dos jogos de luta mais aclamados tecnicamente no Super Famicom (criado pela Natsume com a mesma engine de Power Rangers Fighting Edition), com dash aereo e Gundam Epyon secreto.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1291, 1, 'Wing Gundam (Heero)', 'Buster Rifle, Rising Saber, Surprise Crash e Mega Specials', 'combo_tecnica', 'Buster Rifle (Chao/Ar): ↓↘→ + Ataque | Rising Saber (Chao/Ar): →↓↘ + Ataque | Surprise Crash: ↓↙← + Ataque | MEGA Hyper Buster Rifle: ↓↘→↓↘→ + Ataque | MEGA Bird Mode: ↓↙←↓↙← + Ataque', 'Botoes fortes gastam 100 Energia; Mega gasta 200', 'Mobile Suit equilibrado com Buster Rifle aereo e modo passaro.'),
    (1291, 1, 'Gundam Deathscythe (Duo)', 'Buster Shield, Cyclone Deathscythe e Death Hurricane', 'combo_tecnica', 'Buster Shield (Forte teleporta no acerto!): ↓↘→ + Ataque | Cyclone Deathscythe (Chao/Ar): →↓↘ + Ataque | MEGA Death Hurricane: ↓↙←↓↙← + Ataque', 'Mega Special requer 200 Energia', 'Foice energetica de enorme alcance e teleporte ofensivo no escudo.'),
    (1291, 1, 'Gundam Heavyarms (Trowa)', 'Hyper Gatling, Homing Missile, Strike Fire e Full Fire', 'combo_tecnica', 'Hyper Gatling (Chao/Ar): ↓↘→ + Ataque | Homing Missile (Chao/Ar): →↓↘ + Ataque | Strike Fire (Agarrao): ↓↙← + Ataque | MEGA Full Fire: ↓↘→↓↘→ + Ataque', 'Mega Special requer 200 Energia', 'Poder de fogo absoluto cobrindo a tela com metralhadoras e misseis guiados.'),
    (1291, 1, 'Gundam Sandrock (Quatre)', 'Heat Slicer, Powered Buster, Rushing Tornado e Maganac Raid', 'combo_tecnica', 'Heat Slicer (Anula projeteis, Chao/Ar): ↓↘→ + Ataque | Powered Buster (Agarrao): →↓↘ + Ataque | Rushing Tornado (Blindado): ↓↙← + Ataque | MEGA Maganac Huge Raid: ↓↘→↓↘→ + Ataque', 'Mega Special requer 200 Energia', 'Laminas Shotel que destroem tiros e investida blindada de curta distancia.'),
    (1291, 1, 'Gundam Shenlong (Wufei)', 'Dragon Fang, Hundred Glaive e Dragon Fang Fire', 'combo_tecnica', 'Dragon Fang (Chao/Ar): ↓↘→ + Ataque | Hundred Glaive (Estocadas): →↓↘ + Ataque | MEGA Dragon Fang Fire: ↓↘→↓↘→ + Ataque', 'Mega Special requer 200 Energia', 'Braco de dragao extensivel e estocadas rapidissimas de lanca.'),
    (1291, 1, 'Tallgeese (Zechs)', 'Dober Gun, Boost Crash, Lethal Hunting e Mobile Suit Slasher', 'combo_tecnica', 'Dober Gun (Chao/Ar): ↓↘→ + Ataque | Boost Crash (Ombrada): →↓↘ + Ataque | Lethal Hunting (Agarrao): ↓↙← + Ataque | MEGA Mobile Suit Slasher: ↓↘→↓↘→ + Ataque', 'Mega Special requer 200 Energia', 'Velocidade extrema com propulsores e disparo de longo alcance.'),
    (1291, 1, 'Vayeate (Lady Une)', 'Beam Cannon, Smash Knee e Mega Beam Blast', 'combo_tecnica', 'Beam Cannon (Chao/Ar, limpa tiros): ↓↘→ + Ataque | Smash Knee (Baixo rapido): →↓↘ + Ataque | MEGA Mega Beam Blast: ↓↘→↓↘→ + Ataque', 'Mega Special requer 200 Energia', 'Canhao de feixe pesado capaz de anular projeteis comuns.'),
    (1291, 1, 'Mercurius (Noin)', 'Defensor Shield, Defensor Attack, Shield Crash e Planet Thunder', 'combo_tecnica', 'Defensor Shield (Barreira): ↓↙← + Ataque | Defensor Attack (com barreira ativa): ↓↘→ + Ataque | Shield Crash: →↓↘ + Ataque | MEGA Planet Thunder: ↓↘→↓↘→ + Ataque', 'Barreira consome energia continua', 'Escudo Planet Defensor que bloqueia projeteis e ataques fisicos, lancando discos guiados.'),
    (1291, 1, 'Wing Gundam Zero (Heero)', 'Twin Buster Rifle, Rising Smasher, Hyper Twin Rifle e Bird Mode', 'combo_tecnica', 'Twin Buster Rifle (Reto/Ar): ↓↘→ + Ataque | Twin Buster (Diagonal Cima): ↓↙← + Ataque | Rising Smasher: →↓↘ + Ataque | MEGA Hyper Twin Rifle: ↓↘→↓↘→ + Ataque | MEGA Bird Mode: ↓↙←↓↙← + Ataque', 'Mega Special requer 200 Energia', 'Versao suprema do Wing Gundam com feixes duplos em varios angulos.'),
    (1291, 1, 'Gundam Epyon (Chefe Secreto)', 'Torpedo Rush, Rising Wing, Thruster Knee, Beam Sword e Energy Bomber', 'combo_tecnica', 'Torpedo Rush (Invencivel e direcionavel!): ↓↘→ + Ataque | Rising Wing: →↓↘ + Ataque | Thruster Knee: ↓↙← + Ataque | MEGA Beam Sword (Indefensavel!): ↓↙←↓↙← + Ataque | MEGA Energy Bomber: ↓↘→↓↘→ + Ataque', 'Apos codigo Lx4, Rx4, (L,R)x4 sobre Tallgeese', 'Chefe lendario com espada indefensavel, avanco invencivel e combos aereos absurdos.'),
    (1291, 1, 'Todos os Mobile Suits', 'Boosters, Air Dash, Double Jump e Defesa Aerea', 'habilidade', 'Air Dash: →→ ou ←← no ar | Defesa Aerea: ← no ar | Botoes Fortes: versao EX (100 Energia)', 'A qualquer momento', 'Movimentacao aerea impecavel que faz de Endless Duel um dos melhores jogos de luta do SNES.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1291, 2, 'Desbloquear e Jogar com Gundam Epyon', 'Trial Mode ou VS Mode -> Tela de Selecao de Mobile Suit', 'Controle 1', 'Destacar Tallgeese e pressionar: L, L, L, L, R, R, R, R, L, R, L, R, L, R, L, R', 'Gundam Epyon aparece e fica selecionavel', 'Libera o chefe final Gundam Epyon para controle direto em Trial e VS Mode.'),
    (1291, 2, 'Cor Alternativa Azul do Gundam Epyon', 'Antes da Tela de Selecao carregar', 'Controle 1', 'Segurar Start antes de carregar a selecao de personagens e manter segurado ate concluir o codigo do Epyon', 'Epyon surge com paleta azul especial', 'Ativa a coloracao secreta azul para Gundam Epyon.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1291, 3, 'Detonado do Modo Historia ate o Chefe Final Gundam Epyon', 1, '9 Mobile Suits -> Tallgeese -> Gundam Epyon', 'dificil', '1. Aprenda a cancelar golpes normais de arma em especiais e use os propulsores aereos para atravessar as saraivadas de Heavyarms e Mercurius.\n2. Contra Tallgeese, bloqueie o avanco com lanca e contra-ataque imediatamente no chao.\n3. Chefe Final Epyon: Ele nao usa projeteis de longo alcance, mas possui prioridade absurda de perto e com o Heat Rod. Controle o espaco com projeteis (Wing/Heavyarms) ou puna o pouso do modo Mobile Armor.', 'Epyon e famoso na cena competitiva de SNES por sua mobilidade extrema e combos infinitos se bem dominado.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1291, 4, 'Tutorial de Sistema de 4 Botoes, Propulsores e Defesa Aerea', 'intermediario', 'Mecanicas Endless Duel', 'Endless Duel usa 4 botoes de ataque (Soco/Chute Fraco e Forte + Arma Fraca e Forte) alem de Defesa Aerea.\nPratique o Air Dash (dois toques para frente/tras no ar) para estender combos apos lancar o inimigo ao alto e use a barra de Super defensivamente quando estiver encurralado no canto.', 'Defesa no ar (← no ar) | Air Dash (→→ ou ←← no ar) | Barra cheia -> Mega Special');
