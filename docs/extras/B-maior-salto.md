# Extra B — maior salto entre lacunas (pure κ-sparse gapsets), g ≤ 45

A função `showk(kjump(g), g)`, escrita por Erick G. B. Sebba e Téo M. P. da Silva durante a IC (`original/anotacoes/04_showk.g`), calculava exatamente a linha g desta tabela. Agora o programa em C a calcula para todos os gêneros até o limite da varredura, sem guardar os semigrupos na memória.

Gerado por `node scripts/analisar_kappa.mjs resultados/kappa_G45.txt`. #𝒢_κ(g) = número de gapsets de gênero g cujo maior salto entre lacunas consecutivas é κ (convenções do artigo: ∅ tem κ = 0 e {1} tem κ = 1).

## 1. Conferência com a Tabela 3 de Almeida Filho e Bernardini (2022)

- g = 10: **igual** (1, 27, 51, 49, 34, 22, 12, 5, 2, 1)
- g = 19: **igual** (1, 413, 2448, 4464, 4232, 3636, 2434, 1810, 1124, 804, 480, 331, 167, 70, 30, 12, 5, 2, 1)
- Soma de cada linha (= n_g) contra a OEIS A007323, g = 0…45: **igual em todos**

## 2. Sequências da OEIS

| n | g_n = #𝒢_{2n}(3n) (A348619) | OEIS | s_n = #𝒢_{2n}(3n+1) (A374773) | OEIS | #𝒢_{2n+1}(3n+2) | s_n = #𝒢_{2n+1}(3n+2)? |
|---|---|---|---|---|---|---|
| 0 | 1 | 1 ✓ |  |  |  |  |
| 1 | 2 | 2 ✓ | 3 | 3 ✓ | 3 | sim |
| 2 | 5 | 5 ✓ | 8 | 8 ✓ | 8 | sim |
| 3 | 12 | 12 ✓ | 22 | 22 ✓ | 22 | sim |
| 4 | 30 | 30 ✓ | 54 | 54 ✓ | 54 | sim |
| 5 | 70 | 70 ✓ | 135 | 135 ✓ | 135 | sim |
| 6 | 167 | 167 ✓ | 331 | 331 ✓ | 331 | sim |
| 7 | 395 | 395 ✓ | 808 | 808 ✓ | 808 | sim |
| 8 | 936 | 936 ✓ | 1956 | não listado (OEIS, 1/12/2026) | 1956 | sim |
| 9 | 2212 | 2212 ✓ | 4736 | não listado (OEIS, 1/12/2026) | 4736 | sim |
| 10 | 5248 | não listado (OEIS, 1/12/2026) | 11448 | não listado (OEIS, 1/12/2026) | 11448 | sim |
| 11 | 12472 | não listado (OEIS, 1/12/2026) | 27645 | não listado (OEIS, 1/12/2026) | 27645 | sim |
| 12 | 29693 | não listado (OEIS, 1/12/2026) | 66728 | não listado (OEIS, 1/12/2026) | 66728 | sim |
| 13 | 70824 | não listado (OEIS, 1/12/2026) | 161084 | não listado (OEIS, 1/12/2026) | 161084 | sim |
| 14 | 169276 | não listado (OEIS, 1/12/2026) | 388837 | não listado (OEIS, 1/12/2026) | 388837 | sim |
| 15 | 405221 | não listado (OEIS, 1/12/2026) |  |  |  |  |

A última coluna confere numericamente o teorema de Almeida Filho e Vieira (2024): #𝒢_{2n}(3n+1) = #𝒢_{2n+1}(3n+2).

## 3. Questões 6.1 e 6.2 (condição necessária)

Uma função injetora 𝒢_κ(g) → 𝒢_{κ+1}(g+1) (Questão 6.1) ou 𝒢_κ(g) → 𝒢_κ(g+1) (Questão 6.2) só pode existir se a cardinalidade não diminuir. Os dados testam essa condição necessária, mas **não** constroem a função.

- Questão 6.1: #𝒢_κ(g) ≤ #𝒢_{κ+1}(g+1) em 990 de 990 pares (1 ≤ g ≤ 44). **Nenhuma falha.**
- Questão 6.2: #𝒢_κ(g) ≤ #𝒢_κ(g+1) em 990 de 990 pares (1 ≤ g ≤ 44). **Nenhuma falha.**

## 4. Corolário 5.2 (quando 2g ≤ 3κ, #𝒢_κ(g) = #𝒢_{κ+1}(g+1))

Conferido em 360 pares com g ≤ 44: **todos iguais**.

## 5. Condição de Buchweitz × maior salto

Violadores da condição de Buchweitz (verificação exata, todo n ≥ 2) por região do maior salto κ. A região **2g ≤ 3κ** é a hipótese do Teorema 5.1 de Almeida Filho e Bernardini; **3κ = 2g** é o caso da função `ksgps` (Erick e Téo), que só existe quando 3 divide g.

| g | semigrupos | violadores (todos) | violadores com 2g ≤ 3κ | violadores com 3κ = 2g | semigrupos com 3κ = 2g |
|---|---|---|---|---|---|
| 16 | 4806 | 2 | 0 | — | — |
| 17 | 8045 | 6 | 0 | — | — |
| 18 | 13467 | 15 | 0 | 0 | 167 |
| 19 | 22464 | 32 | 0 | — | — |
| 20 | 37396 | 68 | 0 | — | — |
| 21 | 62194 | 146 | 0 | 0 | 395 |
| 22 | 103246 | 298 | 0 | — | — |
| 23 | 170963 | 550 | 4 | — | — |
| 24 | 282828 | 1067 | 8 | 4 | 936 |
| 25 | 467224 | 1973 | 8 | — | — |
| 26 | 770832 | 3634 | 8 | — | — |
| 27 | 1270267 | 6649 | 16 | 6 | 2212 |
| 28 | 2091030 | 11973 | 17 | — | — |
| 29 | 3437839 | 21139 | 17 | — | — |
| 30 | 5646773 | 37825 | 41 | 24 | 5248 |
| 31 | 9266788 | 66671 | 43 | — | — |
| 32 | 15195070 | 117025 | 48 | — | — |
| 33 | 24896206 | 204070 | 100 | 52 | 12472 |
| 34 | 40761087 | 355201 | 102 | — | — |
| 35 | 66687201 | 617538 | 104 | — | — |
| 36 | 109032500 | 1061121 | 206 | 98 | 29693 |
| 37 | 178158289 | 1823295 | 212 | — | — |
| 38 | 290939807 | 3137813 | 216 | — | — |
| 39 | 474851445 | 5374227 | 429 | 211 | 70824 |
| 40 | 774614284 | 9144274 | 430 | — | — |
| 41 | 1262992840 | 15565377 | 455 | — | — |
| 42 | 2058356522 | 26462165 | 882 | 420 | 169276 |
| 43 | 3353191846 | 44978532 | 891 | — | — |
| 44 | 5460401576 | 75820846 | 894 | — | — |
| 45 | 8888486816 | 128044958 | 1761 | 830 | 405221 |

Os violadores com 3κ = 2g quase **dobram a cada 3 gêneros**: veja a razão entre linhas consecutivas da penúltima coluna. É uma observação dos dados, não um resultado provado.

Tabela completa #𝒢_κ(g), κ = 0…45: `resultados/kappa_G45.csv`.
