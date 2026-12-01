-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Yu Yu Hakusho Final: Makai Saikyou Retsuden
-- ID no Catalogo: 1926 | Sistema: Super Famicom | Regioes: JP
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Namco
-- Arquivo: sql/por_jogo/90_yu_yu_hakusho_final.sql
-- Conteudos: 9 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1926, 'yu-yu-hakusho-final', 'Yu Yu Hakusho Final: Makai Saikyou Retsuden', NULL, 'luta', 'Super Famicom', 'JP', 'Oficial Retail', 1995, '1995-03-24', NULL, NULL, 'Namco', 'Namco', 2, 'Jogo de luta tradicional 2D da Namco para Super Famicom cobrindo a saga final do Makai (Yusuke, Hiei, Kurama, Sensui, Mukuro, Yomi, Raizen) e o chefe secreto Yakumo.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1926, 1, 'Yusuke Urameshi', 'Reigan, Shotgun, Reikoudan, Chou Reigan e Modo Mazoku', 'combo_tecnica', 'Reigan (Leigan): ↓↘→ + P (ou ↓↙← + P) | Shotgun: ←↓↙ + P | Reikoudan: →↓↘ + P | Rush Combo: ←→ + P | DESPERATION Chou Reigan: ←↙↓↘→ + P | Transformacao Mazoku: ↓↘→ + K', 'Segurar botao carrega Energia Espiritual', 'Arsenal espiritual completo com transformacao demoniaca Mazoku e Mega Leigan.'),
    (1926, 1, 'Kazuma Kuwabara', 'Reiken, Kyodai Reiki Bou, Rei Shuriken e Jigen Tou', 'combo_tecnica', 'Reiken (Espada Espiritual): ↓↘→ + P | Kyodai Reiki Bou (Espada Gigante): →↓↘ + P | Rei Shuriken: ←↓↙ + P | Rush Combo: ←→ + P | DESPERATION Jigen Tou (Espada Dimensional): ←↙↓↘→ + P', 'Barra Espiritual carregada', 'Alcance brutal com espadas espirituais e corte dimensional Jigen Tou.'),
    (1926, 1, 'Kurama / Youko Kurama', 'Rose Whip, Shimaneki Sou, Fuuka Enbujin e Transformacao Youko', 'combo_tecnica', 'Rose Whip (Chicote de Rosas): ↓↘→ + P | Shimaneki Sou (Planta da Morte): →↓↘ + P | Fuuka Enbujin: ←↓↙ + P | DESPERATION Kyuuketsu Shokubutsu (Planta Vampira): ←↙↓↘→ + P | Transformacao Youko Kurama: ↓↘→ + K', 'Pode assumir forma Youko na luta!', 'Controle de espaco com chicote e plantas demoniacas, alem da forma raposa Youko.'),
    (1926, 1, 'Hiei', 'Jyaou Ensatsuken, Zanzou, Kokuryuuha e Dragoes Gemeos', 'combo_tecnica', 'Jyaou Ensatsuken: ↓↘→ + P | Rengoku Shou: →↓↘ + P | Zanzou (Teleporte): ←↓↙ + P/K | Power Up: ↓↘→ + K | DESPERATION Ensatsu Kokuryuuha: ←↙↓↘→ + P/K | DESPERATION Souryuu (Dragoes Gemeos): ←↙↓↘→↑ + P', 'Desperation com barra/vida critica', 'Velocidade absurda, teleporte Zanzou e o lendario Dragao das Chamas Negras.'),
    (1926, 1, 'Shinobu Sensui', 'Resshuu Koukyuuha, Shiendan, Resshuu Kyaku e Armadura Kikoujuu', 'combo_tecnica', 'Resshuu Koukyuuha: ↓↘→ + P | Resshuu Shiendan: →↓↘ + P | Mougeki Resshuu Kyaku: ←↓↙ + K | Rush Combo: ←→ + P | DESPERATION Kikoujuu (Armadura Sagrada): ←↙↓↘→ + P', 'Energia Sagrada carregada', 'Combina chutes devastadores, esferas de energia sagrada e transformacao de armadura.'),
    (1926, 1, 'Raizen', 'Makai Hadou, Rushing Brutality e Supreme Ancestral Blast', 'combo_tecnica', 'Makai Hadou (Onda Demoniaca): ↓↘→ + P | Rushing Brutality: →→ + P forte | Agarrao Brutal: perto + P | DESPERATION Supreme Ancestral Blast: ←↙↓↘→ + P forte', 'Um dos Tres Reis do Makai', 'Forca fisica avassaladora e ondas de energia de curtissima recuperacao.'),
    (1926, 1, 'Yomi', 'Demonic Energy Wave, Energy Barrier e Makai Energy Burst', 'combo_tecnica', 'Demonic Energy Wave: ↓↘→ + P | Energy Barrier (Escudo Refletor): ←↓↙ + P/K | DESPERATION Makai Energy Burst: ←↙↓↘→ + P forte', 'Um dos Tres Reis do Makai', 'Estilo tatico com barreiras refletoras de energia e explosoes massivas.'),
    (1926, 1, 'Mukuro', 'Blade Dash, Air Teleport Slash e Ultimate Dimension Slash', 'combo_tecnica', 'Blade Dash / Slash Rush: ↓↘→ + P | Air-to-Ground Teleport Slash: →↓↘ + K | DESPERATION Ultimate Dimension Slash: ←↙↓↘→ + P forte', 'Um dos Tres Reis do Makai', 'Ultra veloz com cortes dimensionais que rasgam a arena inteira.'),
    (1926, 1, 'Yakumo (Chefe Secreto)', 'Shin Meikaiha, Anshou Mei Shuugeki e Meikai Geki Metsu', 'combo_tecnica', 'Shin Meikaiha (Projetil Sombrio): ↓↘→ + P | Anshou Mei Shuugeki: →↓↘ + P | Meikai Kai Ha: ←↓↙ + P | DESPERATION Meikai Geki Metsu Shin Kai Ha: ←↙↓↘→ + P', 'Apos codigo Y(7x), X(6x), A(5x) na tela titulo', 'Vilao secreto do filme de Yu Yu Hakusho com golpes sombrios de altissima prioridade.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1926, 2, 'Desbloquear o Personagem Secreto Yakumo', 'Tela de Titulo Principal', 'Controle 1', 'Y (7 vezes), X (6 vezes), A (5 vezes)', 'Som de confirmacao toca na tela titulo', 'Desbloqueia permanentemente Yakumo (na sessao) para Versus, Training e Tournament Mode.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1926, 3, 'Detonado do Torneio do Makai (Modo 1P / Torneio)', 1, 'Guerreiros do Makai -> Raizen / Mukuro / Yomi', 'medio', '1. Diferente dos jogos anteriores de Yu Yu Hakusho no SNES (que eram de combate cinematografico por comandos), Yu Yu Hakusho Final e um jogo de luta 2D classico de ritmo agil.\n2. Carregue sua barra espiritual sempre que derrubar o oponente para manter acesso aos Super Ataques (como Kokuryuuha e Mega Rei Gun).\n3. Contra os Tres Reis do Makai (Yomi, Mukuro e Raizen), use dashes rapidos e bloqueie os golpes multi-hit antes de punir.', 'O modo Training incluido no jogo permite praticar todos os comandos de Super Especiais antes de entrar no torneio.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1926, 4, 'Tutorial de Carregamento Espiritual e Combos de Cancelamento', 'iniciante', 'Sistema Yu Yu Hakusho Final', 'Mantenha controle sobre a barra de Energia Espiritual na parte inferior da tela: recarregar enche niveis que ampliam o poder dos golpes especiais e liberam os ataques definitivos.\nAtaques fracos encadeiam rapidamente em chutes medios e especiais (cancelamento estilo Street Fighter).', 'Carregar Energia Espiritual | Normal -> Especial -> Super Especial');
