#!/usr/bin/env bash
# Roda arquivos .g no GAP (instalador oficial para Windows) e grava um log completo.
#
# Uso:  scripts/rodar_gap.sh <log> <tempo_limite_s> [-o <memoria>] <arquivo1.g> [arquivo2.g ...]
#   Os arquivos .g são concatenados e entregues ao GAP pela entrada padrão,
#   como se tivessem sido colados no terminal (igual era feito na IC).
#   -o <memoria>  limite de memória do GAP (padrão do GAP: 2g).
#
# O log registra: comando, data, máquina, versões do GAP e do NumericalSgps,
# limites, código de saída, tempo de parede, a entrada completa e a saída completa.
#
# Variável GAP_ROOT_WIN: pasta de instalação (padrão: C:/Program Files/GAP-4.16.1).

set -u
LOG="$1"; LIMITE="$2"; shift 2
MEM=""
if [ "${1:-}" = "-o" ]; then MEM="$2"; shift 2; fi
[ $# -ge 1 ] || { echo "uso: $0 <log> <tempo_limite_s> [-o mem] <arquivo.g>..."; exit 2; }

GAP_ROOT_WIN="${GAP_ROOT_WIN:-$(ls -d "C:/Program Files"/GAP-* 2>/dev/null | sort -V | tail -1)}"
RT="$(cygpath -u "$GAP_ROOT_WIN")/runtime"
GAPVER_DIR="$(ls -d "$RT"/opt/gap-* | head -1)"; GAPVER_DIR="${GAPVER_DIR##*/}"
GAP_EXE="$GAP_ROOT_WIN/runtime/opt/$GAPVER_DIR/gap.exe"
OPTS=(-l "/opt/$GAPVER_DIR" -q)
[ -n "$MEM" ] && OPTS+=(-o "$MEM")

mkdir -p "$(dirname "$LOG")"
ENTRADA="$(mktemp)"
# Preâmbulo: só imprime versões; não altera o código testado.
cat > "$ENTRADA" <<'EOF'
Print("#versao GAP ", GAPInfo.Version, "\n");;
LoadPackage("numericalsgps");;
Print("#versao NumericalSgps ", GAPInfo.PackagesLoaded.numericalsgps[2], "\n");;
Print("#limite de memoria (-o) ", GAPInfo.CommandLineOptions.o, "\n");;
Print("#---- fim do preambulo ----\n");;
EOF
for f in "$@"; do cat "$f"; echo; done >> "$ENTRADA"
echo 'QUIT;' >> "$ENTRADA"

SAIDA="$(mktemp)"
INICIO_ISO="$(date '+%Y-%m-%d %H:%M:%S %z')"
T0=$(date +%s.%N)
( cd "$RT/bin" && MSYS_NO_PATHCONV=1 PATH="$RT/bin:$PATH" \
    timeout "$LIMITE" "$GAP_EXE" "${OPTS[@]}" < "$ENTRADA" > "$SAIDA" 2>&1 )
CODIGO=$?
T1=$(date +%s.%N)
DUR=$(awk -v a="$T0" -v b="$T1" 'BEGIN{printf "%.2f", b-a}')

case $CODIGO in
  0) SIT="terminou normalmente";;
  124) SIT="INTERROMPIDO pelo tempo limite (${LIMITE}s)";;
  *) SIT="terminou com código $CODIGO";;
esac
grep -q "reached the pre-set memory limit" "$SAIDA" && SIT="$SIT; ERRO DE MEMÓRIA do GAP"

{
  echo "# Log de execução"
  echo "comando:        scripts/rodar_gap.sh $LOG $LIMITE ${MEM:+-o $MEM }$*"
  echo "executavel:     \"$GAP_EXE\" ${OPTS[*]} < entrada"
  echo "data/hora:      $INICIO_ISO"
  echo "maquina:        $(powershell.exe -NoProfile -Command '(Get-CimInstance Win32_Processor).Name.Trim() + "; " + [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB) + " GB RAM; " + (Get-CimInstance Win32_OperatingSystem).Caption' 2>/dev/null | tr -d '\r')"
  grep '^#versao\|^#limite' "$SAIDA" | sed 's/^#//'
  echo "tempo limite:   ${LIMITE}s"
  echo "situacao:       $SIT"
  echo "codigo saida:   $CODIGO"
  echo "tempo parede:   ${DUR}s (inclui ~3s de inicialização do GAP)"
  echo "arquivos:       $*"
  echo
  echo "================ ENTRADA ================"
  cat "$ENTRADA"
  echo
  echo "================ SAÍDA ================"
  sed -e '1,/^#---- fim do preambulo ----$/d' -e 's/\x1b\[[0-9;]*m//g' "$SAIDA"
} | sed -E "s#/Users/[^/ ]+/#/Users/usuario/#g" > "$LOG"   # nome de usuário genérico nos caminhos
rm -f "$ENTRADA" "$SAIDA"
echo "[$SIT] ${DUR}s -> $LOG"
