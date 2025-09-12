LoadPackage("numericalsgps");

RemoverDuplicados := function(vet)
  local i, resultado, vistos;
  resultado := [];;
  vistos := rec();
  for i in vet do
    if not IsBound(vistos.(String(i))) then
      Add(resultado, i);
      vistos.(String(i)) := true;
    fi;
  od;
  return resultado;
end;

somaDosElementos := function(gaps, n)
  local combinacoes, somas, tamanho;
  combinacoes := Tuples(gaps, n);;
  somas := List(combinacoes, Sum);;
  tamanho := Length(Set(somas));;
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
  local ConjuntoGaps, j, vetorTodosOsNs, resultado, S, vetSNBuchweitz, tamConGaps;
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

funcAuxiliar := function(SN, cardinalidade)
  if SN[2] = cardinalidade then
    return SN;
  else
    return fail;
  fi;
end;

filtroDaMultiplicidade := function(S, multiplicidade)
  local i, resultado, vetResultado, tamS;
  vetResultado := [];;
  tamS := Length(S);
  for i in [1..tamS] do
    resultado := funcAuxiliar(S[i], multiplicidade);
    if resultado <> fail then
      Add(vetResultado, resultado);;
    fi;
  od;
  return vetResultado;
end;

main := function(g,n,multiplicidade)
  local ConjuntoGaps, j, resultado, S, vetSNBuchweitz, tamConGaps, SNfiltrados;
  vetSNBuchweitz := [];;
  SNfiltrados := [];;
  S := NumericalSemigroupsWithGenus(g);;
  SNfiltrados := filtroDaMultiplicidade(S, multiplicidade);;
  ConjuntoGaps := List(SNfiltrados,Gaps);
  tamConGaps := Length(ConjuntoGaps);
  for j in [1..tamConGaps] do
    resultado := buchweitz(ConjuntoGaps[j], n, g);
    Add(vetSNBuchweitz, resultado);
  od;
  Print(Set(vetSNBuchweitz));
end;

