# Carregar a biblioteca NumericalSemigroups
LoadPackage("numericalsgps");

# Definir o semigrupo numérico S = <2, 5>
S := NumericalSemigroup(2, 5);

# Obter o conjunto de lacunas do semigrupo
gaps := GapsOfNumericalSemigroup(S);

# Função para encontrar todas as possíveis somas de n elementos do conjunto de lacunas
SumsOfNGaps := function(gaps, n)

   local sums, combinations, sum, i;
   sums := [];

   # Gerar todas as combinações de n elementos do conjunto de lacunas
   combinations := Combinations(gaps, n);

   # Calcular todas as somas de cada combinação
   for sum in combinations do

      AddSet(sums, Sum(sum));
   od;

   # Retornar o conjunto de somas
   return Set(sums);
end;

# Variar n de 1 a 4 e exibir o conjunto de todas as somas de n elementos
for n in [1..30] do

   sums := SumsOfNGaps(gaps, n);
   Print("Conjunto de todas as somas de ", n, " elementos do conjunto de lacunas do semigrupo S=<2,5>: ", sums, "\n");
   Print("Número de elementos no conjunto das somas: ", Size(sums), "\n");
od;
