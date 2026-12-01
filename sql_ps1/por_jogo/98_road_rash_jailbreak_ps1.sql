-- ============================================================================
-- JOGO PLAYSTATION 1: Road Rash: Jailbreak
-- ID no Catalogo PS1: 2910 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA
-- Tipo do Jogo: corrida
-- Ano: 2000 | Desenvolvedora: EA Redwood Shores
-- Arquivo: sql_ps1/por_jogo/98_road_rash_jailbreak_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2910, 'road-rash-jailbreak-ps1', 'Road Rash: Jailbreak', 'Road Rash: Jailbreak / Road Rash 3D (PS1)', 'corrida', 'PlayStation 1 (Ocidente NA/PAL)', 'NA', 'Oficial Retail', 2000, NULL, '2000-01-26', '2000-02-18', 'EA Redwood Shores', 'Electronic Arts', 2, 'A despedida explosiva da franquia Road Rash no PlayStation 1, trazendo batalhas de motos com correntes, bastoes, taser e nitro, modo cooperativo com Sidecar (piloto + artilheiro!) e modo policial Five-O.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2910, 1, 'Combate sobre Duas Rodas (Socos, Chutes, Armas e Roubo de Arma)', 'Corrente, Pe-de-Cabra, Taco de Beisebol, Taser e Super Nitro', 'golpe_especial', 'Soco/Arma: □ (segure para carregar golpe forte!) | Chute (empurra rivais contra carros!): ○ | Roubar Arma de um rival: aperte □ ou ○ no instante exato em que o rival erguer a arma para bater em voce! | Nitro (em motos com nitro): 2x ✕ ou botao dedicado!', 'Derrubar rivais tira concorrentes da ponta e rende pontos extras', 'Em Road Rash 3D (antecessor no PS1): dar wheelie com ✕, ✕ logo antes de bater de frente em carros evita quedas, e segurar L2+R2 no impacto dobra o dano do golpe!'),
    (2910, 1, 'Modo Cooperativo Sidecar (2 Jogadores na Mesma Moto!)', 'Piloto + Passageiro com Armas Pesadas', 'habilidade', 'No modo Sidecar, o Jogador 1 controla a moto e o Jogador 2 fica no sidecar batendo em todos os motoqueiros e policiais que se aproximam dos dois lados!', 'Um dos modos co-op mais divertidos do PS1', 'O modo Five-O tambem permite pilotar motos policiais perseguindo e derrubando gangues de motoqueiros!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2910, 2, 'Menu Secreto de Cheats (Liberar Jailbreak, Five-O, Sidecar e Nitros!)', 'Menu Principal -> Options -> Destaque "Multiplayer" (dentro de Options!)', 'Controle 1', 'Com "Multiplayer" destacado DENTRO do menu Options, SEGURE L1 + L2 + R1 + R2 + → (Direita) e aperte ✕! A tela de codigos de texto abrira:\n• BDK: Libera o Modo Policial (Cop Patrol / Five-O Mode)!\n• KLFSDA: Libera o Modo Jailbreak Completo!\n• FDMFG: Libera Nitros no Modo Jailbreak!\n• CMB: Libera o Modo Sidecar!', 'Tela de texto aceita os codigos liberando todos os modos!', 'Atenção: o atalho deve ser feito sobre "Multiplayer" DENTRO de Options, nao no menu principal!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2910, 3, 'Detonado da Campanha: Gangues (De Soto vs Kowalski) -> Resgate de Spaz', 1, 'Circuitos da California -> Desafios de Gangue -> Modo Jailbreak', 'medio', '1. Escolha sua gangue inicial (velocidade vs forca de combate) e vença corridas nas estradas da California para subir no ranking e destravar motos mais rapidas.\n2. Aprenda a roubar correntes e bastoes eletricos (Taser) dos rivais — o Taser paralisa e derruba qualquer oponente ou policial com 1 golpe!\n3. Fique atento ao trafego na contramao nos topos de morros: desacelere levemente antes de lombadas cegas para nao voar direto num caminhao.\n4. Ao completar os requisitos das gangues, embarque no modo Jailbreak para resgatar Spaz das maos da policia!', 'Se um policial emparelhar com voce, chute-o (○) para o acostamento ou contra carros antes que ele prenda voce!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2910, 4, 'Tutorial de Tempo de Golpe, Roubo de Armas e Curvas', 'iniciante', 'Sobrevivendo no Asfalto', 'Carregue o golpe segurando □ enquanto se aproxima de um rival e solte exatamente ao ficar lado a lado para derruba-lo em 1 acerto!\nEvite usar o freio forte no meio de curvas abertas — soltar o acelerador por meio segundo mantem muito mais controle.', '✕ (Acelerar) | □ (Bater/Carregar) | ○ (Chutar) | △ (Freio) | L1/R1 (Trocar Arma)');
