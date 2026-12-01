# Números de referência (com fonte)

Os valores abaixo foram copiados das fontes. Nenhum foi escrito de memória. Os testes (`tests/`) e as tabelas de resultados são conferidos contra eles.

## n_g — número de semigrupos numéricos de gênero g

Fonte: OEIS A007323, "Number of numerical semigroups of genus n", b-file "Table of n, a(n) for n = 0..80", de Maria Bras-Amorós e Vicenç Torra. <https://oeis.org/A007323/b007323.txt>, consultado em 2026-12-01.

| g | n_g | g | n_g | g | n_g |
|---|---|---|---|---|---|
| 0 | 1 | 17 | 8045 | 34 | 40761087 |
| 1 | 1 | 18 | 13467 | 35 | 66687201 |
| 2 | 2 | 19 | 22464 | 36 | 109032500 |
| 3 | 4 | 20 | 37396 | 37 | 178158289 |
| 4 | 7 | 21 | 62194 | 38 | 290939807 |
| 5 | 12 | 22 | 103246 | 39 | 474851445 |
| 6 | 23 | 23 | 170963 | 40 | 774614284 |
| 7 | 39 | 24 | 282828 | 41 | 1262992840 |
| 8 | 67 | 25 | 467224 | 42 | 2058356522 |
| 9 | 118 | 26 | 770832 | 43 | 3353191846 |
| 10 | 204 | 27 | 1270267 | 44 | 5460401576 |
| 11 | 343 | 28 | 2091030 | 45 | 8888486816 |
| 12 | 592 | 29 | 3437839 | 46 | 14463633648 |
| 13 | 1001 | 30 | 5646773 | 47 | 23527845502 |
| 14 | 1693 | 31 | 9266788 | 48 | 38260496374 |
| 15 | 2857 | 32 | 15195070 | 49 | 62200036752 |
| 16 | 4806 | 33 | 24896206 | 50 | 101090300128 |

## NB₂(g) — semigrupos de gênero g com #2L > 3(g − 1)

NB₂(g) conta os que violam a condição de Buchweitz **com n = 2**.

Fonte: tabela de J. Komeda (*Non-Weierstrass numerical semigroups*, Semigroup Forum 57 (1998), 157–185), reproduzida em N. Kaplan e L. Ye, *The proportion of Weierstrass semigroups*, J. Algebra 373 (2013), 377–391, Seção 1. Lá aparece com o nome NB2(g).

| g | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 |
|---|---|---|---|---|---|---|---|---|---|---|
| N(g) | 4806 | 8045 | 13467 | 22464 | 37396 | 62194 | 103246 | 170963 | 282828 | 467224 |
| NB₂(g) | 2 | 6 | 15 | 31 | 67 | 145 | 293 | 542 | 1053 | 1944 |

As fontes consultadas **não** trazem valores para "viola para algum n" (o NB(g) de Kaplan e Ye). Também não trazem um limite explícito para n: Eliahou et al. (2023, Teorema 3.3) provam que o conjunto dos n violados é finito para g ≥ 2, sem dar uma cota.
