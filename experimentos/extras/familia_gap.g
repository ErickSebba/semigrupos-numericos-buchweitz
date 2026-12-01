# Família L_m = [1,m-1] U {2m-6,2m-5,2m-2,2m-1}: validade como gapset e #nL no GAP (independente do C)
Lm := m -> Concatenation([1..m-1], [2*m-6, 2*m-5, 2*m-2, 2*m-1]);;
ok := true;;
for m in [7..40] do
  S := NumericalSemigroupByGaps(Lm(m));
  if Genus(S) <> m + 3 or Multiplicity(S) <> m or FrobeniusNumber(S) <> 2*m-1 then ok := false; Print("problema em m=", m, "\n"); fi;
od;
Print("#L_m é gapset de gênero m+3, multiplicidade m, Frobenius 2m-1 (m=7..40): ", ok, "\n");
Print("#Buch(S_m) ∩ [2..12], m = 7..40:\n");
for m in [7..40] do Print(m, ":", ConjuntoDeBuchweitz(Lm(m), 12), " "); od; Print("\n");
Print("conferência #2L = 3m+6 e #3L = 5m+11 (m=16..40): ",
      ForAll([16..40], m -> CardinalidadesDasSomas(Lm(m), 3){[2,3]} = [3*m+6, 5*m+11]), "\n");
