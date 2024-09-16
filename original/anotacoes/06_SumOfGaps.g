# Carregar a biblioteca NumericalSemigroups
LoadPackage("numericalsgps");

# Definir o semigrupo numérico S = <2, 5>
S := NumericalSemigroup(2, 5);

# Obter o conjunto de lacunas do semigrupo
gaps := GapsOfNumericalSemigroup(S);

# Função para encontrar todas as possíveis somas de dois elementos do conjunto de lacunas
SumOfGaps := function(gaps)

   local sums, i, j;
   sums := [];
   [1,3,5,7]
   # Calcular todas as somas de dois elementos do conjunto de lacunas
   for i in [1..Length(gaps)] do

      for j in [i..Length(gaps)] do
          AddSet(sums, gaps[i] + gaps[j]);

      od;
   od;

   # Retornar o conjunto de somas
   return Set(sums);
end;

# Calcular e exibir o conjunto de todas as somas de dois elementos do conjunto de lacunas
sums := SumOfGaps(gaps);
Print("Conjunto de todas as somas de dois elementos do conjunto de lacunas do semigrupo S=<2,5>: ", sums, "\n");
