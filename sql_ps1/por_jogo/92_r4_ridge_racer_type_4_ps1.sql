-- ============================================================================
-- JOGO PLAYSTATION 1: R4: Ridge Racer Type 4
-- ID no Catalogo PS1: 2813 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1998 | Desenvolvedora: Namco
-- Arquivo: sql_ps1/por_jogo/92_r4_ridge_racer_type_4_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2813, 'r4-ridge-racer-type-4-ps1', 'R4: Ridge Racer Type 4', 'Ridge Racer Type 4 (Namco PS1)', 'corrida', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1998-12-03', '1999-05-05', '1999-09-01', 'Namco', 'Namco', 2, 'O apice estetico, musical (acid jazz) e arcade da serie Ridge Racer no PS1, com 4 equipes, 4 montadoras, 320 carros evolutivos, o lendario carro secreto #321 do Pac-Man e disco bonus de Ridge Racer em 60 FPS!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2813, 1, '4 Equipes & 2 Estilos de Direcao (Drift vs Grip)', 'R.T. Solvalou, Dig Racing Team, Pac Racing Club e Micro Mouse Mappy', 'habilidade', 'Montadoras DRIFT (Age Solo / Assoluto): solte o acelerador brevemente ou dê um toque no freio entrando na curva para derrapar com angulo cinematografico sem perder velocidade!\nMontadoras GRIP (Lizard / Terrazi): mantem tracao colada no asfalto (estilo simulacao/F1) — ideais para quem prefere fazer curvas limpas sem derrapar!', 'Escolha no inicio do modo Grand Prix', 'Cada combinacao de Equipe + Montadora + colocacao nas baterias evolui seu carro para modelos diferentes — sao 320 carros no total!'),
    (2813, 1, 'Rocket Start (Largada Foguete)', 'Arrancada Perfeita na Contagem Regressiva', 'tecnica_secreta', 'Durante a contagem "3, 2, 1", mantenha o ponteiro do conta-giros cravado exatamente na marca das 12 horas (meio-alto do marcador) e pise fundo no "GO!" (em cambio manual, suba rapido pelas marchas mantendo o giro ideal) para disparar na frente de todo o grid!', 'Larga com aceleracao turbo imediata', 'Garantir um Rocket Start perfeito e vital nas finais da dificuldade Hard com a equipe Micro Mouse Mappy!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2813, 2, 'O Lendario Carro #321: PAC-MAN (Com Musica Exclusiva "Eat ''Em Up!")', 'Garagem (Apos desbloquear TODOS os 320 carros do jogo!)', 'Controle 1', 'Desbloqueie todos os 320 carros padrao/especiais vencendo o Grand Prix com todas as combinacoes de 4 Equipes x 4 Montadoras (incluindo os 4 carros secretos da Extra Trial: Angelus, Crinale, Ecureuil e Utopia!) -> o lendario carro #321 (PAC-MAN gigante com rodas!) surge como o 9º veiculo na garagem acompanhado da faixa exclusiva "Eat ''Em Up!"!', 'Libera o carro #321 Pac-Man jogavel em todas as pistas!', 'Um dos desbloqueaveis mais demorados e miticos de toda a era PlayStation 1!'),
    (2813, 2, 'Modo Extra Trial (4 Carros Chefes) e Easter Egg do Passaro Guia', 'Apos zerar o Grand Prix / Pista "Heaven & Hell"', 'Controle 1', '• EXTRA TRIAL: Termine o modo Grand Prix 1 vez para abrir o modo Extra Trial — vença cada duelo 1x1 para ganhar os 4 supercarros secretos (Age Solo Ecureuil, Lizard Nightmare, Assoluto Vulcano e Terrazi Utopia)!\n• EASTER EGG DO PASSARO GUIA: Na pista "Heaven & Hell" no Grand Prix, aperte rapidamente ←, →, →, → ANTES da contagem regressiva chegar ao 3 — um passaro gigante desce do ceu e voa guiando sua linha de corrida!', 'Libera supercarros ou ativa o passaro guia na pista!', 'Alem disso, o CD 2 que acompanha R4 traz o Ridge Racer original remasterizado em gloriosos 60 FPS ("Ridge Racer Hi-Spec Demo")!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2813, 3, 'Detonado do Grand Prix: Como Vencer com as 4 Equipes (Easy a Expert)', 1, '1ª Fase (2 corridas) -> 2ª Fase (2 corridas) -> Final (4 corridas)', 'medio', '1. Comece pela equipe Pac Racing Club (Facil) ou R.T. Solvalou (Medio) com a montadora Age Solo (Drift facil) ou Assoluto (mais veloz em drift) para aprender todas as 8 pistas.\n2. Na 1ª fase voce precisa terminar em 3º ou melhor; na 2ª fase em 2º ou melhor; nas 4 corridas finais, APENAS o 1º lugar vale!\n3. Aprenda o ponto exato de iniciar o drift nas curvas fechadas de Shooting Hoops, Out of Blue e Brightest Nite sem raspar no guard-rail (raspar derruba drasticamente a velocidade).\n4. Vença o Extra Trial logo apos o 1º titulo para desbloquear os carros prototipos ultra-velozes!', 'Para colecionar todos os 320 carros, lembre-se de terminar propositalmente em 2º ou 3º nas fases iniciais em algumas campanhas para gerar as variacoes intermediarias de cada carro!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2813, 4, 'Tutorial de Drift Arcade Perfeito e Troca de Marchas', 'iniciante', 'Dominando Ridge Racer Type 4', 'Com carros Drift, entre na curva, solte o botao ✕ (acelerador) por 0,2 segundo enquanto vira o direcional e volte a segurar ✕ imediatamente — o carro deslizara suavemente apontado para a saida da curva!\nJogue com o volume alto: a trilha sonora dinamica e um dos maiores tesouros do PS1.', '✕ (Acelerar) | □ (Freio) | R2/L2 (Marchas no Manual) | △ (Camera)');
