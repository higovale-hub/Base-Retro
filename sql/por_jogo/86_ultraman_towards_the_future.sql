-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Ultraman: Towards the Future
-- ID no Catalogo: 1811 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1991 | Desenvolvedora: Bec
-- Arquivo: sql/por_jogo/86_ultraman_towards_the_future.sql
-- Conteudos: 4 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1811, 'ultraman-towards-the-future', 'Ultraman: Towards the Future', 'Ultraman (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1991, '1991-04-06', '1991-10', '1992', 'Bec', 'Bandai', 1, 'Um dos primeiros jogos de luta 1v1 do SNES (baseado na serie Ultraman Great), onde Ultraman enfrenta 10 monstros gigantes e so pode finalizar inimigos com seu raio no nivel maximo.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1811, 1, 'Ultraman (Golpes Fisicos e Mobilidade)', 'Soco, Chute, Voadora, Agarrao e Salto Defensivo', 'habilidade', 'Soco: Y | Chute: B | Pulo: X | Voadora (principal golpe!): Pulo + B | Agarrao/Arremesso: perto + direcao + Y | Bloqueio: ←', 'A qualquer momento da luta', 'A voadora (Jump Kick) e o ataque mais seguro para drenar a barra do monstro ate o estado FINISH.'),
    (1811, 1, 'Ultraman (Barra de Energia — 4 Niveis)', 'Energy Shot, Ultra Slash, Barreira e Raio Finalizador (Dissolver/Specium)', 'golpe_especial', 'Pressionar A conforme nivel da barra: Nv1 Tiro Rapido | Nv2 Ultra Slash | Nv3 Barreira Protetora | Nv4 RAIO FINALIZADOR (obrigatorio quando a barra do monstro piscar "FINISH"!)', 'Barra no Nivel 4 + monstro em "FINISH"', 'Golpe definitivo obrigatorio para destruir cada monstro; disparar antes de "FINISH" desperdicara toda a carga!'),
    (1811, 1, 'Kaiju Fases 1 a 5 (Gudis, Bogun, Degola, Barrangas, Gudis II)', 'Padroes de Ataque e Pontos Fracos', 'habilidade', 'Gudis: esquivar raios de olho | Bogun: punir salto esmagador | Degola: manter distancia da cauda eletrica | Barrangas: bloquear nuvem venenosa | Gudis II: usar Barreira contra rajadas duplas', 'Primeira metade da campanha (1P)', 'Exige controlar o tempo de 3 minutos do Color Timer sem desperdicer energia antes do FINISH.'),
    (1811, 1, 'Kaiju Fases 6 a 10 (Zebokon, Majaba, Bios, Kodalar, Kilazee)', 'Padroes dos Chefes Finais', 'habilidade', 'Zebokon/Majaba: punir ataques aereos com voadora | Bios: esquivar esporos | Kodalar: desviar dos raios refletidos com Barreira Nv3 | Kilazee (Chefe Final): alternar voadora + bloqueio e finalizar no instante exato do FINISH', 'Segunda metade da campanha (1P)', 'Os dois chefes finais (Kodalar e Kilazee) exigem execucao perfeita antes de o Color Timer expirar.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1811, 2, 'Menu Secreto de Opcoes', 'Tela de Titulo', 'Controle 1', 'Pressionar e segurar Start + Select simultaneamente', 'Menu oculto de opcoes e selecao aparece', 'Abre opcoes escondidas de configuracao de dificuldade e audio.'),
    (1811, 2, 'Codigos Game Genie / Action Replay', 'SNES / Emulador', 'Controle 1', 'Game Genie: 4024-6FA7 (Continues infinitos) | 4ABA-67DF (Energia infinita) | PAR: 7E039360', 'Modificadores ativos', 'Ajuda a superar a altissima dificuldade e o limite rigido de 3 minutos do Color Timer de Ultraman.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1811, 3, 'Detonado dos 10 Monstros Gigantes (Gudis ate Kodalar e Kilazee)', 1, 'Fases 1 a 10 (Limite de 3 Minutos do Color Timer)', 'dificil', '1. Regra fundamental: reduza a vida do monstro com chutes voadores e socos ate aparecer "FINISH" na barra dele — so entao dispare o Raio no nivel maximo (nivel 4) para destrui-lo!\n2. Nunca desperdice sua barra de energia em raios fracos (niveis 1-2) no comeco da luta, pois ela recarrega devagar e voce precisara dela no nivel 4 para finalizar.\n3. Contra chefes finais (Kodalar e Kilazee), use a Barreira no tempo exato para anular raios inimigos e mantenha pressao constante para vencer antes de o Color Timer de 3 minutos acabar.', 'Se disparar o raio final antes de o monstro ficar no estado "FINISH", ele sobrevivera e voce tera de esperar toda a barra recarregar!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1811, 4, 'Tutorial do Color Timer (3 Minutos) e Barra de Energia de 4 Niveis', 'iniciante', 'Regras de Ultraman', 'Ultraman possui apenas 3 minutos por combate (representados pelo Color Timer piscando no peito). Sua barra de energia sobe automaticamente em 4 niveis: guarde-a ate o nivel 4 (Super Beam) e so dispare quando a barra do monstro mostrar "FINISH", encerrando a luta imediatamente.', 'Golpes fisicos -> reduzir monstro a "FINISH" -> Disparar Raio Nivel 4');
