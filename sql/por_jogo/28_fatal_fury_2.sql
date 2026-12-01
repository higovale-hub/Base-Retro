-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Fatal Fury 2
-- ID no Catalogo: 418 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Takara / SNK
-- Arquivo: sql/por_jogo/28_fatal_fury_2.sql
-- Conteudos: 12 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (418, 'fatal-fury-2', 'Fatal Fury 2', 'Garō Densetsu 2 Aratanaru Tatakai (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-11-26', '1994-04', '1994', 'Takara / SNK', 'Takara', 2, 'Evolucao marcante com 8 lutadores jogaveis (incluindo Mai Shiranui e Kim Kaphwan), Desperation Moves (Super Especiais) e os 4 chefes destravaveis via codigo.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (418, 1, 'Terry Bogard', 'Especiais e Desperation (Power Geyser)', 'combo_tecnica', 'Power Wave: ↓↘→ + P | Burn Knuckle: ↓↙← + P | Crack Shoot: ↓↙← + K | Rising Tackle: ↓(2s), ↑ + P | DESPERATION Power Geyser: ↓↙←↙→ + P forte', 'Desperation com vida piscando em vermelho (<20% HP)', 'Erguendo uma coluna gigantesca de energia do chao, causa dano massivo e acerta inimigos no ar.'),
    (418, 1, 'Andy Bogard', 'Especiais e Desperation (Chou Reppa Dan)', 'combo_tecnica', 'Hishouken: ↓↙← + P | Zan''ei Ken: ↙(2s), → + P | Kuuhadan: ↙(2s), ↗ + K | Shoryuudan: ↓↘→ + P | DESPERATION Chou Reppa Dan: ↓(2s), ↘→ + K', 'Desperation com vida piscando em vermelho', 'Ninjitsu veloz com investida de cotovelo e mergulho flamejante Chou Reppa Dan.'),
    (418, 1, 'Joe Higashi', 'Especiais e Desperation (Screw Upper)', 'combo_tecnica', 'Hurricane Upper: ←↙↓↘→ + P | Slash Kick: ↙(2s), ↗ + K | Tiger Kick: ↓↘→↗ + K | Bakuretsuken: tocar P rapido | DESPERATION Screw Upper: →←↙↓↘ + P', 'Desperation com vida piscando em vermelho', 'Tornados de Muay Thai e furacao gigante capaz de destruir projeteis inimigos.'),
    (418, 1, 'Big Bear (Raiden)', 'Especiais e Desperation (Fire Breath)', 'combo_tecnica', 'Giant Bomb: ↙(2s), → + P | Super Drop Kick: segurar K e soltar | Bear Hug: perto + P | DESPERATION Fire Breath: →↘↓↙→ + P', 'Desperation com vida piscando em vermelho', 'Lutador pesado de altissimo dano com investida esmagadora e baforada de fogo.'),
    (418, 1, 'Jubei Yamada', 'Especiais e Desperation (Yagura Daiko)', 'combo_tecnica', 'Senbei Shuriken: ↙(2s), → + P | Jigoku Guruma: →↘↓↙← + P (perto) | Tsukimi Otoshi: ↓(2s), ↑ + P | DESPERATION Yagura Daiko: ↓↙←↙→ + P', 'Desperation com vida piscando em vermelho', 'Mestre de judo agil com projeteis de biscoito e arremessos potentes.'),
    (418, 1, 'Cheng Sinzan', 'Especiais e Desperation (Bakurai Hoh)', 'combo_tecnica', 'Kirai Ho: ↓↘→ + P | Dai Taikobara: ↓(2s), ↑ + P | Hagan Geki: ←(2s), → + K | DESPERATION Bakurai Hoh: ↙↓(2s), → + P', 'Desperation com vida piscando em vermelho', 'Combina barriga elastica surpreendentemente agil com esferas de energia.'),
    (418, 1, 'Kim Kaphwan', 'Especiais e Desperation (Hou''ou Kyaku)', 'combo_tecnica', 'Hienzan: ↓(2s), ↑ + K | Hangetsuzan: ↓↙← + K | Hishoukyaku (ar): ↓ + K | DESPERATION Hou''ou Kyaku: ↓↙←↙→ + K', 'Desperation com vida piscando em vermelho', 'Antiaereo cortante de Taekwondo e sequencia furiosa de chutes automaticos.'),
    (418, 1, 'Mai Shiranui', 'Especiais e Desperation (Chou Hissatsu Shinobibachi)', 'combo_tecnica', 'Kachousen: ↓↘→ + P | Ryuuenbu: ↓↙← + P | Hissatsu Shinobibachi: ←↙↓↘→ + K | Musasabi no Mai: ↓(2s), ↑ + P | DESPERATION: →↙→ + P+K', 'Desperation com vida piscando em vermelho', 'Arremessa leque flamejante veloz, giro de chamas e mergulho incendiario.'),
    (418, 1, 'Billy Kane (Chefe)', 'Especiais e Desperation (Chou Kaen Senpuu Kon)', 'combo_tecnica', 'Senpuu Kon: tocar P rapido | Sansetsu Kon: ↓↘→ + P | Kyoushuu Hishou Kon: ↓↘→ + K | DESPERATION Chou Kaen Senpuu Kon: →↘↓↙←→ + P', 'Apos destravar os chefes no logo Takara', 'Enorme alcance com o bastao de tres secoes flamejante.'),
    (418, 1, 'Axel Hawk (Chefe)', 'Especiais e Desperation (Hyper Buffalo Dance)', 'combo_tecnica', 'Smash Bomber: ←(2s), → + P | Axel Dance: ↓↙← + P | Tomahawk Buster: ↓↘→ + K | DESPERATION Hyper Buffalo Dance: ↓↙←↙→ + P', 'Apos destravar os chefes no logo Takara', 'Boxeador peso-pesado com socos pesados de altissimo impacto.'),
    (418, 1, 'Laurence Blood (Chefe)', 'Especiais e Desperation (Bloody Slago)', 'combo_tecnica', 'Bloody Cutter: ↓↙← + P | Bloody Spurt: ↓↘→ + P | Matador Javelin: ↙(2s), → + K | DESPERATION Bloody Slago: ↓↙←↙→ + P', 'Apos destravar os chefes no logo Takara', 'Toureiro espanhol agil com ataques cortantes de sabre e capa.'),
    (418, 1, 'Wolfgang Krauser (Chefe Final)', 'Blitz Ball, Kaiser Wave e Desperation', 'combo_tecnica', 'High/Low Blitz Ball: ↓↘→ + P/K | Kaiser Kick: ↓↙← + K | Kaiser Wave: ←↙↓↘→ + P (carregavel) | DESPERATION Kaiser Suplex: →↘↓↙←→ + P/K', 'Apos destravar os chefes no logo Takara', 'Onda de energia colossal de multiplos niveis capaz de atravessar projeteis comuns.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (418, 2, 'Jogar com os 4 Chefes (Billy, Axel, Laurence e Krauser)', 'Tela do Logo da Takara (abertura)', 'Controle 1', 'B, A, X, Y, ↑, ←, ↓, →, L, R', 'Terry Bogard grita "OK!" confirmando', 'Libera os quatro chefes finais na tela de selecao em todos os modos de jogo.'),
    (418, 2, 'Menu Oculto de Dip Switches (Opcoes Extras)', 'Tela do Logo da Takara (abertura)', 'Controle 1', '↓, ↙, ←, ↙, → + Y', 'Menu de teste / opcoes ocultas', 'Permite configurar regras secretas, incluindo facilitar a execucao de especiais e Desperation Moves.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (418, 3, 'Detonado Mundial ate Wolfgang Krauser', 1, '8 Lutadores -> Billy Kane, Axel Hawk, Laurence Blood e Krauser', 'dificil', '1. Billy Kane e Axel Hawk: Troque de plano para escapar dos socos pesados de Axel e dos ataques longos de bastao de Billy.\n2. Laurence Blood: Bloqueie o avanco com a capa (Bloody Spin) e puna imediatamente com combo ou Desperation Move.\n3. Wolfgang Krauser: Salte para o plano de fundo quando ele carregar a Kaiser Wave; retorne ao plano principal com voadora assim que o projetil passar.', 'Lembre-se de ativar seu Desperation Move sempre que sua barra de energia ficar piscando em vermelho para virar rounds perdidos.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (418, 4, 'Tutorial de Desperation Moves e Esquiva de Plano', 'intermediario', 'Mecanicas de Fatal Fury 2', 'Em Fatal Fury 2, quando sua barra de vida cai abaixo de 20% e comeca a piscar em vermelho, seu lutador pode usar o Super Especial (Desperation Move) quantas vezes quiser ate o fim do round.\nAlem disso, pressionar Soco Fraco + Chute Fraco muda de plano manualmente, e atacar durante a mudanca aplica um golpe que derruba o oponente de volta a sua faixa.', 'Y + B (Troca de Plano) | Vida piscando em vermelho (Desperation Move liberado)');
