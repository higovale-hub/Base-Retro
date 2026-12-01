-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Super Punch-Out!!
-- ID no Catalogo: 1562 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: esporte
-- Ano: 1994 | Desenvolvedora: Nintendo IRD
-- Arquivo: sql/por_jogo/75_super_punch_out.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1562, 'super-punch-out', 'Super Punch-Out!!', NULL, 'esporte', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1998-03-01', '1994-10-24', '1995-02-10', 'Nintendo IRD', 'Nintendo', 2, 'Iconico boxe arcade da Nintendo no SNES com 16 lutadores em 4 circuitos (Minor, Major, World e Special Circuit), barra de Super Punch e um lendario modo secreto de 2 Jogadores descoberto decadas depois!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1562, 1, 'Boxeador', 'Jabs, Ganchos no Corpo/Rosto e Super Punch (Rapid / Knockout)', 'habilidade', 'Y (Esquerda) | B (Direita) | ↑ + Y/B (Rosto) | A (Super Punch / Rapid Punches quando barra cheia) | ←/→ (Esquivar) | ↓ (Abaixar/Bloquear)', 'Barra amarela/vermelha de Super cheia', 'Acertar sequencias sem levar dano enche a barra de Super, liberando socos devastadores que nocauteiam adversarios em segundos!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1562, 2, 'Modo Secreto de 2 Jogadores (Controlar o Adversario!)', 'Tela de Titulo -> Tela de Informacoes do Lutador', 'Controle 1 e 2', '1) Na Tela de Titulo, segurar Y + R no Controle 2 e apertar Start no Controle 1 (abre Free Match com todos os 16 lutadores) | 2) Escolher um oponente; na tela de ficha dele, segurar B + Y no Controle 2 e apertar A ou Start no Controle 1', 'Jogador 2 assume o controle direto do boxeador adversario!', 'Lendario segredo descoberto oficialmente apenas em 2022 (28 anos apos o lancamento do SNES)!'),
    (1562, 2, 'Sound Test e Ver Creditos Antecipadamente', 'Logo Nintendo / Menu Free Match', 'Controle 1 e 2', 'Sound Test: segurar L + R no Controle 2 no logo da Nintendo | Creditos: no Free Match destacar Super Macho Man, segurar L + → no Controle 1 e apertar Start', 'Abre menu de som ou creditos finais', 'Permite ouvir toda a trilha e efeitos de voz do cartucho.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1562, 3, 'Detonado dos 4 Circuitos: Minor, Major, World e Special Circuit (Nick Bruiser)', 1, '16 Lutadores -> Hoy Quarlow -> Rick Bruiser -> Nick Bruiser', 'dificil', '1. Para liberar o Special Circuit (Narcis Prince, Hoy Quarlow, Rick Bruiser e Nick Bruiser), voce precisa vencer os 3 primeiros circuitos (Minor, Major e World) SEM perder nenhuma luta!\n2. Dicas dos chefes finais:\n   - Narcis Prince: Ele fica furioso se voce acertar o rosto bonito dele — explore golpes no corpo primeiro ou contra-ataque o combo furioso dele!\n   - Hoy Quarlow: Bloqueie os golpes de bastao e contra-ataque imediatamente no rosto.\n   - Rick e Nick Bruiser: Observe o brilho/movimento dos ombros para abaixar (↓) no gancho alto e esquivar lateralmente no uppercut; use Super Punches para derrubar Nick Bruiser rapidamente.', 'No Time Attack, contra Gabby Jay e Bear Hugger e possivel conseguir nocautes em menos de 10 segundos acertando contra-ataques perfeitos!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1562, 4, 'Tutorial de Contra-Ataque (Counter) e Barra de Super Punch', 'intermediario', 'Boxe em Super Punch-Out!!', 'Acertar um adversario no exato instante antes de o golpe dele conectar gera um "Counter" que atordoa o rival e enche rapidamente sua barra de Super!\nManter A pressionado com a barra cheia desfere uma saraivada de Rapid Punches; tocar A solta um unico Super Uppercut de nocaute.', 'Y/B (Socos) | ↑ + Y/B (Rosto) | A (Super Punch) | ←/→/↓ (Esquivas)');
