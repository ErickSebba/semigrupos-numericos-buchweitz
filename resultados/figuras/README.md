# Gráficos

Gerados automaticamente a partir dos registros (`logs/`) por `scripts/figuras.mjs`. Nenhum número foi digitado à mão. As tabelas correspondentes estão em [docs/resultados.md](../../docs/resultados.md).

## Fração de semigrupos que violam a condição, por gênero

![Fração de violadores por gênero](fig1_proporcao_violadores.svg)

A fração cresce de 0,04% em g = 16 para cerca de 1,4% em g = 44. Kaplan e Ye (2013) provam que ela tende a 0 quando g → ∞. Os dados mostram que essa queda ainda não começou até g = 44.

## Menor gênero com uma violação em cada n

![Menor gênero por n](fig2_menor_genero_por_n.svg)

## Tempo da mesma chamada: código original × versão nova

![Tempo original x nova](fig3_tempo_original_x_nova.svg)

A escala vertical é logarítmica: cada linha da grade é 10 vezes a anterior.

## Tempo previsto pela complexidade × tempo medido

![Previsão x medido](fig4_previsao_x_medido.svg)

As previsões foram escritas **antes** de cada execução ([docs/complexidade.md](../../docs/complexidade.md)).
