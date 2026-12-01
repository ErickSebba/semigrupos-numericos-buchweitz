#############################################################################
##  ponte_c.g — usa o programa em C (bin/buchweitz.exe) a partir do GAP.
##
##  O GAP continua fazendo o que faz bem (criar semigrupos, lacunas, conferir
##  resultados); o C faz a parte pesada sem guardar os semigrupos na memória.
##
##  Antes de ler este arquivo, defina o caminho do executável, por exemplo:
##    BUCHWEITZ_EXE := "/cygdrive/c/Users/usuario/Projetos/semigrupos-numericos-buchweitz/bin/buchweitz.exe";
#############################################################################

if not IsBound(BUCHWEITZ_EXE) then BUCHWEITZ_EXE := ""; fi;

# Roda o executável com os argumentos dados, entrega 'entrada' (string) pela
# entrada padrão e devolve a saída como string.
_RodaBuchweitzExe := function(args, entrada)
    local saida, out, inp, codigo;
    if not IsExistingFile(BUCHWEITZ_EXE) then
        Error("defina BUCHWEITZ_EXE com o caminho de bin/buchweitz.exe");
    fi;
    saida := "";
    out := OutputTextString(saida, true);
    inp := InputTextString(entrada);
    codigo := Process(DirectoryCurrent(), BUCHWEITZ_EXE, inp, out, args);
    CloseStream(out);
    if codigo <> 0 then
        Error("buchweitz.exe terminou com código ", codigo, "\n", saida);
    fi;
    return saida;
end;

# ConjuntoDeBuchweitzEmC(listaDeGapsets, N)
#   Para cada conjunto de lacunas devolve rec(card := [#1L..#NL], ns := [...]).
#   Mesmo resultado de CardinalidadesDasSomas/ConjuntoDeBuchweitz (src/gap/buchweitz.g),
#   calculado em C.
ConjuntoDeBuchweitzEmC := function(gapsets, N)
    local entrada, saida, linhas, res, l, partes;
    entrada := JoinStringsWithSeparator(
        List(gapsets, L -> JoinStringsWithSeparator(List(L, String), " ")), "\n");
    Append(entrada, "\n");
    saida := Filtered(_RodaBuchweitzExe(["lacunas", String(N)], entrada), c -> c <> '\r');
    linhas := Filtered(SplitString(saida, "\n"), x -> x <> "");
    res := [];
    for l in linhas do
        # formato: "#1L #2L ... #NL | n1 n2 ..." (a parte depois de | pode ser vazia)
        partes := [ l{[1..Position(l, '|') - 1]}, l{[Position(l, '|') + 1..Length(l)]} ];
        Add(res, rec(card := List(Filtered(SplitString(partes[1], " "), x -> x <> ""), Int),
                     ns   := List(Filtered(SplitString(partes[2], " "), x -> x <> ""), Int)));
    od;
    return res;
end;

# ArvoreExataEmC(G [, threads])
#   Como ArvoreBuchweitzEmC, mas exata (todos os n >= 2; modo "exato" do C).
#   Devolve rec(genero, ng, falhamN2, falhamAte, maiorN, porN) por gênero.
ArvoreExataEmC := function(arg)
    local G, th, saida, tab, l, v;
    G := arg[1];
    if Length(arg) >= 2 then th := arg[2]; else th := 0; fi;
    saida := Filtered(_RodaBuchweitzExe(["exato", String(G), String(th)], ""), c -> c <> '\r');
    tab := [];
    for l in Filtered(SplitString(saida, "\n"), x -> x <> "" and x[1] <> '#') do
        v := List(Filtered(SplitString(l, " "), x -> x <> ""), Int);
        Add(tab, rec(genero := v[1], ng := v[2], falhamN2 := v[3], falhamAte := v[4],
                     maiorN := v[5], porN := Concatenation([0], v{[9..Length(v)]})));
    od;
    return tab;
end;

# ArvoreBuchweitzEmC(G, N [, threads])
#   Percorre em C todos os semigrupos até o gênero G e devolve uma lista de
#   registros, um por gênero:
#     rec(genero, ng, falhamN2, falhamAte, porN), com porN[n] para n = 2..N.
ArvoreBuchweitzEmC := function(arg)
    local G, N, th, saida, linhas, tab, l, v;
    G := arg[1]; N := arg[2];
    if Length(arg) >= 3 then th := arg[3]; else th := 0; fi;
    saida := Filtered(_RodaBuchweitzExe(["arvore", String(G), String(N), String(th)], ""),
                      c -> c <> '\r');
    linhas := Filtered(SplitString(saida, "\n"), x -> x <> "" and x[1] <> '#');
    tab := [];
    for l in linhas do
        v := List(Filtered(SplitString(l, " "), x -> x <> ""), Int);
        Add(tab, rec(genero := v[1], ng := v[2], falhamN2 := v[3], falhamAte := v[4],
                     porN := Concatenation([0], v{[5..Length(v)]})));   # porN[n], n >= 2
    od;
    return tab;
end;
