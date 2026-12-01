-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Power Instinct
-- ID no Catalogo: 1129 | Sistema: SNES / Super Famicom | Regioes: JP, NA
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Atlus
-- Arquivo: sql/por_jogo/50_power_instinct.sql
-- Conteudos: 10 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1129, 'power-instinct', 'Power Instinct', 'Gōketsuji Ichizoku (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA', 'Oficial Retail', 1994, '1994-10-14', '1994-12', NULL, 'Atlus', 'Atlus', 2, 'Jogo de luta irreverente da Atlus (Gouketsuji Ichizoku) com pulo duplo, transformacoes em combate (como as gemeas idosas Otane e Oume) e humor marcante.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1129, 1, 'Reiji Oyama', 'Gekishouhadouha, Ryuenshou, Raikoukyaku e Shouenbu', 'golpe_especial', 'Gekishouhadouha: ↓↘→ + P | Ryuenshou: →↓↘ + P | Raikoukyaku: ↓↘→ + K | Shouenbu: ↓↙← + P/K', 'No chao', 'Carateca equilibrado com projetil, gancho flamejante e chute eletrico.'),
    (1129, 1, 'Keith Wayne', 'Knuckle Bomber, Lightning Flash, Rolling Cannon e Spiral Kick', 'golpe_especial', 'Knuckle Bomber: ←(2s), → + P | Lightning Flash: ↓(2s), ↑ + P | Rolling Cannon: ←(2s), → + K | Spiral Kick (Chao/Ar): ↓↘→ + K', 'Carregamento de 2s / No ar', 'Lutador agil estilo americano com chutes espirais aereos e socos eletricos.'),
    (1129, 1, 'Annie Hamilton', 'Photon Burst, Swan Clash, Rainbow Rise e Annie Dynamic', 'golpe_especial', 'Photon Burst: ↓↘→ + P | Swan Clash: →↓↘ + P | Rainbow Rise: ↓↘→ + K | Annie Dynamic: segurar P por 4s e soltar', 'No chao', 'Herdeira inglesa com projeteis luminosos, cisne antiaereo e golpe carregado de alto dano.'),
    (1129, 1, 'Thin Nen', 'Rengokureiha, Rekkouken, Jubakufu e Senkourekkyaku', 'golpe_especial', 'Rengokureiha: ←(2s), → + P | Rekkouken: ↓↘→ + P | Jubakufu: ↓↙← + P | Senkourekkyaku: ↓(2s), ↑ + K', 'No chao', 'Monge chines poderoso que se transforma temporariamente em versao musculosa nos ataques.'),
    (1129, 1, 'White Buffalo', 'Arrow Shoot, Tackle Blow, Flying Elbow e Buffalo Storm', 'golpe_especial', 'Arrow Shoot: ←(2s), → + P | Tackle Blow: ←(2s), → + K | Flying Elbow: ↓(2s), ↑ + P | Buffalo Storm: tocar P rapido', 'Carregamento de 2 segundos', 'Guerreiro indigena peso-pesado com investidas brutais e rajada de socos.'),
    (1129, 1, 'Angela Belti', 'Love Me Whip, Thunder Wall, Body Attack e Smash Kick', 'golpe_especial', 'Love Me Whip: ↓↘→ + P | Thunder Wall: ←(2s), → + P | Angela Body Attack: ↓(2s), ↑ + P | Smash Kick: ←(2s), → + K', 'No chao', 'Lutadora de pro-wrestling com chicote de longo alcance e barreiras eletricas.'),
    (1129, 1, 'Saizo Hattori', 'Shuriken, Ninpo Bunshin, Flame Dragon Breath e Slide Kick', 'golpe_especial', 'Shuriken: ↓↘→ + P | Ninpo Bunshin: ↓↙← + P/K | Flame Dragon Breath: →↓↘ + P | Slide Kick: ↘ + K', 'No chao', 'Ninja rapidissimo com dragao de fogo, shurikens e rasteira veloz.'),
    (1129, 1, 'Otane Gouketsuji', 'Gan Saishi (Dentadura) e Transformacao Jovem (Life Drain)', 'habilidade', 'Gan Saishi: ↓↘→ + P | Chu Chu Tane Kaina (Beijo/Transformacao): perto ←/→ + P forte | Na forma jovem: ataques e velocidade duplicados!', 'Colada ao oponente para transformar', 'Beija o adversario drenando sua juventude e transformando-se em sua versao jovem super rapida!'),
    (1129, 1, 'Oume Gouketsuji (Chefe Final)', 'Gan Saishi Duplo, Transformacao Jovem e Super Oume', 'habilidade', 'Gan Saishi: ↓↘→ + P | Chu Chu Tane Kaina: perto ←/→ + P forte | Investida Aerea e Projetil Super na forma jovem', 'Apos liberar Oume na tela de selecao', 'Irma gemea chefe do cla com dano ainda maior e golpes aprimorados na forma jovem.'),
    (1129, 1, 'Todos os Lutadores', 'Pulo Duplo (Double Jump) e Corrida', 'habilidade', 'Pulo Duplo: ↑ novamente no meio do salto | Corrida: →→ | Recuo Rapido: ←←', 'Durante qualquer combate', 'Permite mudar de trajetoria no ar para escapar de antiaereos ou realizar cross-ups enganosos.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1129, 2, 'Jogar com Super Otane / Oume (Chefe)', 'Tela de Selecao de Personagem / Titulo', 'Controle 1', 'Na selecao: destacar Otane, segurar L + R e apertar X, Y, B, A (ou destacar VS Mode, segurar Y + B + A + Start)', 'Som de confirmacao', 'Libera a chefe Oume / versao transformada para partidas no SNES.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1129, 3, 'Detonado do Torneio do Cla Gouketsuji ate Oume', 1, '8 Lutadores -> Chefe Oume', 'medio', '1. Aproveite o Pulo Duplo e a corrida (→, →) para pressionar a CPU — quase todos os golpes normais de Power Instinct permitem boa mobilidade aerea.\n2. Contra Keith Wayne e Annie Hamilton, evite trocar projeteis a longa distancia.\n3. Chefe Final Oume: Nunca deixe que ela encoste em voce para o agarrao de beijo, pois ela rouba vida e se transforma em Super Oume; puna suas corridas com golpes medios rapidos.', 'Alem de Otane/Oume, White Buffalo e Thin Nen possuem ataques de altissimo dano quando encaixados apos pulo duplo.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1129, 4, 'Tutorial de Pulo Duplo, Corrida e Transformacoes', 'iniciante', 'Mobilidade em Power Instinct', 'Power Instinct se diferencia dos clones de SF2 pela mobilidade: todos os personagens tem Pulo Duplo e Corrida (dois toques para frente ou tras).\nUse o segundo pulo para atrasar sua aterrissagem e enganar o tempo do antiaereo inimigo, caindo com chute forte direto para combo.', '↑ no ar (Pulo Duplo) | →, → (Correr) | ←, ← (Recuo rapido)');
