-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: ClayFighter
-- ID no Catalogo: 233 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Visual Concepts
-- Arquivo: sql/por_jogo/10_clayfighter.sql
-- Conteudos: 9 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (233, 'clayfighter', 'ClayFighter', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1993, NULL, '1993-11', '1994-05-26', 'Visual Concepts', 'Interplay', 2, 'Parodia irreverente de jogos de luta com personagens animados em massinha (claymation), como Bad Mr. Frosty, The Blob, Taffy e o chefe destravavel N. Boss.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (233, 1, 'Bad Mr. Frosty', 'Frozen Fist, Ice Ball, Snow Ball, Arcing Snowball e Foot Slide', 'golpe_especial', 'Frozen Fist: ↓↘→ + P | Ice Ball: ←↙↓↘→ + P | Shoulder Charge: ←→ + P | Snow Ball (Chao/Ar): segurar ←, → + P | Arcing Snowball: segurar ↓, ↑ + K | Foot Slide: ↓↘→ + K | Flying Headbutt: →↘ + P', 'Snow Ball funciona no ar', 'Mascote gelado com bola de neve aerea fortissima e grande variedade de golpes.'),
    (233, 1, 'Blob', 'Clay Spit, Somersault Headbutt, Buzzsaw, Slide Smack e Flying Roundhouse', 'golpe_especial', 'Clay Spit: ↓↘→ + P | Somersault Headbutt: ↓↙← + P | Buzzsaw: segurar ←, → + P (multi-hit no bloqueio!) | Slide Smack: ←↙↓↘→ + K | Flying Roundhouse: ←→↓↘ + K', 'No chao', 'Deforma o corpo de massinha em serra eletrica que drena vida mesmo na defesa.'),
    (233, 1, 'Blue Suede Goo', 'Humming Attack, Hair Blade, Hair Slice e Song of Pain', 'golpe_especial', 'Humming Attack: ↓↘→ + P | Hair Blade: ↓↙← + P | Hair Slice: →↘↓ + K | Song of Pain: ←↙↓↘→← + K', 'Parodia de Elvis Presley', 'Usa o topete gigante como lamina cortante e notas musicais explosivas.'),
    (233, 1, 'Bonker', 'Flying Pie, Cutting Cartwheel, Bonker Bump e Spinning Pie', 'golpe_especial', 'Flying Pie: ↓↘→ + P | Cutting Cartwheel: segurar ← (2s), → + P | Bonker Bump: ↑ + K | Spinning Pie: ↓↘→ + K', 'Palhaco maluco', 'Arremessa tortas em varias velocidades e atravessa a tela dando estrelinhas.'),
    (233, 1, 'Helga', 'Viking Ram, Singing Attack e Valkyrie Ride', 'golpe_especial', 'Viking Ram: ↓↘→ + P | Singing Attack: segurar ← (2s), deslizar ↓↘→ + P | Valkyrie Ride: segurar ← (2s), deslizar ↓↘→ + K', 'Cantora de opera viking', 'Grito operistico de longo alcance e investida viking de dano massivo.'),
    (233, 1, 'Ickybod Clay', 'Ecto Ball, Ecto Punch, Dart Dive e Teleport', 'golpe_especial', 'Ecto Ball: ↓↘→ + P | Ecto Punch: →↘ + P | Dart Dive (Chao/Ar): segurar ←, → + P | Teleport (Chao/Ar): P + K juntos', 'Teleporte livre no chao e ar', 'Espantalho fantasma com teleporte aereo e mergulho perfurante.'),
    (233, 1, 'Taffy', 'Two-Fisted Charge, Taffy Tornado, Taffy Whack e Fake Dizzy', 'golpe_especial', 'Two-Fisted Charge (Chao/Ar): segurar ←, → + P | Taffy Tornado: ←↙↓↘→ + P | Rising Tornado: →↘ + P | Taffy Whack: ←→ + P/K | Fake Dizzy: ↓↙← + P', 'Corpo super elastico', 'Alcance absurdo de massinha esticavel e finta de atordoamento Fake Dizzy.'),
    (233, 1, 'Tiny', 'Sucker Punch, Backfist Whip, Medicine Ball, Arcing Ball e Air Tackle', 'golpe_especial', 'Sucker Punch: ↓↘→ + P | Backfist Whip: ↓↙← + P | Medicine Ball (Chao/Ar): segurar ←, → + P | Arcing Ball: segurar ↓, ↑ + K | Air Tackle: segurar ↓ + MP + MK', 'Peso-pesado musculoso', 'Lutador gigante que se transforma em bola de peso esmagadora no ar.'),
    (233, 1, 'N. Boss (Chefe Secreto)', 'Low Pie, Snowball, N. Raged Tornado, Gold Arrow e Dimensional Warp', 'golpe_especial', 'Low Pie (Chao/Ar): ↓→ + P | Snowball: ↓← + P | N. Raged Tornado (Chao/Ar): ↓↘→ + K | Tornado Upper: ↓↑ + P | Gold N. Arrow: ←(seg), → + P | Chaos Crescendo (Chao/Ar): ↓← + K | Warp (Chao/Ar): ↓← + P/K', 'Desbloqueado para P2 perdendo no 1P e zerando Continue', 'Caixa flutuante chefe que combina projeteis, tornados e teleporte aereo.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (233, 2, 'Desbloquear o Chefe N. Boss no Modo Versus', 'Modo 1 Jogador -> Tela de Continue', 'Controle 1 e 2', 'Chegar ate N. Boss no modo 1P, perder ambos os rounds para ele e deixar o contador de Continue zerar completamente -> entrar em VS Mode', 'N. Boss aparece selecionavel para o Jogador 2', 'Permite controlar o chefe final N. Boss em partidas contra amigos.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (233, 3, 'Detonado do Circo de Massinha ate N. Boss', 1, '8 Lutadores de Massinha -> N. Boss', 'facil', '1. Bad Mr. Frosty e Helga sao otimas opcoes para zerar rapidamente: o Snow Ball aereo de Frosty atravessa a maioria das defesas da CPU.\n2. Contra Blue Suede Goo (parodia de Elvis), bloqueie o topete cortante e puna imediatamente com rasteira.\n3. Contra N. Boss (caixa flutuante), salte os projeteis e ataque continuamente no ar para quebrar sua guarda.', 'Alem do humor absurdo e vozes digitalizadas, ClayFighter e um dos jogos de luta mais acessiveis do SNES para partidas casuais.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (233, 4, 'Tutorial de Controles e Humor de ClayFighter', 'iniciante', 'Fundamentos', 'ClayFighter utiliza esquema classico de 6 botoes estilo Street Fighter II (3 Socos e 3 Chutes) com comandos baseados em meias-luas e carregamento. Foque em ataques voadores e especiais de carregamento (como Snow Ball) que tem alta prioridade na engine.', 'Meia-lua (← a →) + Soco/Chute | Segurar ← -> → + Ataque');
