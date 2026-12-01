# Verificação independente: lacunas válidas (NumericalSgps) + #nL pela função ORIGINAL (Tuples)
somaDosElementos := function(gaps, n)
local combinacoes, somas, tamanho;
combinacoes := Tuples(gaps, n);;
somas := List(combinacoes, Sum);;
tamanho:= Length(Set(somas));;
return tamanho;
end;
casos := [ Concatenation([1..15], [26,27,30,31]),
           Concatenation([1..16], [28,29,32,33]),
           Concatenation([1..17], [30,31,34,35]) ];;
for L in casos do
  S := NumericalSemigroupByGaps(L);;
  g := Genus(S);;
  Print("g=", g, " m=", Multiplicity(S), " geradores=", MinimalGenerators(S), "\n");
  for n in [2,3] do
    Print("   n=", n, "  #nL=", somaDosElementos(L, n), "  limite (2n-1)(g-1)=", (2*n-1)*(g-1), "\n");
  od;
od;
