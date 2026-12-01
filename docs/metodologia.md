# Metodologia da revisão (2026)

A revisão foi feita em cinco etapas. O andamento de cada uma ficou registrado nos logs de `logs/`.

## 1. Recuperar o código da época

Não havia nenhum arquivo `.g`. O código existia só como texto em três lugares:
- nas anotações (PDF exportado do Google Docs);
- no relatório final (PDF de out/2025 e Word de set/2025);
- nos slides do seminário.

O texto foi extraído com `pdftotext -layout` e cada trecho foi salvo em `original/` **sem correção**. Só foram desfeitas as quebras de linha criadas pelo PDF e retirados caracteres invisíveis. Cada junção está listada em `original/README.md`.

As saídas `gap>` da época estão em `original/saidas-da-epoca/`. Duas delas foram transcritas de capturas de tela dos slides.

## 2. Reproduzir antes de mudar

O código original rodou sem alteração no GAP 4.16.1 com o NumericalSgps 1.4.0, a mesma versão do pacote usada no seminário.
- **Executor:** `scripts/rodar_gap.sh` entrega os arquivos ao GAP pela entrada padrão, como se fossem colados no terminal, que é como se trabalhava na IC.
- **O que cada log grava:** comando, data, máquina, versões, limite de memória (o padrão do GAP, 2 GB), tempo limite, situação final, tempo de parede, entrada e saída completas.

Cada saída foi comparada com a guardada na época (`logs/fase3/README.md`). Toda diferença virou um item da lista de problemas (`docs/comparacao.md`).

## 3. Corrigir com motivo e comparação

Cada correção tem um motivo e uma medida antes × depois com **os mesmos parâmetros** (`docs/comparacao.md`). A versão nova fica em `src/`:

| Arquivo | O que faz |
|---|---|
| `src/gap/buchweitz.g` | GAP. Calcula #nL pela relação kL = (k−1)L + L, em vez de gerar as gⁿ tuplas |
| `src/gap/saltos.g` | GAP. Funções de saltos (Erick e Téo), corrigidas |
| `src/c/buchweitz.c` | C. Vetores de bits, mais o percurso da árvore de semigrupos sem guardá-los na memória. Paralelo com OpenMP |
| `src/gap/ponte_c.g` | O GAP chama o programa em C |

## 4. Conferir contra resultados conhecidos

Nenhum número de referência foi escrito de memória. Fontes e valores estão em `resultados/referencias.md`:
- **n_g:** OEIS A007323. Conferido para g ≤ 44.
- **NB₂(g):** tabela de Komeda (1998), reproduzida por Kaplan e Ye (2013). Conferido para g = 16…25.
- **Exemplos de Eliahou et al. (2023):** o exemplo de Buchweitz e o semigrupo ⟨3,7⟩.

Além disso, foram feitas três conferências cruzadas internas:
- função nova × função original (`Tuples`) em todos os semigrupos de gênero 2–7;
- GAP × C em todos os 6962 semigrupos de gênero 2–15;
- C com 1 thread × C com 8 ou 16 threads.

Todas estão em `tests/`. O comando `bash tests/rodar_testes.sh` roda tudo.

## 5. Prever o tempo antes de rodar

A sugestão do Erick foi usar a **complexidade das funções** para prever o tempo, e as medições apenas para confirmar a previsão, já que gêneros altos dão poucos pontos de medida.

- As fórmulas estão em `docs/complexidade.md`.
- As previsões foram escritas **antes** de cada execução longa e depois comparadas com o tempo medido. O erro ficou entre −18% e +11%.
- A previsão também acertou **onde** a memória estoura: em n = 7 para o código original.

## Ambiente

| Item | Valor |
|---|---|
| Máquina | AMD Ryzen 7 5700G (8 núcleos, 16 threads), 32 GB de RAM, Windows 11 Pro |
| GAP | 4.16.1, instalador oficial para Windows; NumericalSgps 1.4.0 |
| C | GCC 16.2.0 (WinLibs, MinGW-w64 UCRT); `-O3 -mpopcnt -fopenmp -static` |

**Na época da IC** foram usados dois ambientes:
- um notebook Linux com GAP 4.14.0 e NumericalSgps 1.3.1, conforme o log de erro e as anotações;
- GAP para Windows com NumericalSgps 1.4.0, conforme os prints dos slides.
