BUCHWEITZ_EXE := "/cygdrive/c/Users/usuario/Projetos/semigrupos-numericos-buchweitz/bin/buchweitz.exe";;
ConjuntoDeBuchweitzEmC([[1,3], Concatenation([1..12],[19,21,24,25])], 4);
tab := ArvoreBuchweitzEmC(17, 6);;
List(tab, r -> [r.genero, r.ng, r.falhamN2, r.falhamAte]);
# GAP x C em todos os semigrupos de genero 2..15, N = 6
dif := 0;; tot := 0;;
for g in [2..15] do
  gs := List(NumericalSemigroupsWithGenus(g), Gaps);;
  c := ConjuntoDeBuchweitzEmC(gs, 6);;
  for i in [1..Length(gs)] do
    tot := tot + 1;
    if c[i].card <> CardinalidadesDasSomas(gs[i], 6) then dif := dif + 1; fi;
  od;
  if Length(gs) <> tab[g+1].ng then Print("n_g diferente em g=", g, "\n"); fi;
od;
Print("semigrupos comparados: ", tot, "  divergencias GAP x C: ", dif, "\n");
