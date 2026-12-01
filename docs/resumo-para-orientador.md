# Revisão do projeto "O estudo da condição de Buchweitz via programação"

**Erick G. B. Sebba** — revisão de 2026 da iniciação científica VIC/UFMT 2024–2025, sob orientação do Prof. Dr. Gilberto Brito de Almeida Filho.

## O que foi feito

O presente trabalho retoma o código desenvolvido na iniciação científica para verificar a condição de Buchweitz, #nL ≤ (2n − 1)(g − 1) para todo n ≥ 2, em semigrupos numéricos. A revisão teve três objetivos: reproduzir os experimentos com registro completo, corrigir os problemas encontrados na época e levar a verificação a gêneros maiores. Como não havia arquivos `.g` preservados, o código foi recuperado do texto das anotações, do relatório final e dos slides do seminário. Ele foi guardado sem correções, com a página de origem de cada função.

Em seguida, o código original foi executado sem alterações no GAP 4.16.1, com o pacote *NumericalSgps* 1.4.0. Todas as saídas registradas na época se repetiram de forma idêntica. Entre elas estão as distribuições de *showk* para g = 10 e g = 11 e os dois semigrupos de gênero 16 e multiplicidade 13 que violam a condição. O erro de memória também se repetiu, em `Tuples`, para n = 7. Cada execução foi salva com comando, versões, data, tempo e saída completa.

## O que foi corrigido

A causa do erro de memória estava em *somaDosElementos*. A função gerava todas as gⁿ tuplas ordenadas de lacunas para encontrar no máximo cerca de 2gn somas distintas. Na versão nova, o conjunto kL é calculado a partir de (k − 1)L, pois kL = (k − 1)L + L, o que reduz o custo de exponencial para polinomial em n. Com os mesmos parâmetros da época, *main(16,5,13)* passou de 639 s para 0,2 s. A chamada *main(16,6,13)*, que levava 2 h 46 min no limite de 2 GB de memória, passou a 0,22 s. Já *main(16,7,13)*, que terminava em erro de memória, passou a ser executada em 0,25 s.

Além disso, foram corrigidos outros quinze problemas, cada um com motivo e comparação antes e depois. Os principais são:

- **Saída**: a função *buchweitz* repetia o mesmo semigrupo para cada n violado, e *main* imprimia milhares de listas vazias. Agora cada violador aparece uma única vez, com os valores de n em que falha.
- **Multiplicidade**: *main* testava uma só multiplicidade. Por isso, o resultado de gênero 16 valia apenas para m = 13. A varredura nova testa todas as multiplicidades.
- **Funções antigas**: *ksgps* usava uma variável inexistente, e *SumsOfNGaps* somava sem repetição, o que dava 2L = {4} para ⟨2,5⟩ em vez de {2,4,6}.

Para os gêneros maiores, o gargalo passou a ser a lista de semigrupos que *NumericalSemigroupsWithGenus* mantém na memória. Para contornar isso, foi escrito um programa em C que percorre a árvore de semigrupos sem guardá-los e usa várias *threads*. O GAP pode chamar esse programa diretamente. Os resultados do C foram conferidos contra o GAP em todos os 6962 semigrupos de gênero 2 a 15, sem divergências. Os testes de todas as funções rodam com um único comando.

## Resultados

Foram testados todos os semigrupos de gênero até 44, cerca de 14 bilhões, para n ≤ 10, em 51 minutos num computador de mesa com 16 *threads*. As contagens n_g coincidem com a sequência A007323 da OEIS em todos os gêneros. O número de semigrupos que violam a condição em n = 2 coincide com a tabela de Komeda (1998), reproduzida por Kaplan e Ye (2013), para g = 16 a 25.

| g | n_g | violam em n = 2 | violam em algum n ≤ 10 | violam só em n ≥ 3 | maior n violado |
|---|---|---|---|---|---|
| 19 | 22 464 | 31 | 32 | 1 | 3 |
| 25 | 467 224 | 1 944 | 1 973 | 29 | 5 |
| 30 | 5 646 773 | 37 598 | 37 825 | 227 | 7 |
| 35 | 66 687 201 | 615 762 | 617 538 | 1 776 | 8 |
| 40 | 774 614 284 | 9 131 247 | 9 144 274 | 13 027 | 9 |
| 44 | 5 460 401 576 | 75 759 711 | 75 820 846 | 61 135 | 10 |

Os dados mostram ainda dois comportamentos:

- **Exemplo de gênero 19.** O semigrupo ⟨16, …, 25, 28, 29⟩ é o menor encontrado que satisfaz a condição em n = 2 e a viola em n = 3. Nele, #2L = 54 iguala o limite 3·18, e #3L = 91 supera 5·18 = 90. Esse cálculo foi conferido por força bruta com a função original. Nos gêneros 19 a 21, os casos desse tipo formam a família L = [1, m − 1] ∪ {2m − 6, 2m − 5, 2m − 2, 2m − 1}. Ela não aparece nas fontes consultadas, mas o artigo de Komeda não foi lido diretamente.
- **O maior n violado.** Ele cresce lentamente com o gênero: n = 7 aparece em g = 30, n = 8 em g = 34, n = 9 em g = 37 e n = 10 em g = 41.

Por fim, o tempo de execução foi previsto a partir da complexidade das funções antes de cada execução longa, e as medições serviram para confirmar essas previsões. O erro ficou entre −18% e +11%. A análise também indicou corretamente em que n o código original estoura a memória.

## Limitações e próximos passos

A ausência de violação até um n máximo não garante que um semigrupo seja de Weierstrass, nem que ele satisfaça a condição para todo n. Eliahou et al. (2023) provam que o conjunto dos n violados é finito para g ≥ 2, mas não dão uma cota explícita. Como já há violações em n = 10 para g ≥ 41, a contagem "algum n ≤ 10" é apenas um limite inferior nesses gêneros. Para g ≤ 36, uma verificação com n ≤ 30 não alterou nenhuma contagem.

Ficam como possíveis continuações três frentes:

- **Cota para n**: obter, para cada semigrupo, o ponto a partir do qual #nL passa a crescer linearmente, de modo a tornar a verificação completa.
- **Família de gênero 19**: estudar se ela viola a condição apenas em n = 3 para todo m ≥ 16.
- **Gêneros maiores**: estender a varredura além de g = 44.

O código, os registros e a documentação estão no repositório do projeto. Os arquivos *README* e *docs/* explicam como reproduzir cada resultado.
