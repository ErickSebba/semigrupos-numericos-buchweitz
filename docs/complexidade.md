# Complexidade das funções: original × nova

Notação:
- g é o gênero e L é o conjunto de lacunas, com |L| = g;
- F = max L é o número de Frobenius. Vale F ≤ 2g − 1 (Eliahou et al., Prop. 3.2);
- N é o maior n testado (`n` em `buchweitz`/`main`);
- c(g, m) é o número de semigrupos de gênero g e multiplicidade m;
- n_g é o número total de semigrupos de gênero g.

## 1. Código original (Tuples)

`somaDosElementos(gaps, n)`:

| Passo | Operação | Tempo | Memória |
|---|---|---|---|
| `Tuples(gaps, n)` | gera e **guarda** todas as gⁿ tuplas ordenadas, cada uma uma lista de n inteiros | Θ(n·gⁿ) | Θ(n·gⁿ) palavras |
| `List(…, Sum)` | soma cada tupla | Θ(n·gⁿ) | Θ(gⁿ) |
| `Set(somas)` | ordena e tira repetidos | Θ(gⁿ log gⁿ) | Θ(gⁿ) |

O tamanho da resposta é no máximo nF − n + 1 < 2gn. O algoritmo gera gⁿ objetos para descobrir no máximo 2gn valores distintos. Esse desperdício é a origem do erro de memória.

`buchweitz(gaps, N, g)` chama a função acima para n = 2, …, N:

  T_sg(g, N) ≈ k · Σ_{n=2..N} n·gⁿ ≈ k · N·g^N · g/(g−1).

`main(g, N, m)` gera todos os n_g semigrupos, filtra por m e aplica `buchweitz` a c(g, m) deles:

  T_main ≈ T_ger(g) + c(g, m) · T_sg(g, N),

  pico de memória ≈ (lista de n_g semigrupos) + N·g^N palavras (as tuplas do último n).

### Previsão feita **antes** de medir (2026-12-01)

A constante k foi calibrada com dois pontos da fase 3, `main(16,3,13)` (4,5 s) e `main(16,5,13)` (639 s), descontados os ~2,7 s de inicialização.

- **Tempo.** A razão teórica entre N = 5 e N = 3 é Σ n·16ⁿ (n = 2..5) / Σ n·16ⁿ (n = 2..3) = 5 517 824 / 12 800 ≈ 431. A medida foi 636 / 1,8 ≈ 353. É a mesma ordem de grandeza; a diferença é compatível com custos fixos que a fórmula ignora.
- **`main(16,6,13)`.** Teoria: Σ(n = 2..6) / Σ(n = 2..5) = (5 517 824 + 6·16⁶) / 5 517 824 ≈ 19,2. Previsão: 636 s × 19,2 ≈ **12 200 s ≈ 3,4 h**. Memória: 16⁶ ≈ 16,8 milhões de listas de 6 inteiros, a ~72 bytes cada, dá ≈ 1,2 GB, mais 2 × 134 MB das somas e da ordenação, ≈ **1,5 GB**. Fica abaixo do limite padrão de 2 GB, então **deve terminar**, com risco de estourar por fragmentação.
- **`main(16,7,13)`.** 16⁷ ≈ 268 milhões de listas × ~80 B ≈ **21 GB > 2 GB**. Previsão: **erro de memória** ao chegar em n = 7, depois de gastar ≈ o tempo de n ≤ 6 em pelo menos um semigrupo. (Resultado: erro de memória em 275 s, confirmado.)
- **Versão sem limite de n (g = 16).** O `while true` passa por n = 2, 3, … no **primeiro** semigrupo do gênero, cuja lista de lacunas tem 16 elementos. O pico em n = 7 também dá ≈ 21 GB. Previsão: **erro de memória** em n = 7, já no primeiro semigrupo. (Resultado: erro de memória em 239 s, confirmado.)

### Conferência das previsões

| Execução | Previsto | Medido (`logs/fase3/`) | Erro |
|---|---|---|---|
| `main(16,6,13)` | termina; ≈12 200 s; ≈1,5 GB | termina; **9 989 s**; pico ≈1,97 GB (Gerenciador de Tarefas) | tempo −18%; memória subestimada (o modelo ignorou o lixo acumulado entre semigrupos), mas o desfecho previsto (terminar perto do limite) se confirmou |
| `main(16,7,13)` | erro de memória em n = 7 | erro de memória em 275 s | — |
| sem limite de n, g = 16 | erro de memória em n = 7, no 1º semigrupo | erro de memória em 239 s | — |

A fórmula Σ n·gⁿ acerta a ordem de grandeza do tempo e o ponto onde a memória estoura. Isso bastaria para decidir, antes de rodar, que N = 7 não cabe em 2 GB. Na época, isso teria evitado deixar o GAP horas a dias rodando até dar erro.

## 2. Algoritmo novo (somas iteradas com vetor de bits)

Usa a identidade nL = (n−1)L + L. Represento kL por um vetor de bits B_k de tamanho kF + 1 e calculo

  B_k = OU, sobre todo ℓ ∈ L, de (B_{k−1} deslocado de ℓ posições).

- **Tempo** por semigrupo até N: Σ_{k=2..N} g · ⌈kF/w⌉ ≈ g·F·N²/(2w) operações de palavra, com w = 64 bits em C. Como F < 2g, isso é **O(g²N²/w)**: um polinômio, em vez do g^N exponencial.
- **Memória:** dois vetores de NF bits. Para g = 40 e N = 50, são menos de 1 KB.
- **Exemplo, g = 16, N = 5:** cerca de 16 × 31 × 25 / 128 ≈ 100 operações de palavra, contra cerca de 5,5 milhões de tuplas no original.

O gargalo passa a ser **gerar os semigrupos**. `NumericalSemigroupsWithGenus(g)` monta a lista inteira na memória, e n_g cresce como uma constante vezes φ^g, com φ ≈ 1,618 (Zhai, 2013). No programa em C, a lista é trocada por um percurso em profundidade na árvore dos semigrupos: os filhos de S são os S∖{x}, para x gerador mínimo maior que F. Esse percurso usa memória O(g) e tempo Θ(n_g · custo por nó).

  T_novo(g, N) ≈ n_g · (a·g + b·g²N²/w)  →  cada gênero a mais multiplica o tempo por ≈ φ·(1 + 2/g)².

A constante é medida em gêneros pequenos e a previsão é conferida no gênero seguinte, antes de rodar os gêneros grandes.

### Medidas com 1 thread (N = 10, `logs/fase4/20_escala_1thread/`)

O custo por semigrupo ficou entre 1,3 e 2,2 µs para g = 21…32, crescendo bem mais devagar que g². O limite g²N²/w é pessimista porque o dobramento troca os m − 1 deslocamentos por O(log m), e o vetor de bits tem só ~10 palavras. Na prática, então,

  T(G) ≈ c · Σ_{g ≤ G} n_g,  com c ≈ 1,5–2 µs,

e cada gênero a mais custa ≈ n_{g+1}/n_g × (pequeno acréscimo) ≈ 1,64 × 1,03 ≈ **1,69**. Esse fator foi o medido.

### Paralelismo (`logs/fase4/21_threads/`)

- **1ª tentativa:** dividir os nós de gênero 14 entre as threads. Resultado: sem ganho (61 s → 55 s com 16 threads), porque a árvore é muito desbalanceada.
- **2ª tentativa:** tarefas OpenMP para cada filho com gênero < G − 4. Resultado: **6,0 s com 16 threads, contra 51 s com 1 thread (8,5×)**, com tabelas idênticas.
- **Observação técnica:** com `-march=native` (AVX), o executável caía (*segmentation fault*) ao copiar o semigrupo para dentro da tarefa. É um problema conhecido de alinhamento da pilha no GCC para Windows. Por isso a compilação usa `-O3 -mpopcnt`.

### Previsões para 16 threads, feitas **antes** de rodar (2026-12-01)

A base é T(32) = 6,0 s, com fator 1,69 por gênero:

| G | previsto | medido |
|---|---|---|
| 36 | 6,0 × 1,69⁴ ≈ **49 s** | 54,4 s e 52,0 s (+6% a +11%) |
| 40 | 6,0 × 1,69⁸ ≈ **6,7 min** | 6,4 min (383 s, −5%) |
| 44 | 6,0 × 1,69¹² ≈ **55 min** | 51,3 min (3 075 s, −7%) |

Com 3 medidas pequenas (G = 32 com 1 e 16 threads, mais o fator por gênero), a fórmula previu G = 36, 40 e 44 com erro entre −7% e +11%.

**Verificação exata (extra F).** O modo exato custou ≈4,0× o de n ≤ 10 em g ≤ 44 (12 239 s contra 3 075 s). Com esse fator, a previsão para g ≤ 45 era ≈ 4 × 3 075 × 1,69 ≈ 20 800 s (5,8 h). A medida foi **21 847 s (6 h 04 min), erro de +5%**, com outras análises rodando em paralelo na mesma máquina (`logs/extras/exato_G45.log`).
