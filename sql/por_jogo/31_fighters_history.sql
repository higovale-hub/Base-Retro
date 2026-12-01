-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Fighter's History
-- ID no Catalogo: 427 | Sistema: SNES / Super Famicom | Regioes: JP, NA
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Data East
-- Arquivo: sql/por_jogo/31_fighters_history.sql
-- Conteudos: 11 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (427, 'fighters-history', 'Fighter''s History', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA', 'Oficial Retail', 1994, '1994-05-27', '1994-08', NULL, 'Data East', 'Data East', 2, 'Classico arcade da Data East no SNES com sistema unico de "Weak Point" (ponto fraco destrutivel que atordoa o rival) e os chefes Clown e Karnov.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (427, 1, 'Ray McDougal', 'Big Tornado, Wheel Kick e Dynamite Tackle', 'golpe_especial', 'Big Tornado: ↓↘→ + P | Wheel Kick: ↓↙← + K | Dynamite Tackle: ←(2s), → + P (ou →→ + P)', 'Ponto Fraco: Colete no peito', 'Detetive equilibrado com projetil eletrico, chute giratorio e investida de raio.'),
    (427, 1, 'Jean Pierre', 'Bal Rose, Needle Shower, Sliding Kick e Flic Flac', 'golpe_especial', 'Bal Rose: ↓↘→ + P | Needle Shower: ←(2s), → + P | Sliding Kick: ←(2s), → + K | Flic Flac: ↓(2s), ↑ + K', 'Ponto Fraco: Tiara na cabeca', 'Ginasta frances rapidissimo com ataques multi-hit e mobilidade acrobatica.'),
    (427, 1, 'Ryoko Kano', 'Zenten Ukemi, Chou Yama Arashi e Shinkuu Ippon Seoi', 'golpe_especial', 'Zenten Ukemi (Rolamento): ↓↘→ + K | Chou Yama Arashi (perto): →↘↓↙← + P | Shinkuu Ippon Seoi: ↓↘→ + P', 'Ponto Fraco: Faixa na cabeca', 'Judoca agil especialista em arremessos de altissimo dano.'),
    (427, 1, 'Matlok Jade', 'Spinning Wave, Road Hurricane, Overhead Kick e Head Press', 'golpe_especial', 'Spinning Wave: ←(2s), → + P | Road Hurricane: ↓(2s), ↑ + K | Overhead Kick: ←(2s), → + K | Air Head Press: ↓ + K no ar', 'Ponto Fraco: Fones de ouvido', 'Roqueiro punk estilo Guile com onda sonora e chute antiaereo cortante.'),
    (427, 1, 'Samchay Tomyamgun', 'Matron Jusalop, Ti Kau Koun e Pap So Cau', 'golpe_especial', 'Matron Jusalop (Joelhada): ↓↘→ + P | Ti Kau Koun (Antiaereo): →↓↘ + K | Pap So Cau: chutes duplos rapidos', 'Ponto Fraco: Faixa nos bracos/cabeca', 'Lutador de Muay Thai com cotoveladas e joelhadas de grande prioridade.'),
    (427, 1, 'Lee Diendo', 'Zesshouhohou, Senkyuutai e Mouko Kouhazan', 'golpe_especial', 'Zesshouhohou (Ombro): ↓↘→ + P -> →→ + P | Senkyuutai (Rasteira): ↓↘→ + K | Mouko Kouhazan: ↓↙← + P', 'Ponto Fraco: Ombros / Colete', 'Mestre de Bajiquan com combos rapidos de curta distancia e rasteira longa.'),
    (427, 1, 'Makoto Mizoguchi', 'Tiger Bazooka, Koryuusai e Kuuchuu Renzoku Keri', 'golpe_especial', 'Tiger Bazooka ("Chesto!"): ↓↘→ + P | Koryuusai: →↓↘ + P | Kuuchuu Renzoku Keri: ↓↘→ + K (apertar K ate 5x no ar!)', 'Ponto Fraco: Faixa na testa', 'Carateca mais carismatico da serie com chutes multiplos no ar e Tiger Bazooka.'),
    (427, 1, 'Marstorius', 'Spinning Piledriver, Double Arm Suplex e Body Press', 'golpe_especial', 'Spinning Piledriver: 360° + P (perto) | Double Arm Suplex: ←↙↓↘→ + P | Air Body Press: ↓ + P no ar', 'Ponto Fraco: Joelheira/Cinturao', 'Lutador greco-romano colossal com agarroes devastadores.'),
    (427, 1, 'Liu Feilin', 'Tourouzan (Chao/Ar), Hakkaku Souhiken e Hishoukyaku', 'golpe_especial', 'Tourouzan (Chao/Ar): ↓↘→ + P | Hakkaku Souhiken: ↓↙← + P | Hishoukyaku: ↓↘→ + K', 'Ponto Fraco: Ornamento na cabeca', 'Estrela da opera chinesa com cortes aereos e chutes acrobaticos.'),
    (427, 1, 'Clown (Sub-Chefe)', 'Pick-A-Card, Head Stamp, Spin Attack e Spin Drop', 'golpe_especial', 'Pick-A-Card: ←(2s), → + P | Head Stamp: ↙(2s), ↗ + P | Spin Attack: ↙(2s), → + K | Spin Drop: ↙(2s), ↑ + K', 'Ponto Fraco: Mascara (apos liberar chefes)', 'Arremessa cartas em trajetorias enganosas e gira pela arena inteira.'),
    (427, 1, 'Karnov (Chefe Final)', 'Fire Ball, Fire Breath, Super 100 Kick e Balloon Attack', 'golpe_especial', 'Fire Ball: ↓↘→ + P | Fire Breath: P + P (ou agachado K + K) | Super 100 Kick: ←(2s), → + K | Balloon Float: inflar no ar', 'Ponto Fraco: Colar no pescoco (apos liberar chefes)', 'Mascote da Data East com bolas de fogo, baforada continua e flutuacao aerea.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (427, 2, 'Jogar com os Chefes Clown e Karnov', 'Tela de Titulo', 'Controle 1', '→, →, ↑, ↑, L, R (em algumas revisoes regionais usa-se PAR: 7E0A0009 Clown / 7E0A002A Karnov)', 'Som de confirmacao liberando chefes', 'Desbloqueia Clown e o chefe final Karnov para jogar no modo Versus.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (427, 3, 'Detonado do Torneio: Explorando o Ponto Fraco ate Karnov', 1, '9 Lutadores -> Clown -> Karnov', 'medio', '1. Todo personagem possui um acessorio piscante (faixa de cabeca, colete, mascara, tiara) que e seu Weak Point.\n2. Foque golpes medios/fortes na altura do ponto fraco do oponente: ao quebra-lo, o rival fica tonto imediatamente, garantindo um combo gratis!\n3. Karnov (Chefe Final): O ponto fraco dele e o colar no pescoco. Pule suas bolas de fogo baixas e mire golpes altos para quebrar o colar e encaixar combos.', 'Cuidado com seu proprio ponto fraco: quando ele comecar a piscar rapidamente, proteja aquela altura (em pe ou agachado) para nao ser atordoado.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (427, 4, 'Tutorial do Sistema de Weak Point (Ponto Fraco)', 'iniciante', 'Mecanica Exclusiva', 'Cada lutador em Fighter''s History tem uma peca de vestuario que brilha ao ser atingida. Apos cerca de 3 a 5 acertos diretos nessa regiao, o acessorio voa longe e o lutador cai em estado de Dizzy (atordoado) instantaneamente, abrindo espaco para o golpe mais forte do seu arsenal.', 'Mirar golpes na altura do acessorio brilhante do adversario');
