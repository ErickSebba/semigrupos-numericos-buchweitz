# Original × nova: problemas, correções e medidas

Os logs "antes" estão em `logs/fase3/` (código de `original/`, sem alteração). Os logs "depois" estão em `logs/fase4/`. O ambiente é o mesmo nas duas fases: GAP 4.16.1, NumericalSgps 1.4.0, Ryzen 7 5700G, 32 GB, Windows 11.

## 1. Lista de problemas e correções

| # | Problema (onde) | Motivo da correção | Correção (onde) | Antes → depois |
|---|---|---|---|---|
| P1 | `somaDosElementos` usa `Tuples(gaps, n)`, que gera e guarda gⁿ tuplas (versões 11–15) | Tempo e memória exponenciais. Gera 16⁵ ≈ 1 milhão de listas para achar no máximo ~80 somas distintas. É a causa do erro de memória | `CardinalidadesDasSomas`: monta kL a partir de (k−1)L com lista booleana (GAP) ou vetor de bits (C). Ver `docs/complexidade.md` | `main(16,5,13)`: 636 s → 0,20 s. `main(16,7,13)`: erro de memória → 0,25 s |
| P2 | Versão "sem limite de n": `while true` sem condição de parada (versão 12) | Nunca termina; trava por horas até estourar a memória | O n máximo vira parâmetro (`N`) e é registrado no resultado | erro de memória em 239 s → gênero 16 inteiro com N = 30 em 13 s |
| P3 | `buchweitz` adiciona o mesmo gapset uma vez por n violado; `main` imprime `[ [ ], [..], ..]` (versões 11–15) | Saída difícil de ler, com vazios e repetições; não diz **qual** n foi violado | `ConjuntoDeBuchweitz` devolve os n violados; `VarreduraBuchweitz` devolve cada violador uma vez, com m e os n | saída com 4 mil `[ ]` (log 11) → lista limpa + contagens |
| P4 | `main` só testa uma multiplicidade; o resultado "2 semigrupos em g = 16" valia só para m = 13 | Conclusão parcial apresentada como se fosse do gênero inteiro | `VarreduraBuchweitz(g, N)` testa todas as multiplicidades; `m` virou filtro opcional | g = 16, todas as m: 4806 testados, 2 violam (os dois têm m = 13) |
| P5 | `funcAuxiliar` usa `SN[2]` como multiplicidade | Funciona no NumericalSgps (S[2] é o 2º elemento de S), mas depende de um detalhe pouco óbvio | `Multiplicity(S)` | mesmos resultados (logs 10 × 14) |
| P6 | `ksgps(g)` usa a variável `n`, que não existe (versão 05) | Erro: `Variable: 'n' must have an assigned value` | `ksgpsCorrigida` em `src/gap/saltos.g` | erro → funciona (teste em `tests/buchweitz.tst`) |
| P7 | `kjump` acessa `G[i][2]`; quebra com gênero 1 | Erro de índice | `MaiorSalto` devolve 0 com menos de 2 lacunas | — |
| P8 | `SumsOfNGaps` usa `Combinations` (sem repetição) (versão 08) | **Resultado errado sem aviso**: dá 2L = {4} para ⟨2,5⟩, quando o certo é {2,4,6} | `SomasDeNLacunas` | {4} → {2,4,6} |
| P9 | `SumOfGaps` tem uma linha solta `[1,3,5,7]` (versão 06) | Erro de sintaxe; a função não é definida | absorvida por `SomasDeNLacunas` | — |
| P10 | 1ª `buchweitz`: `combinações` com ç, `Set(somas);` descartado, compara inteiro com `[ ... ]` (versão 09) | Não roda; e, se rodasse, a comparação com uma lista seria sempre verdadeira | absorvida por `ConjuntoDeBuchweitz` | — |
| P11 | 1ª `percorreTodasAsLacunas`: `function(g);`, passa todos os gapsets de uma vez (versão 10) | Não roda | absorvida por `VarreduraBuchweitz` | — |
| P12 | `RemoverDuplicados(...)` com o retorno descartado (versão 11) | A função não tinha efeito | `Set` / registro por violador | — |
| P13 | C: `aux` usado sem valor inicial (c/01) | Imprime lixo (`-783919456`) | substituído por `src/c/buchweitz.c` | — |
| P14 | C: `somarecursiva` não remove somas repetidas; vetor fixo de 10000 posições (c/02) | Não calcula #nL; estoura com vetores maiores | vetor de bits de tamanho N·F | — |
| P15 | `NumericalSemigroupsWithGenus(g)` monta a lista inteira de semigrupos | Para g grande, a lista não cabe na memória (n_40 ≈ 7,7·10⁸) | percurso em profundidade da árvore em C, com memória O(g) por thread | g ≤ 25 em 0,36 s; g ≤ 32 em 76 s com 1 thread |
| P16 | Só n ≤ N é testado; "não violar até N" não prova nada | Não havia, na literatura que o projeto consultava, uma cota explícita para n | modo `exato` do C: pelo Teorema 1 de Granville e Walker (2021), basta testar até n = F − g + 2; acima disso, β(n) é uma reta descendente ([extra D](extras/D-verificacao-exata.md)) | g ≤ 44: contagem exata para todo n, idêntica à de n ≤ 10, em 3 h 24 min |

Erros nos textos (relatório e slides) estão em `docs/em-aberto.md`, seção "Correções de texto".

## 2. Mesmos parâmetros, antes × depois

Tempo de parede do "antes" (inclui ~2,7 s de inicialização do GAP). Tempo interno do GAP (`Runtime()`) no "depois".

| Chamada | Original (fase 3) | Nova em GAP (fase 4) | Resultado |
|---|---|---|---|
| `main(14,4,13)` | 4,2 s | 0,05 s | nenhum viola (igual) |
| `main(14,5,13)` | 33 s | 0,03 s | nenhum viola (igual) |
| `main(15,4,13)` | 10 s | 0,08 s | nenhum viola (igual) |
| `main(16,3,13)` | 4,5 s | 0,17 s | os mesmos 2 gapsets |
| `main(16,5,13)` | **639 s** | **0,20 s** | os mesmos 2 gapsets |
| `main(16,6,13)` | **9 989 s (2 h 46 min)**, pico de ~1,97 GB | 0,22 s | os mesmos 2 gapsets |
| `main(16,7,13)` | **erro de memória** (275 s) | 0,25 s | 2 gapsets |
| sem limite de n, g = 16 | **erro de memória** (239 s) | N = 30, todas as m: 13 s | 4806 testados, 2 violam (só em n = 2) |
| g = 16, N = 3, todas as m (`percorreTodasAsLacunas(16,3)`) | 12,4 s | 0,72 s | 2 violam |

Conferência cruzada: GAP novo × C em todos os 6962 semigrupos de gênero 2–15, de #1L a #6L, sem nenhuma divergência (`logs/fase4/02_ponte_gap_c.log`). A função nova também foi conferida contra a original (`Tuples`) em todos os semigrupos de gênero 2–7, n = 1…4 (`tests/buchweitz.tst`).
