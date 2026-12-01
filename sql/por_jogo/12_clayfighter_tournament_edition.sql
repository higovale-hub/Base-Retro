-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: ClayFighter: Tournament Edition
-- ID no Catalogo: 235 | Sistema: SNES | Regioes: NA
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Visual Concepts
-- Arquivo: sql/por_jogo/12_clayfighter_tournament_edition.sql
-- Conteudos: 9 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (235, 'clayfighter-tournament-edition', 'ClayFighter: Tournament Edition', NULL, 'luta', 'SNES', 'NA', 'Oficial Retail', 1994, NULL, '1994-05', NULL, 'Visual Concepts', 'Interplay', 2, 'Edicao aprimorada e exclusiva de locadoras (Blockbuster) no SNES, corrigindo bugs do original, adicionando modo Torneio, velocidade maior e menu secreto de opcoes.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (235, 1, 'Bad Mr. Frosty (TE)', 'Frozen Fist, Ice Ball, Snow Ball, Foot Slide e Flying Headbutt', 'golpe_especial', 'Frozen Fist: ↓↘→ + P | Ice Ball: ←↙↓↘→ + P | Shoulder Charge: ←→ + P | Snow Ball (Chao/Ar): segurar ←, → + P | Arcing Snowball: segurar ↓, ↑ + K | Foot Slide: ↓↘→ + K | Flying Headbutt (ajustado TE): →↓↘ + P', 'Resposta mais rapida na edicao TE', 'Kit revisado de Frosty com ajuste de comando no Flying Headbutt.'),
    (235, 1, 'Blob (TE)', 'Clay Spit, Somersault Headbutt, Buzzsaw e Flying Roundhouse', 'golpe_especial', 'Clay Spit: ↓↘→ + P | Somersault Headbutt: ↓↙← + P | Buzzsaw: segurar ←, → + P (balanceado sem chip infinito) | Flying Roundhouse: ←→↓↘ + K', 'Slide Smack removido na edicao TE', 'Versao reequilibrada corrigindo o bug do Buzzsaw da versao original.'),
    (235, 1, 'Blue Suede Goo (TE)', 'Humming Attack, Hair Blade, Hair Slice e Song of Pain', 'golpe_especial', 'Humming Attack: ↓↘→ + P | Hair Blade: ↓↙← + P | Hair Slice: →↘↓ + K | Song of Pain: ←↙↓↘→← + K', 'Velocidade aumentada', 'Combos mais fluidos com seu topete cortante e ataques musicais.'),
    (235, 1, 'Bonker (TE)', 'Flying Pie, Cutting Cartwheel, Bonker Bump e Spinning Pie', 'golpe_especial', 'Flying Pie: ↓↘→ + P | Cutting Cartwheel: segurar ← (2s), → + P | Bonker Bump: ↑ + K | Spinning Pie: ↓↘→ + K', 'Balanceamento TE', 'Tortas mais velozes e recuperacao ajustada no modo Torneio.'),
    (235, 1, 'Helga (TE)', 'Viking Ram, Singing Attack e Valkyrie Ride', 'golpe_especial', 'Viking Ram: ↓↘→ + P | Singing Attack: segurar ← (2s), ↓↘→ + P | Valkyrie Ride: segurar ← (2s), ↓↘→ + K', 'Dano reequilibrado na edicao TE', 'Grito operistico ajustado para evitar loops abusivos em torneios.'),
    (235, 1, 'Ickybod Clay (TE)', 'Ecto Ball, Ecto Punch, Dart Dive e Teleport', 'golpe_especial', 'Ecto Ball: ↓↘→ + P | Ecto Punch: →↘ + P | Dart Dive (Chao/Ar): segurar ←, → + P | Teleport (Chao/Ar): P + K juntos', 'Teleporte mantido no ar/chao', 'Mantem enorme mobilidade aerea com hitboxes corrigidas.'),
    (235, 1, 'Taffy (TE)', 'Two-Fisted Charge, Taffy Tornado, Taffy Whack e Fake Dizzy', 'golpe_especial', 'Two-Fisted Charge (Chao/Ar): segurar ←, → + P | Taffy Tornado: ←↙↓↘→ + P | Rising Tornado: →↘ + P | Taffy Whack: ←→ + P/K | Fake Dizzy: ↓↙← + P', 'Longo alcance elastico', 'Um dos personagens mais fortes do modo Tournament Edition.'),
    (235, 1, 'Tiny (TE)', 'Sucker Punch, Backfist Whip, Medicine Ball, Arcing Ball e Air Tackle', 'golpe_especial', 'Sucker Punch: ↓↘→ + P | Backfist Whip: ↓↙← + P | Medicine Ball (Chao/Ar): segurar ←, → + P | Arcing Ball: segurar ↓, ↑ + K | Air Tackle: segurar ↓ + MP + MK', 'Peso-pesado', 'Dano elevado em curta distancia com bola de peso aerea.'),
    (235, 1, 'N. Boss (Chefe Secreto TE)', 'Low Pie, Snowball, N. Raged Tornado, Gold Arrow e Dimensional Warp', 'golpe_especial', 'Low Pie (Chao/Ar): ↓→ + P | Snowball: ↓← + P | N. Raged Tornado (Chao/Ar): ↓↘→ + K | Tornado Upper: ↓↑ + P | Gold N. Arrow: ←(seg), → + P | Chaos Crescendo: ↓← + K | Warp: ↓← + P/K', 'Liberado para P2 no VS apos zerar Continue contra ele', 'Chefe final acessivel no modo Versus da edicao Tournament Edition.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (235, 2, 'Menu Oculto de Opcoes (Tournament Edition)', 'Tela de Selecao de Personagem', 'Controle 1', 'Destacar seu personagem, apertar Start e imediatamente apertar ← + Select simultaneamente', 'Menu oculto de opcoes abre', 'Desbloqueia configuracoes extras escondidas na edicao Tournament Edition.'),
    (235, 2, 'Desbloquear N. Boss (Metodo Continue)', 'Modo 1P -> VS Mode', 'Controle 1 e 2', 'Perder os 2 rounds para N. Boss no modo 1P e deixar o tempo do Continue zerar -> entrar em VS Mode (Player 2 seleciona N. Boss)', 'N. Boss liberado para P2', 'Permite controlar N. Boss em duelos locais.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (235, 3, 'Detonado do Modo Tournament Edition (ate 8 Jogadores)', 1, 'Chaves de Torneio e Modo 1P Balanceado', 'medio', '1. A edicao Tournament Edition removeu diversas falhas de hitbox do primeiro jogo e aumentou o ritmo dos combates.\n2. Aproveite os cenarios remodelados (com novo humor visual) e utilize personagens de longo alcance como Taffy e The Blob para controlar a distancia nas finais.', 'Este cartucho tornou-se item de colecionador no SNES por ter sido distribuido inicialmente apenas para locadoras Blockbuster nos EUA.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (235, 4, 'Tutorial das Diferencas de ClayFighter Tournament Edition', 'iniciante', 'Ajustes da Edicao TE', 'Em relacao ao ClayFighter original, Tournament Edition adiciona modo Torneio para ate 8 jogadores, ajusta o dano de especiais apelativos (como o grito da Helga), adiciona novas animacoes e melhora o tempo de resposta dos comandos no D-Pad.', 'Menu Tournament | Tela de Selecao: Start -> ← + Select (Opcoes ocultas)');
