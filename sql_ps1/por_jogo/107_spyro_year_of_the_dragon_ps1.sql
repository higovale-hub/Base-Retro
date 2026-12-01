-- ============================================================================
-- JOGO PLAYSTATION 1: Spyro: Year of the Dragon
-- ID no Catalogo PS1: 3403 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 2000 | Desenvolvedora: Insomniac Games
-- Arquivo: sql_ps1/por_jogo/107_spyro_year_of_the_dragon_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3403, 'spyro-year-of-the-dragon-ps1', 'Spyro: Year of the Dragon', 'Spyro 3 (PS1)', 'plataforma', 'PlayStation 1 (Ocidente NA/PAL)', 'NA, PAL', 'Oficial Retail', 2000, NULL, '2000-10-10', '2000-11-10', 'Insomniac Games', 'Sony Computer Entertainment', 1, 'Encerramento epico da trilogia original de Spyro no PS1, com 4 amigos jogaveis (Sheila, Sgt. Byrd, Bentley e Agent 9), minigames de skate, Sparx jogavel e o Super Bonus Round (117%).');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3403, 1, 'Spyro e os 4 Aliados Jogaveis', 'Sheila, Sgt. Byrd, Bentley e Agent 9', 'habilidade', 'Sheila (Canguru): pulo duplo altissimo e chute em pedras | Sgt. Byrd (Pinguim): voo livre e misseis teleguiados | Bentley (Yeti): clava refletora de projeteis | Agent 9 (Macaco): laser em 1ª/3ª pessoa e bombas', 'Liberados com Moneybags nos 4 mundos centrais', 'Cada aliado abre areas exclusivas dentro das fases principais para resgatar ovos extras.'),
    (3403, 1, 'Fases de Sparx e Super Bonus Round (117%)', 'Melhorias Permanentes do Sparx', 'magia_item', 'Concluir as 4 fases top-down do Sparx libera: Alcance maior para pegar gemas, Radar de gemas (L1+L2+R1+R2), Vida extra (Sparx dourado aguentando 4 golpes) e Quebra de baus/Teleporte de fases!', 'Recompensas dos 4 mundos (Sunrise Spring a Midnight Mountain)', 'Ao coletar 149 Ovos e 15.000 Gemas, abra o portal do Super Bonus Round para atingir 117% e 20.000 Gemas!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3403, 2, 'Codigo de 99 Vidas, Cabecao, 2D Flat e Skate de Lula', 'Menu de Pausa (Start durante o jogo)', 'Controle 1', '99 Vidas: R2, L2, R2, L2, ↑, ↑, ↑, ↑, ○ (ativa em Sunrise Spring inicialmente e globalmente apos Sorceress''s Lair) | Cabecao (Big Head): ↑, R1, ↑, R1, ↑, R1, ○, ○, ○, ○ | Spyro 2D Flat: ←, →, ←, →, L1, R1, L1, R1, □, ○ | Skate de Lula (Squid): ↑, ↑, ←, ←, →, →, ↓, ↓, □, □, ○', 'Confirmacao visual/sonora imediata ao despausar', 'Diferente do Spyro 2, o Spyro 3 inclui o famoso codigo oficial de 99 Vidas diretamente na pausa!'),
    (3403, 2, 'Demo Secreta de Crash Bash e Modo Dificuldade Alta', 'Tela de Titulo / Menu de Pausa', 'Controle 1', 'Demo Crash Bash (Tela de Titulo): segurar L1 + R2 e apertar □ | Mudar Cor de Spyro (Pausa): ↑, →, ↓, ←, ↑, □, R1, R2, L1, L2, ↑, ←, ↓, →, ↑ + Botao de cor (✕ Azul, ○ Vermelho, △ Verde, □ Rosa, ↓ Preto)', 'Abre demo oculta ou altera cor de Spyro', 'Mais um crossover classico de demos escondidas entre Naughty Dog/Eurocom e Insomniac!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3403, 3, 'Detonado 117%: 150 Ovos, 20.000 Gemas e Vinganca contra Moneybags', 1, 'Sunrise Spring -> Midday Gardens -> Evening Lake -> Midnight Mountain -> Super Bonus Round', 'medio', '1. Resgate os Ovos de Dragao nos 4 mundos centrais e derrote Buzz, Spike, Scorch e a Feiticeira (Sorceress).\n2. Apos vencer a Feiticeira pela primeira vez, persiga e queime Moneybags em Midnight Mountain para recuperar TODAS as gemas que voce pagou ao longo do jogo!\n3. Complete as 4 fases de Sparx (incluindo Bugbot Factory) para liberar a habilidade de Sparx apontar gemas.\n4. Com 149 Ovos e 15.000 Gemas, entre no Super Bonus Round, vença a corrida de skate, a batalha de submarinos e o duelo final contra a Feiticeira em discos voadores para pegar o 150º Ovo e fechar 117%!', 'Nos desafios de skate, faça saltos com giros duplos + manobras no ar (quadrado/direcionais) sempre pousando alinhado para multiplicar o turbo!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3403, 4, 'Tutorial de Skate (Combos de Pontuacao) e Dificuldade Dinamica', 'intermediario', 'Sistemas de Spyro 3', 'O jogo usa dificuldade dinamica: morrer varias vezes reduz a agressividade dos inimigos, enquanto jogar sem levar dano eleva o desafio.\nNo skate, emende manobras diferentes no mesmo salto (ex: Gnasty Gnorc + Twisted Lemon) para encher a barra de turbo rapidamente.', 'L1/R1 (Girar no skate) | □ + Direcao (Manobras aereas) | △ (Hover)');
