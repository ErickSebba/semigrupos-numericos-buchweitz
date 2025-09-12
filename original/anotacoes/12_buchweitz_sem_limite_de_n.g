LoadPackage("numericalsgps");

somaDosElementos := function(gaps, n)
local combinacoes, somas, tamanho;
combinacoes := Tuples(gaps, n);;
somas := List(combinacoes, Sum);;
tamanho:= Length(Set(somas));;
return tamanho;
end;

buchweitz := function(gaps,g)
local i, tamanhosoma, SNBuchweitz;
i := 2;
SNBuchweitz := [];;
while true do
tamanhosoma := somaDosElementos(gaps, i);;
if tamanhosoma > (2*i - 1)*(g - 1) then
Add(SNBuchweitz, gaps);;
fi;
i := i + 1;
od;

return SNBuchweitz;
end;

percorreTodasAsLacunas := function(g)
local ConjuntoGaps, j, resultado, S, vetSNBuchweitz, tamConGaps;
vetSNBuchweitz := [];;
S := NumericalSemigroupsWithGenus(g);;
ConjuntoGaps := List(S,Gaps);
tamConGaps := Length(ConjuntoGaps);
for j in [1..tamConGaps] do
resultado := buchweitz(ConjuntoGaps[j], g);
Add(vetSNBuchweitz, resultado);
od;

Print(Set(vetSNBuchweitz));
end;
