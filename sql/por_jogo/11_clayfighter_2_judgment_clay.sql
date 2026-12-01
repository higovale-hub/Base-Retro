-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: ClayFighter 2: Judgment Clay
-- ID no Catalogo: 234 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Interplay
-- Arquivo: sql/por_jogo/11_clayfighter_2_judgment_clay.sql
-- Conteudos: 10 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (234, 'clayfighter-2-judgment-clay', 'ClayFighter 2: Judgment Clay', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1995, NULL, '1995-01', '1995-05-23', 'Interplay', 'Interplay', 2, 'Sequencia em massinha para SNES adicionando 8 personagens (incluindo Hoppy, Kangoo, Nana Man, Octohead e Goo Goo), 8 alter-egos secretos ocultos e velocidade 10 estrelas.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (234, 1, 'Bad Mr. Frosty', 'Ice Ball, Snow Ball, Frozen Fist e Slide', 'golpe_especial', 'Ice Ball: ↓↘→ + P | Snow Ball (Chao/Ar): segurar ←, → + P | Rising Ice: segurar ↓, ↑ + P | Foot Slide: ↓↘→ + K', 'Um dos dois veteranos que retornam', 'Retorna do primeiro jogo com combos mais rapidos e golpes de gelo aprimorados.'),
    (234, 1, 'Tiny', 'Sucker Punch, Medicine Ball, Arcing Ball e Headbutt', 'golpe_especial', 'Sucker Punch: ↓↘→ + P | Backfist: ↓↙← + P | Medicine Ball: segurar ←, → + P | Arcing Ball: segurar ↓, ↑ + K', 'Segundo veterano que retorna', 'Forca bruta mantida com animacoes e combos acelerados.'),
    (234, 1, 'Hoppy (Coelho de Combate)', 'Carrot Spin, Spin Kick, Winding Uppercut e Uppercut', 'golpe_especial', 'Carrot Spin: segurar ←, → + P | Spin Kick: segurar ↓, ↑ + K | Winding Uppercut: tocar P rapido | Standard Uppercut: →↓→ + P', 'Parodia de Rambo', 'Coelho militar rapido com ataque giratorio de cenoura e ganchos multiplos.'),
    (234, 1, 'Kangoo (Canguru)', 'Dashing Punch, Kangaroo Spin Kick e Winding Uppercut', 'golpe_especial', 'Dashing Punch: segurar ←, → + P | Spin Kick: segurar ↓, ↑ + K | Winding Uppercut: tocar P rapido | Uppercut: →↓→ + P', 'Lutadora de boxe/chutes', 'Canguru agil com chutes saltados potentes e combos de socos.'),
    (234, 1, 'Nana Man (Homem-Banana)', 'Nana Slice, Total Air Rocket e Loogie Projectile', 'golpe_especial', 'Nana Slice / Buzzsaw: segurar ←, → + P (ou ↓↘→ + P) | Total Air Rocket: segurar ↓, ↑ + K/P | Loogie Projectile: ↓↘→ + P', 'Rival de Dr. Peelgood', 'Banana jamaicana capaz de decolar como foguete e fatiar oponentes.'),
    (234, 1, 'Octohead (Polvo)', 'Octo Punch, Rambutt, Octospin, Spin Attack e Uppercut', 'golpe_especial', 'Octo Punch: segurar ←, ↙↓ + P | Rambutt: ←↙↓↘→ + K | Octospin: segurar ←, → + P | Spin Attack: →↘↓↙← + K | Uppercut: →↓→ + P', 'Multiplos tentaculos', 'Polvo boxeador com alcance surpreendente nos tentaculos giratorios.'),
    (234, 1, 'Goo Goo (Bebe Gigante)', 'Bottle Throw, Baby Rattle Sweep e Uppercut', 'golpe_especial', 'Bottle Throw (Mamadeira): ↓↘→ + P | Baby Rattle / Sweeping: ←↙↓↘→ + K | Uppercut: →↓→ + P', 'Hitbox pesada e comica', 'Bebe gigante de massinha que atira mamadeiras e usa o chocalho como clava.'),
    (234, 1, 'Blob / C-Note / Base 8 (Zappa Yow Yow Boyz)', 'Especiais do Elenco Base Restante', 'golpe_especial', 'Blob: Clay Spit (↓↘→ + P), Buzzsaw (segurar ←, → + P) | Nota: no SNES, Boogerman e Dr. Kiln NAO sao jogaveis (estrearam apenas no N64 em ClayFighter 63 1/3)', 'Elenco completo SNES', 'Completa os 8 personagens iniciais antes de liberar os 8 alter-egos ocultos.'),
    (234, 1, 'Ice (Alter-Ego Chefe de Frosty)', 'Rising Ice, Medicine Ball, Ice Breath, Hurricane Punch e Wimp Slide', 'golpe_especial', 'Rising Ice / Ice Pick: segurar ↓, ↑ + P | Medicine Ball: ←↙↓↘→ + K | Ice Breath: →↘↓↙← + P | Hurricane Punch / Snow Ball: segurar ←, → + P | Wimp Slide: segurar ←, ↘ + P', 'Liberado via codigo L+X: ↑, ↑, Select, ↑, ↑, →', 'Contraparte secreta super poderosa de Bad Mr. Frosty.'),
    (234, 1, 'Thunder e Demais Alter-Egos Secretos (Jack, Slyck, Butch, Spike, Lucy, Dr. Peelgood)', 'Dash Double, Kangaroo Double e Variacoes Secretas', 'golpe_especial', 'Thunder (Alter-Ego de Kangoo): Dash Double (→↘↓↙← + K) | Kangaroo Double (segurar ↙, ↘ + K) | Demais 6 alter-egos (Jack, Slyck, Butch, Spike, Lucy, Dr. Peelgood) usam versoes turbinadas dos comandos de suas contrapartes base', 'Liberados via codigo L+X na tela titulo', 'Dobra o elenco do cartucho para 16 lutadores selecionaveis com variacoes de golpes.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (234, 2, 'Desbloquear Todos os 8 Personagens Secretos (Alter-Egos)', 'Tela de Titulo', 'Controle 1', 'Segurar L + X enquanto pressiona: ↑, ↑, Select, ↑, ↑, →', 'Som de confirmacao libera elenco oculto', 'Desbloqueia os 8 alter-egos secretos (incluindo Ice e Thunder) na tela de selecao!'),
    (234, 2, 'Modo Hyper Speed (Velocidade 10)', 'Tela de Inicio (Start Screen)', 'Controle 1', 'Segurar Y e pressionar: L, L, R, ↓, ←, R', 'Opcao de velocidade maxima habilitada', 'Ativa velocidade turbinada extrema para partidas freneticas.'),
    (234, 2, 'Selecao Aleatoria de Lutador', 'Tela de Selecao de Personagem', 'Controle 1 e 2', 'Segurar L + R na tela de selecao', 'Personagem escolhido aleatoriamente', 'Sorteia rapidamente um lutador da grade expandida.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (234, 3, 'Detonado do Torneio ate os Chefes Alter-Egos (Ice / Thunder)', 1, '8 Lutadores Base -> Contrapartes Secretas (Dr. Kiln na trama)', 'medio', '1. Cada lutador do elenco principal possui uma contraparte rival/secreta criada pelo vilao da trama (Dr. Kiln) — ative o codigo L + X na tela titulo para testar todos os 16 lutadores.\n2. Ice e Thunder sao os rivais mais perigosos nas lutas finais: bloqueie suas investidas de carga e responda com ganchos (→↓→ + P).\n3. Nota historica: Dr. Kiln aparece apenas como antagonista na historia/manual do SNES; ele e Boogerman so se tornaram jogaveis no N64.', 'A combinacao do codigo de elenco completo + Hyper Speed transforma ClayFighter 2 em um jogo muito mais divertido para modo Versus.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (234, 4, 'Tutorial de Combos Rapidos e Uso dos Personagens Secretos', 'iniciante', 'Elenco e Ritmo', 'ClayFighter 2: Judgment Clay possui ritmo bem mais acelerado que o primeiro titulo, permitindo encadear ataques fracos em especiais. Apos destravar os 8 alter-egos ocultos (como Ice e Thunder), voce dobra o elenco jogavel do cartucho.', 'Titulo: Segurar L + X e digitar ↑, ↑, Select, ↑, ↑, →');
