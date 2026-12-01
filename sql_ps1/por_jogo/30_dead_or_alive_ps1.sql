-- ============================================================================
-- JOGO PLAYSTATION 1: Dead or Alive
-- ID no Catalogo PS1: 736 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1998 | Desenvolvedora: Team Ninja
-- Arquivo: sql_ps1/por_jogo/30_dead_or_alive_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (736, 'dead-or-alive-ps1', 'Dead or Alive', 'Dead or Alive 1 (Tecmo PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1998-03-12', '1998-01-03', '1998-07-01', 'Team Ninja', 'Tecmo / Sony', 2, 'A estreia explosiva da Team Ninja no PlayStation 1 (baseada na versao melhorada de arcade/Saturn), apresentando o sistema de contra-ataques Hold (Pedra-Papel-Tesoura), Danger Zones explosivas no ringue, 14+ roupas extras, Raidou e Ayane!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (736, 1, 'Sistema Triangular (Strike > Throw > Hold > Strike) e Danger Zone', 'Contra-ataques (Holds) e Explosoes na Borda do Ringue', 'tecnica_secreta', 'Em DOA nao basta defender: aperte o botao HOLD (□) + direcao no instante exato de um golpe inimigo para reverter o ataque causando dano massivo! (Golpes vencem Agarroes; Agarroes vencem Holds; Holds vencem Golpes!)\nDerrubar o oponente na borda vermelha do ringue (DANGER ZONE) explode o chao lancando-o no ar para combos aereos gigantes!', 'Marca registrada da serie Dead or Alive', 'Dominar os Holds (contra-ataques) transforma lutas contra o chefe Raidou em vitorias rapidas!'),
    (736, 1, 'Kasumi, Ryu Hayabusa, Ayane, Jann Lee, Tina, Zack & Raidou', 'Izuna Drop de Hayabusa, Dragon Kick de Jann Lee e Poderes de Raidou', 'golpe_especial', 'Ryu Hayabusa — Izuna Drop (Agarrao Aereo!): giro 360° + Throw (ou sequencia de Hold/Throw) | Kasumi — Chutes acrobaticos rapidos | Jann Lee — Dragon Kick: →, → + Chute | Raidou (Chefe) — mistura dos golpes mais fortes de todo o elenco!', 'Ayane e Bass estrearam diretamente na versao PS1!', 'Ayane (exclusiva da versao PS1 em relacao ao arcade original!) e velocissima e tem golpes giratorios traiçoeiros!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (736, 2, 'Desbloquear Roupas Extras, RAIDOU (Chefe) e AYANE (Secreta)!', 'Tournament Mode (Configuracoes Padrao — Default Options!)', 'Controle 1', '1) ROUPAS EXTRAS: Deixe TODAS as opcoes no Padrao (Default) e vença o Tournament Mode -> cada vitoria libera 1 traje novo para o personagem usado!\n2) DESBLOQUEAR RAIDOU: Libere todos os trajes de todos os personagens (ou cumpra o limite de trajes) -> escolha o ULTIMO traje desbloqueado (ex: Traje 14 feminino / Traje 5 masculino) e zere no Normal com opcoes padrao!\n3) DESBLOQUEAR AYANE: Vença o jogo usando RAIDOU na dificuldade Normal com opcoes padrao!', 'Raidou e Ayane passam a aparecer na tela de selecao!', 'Atenção: nao altere a dificuldade nem o numero de rounds nas opcoes ao tentar liberar Raidou e Ayane!'),
    (736, 2, 'Opcoes Secretas de Configuracao (Ring Size, Fighting Order e Danger Bounce!)', 'Arcade Mode / Time Attack / Tabela de High Score', 'Controle 1', '• RING SIZE (Tamanho do Ringue): Complete o Arcade Mode com qualquer personagem!\n• FIGHTING ORDER (Ordem de Lutas): Conclua o Time Attack em menos de 5 minutos!\n• DANGER BOUNCE (Quique Explosivo!): Digite as iniciais "DOA" na tabela de recordes (High Score)!\n• VOZES EXTRAS: Zere com todos os lutadores para abrir opcoes de sistema de voz!', 'Novas opcoes aparecem no menu Extra Config!', 'Aumentar ou diminuir o Ring Size (pequeno = Danger Zone quase na arena inteira!) gera lutas freneticas em 2 jogadores!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (736, 3, 'Detonado do Tournament Mode: Como Derrotar Raidou e Farmar Roupas Rapido', 1, '8 Lutas + Chefe Final Raidou (Sem Mudar Opcoes Padrao)', 'medio', '1. Mantenha todas as configuracoes em Default (2 rounds, Normal) para que cada vitoria conte para o desbloqueio de trajes extras.\n2. Empurre adversarios da CPU para as bordas do ringue (Danger Zone) e pule com golpes aereos assim que eles explodirem para cima!\n3. Contra Raidou (chefe final), nao ataque sem parar — espere ele executar seus golpes fortes, reverta com Hold (□ + direcao) ou puna com agarrões rapidos!\n4. Apos desbloquear Raidou, termine o torneio com ele para destravar a ninja Ayane!', 'O modo Time Attack abaixo de 5 minutos e facil usando Jann Lee ou Ryu Hayabusa com ataques rapidos diretos para a Danger Zone!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (736, 4, 'Tutorial de Holds (Reversoes) e Esquiva na Danger Zone', 'iniciante', 'Fundamentos DOA', 'DOA usa 3 botoes principais: Free/Hold (□), Punch (△) e Kick (○), alem de atalho para Throw (✕ ou □+△).\nSe voce cair perto da Danger Zone, aperte rapidamente qualquer botao ao tocar o chao (Ukemi) para levantar rolando para o centro e evitar ser explodido de novo!', '□ (Defesa/Hold) | △ (Soco) | ○ (Chute) | ✕ (Agarrao)');
