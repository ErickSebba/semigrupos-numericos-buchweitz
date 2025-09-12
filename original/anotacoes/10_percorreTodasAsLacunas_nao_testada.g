percorreTodasAsLacunas := function(g);
local ConjuntoGaps, j, vetorTodosOsNs, resultado;
vetorTodosOsNs := [];
S := NumericalSemigroupsWithGenus(g);;
ConjuntoGaps := List(S,Gaps);
tamConGaps := Length(ConjuntoGaps);
for j in [1..tamConGaps] do
resultado := buchweitz(ConjuntoGaps, j, g);
if resultado <> 0 then
Add(vetorTodosOsNs, resultado);
fi;
od;
end;
