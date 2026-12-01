"""Extra E, fase 2: as famílias candidatas da Q4 continuam para m grande?

Uso:
    .venv/Scripts/python.exe -I -X utf8 scripts/extra_E_familias.py \
        experimentos/extras/E/dados_g32.csv docs/extras/E-familias.md

Cada padrão da Q4 (lacunas acima de m escritas como l - 2m) define uma família
    L_m = [1, m-1] U {2m + d : d no padrão},
como a do extra C, (-6, -5, -2, -1). Para cada família e cada m até M_MAX, este
script:
  1. confere se L_m é conjunto de lacunas de um semigrupo (definição de gapset);
  2. calcula Buch(S_m) EXATO, independentemente do programa em C: somas com
     inteiros grandes do Python e a reta de Granville e Walker (2021) a partir
     de n0 = F - g + 1 (docs/extras/D-verificacao-exata.md).
Uma família é "estável a partir de m0" se Buch(S_m) é o mesmo para todo m0 <= m <= M_MAX.
"""
import sys
from collections import Counter, defaultdict

import pandas as pd

ARQ, SAIDA = sys.argv[1], sys.argv[2]
M_MAX = 100


def eh_gapset(L):
    s = set(L)
    return all(x >= 1 for x in s) and all((x in s) or (l - x in s) for l in s for x in range(1, l))


def buch_exato(L):
    """Buch(S) inteiro (todo n >= 2) para m >= 3, g >= 3."""
    L = sorted(L)
    g, F = len(L), L[-1]
    m = next(x for x in range(1, F + 2) if x not in set(L))
    if g < 3 or m < 3:
        raise ValueError("fora das hipóteses")
    n0 = F - g + 1
    Nl = max(3, n0 + 1)
    A = 0
    for l in L:
        A |= 1 << l
    cur, card = A, [0, g]
    for _ in range(2, Nl + 1):
        nxt = 0
        for l in L:
            nxt |= cur << l
        cur = nxt
        card.append(cur.bit_count())
    ns = [n for n in range(2, Nl + 1) if card[n] - (2 * n - 1) * (g - 1) >= 1]
    s = F - 2 * g + 1
    beta = card[Nl] - (2 * Nl - 1) * (g - 1)
    if beta >= 1:
        assert s < 0, "inclinação >= 0 com violação"
        c = beta - s * Nl
        ns += list(range(Nl + 1, (c - 1) // (-s) + 1))
    return tuple(ns)


df = pd.read_csv(ARQ, dtype={"ns": str, "acima_m": str}, keep_default_na=False)
so = df[df.so_n3_ou_mais == 1]
# Agrupa só pelos desvios l - 2m: numa família que cresce, o conjunto de n violados
# muda de um gênero para outro, então ele NÃO entra na chave do agrupamento.
pad, vistos = defaultdict(set), defaultdict(set)
for r in so.itertuples():
    off = tuple(int(x) - 2 * r.m for x in r.acima_m.split())
    pad[off].add(r.g)
    vistos[off].add(r.ns)
cands = sorted([(" | ".join(sorted(vistos[off], key=lambda s: (len(s), s))), off)
                for off, gs in pad.items() if len(gs) >= 5],
               key=lambda x: (len(x[1]), x[1]))

def fmt(ns):
    if not ns:
        return "∅"
    return "{" + str(ns[0]) + "}" if len(ns) == 1 else f"[{ns[0]}, {ns[-1]}]" if list(ns) == list(range(ns[0], ns[-1] + 1)) else str(set(ns))


out = ["# Extra E, fase 2: as famílias candidatas continuam para m grande?\n",
       f"Gerado por `scripts/extra_E_familias.py`. Cada uma das {len(cands)} famílias candidatas da Q4 "
       f"([E-padroes.md](E-padroes.md), seção 3) foi testada para todo m até {M_MAX}, com "
       "L_m = [1, m − 1] ∪ {2m + d : d no padrão}. Buch(S_m) foi calculado **exatamente**, por uma "
       "implementação em Python independente do programa em C, com a mesma regra de Granville e Walker.\n",
       "| lacunas acima de m (ℓ − 2m) | conjuntos de n violados vistos nos dados (g ≤ 32) | comportamento até m = 100 | Buch(S_m) em m = 50 | em m = 100 |",
       "|---|---|---|---|---|"]
classes = Counter()
todos_intervalos = True
for ns, off in cands:
    res = {}
    for m in range(3, M_MAX + 1):
        L = list(range(1, m)) + [2 * m + d for d in off]
        if min(2 * m + d for d in off) <= m or len(set(L)) != len(L) or not eh_gapset(L):
            continue
        res[m] = buch_exato(L)
    for b in res.values():
        if b and list(b) != list(range(b[0], b[-1] + 1)):
            todos_intervalos = False
    ms = sorted(res)
    m1 = min(m for m in ms if res[m])                     # primeira violação
    fim = res[ms[-1]]
    m0 = ms[-1]
    while m0 - 1 in res and res[m0 - 1] == fim:
        m0 -= 1
    if M_MAX - m0 >= 30:
        comp = f"**constante** {fmt(fim)} para todo m ≥ {m0}" if m0 == m1 else \
               f"estabiliza em {fmt(fim)} a partir de m = {m0} (viola desde m = {m1})"
        classes["constante" if m0 == m1 else "estabiliza"] += 1
    else:
        h50, h100 = max(res.get(50, (0,)) or (0,)), max(fim)
        comp = f"cresce: Buch(S_m) = [{fim[0]}, h(m)], com h aumentando ~1 a cada {round(50 / max(h100 - h50, 1))} valores de m (viola desde m = {m1})"
        classes["cresce"] += 1
    nsd = "; ".join("{" + x.replace(" ", ", ") + "}" for x in ns.split(" | "))
    out.append(f"| {off} | {nsd} | {comp} | {fmt(res.get(50, ()))} | {fmt(fim)} |")

out += ["",
        f"**Resumo:** {classes['constante']} constante(s), {classes['estabiliza']} que se estabilizam e "
        f"{classes['cresce']} que crescem. Em todas as famílias e todos os m, Buch(S_m) é um intervalo: "
        f"**{'sim' if todos_intervalos else 'NÃO'}**.\n",
        "**Leitura:**",
        "- A família do extra C é a única **constante**, com Buch = {3} desde a primeira violação. Ela já está demonstrada em [C-familia-so-n3.md](C-familia-so-n3.md).",
        "- As famílias que **se estabilizam** em {3, 4} ou [3, 5] são candidatas a proposições do mesmo tipo, com conjunto de Buchweitz fixo maior que {3}.",
        "- As que **crescem** se comportam como a família da Prop. 3.5 de Eliahou et al. (2023), com Buch = [3, k + 3]: nos gêneros ≤ 32 elas só pareciam violar \"só em n = 3\" porque m ainda era pequeno.",
        "- Que todos os conjuntos sejam intervalos é evidência para a Questão 4.1 de Eliahou et al. (\"Buch é sempre um intervalo?\"). Ver também a seção abaixo.\n",
        "## Questão 4.1 de Eliahou et al. em todos os violadores com g ≤ 32\n"]
df_v = df[df.viola == 1]
iv = df_v.ns.apply(lambda s: (lambda a: a == list(range(a[0], a[-1] + 1)))([int(x) for x in s.split()]))
ini = df_v.ns.str.split().str[0].astype(int)
out += [f"- Violadores: {len(df_v)}. Com Buch(S) intervalo: **{int(iv.sum())}**. Sem intervalo: **{int((~iv).sum())}**.",
        f"- O intervalo começa em n = 2 em {int((ini == 2).sum())} casos, em n = 3 em {int((ini == 3).sum())} e em n ≥ 4 em {int((ini >= 4).sum())}.",
        "- Isso é uma verificação **exata** para todos os gapsets com g ≤ 32 (todos os violadores estão nos dados). Não é prova para g geral.\n"]
open(SAIDA, "w", encoding="utf-8").write("\n".join(out) + "\n")
print("\n".join(out))
