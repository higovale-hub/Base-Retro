-- ============================================================================
-- JOGO PLAYSTATION 1: Winning Eleven 2002
-- ID no Catalogo PS1: 4105 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, PAL
-- Tipo do Jogo: esporte
-- Ano: 2000 | Desenvolvedora: KCET / Konami
-- Arquivo: sql_ps1/por_jogo/138_winning_eleven_2002_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (4105, 'winning-eleven-2002-ps1', 'Winning Eleven 2002', 'ISS Pro Evolution 2 / World Soccer Winning Eleven 2002 (PS1)', 'esporte', 'PlayStation 1 (Multirregião)', 'JP, PAL', 'Oficial Retail', 2000, '2000-08-24', NULL, '2001-03-23', 'KCET / Konami', 'Konami', 4, 'O futebol mais jogado da historia do PlayStation 1 no Brasil (Winning Eleven 2002 / ISS Pro Evolution 2), imortalizado pela Master League, Roberto Carlos no ataque e comandos tecnicos precisos.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (4105, 1, 'Controles Ofensivos e Dribles', 'Tabela (One-Two), Cavadinha (Chip Shot), Finta de Corpo e Super Cancel', 'combo_tecnica', 'Passe Curto: ✕ | Lancamento em Profundidade: △ | Cruzamento/Chutao: ○ | Chute: □ | Correr: R1 | Tabela (One-Two): L1 + ✕ (devolve no chao) ou L1 + △ (por cima!) | Cavadinha (Chip): L1 + □ | Drible/Pedalada: tocar L1 ou R2 rapido | Cortar Chute (Fake Shot): □ -> ✕ rapidamente!', 'Classico padrao Konami no PS1', 'O Fake Shot (□ -> ✕) e a Tabela (L1 + ✕) decidem partidas contra qualquer adversario!'),
    (4105, 1, 'Cobrancas de Falta e Defesa', 'Falta com Efeito, Chute Forte na Barreira e Pressao Dupla', 'habilidade', 'Falta: ↑ + □ (mais forte e rasante) | ↓ + □ (mais colocada por cima da barreira) | ←/→ apos chutar (curva!) | Defesa: segurar ✕ (marca), segurar □ (chama 2º marcador!), ○ (carrinho)', 'Fundamental para cobranças com Roberto Carlos e Beckham', 'Pressionar ↓ + □ + curva garante gols lindos de falta por cima da barreira!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (4105, 2, 'Desbloquear o Brasil Classico (All-Star) e Times Secretos da Master League', 'Copas Internacionais e Master League', 'Controle 1', '1) Vencer a Copa America (American Cup) com o Brasil libera o Brasil Classico (Pele, Zico, Garrincha)! | 2) Vencer a Eurocopa libera selecoes classicas europeias | 3) Vencer a 1ª Divisao da Master League libera todos os 32 clubes para amistosos!', 'Equipes classicas surgem na selecao de times', 'Reune lendas historicas do futebol mundial ao lado das selecoes de 2002!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (4105, 3, 'Detonado da Master League (Da 2ª Divisao ao Titulo com Castolo e Minanda)', 1, 'Divisao 2 -> Acesso -> Divisao 1 -> Elenco dos Sonhos', 'medio', '1. Voce comeca com o lendario elenco ficticio (Castolo, Minanda, Ximelez, Miranda, Ivarov): foque em velocidade no contra-ataque usando tabelas (L1 + ✕) ate acumular pontos.\n2. Primeiras contratacoes com melhor custo-beneficio: Babangida (velocidade 19/19 por preco baixo!), Roberto Carlos (otimo inclusive improvisado no ataque!), Shevchenko e Ronaldo.\n3. Ao subir e vencer a 1ª Divisao, desbloqueie os clubes completos e contrate lendas ocultas no mercado.', 'Na formacao, ajuste a seta ofensiva dos pontas para a frente para criar contra-ataques mortais com △!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (4105, 4, 'Tutorial de Tabela (L1 + ✕), Fake Shot e Marcacao Dupla', 'iniciante', 'Fundamentos Winning Eleven', 'O passe em profundidade (△) brilha quando o atacante levanta o braco pedindo bola. Na area, enganar o goleiro com o corte de chute (□ seguido imediatamente de ✕) deixa o gol aberto!\nNa defesa, segure □ para o companheiro pressionar a bola enquanto voce corta a linha de passe manualmente.', 'L1 + ✕ (Tabela) | □ -> ✕ (Cortar Chute) | L1 + □ (Cavadinha) | □ na defesa (2º marcador)');
