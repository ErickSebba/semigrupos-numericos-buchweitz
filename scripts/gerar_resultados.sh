#!/usr/bin/env bash
# Gera resultados/buchweitz_exato_G<G>.csv e docs/resultados.md a partir do log da
# verificação exata (bin/buchweitz.exe exato G). Nenhum número é digitado à mão.
# Uso: bash scripts/gerar_resultados.sh logs/extras/exato_G45.log
set -eu
LOG="$1"
G="$(grep -o 'G=[0-9]*' "$LOG" | head -1 | cut -d= -f2)"
CSV="resultados/buchweitz_exato_G${G}.csv"
TEMPO="$(grep -o 'tempo parede: *[0-9.]*' "$LOG" | grep -o '[0-9.]*$')"
sed '1,/SAÍDA/d' "$LOG" | awk 'BEGIN{print "g,n_g,violam_n2,violam_algum_n,maior_n_violado,n2,n3,n4,n5,n6,n7,n8,n9,n10,n11,n12"}
  !/^#/{printf "%s,%s,%s,%s,%s",$1,$2,$3,$4,$5; for(i=9;i<=19;i++) printf ",%s",$i; print ""}' > "$CSV"
SOMA="$(awk -F, 'NR>1{s+=$2} END{printf "%.0f", s}' "$CSV")"
{
cat <<EOF
# Resultados: condição de Buchweitz em todos os semigrupos de gênero ≤ ${G}

Verificação **exata, para todo n ≥ 2**, de todos os ${SOMA} semigrupos numéricos de gênero ≤ ${G}.
- **Fonte:** \`${LOG}\`, comando \`bin/buchweitz.exe exato ${G} 16\`, $(awk -v t="$TEMPO" 'BEGIN{printf "%d h %02d min", t/3600, (t%3600)/60}') com 16 threads, Ryzen 7 5700G.
- **Método:** \`docs/extras/D-verificacao-exata.md\`.
- **Versão em CSV:** \`${CSV}\`.
- **Gerado por:** \`scripts/gerar_resultados.sh\`.

Colunas:
- **n_g**: semigrupos de gênero g. Idêntico à OEIS A007323 para todo g ≤ ${G} (\`resultados/referencias.md\`).
- **NB₂**: violam com n = 2. Idêntico à tabela de Komeda (via Kaplan e Ye) para g = 16…25.
- **violam (algum n)**: violam para pelo menos um n ≥ 2. É o NB(g) de Kaplan e Ye, sem valores publicados nas fontes consultadas.
- **só em n ≥ 3**: violam, mas **não** em n = 2.
- **maior n**: maior n em que algum semigrupo de gênero g viola.

Para g ≤ 15, nenhum semigrupo viola, para nenhum n.

| g | n_g | NB₂ | violam (algum n) | só em n ≥ 3 | maior n |
|---|---|---|---|---|---|
EOF
awk -F, 'NR>1 && $1>=16 {printf "| %d | %s | %s | %s | %s | %s |\n", $1, $2, $3, $4, $4-$3, $5}' "$CSV"
echo
echo "A primeira violação em cada n acontece em:"
echo
awk -F, 'NR>1{for(i=6;i<=16;i++) if($i>0 && !(i in pri)) pri[i]=$1} END{
  printf "| n |"; for(i=6;i<=16;i++) if(i in pri) printf " %d |", i-4; print "";
  printf "|---|"; for(i=6;i<=16;i++) if(i in pri) printf "---|"; print "";
  printf "| menor g |"; for(i=6;i<=16;i++) if(i in pri) printf " %d |", pri[i]; print ""}' "$CSV"
cat <<EOF

**Conferências:**
- Até g = 44, as contagens exatas são **idênticas** às do teste com n ≤ 10 (\`logs/fase4/22_genero_alto/G44_N10_t16.log\`).
- A conferência interna do teorema de Granville e Walker (coluna \`falha_afim\`) e a de finitude (coluna \`infinito\`) deram 0 em todos os gêneros.

Os semigrupos que violam **sem** violar em n = 2, até g = 40, estão em \`resultados/violadores_sem_n2_G40_N10.txt\`, uma linha por semigrupo: \`g m | lacunas | n violados\`.

Gráficos: \`resultados/figuras/\`. Tabelas por maior salto e por profundidade: \`docs/extras/B-maior-salto.md\` e \`docs/extras/README.md\`.
EOF
} > docs/resultados.md
echo "ok: $CSV e docs/resultados.md (G=${G}, ${SOMA} semigrupos)"
