# Testes

Um comando roda todos os testes: `bash tests/rodar_testes.sh`. O resultado fica em `logs/testes/`.

| Parte | O que confere | De onde vêm os valores esperados |
|---|---|---|
| C | Somas de lacunas, contagens por gênero, modo exato, maior salto, 1 thread = várias threads | cálculos à mão; OEIS A007323; tabela de Komeda (via Kaplan e Ye); Tabela 3 de Almeida Filho e Bernardini |
| GAP ([buchweitz.tst](buchweitz.tst)) | Todas as funções novas, os saltos e a ponte GAP ↔ C | cálculos à mão; exemplos de Eliahou et al.; o próprio código original (`Tuples`), usado como verificação por força bruta |
| Menu | As 7 opções de cálculo e as entradas inválidas | respostas gravadas em `experimentos/menu/` |

No GitHub, a parte em C roda sozinha a cada envio, no Ubuntu (aba **Actions**).
