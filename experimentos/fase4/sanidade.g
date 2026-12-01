CardinalidadesDasSomas([1,3], 3);
SomasDeNLacunas([1,3], 2);
L := Concatenation([1..12], [19,21,24,25]);;
CardinalidadesDasSomas(L, 2);
ConjuntoDeBuchweitz(L, 6);
t := Runtime();; r := VarreduraBuchweitz(16, 5);; Print("tempo ms: ", Runtime()-t, "\n");
[r.total, r.falhamN2, r.falhamAte, r.porN];
List(r.violadores, v -> [v.lacunas, v.multiplicidade, v.ns]);
