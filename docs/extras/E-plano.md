# Extra E: plano para buscar padrões com aprendizado de máquina clássico

> **Status (2/12/2026):** fases 1 e 2 concluídas. As características da partição canônica e o tipo estão em [`E-padroes-fase2.md`](E-padroes-fase2.md) e melhoram pouco: o F1 no teste sobe de 0,097 para 0,124. As famílias estão em [`E-familias.md`](E-familias.md). **Fase 1 feita**, com Q1 + Q3 + Q4 + Q5, dados até g = 32, Python em `.venv` criado pelo `uv` e só as características baratas. Resultados em [`E-padroes.md`](E-padroes.md) e log em `logs/extras/E_fase1.log`. **Fase 2:** conferir em C, até g = 44/45, as famílias candidatas e o padrão da profundidade. A tabela por profundidade sai da corrida do extra F (`experimentos/extras/rodar_F.bat`).

## Objetivo

Usar métodos clássicos e **interpretáveis** de aprendizado de máquina para descrever quais semigrupos violam a condição de Buchweitz. O que se procura são **regras curtas e legíveis** que possam virar conjecturas a estudar. O objetivo não é "prever" por previsão: o programa em C já decide exatamente quem viola.

## Perguntas

| # | Pergunta | Por que interessa |
|---|---|---|
| Q1 | Com poucas características do semigrupo (g, m, F, profundidade, número de geradores…), dá para separar quem viola de quem não viola com uma regra curta? Quais características pesam mais? | Pode sugerir uma condição suficiente simples para violar, ou para não violar |
| Q2 | O que diferencia quem viola **só em n ≥ 3** de quem viola em n = 2? | A família do extra C é um exemplo. Pode haver outras famílias |
| Q3 | Uma regra aprendida em g ≤ 28 continua valendo em g = 29…32, e depois, conferida em C, até g = 44? | Diferencia padrão de verdade de coincidência dos gêneros pequenos |
| Q4 | Os violadores que só falham em n ≥ 3 se agrupam em poucas "formas" de lacunas acima de m? | Pode revelar famílias infinitas como a do extra C |

## Dados

O programa em C ganharia um modo `dados`, que grava uma linha por semigrupo com as características abaixo e os rótulos:
- **viola** (sim ou não);
- **viola em n = 2**;
- **viola só em n ≥ 3**;
- **conjunto de n violados**.

| Característica | Definição | Custo |
|---|---|---|
| g, m, F, c | gênero, multiplicidade, Frobenius, condutor | já calculados |
| q = ⌈c/m⌉ | profundidade (usada por Almeida Filho e Bernardini) | trivial |
| m/g, F/g, c − m | versões normalizadas | trivial |
| lacunas acima de m | quantas lacunas são maiores que m | trivial |
| κ | maior salto entre lacunas (extra B) | já calculado |
| e | número de geradores mínimos (*embedding dimension*) | barato |
| 2m > F? | separa profundidade ≤ 2 (classe de Eisenbud–Harris citada por Kaplan e Ye) | trivial |
| t | tipo (número de pseudo-Frobenius) | moderado |

**Amostra:** todos os violadores com g ≤ 32 (269 073, somando a coluna "violam (algum n)" de `docs/resultados.md`), mais uma amostra aleatória de não violadores do mesmo tamanho por gênero, com semente fixa. Isso compensa o desbalanceamento: só ≈1% dos semigrupos viola. O arquivo teria algumas dezenas de MB e não iria para o git, só o gerador.

**Cuidado com vazamento:** #2L e #3L **não** entram como características, porque já são a própria resposta.

## Métodos

Todos com Python e scikit-learn, via `uv`, sem instalar nada no sistema:

1. **Linha de base:** a regra "ninguém viola" acerta ≈99% e não serve para nada. Por isso, as medidas são precisão, revocação e F1 da classe "viola", e não a acurácia.
2. **Árvore de decisão rasa**, com profundidade 2 a 4: dá regras do tipo "se m ≥ … e F ≥ …, então viola". É o principal resultado esperado.
3. **Regressão logística:** os coeficientes mostram para que lado cada característica empurra.
4. **Floresta aleatória:** só para conferir a importância das características, não para interpretar.
5. **Agrupamento (Q4):** agrupar os violadores "só n ≥ 3" pelo padrão das lacunas acima de m, escrito relativo a 2m, como no extra C.

**Validação (Q3):** treinar em g ≤ 28 e testar em g = 29…32. Depois, conferir a regra exatamente em C até g = 44. Uma regra que só funciona nos gêneros de treino é descartada.

## O que seria entregue

- `docs/extras/E-padroes.md`: as regras encontradas, com números de precisão e revocação e as figuras.
- `scripts/` e `src/c/` (modo `dados`), com os comandos registrados em logs, como no resto do projeto.
- Toda regra encontrada é **conferida exatamente** na varredura completa, com o programa em C. Uma regra só é chamada de "padrão" se valer em todos os semigrupos dos gêneros testados, e não só na amostra.

## Riscos (para alinhar a expectativa)

- **O mais provável** é redescobrir estrutura já conhecida: os violadores têm multiplicidade perto do gênero e poucas lacunas grandes. Isso já seria um resultado honesto, mas não seria novidade.
- **Regras de máquina não são teoremas:** no máximo, sugerem o que pode valer a pena tentar provar.
- **Falta de padrão:** se a árvore precisar de muitas folhas para acertar, o padrão não é simples, e isso também é registrado.

## Estimativa de tempo

| Etapa | Máquina | Trabalho |
|---|---|---|
| Modo `dados` no C e testes | minutos | ~1 h |
| Gerar os dados (g ≤ 32) | ~2 min | — |
| Análises e figuras | minutos | ~1–2 h |
| Conferência exata das regras | minutos a 1 h | ~30 min |
| Documento E | — | ~1 h |

## Extra F (gêneros maiores), para comparação

| Corrida | Tempo previsto (16 threads) |
|---|---|
| n ≤ 10 até g = 46 | ≈ 2,6 h |
| n ≤ 10 até g = 48 | ≈ 7,4 h |
| exata (todo n) até g = 46 | ≈ 10 h (fator de ≈4× sobre n ≤ 10, medido em g ≤ 44) |
| exata até g = 48 | ≈ 30 h |

A sugestão é rodar a **exata até g = 46** numa noite, ou **n ≤ 10 até g = 48** se o objetivo for só a contagem.

## Decisões tomadas (dez/2026)

Perguntas: Q1 + Q3 + Q4, mais uma Q5 sobre o maior salto e a profundidade. Dados até g = 32. Python em `.venv`, criado com `uv`. Características acrescentadas aos poucos (fase 2: partição canônica e tipo). Extra F: verificação exata até g = 45, concluída.

### Decisões que estavam em aberto no plano original

1. **Perguntas:** quais das Q1–Q4 fazer? A sugestão é Q1 + Q3 (regra simples que generaliza) e Q4 (famílias).
2. **Gêneros:** até onde gerar os dados? A sugestão é g ≤ 32, cerca de 270 mil violadores e o mesmo número de não violadores.
3. **Python via `uv`:** pode usar? Ele já está instalado, e as bibliotecas ficam isoladas no projeto.
4. **Características:** entram ou não as mais caras, como o tipo t?
5. **Extra F:** exata até 46 ou n ≤ 10 até 48? Rodar quando?
