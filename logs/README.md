# Registros (logs) de execução

Cada arquivo registra **uma** execução:
- o comando exato;
- a data e a máquina;
- as versões do GAP, do pacote e do compilador;
- o tempo, a situação final ("terminou normalmente", "erro de memória"…) e a saída completa.

Servem para conferir de onde veio cada número dos documentos. Os nomes de usuário nos caminhos de arquivo foram trocados por `usuario`.

| Pasta | O que foi rodado |
|---|---|
| [fase3/](fase3/README.md) | **Código original da IC**, sem alterações, no GAP 4.16.1. Inclui a comparação com as saídas da época |
| `fase4/` | Versão nova: comparação com os mesmos parâmetros (`10_*`), varreduras do gênero 16 (`11_*`), escala com 1 thread (`20_*`), threads (`21_*`), gêneros altos (`22_*`) e testes com N maior (`23_*`) |
| `extras/` | Extras: verificação exata até g = 44 (`exato_G44.log`), família do extra C, busca de padrões (`E_*`) |
| `testes/` | Saída da última execução dos testes |
