LoadPackage("numericalsgps");
ksgps:= function (g)
local i, j, p, ng, L, G, k, klist, kgroup;
klist := [];;
kgroup:= [];;
L:= NumericalSemigroupsWithGenus(n);;
ng:=Length(L);
G:=List(L,Gaps);
for i in [1..ng] do
k:= G[i][2] - G[i][1];
for j in [1..n-2] do
if k <= G[i][j+2] - G[i][j+1] then
k:= G[i][j+2] - G[i][j+1];
fi;
od;
Add(klist, k);
od;
for p in [1..ng] do
if 3 * klist[p] = 2 * g then
Print(G[p] , p);
fi;
od;
end;
ksgps(6);
