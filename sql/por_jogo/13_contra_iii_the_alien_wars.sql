-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Contra III: The Alien Wars
-- ID no Catalogo: 247 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: tiro
-- Ano: 1992 | Desenvolvedora: Konami
-- Arquivo: sql/por_jogo/13_contra_iii_the_alien_wars.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (247, 'contra-iii-the-alien-wars', 'Contra III: The Alien Wars', 'Super Probotector: Alien Rebels (PAL) / Contra Spirits (JP)', 'tiro', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-02-28', '1992-03', '1992-11-19', 'Konami', 'Konami', 2, 'Explosivo run-and-gun da Konami no SNES com 2 armas equipaveis simultaneamente, bombas inteligentes, fases aereas em Mode 7 e batalhas cinematograficas contra chefes gigantes.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (247, 1, 'Bill / Lance', 'Troca de 2 Armas e Tiro Duplo Giratorio (Spin Fire)', 'habilidade', 'X (Trocar entre Arma A e Arma B) | Segurar L + R + Y (Dispara as duas armas juntas em 360 graus!)', 'Equipado com 2 armas', 'Permite combinar Spread (S) + Homing (H) ou Laser (L) e varrer a tela inteira em 360° enquanto pula!'),
    (247, 1, 'Bill / Lance', 'Smart Bomb (Bomba de Tela Inteira) e Travar Posicao', 'magia_item', 'A (Lancar Smart Bomb) | Segurar R (Travar os pes no chao para mirar em 8 direcoes sem andar)', 'Possuir bombas no estoque', 'A Smart Bomb limpa projeteis e causa alto dano a chefes; segurar R garante precisao cirurgica.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (247, 2, 'Configuracao de 7 Vidas e Final Verdadeiro (Modo Hard)', 'Menu Options', 'Controle 1', 'Ajustar "Players" para 7 no menu Options | Zerar no nivel HARD para enfrentar a forma final secreta do Cerebro Alienigena', '7 vidas por continue e batalha final estendida no Hard', 'No SNES (versao americana), o final verdadeiro completo com o chefe extra so e exibido na dificuldade Hard!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (247, 3, 'Detonado das 6 Fases: Moto, Misseis Aereos e Red Falcon', 1, 'Fases 1 a 6 (Modo Normal e Hard)', 'dificil', '1. Melhor combinacao de armas: Spread (S) + Homing (H) para fases normais, e Crush (C) + Laser (L) para derreter chefes rapidamente.\n2. Fase 2 e 5 (Mode 7 vista de cima): Use L e R para girar o cenario rapidamente e destruir os ninhos vermelhos piscando no radar.\n3. Fase 4 (Rodovia e Misseis): Pendure-se nos misseis do aviao enquanto dispara para cima com Homing ou Spread.\n4. Fase 6 (Covil Alienigena): Guarde suas Smart Bombs para o cerebro final; na dificuldade Hard, prepare-se para uma perseguicao extra no helicoptero!', 'Segure L + R + Y durante chefes com multiplos alvos para disparar ambas as armas ao mesmo tempo em movimento circular!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (247, 4, 'Tutorial de Arma Dupla (L+R+Y) e Uso do Botao de Travar Mira (R)', 'iniciante', 'Combate Contra III', 'Muitos jogadores esquecem que em Contra III voce carrega DUAS armas: se morrer, perde apenas a arma que estava selecionada na mao! Antes de um trecho perigoso, troque com X para a arma menos valiosa para proteger seu Spread ou Crush.', 'Y (Atirar) | B (Pular) | X (Trocar Arma) | A (Bomba) | R (Travar posicao) | L+R+Y (Tiro Duplo 360°)');
