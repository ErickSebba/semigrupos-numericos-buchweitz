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

Foram testados todos os semigrupos de gênero até 45, cerca de 23 bilhões. Até g = 44, a varredura com n ≤ 10 levou 51 minutos num computador de mesa com 16 *threads*. Com a verificação exata para todo n ≥ 2, descrita adiante, os gêneros até 45 levaram 6 h 04 min. As contagens n_g coincidem com a sequência A007323 da OEIS em todos os gêneros. O número de semigrupos que violam a condição em n = 2 coincide com a tabela de Komeda (1998), reproduzida por Kaplan e Ye (2013), para g = 16 a 25.

| g | n_g | violam em n = 2 | violam (algum n) | violam só em n ≥ 3 | maior n violado |
|---|---|---|---|---|---|
| 19 | 22 464 | 31 | 32 | 1 | 3 |
| 25 | 467 224 | 1 944 | 1 973 | 29 | 5 |
| 30 | 5 646 773 | 37 598 | 37 825 | 227 | 7 |
| 35 | 66 687 201 | 615 762 | 617 538 | 1 776 | 8 |
| 40 | 774 614 284 | 9 131 247 | 9 144 274 | 13 027 | 9 |
| 44 | 5 460 401 576 | 75 759 711 | 75 820 846 | 61 135 | 10 |
| 45 | 8 888 486 816 | 127 956 709 | 128 044 958 | 88 249 | 11 |

Os dados mostram ainda dois comportamentos:

- **Exemplo de gênero 19.** O semigrupo ⟨16, …, 25, 28, 29⟩ é o menor encontrado que satisfaz a condição em n = 2 e a viola em n = 3. Nele, #2L = 54 iguala o limite 3·18, e #3L = 91 supera 5·18 = 90. Esse cálculo foi conferido por força bruta com a função original.
- **O maior n violado.** Ele cresce lentamente com o gênero: n = 7 aparece em g = 30, n = 8 em g = 34, n = 9 em g = 37, n = 10 em g = 41 e n = 11 em g = 45.

O tempo de execução foi previsto a partir da complexidade das funções antes de cada execução longa, e as medições serviram para confirmar essas previsões. O erro ficou entre −18% e +11%. A análise também indicou corretamente em que n o código original estoura a memória.

## Resultados adicionais (em estudo)

Além do escopo da IC, foram obtidos os resultados abaixo, ainda em estudo e sem revisão de pares:

- **Verificação exata.** A partir de n = F − g + 1, o Teorema 1 de Granville e Walker (2021) garante que #nL cresce de forma afim. Então a diferença #nL − (2n − 1)(g − 1) vira uma reta descendente, e basta testar até n = F − g + 2. Com isso, as contagens da tabela acima valem para **todo** n. Até g = 44, nenhum semigrupo viola a condição apenas em n ≥ 11; em g = 45 aparecem as primeiras violações em n = 11.
- **Família com conjunto de Buchweitz {3}.** O exemplo de gênero 19 é o primeiro da família L_m = [1, m − 1] ∪ {2m − 6, 2m − 5, 2m − 2, 2m − 1}. Foi demonstrado que, para todo m ≥ 16, a condição falha exatamente em n = 3, e que para 7 ≤ m ≤ 15 ela não falha. A família não aparece nas fontes consultadas.
- **Maior salto entre lacunas.** As funções *kjump* e *showk*, escritas com o Téo, calculam a Tabela 3 de Almeida Filho e Bernardini (2022). O programa em C estendeu essa tabela até g = 45. Com ela, foram calculados termos de A348619 (n = 10 a 15) e de A374773 (n = 8 a 14) que não estavam na OEIS em dezembro de 2026, e foi conferido o teorema de Almeida Filho e Vieira até n = 14. As desigualdades que as Questões 6.1 e 6.2 exigiriam não falharam em nenhum dos 990 pares testados. Entre os violadores da condição de Buchweitz, os que têm 3κ = 2g quase dobram a cada três gêneros (830 em g = 45).
- **Busca de padrões.** Métodos clássicos de aprendizado de máquina não encontraram regra simples para quem viola. Por outro lado, apontaram famílias de lacunas: das 54 testadas até m = 100, uma tem conjunto de Buchweitz constante {3}, três se estabilizam em [3, 4] ou [3, 5], e as demais crescem. Todos os violadores com g ≤ 32 têm conjunto de Buchweitz em forma de intervalo, o que se relaciona à Questão 4.1 de Eliahou et al.

## Limitações e próximos passos

A condição de Buchweitz é apenas necessária. Satisfazê-la não garante que o semigrupo seja de Weierstrass. Além disso, a verificação exata e a demonstração da família não passaram por revisão de pares e devem ser tratadas como inconclusivas até lá.

Ficam como possíveis continuações três frentes:

- **Gêneros maiores**: pela previsão, g = 46 leva cerca de 10 h de forma exata, e g = 48 cerca de 7 h com n ≤ 10.
- **Maior n violado**: entender como ele cresce com o gênero.
- **Outras famílias**: procurar famílias com conjunto de Buchweitz {k} para outros valores de k, o que se relaciona à Questão 4.3 de Eliahou et al. (2023).

O código, os registros e a documentação estão no repositório do projeto. Os arquivos *README* e *docs/* explicam como reproduzir cada resultado.
