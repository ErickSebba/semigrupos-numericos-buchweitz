#!/usr/bin/env bash
# Roda todos os testes com um comando só:   bash tests/rodar_testes.sh
# 1) compila src/c/buchweitz.c;  2) testa o C sozinho;  3) roda tests/buchweitz.tst no GAP.
# Saída: logs/testes/AAAA-MM-DD_testes.log ; código de saída 0 se tudo passou.
#
# Variáveis opcionais: GCC (caminho do gcc), GAP_ROOT_WIN (pasta do GAP).
set -u
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
cd "$RAIZ"
GCC="${GCC:-$(command -v gcc 2>/dev/null || ls -d "$(cygpath -u "${LOCALAPPDATA:-}" 2>/dev/null)"/Programs/winlibs-*/mingw64/bin/gcc.exe 2>/dev/null | head -1)}"
LOG="logs/testes/$(date +%Y-%m-%d)_testes.log"
mkdir -p logs/testes bin
falhas=0
ok()   { echo "  ok    $1"; }
erro() { echo "  FALHOU $1"; falhas=$((falhas+1)); }

{
echo "# Testes — $(date '+%Y-%m-%d %H:%M:%S %z')"
echo "== 1. Compilação do C"
ESTATICO=""; case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) ESTATICO="-static";; esac   # -static só no Windows
if [ -z "$GCC" ]; then erro "gcc não encontrado (defina a variável GCC)"; echo "falhas: $falhas"; exit 1; fi
if "$GCC" -O3 -mpopcnt -fopenmp $ESTATICO -Wall -Wextra -o bin/buchweitz.exe src/c/buchweitz.c 2>&1; then
  ok "gcc ($("$GCC" --version | head -1))"
else
  erro "compilação"; echo "falhas: $falhas"; exit 1
fi

echo "== 2. Testes do C"
esperado=$'2 3 4 |\n16 46 73 | 2\n19 54 91 | 3\n4 9 15 |'
obtido="$(printf '1 3\n1 2 3 4 5 6 7 8 9 10 11 12 19 21 24 25\n1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 26 27 30 31\n1 2 3 7\n' | ./bin/buchweitz.exe lacunas 3 | tr -d '\r')"
[ "$obtido" = "$esperado" ] && ok "modo lacunas (<2,5>, Buchweitz g=16, g=19 só n=3, <4,5,6>)" || { erro "modo lacunas"; echo "$obtido"; }
arv="$(./bin/buchweitz.exe arvore 25 3 | tr -d '\r' | grep -v '^#')"
ng="$(echo "$arv" | awk '$1>=16{printf "%s ", $2}')"
nb2="$(echo "$arv" | awk '$1>=16{printf "%s ", $3}')"
[ "$ng" = "4806 8045 13467 22464 37396 62194 103246 170963 282828 467224 " ] && ok "n_g, g=16..25 (Komeda/Kaplan-Ye)" || erro "n_g: $ng"
[ "$nb2" = "2 6 15 31 67 145 293 542 1053 1944 " ] && ok "NB2(g), g=16..25 (Komeda/Kaplan-Ye)" || erro "NB2: $nb2"
um="$(./bin/buchweitz.exe arvore 20 6 1 | tr -d '\r' | grep -v '^#')"
muitos="$(./bin/buchweitz.exe arvore 20 6 8 | tr -d '\r' | grep -v '^#')"
[ "$um" = "$muitos" ] && ok "1 thread = 8 threads (g<=20, N=6)" || erro "resultado depende do número de threads"
# modo exato (todos os n) deve dar as mesmas contagens que n <= 10 para g <= 25 (docs/extras/D)
exa="$(./bin/buchweitz.exe exato 25 | tr -d '\r' | grep -v '^#' | awk '{print $1, $2, $3, $4, $7, $8}')"
n10="$(./bin/buchweitz.exe arvore 25 10 | tr -d '\r' | grep -v '^#' | awk '{print $1, $2, $3, $4, 0, 0}')"
[ "$exa" = "$n10" ] && ok "modo exato = n<=10 para g<=25, sem falha do teorema de Granville-Walker" || erro "modo exato difere de n<=10"
# tabela do maior salto: linha g = 19 da Tabela 3 de Almeida Filho e Bernardini (2022)
K="$(mktemp)"; BUCH_KAPPA="$K" ./bin/buchweitz.exe arvore 19 2 > /dev/null
k19="$(tr -d '\r' < "$K" | awk '$1==19 {printf "%s ", $3}')"; rm -f "$K"
[ "$k19" = "1 413 2448 4464 4232 3636 2434 1810 1124 804 480 331 167 70 30 12 5 2 1 " ] && ok "maior salto, g=19 (Tabela 3 de Almeida Filho e Bernardini)" || erro "maior salto g=19: $k19"

echo "== 3. Testes do GAP (tests/buchweitz.tst)"
if ! ls -d "$(cygpath -u "${GAP_ROOT_WIN:-$(ls -d "C:/Program Files"/GAP-* 2>/dev/null | sort -V | tail -1)}" 2>/dev/null)"/runtime/opt/gap-* >/dev/null 2>&1; then
  echo "  pulado (GAP para Windows não encontrado; os testes do GAP usam scripts/rodar_gap.sh)"
  echo "== Resultado: $falhas falha(s)"; exit $falhas
fi
T="$(mktemp --suffix=.g)"
cat > "$T" <<EOF
BUCHWEITZ_EXE := "$(cygpath -m "$RAIZ/bin/buchweitz.exe" | sed 's#^\([A-Za-z]\):#/cygdrive/\L\1#')";;
Print("#RESULTADO_TESTE ", Test("$(cygpath -m "$RAIZ/tests/buchweitz.tst" | sed 's#^\([A-Za-z]\):#/cygdrive/\L\1#')"), "\n");
EOF
bash scripts/rodar_gap.sh logs/testes/gap_test.log 1800 src/gap/buchweitz.g src/gap/saltos.g src/gap/ponte_c.g "$T" > /dev/null
rm -f "$T"
if grep -q '#RESULTADO_TESTE true' logs/testes/gap_test.log; then
  ok "Test(buchweitz.tst) — detalhes em logs/testes/gap_test.log"
else
  erro "Test(buchweitz.tst) — diferenças:"; sed '1,/^================ SAÍDA/d' logs/testes/gap_test.log | grep -v '^function' | head -60
fi

echo "== 4. Menu interativo (menu.bat --teste, respostas em experimentos/menu/respostas_teste.txt)"
rm -rf logs/testes/menu
SAIDA_MENU="$(cmd //c "$(cygpath -w "$RAIZ/menu.bat")" --teste "$(cygpath -w "$RAIZ/experimentos/menu/respostas_teste.txt")" 2>&1 | tr -d '\r')"
nlogs="$(ls logs/testes/menu 2>/dev/null | wc -l)"
if echo "$SAIDA_MENU" | grep -q "viola em n = \[ 2 \]" && echo "$SAIDA_MENU" | grep -q "conjunto de Buchweitz (exato): \[ 3 \]" \
   && echo "$SAIDA_MENU" | grep -q "violam a condição (verificação exata, todos os n): 2" \
   && ! echo "$SAIDA_MENU" | grep -qi "error\|warning" && [ "$nlogs" = "10" ]; then
  ok "menu: 10 consultas respondidas, entradas inválidas recusadas, $nlogs logs gravados"
else
  erro "menu interativo ($nlogs logs)"; echo "$SAIDA_MENU" | grep -i "error\|warning" | head -5
fi
rm -rf logs/testes/menu

echo "== Resultado: $falhas falha(s)"
exit $falhas
} 2>&1 | tee "$LOG"
exit "${PIPESTATUS[0]}"
