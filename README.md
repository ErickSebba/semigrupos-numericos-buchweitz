# A condição de Buchweitz via programação

Repositório da iniciação científica **"O estudo da condição de Buchweitz via programação"**, plano de trabalho do projeto *Curvas algébricas e semigrupos numéricos* (VIC/UFMT, ciclo 2024–2025, Campus Várzea Grande).

- **Aluno:** Erick G. B. Sebba (Engenharia de Computação)
- **Orientador:** Prof. Dr. Gilberto Brito de Almeida Filho
- **Parceria no trabalho com saltos entre lacunas e nos resumos do CNMAC 2024:** Téo M. P. da Silva

O repositório guarda o código da época **como ele era**, a reprodução desse código com logs e uma versão corrigida que leva a verificação até o **gênero 44**.

**Para ler sem rodar nada:**
- [resumo da revisão (2 páginas)](docs/resumo-para-orientador.md)
- [tabela de resultados](docs/resultados.md)
- [figuras](resultados/figuras/)

**Para ver funcionando no Windows, sem programar:** instale o GAP e dê dois cliques em `rodar_exemplos.bat` (demonstração guiada) ou em `menu.bat` (menu para testar os próprios exemplos, com os resultados gravados em `logsmenu`). O passo a passo está em [docs/como-rodar.md](docs/como-rodar.md).

*Summary in English: [README.en.md](README.en.md).*

## O problema

Um **semigrupo numérico** S é um subconjunto de ℕ₀ que contém o 0, é fechado para a soma e deixa de fora um número finito de naturais. Os números que ficam de fora são as **lacunas** L, e o **gênero** g é quantas lacunas existem. Se S é um semigrupo de Weierstrass, vale a **condição de Buchweitz**:

  #nL ≤ (2n − 1)(g − 1)  para todo n ≥ 2,

em que nL é o conjunto das somas de n lacunas, com repetição. Quando a desigualdade falha para algum n, S **não** é de Weierstrass. O objetivo da IC era verificar essa condição por computador em todos os semigrupos de um gênero. As definições, com exemplos feitos à mão, estão em [`docs/definicoes.md`](docs/definicoes.md).

## O que foi feito na IC (2024–2025)

- Estudo de semigrupos numéricos, semigrupos de Weierstrass e da condição de Buchweitz.
- Protótipo em C das somas de n lacunas.
- Funções no GAP, com o pacote NumericalSgps:
  - `somaDosElementos`, que calcula #nL com `Tuples`;
  - `buchweitz`;
  - filtro por multiplicidade;
  - `main`.
- Com o Téo, funções para o maior salto entre lacunas (`kjump`, `showk`, `ksgps`).
- Resultado registrado na época: no gênero 16, multiplicidade 13, n ≤ 5, dois semigrupos violam a condição.
- Limite encontrado na época: o GAP ficava horas ou dias rodando até dar erro de memória.

O código da época está em [`original/`](original/), recuperado do texto dos relatórios e das anotações. A tabela de origem de cada função está em [`original/README.md`](original/README.md).

## O que mudou nesta revisão (2026)

1. **Reprodução.** O código original rodou sem alterações, e **todas as saídas guardadas na época se repetiram de forma idêntica**. O erro de memória também se reproduziu (`logs/fase3/`).
2. **Correção da causa do erro de memória.** `Tuples` gera e guarda gⁿ tuplas para achar no máximo ~2gn somas distintas. A versão nova calcula kL a partir de (k−1)L. Resultados com os mesmos parâmetros da época:

   | Chamada | Original | Nova |
   |---|---|---|
   | `main(16,5,13)` | 639 s | 0,20 s |
   | `main(16,6,13)` | 2 h 46 min, no limite de 2 GB | 0,22 s |
   | `main(16,7,13)` | erro de memória | 0,25 s |

3. **Gêneros maiores.** Um programa em C percorre a árvore de todos os semigrupos sem guardá-los na memória, em paralelo. O GAP pode chamar esse programa (`src/gap/ponte_c.g`). Todos os semigrupos com g ≤ 44 (≈14 bilhões) foram testados em 51 min para n ≤ 10 e, de forma exata para todo n, em 3 h 24 min.
4. **Outras correções.** São 16 problemas no total, cada um com motivo e comparação antes × depois, em [`docs/comparacao.md`](docs/comparacao.md). Entre eles: saída repetida, filtro de uma única multiplicidade, `ksgps` com variável inexistente e `SumsOfNGaps` sem repetição.
5. **Testes e previsão de tempo.** Os testes rodam com um único comando. O tempo foi previsto pela complexidade antes de cada execução longa, com erro entre −18% e +11% ([`docs/complexidade.md`](docs/complexidade.md)).

## Resultados

A tabela completa está em [`docs/resultados.md`](docs/resultados.md). Conferências com a literatura:
- **n_g:** idêntico à OEIS A007323 para todo g ≤ 44;
- **NB₂(g):** idêntico à tabela de Komeda (1998), citada por Kaplan e Ye (2013), para g = 16…25.

Seleção da tabela. A verificação é **exata**: vale para todo n ≥ 2, e não só até um N fixo ([extra D](docs/extras/D-verificacao-exata.md)).

| g | n_g | violam em n = 2 | violam (algum n) | violam só em n ≥ 3 | maior n violado |
|---|---|---|---|---|---|
| 16 | 4 806 | 2 | 2 | 0 | 2 |
| 19 | 22 464 | 31 | 32 | 1 | 3 |
| 20 | 37 396 | 67 | 68 | 1 | 3 |
| 25 | 467 224 | 1 944 | 1 973 | 29 | 5 |
| 30 | 5 646 773 | 37 598 | 37 825 | 227 | 7 |
| 35 | 66 687 201 | 615 762 | 617 538 | 1 776 | 8 |
| 40 | 774 614 284 | 9 131 247 | 9 144 274 | 13 027 | 9 |
| 44 | 5 460 401 576 | 75 759 711 | 75 820 846 | 61 135 | 10 |

Observações:

- **O menor semigrupo que passa em n = 2 e falha em n = 3** tem gênero 19: S = ⟨16, …, 25, 28, 29⟩, com #2L = 54 = 3·18 e #3L = 91 > 5·18. Foi conferido com a função original, por força bruta. Ele é o primeiro de uma família infinita cujo conjunto de Buchweitz é exatamente {3} ([extra C](docs/extras/C-familia-so-n3.md), com demonstração).
- **O maior n violado cresce devagar com o gênero:** n = 7 aparece em g = 30, n = 9 em g = 37 e n = 10 em g = 41. Mesmo assim, nenhum semigrupo de gênero ≤ 44 viola a condição **só** em n ≥ 11.
- **Satisfazer a condição não prova que S é de Weierstrass:** ela é só uma condição necessária ([`docs/em-aberto.md`](docs/em-aberto.md)).

## Extras (além do escopo da IC)

| | Assunto | Onde |
|---|---|---|
| A | Figuras geradas direto dos logs | [`resultados/figuras/`](resultados/figuras/) |
| B | Maior salto entre lacunas (*pure κ-sparse gapsets*, do trabalho com o Téo): Tabela 3 de Almeida Filho e Bernardini estendida até g = 44, termos das sequências OEIS A348619 e A374773 e conferência das Questões 6.1 e 6.2 | [`docs/extras/B-maior-salto.md`](docs/extras/B-maior-salto.md) |
| C | Família de semigrupos com conjunto de Buchweitz {3}, com demonstração | [`docs/extras/C-familia-so-n3.md`](docs/extras/C-familia-so-n3.md) |
| D | Verificação exata para todo n, pelo teorema de Granville e Walker (2021) | [`docs/extras/D-verificacao-exata.md`](docs/extras/D-verificacao-exata.md) |
| E | Busca de padrões com aprendizado de máquina clássico (fase 1): regras simples não separam os violadores; 54 famílias candidatas testadas até m = 100 (1 constante, 3 que se estabilizam em [3, 4] ou [3, 5], 50 que crescem); todo conjunto de Buchweitz com g ≤ 32 é um intervalo (Questão 4.1 de Eliahou et al.); nenhum violador com profundidade q ≥ 6 até g = 32 | [`E-plano.md`](docs/extras/E-plano.md), [`E-padroes.md`](docs/extras/E-padroes.md), [`E-familias.md`](docs/extras/E-familias.md) |

Os extras ainda precisam ser revisados pelo orientador.

## Como rodar

Requisitos:
- GAP ≥ 4.14 com o pacote NumericalSgps. Foram usados o GAP 4.16.1 e o NumericalSgps 1.4.0.
- Para a parte em C, GCC com OpenMP. Foi usado o GCC 16.2 (WinLibs).

No GAP:

```gap
LoadPackage("numericalsgps");
Read("src/gap/buchweitz.g");
L := Concatenation([1..12], [19,21,24,25]);;   # exemplo de Buchweitz, g = 16
CardinalidadesDasSomas(L, 3);                   # [ 16, 46, 73 ]
ConjuntoDeBuchweitz(L, 10);                     # [ 2 ]  (viola só em n = 2)
r := VarreduraBuchweitz(16, 10);;               # todos os 4806 semigrupos de gênero 16
[r.total, r.falhamN2, r.falhamAte];             # [ 4806, 2, 2 ]
mainCorrigida(16, 5, 13);                       # mesma interface da main original
```

Em C, pelo terminal:

```bash
gcc -O3 -mpopcnt -fopenmp -static -o bin/buchweitz.exe src/c/buchweitz.c
./bin/buchweitz.exe arvore 30 10           # todos os semigrupos com g <= 30, n <= 10
echo "1 2 3 7" | ./bin/buchweitz.exe lacunas 4   # #1L..#4L de <4,5,6>
```

Testes (tudo com um comando):

```bash
bash tests/rodar_testes.sh
```

Para reproduzir um experimento com log, use `scripts/rodar_gap.sh` ou `scripts/rodar_c.sh`. As chamadas usadas estão em `experimentos/`.

## Organização

| Pasta | Conteúdo |
|---|---|
| `rodar_exemplos.bat` | demonstração guiada no Windows (dois cliques) |
| `menu.bat` | menu interativo no Windows: escolher a função, digitar os valores, gravar o log |
| `exemplos/` | os arquivos da demonstração e do menu |
| `original/` | código da época, sem correções, e as saídas guardadas |
| `src/gap/`, `src/c/` | versão corrigida em GAP e em C |
| `tests/` | testes |
| `scripts/` | executores que gravam os logs e geram tabelas e figuras |
| `experimentos/` | as chamadas de cada experimento |
| `logs/` | logs completos: `fase3/` (original), `fase4/` (nova), `extras/`, `testes/` |
| `resultados/` | tabelas (CSV), figuras, números de referência e violadores encontrados |
| `docs/` | como rodar, definições, metodologia, comparação, complexidade, resultados, extras, pontos em aberto e referências |

Os nomes de usuário que apareciam em caminhos de arquivo nos logs foram trocados por `usuario`.

## Licença e citação

- **Código:** MIT ([`LICENSE`](LICENSE)).
- **Textos e dados:** CC BY 4.0 ([`LICENSE-CC-BY-4.0.md`](LICENSE-CC-BY-4.0.md)).
- **Para citar:** veja [`CITATION.cff`](CITATION.cff), ou use o botão "Cite this repository" do GitHub.

## Referências principais

A lista completa, em ABNT, está em [`docs/referencias.md`](docs/referencias.md).

- ALMEIDA FILHO, G. B. *Propriedades de gapsets, construção de cotas para a quantidade de gapsets de gênero g e semigrupos de Weierstrass*. Tese (Doutorado em Matemática), IMECC/Unicamp, 2022.
- ALMEIDA FILHO, G. B.; BERNARDINI, M. On pure κ-sparse gapsets. *Semigroup Forum*, v. 104, p. 213–227, 2022.
- ELIAHOU, S. et al. The Buchweitz set of a numerical semigroup. *Bull. Braz. Math. Soc., New Series*, v. 54, art. 4, 2023.
- KAPLAN, N.; YE, L. The proportion of Weierstrass semigroups. *J. Algebra*, v. 373, p. 377–391, 2013.
- KOMEDA, J. Non-Weierstrass numerical semigroups. *Semigroup Forum*, v. 57, p. 157–185, 1998.
- ROSALES, J. C.; GARCÍA-SÁNCHEZ, P. A. *Numerical semigroups*. Springer, 2009.
- DELGADO, M.; GARCÍA-SÁNCHEZ, P. A.; MORAIS, J. *NumericalSgps*, versão 1.4.0 (pacote GAP).
- OEIS A007323: número de semigrupos numéricos de gênero n.
