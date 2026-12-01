# Código original da IC (2024–2025)

Esta pasta guarda o código **como ele estava na época**: os mesmos nomes, a mesma lógica e os mesmos erros. Não sobrou nenhum arquivo `.g`. Todo o código abaixo foi recuperado do texto dos documentos da IC:

- **anotações** — `iniciação cientifica GAP.pdf` (21 páginas, exportado do Google Docs);
- **relatório final** — PDF entregue em out/2025;
- **Word de set/2025** — versão anterior do relatório final;
- **slides** — apresentação no 33º Seminário de ICT da UFMT.

Aqui nada foi corrigido. As correções ficam em `src/`.

Autoria: os arquivos 01–05 (`kjump`, `showk`, `ksgps`) foram escritos por Erick G. B. Sebba e Téo Mattos P. da Silva, juntos, no trabalho dos saltos entre lacunas. Os demais são de Erick G. B. Sebba. A orientação foi do Prof. Gilberto Brito de Almeida Filho.

## Funções recuperadas

"Página" é a página do PDF de origem.

| Arquivo | Funções | O que faz | Origem (página) | Completo? |
|---|---|---|---|---|
| `anotacoes/01_kjump_comentado.g` | `kjump(n, ng)` | Maior salto entre lacunas consecutivas de cada semigrupo de gênero `n`; o nº de semigrupos `ng` é passado à mão | anotações p. 3 | Sim (traz a chamada `kjump(5,12)`) |
| `anotacoes/02_kjump_sem_comentarios.g` | `kjump(n, ng)` | A mesma função, sem comentários | anotações p. 3–4 | Sim |
| `anotacoes/03_kjump_sem_ng.g` | `kjump(g)` | Calcula `ng` sozinha com `Length(L)` | anotações p. 4 | Sim (quebra para g = 1) |
| `anotacoes/04_showk.g` | `showk(kj, g)` | Conta quantos semigrupos têm cada maior salto k | anotações p. 4 | Sim |
| `anotacoes/05_ksgps.g` | `ksgps(g)` | Imprime os semigrupos com 3k = 2g | anotações p. 5–6 | Texto completo; **não roda**: usa `n`, que não foi definido (o parâmetro é `g`) |
| `anotacoes/06_SumOfGaps.g` | `SumOfGaps(gaps)` | Conjunto 2L para S = ⟨2,5⟩ | anotações p. 6 | Tem uma linha solta `[1,3,5,7]` dentro da função |
| `anotacoes/07_contando_Ln.g` | `SumOfGaps(gaps)` | Conjunto 2L e sua cardinalidade | anotações p. 6–7 | Sim |
| `anotacoes/08_SumsOfNGaps.g` | `SumsOfNGaps(gaps, n)` | Somas de n lacunas, n = 1..30 | anotações p. 7–8 | Sim; usa `Combinations` (sem repetição), então não calcula nL |
| `anotacoes/09_buchweitz_v1_codigo_gap_erick.g` | `somaDosElementos`, `buchweitz(gaps, n, g)` | 1ª versão do teste de Buchweitz | anotações p. 9–11 | Não: `combinações` com ç ≠ `combinacoes`; `Set(somas);` é descartado; compara um inteiro com uma lista `[ ... ]` |
| `anotacoes/10_percorreTodasAsLacunas_nao_testada.g` | `percorreTodasAsLacunas(g)` | Rodar `buchweitz` em todo o gênero g | anotações p. 11 | Não (marcada "não testada"): `function(g);` com `;`; passa todos os gapsets de uma vez; não retorna nada |
| `anotacoes/11_teste_juntando_todos.g` | `RemoverDuplicados`, `somaDosElementos`, `buchweitz`, `percorreTodasAsLacunas(g, n)` | 1ª versão que funciona de ponta a ponta | anotações p. 12–14 | Sim ("sem erro de sintaxe"); o retorno de `RemoverDuplicados` é descartado |
| `anotacoes/12_buchweitz_sem_limite_de_n.g` | `somaDosElementos`, `buchweitz(gaps, g)`, `percorreTodasAsLacunas(g)` | Tenta todos os n | anotações p. 14–16 | Completo, mas `while true` não tem saída: nunca termina (causou o erro de memória) |
| `anotacoes/13_buchweitz_n_limitado_testada.g` | `somaDosElementos`, `buchweitz(gaps, n, g)`, `percorreTodasAsLacunas(g, n)` | Testa n = 2..n_max em todo o gênero g | anotações p. 16–18 | Sim (marcada "testada") |
| `anotacoes/14_main_multiplicidade_nao_testada.g` | `funcAuxiliar`, `filtroDaMultiplicidade`, `somaDosElementos`, `buchweitz`, `main(g, n, m)` | Versão final: filtra por multiplicidade | anotações p. 18–21 | Sim; marcada "não testada", mas os slides mostram que rodou |
| `relatorio-final/15_versao_relatorio_final_2025-10.g` | as mesmas de 14 | Versão impressa no relatório entregue (igual à dos slides) | relatório final p. 14–16 (numeração impressa 9–11) | Sim; igual à 14, exceto a variável `combinacoes`, que vira `multiplicidade`, e a falta do `LoadPackage` |
| `relatorio-final/16_anexo_A_word_2025-09.g` | 11 + 13 + 14 juntas | Anexo A do Word de setembro | Word, Anexo A | Sim; não traz lógica nova |
| `c/01_teste_saltos.c` | `main` | Esboço do cálculo de saltos em C | anotações p. 2 | Não: o corpo do `if` está vazio e `aux` não é inicializado |
| `c/02_somarecursiva.c` | `somarecursiva`, `main` | Somas de n elementos **com repetição** (protótipo de nL) | anotações p. 8–9 | Sim; vetor fixo de 10000 posições, sem remover somas repetidas |

`anotacoes/00_links_de_estudo.txt` guarda os links de estudo da p. 1–2.

## Saídas da época (`saidas-da-epoca/`)

| Arquivo | Conteúdo | Origem |
|---|---|---|
| `01_gaps_genero5_e_genero2.txt` | Lacunas dos 12 semigrupos de gênero 5 (NumericalSgps 1.3.1); g = 2 sem o comando que produziu a saída | anotações p. 2–3 |
| `02_showk_genero10_e_11.txt` | Distribuição do maior salto para g = 10 e g = 11 | anotações p. 5 |
| `03_erro_memoria_tuples.txt` | Erro de memória em `Tuples` (GAP 4.14.0 em Linux) | anotações p. 16 |
| `04_main_16_n3_n5_m13_e_erro.txt` | `main(16,3,13)`, `main(16,5,13)` e o erro de memória | Word, Anexo B |
| `05_main_slides_seminario.txt` | `main(16,3,13)`, `main(14,4,13)`, `main(14,5,13)`, `main(15,4,13)` (NumericalSgps 1.4.0, GAP no Windows) | slides p. 12–13, **transcrito de captura de tela** |

## Junções e limpezas feitas na extração

A extração de texto do PDF quebra linhas longas. Só essas quebras foram desfeitas. Nos casos em que o texto estava dentro de uma string, a quebra também impediria o código de rodar. Os números de linha são do texto extraído com `pdftotext -layout`.

| Arquivo | O que foi feito |
|---|---|
| `06_SumOfGaps.g` | Comentário "… do conjunto de / lacunas" juntado numa linha. String do `Print` "… do semigrupo / S=<2,5>: " juntada numa linha. |
| `07_contando_Ln.g` | As mesmas duas junções do 06. |
| `08_SumsOfNGaps.g` | String do `Print` "… do conjunto de lacunas do / semigrupo S=<2,5>: " juntada numa linha. |
| `c/02_somarecursiva.c` | Juntadas numa linha: o comentário da função, a assinatura de `somarecursiva`, os argumentos das duas chamadas e a string do `printf("Calculando … elementos / do conjunto...\n")`, que estava quebrada com uma linha em branco no meio. Removidos os caracteres invisíveis U+200B (espaço de largura zero do Google Docs) das linhas do `main`. |
| `15_versao_relatorio_final_2025-10.g` | Removidos os cabeçalhos e rodapés de página do formulário da UFMT, que caíam no meio do código. |
| `16_anexo_A_word_2025-09.g` | Quebras de linha recuperadas do `.docx` (`<w:br/>`); entidades XML (`&gt;` etc.) decodificadas. |
| todos os de `anotacoes/` | Recuo e linhas em branco mantidos como saíram no PDF. Títulos de seção ("FUNÇÃO NÃO TESTADA…", "Código gap Erick: #Linha teste") ficaram fora dos arquivos e aparecem na tabela acima. |

Nenhuma outra mudança foi feita: nomes, acentos em identificadores (`combinações`), `;;` duplos e erros de lógica estão como no original.
