# Código novo (revisão de 2026)

O código original da IC está em [`../original/`](../original/README.md) e não foi alterado. Esta pasta tem a versão corrigida.

| Arquivo | Linguagem | O que faz |
|---|---|---|
| [gap/buchweitz.g](gap/buchweitz.g) | GAP | Somas de lacunas (#nL) calculadas passo a passo; teste da condição até um N ou **exato** (`ConjuntoDeBuchweitzExato`); varredura de um gênero inteiro; `mainCorrigida`, com a mesma interface da `main` original |
| [gap/saltos.g](gap/saltos.g) | GAP | Maior salto entre lacunas: `kjump`, `showk` e `ksgps` corrigidas (Erick e Téo) |
| [gap/ponte_c.g](gap/ponte_c.g) | GAP | Permite chamar o programa em C de dentro do GAP |
| [c/buchweitz.c](c/buchweitz.c) | C | Percorre **todos** os semigrupos até um gênero sem guardá-los na memória, em paralelo. Modos: `arvore`, `exato`, `dados` e `lacunas` (descritos no início do arquivo) |

O porquê de cada mudança está em [docs/comparacao.md](../docs/comparacao.md).
