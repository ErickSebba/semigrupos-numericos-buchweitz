#############################################################################
##  buchweitz.g  —  versão corrigida e otimizada (2026)
##
##  Condição de Buchweitz: se S é semigrupo de Weierstrass de gênero g, com
##  conjunto de lacunas L, então  #nL <= (2n-1)(g-1)  para todo n >= 2,
##  onde nL = { l1 + ... + ln : li em L } (somas COM repetição).
##
##  Autor: Erick G. B. Sebba (IC VIC/UFMT 2024-2025, orientação: Prof. Gilberto
##  Brito de Almeida Filho). Revisão de 2026: ver docs/comparacao.md.
##
##  Requer: LoadPackage("numericalsgps");
#############################################################################

# ---------------------------------------------------------------------------
# CardinalidadesDasSomas(gaps, N)
#   Retorna a lista [ #1L, #2L, ..., #NL ].
#   Correção da explosão de memória: em vez de gerar as |L|^n tuplas ordenadas
#   (Tuples), constrói kL a partir de (k-1)L, pois kL = (k-1)L + L.
#   kL é guardado como lista booleana indexada pelo valor da soma
#   (kL está contido em [k, kF], F = max L). Custo: soma de #(k-1)L * g passos.
# ---------------------------------------------------------------------------
CardinalidadesDasSomas := function(gaps, N)
    local F, tam, atual, prox, card, k, x, l;
    if Length(gaps) = 0 or N < 1 then
        return List([1..Maximum(N, 0)], k -> 0);
    fi;
    F := Maximum(gaps);
    tam := N * F;
    atual := BlistList([1..tam], gaps);
    card := [ SizeBlist(atual) ];
    for k in [2..N] do
        prox := BlistList([1..tam], []);
        for x in ListBlist([1..tam], atual) do
            for l in gaps do
                prox[x + l] := true;
            od;
        od;
        atual := prox;
        Add(card, SizeBlist(atual));
    od;
    return card;
end;

# ---------------------------------------------------------------------------
# SomasDeNLacunas(gaps, n)  —  o conjunto nL (substitui SumsOfNGaps, que usava
# Combinations, sem repetição, e por isso não calculava nL).
# ---------------------------------------------------------------------------
SomasDeNLacunas := function(gaps, n)
    local somas, k, s, l;
    somas := Set(gaps);
    for k in [2..n] do
        s := [];
        for l in gaps do
            Append(s, somas + l);
        od;
        somas := Set(s);
    od;
    return somas;
end;

# ---------------------------------------------------------------------------
# somaDosElementosNova(gaps, n)  —  mesma entrada e saída da somaDosElementos
# original (#nL), sem Tuples. Serve para a comparação antes x depois.
# ---------------------------------------------------------------------------
somaDosElementosNova := function(gaps, n)
    return CardinalidadesDasSomas(gaps, n)[n];
end;

# ---------------------------------------------------------------------------
# ConjuntoDeBuchweitz(gaps, N)
#   Retorna os n em [2..N] que VIOLAM a condição: #nL > (2n-1)(g-1).
#   (É Buch(S) ∩ [2..N], na notação de Eliahou et al.)
#   Lista vazia = nenhuma violação até N (o que NÃO prova que S é de Weierstrass,
#   e também não prova que não há violação para n > N).
#   Para g <= 1 a desigualdade não se aplica (o teorema é para g >= 2): retorna [].
# ---------------------------------------------------------------------------
ConjuntoDeBuchweitz := function(gaps, N)
    local g, card;
    g := Length(gaps);
    if g < 2 or N < 2 then
        return [];
    fi;
    card := CardinalidadesDasSomas(gaps, N);
    return Filtered([2..N], n -> card[n] > (2*n - 1) * (g - 1));
end;

# ---------------------------------------------------------------------------
# ConjuntoDeBuchweitzExato(gaps)
#   Retorna Buch(S) INTEIRO (todos os n >= 2), não só até um N.
#   Para m >= 3 e g >= 3 usa o Teorema 1 de Granville e Walker (2021) aplicado a
#   A = L - 1: para n >= n0 = F - g + 1, #nL é afim em n, e
#   beta(n) = #nL - (2n-1)(g-1) é uma reta de inclinação F - 2g + 1 <= 0.
#   Basta calcular até n0 + 1 e seguir a reta (docs/extras/D-verificacao-exata.md).
#   Para m = 2, Buch(S) = [] (Eliahou et al. 2023); para g <= 2 não há violação.
# ---------------------------------------------------------------------------
ConjuntoDeBuchweitzExato := function(gaps)
    local g, F, m, n0, Nl, card, ns, s, beta, c, nend;
    g := Length(gaps);
    if g <= 2 then return ConjuntoDeBuchweitz(gaps, 10); fi;
    F := Maximum(gaps);
    m := First([1..F + 1], x -> not x in gaps);
    if m = 2 then return []; fi;
    n0 := F - g + 1;
    Nl := Maximum(3, n0 + 1);
    card := CardinalidadesDasSomas(gaps, Nl);
    ns := Filtered([2..Nl], n -> card[n] > (2*n - 1) * (g - 1));
    s := F - 2*g + 1;
    beta := card[Nl] - (2*Nl - 1) * (g - 1);
    if beta >= 1 then
        if s >= 0 then
            Error("inclinação >= 0 com violação: contradiz Eliahou et al. (Teo. 3.3)");
        fi;
        c := beta - s * Nl;                 # beta(n) = s*n + c para n >= n0
        nend := QuoInt(c - 1, -s);          # maior n com s*n + c >= 1
        Append(ns, [Nl + 1 .. nend]);
    fi;
    return ns;
end;

# ---------------------------------------------------------------------------
# ViolaBuchweitz(S, N)  —  true se o semigrupo S viola a condição para algum
# n em [2..N]. Aceita o semigrupo ou a lista de lacunas.
# ---------------------------------------------------------------------------
ViolaBuchweitz := function(S, N)
    local gaps;
    if IsNumericalSemigroup(S) then gaps := Gaps(S); else gaps := S; fi;
    return ConjuntoDeBuchweitz(gaps, N) <> [];
end;

# ---------------------------------------------------------------------------
# VarreduraBuchweitz(g, N [, m])
#   Testa TODOS os semigrupos de gênero g (ou só os de multiplicidade m).
#   Retorna um registro com:
#     genero, N, multiplicidade (0 = todas), total (quantos foram testados),
#     falhamN2   (quantos violam com n = 2),
#     falhamAte  (quantos violam para algum n em [2..N]),
#     porN       (porN[n] = quantos violam com aquele n),
#     violadores (lista de rec(lacunas, multiplicidade, ns)), sem repetição.
#   Corrige: a saída original misturava [ ] e repetia o mesmo gapset uma vez
#   por n violado; a multiplicidade agora vem de Multiplicity(S).
# ---------------------------------------------------------------------------
VarreduraBuchweitz := function(arg)
    local g, N, m, sgps, res, S, gaps, ns, n;
    g := arg[1]; N := arg[2];
    if Length(arg) >= 3 then m := arg[3]; else m := 0; fi;
    sgps := NumericalSemigroupsWithGenus(g);
    if m > 0 then
        sgps := Filtered(sgps, S -> Multiplicity(S) = m);
    fi;
    res := rec(genero := g, N := N, multiplicidade := m,
               total := Length(sgps), falhamN2 := 0, falhamAte := 0,
               porN := List([1..N], n -> 0), violadores := []);
    for S in sgps do
        gaps := Gaps(S);
        ns := ConjuntoDeBuchweitz(gaps, N);
        if ns <> [] then
            res.falhamAte := res.falhamAte + 1;
            if 2 in ns then res.falhamN2 := res.falhamN2 + 1; fi;
            for n in ns do res.porN[n] := res.porN[n] + 1; od;
            Add(res.violadores, rec(lacunas := gaps,
                                    multiplicidade := Multiplicity(S),
                                    ns := ns));
        fi;
    od;
    return res;
end;

# ---------------------------------------------------------------------------
# mainCorrigida(g, N, m)  —  mesma interface da main original, mas:
#   - imprime cada semigrupo violador uma única vez, com os n que violam;
#   - m = 0 testa todas as multiplicidades.
# ---------------------------------------------------------------------------
mainCorrigida := function(g, N, m)
    local r, v;
    r := VarreduraBuchweitz(g, N, m);
    for v in r.violadores do
        Print(v.lacunas, "  m=", v.multiplicidade, "  n=", v.ns, "\n");
    od;
    Print("# genero ", g, ", N=", N, ", multiplicidade ",
          m, " (0=todas): ", r.falhamAte, " de ", r.total,
          " violam; com n=2: ", r.falhamN2, "\n");
    return r;
end;
