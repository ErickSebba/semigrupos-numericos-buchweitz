# Resultados: condição de Buchweitz para todos os semigrupos de gênero ≤ 44

Gerado a partir de `logs/fase4/22_genero_alto/G44_N10_t16.log`, com `bin/buchweitz.exe arvore 44 10 16`, em 51 min, 16 threads, Ryzen 7 5700G.

Colunas:
- **n_g**: semigrupos de gênero g. Idêntico à OEIS A007323 para todo g ≤ 44 (`resultados/referencias.md`).
- **NB₂**: violam com n = 2. Idêntico à tabela de Komeda (via Kaplan e Ye) para g = 16…25.
- **viola algum n ≤ 10**: violam para pelo menos um n em [2, 10].
- **só em n ≥ 3**: violam, mas **não** em n = 2 (diferença das duas colunas anteriores).
- **maior n**: maior n ∈ [2, 10] em que algum semigrupo de gênero g viola.

Para g ≤ 15 nenhum semigrupo viola (n ≤ 10).

| g | n_g | NB₂ | viola algum n ≤ 10 | só em n ≥ 3 | maior n |
|---|---|---|---|---|---|
| 16 | 4806 | 2 | 2 | 0 | 2 |
| 17 | 8045 | 6 | 6 | 0 | 2 |
| 18 | 13467 | 15 | 15 | 0 | 2 |
| 19 | 22464 | 31 | 32 | 1 | 3 |
| 20 | 37396 | 67 | 68 | 1 | 3 |
| 21 | 62194 | 145 | 146 | 1 | 3 |
| 22 | 103246 | 293 | 298 | 5 | 4 |
| 23 | 170963 | 542 | 550 | 8 | 4 |
| 24 | 282828 | 1053 | 1067 | 14 | 5 |
| 25 | 467224 | 1944 | 1973 | 29 | 5 |
| 26 | 770832 | 3591 | 3634 | 43 | 5 |
| 27 | 1270267 | 6584 | 6649 | 65 | 5 |
| 28 | 2091030 | 11871 | 11973 | 102 | 6 |
| 29 | 3437839 | 20987 | 21139 | 152 | 6 |
| 30 | 5646773 | 37598 | 37825 | 227 | 7 |
| 31 | 9266788 | 66330 | 66671 | 341 | 7 |
| 32 | 15195070 | 116501 | 117025 | 524 | 7 |
| 33 | 24896206 | 203300 | 204070 | 770 | 7 |
| 34 | 40761087 | 353978 | 355201 | 1223 | 8 |
| 35 | 66687201 | 615762 | 617538 | 1776 | 8 |
| 36 | 109032500 | 1058418 | 1061121 | 2703 | 8 |
| 37 | 178158289 | 1819323 | 1823295 | 3972 | 9 |
| 38 | 290939807 | 3131889 | 3137813 | 5924 | 9 |
| 39 | 474851445 | 5365602 | 5374227 | 8625 | 9 |
| 40 | 774614284 | 9131247 | 9144274 | 13027 | 9 |
| 41 | 1262992840 | 15546339 | 15565377 | 19038 | 10 |
| 42 | 2058356522 | 26434290 | 26462165 | 27875 | 10 |
| 43 | 3353191846 | 44936650 | 44978532 | 41882 | 10 |
| 44 | 5460401576 | 75759711 | 75820846 | 61135 | 10 |

**Conferência:** com N = 30, as contagens de g ≤ 36 são idênticas às desta tabela, sem nenhuma violação em 10 ≤ n ≤ 30 (`logs/fase4/23_N_maior/G36_N30_t16.log`).

**Cuidado:** a partir de g = 41 já há violações em n = 10, o maior n testado. Por isso, para g ≥ 41, a coluna "viola algum n ≤ 10" é só um limite inferior do número de semigrupos que violam a condição para algum n. Ver `docs/em-aberto.md`.

Os semigrupos que violam **sem** violar em n = 2, até g = 40, estão em `resultados/violadores_sem_n2_G40_N10.txt`, uma linha por semigrupo: `g m | lacunas | n violados`.
