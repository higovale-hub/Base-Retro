-- ============================================================================
-- JOGO PLAYSTATION 1: Crash Bandicoot
-- ID no Catalogo PS1: 623 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1996 | Desenvolvedora: Naughty Dog
-- Arquivo: sql_ps1/por_jogo/23_crash_bandicoot_ps1.sql
-- Conteudos: 1 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (623, 'crash-bandicoot-ps1', 'Crash Bandicoot', 'クラッシュ・バンディクー (JP)', 'plataforma', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1996, '1996-12-06', '1996-09-09', '1996-11-08', 'Naughty Dog', 'Sony Computer Entertainment', 1, 'Estreia historica do mascote da Naughty Dog no PlayStation 1, combinando fases 3D frontais e laterais desafiadoras, caixas de gemas, fases bonus da Tawna e Super Passwords.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (623, 1, 'Crash Bandicoot', 'Giro (Spin), Salto Alto e Invencibilidade Aku Aku', 'habilidade', 'Pulo: ✕ (segurar para pulo maior) | Giro (Spin): □ ou ○ | Aku Aku: coletar 3 mascaras garante invencibilidade temporaria que quebra ate caixas TNT sem dano!', 'Comandos precisos de plataforma 3D', 'Acertar inimigos com o Giro arremessa-os contra outras caixas e inimigos.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (623, 2, 'Super Password (Acesso a Todas as Fases / Quase 100%)', 'Tela de Password (Menu Principal)', 'Controle 1', 'TTXTTOST TTSXTSTX XXTTOOXT (T = Triangulo, X = Cruz, O = Circulo, S = Quadrado — versao NTSC-U)', 'Carrega progresso no fim da 3ª ilha com quase todas as gemas/chaves', 'Permite jogar qualquer fase do mapa (inclusive Slippery Climb e Stormy Ascent via GameShark) sem depender de Memory Card!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (623, 3, 'Detonado das 3 Ilhas ate Dr. Neo Cortex (e Final 100%)', 1, 'Ilha N. Sanity -> Ilha Wumpa -> Ilha Cortex', 'dificil', '1. Para conquistar a Gema Clara de cada fase no primeiro Crash, voce precisa quebrar TODAS as caixas SEM morrer nenhuma vez!\n2. As Gemas Coloridas (Verde, Laranja, Azul, Vermelha, Roxa e Amarela) abrem plataformas secretas em outras fases que permitem alcancar caixas impossiveis.\n3. Colete os 3 icones de Cortex nas fases Sunset Vista e Jaws of Darkness para ganhar as Chaves das fases secretas (Whole Hog e Fumbling in the Dark).\n4. Chefe Dr. Neo Cortex: devolva apenas os tiros VERDES com o Giro (□) e desvie dos roxos e azuis.', 'Para salvar o jogo no primeiro Crash sem password, conclua uma fase bonus da Tawna (3 retratos) ou conquiste uma Gema!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (623, 4, 'Tutorial de Salto Longo, Caixas TNT/Bouncy e Salvamento', 'iniciante', 'Plataforma 3D PS1', 'Mantenha ✕ pressionado ao quicar sobre caixas de seta ou inimigos para ganhar altura extra.\nLembre-se da regra rigorosa do primeiro Crash: morrer apos passar por um Checkpoint reseta a contagem de caixas para a Gema daquela fase — treine cada trecho com calma!', '✕ (Pulo) | □/○ (Giro) | △ (Exibir HUD de frutas/caixas/vidas)');
