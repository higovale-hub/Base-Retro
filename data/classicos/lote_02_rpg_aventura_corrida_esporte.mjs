// ============================================================================
// PRINCIPAIS CLASSICOS DO SNES - LOTE 2: RPG, AVENTURA, CORRIDA, ESPORTE E MAIS (15 JOGOS)
// Final Fantasy VI, Final Fantasy IV, Super Mario RPG, EarthBound, Secret of Mana,
// Goof Troop, Zombies Ate My Neighbors, Star Fox, Top Gear 2, Top Gear 3000,
// Rock n' Roll Racing, Biker Mice from Mars, Super Bomberman 2, Super Punch-Out!!,
// Harvest Moon
// ============================================================================

export const classicosLote02 = [
  {
    slug: 'final-fantasy-vi',
    titulo: 'Final Fantasy VI',
    tipo_jogo: 'RPG',
    ano: 1994,
    dev: 'Square',
    pub: 'Square',
    jogadores: 2,
    descricao: 'Lancado como Final Fantasy III na America do Norte, e um dos maiores RPGs de todos os tempos, com 14 personagens jogaveis, Espers, World of Balance/World of Ruin e os comandos Blitz de Sabin.',
    poderes: [
      ['Sabin Rene Figaro', 'Comandos Blitz (Golpes de Luta no RPG!)', 'golpe_especial', 'Pummel: ←, →, ← | Aura Bolt: ↓, ↙, ← | Suplex (Phantom Train!): X, Y, ↓, ↑ | Fire Dance: ←, ↙, ↓, ↘, → | Mantra: R, L, R, L, X, Y | Air Blade: ↑, ↗, →, ↘, ↓, ↙, ← | Spiraler: R, L, X, Y, →, ← | Bum Rush (Final): ←, ↖, ↑, ↗, →, ↘, ↓, ↙, ←', 'Selecionar "Blitz" -> digitar comando -> apertar A', 'Todos os 8 comandos oficiais de Blitz do Sabin no SNES (dica: diagonais podem ser substituidas por direcoes ortogonais vizinhas no SNES!).'],
      ['Edgar / Cyan / Terra / Locke', 'Tools, SwordTech, Morph (Trance) e Steal', 'habilidade', 'Edgar: AutoCrossbow, Chainsaw, Drill | Terra: Morph (dobra dano magico) | Cyan: carregar barra SwordTech (Dispatch ate Cleave)', 'No menu de batalha', 'Cada um dos 14 herois possui uma habilidade unica sem custo de MP (Tools de Edgar dominam todo o inicio do jogo!).'],
    ],
    macetes: [
      ['Salvar Shadow no Continente Flutuante (Floating Continent)', 'Final do World of Balance (Fuga do Floating Continent)', 'Controle 1', 'Ao chegar a beira da nave antes de pular, escolher "Wait" (Esperar) e aguardar o cronometro chegar a 0:05 segundos!', 'Shadow corre e salta junto com o grupo no ultimo instante', 'Se voce pular antes de esperar por Shadow, ele morre permanentemente e NAO pode ser recrutado no World of Ruin!'],
      ['Recrutar Personagens Secretos (Gogo e Umaro)', 'World of Ruin (Ilha Triangular e Caverna de Narshe)', 'Controle 1', 'Gogo: deixar-se engolir pelo Zone Eater na Ilha Triangular (nordeste) e cruzar a masmorra interna | Umaro: derrotar Tritoch em Narshe, cair na caverna secreta e falar com o Yeti usando Mog no grupo', 'Gogo (Mimic) e Umaro (Yeti) entram no elenco', 'Completa os 14 personagens jogaveis do jogo.'],
    ],
    detonados: [
      ['Detonado: World of Balance -> World of Ruin -> Torre de Kefka', 1, 'Narshe -> Opera -> Floating Continent -> World of Ruin -> Kefka', 'medio', '1. World of Balance: Use Edgar (AutoCrossbow/NoiseBlaster) e Sabin (Aura Bolt/Fire Dance/Suplex no Phantom Train!). Ao chegar no Floating Continent, ESPERE Shadow ate os ultimos 5 segundos.\n2. World of Ruin: Apos acordar com Celes, pegue a aeronave Falcon com Setzer e reuna seus amigos espalhados pelo mundo destruido (Edgar no castelo de Figaro, Sabin em Tzen, Cyan em Mt. Zozo, Terra em Mobliz, Locke na Phoenix Cave, Shadow na Caverna do Veldt e Coliseu).\n3. Equipe Espers estrategicamente antes de subir de nivel para ganhar bonus permanentes (+2 Magic Power / +2 Vigor) e ensine Ultima, Quick, Life 3 (Reraise) e X-Magic.\n4. Torre de Kefka: Monte 3 equipes equilibradas de 4 personagens para abrir os interruptores sincronizados e enfrentar os Deuses e Kefka.', 'A combinacao Gem Box (Soul of Thamasa) + Economizer (Celestriad) permite lancar DUAS magias Ultima por turno custando apenas 1 MP cada!'],
    ],
    tutoriais: [
      ['Tutorial de Sistema de Espers, Bonus de Level Up e Truque das Diagonais do Blitz', 'intermediario', 'Sistemas FFVI', '1. Espers: Equipar um Esper ensina magias usando AP ganho nas batalhas E concede bonus permanentes nos atributos toda vez que o personagem sobe de nivel.\n2. Segredo dos Blitz de Sabin no SNES: Se voce tiver dificuldade com diagonais (↙, ↘), saiba que o jogo aceita pressionar ← ou ↓ no lugar delas! Por exemplo, Aura Bolt funciona com ↓, ↓, ← + A e Bum Rush funciona com ←, ↑, ↑, →, →, ↓, ↓, ← + A!', 'Blitz: selecionar -> comandos no D-Pad -> A | Equipar Esper antes de subir de nivel'],
    ],
  },
  {
    slug: 'final-fantasy-iv',
    titulo: 'Final Fantasy IV',
    tipo_jogo: 'RPG',
    ano: 1991,
    dev: 'Square',
    pub: 'Square',
    jogadores: 1,
    descricao: 'Lancado como Final Fantasy II nos EUA, estreou o lendario sistema Active Time Battle (ATB) na serie com a redencao de Cecil (Dark Knight -> Paladin), Subterraneo e a Lua.',
    poderes: [
      ['Cecil / Rydia / Rosa / Kain / Edge', 'Habilidades de Classe (Jump, Summon, Pray, Throw)', 'habilidade', 'Kain: Jump (evita ataques no ar) | Rydia: Summon (Bahamut, Leviathan, Odin, Asura) | Edge: Throw (Fuma Shuriken / Excalibur)', 'Em combate (ATB)', 'Cada um dos 5 integrantes finais cumpre um papel tatico bem definido na batalha contra Zeromus.'],
    ],
    macetes: [
      ['Glitch de Duplicacao de Armas e Escudos (Excalibur / Masamune)', 'Durante qualquer batalha (Menu Item)', 'Controle 1', '1) Em combate abrir Item, selecionar um slot VAZIO | 2) Subir ate a arma/escudo equipado no personagem e selecionar | 3) Terminar a luta e desequipar o item no menu Equip', 'O item aparece duplicado (com "2") no inventario', 'Famoso truque da versao SNES que permite duplicar armas raras para vender ou arremessar com Edge!'],
      ['Summon Sylph sem Gastar MP', 'Menu de Magia de Rydia', 'Controle 1', 'Posicionar a invocacao Sylph no canto superior direito da lista de magias de Rydia (ou Rydia no ultimo slot conforme revisao)', 'Sylph cura o grupo e causa dano consumindo 0 MP', 'Economiza MP nas masmorras finais da Lua.'],
      ['Armadura Secreta Adamant Armor (Pink Tail)', 'Subterraneo da Lua (Sala B5 da Lunar Subterrane)', 'Controle 1', 'Usar item Sirens na pequena sala do andar B5 para enfrentar Pink Puffs ate dropar "Pink Tail" (1/64) e trocar na Caverna de Adamant (Terra)', 'Recebe a Adamant Armor (melhor armadura do jogo)', 'Concede defesa altissima e imunidade a quase todos os status negativos!'],
    ],
    detonados: [
      ['Detonado: Monte Ordeals (Paladin) -> Subterraneo -> Lua (Zeromus)', 1, 'Baron -> Mt. Ordeals -> Underworld -> Moon (Zeromus)', 'medio', '1. Mt. Ordeals: Na batalha contra o Dark Knight de Cecil, NAO ataque — apenas defenda (Parry) ate o teste terminar e Cecil tornar-se Paladin!\n2. Subterraneo (Underworld): Recupere a invocacao Sylph, visite a Terra dos Summons (Land of Summons) para enfrentar Asura (use Reflect/Wall nela para ela nao se curar!) e Leviathan.\n3. Lua: Derrote Bahamut na Lair of the Father usando Reflect/Wall no grupo inteiro para devolver o Mega Flare de volta contra ele!\n4. Chefe Final Zeromus: Use o Crystal no inventario no inicio da luta para revelar sua forma verdadeira; mantenha Rosa curando com Cure4 (Curaja), Cecil atacando, Kain em Jump, Rydia invocando Bahamut e Edge usando Throw.', 'O segredo de Asura e Bahamut e o feitico Wall (Reflect): reflete as curas de Asura para seu grupo e rebate o Mega Flare de Bahamut!'],
    ],
    tutoriais: [
      ['Tutorial de Formacao de Linha (Frente/Tras) e Sistema ATB', 'iniciante', 'Estrategia FFIV', 'Mantenha magos frageis (Rosa e Rydia) na fila de tras (Back Row) para reduzir pela metade o dano fisico sofrido, deixando Cecil, Kain e Edge na frente. Nas opcoes, voce pode ajustar a velocidade do ATB e o modo Wait para planejar magias com calma.', 'Menu Formation (Frente/Tras) | Wall/Reflect contra chefes magicos'],
    ],
  },
  {
    slug: 'super-mario-rpg',
    titulo: 'Super Mario RPG: Legend of the Seven Stars',
    tipo_jogo: 'RPG',
    ano: 1996,
    dev: 'Square',
    pub: 'Nintendo',
    jogadores: 1,
    descricao: 'Parceria historica entre Nintendo e Square no SNES (chip SA-1) misturando plataforma isometrica e RPG com Timed Hits, Geno, Mallow, Bowser no grupo e o chefe secreto Culex.',
    poderes: [
      ['Todos os Personagens', 'Timed Hits (Ataque e Defesa Cronometrados)', 'habilidade', 'Pressionar A (ou Y em especiais) no instante exato do impacto do golpe ou logo antes de ser atingido', 'Em todos os ataques e defesas', 'Aumenta drasticamente o dano (ate 2x) e permite zerar completamente o dano recebido de ataques fisicos!'],
      ['Mario', 'Super Jump (Desafio dos 100 Pulos)', 'combo_tecnica', 'Selecionar Super Jump (Y) e pressionar Y exatamente no momento em que Mario pisa no inimigo, ate 100 vezes seguidas', 'Recompensa em Monstro Town apos 30 e 100 pulos', 'Acertar 30 pulos seguidos rende o Attack Scarf; acertar 100 pulos seguidos rende o lendario Super Suit (+50 em tudo e imunidade a status!).'],
      ['Geno', 'Geno Whirl (9.999 de Dano em 1 Hit!)', 'tecnica_secreta', 'Selecionar Geno Whirl e pressionar Y exatamente quando o disco passa pelo inimigo (logo apos a 2ª faisca)', 'Funciona em inimigos comuns e no chefe Exor!', 'Quando cronometrado com perfeicao, causa instantaneos 9.999 pontos de dano — funcionando ate no chefe Exor!'],
    ],
    macetes: [
      ['Desbloquear o Super-Chefe Secreto Culex (Estilo Final Fantasy)', 'Moleville -> Monstro Town (Porta Trancada)', 'Controle 1', '1) Comprar Fireworks em Moleville e trocar com a garotinha pela Shiny Stone | 2) Levar a Shiny Stone ate a porta selada em Monstro Town', 'A porta abre revelando Culex com musica de Final Fantasy IV!', 'Libera o chefe secreto mais famoso do jogo; vence-lo concede o poderoso acessorio Quartz Charm.'],
      ['Conseguir a Arma e Armadura Secretas Lazy Shell', 'Bean Valley -> Nimbus Land -> Rose Town (Jardineiro)', 'Controle 1', '1) Pegar a Seed derrotando a planta gigante (Smilax) em Bean Valley | 2) Pegar o Fertilizer na beirada secreta a direita de Nimbus Land | 3) Entregar ambos ao jardineiro em Rose Town e subir o pe de feijao gigante', 'Dois baus no ceu contendo Lazy Shell (arma) e Lazy Shell (armadura)', 'A armadura Lazy Shell torna a Princesa Peach praticamente imortal contra Culex e Smithy!'],
    ],
    detonados: [
      ['Detonado: 7 Estrelas, Lazy Shell, Culex e Fabrica de Smithy', 1, 'Mushroom Kingdom -> 7 Star Pieces -> Culex -> Smithy', 'medio', '1. Melhor equipe de fim de jogo: Mario + Princesa Toadstool (Group Hug cura tudo e remove status!) + Geno (Geno Boost aumenta ataque e defesa em 50%).\n2. Antes de enfrentar Culex em Monstro Town, equipe a armadura Lazy Shell na Princesa Peach (ela toma apenas 1 de dano das magias dos cristais!) e foque em destruir primeiro os 4 Cristais (Vento, Agua, Terra, Fogo) antes de atacar Culex.\n3. Na Fabrica de Smithy, use Geno Boost logo no 1º turno e fique atento as 4 cabecas da 2ª forma de Smithy (especialmente a Cabeca de Mago e a de Tanque).', 'Sempre que subir de nivel, escolha o bonus de atributo certo: Magic para Mallow/Peach, Attack para Mario/Bowser/Geno (ou HP se estiver baixo).'],
    ],
    tutoriais: [
      ['Tutorial de Timed Hits, Bonus de Level Up e Baús Ocultos (Signal Ring)', 'iniciante', 'Mecanicas Super Mario RPG', 'Equipa o acessorio Signal Ring (obtido no inicio em Mushroom Kingdom): ele toca um som toda vez que voce entra em uma sala que contem um bau invisivel (ha 39 baus ocultos no jogo!).\nTreine o timing do botao A na defesa: bloquear no instante certo anula completamente ataques fisicos pesados.', 'A no impacto (Timed Hit ataque/defesa) | Y no momento certo (Especiais)'],
    ],
  },
  {
    slug: 'earthbound',
    titulo: 'EarthBound',
    tipo_jogo: 'RPG',
    ano: 1994,
    dev: 'Ape / HAL Laboratory',
    pub: 'Nintendo',
    jogadores: 1,
    descricao: 'Aclamado RPG contemporaneo (Mother 2 no Japao) estrelado por Ness, Paula, Jeff e Poo, celebre pelo humor unico, medidor rolante de HP, poderes PSI e a inesquecivel batalha contra Giygas.',
    poderes: [
      ['Ness / Paula / Poo', 'Poderes PSI (PK Rockin, PK Freeze, PK Starstorm, PSI Lifeup)', 'magia_item', 'Menu PSI em combate (PK Freeze e a magia mais eficiente em custo/dano contra chefes; PSI Shield bloqueia magias)', 'Possuir PP suficiente', 'Sistema psiquico caracteristico de EarthBound; PK Freeze frequentemente congela chefes fazendo-os perder o turno!'],
      ['Paula', 'Comando Pray (Orar — Obrigatorio contra Giygas)', 'tecnica_secreta', 'Selecionar "Pray" no menu de Paula repetidamente nas fases finais contra Giygas', 'Batalha final contra Giygas (Cave of the Past)', 'Unica forma de derrotar Giygas nas fases finais da batalha, convocando as preces de todos os amigos do planeta (e do proprio jogador!).'],
      ['Jeff', 'Multi Bottle Rockets (Armas de Engenheiro)', 'magia_item', 'Comprar Big / Multi Bottle Rockets (Deep Darkness / Summers) e usar no menu Goods', 'Apenas Jeff pode disparar Bottle Rockets', 'Uma unica Multi Bottle Rocket causa mais de 2.000 de dano instantaneo, eliminando quase qualquer chefe em 1 turno!'],
    ],
    macetes: [
      ['Arma Exclusiva Sword of Kings (Drop 1/128 para Poo)', 'Stonehenge Base (antes de derrotar o chefe Starman Deluxe!)', 'Controle 1', 'Derrotar inimigos Starman Super em Stonehenge Base repetidamente (chance 1/128) ANTES de vencer o chefe da base', 'Presente contendo a Sword of Kings (+30 Offense para Poo)', 'E a UNICA arma equipavel de Poo no jogo inteiro — se voce derrotar o chefe da base antes, os Starman Super somem para sempre!'],
    ],
    detonados: [
      ['Detonado: As 8 Melodias (Your Sanctuary) ate Giygas', 1, 'Onett -> Twoson -> Threed -> Fourside -> Summers -> Cave of the Past', 'medio', '1. Colete as 8 Melodias nos locais "Your Sanctuary" (Giant Step, Lilliput Steps, Milky Well, Rainy Circle, Magnet Hill, Pink Cloud, Lumine Hall e Fire Spring) para liberar Magicant e o enorme aumento de nivel/status de Ness!\n2. Dica em Fourside e Deep Darkness: Compre Multi Bottle Rockets para Jeff — elas transformam chefes dificeis como Master Belch, Carbon Dog e Diamond Dog em vitorias instantaneas.\n3. Batalha Final contra Giygas: Derrote Pokey primeiro; quando Giygas ficar instavel e ataques nao surtirem mais efeito, proteja Paula com PSI Shield / Lifeup e use o comando PRAY repetidamente ate o desfecho!', 'Em EarthBound voce vence inimigos fracos instantaneamente sem entrar em batalha (basta encostar neles no mapa quando seu nivel estiver alto!).'],
    ],
    tutoriais: [
      ['Tutorial do Medidor Rolante de HP (Rolling HP Meter)', 'iniciante', 'Mecanica Unica de EarthBound', 'A grande genialidade de EarthBound e que o dano NAO e descontado instantaneamente: os numeros de HP vao rolando como um hodometro! Mesmo que Ness tome um golpe mortal de 500 de dano, se voce encerrar a batalha ou lancar Lifeup rapidamente antes de o contador chegar a 0, ele sobrevive com a vida que restou!', 'Curar rapido (Lifeup) ou vencer o turno antes do contador de HP rolar ate 0'],
    ],
  },
  {
    slug: 'secret-of-mana',
    titulo: 'Secret of Mana',
    tipo_jogo: 'RPG',
    ano: 1993,
    dev: 'Square',
    pub: 'Square',
    jogadores: 3,
    descricao: 'Iconico RPG de acao em tempo real (Seiken Densetsu 2) com suporte para ate 3 jogadores simultaneos (Multitap), Ring Command, 8 armas forjaveis e 8 Espiritos Elementais.',
    poderes: [
      ['Randi / Primm / Popoi', 'Ataques Carregados (Niveis 1 a 8) e Ring Command', 'habilidade', 'Segurar B para carregar barra de energia da arma ate o nivel maximo forjado | X/Y abre o Ring Command circular', 'Com arma treinada e forjada no Watts', 'Cada nivel de carga libera animacoes especiais mais fortes (espada, lanca, chicote, machado, bumerangue, arco, dardo, luvas).'],
      ['Primm e Popoi', 'Magias dos 8 Espiritos Elementais (Undine, Gnome, Sylphid, Salamando, Shade, Lumina, Luna, Dryad)', 'magia_item', 'Abrir Ring Command -> Magia -> encadear feiticos em sequencia ("Chain Casting")', 'Apos resgatar os Espiritos nos templos', 'A partir dos niveis 7 e 8, as magias ganham animacoes especiais gigantescas de dano massivo!'],
    ],
    macetes: [
      ['Truque de Anular Dano Magico com Midge Mallet', 'Durante combate contra chefes magicos', 'Controle 1', 'Quando um chefe lancar uma magia devastadora sobre um aliado, usar o item Midge Mallet duas vezes nele para resetar os frames de impacto', 'Anula o dano da magia inimiga', 'Truque classico de speedrunners para sobreviver aos feiticos finais de Mana Fortress.'],
      ['Treinar Magias Gratis perto de Palácios e Pousadas', 'Palacio do Vento / Fogo / Neko', 'Controle 1', 'Lancar magias de cura/buff (Undine, Sylphid, Lumina) ou ataque repetidamente em salas proximas a pontos de restauracao gratuita de MP', 'Evolucao rapida ate nivel 8.99', 'Magias de nivel 7 e 8 derretem praticamente todos os chefes da segunda metade do jogo.'],
    ],
    detonados: [
      ['Detonado: 8 Sementes de Mana -> Pure Land -> Mana Fortress (Mana Beast)', 1, 'Potos -> 8 Palácios -> Pure Land -> Mana Fortress', 'medio', '1. Espere SEMPRE a barra de porcentagem de ataque voltar a 100% antes de golpear novamente — bater antes de 100% causa dano quase nulo!\n2. Mantenha sempre 4 Medical Herbs, 4 Cup of Wishes e 4 Faerie Walnuts no inventario.\n3. Chefe Final Mana Beast: Primm e Popoi devem lancar "Mana Magic" (Dryad) simultaneamente sobre a Espada de Randi para despertar a verdadeira Mana Sword — so assim seus golpes causam dano real a Mana Beast!', 'Use a magia Lunar Magic (Lumina/Luna) e Cure Water de Primm constantemente para manter os 3 herois vivos nos chefes da Pure Land.'],
    ],
    tutoriais: [
      ['Tutorial da Barra de 100%, Ring Command e Forja com Watts', 'iniciante', 'Combate Secret of Mana', 'Em Secret of Mana, cada ataque zera sua barra de vigor para 0%: aguarde recarregar ate 100% antes do proximo golpe. Sempre que pegar um Weapon Orb de um chefe, leve-o ao ferreiro Watts para aumentar o nivel maximo de carga daquela arma.', 'B (Atacar / Segurar para carregar) | Y/X (Ring Command) | Select (Trocar heroi)'],
    ],
  },
  {
    slug: 'goof-troop',
    titulo: 'Goof Troop',
    tipo_jogo: 'ação/aventura',
    ano: 1993,
    dev: 'Capcom',
    pub: 'Capcom',
    jogadores: 2,
    descricao: 'Adorado classico cooperativo da Capcom (tambem criado por Shinji Mikami) com Pateta e Max resolvendo enigmas de blocos, gancho e bombas na Ilha dos Piratas para salvar Bafo e Bafinho.',
    poderes: [
      ['Pateta e Max', 'Chutar Blocos, Arremessar Barris e Gancho (Hookshot)', 'habilidade', 'Y (Pegar/Jogar objetos ou usar item equipado) | A (Chutar blocos de estrela ate os interruptores)', 'Durante a exploracao', 'O Hookshot atravessa abismos puxando itens, atordoa piratas e cria pontes sobre pinos!'],
    ],
    macetes: [
      ['Passwords de Todas as 5 Fases (Frutas e Diamantes)', 'Menu Principal -> Password', 'Controle 1', 'Fase 2 (Vila): Banana - Diamante Vermelho - Cereja - Banana - Cereja | Fase 3 (Castelo Assombrado): Cereja - Diamante Vermelho - Diamante Azul - Cereja - Banana | Fase 4 (Caverna): Diamante Vermelho - Cereja - Diamante Azul - Diamante Azul - Diamante Vermelho | Fase 5 (Navio Pirata): Banana - Cereja - Diamante Azul - Diamante Vermelho - Banana', 'Carrega direto na fase escolhida', 'Todos os passwords oficiais de 5 simbolos da versao SNES de Goof Troop.'],
    ],
    detonados: [
      ['Detonado das 5 Areas da Ilha dos Piratas ate o Capitao Keelhaul Pete', 1, 'Praia -> Vila -> Castelo -> Caverna -> Navio Pirata', 'medio', '1. Nos enigmas de blocos com estrela, pense de tras para frente: nunca empurre um bloco contra a parede se nao puder mais chuta-lo para a direcao do interruptor!\n2. Em 2 jogadores, cada um pode carregar 1 item (ex: Pateta com Hookshot e Max com Sino/Vela) para evitar idas e voltas.\n3. Chefe Final (Keelhaul Pete): Desvie dos tiros de canhao, pegue os barris/bombas que caem no conves e arremesse contra o chefe quando ele parar para rir.', 'No modo 1 jogador, voce pode carregar 2 itens ao mesmo tempo (trocando com X/L/R), enquanto no 2P cada jogador carrega 1 item.'],
    ],
    tutoriais: [
      ['Tutorial de Itens (Sino, Gancho, Vela, Pa) e Cooperativo', 'iniciante', 'Enigmas Goof Troop', 'Cada ferramenta tem papel essencial: a Pa (Shovel) cava tesouros e segredos marcados no chao; o Sino (Bell) atrai crocodilos e piratas para longe ou para armadilhas; a Vela (Candle) ilumina salas escuras; o Gancho (Hookshot) atravessa buracos e atordoa inimigos.', 'Y (Usar item / Pegar / Jogar) | A (Chutar bloco) | L/R (Trocar item no 1P)'],
    ],
  },
  {
    slug: 'zombies-ate-my-neighbors',
    titulo: 'Zombies Ate My Neighbors',
    tipo_jogo: 'ação',
    ano: 1993,
    dev: 'LucasArts',
    pub: 'Konami',
    jogadores: 2,
    descricao: 'Cultuado jogo cooperativo da LucasArts com 48 fases + bonus homenageando filmes de terror (zumbis, bebês gigantes, mumias, motosserras e discos voadores) e vasto arsenal criativo.',
    poderes: [
      ['Zeke e Julie', 'Arsenal Anti-Monstros (Pistola d\'Agua, Bazuca, Talheres de Prata, Cruz, Pocao Monstro)', 'magia_item', 'Y (Atirar arma selecionada) | X (Usar item especial) | L/R (Trocar arma/item) | B (Radar de vizinhos)', 'Conforme coleta itens pelo mapa', 'Cada monstro tem fraqueza especifica: Lobisomens morrem facil para Talheres de Prata; Bebes Gigantes para Bazuca/Pocao Monstro; Bolhas para Extintor de Incendio!'],
    ],
    macetes: [
      ['Passwords de Fases Bonus Secretas e Fase dos Creditos', 'Menu Principal -> Password', 'Controle 1', 'Bonus Secretos: BCDF ou GYLM | Fase Secreta dos Creditos (Escritorio LucasArts + Purple Tentacle): XWJR', 'Inicia fases secretas repletas de armas ou a fase dos desenvolvedores', 'A fase secreta XWJR coloca Zeke e Julie dentro do escritorio da LucasArts enfrentando o Tentaculo Roxo de Maniac Mansion!'],
      ['Passwords de Fases (com 10 Vizinhos Salvos)', 'Menu Principal -> Password', 'Controle 1', 'Fase 5: XHRS (ou CYZQ) | Fase 9: WBGR | Fase 13: CFGY | Fase 17: KKYM | Fase 21: BXBS', 'Salta para marcos da campanha mantendo todos os 10 vizinhos', 'Facilita avançar pelas 48 fases sem perder o progresso.'],
      ['Easter Egg no Logo da LucasArts', 'Tela inicial do Logo LucasArts', 'Controle 1', 'Pressionar L (grito humano) ou R (latido de cachorro)', 'Efeitos sonoros secretos tocam na abertura', 'Segredo sonoro escondido pela equipe da LucasArts.'],
    ],
    detonados: [
      ['Detonado de Sobrevivencia: Fraquezas dos Chefes e Economia de Armas', 1, '48 Fases + 7 Bonus -> Dr. Tongue e Aranha Gigante', 'dificil', '1. Ative o Radar (B) frequentemente para priorizar vizinhos cercados por monstros antes que sejam eliminados (cada vizinho perdido reduz o total disponivel na fase seguinte!).\n2. NUNCA desperdice Bazucas, Pocoes Monstro ou Caixas de Pandora em zumbis comuns — guarde-as para o Bebe Gigante (Fase 4), Vermes Gigantes (Fase 12), Mumias e a Aranha Gigante final (Fase 48).\n3. Use a Bazuca tambem para quebrar paredes e cercas de madeira, criando atalhos imediatos ate vizinhos presos.', 'As latas de refrigerante (Soda Cans) explodem paredes rachadas e destroem grupos inteiros de mumias e vampiros!'],
    ],
    tutoriais: [
      ['Tutorial de Radar, Fraquezas de Monstros e Chaves Esqueleto', 'iniciante', 'Sobrevivencia', 'Fique atento as Chaves Esqueleto (Skeleton Keys): elas abrem portas com caveira escondendo salas de armas pesadas e passagens bonus. Sempre que encontrar um trampolim ou Pocao Monstro, guarde para atravessar lagos ou vencer chefes gigantes sem levar dano.', 'Y (Arma) | X (Item) | B (Ligar/Desligar Radar) | L/R (Alternar arsenal)'],
    ],
  },
  {
    slug: 'star-fox',
    titulo: 'Star Fox',
    tipo_jogo: "shoot 'em up",
    ano: 1993,
    dev: 'Nintendo EAD / Argonaut Software',
    pub: 'Nintendo',
    jogadores: 1,
    descricao: 'Revolucionario shooter espacial 3D usando o primeiro chip Super FX no SNES, com 3 rotas de dificuldade (Level 1, 2 e 3), equipe Star Fox (Fox, Falco, Peppy, Slippy) e a fase surreal secreta Out of This Dimension!',
    poderes: [
      ['Arwing (Fox McCloud)', 'Barrel Roll (Defletor de Tiros), Boost, Freio e Nova Bomb', 'habilidade', 'Dois toques rapidos em L ou R (Barrel Roll — rebate tiros!) | Y (Laser) | A (Nova Bomb) | X (Boost/Turbo) | B (Freio)', 'Em voo espacial/planetario', 'O Barrel Roll deflete lasers inimigos; combinar Boost e Freio permite atravessar portas fechando e desviar de chefes.'],
    ],
    macetes: [
      ['Acessar a Fase Secreta "Out of This Dimension" (Dimensao Surreal)', 'Rota Level 3 (Asteroide -> Segundo Asteroide gigante com rosto)', 'Controle 1', 'Na Rota 3 (Asteroide), atirar no grande asteroide isolado com rachadura/rosto ate surgir o passaro espacial e atravessar o portal que aparece', 'Arwing entra em uma dimensao psicodelica com musica unica e chefe slot-machine!', 'Desbloqueia o famoso nivel secreto "Out of This Dimension" — vencer o chefe caca-niquel libera um final secreto unico (sem sair para Venom)!'],
      ['Atalho do Buraco Negro (Black Hole Warp)', 'Rota Level 1 (Asteroide) -> Atirar nos 3 asteroides giratorios em sequencia', 'Controle 1', 'Na Rota 1 (Asteroid), destruir os asteroides especiais alinhados na zona final para abrir o portal do Buraco Negro', 'Transporta a equipe para o Black Hole com 3 aneis de warp (para Rota 2, Rota 3 ou direto para Venom!)', 'Permite saltar entre rotas ou cortar caminho diretamente para o planeta final Venom.'],
    ],
    detonados: [
      ['Detonado das 3 Rotas (Level 1, 2 e 3) ate o Cerebro de Andross', 1, 'Corneria -> 3 Rotas -> Venom (Andross)', 'medio', '1. Proteja seus companheiros (Falco, Peppy e Slippy) quando eles pedirem ajuda — manter a equipe viva garante suporte contra inimigos e pontuacao alta.\n2. Colete dois icones de Twin Blaster para obter o poderoso Laser Duplo/Hiper Laser (mas cuidado: se sua asa quebrar batendo em paredes, voce perde o upgrade!).\n3. Chefe Final Andross (Venom): Destrua os dois olhos da mascara poligonal, esquive das placas voadoras nas extremidades da tela e dispare continuamente dentro da boca/nucleo cubico quando ela abrir.', 'Pressione Select durante o voo para alternar entre a camera externa da nave e a visao em primeira pessoa (Cockpit) — mais facil para desviar dentro de tuneis!'],
    ],
    tutoriais: [
      ['Tutorial de Barrel Roll, Protecao das Asas e Visao Cockpit', 'iniciante', 'Pilotagem Arwing', '1. Sempre de dois toques rapidos em L ou R quando tiros inimigos vierem em sua direcao: o Barrel Roll rebate os disparos.\n2. Evite raspar as pontas das asas em pilares ou paredes — perder uma asa reduz sua estabilidade e remove o Twin Blaster (voce pode consertar asas pegando o icone verde de reparo).', 'L/R (Inclinar) | L, L ou R, R (Barrel Roll) | X (Turbo) | B (Freio) | Select (Camera)'],
    ],
  },
  {
    slug: 'top-gear-2',
    titulo: 'Top Gear 2',
    tipo_jogo: 'corrida',
    ano: 1993,
    dev: 'Gremlin Graphics',
    pub: 'Kemco',
    jogadores: 2,
    descricao: 'Sequencia de enorme sucesso no Brasil e no mundo, adicionando loja de upgrades (motor, cambio, pneus de chuva/seco, armadura e nitro), danos no carro, mudanca climatica e 16 paises.',
    poderes: [
      ['Carro Customizavel', 'Nitro e Troca de Marcha / Upgrades da Loja', 'habilidade', 'Acionar Nitro (Y/L) nas retas | Comprar upgrades de Motor, Cambio, Pneus Seco/Chuva e Armadura entre corridas', 'Com dinheiro ganho nas posicoes e sacos de "$" na pista', 'Evolui gradualmente o carro para suportar pistas molhadas, neve e adversarios muito mais velozes.'],
    ],
    macetes: [
      ['Password Carro 100% Equipado (Max Upgrades no Inicio)', 'Menu Principal -> Continue Game', 'Controle 1', '4N85 BJR6 6HJ5 8#H65 RNM##', 'Inicia na Australasia com o carro totalmente tunado e muito dinheiro', 'Permite começar a campanha ja no limite maximo de motor, cambio, pneus, armadura e nitro!'],
      ['Truque de Escolher Qualquer Pais com Carro 100% Tunado', 'Continue Game -> Pausa -> Continue Country', 'Controle 1', '1) Usar o password 4N85 BJR6 6HJ5 8#H65 RNM## e iniciar a corrida | 2) Pausar e apertar L + R + Start | 3) Ir em Continue Country, escolher qualquer pais e apertar A ("Invalid Password" -> Start) | 4) Voltar em Continue Game e iniciar', 'Carrega o pais escolhido mantendo o carro 100% equipado', 'Famoso macete de memoria do cartucho para correr em qualquer um dos 16 paises com upgrade maximo.'],
    ],
    detonados: [
      ['Detonado da Loja de Upgrades e 16 Paises (64 Pistas)', 1, 'Australasia ate USA (16 Paises)', 'medio', '1. Prioridade de compra na loja: (1) Pneus de Chuva/Seco conforme o clima da proxima pista (sempre confira o icone de previsao do tempo!); (2) Motor (Engine) e Cambio (Gearbox) para velocidade maxima; (3) Armadura para resistir a batidas no trafego.\n2. Colete os icones "N" (Nitro extra), "$" (Dinheiro) e "S" (Speed Boost) espalhados pelas pistas.\n3. Em pistas de neve ou chuva forte, reduza antes das curvas fechadas se ainda nao tiver comprado os pneus Wet Weather de nivel mais alto.', 'Se o carro sofrer muito dano na barra de armadura, sua velocidade maxima cai drasticamente — evite colisoes traseiras no trafego.'],
    ],
    tutoriais: [
      ['Tutorial de Clima, Pneus e Economia de Nitro em Top Gear 2', 'iniciante', 'Estrategia Top Gear 2', 'Diferente do primeiro Top Gear, em Top Gear 2 NAO existe parada de Pit Stop para gasolina — em vez disso voce gerencia a integridade da Armadura e escolhe entre pneus de pista seca ou molhada antes de cada pais.', 'L + R + Start pausado (Voltar ao menu) | Conferir clima antes de comprar pneus'],
    ],
  },
  {
    slug: 'top-gear-3000',
    titulo: 'Top Gear 3000',
    tipo_jogo: 'corrida',
    ano: 1995,
    dev: 'Gremlin Interactive',
    pub: 'Kemco',
    jogadores: 4,
    descricao: 'Corrida futurista interplanetaria usando o chip DSP-4 no SNES, com suporte para ate 4 jogadores em tela dividida, bifurcacoes nas pistas, Warp Drive, Jump, Magnet e nave alienigena secreta.',
    poderes: [
      ['Nave/Carro Futurista', 'Habilidades Especiais (Jump, Warp, Attractor/Magnet, Boost)', 'habilidade', 'Comprar modulos na oficina: Jump (pula obstaculos/rivais), Warp (teleporta para frente!), Attractor (puxa energia/rivais)', 'Apos comprar na oficina entre planetas', 'Transforma completamente as corridas interplanetarias, permitindo saltar sobre adversarios e usar Warp nas retas!'],
    ],
    macetes: [
      ['Passwords: 1 Milhao de Creditos e Supercarro Alienigena', 'Championship -> Password', 'Controle 1', '1 Milhao de Creditos: WJMR BCPR 22T1 BPL0 112 | Supercarro Alienigena (pecas ocultas!): 0MD1 LFJ6 QW86 KR16 L68', 'Inicia com fortuna ou com o carro alienigena secreto', 'Desbloqueia o lendario carro alienigena com cores especiais e desempenho acima do limite normal!'],
      ['Codigos de Palavras (Sound Test, Creditos e Musica Relaxante)', 'Championship -> Password', 'Controle 1', 'INFODATA (Sound Test e selecao de circuitos) | DISPLAY CREDITS (Creditos) | RELAX (Trilha especial)', 'Menus ocultos / efeitos liberados', 'Codigos escondidos pela equipe da Gremlin no menu de passwords.'],
    ],
    detonados: [
      ['Detonado da Galaxia: Bifurcacoes, Faixas de Recarga e Upgrades', 1, '47 Pistas em 12 Sistemas Planetarios', 'medio', '1. Diferente do primeiro Top Gear, voce recarrega combustivel/energia passando por cima das faixas luminosas azuis/verdes na pista — nao perca essas faixas em corridas longas!\n2. Compre o modulo JUMP assim que possivel para pular sobre carros lentos e obstaculos sem perder velocidade, e depois evolua para o WARP DRIVE.\n3. Fique atento as placas de bifurcacao (exclusivas gracas ao chip DSP-4): alguns caminhos sao mais curtos, enquanto outros oferecem faixas extras de recarga.', 'Para jogar em 4 jogadores simultaneos na mesma tela (raridade no SNES!), conecte o acessorio Super Multitap.'],
    ],
    tutoriais: [
      ['Tutorial de Faixas de Energia e Modulos Futuristas', 'iniciante', 'Sistemas Top Gear 3000', 'Na oficina, lembre-se de que cada peca tem niveis de evolucao (Motor, Cambio, Pneus, Armadura e Arma/Especial). Equilibrar Motor + Pneus garante curvas estaveis mesmo acima de 500 km/h nos planetas finais.', 'Password: WJMR BCPR 22T1 BPL0 112 (1 Milhao) | INFODATA (Sound Test)'],
    ],
  },
  {
    slug: 'rock-n-roll-racing',
    titulo: "Rock n' Roll Racing",
    tipo_jogo: 'corrida',
    ano: 1993,
    dev: 'Silicon & Synapse (Blizzard)',
    pub: 'Interplay',
    jogadores: 2,
    descricao: 'Classico cult de combate veicular isometrico criado pela Blizzard com trilha de rock classico (Black Sabbath, Deep Purple, Steppenwolf), narrador Larry "Supermouth" Huffman e o piloto secreto Olaf!',
    poderes: [
      ['Todos os Veiculos', 'Armas Frontais, Minas Traseiras e Nitro/Jump', 'habilidade', 'Y (Disparar arma frontal — Plasma/Misseis) | X (Soltar Mina/Oleo atras) | A (Nitro ou Salto Jump conforme o carro)', 'Recarregam automaticamente a cada nova volta!', 'Cada volta concluida recarrega todas as cargas de armas, minas e nitro — use-as agressivamente antes de cruzar a linha de chegada!'],
    ],
    macetes: [
      ['Desbloquear o Piloto Secreto Olaf (de The Lost Vikings)', 'Tela de Selecao de Piloto', 'Controle 1', 'Segurar L + R + Select simultaneamente e mover o D-Pad alem dos pilotos normais (destacar Tarquinn e apertar → segurando L + R + Select)', 'Olaf aparece com todos os atributos aprimorados!', 'Libera o viking Olaf com +1 em Velocidade, Aceleracao, Pulo e Curva — o melhor piloto do jogo!'],
    ],
    detonados: [
      ['Detonado das Divisoes Planetarias: Chem VI ate Inferno', 1, 'Chem VI -> Drakonis -> Bogmire -> New Mojave -> NHO -> Inferno', 'medio', '1. Comece escolhendo Olaf (usando o codigo L + R + Select) ou Snake Sanders/Jake Badlands.\n2. Ordem de carros recomendada: junte dinheiro para trocar o Marauder pelo Dirt Devil, depois Air Blade (pula obstaculos!) e finalmente o Havac (flutua sobre terrenos dificeis!).\n3. Em toda corrida, gaste TODOS os seus tiros, minas e nitros antes de cruzar a linha de chegada, pois eles sao 100% recarregados na volta seguinte!\n4. Junte pontos suficientes para subir da Divisao B para a Divisao A em cada planeta e avançar ate Inferno.', 'Alem de vencer corridas, destruir adversarios ("is in another time zone!") rende dinheiro bonus extra para tunar seu carro mais rapido!'],
    ],
    tutoriais: [
      ['Tutorial de Upgrade de Carros e Regra da Recarga por Volta', 'iniciante', 'Estrategia Rock n Roll Racing', 'Nunca guarde Nitro ou Armas de uma volta para outra: ao passar pela linha de largada, todo seu estoque e restaurado ao maximo! Priorize comprar primeiro Motor, Pneus e Nitro antes de gastar tudo em armadura.', 'Selecao de Piloto: L + R + Select + → (Olaf) | Y (Arma) | X (Mina) | A (Nitro/Jump)'],
    ],
  },
  {
    slug: 'biker-mice-from-mars',
    titulo: 'Biker Mice from Mars',
    tipo_jogo: 'corrida',
    ano: 1994,
    dev: 'Konami',
    pub: 'Konami',
    jogadores: 2,
    descricao: 'Corrida isometrica frenetica da Konami baseada no desenho Esquadrao Marte (Throttle, Modo, Vinnie, Limburger, Greasepit e Karbunkle), com armas, upgrades e modo Super Hard secreto.',
    poderes: [
      ['Throttle / Modo / Vinnie / Viloes', 'Ataques Especiais de Cada Piloto e Turbo', 'habilidade', 'Y (Usar arma/ataque especial — ex: Modo dispara misseis, Vinnie gira em chamas, Throttle derruba com pancada lateral) | B (Acelerar) | A (Frear)', 'Cargas ganhas por volta / upgrades na oficina', 'Cada piloto possui arma exclusiva e dirigibilidade propria; Vinnie e o favorito pela velocidade e ataque giratorio 360°.'],
    ],
    macetes: [
      ['Desbloquear Dificuldade Super Hard', 'Tela de Titulo Principal', 'Controle 2', 'No Controle 2 pressionar: ↑, X, ←, Y, ↓, B, →, A, ↑, X', 'Risada/som confirma o desbloqueio', 'Libera a dificuldade secreta Super Hard na tela de selecao de dificuldade!'],
      ['Largada Turbo (Turbo Start)', 'Contagem regressiva da largada', 'Controle 1', 'Quando a contagem chegar em "1" / "GO!", apertar B rapidamente varias vezes', 'A moto dispara na frente como se usasse nitro', 'Garante lideranca imediata nas curvas iniciais da corrida.'],
    ],
    detonados: [
      ['Detonado da Oficina de Charley e Temporadas de Corrida', 1, 'Main Race (5 Temporadas / 30 Corridas)', 'medio', '1. Entre as corridas, visite a oficina de Charley para investir o dinheiro em Engine (Motor), Tires (Pneus — essencial para nao derrapar no gelo e lama!), Armor e Weapon.\n2. Fique atento aos terremotos e raios que caem na pista nas temporadas avancadas, observando a sombra no chao.\n3. Use o dinheiro das primeiras corridas para melhorar Pneus e Motor antes de maximizar o numero de cargas de arma.', 'Em 2 jogadores, o modo Battle Race permite duelos diretos de eliminacao usando armas e colisoes.'],
    ],
    tutoriais: [
      ['Tutorial de Escolha de Piloto (Throttle, Modo, Vinnie) e Curvas Isometricas', 'iniciante', 'Pilotagem', 'Os 6 personagens tem perfis distintos:\n- Vinnie: Excelente velocidade e ataque giratorio facil de acertar.\n- Modo: Otimos misseis teleguiados frontais e boa resistencia.\n- Throttle: Muito equilibrado em curvas e aceleracao.\nAperte o botao de direcao suavemente nas curvas de 90° em vez de segurar ate o fim para nao bater nos muros.', 'Titulo (Controle 2): ↑, X, ←, Y, ↓, B, →, A, ↑, X (Super Hard)'],
    ],
  },
  {
    slug: 'super-bomberman-2',
    titulo: 'Super Bomberman 2',
    tipo_jogo: 'ação',
    ano: 1994,
    dev: 'Produce!',
    pub: 'Hudson Soft',
    jogadores: 4,
    descricao: 'Classico explosivo da Hudson Soft no SNES com campanha contra os 5 Dastardly Bombers (Magnet, Golem, Pretty, Brain e Plasma Bomber), Battle Mode para 4 jogadores e passwords de poder maximo.',
    poderes: [
      ['Bomberman', 'Chutar Bombas, Luva de Arremesso e Detonador Remoto', 'habilidade', 'A (Colocar bomba) | B (Detonar bomba com Controle Remoto ou parar bomba chutada!) | A novamente sobre bomba (Arremessar com Luva)', 'Apos coletar os power-ups nas caixas', 'Permite lancar bombas por cima de muros, chutar bombas contra chefes e controlar o momento exato da explosao!'],
    ],
    macetes: [
      ['Passwords de Mundos com Poder Maximo (Full Power-Ups!)', 'Menu Principal -> Password', 'Controle 1', 'Mundo 1-1 (Full Power): 1111 | Mundo 2-1 (Full Power): 5462 (normal: 4361) | Mundo 3-1 (Full Power): 6763 (normal: 3903) | Mundo 4-1 (Full Power): 8784 (normal: 9564) | Mundo 5-1 (Full Power): 6925 (normal: 7735)', 'Inicia o mundo escolhido com fogo maximo, bombas maximas e detonador!', 'Os codigos de 4 digitos facilitam muito zerar os 5 mundos da campanha.'],
      ['Modo Sudden Death no Battle Mode e Cores Alternativas', 'Tela de Password / Selecao de Personagem', 'Controle 1', 'Password: 5656 (Ativa Sudden Death no Battle Mode) | Pressionar Select na selecao de personagem (Muda cor)', 'Modificador ativo no Battle Mode', 'Deixa as partidas multiplayer de 4 jogadores ainda mais caoticas!'],
    ],
    detonados: [
      ['Detonado dos 5 Mundos contra os Five Dastardly Bombers', 1, 'Magnet, Golem, Pretty, Brain e Plasma Bomber -> G. Gung', 'medio', '1. Em cada fase voce precisa destruir todas as maquinas geradoras de luz vermelha para abrir a porta de saida (nao basta apenas matar inimigos!).\n2. Cada chefe possui duas formas: primeiro o Bomber rival (em arena de duelo) e em seguida sua maquina gigante.\n3. Contra Plasma Bomber (Mundo 5), mantenha distancia das explosoes eletricas em cruz e use a Luva ou Chute de Bombas para acertar a maquina sem ficar encurralado.', 'Use o password 1111 se quiser jogar a campanha desde a 1ª fase ja equipado com poder maximo!'],
    ],
    tutoriais: [
      ['Tutorial de Armadilhas e Sobrevivencia no Battle Mode (4 Jogadores)', 'iniciante', 'Taticas Bomberman', 'No Battle Mode, nunca corra cegamente atras de caveiras (Skulls) — elas aplicam maldicoes (como soltar bombas sem parar ou inverter controles), mas voce pode passar a maldicao para outro jogador encostando nele! Quando o tempo ficar abaixo de 1 minuto, fique perto do centro para nao ser esmagado pelos blocos que fecham a arena.', 'A (Bomba) | B (Detonar/Parar bomba chutada) | Password 5656 (Sudden Death)'],
    ],
  },
  {
    slug: 'super-punch-out',
    titulo: 'Super Punch-Out!!',
    tipo_jogo: 'esporte',
    ano: 1994,
    dev: 'Nintendo IRD',
    pub: 'Nintendo',
    jogadores: 2,
    descricao: 'Iconico boxe arcade da Nintendo no SNES com 16 lutadores em 4 circuitos (Minor, Major, World e Special Circuit), barra de Super Punch e um lendario modo secreto de 2 Jogadores descoberto decadas depois!',
    poderes: [
      ['Boxeador', 'Jabs, Ganchos no Corpo/Rosto e Super Punch (Rapid / Knockout)', 'habilidade', 'Y (Esquerda) | B (Direita) | ↑ + Y/B (Rosto) | A (Super Punch / Rapid Punches quando barra cheia) | ←/→ (Esquivar) | ↓ (Abaixar/Bloquear)', 'Barra amarela/vermelha de Super cheia', 'Acertar sequencias sem levar dano enche a barra de Super, liberando socos devastadores que nocauteiam adversarios em segundos!'],
    ],
    macetes: [
      ['Modo Secreto de 2 Jogadores (Controlar o Adversario!)', 'Tela de Titulo -> Tela de Informacoes do Lutador', 'Controle 1 e 2', '1) Na Tela de Titulo, segurar Y + R no Controle 2 e apertar Start no Controle 1 (abre Free Match com todos os 16 lutadores) | 2) Escolher um oponente; na tela de ficha dele, segurar B + Y no Controle 2 e apertar A ou Start no Controle 1', 'Jogador 2 assume o controle direto do boxeador adversario!', 'Lendario segredo descoberto oficialmente apenas em 2022 (28 anos apos o lancamento do SNES)!'],
      ['Sound Test e Ver Creditos Antecipadamente', 'Logo Nintendo / Menu Free Match', 'Controle 1 e 2', 'Sound Test: segurar L + R no Controle 2 no logo da Nintendo | Creditos: no Free Match destacar Super Macho Man, segurar L + → no Controle 1 e apertar Start', 'Abre menu de som ou creditos finais', 'Permite ouvir toda a trilha e efeitos de voz do cartucho.'],
    ],
    detonados: [
      ['Detonado dos 4 Circuitos: Minor, Major, World e Special Circuit (Nick Bruiser)', 1, '16 Lutadores -> Hoy Quarlow -> Rick Bruiser -> Nick Bruiser', 'dificil', '1. Para liberar o Special Circuit (Narcis Prince, Hoy Quarlow, Rick Bruiser e Nick Bruiser), voce precisa vencer os 3 primeiros circuitos (Minor, Major e World) SEM perder nenhuma luta!\n2. Dicas dos chefes finais:\n   - Narcis Prince: Ele fica furioso se voce acertar o rosto bonito dele — explore golpes no corpo primeiro ou contra-ataque o combo furioso dele!\n   - Hoy Quarlow: Bloqueie os golpes de bastao e contra-ataque imediatamente no rosto.\n   - Rick e Nick Bruiser: Observe o brilho/movimento dos ombros para abaixar (↓) no gancho alto e esquivar lateralmente no uppercut; use Super Punches para derrubar Nick Bruiser rapidamente.', 'No Time Attack, contra Gabby Jay e Bear Hugger e possivel conseguir nocautes em menos de 10 segundos acertando contra-ataques perfeitos!'],
    ],
    tutoriais: [
      ['Tutorial de Contra-Ataque (Counter) e Barra de Super Punch', 'intermediario', 'Boxe em Super Punch-Out!!', 'Acertar um adversario no exato instante antes de o golpe dele conectar gera um "Counter" que atordoa o rival e enche rapidamente sua barra de Super!\nManter A pressionado com a barra cheia desfere uma saraivada de Rapid Punches; tocar A solta um unico Super Uppercut de nocaute.', 'Y/B (Socos) | ↑ + Y/B (Rosto) | A (Super Punch) | ←/→/↓ (Esquivas)'],
    ],
  },
  {
    slug: 'harvest-moon',
    titulo: 'Harvest Moon',
    tipo_jogo: 'simulação',
    ano: 1996,
    dev: 'Amccus',
    pub: 'Natsume',
    jogadores: 1,
    descricao: 'Precursor dos simuladores de fazenda (Bokujou Monogatari) no SNES, onde voce tem 2,5 anos para restaurar a fazenda do avo, plantar, criar gado, encontrar Power Berries e construir uma familia.',
    poderes: [
      ['Fazendeiro', 'Ferramentas Douradas (Super Tools) e Power Berries', 'habilidade', 'Desbloquear Super Hoe, Super Sickle, Super Axe, Super Hammer, Sprinkler e coletar as 10 Power Berries para aumentar o vigor maximo', 'Ao longo das estacoes e eventos da montanha', 'Reduz drasticamente o gasto de energia e tempo diario, permitindo cuidar de plantacoes gigantes antes do anoitecer.'],
    ],
    macetes: [
      ['Truque das 18:00 (Tempo Congelado a Noite!)', 'Qualquer noite na fazenda ou montanha', 'Controle 1', 'Apos as 18:00 (6 PM), o relogio do jogo PARA de avancar! Voce pode capinar, plantar, regar, cortar madeira e usar a fonte termal infinitamente na mesma noite!', 'O relogio permanece parado ate voce dormir', 'Estrategia fundamental de Harvest Moon (SNES): faca todas as vendas antes das 17:00 e use a noite infinita + fonte termal na montanha para limpar toda a fazenda e plantar!'],
      ['Localizacao de Power Berries Secretas', 'Fazenda, Montanha e Festivais', 'Controle 1', 'Cavar na fazenda (varias enterradas) | Jogar um peixe grande na lagoa do pescador | Plantar no inverno | Trocar galinha no evento do mascote | Quebrar a pedra na montanha apos o terremoto do 2º verao', 'Cada Power Berry aumenta permanentemente a barra de estamina', 'Coletar todas as 10 Power Berries maximiza sua energia e pontuacao na avaliacao final.'],
    ],
    detonados: [
      ['Detonado dos 2,5 Anos para o Melhor Final (Avaliacao Perfeita)', 1, 'Primavera Ano 1 ate Verao Ano 3 (Avaliacao do Pai)', 'medio', '1. Ano 1 (Primavera): Use a noite infinita (apos as 18:00) + a Fonte Termal (Hot Spring) na montanha para limpar toda a fazenda, cortar tocos e plantar Nabos (Turnips) e Batatas (Potatoes).\n2. Plante GRAMA (Grass) cedo no pasto: ela e perene e alimenta vacas automaticamente, poupando fortunas em racao.\n3. Casamento (Ann, Ellen, Eve, Maria ou Nina): De presentes favoritos diariamente (bolos, frutas, ovos, flores) e participe dos festivais; amplie a casa duas vezes para casar e ter filhos antes do final do 3º verao.\n4. Cuide diariamente do cachorro (afasta lobos) e do cavalo (serve como caixa de envio movel!).', 'Sempre entregue as colheitas na caixa de envio ANTES das 17:00 (5 PM), quando o cobrador passa!'],
    ],
    tutoriais: [
      ['Tutorial de Estacoes, Grama Perene e Melhor Forma de Ganhar Dinheiro', 'iniciante', 'Gestao da Fazenda', '1. Primavera: Batatas e Nabos.\n2. Verao: Tomates e Milho (colheitas continuas que crescem varias vezes sem replantar!).\n3. Outono/Inverno: Foque em ovos de galinha, leite de vaca e madeira para ampliar a casa.\nSempre fale e escove o cavalo e as vacas todos os dias para obter leite Grande (Large Milk) e coracoes maximos.', 'Y (Usar ferramenta) | A (Pegar/Interagir) | B (Correr/Guardar) | Select (Trocar ferramenta)'],
    ],
  },
];
