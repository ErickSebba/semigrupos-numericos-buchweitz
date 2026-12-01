#!/usr/bin/env bash
# Roda bin/buchweitz.exe e grava um log no mesmo formato de scripts/rodar_gap.sh.
# Uso: scripts/rodar_c.sh <log> <tempo_limite_s> <argumentos do buchweitz.exe...>
# Ex.: scripts/rodar_c.sh logs/fase4/20_arvore_g30.log 3600 arvore 30 10 1
set -u
LOG="$1"; LIMITE="$2"; shift 2
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
EXE="$RAIZ/bin/buchweitz.exe"
GCC="${GCC:-$(command -v gcc 2>/dev/null || ls -d "$(cygpath -u "${LOCALAPPDATA:-}" 2>/dev/null)"/Programs/winlibs-*/mingw64/bin/gcc.exe 2>/dev/null | head -1)}"
mkdir -p "$(dirname "$LOG")"
SAIDA="$(mktemp)"
INICIO_ISO="$(date '+%Y-%m-%d %H:%M:%S %z')"
T0=$(date +%s.%N)
timeout "$LIMITE" "$EXE" "$@" > "$SAIDA" 2>&1
CODIGO=$?
T1=$(date +%s.%N)
DUR=$(awk -v a="$T0" -v b="$T1" 'BEGIN{printf "%.2f", b-a}')
case $CODIGO in 0) SIT="terminou normalmente";; 124) SIT="INTERROMPIDO pelo tempo limite (${LIMITE}s)";; *) SIT="terminou com código $CODIGO";; esac
{
  echo "# Log de execução (C)"
  echo "comando:        scripts/rodar_c.sh $LOG $LIMITE $*"
  echo "executavel:     bin/buchweitz.exe $*"
  echo "data/hora:      $INICIO_ISO"
  echo "maquina:        $(powershell.exe -NoProfile -Command '(Get-CimInstance Win32_Processor).Name.Trim() + "; " + [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB) + " GB RAM; " + (Get-CimInstance Win32_OperatingSystem).Caption' 2>/dev/null | tr -d '\r')"
  echo "compilador:     $("$GCC" --version | head -1) (-O3 -mpopcnt -fopenmp -static)"
  echo "fonte sha256:   $(sha256sum "$RAIZ/src/c/buchweitz.c" | cut -c1-16)"
  echo "tempo limite:   ${LIMITE}s"
  echo "situacao:       $SIT"
  echo "codigo saida:   $CODIGO"
  echo "tempo parede:   ${DUR}s"
  echo
  echo "================ SAÍDA ================"
  tr -d '\r' < "$SAIDA"
} | sed -E "s#/Users/[^/ ]+/#/Users/usuario/#g" > "$LOG"   # nome de usuário genérico nos caminhos
rm -f "$SAIDA"
echo "[$SIT] ${DUR}s -> $LOG"
