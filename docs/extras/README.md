# Extras: resultados além do escopo da IC

> **Status: em estudo.** Tudo nesta pasta foi feito na revisão de 2026 e **não passou por revisão de pares**. As demonstrações dos extras C e D foram conferidas por computador, mas devem ser tratadas como inconclusivas até essa revisão. As regras e famílias do extra E são **evidência computacional, não teoremas**.

| | Assunto | Documento | Situação |
|---|---|---|---|
| A | Gráficos dos resultados | [../../resultados/figuras/](../../resultados/figuras/README.md) | pronto |
| B | Maior salto entre lacunas (*pure κ-sparse gapsets*): Tabela 3 de Almeida Filho e Bernardini (2022) até g = 45; sequências OEIS A348619 até n = 15 e A374773 até n = 14; violadores por maior salto; teorema de Almeida Filho e Vieira conferido; Questões 6.1 e 6.2 | [B-maior-salto.md](B-maior-salto.md) | pronto (até g = 45) |
| C | Família L_m = [1, m−1] ∪ {2m−6, 2m−5, 2m−2, 2m−1}, com conjunto de Buchweitz exatamente {3} para m ≥ 16 | [C-familia-so-n3.md](C-familia-so-n3.md) | demonstração (em estudo) |
| D | Verificação exata para todo n ≥ 2, pelo Teorema 1 de Granville e Walker (2021) | [D-verificacao-exata.md](D-verificacao-exata.md) | argumento (em estudo); usado até g = 45 |
| E | Busca de padrões entre os violadores | ver abaixo | fases 1 e 2 feitas |
| F | Gênero 45, de forma exata, com as tabelas por maior salto e por profundidade | [../resultados.md](../resultados.md), seção F abaixo | pronto (6 h 04 min) |

## E. Busca de padrões

| Documento | Conteúdo |
|---|---|
| [E-plano.md](E-plano.md) | O plano: perguntas, dados, métodos, riscos |
| [E-padroes.md](E-padroes.md) | Fase 1: árvores de decisão e regressão logística com características simples; famílias; violação × profundidade e maior salto |
| [E-padroes-fase2.md](E-padroes-fase2.md) | Fase 1 + partição canônica G₁, G₂, … e tipo t |
| [E-familias.md](E-familias.md) | As 54 famílias candidatas testadas até m = 100, e a Questão 4.1 de Eliahou et al. em todos os violadores com g ≤ 32 |

**Principais achados:**
- Nenhuma regra simples, com m, F, profundidade, κ, tipo e outras invariantes, separa quem viola de quem não viola.
- Entre as 54 famílias candidatas: 1 tem conjunto de Buchweitz **constante** {3} (extra C), 3 se **estabilizam** em [3, 4] ou [3, 5], e 50 **crescem**.
- Todos os 269 073 violadores com g ≤ 32 têm conjunto de Buchweitz em forma de **intervalo** (Questão 4.1 de Eliahou et al.).
- Até g = 32, nenhum violador tem profundidade q ≥ 6. **Mas o padrão não continua:** a corrida do extra F mostrou violadores com q = 6 a partir de g = 37 e com q = 7 em g = 44 (seção F abaixo).
- Até g = 32, 210 violadores estão na região 2g ≤ 3κ do artigo de Almeida Filho e Bernardini (2022), e 34 em 3κ = 2g. Até g = 45, os números estão no extra B, seção 5.

## F. Gênero 45 (verificação exata) e profundidade dos violadores

Corrida: `experimentos/extras/rodar_F.bat` (`bin/buchweitz.exe exato 45 16`), 6 h 04 min, log `logs/extras/exato_G45.log`. A tabela completa por gênero está em [docs/resultados.md](../resultados.md); a tabela por maior salto, no [extra B](B-maior-salto.md).

**Violadores por profundidade q = ⌈c/m⌉**, somando todos os gêneros g ≤ 45 (contagens exatas, `resultados/profundidade_G45.txt`):

| q | semigrupos | violadores | fração |
|---|---|---|---|
| 1 | 45 | 0 | 0.0000% |
| 2 | 4807526929 | 116351989 | 2.4202% |
| 3 | 16071870838 | 195213780 | 1.2146% |
| 4 | 1904389578 | 1257124 | 0.0660% |
| 5 | 201771073 | 34283 | 0.0170% |
| 6 | 29060154 | 1298 | 0.0045% |
| 7 | 5650040 | 16 | 0.0003% |
| 8 | 1346718 | 0 | 0.0000% |
| 9 | 392812 | 0 | 0.0000% |
| ≥ 10 | 220427 | 0 | 0.0000% |

**Maior profundidade com algum violador**, por gênero:

| g | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 | 30 | 31 | 32 | 33 | 34 | 35 | 36 | 37 | 38 | 39 | 40 | 41 | 42 | 43 | 44 | 45 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| maior q | 2 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 5 | 5 | 5 | 5 | 5 | 5 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 7 | 7 |

**Conclusão:** o padrão sugerido pela fase 1 do extra E ("nenhum violador com q ≥ 6", válido até g = 32) **não continua**. Aparecem violadores com q = 6 a partir de g = 37 e com q = 7 em g = 44. A maior profundidade dos violadores cresce, mas devagar. Os violadores se concentram fortemente em q = 2 e q = 3.
