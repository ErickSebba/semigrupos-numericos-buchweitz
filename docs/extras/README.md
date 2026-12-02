# Extras: resultados além do escopo da IC

> **Atenção:** tudo nesta pasta foi feito na revisão de 2026 e **ainda precisa ser revisado pelo orientador**. As demonstrações (C e D) foram escritas e conferidas por computador, mas não por um especialista. As regras e famílias do extra E são **evidência computacional, não teoremas**.

| | Assunto | Documento | Situação |
|---|---|---|---|
| A | Gráficos dos resultados | [../../resultados/figuras/](../../resultados/figuras/README.md) | pronto |
| B | Maior salto entre lacunas (*pure κ-sparse gapsets*): Tabela 3 de Almeida Filho e Bernardini (2022) até g = 44; sequências OEIS A348619 e A374773 até n = 14; teorema de Almeida Filho e Vieira conferido; Questões 6.1 e 6.2 | [B-maior-salto.md](B-maior-salto.md) | pronto (até g = 44) |
| C | Família L_m = [1, m−1] ∪ {2m−6, 2m−5, 2m−2, 2m−1}, com conjunto de Buchweitz exatamente {3} para m ≥ 16 | [C-familia-so-n3.md](C-familia-so-n3.md) | demonstração, a revisar |
| D | Verificação exata para todo n ≥ 2, pelo Teorema 1 de Granville e Walker (2021) | [D-verificacao-exata.md](D-verificacao-exata.md) | argumento, a revisar; usado até g = 44 |
| E | Busca de padrões entre os violadores | ver abaixo | em andamento |
| F | Gênero 45, de forma exata, com as tabelas por maior salto e por profundidade | (rodando) | em andamento |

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
- Até g = 32, **nenhum violador tem profundidade q ≥ 6**.
- Até g = 32, 210 violadores estão na região 2g ≤ 3κ do artigo do orientador, e 34 em 3κ = 2g.
