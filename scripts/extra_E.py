"""Extra E (fase 1): padrões entre os semigrupos que violam a condição de Buchweitz.

Uso:
    .venv/Scripts/python.exe -I -X utf8 scripts/extra_E.py \
        experimentos/extras/E/dados_g32.csv docs/extras/E-padroes.md

Dados: gerados por `bin/buchweitz.exe dados 32 <csv>`. Contêm TODOS os violadores
com g <= 32 e uma amostra fixa de 1% dos não violadores.
- Os modelos são treinados na amostra como ela está (~41% de violadores).
- As métricas de "população" repesam os não violadores por 1/0,01 = 100.

Perguntas (docs/extras/E-plano.md):
  Q1  existe uma regra curta que separa quem viola?
  Q3  a regra aprendida em g <= 28 vale em g = 29..32?
  Q4  os violadores "só em n >= 3" formam poucas famílias?
  Q5  (artigo de Almeida Filho e Bernardini e trabalho de Erick e Téo) violação x maior salto kappa e profundidade q
"""
import sys
from collections import Counter

import numpy as np
import pandas as pd
from sklearn.linear_model import LogisticRegression
from sklearn.preprocessing import StandardScaler
from sklearn.tree import DecisionTreeClassifier, export_text

ARQ, SAIDA = sys.argv[1], sys.argv[2]
TAXA = 0.01                      # fração de não violadores amostrada (BUCH_AMOSTRA)
G_TREINO = 28                    # treino: g <= 28; teste: g = 29..32
out = []
p = out.append


def mil(x):                      # 12345 -> "12.345"
    return f"{x:,.0f}".replace(",", ".")


df = pd.read_csv(ARQ, dtype={"ns": str, "acima_m": str}, keep_default_na=False)
df = df[df.g >= 16].copy()       # para g <= 15 ninguém viola
df["peso"] = np.where(df.viola == 1, 1.0, 1.0 / TAXA)
df["m_g"] = df.m / df.g
df["F_g"] = df.F / df.g
df["acima_g"] = df.lacunas_acima_m / df.g
df["kappa_g"] = df.kappa / df.g
df["e_g"] = df.e / df.g
FASE = int(sys.argv[3]) if len(sys.argv) > 3 else 1
FEAT = ["m_g", "F_g", "acima_g", "kappa_g", "e_g", "q"]
NOMES = {"m_g": "m/g", "F_g": "F/g", "acima_g": "(lacunas > m)/g", "kappa_g": "κ/g",
         "e_g": "e/g", "q": "profundidade q"}
if FASE >= 2:   # fase 2: partição canônica (Almeida Filho e Bernardini 2022) e tipo
    df["c1_g"] = df.camada1 / df.g
    df["c2_g"] = df.camada2 / df.g
    df["c3_g"] = df.camada3_ou_mais / df.g
    df["t_g"] = df.tipo / df.g
    FEAT += ["c1_g", "c2_g", "c3_g", "t_g"]
    NOMES.update({"c1_g": "#G₁/g", "c2_g": "#G₂/g", "c3_g": "#(G₃ ∪ …)/g", "t_g": "tipo t/g"})
tr, te = df[df.g <= G_TREINO], df[df.g > G_TREINO]


def metricas(y, yhat, w):
    vp = (((y == 1) & (yhat == 1)) * w).sum()
    fp = (((y == 0) & (yhat == 1)) * w).sum()
    fn = (((y == 1) & (yhat == 0)) * w).sum()
    prec = vp / max(vp + fp, 1e-12)
    rev = vp / max(vp + fn, 1e-12)
    return prec, rev, 2 * prec * rev / max(prec + rev, 1e-12)


p("# Extra E — padrões entre os violadores (fase 1)\n")
p(f"Gerado por `scripts/extra_E.py` a partir de `{ARQ}`. **Resultados exploratórios: regras de "
  "aprendizado de máquina não são teoremas.** Uma regra só vira candidata a conjectura depois de "
  "conferida exatamente em C (seção 5).\n")
p(f"- Semigrupos com 16 ≤ g ≤ 32 nos dados: {mil(len(df))}, dos quais {mil(df.viola.sum())} são violadores "
  f"(todos os violadores) e {mil((df.viola == 0).sum())} são não violadores (amostra fixa de 1%).")
p(f"- Treino: g ≤ {G_TREINO} ({mil(len(tr))} linhas); teste: g = {G_TREINO + 1}…32 ({mil(len(te))} linhas).")
p("- Os modelos são treinados na amostra como ela está. Nas métricas, cada não violador conta ×100, "
  "para refletir a população real, em que só ≈1% viola.\n")
p(f"Características da fase {FASE}, divididas por g para comparar gêneros diferentes "
  "(G_i = lacunas em ]im, (i+1)m[, a partição canônica usada por Almeida Filho e Bernardini): "
  + ", ".join(NOMES[f] for f in FEAT) + ".\n")

# ---------------- Q1 + Q3: árvores rasas
p("## 1. Q1 e Q3: uma regra curta separa quem viola? Ela vale fora do treino?\n")
p("| profundidade da árvore | precisão (teste, população) | revocação (teste) | F1 (teste) | F1 (treino) |")
p("|---|---|---|---|---|")
arvores = {}
for d in (1, 2, 3, 4):
    t = DecisionTreeClassifier(max_depth=d, random_state=0).fit(tr[FEAT], tr.viola)
    arvores[d] = t
    pt, rt, ft = metricas(te.viola.values, t.predict(te[FEAT]), te.peso.values)
    _, _, f_tr = metricas(tr.viola.values, t.predict(tr[FEAT]), tr.peso.values)
    p(f"| {d} | {pt:.3f} | {rt:.3f} | {ft:.3f} | {f_tr:.3f} |")
p("\n**Precisão** = dos que a regra aponta como violadores, quantos violam. "
  "**Revocação** = dos violadores, quantos a regra encontra. Os dois valores são medidos na população.\n")
for d in (2, 3):
    p(f"Árvore de profundidade {d}:\n")
    p("```\n" + export_text(arvores[d], feature_names=[NOMES[f] for f in FEAT], decimals=3) + "```\n")

# ---------------- regressão logística
p("## 2. Regressão logística: para que lado cada característica empurra\n")
sc = StandardScaler().fit(tr[FEAT])
lr = LogisticRegression(max_iter=2000).fit(sc.transform(tr[FEAT]), tr.viola)
pt, rt, ft = metricas(te.viola.values, lr.predict(sc.transform(te[FEAT])), te.peso.values)
p("| característica | coeficiente (padronizado) |\n|---|---|")
for f, c in sorted(zip(FEAT, lr.coef_[0]), key=lambda x: -abs(x[1])):
    p(f"| {NOMES[f]} | {c:+.2f} |")
p(f"\nNo teste (g = 29…32, população): precisão {pt:.3f}, revocação {rt:.3f}, F1 {ft:.3f}. "
  "Coeficiente positivo: valores maiores aumentam a chance de violar.\n")

# ---------------- Q4: famílias entre os "só n >= 3"
p("## 3. Q4: os violadores \"só em n ≥ 3\" formam famílias?\n")
so = df[df.so_n3_ou_mais == 1].copy()


def padrao(row):
    ac = [int(x) for x in row.acima_m.split()] if row.acima_m else []
    return (row.ns, tuple(x - 2 * row.m for x in ac))


so["padrao"] = so.apply(padrao, axis=1)
cont = Counter(so.padrao)
p(f"São {mil(len(so))} semigrupos com g ≤ 32. O padrão de cada um é o par (n violados; lacunas acima de m "
  f"escritas como ℓ − 2m). Há **{len(cont)} padrões distintos**. Os mais frequentes:\n")
p("| n violados | lacunas acima de m (ℓ − 2m) | quantos | gêneros | multiplicidades |")
p("|---|---|---|---|---|")
for (ns, pad), k in cont.most_common(12):
    sub = so[so.padrao == (ns, pad)]
    p(f"| {ns} | {pad} | {k} | {sub.g.min()}–{sub.g.max()} | {sub.m.min()}–{sub.m.max()} |")
fam = so[so.padrao == ("3", (-6, -5, -2, -1))]
p(f"\nA família do extra C, (−6, −5, −2, −1) com n = {{3}}, aparece {len(fam)} vezes "
  f"(g = {fam.g.min()}…{fam.g.max()}), uma vez por gênero, como a demonstração prevê.\n")
recorr = [(ns, pad, k) for (ns, pad), k in cont.items()
          if so[so.padrao == (ns, pad)].g.nunique() >= 5]
p(f"Padrões que aparecem em **5 ou mais gêneros**, candidatos a famílias infinitas como a do extra C: "
  f"**{len(recorr)}**. Todos:\n")
p("| n violados | ℓ − 2m | quantos | gêneros |\n|---|---|---|---|")
for ns, pad, k in sorted(recorr, key=lambda x: (-x[2], x[0], x[1])):
    sub = so[so.padrao == (ns, pad)]
    gs = sorted(sub.g.unique().tolist())
    p(f"| {{{ns}}} | {pad} | {k} | {gs[0]}–{gs[-1]}{'' if len(gs) == gs[-1] - gs[0] + 1 else ' (com saltos)'} |")
p("> **Nota:** este agrupamento usa o par (n violados; desvios). Numa família que cresce, o conjunto de n muda de "
  "um gênero para outro, e a mesma família aparece partida em vários padrões. O agrupamento corrigido, só pelos "
  "desvios, dá **54 famílias** e está em [E-familias.md](E-familias.md), com cada uma testada até m = 100.\n")

# ---------------- Q5: maior salto e profundidade (artigo de Almeida Filho e Bernardini e trabalho de Erick e Téo)
p("## 4. Q5: violação × profundidade q e maior salto κ\n")
p("A **profundidade** q = ⌈c/m⌉ e o **maior salto** κ são invariantes usados por Almeida Filho e "
  "Bernardini (2022). A coluna \"violam\" é **exata**, porque todos os violadores estão nos dados. "
  "A coluna \"semigrupos\" é **estimada**, a partir da amostra de 1%.\n")
tq = df.groupby("q").agg(est=("peso", "sum"), v=("viola", "sum"))
p("| profundidade q | semigrupos (estimado) | violam (exato) | fração |\n|---|---|---|---|")
for q, r in tq.iterrows():
    p(f"| {q} | {mil(r.est)} | {mil(r.v)} | {100 * r.v / r.est:.3f}% |")
df["kb"] = pd.cut(df.kappa_g, [0, 0.2, 0.3, 0.4, 0.5, 0.6, 0.8, 1.2])
tk = df.groupby("kb", observed=True).agg(est=("peso", "sum"), v=("viola", "sum"))
p("\n| κ/g | semigrupos (estimado) | violam (exato) | fração |\n|---|---|---|---|")
for kb, r in tk.iterrows():
    p(f"| {kb.left:.1f} < κ/g ≤ {kb.right:.1f} | {mil(r.est)} | {mil(r.v)} | {100 * r.v / r.est:.3f}% |")
vv = df[df.viola == 1]
reg = vv[3 * vv.kappa >= 2 * vv.g]
igual = vv[3 * vv.kappa == 2 * vv.g]
p(f"\n**Regiões do artigo de Almeida Filho e Bernardini e do trabalho de Erick e Téo** (contagens exatas, g ≤ 32): "
  f"{mil(len(reg))} violadores estão na região **2g ≤ 3κ** (hipótese do Teorema 5.1 de Almeida Filho e "
  f"Bernardini), o primeiro em g = {reg.g.min()}; {mil(len(igual))} estão exatamente em **3κ = 2g** "
  f"(o caso estudado pela função `ksgps`). Maior κ/g entre os violadores: {(vv.kappa / vv.g).max():.3f}.")
qmax = int(df[df.viola == 1].q.max())
p(f"\nAté g = 32, **nenhum violador tem profundidade maior que {qmax}** "
  f"({mil((df[df.viola == 1].q == qmax).sum())} violadores com q = {qmax}). "
  "Esse padrão **não continua** em gêneros maiores (seção 5).\n")

# ---------------- conferência exata (fase 2)
p("## 5. Conferência exata (fase 2)\n")
p("As famílias da seção 3 foram conferidas exatamente, para m até 100, em [E-familias.md](E-familias.md). "
  "O padrão da profundidade foi conferido até g = 45 pela corrida do extra F e **não continua**: "
  "aparecem violadores com q = 6 a partir de g = 37 e com q = 7 em g = 44 "
  "([extras, seção F](README.md)).\n")

open(SAIDA, "w", encoding="utf-8").write("\n".join(out) + "\n")
print("\n".join(out))
