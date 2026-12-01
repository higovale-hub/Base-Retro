# Base de Dados MySQL, Aplicativo Retrô & Planilhas — Super Nintendo (SNES) e PlayStation 1 (PS1)

Base de dados relacional em **MySQL 8.0+ (`utf8mb4`)**, **aplicativo web retrô multi-console** e planilhas prontas (**Excel `.xlsx`** e **`.csv`**) reunindo **6.231 títulos publicados**:
- **Super Nintendo (SNES — NA/PAL) & Super Famicom (JP / SuFami Turbo / Satellaview):** **1.956 jogos** e **1.005 conteúdos detalhados** (91 jogos com guias completos, incluindo elencos completos dos 49 jogos de luta curados e **10 livros completos multi-capítulos** de RPG/Aventura/Puzzle).
- **PlayStation 1 (PS1 / PSX — JP / NA / PAL):** **4.275 títulos publicados** (`4.053` jogos retail oficiais + `169` softwares não-jogo + `53` coletâneas/bundles) e **1.051 conteúdos detalhados** (**143 clássicos** com guias completos, incluindo **82 livros completos multi-capítulos** de RPG, Survival Horror, Metroidvania, Stealth, Estratégia, Esporte, Corrida, Shoot 'em Up e Puzzles).

Cada jogo possui seu campo `tipo_jogo` (como `"luta"`, `"corrida"`, `"plataforma"`, `"RPG"`, `"esporte"`, etc.). Quando o título não possui categoria/gênero fixo mapeado (ex.: coletâneas, softwares criativos ou lançamentos sem categoria única), o campo `tipo_jogo` é armazenado como **`NULL`**.

---

## Planilhas Geradas com Todos os Jogos Encontrados

### Super Nintendo & Super Famicom (1.956 jogos)
- **Excel (`.xlsx`):** `planilha_jogos_snes_super_famicom.xlsx` (3 abas: `Todos os Jogos (1956)`, `Jogos de Luta (87)`, `Resumo Estatistico`)
- **CSV (UTF-8 com BOM, `;`):** `planilha_jogos_snes_super_famicom.csv`

### PlayStation 1 / PSX (4.275 títulos)
- **Excel (`.xlsx`):** `planilha_jogos_playstation_1.xlsx` (3 abas: `Todos os Jogos (4275)`, `Jogos de Luta (157)`, `Resumo Estatistico`)
- **CSV (UTF-8 com BOM, `;`):** `planilha_jogos_playstation_1.csv`

---

## Resumo Completo da Biblioteca (1.956 jogos)

### Por Tipo de Lançamento
| Classificação | Quantidade |
| :--- | :---: |
| Oficial Retail (SNES / Super Famicom) | **1.749** |
| Satellaview (BS-X — Super Famicom) | **118** |
| Não-Licenciado | **48** |
| Promocional / Edição Limitada | **15** |
| SuFami Turbo (Super Famicom) | **13** |
| Não-Comercial Oficial | **6** |
| Campeonato Oficial (Nintendo) | **4** |
| Software Não-Jogo | **3** |
| **Total Geral** | **1.956** |

### Por Sistema
| Sistema | Quantidade |
| :--- | :---: |
| Super Famicom (exclusivo Japão) | **996** |
| SNES / Super Famicom (multirregião JP + NA/PAL) | **473** |
| SNES (exclusivo Ocidente NA/PAL) | **356** |
| Super Famicom (Satellaview) | **118** |
| Super Famicom (SuFami Turbo) | **13** |

### Por Tipo de Jogo (`tipo_jogo` — 19 gêneros + `NULL`)
- **Com categoria classificada (`1.538` jogos):** `esporte` (297), `ação` (268), `tabuleiro/cartas` (175), `RPG` (152), `plataforma` (108), `estratégia` (97), `luta` (87), `puzzle` (85), `corrida` (73), `ação/aventura` (48), `beat 'em up` (35), `tiro` (34), `simulação` (31), `shoot 'em up` (20), `educativo` (12), `quiz` (7), `pinball` (5), `ação/plataforma` (3), `musical` (1).
- **Sem categoria fixa (`NULL`):** **418 jogos** (incluindo coletâneas como *Super Mario All-Stars*, softwares criativos como *Mario Paint* e títulos sem gênero único classificado).

### Conteúdos Detalhados na Base MySQL — SNES (91 jogos com guias / 1.005 registros)
- `poderes_comandos`: **603** registros (incluindo elencos completos de todos os 49 jogos de luta curados)
- `macetes_tela`: **179** registros
- `detonados`: **132** registros (incluindo **10 livros completos multi-capítulos** em formato de livro 3D)
- `tutoriais`: **91** registros

---

## Resumo Completo da Biblioteca PlayStation 1 (4.275 títulos)

### Por Tipo de Lançamento (`jogos_ps1`)
| Classificação | Quantidade |
| :--- | :---: |
| Oficial Retail (PS1 / PSX) | **4.053** |
| Software Não-Jogo (Applications) | **169** |
| Coletânea / Bundle | **53** |
| **Total Geral PS1** | **4.275** |

### Por Sistema / Região
- **PlayStation 1 (Japão):** **2.489**
- **PlayStation 1 (Ocidente NA/PAL):** **1.122**
- **PlayStation 1 (Multirregião JP + NA/PAL):** **664**

### Por Tipo de Jogo (`tipo_jogo` — 18 gêneros + `NULL`)
- **Com categoria classificada (`3.074` títulos):** `esporte` (462), `corrida` (332), `tiro` (318), `tabuleiro/cartas` (294), `estratégia` (288), `ação/aventura` (272), `RPG` (211), `puzzle` (173), `simulação` (172), `luta` (157), `plataforma` (69), `ação/plataforma` (67), `musical` (63), `ação` (60), `quiz` (50), `educativo` (40), `beat 'em up` (29), `pinball` (17).
- **Sem categoria fixa (`NULL`):** **1.201 títulos** (incluindo softwares não-jogo, coletâneas/bundles e títulos sem gênero único classificado).

### Conteúdos Detalhados na Base MySQL — PlayStation 1 (143 jogos com guias / 1.051 registros)
- `poderes_comandos_ps1`: **265** registros
- `macetes_tela_ps1`: **219** registros
- `detonados_ps1`: **424** registros (incluindo **82 livros completos multi-capítulos** em formato de livro 3D)
- `tutoriais_ps1`: **143** registros

---

## Estrutura de Pastas e Arquivos

```text
Base RetroGames/
├── planilha_jogos_snes_super_famicom.xlsx  # Planilha Excel SNES/SFC (3 abas)
├── planilha_jogos_snes_super_famicom.csv   # Planilha CSV SNES/SFC (UTF-8 BOM)
├── planilha_jogos_playstation_1.xlsx       # Planilha Excel PlayStation 1 (3 abas)
├── planilha_jogos_playstation_1.csv        # Planilha CSV PlayStation 1 (UTF-8 BOM)
├── database_snes_completo.sql              # Script único MySQL SNES (1.956 jogos + 1.005 conteúdos)
├── database_ps1_completo.sql               # Script único MySQL PS1 (4.275 jogos + 1.051 conteúdos)
├── iniciar_app.bat                         # Atalho para abrir o aplicativo web retrô
├── docker-compose.yml                      # Sobe MySQL 8.0 já populado em 1 comando
├── README.md
├── app/                                    # Aplicativo web retrô multi-console + Leitor de Livro 3D (detonado.html)
├── data/
│   ├── catalogo_completo_snes_sfc.json     # Catálogo unificado e limpo dos 1.956 jogos SNES/SFC
│   ├── catalogo_completo_ps1.json          # Catálogo unificado e limpo dos 4.275 títulos PS1
│   ├── base_catalog.mjs                    # Tipos de jogo, categorias e jogos curados
│   ├── classicos/                          # 2 lotes com 29 clássicos essenciais do SNES
│   ├── detonados/                          # 7 módulos de detonados completos multi-capítulos (92 livros no total)
│   ├── luta/                               # 4 lotes curados com 49 jogos de luta SNES e elencos completos
│   └── ps1/                                # 10 lotes curados com 143 clássicos do PlayStation 1
├── scripts/
│   ├── import_full_catalog.mjs             # Consolida catálogo completo SNES + Super Famicom + gêneros
│   ├── import_full_catalog_ps1.mjs         # Consolida catálogo completo PlayStation 1 + gêneros
│   ├── build_db.mjs / build_db_ps1.mjs     # Gera scripts SQL (por categoria, letra, jogo e completo)
│   ├── build_app_data*.mjs                 # Gera app/data/snes_db.json e ps1_db.json
│   ├── validate_sql*.mjs                   # Valida chaves estrangeiras, tipos e paridade SQL
│   └── export_planilha*.mjs                # Gera planilhas .xlsx e .csv (SNES e PS1)
├── sql/                                    # Scripts modulares MySQL SNES (91 guias individuais)
└── sql_ps1/                                # Scripts modulares MySQL PS1 (143 guias individuais)
```

---

## Como Importar no MySQL

### Opção 1 — Scripts Únicos Completos (CLI)
```bash
mysql -u root -p < database_snes_completo.sql
mysql -u root -p < database_ps1_completo.sql
```

### Opção 2 — Docker (MySQL 8.0 pronto para uso)
```bash
docker compose up -d
```

### Regenerar Bases SQL, Aplicativo e Planilhas
```bash
# Super Nintendo / Super Famicom
node scripts/import_full_catalog.mjs
node scripts/build_db.mjs
node scripts/validate_sql.mjs
node scripts/build_app_data.mjs
node scripts/export_planilha.mjs

# PlayStation 1 (PS1 / PSX)
node scripts/import_full_catalog_ps1.mjs
node scripts/build_db_ps1.mjs
node scripts/validate_sql_ps1.mjs
node scripts/build_app_data_ps1.mjs
node scripts/export_planilha_ps1.mjs
```
