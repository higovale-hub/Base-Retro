-- ============================================================================
-- JOGO PLAYSTATION 1: Ape Escape
-- ID no Catalogo PS1: 149 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1999 | Desenvolvedora: SCE Japan Studio
-- Arquivo: sql_ps1/por_jogo/07_ape_escape_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (149, 'ape-escape-ps1', 'Ape Escape', 'Saru! Get You! (JP)', 'plataforma', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-06-25', '1999-05-31', '1999-07-02', 'SCE Japan Studio', 'Sony Computer Entertainment', 1, 'Marco historico do PS1 por ser o primeiro jogo a EXIGIR obrigatoriamente o controle DualShock: Spike usa o analogico esquerdo para correr e o analogico direito para operar 8 engenhocas e capturar macacos fugitivos no tempo.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (149, 1, 'Spike (Os 8 Gadgets do Professor)', 'Stun Club, Time Net, Monkey Radar, Slingshot, Super Hoop, Sky Flyer, RC Car e Magic Punch', 'magia_item', 'Equipe nos botoes △, □, ○ e ✕ via Select e opere girando/empurrando o Analogico Direito (R3)! | Stun Club (bastao de choque) | Time Net (rede de captura) | Monkey Radar (localiza macacos/espectro) | Slingshot (estilingue em 1ª pessoa) | Super Hoop (turbo de velocidade) | Sky Flyer (helice voadora) | RC Car (carrinho remoto) | Magic Punch (luva destruidora de caixas)', 'Desbloqueados progressivamente apos treinos na Time Station', 'Voce pode mapear seus 4 gadgets favoritos nos 4 botoes frontais para alternar instantaneamente!'),
    (149, 1, 'Movimentacao DualShock Completa', 'Pulo Duplo, Rastejar, Mergulho e Centralizacao de Camera', 'habilidade', 'Pulo / Pulo Duplo: R1 ou R2 | Rastejar / Furtividade (nao assustar macacos): L2 ou apertar L3 | Mergulhar: R1/R2 na agua | Centralizar Camera atras de Spike: L1', 'Controle 100% DualShock (Analogico Esquerdo + Direito)', 'Aproximar-se rastejando (L2) impede que macacos de calca vermelha ou azul percebam sua chegada!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (149, 2, 'Desbloquear os 3 Minigames Secretos (60 Specter Coins)', 'Time Station (Maquina de Minigames)', 'Controle 1 (DualShock)', '10 Specter Coins: libera Ski Kidz Racing | 20 Specter Coins: libera Specter Boxing | 40 Specter Coins: libera Galaxy Monkey (shoot ''em up espacial!)', 'Novos minigames disponiveis na Time Station', 'As 60 moedas douradas de Specter ficam escondidas em plataformas elevadas, passagens secretas e caixas quebraveis com o Magic Punch!'),
    (149, 2, 'Final Verdadeiro (Capturar TODOS os 204 Macacos + Specter)', 'Apos zerar a 1ª vez (Final Padrao)', 'Controle 1 (DualShock)', 'Volte a TODAS as fases com o Magic Punch e o RC Car para capturar os macacos antes inalcancaveis (100% dos macacos) e enfrente Specter novamente na Peak Point Matrix!', 'Desbloqueia a batalha final verdadeira e o encerramento completo', 'Macacos capturados ficam registrados com nome e comportamento no Monkey Book da Time Station.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (149, 3, 'Detonado Completo: Era Pre-Historica ate Peak Point Matrix (100%)', 1, 'Treinos -> 8 Eras Temporais -> Batalhas com Jake -> Specter Final', 'medio', '1. Observe a cor da calca de cada macaco pelo Monkey Radar: Amarela (normal), Azul Clara (timido), Verde (enxerga longe), Azul Escura (corre muito — use Super Hoop!), Vermelha (agressivo — atordoe com Stun Club ou Slingshot antes da rede!) e Branca (atento).\n2. Nas corridas contra Jake, use o Super Hoop girando o analogico direito em circulos continuos nas retas.\n3. Apos obter o Magic Punch perto do final, revisite as primeiras fases para quebrar blocos roxos, coletar as Specter Coins restantes e capturar 100% dos macacos.\n4. Na batalha final contra Specter (Goliath), esquive dos raios, acerte os pontos fracos com Slingshot/Stun Club e capture-o com a Time Net!', 'Use o Slingshot (estilingue) com balas explosivas para derrubar macacos em plataformas altas e atirar em botoes distantes.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (149, 4, 'Tutorial do Controle DualShock (R3 para Gadgets)', 'iniciante', 'Dominando os 2 Analogicos', 'Diferente de qualquer jogo anterior do PS1, o botao de pulo fica em R1/R2 e os botoes △/□/○/✕ apenas SELECIONAM a ferramenta ativa — quem aciona a ferramenta e o Analogico Direito!\nGire o Analogico Direito em 360° para carregar o Super Hoop ou girar a helice do Sky Flyer.', 'R1/R2 (Pulo) | L1 (Camera) | L2 (Agachar) | Analogico Direito (Usar Gadget)');
