# O que ainda está em aberto

## 1. Até que n é preciso testar? (resolvido para cada semigrupo; ver extra D)

O programa da fase 4 testava n = 2, …, N. Não encontrar violação até N não prova nada, e a partir de g = 41 já havia violações em n = 10 = N.

- **Resolvido nesta revisão** ([extra D](extras/D-verificacao-exata.md)): pelo Teorema 1 de Granville e Walker (2021), para n ≥ F − g + 1 a diferença β(n) = #nL − (2n−1)(g−1) é uma reta de inclinação F − 2g + 1 ≤ 0. Logo, basta testar até n = F − g + 2, que é no máximo g + 1, para saber o conjunto de Buchweitz **inteiro** de cada semigrupo. A verificação exata de todos os semigrupos com g ≤ 44 deu as mesmas contagens do teste com n ≤ 10.
- **Ainda em aberto:**
  - O argumento precisa ser revisado por um especialista antes de ser citado como prova.
  - Não se sabe como o maior n violado cresce com g. Os dados mostram crescimento lento:

    | n | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
    |---|---|---|---|---|---|---|---|---|
    | menor g | 19 | 22 | 24 | 28 | 30 | 34 | 37 | 41 |

  - Eliahou et al. (Prop. 3.7) constroem semigrupos em que o maior n violado cresce com k. A pergunta seria qual é o maior n possível para cada g.

## 2. Família que falha só em n = 3

Os únicos semigrupos com g ≤ 21 que passam em n = 2 e falham em algum n ≤ 10 têm lacunas

  L = [1, m−1] ∪ {2m−6, 2m−5, 2m−2, 2m−1},  com m = 16, 17, 18 (g = 19, 20, 21).

Em todos eles, Buch ∩ [2, 10] = {3}.
- **Demonstrado nesta revisão** ([extra C](extras/C-familia-so-n3.md)): para todo m ≥ 16, Buch(S_m) = {3}; para 7 ≤ m ≤ 15, Buch(S_m) = ∅. A demonstração ainda precisa ser revisada pelo orientador.
- **Ainda em aberto:**
  - Esta família não aparece nas fontes consultadas (Kaplan e Ye; Eliahou et al.). Isso **não** quer dizer que seja inédita: o artigo de Komeda (1998) não foi lido diretamente.
  - Existem outras famílias infinitas com Buch = {3}, ou com Buch = {k} para outros k? Isso se liga à Questão 4.3 de Eliahou et al., sobre quais conjuntos são conjuntos de Buchweitz.

## 3. Referências a confirmar

- ~~Dados do periódico de Eliahou et al.~~ Resolvido: Bull. Braz. Math. Soc., New Series, v. 54, n. 1, art. 4, 2023 (Crossref).
- Tese do orientador: IMECC/Unicamp, defesa em 24/02/2022 (lista de teses do programa); o link permanente do repositório da Unicamp não foi encontrado.
- Dissertação de R. R. M. Silva, "Sobre semigrupos numéricos": ano (2006 ou 2019) e grau a confirmar.

## 4. Correções de texto (relatório final e slides)

| Onde | Está escrito | O certo |
|---|---|---|
| Relatório, Revisão da literatura | `#nL<(2n-1)(g-1) para n>2` | #nL ≤ (2n−1)(g−1) para n ≥ 2 |
| Relatório, Metodologia | ⟨4,5,6⟩ "com gênero 3" | gênero 4 (lacunas 1, 2, 3, 7) |
| Relatório, Metodologia | "o número de lacunas a serem somadas (g)" | (n) |
| Relatório, Resumo | "parâmetro nnn" | "parâmetro n" (provável erro de digitação) |
| Relatório e slides, ref. [3] | NumericalSgps "Version 1.2.2, 2020" | as versões usadas foram 1.3.1 (anotações) e 1.4.0 (seminário) |
| Relatório, referências | [4] repetido, [6] ausente; Eliahou et al. aparece duas vezes ([4] e [8]) | numeração corrigida em `docs/referencias.md` |
| Slide 6 | "46 ≤ 45" | 46 > 45 (é a violação) |
| Slides, ref. [4] | Eliahou et al. "[S.l.: s.n.], [s.d.]" | referência completa (`docs/referencias.md`) |
