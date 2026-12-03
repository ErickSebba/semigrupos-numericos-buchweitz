# Extra D: verificação exata, para todo n ≥ 2

> **Status: em estudo.** Método implementado e aplicado (dez/2026). O argumento matemático abaixo usa dois resultados publicados, mas **não passou por revisão de pares**; até lá, trate-o como inconclusivo.

## O problema

Até a fase 4, o programa testava n = 2, …, N. Encontrar uma violação prova que o semigrupo não é de Weierstrass. Não encontrar nenhuma até N **não prova nada**, e a partir de g = 41 já há violações em n = 10 = N. Eliahou et al. (2023, Teorema 3.3) garantem que o conjunto de n violados é finito, mas não dão uma cota explícita.

## A ideia

Um teorema de estrutura de somas iteradas diz a partir de que n o tamanho de nL passa a crescer de forma linear. Depois desse ponto, a diferença

  β(n) = #nL − (2n − 1)(g − 1)

vira uma reta. Se a inclinação dessa reta for ≤ 0, basta calcular β até esse ponto e olhar a reta depois.

**Teorema (Granville e Walker, 2021, Teorema 1).** Seja A = {0 = a₀ < a₁ < ⋯ < a_{ℓ+1} = b} com mdc 1 e ℓ ≥ 1. Para todo N ≥ b − ℓ,

  NA = {0, 1, …, bN} ∖ (ℰ(A) ∪ (bN − ℰ(b − A))),

em que ℰ(X) é o conjunto dos inteiros positivos que não são somas de elementos de X.

**Aplicação.** Seja S um semigrupo de gênero g ≥ 3 e multiplicidade m ≥ 3, com lacunas L e Frobenius F. Tome A = L − 1.
- A contém 0 e 1, porque 1, 2 ∈ L quando m ≥ 3. Logo mdc(A) = 1 e ℰ(A) = ∅.
- b = F − 1, |A| = g e ℓ = g − 2. O limiar é b − ℓ = F − g + 1.
- Como nL = n + nA, para n ≥ n₀ := F − g + 1,

  #nL = (F − 1)n + 1 − e,  com e = #ℰ(F − L) constante.

- Portanto, para n ≥ n₀,

  β(n) = (F − 2g + 1)n + (g − e),

  uma reta de inclinação F − 2g + 1. Essa inclinação é ≤ 0, porque F ≤ 2g − 1 (Eliahou et al., Prop. 3.2).

**Consequência:** Buch(S) se obtém calculando β(n) diretamente para 2 ≤ n ≤ n₀ + 1 e, se β(n₀ + 1) ≥ 1, seguindo a reta até ela ficar ≤ 0. Como n₀ + 1 = F − g + 2 ≤ g + 1, isso custa pouco: só ~2,2× o teste com n ≤ 10, medido em g ≤ 30.

**Casos à parte:**
- **m = 2:** S = ⟨2, 2g + 1⟩ e Buch(S) = ∅. É a própria prova do Teorema 3.3 de Eliahou et al.
- **g ≤ 2:** nenhum semigrupo viola. Isso foi conferido por computador e também é imediato.

## Como o programa confere a si mesmo

Para cada semigrupo, o modo `exato` (`bin/buchweitz.exe exato G`) também verifica se #(n₀+1)L − #n₀L = F − 1, o que o teorema garante. Os casos em que isso falha são contados na coluna `falha_afim`. Se o teorema tivesse sido aplicado de forma errada, apareceriam casos nessa coluna. Uma segunda coluna, `infinito`, conta semigrupos com inclinação 0 e β ≥ 1, que contradiriam a finitude provada por Eliahou et al.

## Resultados

- **g ≤ 30** (teste inicial): as contagens exatas são **iguais** às de n ≤ 10, com `falha_afim` = 0, `infinito` = 0 e nenhuma violação além de n₀ + 1.
- **g ≤ 44** (`logs/extras/exato_G44.log`; 3 h 24 min com 16 threads; ≈1,4 · 10¹⁰ semigrupos):
  - as contagens exatas, para todo n ≥ 2, são **idênticas** às de n ≤ 10 em todos os gêneros;
  - `falha_afim` = 0, `infinito` = 0 e nenhuma violação depois de n₀ + 1;
  - portanto, **nenhum semigrupo de gênero ≤ 44 viola a condição só em n ≥ 11**, e o maior n violado até g = 44 é 10.
  - Tabela completa: `docs/resultados.md`.
- **g ≤ 45** (extra F, `logs/extras/exato_G45.log`; 6 h 04 min; ≈2,3 · 10¹⁰ semigrupos): `falha_afim` = 0 e `infinito` = 0. Em g = 45 aparece a primeira violação em **n = 11**, com 5 semigrupos.

A varredura com N = 20 (`logs/fase4/23_N_maior/G44_N20_t16.log`) foi **interrompida de propósito** depois de 50 min, sem resultado: o modo exato responde a pergunta para **todos** os n, e não só para n ≤ 20, com custo estimado menor (≈2,2× o de n ≤ 10, medido em g ≤ 30; o de n ≤ 20 cresceria com N²).

## Referências

- GRANVILLE, A.; WALKER, A. A tight structure theorem for sumsets. *Proceedings of the American Mathematical Society*, v. 149, 2021. arXiv:2006.01041.
- ELIAHOU, S.; GARCÍA-GARCÍA, J. I.; MARÍN-ARAGÓN, D.; VIGNERON-TENORIO, A. The Buchweitz set of a numerical semigroup. *Bull. Braz. Math. Soc., New Series*, v. 54, n. 1, art. 4, 2023.
