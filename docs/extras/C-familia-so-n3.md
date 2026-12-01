# Extra C: uma família de semigrupos com conjunto de Buchweitz igual a {3}

> **Status:** proposição e demonstração elementar escritas nesta revisão (dez/2026), **ainda não revisadas por um especialista**. A verificação por computador cobre m = 7…80 e n = 2…64, em C e em GAP, sem divergências. Fica para o orientador avaliar se a demonstração está correta e se o resultado já é conhecido.

## Como apareceu

Na varredura de todos os semigrupos até o gênero 21, com n ≤ 10, os **únicos** que satisfazem a condição em n = 2 e a violam em algum n ≤ 10 são três (`resultados/violadores_sem_n2_G36_N10.txt`). Todos têm a mesma forma:

  L_m = [1, m−1] ∪ {2m−6, 2m−5, 2m−2, 2m−1},  com m = 16, 17, 18.

A seguir, o comportamento é demonstrado para todo m.

## Enunciado

**Proposição.** Seja m ≥ 7 e S_m = ℕ₀ ∖ L_m. Então:
1. S_m é um semigrupo numérico de multiplicidade m, número de Frobenius 2m − 1 e gênero g = m + 3;
2. #2L_m ≤ 3(g − 1), com igualdade para todo m ≥ 11;
3. Buch(S_m) = {3} se m ≥ 16, e Buch(S_m) = ∅ se 7 ≤ m ≤ 15.

Em particular, para m ≥ 16, S_m **satisfaz** a condição de Buchweitz em n = 2, com igualdade, e a **viola** em n = 3 por exatamente uma unidade: #3L_m = 5m + 11 = 5(g − 1) + 1.

## Demonstração

Escreva a = 2m − 6, A = [1, m − 1] e B = {0, 1, 4, 5}, de modo que L_m = A ∪ (a + B).

**(1) S_m é semigrupo.** Os elementos de S_m são 0, os inteiros de [m, 2m − 7], os inteiros 2m − 4 e 2m − 3, e todo inteiro ≥ 2m. A soma de dois elementos não nulos é ≥ 2m, portanto pertence a S_m. Como m ≥ 7, as quatro lacunas grandes são distintas e maiores que m − 1. Então a multiplicidade é m, o Frobenius é 2m − 1 e o gênero é (m − 1) + 4 = m + 3.

**Somas de B.** 2B = {0, 1, 2, 4, 5, 6, 8, 9, 10}, e 3B = [0, 15] (conferido elemento a elemento). Por indução, jB = [0, 5j] para todo j ≥ 3, pois [0, 5j] + {0, 5} já cobre [0, 5j + 5].

**Decomposição.** Cada soma de n lacunas usa n − j lacunas de A e j lacunas de a + B. Logo

  nL = ⋃_{j=0}^{n} [ (n − j)A + ja + jB ],  com 0·A = {0}.

**As parcelas com j ≤ n − 1.** Para j ≤ n − 1, temos (n − j)A = [n − j, (n − j)(m − 1)]. É um intervalo de comprimento ≥ m − 2 ≥ 5, que preenche os buracos de jB (todos de tamanho ≤ 2). Então cada parcela é um intervalo:

  T_j = [ n + j(2m − 7),  n(m − 1) + jm ],  0 ≤ j ≤ n − 1.

Dois intervalos vizinhos T_j e T_{j+1} se encostam ou se sobrepõem quando n + (j + 1)(2m − 7) ≤ n(m − 1) + jm + 1. Essa condição equivale a j(m − 7) + 2m − 8 ≤ n(m − 2). Para j ≤ n − 2 e m ≥ 7, o lado esquerdo é no máximo n(m − 7) + 6, e n(m − 7) + 6 ≤ n(m − 2) vale para todo n ≥ 2. Portanto

  U := ⋃_{j=0}^{n−1} T_j = [n, 2nm − n − m],  #U = 2nm − 2n − m + 1.

**Caso n = 2.** A parcela restante é 2a + 2B = (4m − 12) + {0, 1, 2, 4, 5, 6, 8, 9, 10}, com 9 elementos. Para m ≥ 11, o menor deles, 4m − 12, é maior que o máximo de U, que é 3m − 2. Então #2L = (3m − 3) + 9 = 3m + 6 = 3(g − 1). Para 7 ≤ m ≤ 10, há sobreposição e #2L < 3m + 6. Nos dois casos, n = 2 não viola.

**Caso n ≥ 3.** A parcela restante é T_n = na + nB = [n(2m − 6), n(2m − 1)]. O limite de Buchweitz é

  (2n − 1)(g − 1) = (2n − 1)(m + 2) = 2nm + 4n − m − 2.

- *Se m ≤ 5n + 1*, então T_n encosta em U ou se sobrepõe a ele, e nL = [n, n(2m − 1)]. Assim #nL = 2nm − 2n + 1, e #nL − (2n−1)(g−1) = m + 3 − 6n. Isso é positivo só se m ≥ 6n − 2. Junto com m ≤ 5n + 1, essa condição exige n ≤ 3, e para n = 3 sobra apenas m = 16.
- *Se m > 5n + 1*, então T_n é disjunto de U, e #nL = #U + 5n + 1 = 2nm + 3n − m + 2. Assim #nL − (2n−1)(g−1) = 4 − n. Isso é positivo só se n ≤ 3; para n = 3, vale com m ≥ 17.

Juntando os casos: a condição falha exatamente para n = 3 e m ≥ 16. Nesse caso, a diferença é 1, ou seja, #3L = 5m + 11. ∎

## Conferência por computador

| O que | Onde | Resultado |
|---|---|---|
| #2L e #3L contra as fórmulas, e Buch(S_m) ∩ [2, 64], para m = 7…80 (em C) | `logs/extras/familia_m7a80.txt` | #2L = 3m + 6 para m ≥ 11; #3L = 5m + 11 para m ≥ 16; Buch = {3} para m ≥ 16 e vazio para m ≤ 15 |
| L_m é gapset, com gênero, multiplicidade e Frobenius, e Buch ∩ [2, 12], para m = 7…40 (no GAP, pelo NumericalSgps) | `logs/extras/familia_gap.log` | idêntico ao C |
| O caso m = 16 com a função **original** (`Tuples`) | `logs/fase4/01_verifica_n3_forca_bruta.log` | #2L = 54, #3L = 91 |

## Relação com a literatura

- Eliahou et al. (2023, Prop. 3.5) dão uma família parecida, com lacunas grandes {2m − 7, 2m − 6, 2m − 2, 2m − 1} e m = 6k + 19, e conjunto de Buchweitz [3, k + 3], com k ≥ 1. Esse intervalo sempre contém {3, 4}.
- A família desta página produz o conjunto **unitário {3}**. Isso se relaciona com a Questão 4.3 do mesmo artigo, que pergunta quais conjuntos finitos T ⊂ {2, 3, …} são conjuntos de Buchweitz de algum gapset.
- **Não foi verificado** se essa família, ou o conjunto {3}, já aparece em outro trabalho. O artigo de Komeda (1998), por exemplo, não foi lido diretamente.
