# Como rodar, passo a passo (sem precisar programar)

> **Não é preciso rodar nada para ver os resultados.** As tabelas estão em [`resultados.md`](resultados.md), as figuras em [`../resultados/figuras/`](../resultados/figuras/) e o resumo em [`resumo-para-orientador.md`](resumo-para-orientador.md). Este guia serve para quem quiser **ver o programa funcionando**.

O guia é para Windows 10 ou 11. A instalação leva uns 10 minutos, e a demonstração, uns 2.

## Passo 1. Instalar o GAP (uma vez só)

1. Abra <https://www.gap-system.org/install/windows/> no navegador.
2. Baixe o **instalador para Windows**, o arquivo `gap-4.xx.x-x86_64.exe`.
3. Dê dois cliques no arquivo baixado.
   - Se o Windows perguntar "Deseja permitir que este aplicativo faça alterações?", clique em **Sim**.
4. Clique em **Next** em todas as telas, mantendo a pasta sugerida, `C:\Program Files\GAP-4.xx.x`, e por fim em **Install**.
   - O pacote de semigrupos numéricos (*NumericalSgps*) já vem junto. Não é preciso instalar mais nada.
5. No fim, desmarque "Run GAP" se aparecer e clique em **Finish**.

## Passo 2. Baixar este projeto

1. Na página do projeto no GitHub, clique no botão verde **Code**.
2. Clique em **Download ZIP**.
3. Abra a pasta **Downloads**, clique com o botão direito no arquivo `semigrupos-numericos-buchweitz-main.zip` e escolha **Extrair tudo…** e depois **Extrair**.

Vai aparecer uma pasta `semigrupos-numericos-buchweitz-main`.

## Passo 3. Abrir a demonstração

1. Abra a pasta extraída.
2. Dê **dois cliques** em **`rodar_exemplos.bat`**.
   - Se o Windows mostrar "O Windows protegeu o computador", clique em **Mais informações** e depois em **Executar assim mesmo**. O aviso aparece porque o arquivo veio da internet. Ele só abre o GAP com o arquivo `exemplos/exemplos.g`, e você pode abrir os dois no Bloco de Notas para conferir.
3. Abre uma janela preta do GAP. A demonstração mostra, um passo por vez:
   1. um semigrupo pequeno, ⟨4, 5, 6⟩: lacunas, gênero, multiplicidade e Frobenius;
   2. as somas de lacunas e a condição de Buchweitz nesse semigrupo;
   3. o exemplo de Buchweitz de gênero 16, que viola a condição em n = 2;
   4. todos os 4806 semigrupos de gênero 16, testados em poucos segundos;
   5. um semigrupo de gênero 19 que passa em n = 2 e falha em n = 3;
   6. a contagem até o gênero 25 com o programa em C (só se o passo 4 deste guia tiver sido feito).
4. Aperte **Enter** para avançar de um passo para o outro.
5. No fim, a janela fica aberta para você digitar comandos. Escreva cada comando e aperte Enter. Por exemplo:

   ```gap
   S := NumericalSemigroup(5, 7, 9);;
   Gaps(S);
   ConjuntoDeBuchweitz(Gaps(S), 10);
   ```

   - `ConjuntoDeBuchweitz` devolve os valores de n entre 2 e 10 em que a condição falha. `[ ]` quer dizer que não falha em nenhum deles.
   - **Para sair**, digite `quit;` e aperte Enter, ou feche a janela.

## Passo 3B. Testar por conta própria com o menu

Para escolher os próprios exemplos sem escrever comandos do GAP, dê **dois cliques em `menu.bat`**. Abre uma janela com estas opções:

```
  1  Ver um semigrupo (lacunas, gênero, multiplicidade, Frobenius)
  2  Testar a condição de Buchweitz em um semigrupo
  3  Testar todos os semigrupos de um gênero (GAP)
  4  Contar violadores por gênero até G (programa em C)
  5  Maior salto entre lacunas (trabalho com o Téo)
  6  Família que viola só em n = 3 (extra C)
  7  Comparar com o código original da IC
  8  Escolher a pasta dos logs
  0  Sair
```

Como usar:
- **Escolher uma opção:** digite o número e aperte Enter.
- **Responder as perguntas:** cada pergunta mostra um valor sugerido entre colchetes, por exemplo `gênero g [16]:`. Aperte Enter para aceitar a sugestão ou digite outro valor.
- **Informar um semigrupo:** digite os **geradores** separados por espaço (`4 5 6`) ou as **lacunas** começando com `l` (`l 1 2 3 7`).
- **Entradas inválidas:** se o valor não servir, como geradores com mdc maior que 1 ou lacunas que não formam um semigrupo, o menu explica o problema e pergunta de novo.
- **Resultados gravados:** cada resultado é gravado num arquivo de texto em `logs\menu\`, dentro da pasta do projeto, com data e hora no nome. A opção 8 escolhe outra pasta ou desliga a gravação.
- **Opção 2:** usa a verificação **exata**, que vale para todo n e não só até a tabela mostrada.
- **Opções lentas:** as opções 4 e 7 avisam o tempo esperado antes de começar.

## Passo 4 (opcional). Programa em C, para gêneros maiores

A demonstração usa o programa em C no passo 6. Sem ele, os passos 1 a 5 funcionam normalmente.

1. Na página do projeto no GitHub, abra **Releases**, na coluna da direita, e baixe o arquivo `buchweitz.exe`.
2. Dentro da pasta do projeto, crie uma pasta chamada `bin` e coloque o `buchweitz.exe` dentro dela.
3. Dê dois cliques em `rodar_exemplos.bat` de novo.

## Se algo der errado

| O que aparece | O que fazer |
|---|---|
| "Não encontrei o GAP em C:\Program Files\GAP-..." | O GAP não foi instalado na pasta padrão. Refaça o passo 1 sem mudar a pasta |
| A janela abre e fecha em seguida | Confira se o `.zip` foi **extraído** (passo 2.3). Rodar de dentro do `.zip` não funciona |
| `Error, ...` no passo 6 | O `bin\buchweitz.exe` não está na pasta certa. Veja o passo 4 |

## Para quem programa

Tudo isto também roda pelo terminal. Os comandos de GAP, C e testes estão no [`README`](../README.md#como-rodar), e cada experimento tem o comando registrado no cabeçalho do seu log, em `logs/`.
