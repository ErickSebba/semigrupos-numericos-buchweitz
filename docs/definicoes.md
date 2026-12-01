# Definições, com exemplos pequenos feitos à mão

## Semigrupo numérico

Um subconjunto S ⊆ ℕ₀ = {0, 1, 2, …} é um **semigrupo numérico** quando:

1. 0 ∈ S;
2. se x, y ∈ S, então x + y ∈ S;
3. o complementar ℕ₀ ∖ S é finito.

**Exemplo.** S = ⟨4, 5, 6⟩ é o conjunto das combinações 4a + 5b + 6c, com a, b, c ≥ 0:

  S = {0, 4, 5, 6, 8, 9, 10, 11, 12, …}.

O 7 não está em S: 7 − 4 = 3, 7 − 5 = 2 e 7 − 6 = 1 não estão em S. De 8 em diante, todos estão: 8 = 4+4, 9 = 4+5, 10 = 5+5, 11 = 5+6, e somando 4 a esses quatro chega-se a qualquer número maior.

## Lacunas, gênero, multiplicidade, Frobenius e condutor

Para o mesmo S = ⟨4, 5, 6⟩:

| Nome | Definição | Valor |
|---|---|---|
| lacunas L | ℕ₀ ∖ S | {1, 2, 3, 7} |
| gênero g | #L | 4 |
| multiplicidade m | menor elemento positivo de S | 4 |
| número de Frobenius F | maior lacuna | 7 |
| condutor c | F + 1 | 8 |

Vale sempre F ≤ 2g − 1 (Eliahou et al., Prop. 3.2). Aqui, 7 ≤ 7.

> O relatório final diz que ⟨4,5,6⟩ tem gênero 3. São 4 lacunas, então o gênero é 4. Conferido também no GAP: `Genus(NumericalSemigroup(4,5,6))` devolve 4 (`tests/buchweitz.tst`).

## Somas de lacunas nL

nL = { ℓ₁ + ℓ₂ + ⋯ + ℓₙ : cada ℓᵢ ∈ L }. As somas são **com repetição**: a mesma lacuna pode aparecer mais de uma vez.

**Exemplo 1.** S = ⟨2, 5⟩, L = {1, 3}, g = 2:

- 2L = {1+1, 1+3, 3+3} = {2, 4, 6}, então #2L = 3;
- 3L = {3, 5, 7, 9}, então #3L = 4.

> `SumsOfNGaps`, das anotações, usava `Combinations`, que **não** repete elementos. Por isso dava 2L = {1+3} = {4}, o que está errado.

**Exemplo 2.** S = ⟨4, 5, 6⟩, L = {1, 2, 3, 7}:

- somas só entre {1, 2, 3}: {2, 3, 4, 5, 6};
- somas com o 7: 7 + {1, 2, 3} = {8, 9, 10} e 7 + 7 = 14.

Então 2L = {2, 3, 4, 5, 6, 8, 9, 10, 14} e #2L = 9.

## Condição de Buchweitz

Se S é um semigrupo de Weierstrass de gênero g ≥ 2, então

  #nL ≤ (2n − 1)(g − 1)  para todo n ≥ 2.

Logo, se a desigualdade **falha** para algum n, S **não** é de Weierstrass. O conjunto dos n em que ela falha é o *conjunto de Buchweitz*, Buch(S) (Eliahou et al.). Ele é finito quando g ≥ 2 (Teorema 3.3).

**Exemplo 1, ⟨4,5,6⟩:** g = 4 e n = 2 dão o limite 3 · 3 = 9. Como #2L = 9 ≤ 9, passa em n = 2.

**Exemplo 2, o de Buchweitz (slides):** H = ⟨13, 14, 15, 16, 17, 18, 20, 22, 23⟩, com L = {1, …, 12, 19, 21, 24, 25} e g = 16.

- Somas de duas lacunas de {1..12}: {2, …, 24}.
- Somas com 19, 21, 24, 25 e uma lacuna de {1..12}: {20, …, 37}.
- Juntando as duas faixas: {2, …, 37}, ou seja, 36 valores.
- Somas entre 19, 21, 24, 25: 38, 40, 42, 43, 44, 45, 46, 48, 49, 50. São 10 valores, e nenhum deles está em {2, …, 37}.

Total: **#2L = 46 > 45 = 3 · 15**. A condição falha em n = 2, então H não é de Weierstrass.

> O slide 6 escreve "46 ≤ 45". O certo é 46 > 45: é justamente por isso que a condição falha.

**Exemplo 3, que passa em n = 2 e falha em n = 3 (encontrado nesta revisão):** S = ⟨16, …, 25, 28, 29⟩, com L = {1, …, 15, 26, 27, 30, 31} e g = 19.

- n = 2: #2L = 54 ≤ 3 · 18 = 54. Passa, com igualdade.
- n = 3: #3L = 91 > 5 · 18 = 90. Falha.

Esses valores foram conferidos com a função original (`Tuples`), em `logs/fase4/01_verifica_n3_forca_bruta.log`.
