# Extra E — padrões entre os violadores (fase 1)

Gerado por `scripts/extra_E.py` a partir de `experimentos/extras/E/dados_g32.csv`. **Resultados exploratórios: regras de aprendizado de máquina não são teoremas.** Uma regra só vira candidata a conjectura depois de conferida exatamente em C (seção 5).

- Semigrupos com 16 ≤ g ≤ 32 nos dados: 654.034, dos quais 269.073 são violadores (todos os violadores) e 384.961 são não violadores (amostra fixa de 1%).
- Treino: g ≤ 28 (78.923 linhas); teste: g = 29…32 (575.111 linhas).
- Os modelos são treinados na amostra como ela está. Nas métricas, cada não violador conta ×100, para refletir a população real, em que só ≈1% viola.

Características da fase 2, divididas por g para comparar gêneros diferentes (G_i = lacunas em ]im, (i+1)m[, a partição canônica usada por Almeida Filho e Bernardini): m/g, F/g, (lacunas > m)/g, κ/g, e/g, profundidade q, #G₁/g, #G₂/g, #(G₃ ∪ …)/g, tipo t/g.

## 1. Q1 e Q3: uma regra curta separa quem viola? Ela vale fora do treino?

| profundidade da árvore | precisão (teste, população) | revocação (teste) | F1 (teste) | F1 (treino) |
|---|---|---|---|---|
| 1 | 0.034 | 0.941 | 0.065 | 0.042 |
| 2 | 0.064 | 0.926 | 0.119 | 0.082 |
| 3 | 0.066 | 0.926 | 0.124 | 0.088 |
| 4 | 0.069 | 0.915 | 0.128 | 0.092 |

**Precisão** = dos que a regra aponta como violadores, quantos violam. **Revocação** = dos violadores, quantos a regra encontra. Os dois valores são medidos na população.

Árvore de profundidade 2:

```
|--- #G₁/g <= 0.260
|   |--- tipo t/g <= 0.260
|   |   |--- class: 1
|   |--- tipo t/g >  0.260
|   |   |--- class: 0
|--- #G₁/g >  0.260
|   |--- #G₁/g <= 0.275
|   |   |--- class: 0
|   |--- #G₁/g >  0.275
|   |   |--- class: 0
```

Árvore de profundidade 3:

```
|--- #G₁/g <= 0.260
|   |--- tipo t/g <= 0.260
|   |   |--- e/g <= 0.378
|   |   |   |--- class: 0
|   |   |--- e/g >  0.378
|   |   |   |--- class: 1
|   |--- tipo t/g >  0.260
|   |   |--- tipo t/g <= 0.289
|   |   |   |--- class: 0
|   |   |--- tipo t/g >  0.289
|   |   |   |--- class: 0
|--- #G₁/g >  0.260
|   |--- #G₁/g <= 0.275
|   |   |--- tipo t/g <= 0.289
|   |   |   |--- class: 0
|   |   |--- tipo t/g >  0.289
|   |   |   |--- class: 0
|   |--- #G₁/g >  0.275
|   |   |--- tipo t/g <= 0.204
|   |   |   |--- class: 0
|   |   |--- tipo t/g >  0.204
|   |   |   |--- class: 0
```

## 2. Regressão logística: para que lado cada característica empurra

| característica | coeficiente (padronizado) |
|---|---|
| tipo t/g | -5.95 |
| #G₁/g | -3.92 |
| F/g | -3.35 |
| (lacunas > m)/g | -3.13 |
| e/g | -2.38 |
| m/g | -2.12 |
| #(G₃ ∪ …)/g | -1.50 |
| #G₂/g | -1.28 |
| profundidade q | -0.16 |
| κ/g | +0.15 |

No teste (g = 29…32, população): precisão 0.068, revocação 0.937, F1 0.127. Coeficiente positivo: valores maiores aumentam a chance de violar.

## 3. Q4: os violadores "só em n ≥ 3" formam famílias?

São 1.513 semigrupos com g ≤ 32. O padrão de cada um é o par (n violados; lacunas acima de m escritas como ℓ − 2m). Há **1104 padrões distintos**. Os mais frequentes:

| n violados | lacunas acima de m (ℓ − 2m) | quantos | gêneros | multiplicidades |
|---|---|---|---|---|
| 3 | (-6, -5, -2, -1) | 14 | 19–32 | 16–29 |
| 3 | (-9, -6, -5, -2, -1) | 7 | 26–32 | 22–28 |
| 3 | (-8, -7, -6, -2, -1) | 7 | 26–32 | 22–28 |
| 3 | (-8, -7, -3, -2, -1) | 7 | 26–32 | 22–28 |
| 3 4 | (-8, -6, -3, -1) | 6 | 27–32 | 24–29 |
| 3 4 | (-8, -3, -2, -1) | 6 | 27–32 | 24–29 |
| 3 | (-9, -8, -4, -2) | 6 | 26–31 | 23–28 |
| 3 | (-8, -7, -6, -1) | 6 | 25–30 | 22–27 |
| 3 | (-8, -7, -4, -1) | 6 | 25–30 | 22–27 |
| 3 4 | (-7, -6, -2, -1) | 6 | 25–30 | 22–27 |
| 3 | (-10, -9, -5, -2) | 5 | 28–32 | 25–29 |
| 3 | (-10, -9, -4, -2) | 5 | 28–32 | 25–29 |

A família do extra C, (−6, −5, −2, −1) com n = {3}, aparece 14 vezes (g = 19…32), uma vez por gênero, como a demonstração prevê.

Padrões que aparecem em **5 ou mais gêneros**, candidatos a famílias infinitas como a do extra C: **24**. Todos:

| n violados | ℓ − 2m | quantos | gêneros |
|---|---|---|---|
| {3} | (-6, -5, -2, -1) | 14 | 19–32 |
| {3} | (-9, -6, -5, -2, -1) | 7 | 26–32 |
| {3} | (-8, -7, -6, -2, -1) | 7 | 26–32 |
| {3} | (-8, -7, -3, -2, -1) | 7 | 26–32 |
| {3} | (-9, -8, -4, -2) | 6 | 26–31 |
| {3} | (-8, -7, -6, -1) | 6 | 25–30 |
| {3} | (-8, -7, -4, -1) | 6 | 25–30 |
| {3 4} | (-8, -6, -3, -1) | 6 | 27–32 |
| {3 4} | (-8, -3, -2, -1) | 6 | 27–32 |
| {3 4} | (-7, -6, -2, -1) | 6 | 25–30 |
| {3} | (-11, -4, -3, -2, -1) | 5 | 28–32 |
| {3} | (-10, -9, -6, -3, -2) | 5 | 28–32 |
| {3} | (-10, -9, -5, -2) | 5 | 28–32 |
| {3} | (-10, -9, -4, -2) | 5 | 28–32 |
| {3} | (-10, -6, -5, -2, -1) | 5 | 28–32 |
| {3} | (-9, -8, -7, -2, -1) | 5 | 28–32 |
| {3} | (-9, -8, -7, -1) | 5 | 28–32 |
| {3} | (-9, -8, -5, -4, -1) | 5 | 28–32 |
| {3} | (-9, -8, -5, -1) | 5 | 28–32 |
| {3} | (-9, -8, -3, -2, -1) | 5 | 28–32 |
| {3} | (-9, -8, -2, -1) | 5 | 28–32 |
| {3} | (-9, -7, -3, -2) | 5 | 26–30 |
| {3} | (-8, -6, -4, -1) | 5 | 25–29 |
| {3 4} | (-15, -5, -2, -1) | 5 | 27–31 |
> **Nota:** este agrupamento usa o par (n violados; desvios). Numa família que cresce, o conjunto de n muda de um gênero para outro, e a mesma família aparece partida em vários padrões. O agrupamento corrigido, só pelos desvios, dá **54 famílias** e está em [E-familias.md](E-familias.md), com cada uma testada até m = 100.

## 4. Q5: violação × profundidade q e maior salto κ

A **profundidade** q = ⌈c/m⌉ e o **maior salto** κ são invariantes usados por Almeida Filho e Bernardini (2022). A coluna "violam" é **exata**, porque todos os violadores estão nos dados. A coluna "semigrupos" é **estimada**, a partir da amostra de 1%.

| profundidade q | semigrupos (estimado) | violam (exato) | fração |
|---|---|---|---|
| 1 | 100 | 0 | 0.000% |
| 2 | 9.207.372 | 113.772 | 1.236% |
| 3 | 24.255.786 | 153.686 | 0.634% |
| 4 | 4.375.299 | 1.599 | 0.037% |
| 5 | 713.716 | 16 | 0.002% |
| 6 | 150.000 | 0 | 0.000% |
| 7 | 42.000 | 0 | 0.000% |
| 8 | 13.100 | 0 | 0.000% |
| 9 | 3.600 | 0 | 0.000% |
| 10 | 2.200 | 0 | 0.000% |
| 11 | 900 | 0 | 0.000% |
| 12 | 600 | 0 | 0.000% |
| 14 | 100 | 0 | 0.000% |
| 15 | 300 | 0 | 0.000% |
| 17 | 100 | 0 | 0.000% |

| κ/g | semigrupos (estimado) | violam (exato) | fração |
|---|---|---|---|
| 0.0 < κ/g ≤ 0.2 | 17.586.914 | 24.514 | 0.139% |
| 0.2 < κ/g ≤ 0.3 | 13.282.097 | 119.497 | 0.900% |
| 0.3 < κ/g ≤ 0.4 | 5.260.790 | 88.990 | 1.692% |
| 0.4 < κ/g ≤ 0.5 | 1.956.577 | 31.677 | 1.619% |
| 0.5 < κ/g ≤ 0.6 | 517.386 | 3.686 | 0.712% |
| 0.6 < κ/g ≤ 0.8 | 159.909 | 709 | 0.443% |
| 0.8 < κ/g ≤ 1.2 | 1.500 | 0 | 0.000% |

**Regiões do artigo de Almeida Filho e Bernardini e do trabalho de Erick e Téo** (contagens exatas, g ≤ 32): 210 violadores estão na região **2g ≤ 3κ** (hipótese do Teorema 5.1 de Almeida Filho e Bernardini), o primeiro em g = 23; 34 estão exatamente em **3κ = 2g** (o caso estudado pela função `ksgps`). Maior κ/g entre os violadores: 0.781.

Até g = 32, **nenhum violador tem profundidade maior que 5** (16 violadores com q = 5). Esse padrão **não continua** em gêneros maiores (seção 5).

## 5. Conferência exata (fase 2)

As famílias da seção 3 foram conferidas exatamente, para m até 100, em [E-familias.md](E-familias.md). O padrão da profundidade foi conferido até g = 45 pela corrida do extra F e **não continua**: aparecem violadores com q = 6 a partir de g = 37 e com q = 7 em g = 44 ([extras, seção F](README.md)).

