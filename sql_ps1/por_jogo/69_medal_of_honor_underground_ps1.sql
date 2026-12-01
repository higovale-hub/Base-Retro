-- ============================================================================
-- JOGO PLAYSTATION 1: Medal of Honor: Underground
-- ID no Catalogo PS1: 2021 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA, PAL
-- Tipo do Jogo: tiro
-- Ano: 2000 | Desenvolvedora: DreamWorks Interactive
-- Arquivo: sql_ps1/por_jogo/69_medal_of_honor_underground_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2021, 'medal-of-honor-underground-ps1', 'Medal of Honor: Underground', 'Medal of Honor: Underground (DreamWorks PS1)', 'tiro', 'PlayStation 1 (Ocidente NA/PAL)', 'NA, PAL', 'Oficial Retail', 2000, NULL, '2000-10-27', '2000-12-01', 'DreamWorks Interactive', 'Electronic Arts', 2, 'Aclamado FPS historico da Segunda Guerra Mundial no PS1 estrelado por Manon Batiste na Resistencia Francesa, passando por Paris ocupada, Norte da Africa, Creta, Monte Cassino e a fase secreta Panzerknacker Unleashed!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2021, 1, 'Manon Batiste (Arsenal Historico e Disfarces da Resistencia)', 'Pistola Silenciada, Coquetel Molotov, MP40, Rifle Sniper, Panzerschreck e Documentos Falsos', 'magia_item', 'A Pistola Silenciada permite eliminar guardas sem disparar alarmes; os Documentos Falsos (em missoes infiltradas) enganam oficiais alemaes ate voce chegar perto de generais ou sacar uma arma! Coqueteis Molotov e a Balestra silenciosa tambem marcam a campanha!', 'Equipados conforme a missao', 'Use sempre a mira precisa (segurar L1) para acertar headshots instantaneos (ou atirar nos capacetes e maos dos inimigos!) economizando municao!'),
    (2021, 1, 'Fase Secreta "Panzerknacker Unleashed!" (Cavaleiros Medievais e Caes Armados!)', 'Missao Bonus Secreta (Apos zerar a campanha)', 'tecnica_secreta', 'Ao concluir toda a campanha (ou via codigo mestre), desbloqueia-se a hilária missao bonus "Panzerknacker Unleashed!", onde voce enfrenta caes pastores armados com metralhadoras, soldados quebra-nozes gigantes e cavaleiros de armadura no castelo!', 'Bonus secreto classico da DreamWorks Interactive', 'Um dos easter eggs jogaveis mais surpreendentes e divertidos de toda a historia dos FPS de console!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2021, 2, 'Codigo Mestre ENTREZVOUS (Libera TODOS os Cheats!) e Senha RICOCHET', 'Menu Principal -> Options -> Passwords -> Digitar e selecionar SEND', 'Controle 1', '• ENTREZVOUS (digite 1 vez, clique Send, e digite ENTREZVOUS uma 2ª VEZ para ativar o destravamento mestre!): DESBLOQUEIA TODOS OS CHEATS SECRETOS (Invencibilidade, Municao Infinita, Selecao de Fases, Galeria, Panzerknacker e Multiplayer)!\n• RICOCHET: Ativa Balas que Ricocheteiam nas Paredes!\n• MOHOH: Modo Fotos / Extras!', 'Mensagem de confirmacao na maquina de escrever!', 'Atenção: o segredo de ENTREZVOUS e inseri-lo DUAS VEZES seguidas na tela de Passwords!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2021, 3, 'Detonado da Resistencia: Paris -> Marrocos -> Creta -> Monte Cassino -> Castelo Wewelsburg', 1, '7 Missoes Principais (24 Fases) + Missao Bonus Panzerknacker', 'medio', '1. Paris (Catacumbas e Ruas): use Molotovs contra blindados leves e mire sempre em barris explosivos para eliminar patrulhas inteiras com 1 tiro.\n2. Disfarce (Undercover): mantenha a pistola guardada e mostre seus papeis (✕) sempre que um guarda pedir — nunca saque armas perto de radios de alarme.\n3. Monte Cassino & Motocicleta: na fase no sidecar da moto, priorize atirar primeiro nos soldados com Panzerschreck (bazuca) e nas metralhadoras fixas.\n4. Castelo Wewelsburg (Final): use o rifle Sniper para limpar torres distantes e destrua as armas experimentais antes de escapar para liberar a missao bonus Panzerknacker!', 'Obter 3 Estrelas de Excelencia (precisao >=75% + HP alto) em todas as fases de uma missao concede medalhas especiais!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2021, 4, 'Tutorial de Mira Precisa (L1) e Controle DualShock FPS no PS1', 'iniciante', 'Tiro em 1ª Pessoa no PS1', 'Nas Opcoes de Controle, teste o esquema "DualShock" (esquerdo anda/strafe, direito mira) para uma experiencia muito mais moderna!\nSegurar L1 trava seus pes e permite mover a retícula livremente pela tela com precisao cirurgica para headshots atras de caixas e janelas.', 'L1 (Mira Precisa / Peek) | R1 (Atirar) | △ (Trocar Arma) | □ (Recarregar) | ✕ (Usar/Documentos)');
