# Fase 3 — reprodução do código original

O código de `original/` foi rodado sem nenhuma alteração. Cada log traz, no cabeçalho, o comando, a data, a máquina, as versões, os limites, a situação final e o tempo, seguidos da entrada e da saída completas.

## Ambiente

- GAP 4.16.1 (instalador oficial para Windows), NumericalSgps 1.4.0. É o mesmo pacote dos slides do seminário.
- Limite de memória: o padrão do GAP, `-o 2g`, a menos que o log diga outra coisa.
- Windows 11 Pro, AMD Ryzen 7 5700G, 32 GB de RAM.
- Executor: `scripts/rodar_gap.sh`. Ele concatena os arquivos `.g` e os entrega ao GAP pela entrada padrão, como se fossem colados no terminal. As chamadas ficam em `experimentos/fase3/`.
- O tempo de parede inclui cerca de 2,7 s de inicialização do GAP e do pacote.

## Comparação com as saídas da época

| Log | O que roda | Resultado | Comparação com a época |
|---|---|---|---|
| `00_gaps_genero5_e_2.log` | `List(NumericalSemigroupsWithGenus(5), Gaps)` e g = 2 | 12 e 2 gapsets | **Idêntico** a `saidas-da-epoca/01`, inclusive na ordem |
| `01_kjump_comentado.log` | `kjump(5,12)` | `[ 1, 2, 3, 4, 5, 4, 2, 2, 3, 2, 3, 2 ]` | Não havia saída guardada; conferido à mão contra os gapsets de g = 5 |
| `02_kjump_sem_comentarios.log` | `kjump(5,12)` | igual ao 01 | — |
| `03_04_kjump_sem_ng_e_showk.log` | `showk(kjump(10),10)` e `showk(kjump(11),11)` | distribuições do maior salto | **Idêntico** a `saidas-da-epoca/02` |
| `05_ksgps.log` | `ksgps(6)` | `Error, Variable: 'n' must have an assigned value` | Confirma o erro previsto |
| `06_SumOfGaps.log` | arquivo inteiro | erro de sintaxe na linha solta `[1,3,5,7]`; a função não é definida | Confirma o erro previsto |
| `07_contando_Ln.log` | arquivo inteiro | 2L de ⟨2,5⟩ = `[ 2, 4, 6 ]`, 3 elementos | Correto (L = {1,3}) |
| `08_SumsOfNGaps.log` | n = 1..30 | n = 2 dá `[ 4 ]` | **Errado**: o certo é {2,4,6}. `Combinations` não repete lacunas. Para n ≥ 3 dá vazio |
| `09_buchweitz_v1.log` | `buchweitz(L,3,16)` | erro de sintaxe em `combinações`; depois `somaDosElementos` indefinida | Confirma o erro previsto |
| `10_percorre_nao_testada.log` | `percorreTodasAsLacunas(5)` | erro de sintaxe em `function(g);`; a função não é definida | Confirma o erro previsto |
| `11_teste_juntando_g16_n3.log` | `percorreTodasAsLacunas(16,3)` | lista com 4 mil `[ ]` e 2 gapsets violando | Funciona; a saída quase só tem vazios porque `RemoverDuplicados` é descartado |
| `13_n_limitado_g16_n3.log` | `percorreTodasAsLacunas(16,3)` | `[ [ ], [gapset A], [gapset B] ]` em 12 s | **Novo:** o gênero 16 inteiro, todas as multiplicidades, n ≤ 3 dá só os 2 semigrupos já conhecidos, ambos de multiplicidade 13 |
| `14_main_16_3_13.log` | `main(16,3,13)` | os mesmos 2 gapsets, 4,5 s | **Idêntico** a `saidas-da-epoca/04` e `05` |
| `14_main_16_5_13.log` | `main(16,5,13)` | os mesmos 2 gapsets, **639 s** | **Idêntico** a `saidas-da-epoca/04` |
| `14_main_14_4_13.log` | `main(14,4,13)` | `[ [ ] ]`, 4,2 s | **Idêntico** aos slides (`saidas-da-epoca/05`) |
| `14_main_14_5_13.log` | `main(14,5,13)` | `[ [ ] ]`, 33 s | **Idêntico** aos slides |
| `14_main_15_4_13.log` | `main(15,4,13)` | `[ [ ] ]`, 10 s | **Idêntico** aos slides |
| `14_main_16_6_13.log` | `main(16,6,13)` | os mesmos 2 gapsets, **9 989 s (2 h 46 min)**, pico de ~1,97 GB | Não havia registro na época; termina perto do limite de 2 GB |
| `14_main_16_7_13.log` | `main(16,7,13)` | **erro de memória** em `Tuples` após 275 s | Reproduz o erro da época (`saidas-da-epoca/03` e `04`) |
| `12_sem_limite_de_n_g16.log` | versão sem limite de n, `percorreTodasAsLacunas(16)` | **erro de memória** em `Tuples` após 239 s | Reproduz o erro da época |
| `c01_teste_saltos.log` | C, esboço de saltos | imprime lixo (`aux` sem valor inicial; o gcc avisa) | — |
| `c02_somarecursiva_n2.log`, `_n3.log` | C, `somarecursiva` com {1,2,3,4} | combinações com repetição corretas, mas com somas repetidas | Não calcula #nL |
| `15_relatorio_main_16_3_13.log` | versão impressa no relatório, `main(16,3,13)` | os mesmos 2 gapsets | Igual à versão 14: renomear a variável não muda nada |

Gapsets que violam a condição (g = 16):

- A = {1, …, 12, 19, 20, 23, 25}
- B = {1, …, 12, 19, 21, 24, 25}. É o exemplo dos slides.
