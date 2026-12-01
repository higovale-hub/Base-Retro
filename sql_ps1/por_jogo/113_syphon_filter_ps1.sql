-- ============================================================================
-- JOGO PLAYSTATION 1: Syphon Filter
-- ID no Catalogo PS1: 3532 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: tiro
-- Ano: 1999 | Desenvolvedora: Eidetic (Bend Studio)
-- Arquivo: sql_ps1/por_jogo/113_syphon_filter_ps1.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3532, 'syphon-filter-ps1', 'Syphon Filter', 'サイフォンフィルター (JP)', 'tiro', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-08-12', '1999-01-31', '1999-07-09', 'Eidetic (Bend Studio)', '989 Studios / Sony', 1, 'Acao tatica em 3ª pessoa explosiva no PS1 estrelada pelo agente Gabe Logan, inesquecivel pelo Taser de longo alcance que incendeia inimigos, mira headshot e codigos no menu de pausa.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3532, 1, 'Gabe Logan', 'Taser de Choque (Fogo!), Headshot Manual e Rolamento Tatico', 'habilidade', 'Mira Automatica: R1 | Mira Manual Precisa (Headshots instantaneos!): segurar L1 | Rolamento: △ | Taser: segurar □ com Taser equipado frita o inimigo ate pegar fogo sem gastar municao!', 'Barra "Danger" indica chance de levar tiros', 'Manter-se em movimento e rolar (△) zera a barra Danger evitando disparos inimigos!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3532, 2, 'Desbloquear Selecao de Todas as Missoes (NTSC e PAL)', 'Pause -> Options -> Destacar "Select Mission"', 'Controle 1', 'NTSC: segurar ← + R1 + L1 + Select + □ + ✕ | PAL: segurar L1 + L2 + R1 + R2 + □ + ○ + ✕', 'Todas as 20 missoes abertas para jogar livremente', 'Permite saltar para qualquer fase da campanha instantaneamente.'),
    (3532, 2, 'Todas as Armas e Municao Infinita (NTSC e PAL)', 'Pause -> Destacar "Weapons"', 'Controle 1', 'NTSC: segurar → + L2 + R2 + ○ + □ + ✕ | PAL: segurar Select + L1 + L2 + R2 + ○ + ✕', 'Arsenal completo com municao cheia liberado', 'Concede acesso imediato a todas as armas disponiveis ate aquela fase!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3532, 3, 'Detonado da Caca ao Virus Syphon Filter (Washington ate Cazaquistao)', 1, '20 Missoes -> Rhoemer e Mara Aramov', 'medio', '1. Inimigos com colete a prova de balas (Flak Jacket) absorvem tiros no peito — use mira manual (L1) direto na cabeca ou frite-os de longe com o Taser!\n2. Contra o helicoptero e contra Anton Girdeux (lanca-chamas), mire nos pontos fracos (tanque de combustivel nas costas de Girdeux).\n3. Na batalha final no silo de misseis contra Rhoemer, use granadas de gas (Gas Grenades) — e a unica arma capaz de derrota-lo!', 'Sempre colete caixas de Flak Jacket (colete) novas para repor sua armadura!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3532, 4, 'Tutorial da Barra Danger, Headshots e Uso do Taser', 'iniciante', 'Combate Tatico', 'A barra "DANGER" no canto superior esquerdo mostra o quao exposto voce esta aos inimigos: corra, role (△) e use cobertura para manter o medidor baixo.\nPara economizar municao em fases stealth, use o Taser ou pistolas silenciadas mirando na cabeca com L1.', 'L1 (Mira Manual/Headshot) | R1 (Lock-on) | △ (Rolamento) | □ (Atirar)');
