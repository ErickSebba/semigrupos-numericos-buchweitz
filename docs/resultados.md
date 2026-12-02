# Resultados: condição de Buchweitz em todos os semigrupos de gênero ≤ 45

Verificação **exata, para todo n ≥ 2**, de todos os 23022228615 semigrupos numéricos de gênero ≤ 45.
- **Fonte:** `logs/extras/exato_G45.log`, comando `bin/buchweitz.exe exato 45 16`, 6 h 04 min com 16 threads, Ryzen 7 5700G.
- **Método:** `docs/extras/D-verificacao-exata.md`.
- **Versão em CSV:** `resultados/buchweitz_exato_G45.csv`.
- **Gerado por:** `scripts/gerar_resultados.sh`.

Colunas:
- **n_g**: semigrupos de gênero g. Idêntico à OEIS A007323 para todo g ≤ 45 (`resultados/referencias.md`).
- **NB₂**: violam com n = 2. Idêntico à tabela de Komeda (via Kaplan e Ye) para g = 16…25.
- **violam (algum n)**: violam para pelo menos um n ≥ 2. É o NB(g) de Kaplan e Ye, sem valores publicados nas fontes consultadas.
- **só em n ≥ 3**: violam, mas **não** em n = 2.
- **maior n**: maior n em que algum semigrupo de gênero g viola.

Para g ≤ 15, nenhum semigrupo viola, para nenhum n.

| g | n_g | NB₂ | violam (algum n) | só em n ≥ 3 | maior n |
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
| 45 | 8888486816 | 127956709 | 128044958 | 88249 | 11 |

A primeira violação em cada n acontece em:

| n | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---|---|---|---|---|---|---|---|---|---|
| menor g | 16 | 19 | 22 | 24 | 28 | 30 | 34 | 37 | 41 | 45 |

**Conferências:**
- Até g = 44, as contagens exatas são **idênticas** às do teste com n ≤ 10 (`logs/fase4/22_genero_alto/G44_N10_t16.log`).
- A conferência interna do teorema de Granville e Walker (coluna `falha_afim`) e a de finitude (coluna `infinito`) deram 0 em todos os gêneros.

Os semigrupos que violam **sem** violar em n = 2, até g = 40, estão em `resultados/violadores_sem_n2_G40_N10.txt`, uma linha por semigrupo: `g m | lacunas | n violados`.

Gráficos: `resultados/figuras/`. Tabelas por maior salto e por profundidade: `docs/extras/B-maior-salto.md` e `docs/extras/README.md`.
