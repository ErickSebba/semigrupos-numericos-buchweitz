LoadPackage("numericalsgps");

RemoverDuplicados := function(vet)

local i, resultado, vistos;

resultado := [];;

vistos := rec();    # cria uma entidade vazia chamada vistos

for i in vet do

if not IsBound(vistos.(String(i))) then # IsBound compara strings

Add(resultado, i);

vistos.(String(i)) := true; # Marca como visto

fi;

od;

return resultado;

end;

somaDosElementos := function(gaps, n)
local combinacoes, somas, tamanho;
combinacoes := Tuples(gaps, n);
somas := List(combinacoes, Sum);
somas := Set(somas);
tamanho:= Length(somas);
return tamanho;
end;

buchweitz := function(gaps,n,g)
local i, tamanhosoma, todosOsNs, SNBuchweitz;
todosOsNs := [];;
SNBuchweitz := [];;
for i in [2..n] do
tamanhosoma := somaDosElementos(gaps, i);;
if tamanhosoma > (2*i-1)*(g-1) then
Add(todosOsNs, i);
Add(SNBuchweitz, gaps);
fi;
od;
return SNBuchweitz;
end;

percorreTodasAsLacunas := function(g,n)
local ConjuntoGaps, j, vetorTodosOsNs, resultado, S, vetSNBuchweitz, tamConGaps;
vetorTodosOsNs := [];;
vetSNBuchweitz := [];;
S := NumericalSemigroupsWithGenus(g);;
ConjuntoGaps := List(S,Gaps);
tamConGaps := Length(ConjuntoGaps);
for j in [1..tamConGaps] do
resultado := buchweitz(ConjuntoGaps[j], n, g);
Add(vetSNBuchweitz, resultado);
od;
RemoverDuplicados(vetSNBuchweitz);
Print(vetSNBuchweitz);
end;
