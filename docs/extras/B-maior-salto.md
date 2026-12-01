# Extra B — maior salto entre lacunas (pure κ-sparse gapsets), g ≤ 44

A função `showk(kjump(g), g)`, escrita por Erick G. B. Sebba e Téo M. P. da Silva durante a IC (`original/anotacoes/04_showk.g`), calculava exatamente a linha g desta tabela. Agora o programa em C a calcula para todos os gêneros até o limite da varredura, sem guardar os semigrupos na memória.

Gerado por `node scripts/analisar_kappa.mjs resultados/kappa_G44.txt`. #𝒢_κ(g) = número de gapsets de gênero g cujo maior salto entre lacunas consecutivas é κ (convenções do artigo: ∅ tem κ = 0 e {1} tem κ = 1).

## 1. Conferência com a Tabela 3 de Almeida Filho e Bernardini (2022)

- g = 10: **igual** (1, 27, 51, 49, 34, 22, 12, 5, 2, 1)
- g = 19: **igual** (1, 413, 2448, 4464, 4232, 3636, 2434, 1810, 1124, 804, 480, 331, 167, 70, 30, 12, 5, 2, 1)
- Soma de cada linha (= n_g) contra a OEIS A007323, g = 0…44: **igual em todos**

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

A última coluna confere numericamente o teorema de Almeida Filho e Vieira (2024): #𝒢_{2n}(3n+1) = #𝒢_{2n+1}(3n+2).

## 3. Questões 6.1 e 6.2 (condição necessária)

Uma função injetora 𝒢_κ(g) → 𝒢_{κ+1}(g+1) (Questão 6.1) ou 𝒢_κ(g) → 𝒢_κ(g+1) (Questão 6.2) só pode existir se a cardinalidade não diminuir. Os dados testam essa condição necessária, mas **não** constroem a função.

- Questão 6.1: #𝒢_κ(g) ≤ #𝒢_{κ+1}(g+1) em 946 de 946 pares (1 ≤ g ≤ 43). **Nenhuma falha.**
- Questão 6.2: #𝒢_κ(g) ≤ #𝒢_κ(g+1) em 946 de 946 pares (1 ≤ g ≤ 43). **Nenhuma falha.**

## 4. Corolário 5.2 (quando 2g ≤ 3κ, #𝒢_κ(g) = #𝒢_{κ+1}(g+1))

Conferido em 345 pares com g ≤ 43: **todos iguais**.

Tabela completa #𝒢_κ(g), κ = 0…44: `resultados/kappa_G44.csv`.
