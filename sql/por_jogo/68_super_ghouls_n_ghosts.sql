-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Super Ghouls 'n Ghosts
-- ID no Catalogo: 1488 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1991 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/68_super_ghouls_n_ghosts.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1488, 'super-ghouls-n-ghosts', 'Super Ghouls ''n Ghosts', 'Chō Makaimura (JP)', 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1991, '1991-10-04', '1991-11', '1992-12-10', 'Capcom', 'Capcom', 1, 'Um dos jogos mais desafiadores do SNES, trazendo Arthur com pulo duplo, 4 tipos de armaduras (ate a Armadura Dourada com magias) e o famoso 2º ciclo obrigatorio com o Bracelete da Deusa.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1488, 1, 'Arthur', 'Pulo Duplo (Double Jump) e Magias da Armadura Dourada', 'magia_item', 'Pressionar B no ar para 2º pulo | Com Armadura Dourada: segurar Y para carregar magia especifica da arma equipada', 'Equipado com Gold Armor', 'Cada arma ganha uma magia unica com a Armadura Dourada (ex: Raio com Lanca, Tornados com Foice, Escudo de Fogo com Tocha, Busca automatica com Besta).'),
    (1488, 1, 'Arthur', 'Escudo do Sol / Lua (Bloqueio de Projeteis)', 'habilidade', 'Ficar parado de frente para projeteis usando Armadura Dourada', 'Gold Armor intacta', 'O escudo da Armadura Dourada absorve projeteis inimigos automaticamente sem quebrar sua armadura!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1488, 2, 'Truque de Selecao de Fases (Level Select no Menu Options)', 'Menu Options -> Destacar "Exit"', 'Controle 1 e 2', 'No Controle 2 segurar L + Start, enquanto no Controle 1 aperta Start sobre "Exit" nas opcoes', 'Abre tela de selecao de fases (Stage Select)', 'Permite treinar qualquer estagio e chefe diretamente sem precisar recomecar do cemiterio.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1488, 3, 'Detonado do Verdadeiro Final: 1º e 2º Ciclos + Bracelete da Deusa', 1, 'Fases 1 a 7 (Loop 1) + Loop 2 com Goddess Bracelet -> Sardius', 'especial', '1. Melhor arma geral: Adaga (Dagger) pela altissima cadencia de tiro, ou Besta (Crossbow) com Armadura Verde/Dourada porque suas flechas perseguem inimigos!\n2. Atencao ao 1º ciclo: Ao vencer o chefe da Fase 7 pela primeira vez, a princesa avisa que voce precisa do Bracelete da Deusa (Goddess Bracelet) — o jogo volta a Fase 1 para o 2º ciclo!\n3. No 2º ciclo, abra baus secretos (pulando em locais especificos) usando a Armadura Dourada para obter o Goddess Bracelet e mantenha-o equipado ate entrar na sala final de Sardius (Samael).', 'Baus secretos sempre aparecem nos mesmos pontos invisiveis: pule nos locais certos para conseguir a Armadura Verde e Dourada logo na Fase 1!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1488, 4, 'Tutorial de Disciplina no Pulo Duplo e Hierarquia de Armaduras', 'intermediario', 'Sobrevivencia em Super Ghouls n Ghosts', 'Em Super Ghouls ''n Ghosts voce NAO controla a trajetoria do pulo no ar depois que salta: use o 2º pulo (Double Jump) exclusivamente para corrigir direcao ou desviar de inimigos de ultima hora.\nEvolucao das armaduras: Cueca -> Prata (basica) -> Verde (melhora armas) -> Dourada (libera magias carregadas + escudo).', 'B -> B (Pulo Duplo) | Segurar Y com Armadura Dourada (Magia)');
