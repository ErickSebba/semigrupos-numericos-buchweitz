LoadPackage("numericalsgps");

somaDosElementos := function(gaps, n)
local combinacoes, somas, tamanho;
combinacoes := Tuples(gaps, n);;
somas := List(combinacoes, Sum);;
tamanho:= Length(Set(somas));;
return tamanho;
end;

buchweitz := function(gaps, n, g)
local i, tamanhosoma, SNBuchweitz;
SNBuchweitz := [];;
for i in [2..n] do
tamanhosoma := somaDosElementos(gaps, i);;
if tamanhosoma > (2*i-1)*(g-1) then
Add(SNBuchweitz, gaps);
fi;
od;
return SNBuchweitz;
end;

percorreTodasAsLacunas := function(g,n)
local ConjuntoGaps, j, resultado, S, vetSNBuchweitz, tamConGaps;
vetSNBuchweitz := [];;
S := NumericalSemigroupsWithGenus(g);;
ConjuntoGaps := List(S,Gaps);
tamConGaps := Length(ConjuntoGaps);
for j in [1..tamConGaps] do
resultado := buchweitz(ConjuntoGaps[j], n, g);
Add(vetSNBuchweitz, resultado);
od;
Print(Set(vetSNBuchweitz));
end;
