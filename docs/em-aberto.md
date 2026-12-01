# O que ainda está em aberto

## 1. Até que n é preciso testar?

O programa testa n = 2, …, N. Encontrar uma violação **prova** que S não é de Weierstrass. Não encontrar nenhuma até N **não prova nada**.

- Eliahou et al. (Teorema 3.3) provam que Buch(S) é finito para g ≥ 2, mas a prova não dá uma cota explícita para n. Kaplan e Ye (2013) também não dão.
- Nos dados desta revisão (todos os semigrupos com g ≤ 44, N = 10; `docs/resultados.md`), o maior n violado **cresce devagar com o gênero**. As primeiras violações em cada n aparecem em:

  | n | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
  |---|---|---|---|---|---|---|---|---|
  | menor g | 19 | 22 | 24 | 28 | 30 | 34 | 37 | 41 |

  A partir de g = 41 já há violações em n = 10, o maior n testado. Portanto, para g ≥ 41 é bem possível que existam semigrupos que só violam em n ≥ 11 e que não foram contados.
- **Conferência com N = 30** (`logs/fase4/23_N_maior/G36_N30_t16.log`, 268 s): para todo g ≤ 36, as contagens são idênticas às de N = 10, e não há nenhuma violação com 10 ≤ n ≤ 30. Para refazer a conferência em g ≤ 44 com N = 20 ou 30, a estimativa é de 3 a 5 vezes o tempo de N = 10, ou seja, umas 3 a 4 h.
- **Caminho possível:** Eliahou et al. mostram que, para n grande, |nL| = (F − 1)n + b, com b ≤ 1 (Cor. 2.2, quando {1,2} ⊆ L). Disso sai que β(n) = |nL| − (2n−1)(g−1) fica, para n grande, linear em n, com inclinação F − 2g + 1 ≤ 0. Se for possível detectar computacionalmente quando |nL| já entrou nesse regime, a verificação passa a ser completa para cada S. A cota de Nathanson citada por eles, n ≥ (g−2)(F−2)(F−1), é grande demais para usar em todos os semigrupos.

## 2. Família que falha só em n = 3

Os únicos semigrupos com g ≤ 21 que passam em n = 2 e falham em algum n ≤ 10 têm lacunas

  L = [1, m−1] ∪ {2m−6, 2m−5, 2m−2, 2m−1},  com m = 16, 17, 18 (g = 19, 20, 21).

Em todos eles, Buch ∩ [2, 10] = {3}.
- Fica em aberto se isso vale para todo m ≥ 16 e se há uma prova curta. Ela pode seguir o modelo da Prop. 3.5 de Eliahou et al., que trata de uma família parecida, {2m−7, 2m−6, 2m−2, 2m−1}.
- Esta família não aparece nas fontes consultadas (Kaplan e Ye; Eliahou et al.). Isso **não** quer dizer que seja inédita: o artigo de Komeda (1998) não foi lido diretamente.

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
