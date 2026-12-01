-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Samurai Shodown
-- ID no Catalogo: 1215 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Takara / SNK
-- Arquivo: sql/por_jogo/56_samurai_shodown.sql
-- Conteudos: 13 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1215, 'samurai-shodown', 'Samurai Shodown', 'Samurai Spirits (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-09-22', '1994-11', '1994', 'Takara / SNK', 'Takara', 2, 'Luta com armas brancas no Japao feudal, marcada por golpes pesados de altissimo dano, barra de POW (furia), duelos de laminas e Amakusa destravavel.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1215, 1, 'Haohmaru', 'Cyclone Slash e Crescent Moon Slash', 'golpe_especial', 'Cyclone Slash (Senpuuretsuzan): ↓↘→ + Corte | Crescent Moon (Kogetsuzan): →↓↘ + Corte', 'Com a espada equipada', 'Tornado projetil de vento e corte ascendente em chamas excelente como antiaereo.'),
    (1215, 1, 'Nakoruru', 'Annu Mutsube, Rera Mutsube e Voo Mamahaha', 'golpe_especial', 'Annu Mutsube: ↓↘→ + Corte | Rera Mutsube: ↓↙← + Corte | Mamahaha Flight: ↓↙← + Chute -> → + Corte (Kamui Mutsube)', 'No chao ou pendurada no falcao', 'Investida rasteira veloz e ataques coordenados com o falcao Mamahaha.'),
    (1215, 1, 'Ukyo Tachibana', 'Hiken Sasame Yuki e Tsubame Gaeshi (Ar)', 'golpe_especial', 'Sasame Yuki: ↓↙← + Corte (Chute faz finta) | Tsubame Gaeshi: no ar ↙↓↘→ + Corte', 'No chao / No ar', 'Corte de neve e ataque aereo flamejante Tsubame Gaeshi de altissima prioridade.'),
    (1215, 1, 'Hanzo Hattori', 'Reppu Shuriken, Bakuen Ryu e Kage Bunshin', 'golpe_especial', 'Reppu Shuriken: ↓↙← + Corte | Bakuen Ryu: →↓↘ + Corte | Kage Bunshin (Clone): →←↙↓↘→ + Botao', 'No chao', 'Shuriken cortante, dragao explosivo de fogo e clones ninjas.'),
    (1215, 1, 'Galford', 'Plasma Blade, Poppy (Rush/Machine Gun Dog) e Strike Heads', 'golpe_especial', 'Plasma Blade: ↓↘→ + Corte | Ataques de Poppy: ↓↙← + Corte/Chute | Strike Heads: →↓↘ + Chute (perto) | Shadow Copy: →←↙↓↘→ + Corte', 'Com a cachorra Poppy', 'Ninja americano auxiliado por sua fiel husky Poppy em combos de distancia.'),
    (1215, 1, 'Charlotte', 'Power Gradation e Splash Fount', 'golpe_especial', 'Power Gradation: ↙↓↘ + Corte | Splash Fount: tocar Corte rapidamente', 'Com o florete', 'Estocadas rapidissimas de enorme alcance horizontal e corte ascendente antiaereo.'),
    (1215, 1, 'Wan-Fu', 'Kikou Bakutenhoh e Kikou Senpuu Geki', 'golpe_especial', 'Bakutenhoh: ↓↙← + Corte | Senpuu Geki: ↓↘→ + Corte', 'Com a cimitarra pesada', 'Arremesso giratorio da espada gigante e giro feroz de dano extremo.'),
    (1215, 1, 'Tam Tam', 'Mura Gaburu, Paguna Dios e Ahau Gabura', 'golpe_especial', 'Mura Gaburu: ↓↘→ + Corte | Paguna Dios: →↓↘ + Corte | Ahau Gabura: →↓↘ + Chute (perto)', 'No chao', 'Projetil de cranio flamejante e cortes giratorios de enorme alcance.'),
    (1215, 1, 'Earthquake', 'Fat Chainsaw e Fat Bound', 'golpe_especial', 'Fat Chainsaw: ↓↘→ + Corte (ou tocar Corte) | Fat Bound: ↑ repetidamente no ar', 'No chao / No ar', 'Gigante com corrente de longo alcance e esmagamento aereo.'),
    (1215, 1, 'Gen-An Shiranui', 'Doku Fubuki (Nuvem Venenosa) e Nikuten Tsuki', 'golpe_especial', 'Doku Fubuki: ↓↘→ + Corte | Nikuten Tsuki (Rolamento): ↓↙← + Corte', 'Com a garra', 'Dispara nuvem toxica e bola rolante cortante.'),
    (1215, 1, 'Jubei Yagyu', 'Geyser Thrust, Tsunami Sabre e Sabre Thrash', 'golpe_especial', 'Geyser Thrust: ↓↘→ + Corte | Tsunami Sabre: →↓↘ + Corte | Sabre Thrash: tocar Corte rapidamente', 'Com duas katanas', 'Onda rasteira de energia, corte duplo ascendente e sequencia rapidissima de cortes.'),
    (1215, 1, 'Kyoshiro Senryo', 'Chobi Jishi, Kaen Kyokubu e Kaiten Kyokubu', 'golpe_especial', 'Chobi Jishi (Fogo): ↓↘→ + Corte | Kaen Kyokubu (Ar): ↓↘→ + Corte | Kaiten Kyokubu: →↓↘ + Corte', 'Com a lanca naginata', 'Baforada de fogo kabuki, mergulho flamejante e giro com a lanca.'),
    (1215, 1, 'Amakusa (Chefe Secreto)', 'Force Ball, Teleporte e Fire Dragon', 'golpe_especial', 'Force Ball: todos os 4 botoes de ataque juntos | Teleporte: ↓↘→ + Corte (frente) / Chute (tras) | Fire Dragon: ↓↙← + Corte', 'Apos destravar Amakusa no logo Takara (A, Y, X, B)', 'Projetil espiritual, teleporte constante e dragao de chamas do chefe final.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1215, 2, 'Jogar com o Chefe Final Amakusa', 'Tela do Logo da Takara -> Tela de Selecao', 'Controle 1 e 2', '1) No logo Takara pressionar: A, Y, X, B | 2) Na selecao de personagens, segurar L + R em AMBOS os controles e apertar Start', 'Som de sino no logo Takara e Amakusa aparece jogavel', 'Libera o chefe final Shiro Tokisada Amakusa para controle direto no SNES.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1215, 3, 'Detonado do Torneio ate Amakusa', 1, '12 Espadachins -> Chefe Final Amakusa', 'dificil', '1. Diferente de Street Fighter, Samurai Shodown premia paciencia e leitura: um unico corte forte (AB) com barra POW cheia arranca quase metade da barra de vida!\n2. Duelo de Laminas (Sword Clash): Quando duas espadas se chocam, aperte os botoes de corte o mais rapido possivel para desarmar o inimigo.\n3. Amakusa: Fique atento aos teleportes dele; assim que reaparecer apos o teleporte, puna com um corte forte em pe ou agachado.', 'Se voce for desarmado, corra rapidamente sobre sua arma no chao e pressione corte fraco para recupera-la ou use agarroes para se defender.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1215, 4, 'Tutorial da Barra POW (Furia) e Duelos de Espada', 'iniciante', 'Combate com Armas', 'Conforme voce recebe dano, sua barra POW na parte inferior enche. Ao atingir o maximo, seu lutador fica vermelho e seus golpes causam dano absurdo!\nUse a corrida (→, →) seguida de corte medio para surpreender adversarios que abusam de projeteis, e nunca desperdice cortes fortes no vazio, pois eles tem recuperacao lenta.', '→, → (Correr) | ←, ← (Recuo rapido) | A+B / X+Y (Corte Forte)');
