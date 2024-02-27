LoadPackage("numericalsgps");

kjump:= function (n,ng) #cria uma funcao e define seus parametros de entrada
local i, j, L, G, k, klist; #cria todas as variaveis globais que vao ser utilizadas no codigo
klist := [];; #define klits como uma lista(vetor)
L:= NumericalSemigroupsWithGenus(n);; #cria todos os SGPS de genus n
G:=List(L,Gaps); #cria todos os Gaps dos SGPS de L
for i in [1..ng] do # cria uma estrutura de repeticao para mudar a linha da matriz G
k:= G[i][2] - G[i][1]; #define k como a subitracao do primeiro termo pelo segundo
for j in [1..n-2] do # cria uma estrutura de repeticao para mudar a coluna da matriz G
if k <= G[i][j+2] - G[i][j+1] then #if para ver se a proxima soma e maior
k:= G[i][j+2] - G[i][j+1]; #se for maior k tem esse valor
fi; #fim do if
od; #fim do segundo for do
Add(klist, k); #adiciona k a lista klist
od; #fim do primeiro for do
return klist; #da um retorno para a funcao
end; #fim da funcao
kjump(5,12);
