# A condição de Buchweitz via programação

Repositório da iniciação científica **"O estudo da condição de Buchweitz via programação"**, plano de trabalho do projeto *Curvas algébricas e semigrupos numéricos* (VIC/UFMT, ciclo 2024–2025, Campus Várzea Grande), e da revisão feita em 2026.

**Autores:**
- Erick G. B. Sebba (Engenharia de Computação, UFMT): autor da IC e da revisão;
- Téo M. P. da Silva (UFMT): coautor do trabalho com saltos entre lacunas e dos resumos do CNMAC 2024;
- Prof. Dr. Gilberto Brito de Almeida Filho (UFMT): orientador da IC.

*Summary in English: [README.en.md](README.en.md).*

## Comece aqui

Nenhum dos caminhos abaixo exige saber programar.

| Quero… | Abra |
|---|---|
| **1. entender o que foi feito**, em 2 páginas | [Resumo da revisão](docs/resumo.md) |
| **2. ver os resultados**: tabelas e gráficos | [Tabela de resultados](docs/resultados.md) e [gráficos](resultados/figuras/README.md) |
| **3. ver os resultados novos, ainda em estudo**: demonstrações, conjecturas e dados ligados ao artigo de Almeida Filho e Bernardini (2022) | [Extras](docs/extras/README.md) |
| **4. testar no meu computador** (Windows) | [Como rodar, passo a passo](docs/como-rodar.md): instalar o GAP e dar dois cliques em `rodar_exemplos.bat` ou `menu.bat` |
| **5. ver o código original da IC** | [Código da época](original/README.md) |
| ler as definições, com exemplos feitos à mão | [Definições](docs/definicoes.md) |
| ver todos os documentos | [Índice dos documentos](docs/README.md) |

> **Como navegar no GitHub:**
> - **Abrir:** clique no nome de uma pasta ou de um arquivo.
> - **Leitura:** os arquivos terminados em `.md` aparecem formatados como texto, com tabelas e fórmulas.
> - **Voltar:** use o caminho no alto da página (por exemplo `semigrupos-numericos-buchweitz / docs`) ou o botão "voltar" do navegador.
> - **Baixar tudo:** use o botão verde **Code → Download ZIP**.

## O problema

Um **semigrupo numérico** S é um subconjunto de ℕ₀ que contém o 0, é fechado para a soma e deixa de fora um número finito de naturais. Os números que ficam de fora são as **lacunas** L, e o **gênero** g é quantas lacunas existem. Se S é um semigrupo de Weierstrass, vale a **condição de Buchweitz**:

  #nL ≤ (2n − 1)(g − 1)  para todo n ≥ 2,

em que nL é o conjunto das somas de n lacunas, com repetição. Quando a desigualdade falha para algum n, S **não** é de Weierstrass. O objetivo da IC era verificar essa condição por computador em todos os semigrupos de um gênero.

## Resultados principais

Foram testados **todos os semigrupos de gênero até 45** (≈ 23 bilhões). A verificação é **exata**: vale para todo n ≥ 2, e não só até um N fixo. As contagens conferem com a literatura:
- **número de semigrupos por gênero (n_g):** idêntico à OEIS A007323 para todo g ≤ 45;
- **violadores em n = 2:** idênticos à tabela de Komeda (1998), citada por Kaplan e Ye (2013), para g = 16…25.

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
| 45 | 8 888 486 816 | 127 956 709 | 128 044 958 | 88 249 | 11 |

- **Menor semigrupo que passa em n = 2 e falha em n = 3:** gênero 19, S = ⟨16, …, 25, 28, 29⟩, com #2L = 54 = 3·18 e #3L = 91 > 5·18. É o primeiro de uma família infinita cujo conjunto de Buchweitz é exatamente {3}. A demonstração está no [extra C](docs/extras/C-familia-so-n3.md).
- **O maior n violado cresce devagar:** n = 7 aparece em g = 30, n = 9 em g = 37, n = 10 em g = 41 e n = 11 em g = 45.
- **Ressalva:** satisfazer a condição não prova que S é de Weierstrass, porque ela é só uma condição necessária ([pontos em aberto](docs/em-aberto.md)).

A tabela completa, de g = 16 a 45, está em [docs/resultados.md](docs/resultados.md).

## O que foi feito

**Na IC (2024–2025):**
- funções no GAP (pacote NumericalSgps) para testar a condição em todos os semigrupos de um gênero;
- com o Téo, funções para o maior salto entre lacunas;
- resultado da época: no gênero 16, multiplicidade 13, n ≤ 5, dois semigrupos violam a condição;
- limite da época: o GAP ficava horas ou dias rodando até dar erro de memória.

**Na revisão (2026):**
1. **Recuperação e reprodução:** o código da época foi recuperado dos relatórios e anotações e rodado sem alterações. Todas as saídas guardadas se repetiram de forma idêntica, e o erro de memória também.
2. **Correção da causa do erro de memória:** a versão nova calcula as somas de lacunas passo a passo. Com os mesmos parâmetros da época:

   | Chamada | Original | Nova |
   |---|---|---|
   | `main(16,5,13)` | 639 s | 0,20 s |
   | `main(16,6,13)` | 2 h 46 min, no limite de 2 GB | 0,22 s |
   | `main(16,7,13)` | erro de memória | 0,25 s |

3. **Gêneros maiores:** um programa em C percorre todos os semigrupos sem guardá-los na memória. Os gêneros ≤ 44 levaram 51 min para n ≤ 10 e 3 h 24 min de forma exata; os gêneros ≤ 45, 6 h 04 min de forma exata.
4. **Outras correções:** são 16 problemas, cada um com motivo e comparação antes × depois ([comparação](docs/comparacao.md)).
5. **Testes e previsão de tempo:** os testes rodam com um comando, e o tempo foi previsto pela complexidade antes de cada execução longa, com erro entre −18% e +11% ([complexidade](docs/complexidade.md)).

## Extras: resultados novos (em estudo)

| | Assunto |
|---|---|
| A | [Gráficos](resultados/figuras/README.md) gerados direto dos registros |
| B | [Maior salto entre lacunas](docs/extras/B-maior-salto.md): Tabela 3 de Almeida Filho e Bernardini (2022) estendida até g = 45, termos novos das sequências OEIS A348619 e A374773, conferência das Questões 6.1 e 6.2, violadores por maior salto |
| C | [Família com conjunto de Buchweitz {3}](docs/extras/C-familia-so-n3.md), com demonstração |
| D | [Verificação exata para todo n](docs/extras/D-verificacao-exata.md), pelo teorema de Granville e Walker (2021) |
| E | [Busca de padrões](docs/extras/README.md#e-busca-de-padrões): 54 famílias candidatas (1 constante, 3 que se estabilizam, 50 que crescem); todo conjunto de Buchweitz com g ≤ 32 é um intervalo (Questão 4.1 de Eliahou et al.); a maior profundidade dos violadores cresce devagar (q = 6 a partir de g = 37, q = 7 em g = 44) |

Explicação de cada extra e do que ainda falta conferir: [docs/extras/README.md](docs/extras/README.md).

## Mapa do repositório

| Pasta ou arquivo | O que tem | Precisa abrir? |
|---|---|---|
| [`docs/`](docs/README.md) | **todos os textos**: resumo, resultados, definições, metodologia, extras, referências | **sim, comece por aqui** |
| [`resultados/`](resultados/README.md) | gráficos e tabelas de números (CSV) | se quiser os dados |
| `rodar_exemplos.bat`, `menu.bat` | demonstração e menu para testar no Windows | só para testar |
| [`original/`](original/README.md) | código da IC como era, sem correções | para comparar |
| [`src/`](src/README.md) | código novo (GAP e C) | só quem programa |
| [`exemplos/`](exemplos/README.md), [`tests/`](tests/README.md), [`scripts/`](scripts/README.md), [`experimentos/`](experimentos/README.md) | demonstração, testes, executores e chamadas dos experimentos | só quem programa |
| [`logs/`](logs/README.md) | registros completos de cada execução (comando, versões, data, tempo, saída) | para conferir um número |
| `LICENSE`, `LICENSE-CC-BY-4.0.md`, `CITATION.cff` | licenças e como citar | — |

## Para quem programa

Requisitos:
- **GAP** ≥ 4.14 com o pacote NumericalSgps. Foram usados o GAP 4.16.1 e o NumericalSgps 1.4.0.
- **C:** GCC com OpenMP. Foi usado o GCC 16.2 (WinLibs).
- **Python** (só para o extra E): ambiente em `.venv`, criado com `uv`; as versões estão em `experimentos/extras/E/requisitos.txt`.

No GAP:

```gap
LoadPackage("numericalsgps");
Read("src/gap/buchweitz.g");
L := Concatenation([1..12], [19,21,24,25]);;   # exemplo de Buchweitz, g = 16
CardinalidadesDasSomas(L, 3);                   # [ 16, 46, 73 ]
ConjuntoDeBuchweitzExato(L);                    # [ 2 ]  (todo n >= 2)
r := VarreduraBuchweitz(16, 10);;               # todos os 4806 semigrupos de gênero 16
[r.total, r.falhamN2, r.falhamAte];             # [ 4806, 2, 2 ]
```

Em C, pelo terminal:

```bash
gcc -O3 -mpopcnt -fopenmp -static -o bin/buchweitz.exe src/c/buchweitz.c
./bin/buchweitz.exe exato 30               # todos os semigrupos com g <= 30, todo n
echo "1 2 3 7" | ./bin/buchweitz.exe lacunas 4   # #1L..#4L de <4,5,6>
```

Testes, com um comando: `bash tests/rodar_testes.sh`. No GitHub, os testes do C rodam sozinhos a cada envio.

## Licença e citação

- **Código:** MIT ([`LICENSE`](LICENSE)).
- **Textos e dados:** CC BY 4.0 ([`LICENSE-CC-BY-4.0.md`](LICENSE-CC-BY-4.0.md)).
- **Para citar:** veja [`CITATION.cff`](CITATION.cff), ou use o botão "Cite this repository" do GitHub.

## Referências principais

A lista completa, em ABNT, está em [`docs/referencias.md`](docs/referencias.md).

- ALMEIDA FILHO, G. B. *Propriedades de gapsets, construção de cotas para a quantidade de gapsets de gênero g e semigrupos de Weierstrass*. Tese (Doutorado em Matemática), IMECC/Unicamp, 2022.
- ALMEIDA FILHO, G. B.; BERNARDINI, M. On pure κ-sparse gapsets. *Semigroup Forum*, v. 104, p. 213–227, 2022.
- ELIAHOU, S. et al. The Buchweitz set of a numerical semigroup. *Bull. Braz. Math. Soc., New Series*, v. 54, art. 4, 2023.
- GRANVILLE, A.; WALKER, A. A tight structure theorem for sumsets. *Proc. Amer. Math. Soc.*, v. 149, 2021.
- KAPLAN, N.; YE, L. The proportion of Weierstrass semigroups. *J. Algebra*, v. 373, p. 377–391, 2013.
- KOMEDA, J. Non-Weierstrass numerical semigroups. *Semigroup Forum*, v. 57, p. 157–185, 1998.
- ROSALES, J. C.; GARCÍA-SÁNCHEZ, P. A. *Numerical semigroups*. Springer, 2009.
- DELGADO, M.; GARCÍA-SÁNCHEZ, P. A.; MORAIS, J. *NumericalSgps*, versão 1.4.0 (pacote GAP).
- OEIS A007323: número de semigrupos numéricos de gênero n.
