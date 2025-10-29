funcAuxiliar := function(SN, cardinalidade)

         if SN[2] = cardinalidade then
                  return SN;

         else
                  return fail; #fail é equivalente a NULL nesse caso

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

somaDosElementos := function(gaps, n)
         local multiplicidade, somas, tamanho;

         multiplicidade := Tuples(gaps, n);;
         somas := List(multiplicidade, Sum);;
         tamanho:= Length(Set(somas));;
         return tamanho;
         end;
buchweitz := function(gaps, n, g)
         local i, tamanhosoma, SNBuchweitz;
         i := 2;
         SNBuchweitz := [];;
         for i in [2..n] do

                  tamanhosoma := somaDosElementos(gaps, i);;
                  if tamanhosoma > (2*i-1)*(g-1) then

                           Add(SNBuchweitz, gaps);
                  fi;
         od;
         return SNBuchweitz;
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
