-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Best of the Best: Championship Karate
-- ID no Catalogo: 121 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Loriciels
-- Arquivo: sql/por_jogo/04_best_of_the_best_championship_karate.sql
-- Conteudos: 4 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (121, 'best-of-the-best-championship-karate', 'Best of the Best: Championship Karate', 'Super Kick Boxing (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-03-05', '1993-11', '1993', 'Loriciels', 'Electro Brain', 2, 'Simulador tecnico de Kickboxing/Karate no SNES (evolucao de Panza Kick Boxing), com treino de atributos em academia, customizacao de 55 golpes e modo Kumate secreto.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (121, 1, 'Arsenal de Socos e Ganchos (Customizavel)', 'Jab, Direct, Uppercut, Hook e Backfist', 'habilidade', 'Equipaveis nos slots de direcao + Soco no menu de Treino antes de cada luta (entre os 55 golpes disponiveis)', 'Configurado na Tela de Movimentos', 'Golpes rapidos de curta distancia ideais para interromper chutes altos do oponente.'),
    (121, 1, 'Arsenal de Chutes Baixos e Medios (Customizavel)', 'Low Kick, Front Kick, Side Kick e Rasteira', 'habilidade', 'Equipaveis nos slots de direcao + Chute: fundamentais para minar a base e abrir a guarda alta dos lutadores do ranking', 'Configurado na Tela de Movimentos', 'Mantem controle seguro da distancia sem gastar folego excessivo.'),
    (121, 1, 'Arsenal de Chutes Altos e Giratorios (Customizavel)', 'High Kick, Roundhouse, Axe Kick e Jumping Spin Kick', 'golpe_especial', 'Equipaveis nos slots fortes: dano altissimo capaz de causar Knockdown imediato, porem deixam abertura se errados', 'Configurado na Tela de Movimentos', 'Use como finalizador apos abrir a guarda do adversario com low kicks.'),
    (121, 1, 'Esquivas, Joelhadas e Estrategia contra o Ranking (16 Rivais + Ivanov)', 'Guarda Alta/Baixa, Esquiva e Clinch', 'habilidade', 'Bloqueio Alto/Baixo + Esquiva lateral | Password 99% em tudo (Forca, Reflexos, Resistencia): RHT255457K | Derrotar Ivanov libera o desafio Kumate', 'Ranking de 16 lutadores + Modo Kumate', 'Cada adversario do ranking usa um conjunto diferente dos 55 golpes — ajuste seu arsenal antes de subir ao ringue!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (121, 2, 'Password de Atributos Maximos (99% em Tudo)', 'Menu Options / Password', 'Controle 1', 'RHT255457K (ou 2RHT255457K)', 'Gera lutador com 99% em Reflexos, Resistencia e Forca', 'Cria imediatamente um campeao no auge fisico sem precisar passar horas nos minigames de treino.'),
    (121, 2, 'Desbloquear Modo Super Kumate', 'Apos inserir Password Maximo -> Pad vs SNES', 'Controle 1', '1) Usar o password RHT255457K | 2) Selecionar e derrotar Ivanov | 3) Entrar em "Pad Vs SNES" com personagens identicos e vencer', 'Libera todos os adversarios do ranking no modo Kumate', 'Permite desafiar todo o elenco do torneio dentro do modo Kumate.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (121, 3, 'Detonado do Ranking Mundial ate o Campeao', 1, 'Treino de Academia -> Ranking de 16 Lutadores -> Titulo Mundial', 'dificil', '1. Diferente de jogos arcade rapidos, Best of the Best exige controle de folego e distancia real de ringue: chutes giratorios errados deixam voce aberto a nocautes.\n2. Faca os minigames de academia (corrida, saco de pancada, abdominais) para elevar Forca, Reflexos e Resistencia — ou utilize o password RHT255457K.\n3. Em cada luta, alterne chutes baixos (low kicks) para abrir a guarda do rival e finalize com chute alto ou gancho quando ele baixar os bracos.', 'A versao SNES traz graficos rotoscopados muito suaves e modo de treino completo para testar o alcance de cada um dos golpes escolhidos.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (121, 4, 'Tutorial de Estrategia de Ringue e Montagem do Arsenal', 'intermediario', 'Simulacao de Kickboxing', 'Sempre verifique o perfil do proximo adversario no ranking antes de subir ao ringue e ajuste seus golpes equipados na tela de selecao de movimentos.\nManter a guarda alta e golpear no contra-ataque conserva energia para os rounds finais.', 'Menu Password: RHT255457K (99% Stats) | Treinar chutes baixos + contra-ataques altos');
