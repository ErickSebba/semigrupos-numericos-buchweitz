# Extra E, fase 2: as famílias candidatas continuam para m grande?

Gerado por `scripts/extra_E_familias.py`. Cada uma das 54 famílias candidatas da Q4 ([E-padroes.md](E-padroes.md), seção 3) foi testada para todo m até 100, com L_m = [1, m − 1] ∪ {2m + d : d no padrão}. Buch(S_m) foi calculado **exatamente**, por uma implementação em Python independente do programa em C, com a mesma regra de Granville e Walker.

| lacunas acima de m (ℓ − 2m) | conjuntos de n violados vistos nos dados (g ≤ 32) | comportamento até m = 100 | Buch(S_m) em m = 50 | em m = 100 |
|---|---|---|---|---|
| (-7, -6, -1) | {4}; {4, 5} | cresce: Buch(S_m) = [4, h(m)], com h aumentando ~1 a cada 4 valores de m (viola desde m = 25) | [4, 10] | [4, 22] |
| (-7, -2, -1) | {4, 5}; {4, 5, 6}; {4, 5, 6, 7} | cresce: Buch(S_m) = [4, h(m)], com h aumentando ~1 a cada 4 valores de m (viola desde m = 25) | [4, 12] | [4, 25] |
| (-6, -5, -1) | {4}; {4, 5}; {4, 5, 6} | cresce: Buch(S_m) = [4, h(m)], com h aumentando ~1 a cada 4 valores de m (viola desde m = 21) | [4, 11] | [4, 23] |
| (-6, -4, -1) | {4}; {4, 5}; {4, 5, 6} | cresce: Buch(S_m) = [4, h(m)], com h aumentando ~1 a cada 4 valores de m (viola desde m = 21) | [4, 11] | [4, 24] |
| (-6, -3, -1) | {4}; {4, 5}; {4, 5, 6}; {4, 5, 6, 7} | cresce: Buch(S_m) = [4, h(m)], com h aumentando ~1 a cada 4 valores de m (viola desde m = 21) | [4, 12] | [4, 24] |
| (-6, -2, -1) | {4}; {4, 5}; {4, 5, 6}; {4, 5, 6, 7} | cresce: Buch(S_m) = [4, h(m)], com h aumentando ~1 a cada 4 valores de m (viola desde m = 21) | [4, 12] | [4, 25] |
| (-17, -5, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [2, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [2, 8] | [2, 16] |
| (-17, -5, -2, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [2, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [2, 8] | [2, 17] |
| (-16, -5, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [2, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 24) | [2, 8] | [2, 16] |
| (-16, -5, -2, -1) | {3}; {3, 4}; {3, 4, 5} | cresce: Buch(S_m) = [2, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 24) | [2, 8] | [2, 17] |
| (-15, -5, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [2, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 23) | [2, 8] | [2, 16] |
| (-15, -5, -2, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [2, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 23) | [2, 8] | [2, 17] |
| (-14, -5, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [2, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [2, 8] | [2, 16] |
| (-14, -5, -2, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [2, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [2, 8] | [2, 17] |
| (-12, -5, -4, -2) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 25) | [3, 7] | [3, 14] |
| (-12, -5, -3, -2) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 25) | [3, 7] | [3, 14] |
| (-11, -7, -4, -2) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 25) | [3, 7] | [3, 14] |
| (-11, -6, -3, -2) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 24) | [3, 7] | [3, 14] |
| (-10, -9, -5, -2) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 6] | [3, 14] |
| (-10, -9, -4, -2) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 25) | [3, 7] | [3, 14] |
| (-10, -8, -3, -2) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 24) | [3, 7] | [3, 14] |
| (-10, -7, -3, -2) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 23) | [3, 7] | [3, 14] |
| (-9, -8, -7, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 7] | [3, 15] |
| (-9, -8, -5, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 7] | [3, 15] |
| (-9, -8, -4, -2) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 23) | [3, 7] | [3, 14] |
| (-9, -8, -2, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 8] | [3, 17] |
| (-9, -7, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 7] | [3, 15] |
| (-9, -7, -3, -2) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 7 valores de m (viola desde m = 23) | [3, 7] | [3, 14] |
| (-9, -6, -5, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 7] | [3, 16] |
| (-9, -6, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 8] | [3, 16] |
| (-9, -6, -3, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 8] | [3, 16] |
| (-9, -5, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 8] | [3, 16] |
| (-9, -5, -2, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 8] | [3, 17] |
| (-9, -3, -2, -1) | {3}; {3, 4}; {3, 4, 5} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 25) | [3, 8] | [3, 17] |
| (-8, -7, -6, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 7] | [3, 16] |
| (-8, -7, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 7] | [3, 16] |
| (-8, -7, -2, -1) | {3}; {3, 4}; {3, 4, 5} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 8] | [3, 17] |
| (-8, -6, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 8] | [3, 16] |
| (-8, -6, -3, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 8] | [3, 16] |
| (-8, -5, -4, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 8] | [3, 16] |
| (-8, -5, -3, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 8] | [3, 16] |
| (-8, -5, -2, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 8] | [3, 17] |
| (-8, -3, -2, -1) | {3}; {3, 4} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 22) | [3, 8] | [3, 17] |
| (-7, -6, -2, -1) | {3}; {3, 4}; {3, 4, 5} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 6 valores de m (viola desde m = 19) | [3, 8] | [3, 17] |
| (-6, -5, -2, -1) | {3} | **constante** {3} para todo m ≥ 16 | {3} | {3} |
| (-11, -4, -3, -2, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 8 valores de m (viola desde m = 24) | [3, 6] | [3, 12] |
| (-10, -9, -6, -3, -2) | {3} | estabiliza em [3, 5] a partir de m = 42 (viola desde m = 24) | [3, 5] | [3, 5] |
| (-10, -6, -5, -2, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 8 valores de m (viola desde m = 24) | [3, 6] | [3, 12] |
| (-9, -8, -7, -2, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 8 valores de m (viola desde m = 24) | [3, 6] | [3, 12] |
| (-9, -8, -5, -4, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 8 valores de m (viola desde m = 24) | [3, 6] | [3, 12] |
| (-9, -8, -3, -2, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 8 valores de m (viola desde m = 24) | [3, 6] | [3, 12] |
| (-9, -6, -5, -2, -1) | {3} | cresce: Buch(S_m) = [3, h(m)], com h aumentando ~1 a cada 8 valores de m (viola desde m = 22) | [3, 6] | [3, 12] |
| (-8, -7, -6, -2, -1) | {3} | estabiliza em [3, 4] a partir de m = 29 (viola desde m = 22) | [3, 4] | [3, 4] |
| (-8, -7, -3, -2, -1) | {3} | estabiliza em [3, 4] a partir de m = 29 (viola desde m = 22) | [3, 4] | [3, 4] |

**Resumo:** 1 constante(s), 3 que se estabilizam e 50 que crescem. Em todas as famílias e todos os m, Buch(S_m) é um intervalo: **sim**.

**Leitura:**
- A família do extra C é a única **constante**, com Buch = {3} desde a primeira violação. Ela já está demonstrada em [C-familia-so-n3.md](C-familia-so-n3.md).
- As famílias que **se estabilizam** em {3, 4} ou [3, 5] são candidatas a proposições do mesmo tipo, com conjunto de Buchweitz fixo maior que {3}.
- As que **crescem** se comportam como a família da Prop. 3.5 de Eliahou et al. (2023), com Buch = [3, k + 3]: nos gêneros ≤ 32 elas só pareciam violar "só em n = 3" porque m ainda era pequeno.
- Que todos os conjuntos sejam intervalos é evidência para a Questão 4.1 de Eliahou et al. ("Buch é sempre um intervalo?"). Ver também a seção abaixo.

## Questão 4.1 de Eliahou et al. em todos os violadores com g ≤ 32

- Violadores: 269073. Com Buch(S) intervalo: **269073**. Sem intervalo: **0**.
- O intervalo começa em n = 2 em 267560 casos, em n = 3 em 1310 e em n ≥ 4 em 203.
- Isso é uma verificação **exata** para todos os gapsets com g ≤ 32 (todos os violadores estão nos dados). Não é prova para g geral.

