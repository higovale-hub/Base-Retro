-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: WeaponLord
-- ID no Catalogo: 1854 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Visual Concepts
-- Arquivo: sql/por_jogo/87_weaponlord.sql
-- Conteudos: 8 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1854, 'weaponlord', 'WeaponLord', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1995, NULL, '1995-09', '1995', 'Visual Concepts', 'Namco', 2, 'Cultuado jogo de luta tecnico com armas barbaras da Namco/Visual Concepts, celebre pelo sistema de Thrust Blocking (parry), quebra de armas, Death Moves (Fatalities) e suporte a XBAND.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1854, 1, 'Korr (O Barbaro)', 'Tarok Strike, 360 Flame Strike, Gut Slash e Death Moves', 'fatality', 'Tarok Strike: segurar ForeThrust/ForeStrike, fazer ↙↓↘→ e soltar | 360 Flame Strike (deflete golpes) | Gut Slash (Double-Over stun) | DEATH MOVES: Twin Blade (Decapitation) / 360 Flame (Body Pulp)', 'Finalizar o ultimo golpe como Death Move', 'Barbaro pesado com golpes flamejantes e cortes decapitadores em tempo real.'),
    (1854, 1, 'Bane (O Lobo Solitario)', 'Head Rocker, Cursed Kick, Cursed Slam e Death Moves', 'fatality', 'Head Rocker e Cursed Kick (extensores de combo) | High Power Slash | DEATH MOVES: High Power Slash / Fleshless Decap (Decapitation) | Cursed Slam (Body Pulp) | Warp Tear (Exploding Head)', 'Finalizar o ultimo golpe como Death Move', 'Lutador feroz de curta distancia com saltos e finalizacoes brutais.'),
    (1854, 1, 'Divada (Senhora da Morte)', 'Orb of Souls, Ground Blast, Firestorm e Death Moves', 'fatality', 'Orb of Souls (projetil cancelavel) | Ground Blast (controle de espaco) | DEATH MOVES: Power Flip (Decapitation) | Guillotine (Exploding Head) | Ground Blast (Body Pulp) | Firestorm (Frenzy Death)', 'Finalizar o ultimo golpe como Death Move', 'Feiticeira letal que domina longa distancia e possui 4 Death Moves distintos.'),
    (1854, 1, 'Talazia (Ave de Rapina)', 'Ataques Aereos, Berserker, Twin Blade e Death Moves', 'fatality', 'Assaltos aereos velozes e chutes acrobaticos | DEATH MOVES: Twin Blade Decap (Decapitation) | Cursed Slam (Body Pulp) | Berserker / Skull Crusher (Frenzy / Exploding Head)', 'Finalizar o ultimo golpe como Death Move', 'Guerreira agil especialista em pressao aerea e combos rapidos.'),
    (1854, 1, 'Zorn (O Profanador)', 'Hellfire, Hell Grinder, 2 Catchers, 2 Weapon Breaks e Death Moves', 'fatality', 'Hellfire | Hell Grinder: segurar ← (1s), → + BackThrust/BackStrike | Unico com 2 Catchers e 2 Weapon Breaks | DEATH MOVES: Backslash Slash (Decapitation) | Leg Breaker / Hell Grinder (Body Pulp) | Soul Orbit (Exploding Head)', 'Finalizar o ultimo golpe como Death Move', 'Especialista em travar e estilhacar a arma do inimigo durante o duelo.'),
    (1854, 1, 'Jen-Tai (Rainha da Guerra)', 'Down Strike, Aura Strike, Backhand Blast, Shield Spike e Death Moves', 'fatality', 'Down Strike (Decap chao): segurar B2/B3, ↑↑↓ soltar | Aura Strike: ←↓↙← + B2/B3 | Backhand Blast (Explode Head): segurar B2/B3, ←↖→ soltar | Shield Spike (Disembowel): ←→ + F2/F3 | Leg Breaker (Pulp): ↓↘→ + F2/F3 | Back Blade (Decap): segurar F2/F3, ←↙↓↘→ soltar', 'Maior alcance de arma do jogo', 'Longo alcance absurdo e Death Moves ligados diretamente a seus especiais principais.'),
    (1854, 1, 'Zarak (DemonLord — Chefe Final)', 'Lamina Demoniaca, Warp-Tear e Inferno Death Moves', 'fatality', 'Codigo Options para liberar Zarak: AYA YBB BYA AAY YBY AAA | Magias demoniacas e cortes de tela inteira | DEATH MOVES: Warp-Tear / Demon Slash (Fleshless Decap) | Inferno (Body Pulp / Desintegracao)', 'Chefe final / Jogavel via codigo', 'Imperador demoniaco com prioridade extrema e magia Inferno desintegradora.'),
    (1854, 1, 'Todos os Guerreiros', 'Thrust Blocking (Parry) e Weapon Breaking', 'tecnica_secreta', 'Thrust Blocking: executar estocada (Thrust) ou defesa ativa no exato instante do impacto | Weapon Break: aplicar golpe pesado de quebra apos choques de armas', 'Contra ataques armados', 'Desvia o ataque rival causando faiscas, abre contra-ataque garantido e permite estilhacar a arma inimiga!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1854, 2, 'Liberar o Chefe Final Zarak', 'Menu Options', 'Controle 1', 'Inserir a sequencia de botoes: A, Y, A, Y, B, B, B, Y, A, A, A, Y, Y, B, Y, A, A, A', 'Zarak fica selecionavel', 'Libera o DemonLord Zarak como guerreiro jogavel no SNES.'),
    (1854, 2, 'Sistema de Passwords de Campanha', 'Menu Principal -> Options / Password', 'Controle 1', 'Inserir passwords obtidos ao avancar na campanha para saltar direto a lutas finais contra Zarak', 'Carrega progresso diretamente na etapa', 'Permite retomar campanhas dificeis sem recomecar do zero.'),
    (1854, 2, 'Codigos de Treino (Game Genie)', 'SNES / Emulador', 'Controle 1', 'C21A-7BCB (Ambos os lutadores invenciveis - ideal para treinar combos) | C204-56C5 (Tempo infinito)', 'Partida sem dano ou sem cronometro', 'Excelente para praticar o timing rigoroso de Thrust Blocking e Death Moves.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1854, 3, 'Detonado da Jornada Barbara ate o Imperador Zarak', 1, '6 Guerreiros (Korr, Jen-Tai, Bane, Divada, Talazia, Zorn) -> Zarak', 'dificil', '1. WeaponLord exige dominio defensivo: segurar para tras defende normalmente, mas o Thrust Blocking no tempo certo vence lutas contra a CPU de nivel alto.\n2. Muitos golpes exigem segurar o botao de ataque (ex: Y ou X) por um instante e soltar com o direcional ("release moves").\n3. Chefe Final Zarak: Possui enorme alcance com sua lamina demoniaca. Espere seus golpes mais lentos, desvie com parry e aplique combos curtos mantendo pressao.', 'A versao de SNES de WeaponLord e amplamente reconhecida por ter introduzido ideias de parry anos antes de Street Fighter III.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1854, 4, 'Tutorial de Controles Fore-Hand / Back-Hand e Soltura de Botoes', 'avancado', 'Sistema Tecnico WeaponLord', 'WeaponLord usa 6 ataques divididos em 3 golpes frontais (Fore-Slash, Fore-Thrust, Fore-Strike) e 3 reversos (Back-Slash, Back-Thrust, Back-Strike) mapeados nos 6 botoes do SNES.\nA grande chave para executar especiais e entender os "Negative Edge / Release Moves": segure o botao de ataque, faca o movimento no D-Pad e SOLTE o botao no final do arco.', '6 botoes (Y/X/L/B/A/R) divididos em Fore e Back | Segurar e soltar botao para especiais');
