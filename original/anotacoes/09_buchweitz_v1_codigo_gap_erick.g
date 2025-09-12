LoadPackage("numericalsgps");
somaDosElementos := function(vetor, n)
local combinacoes, somas, tamanho;
combinações := Tuples(vetor, n);
somas := List(combinacoes, Sum);
Set(somas);
tamanho:= Length(somas);
return tamanho;
end;
S := NumericalSemigroup(2, 5);
gaps := GapsOfNumericalSemigroup(S);

buchweitz := function(gaps,n,g)
local i, tamanhosoma;
for i in [2..n] do
tamanhosoma := somaDosElementos(gaps, i);;
if tamanhosoma < [(2*i-1)*(g-1)] then
return i;
fi;
od;
return 0;
end;
L := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 19, 21, 24, 25];
buchweitz(L,3,16);
