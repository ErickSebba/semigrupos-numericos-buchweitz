kjump:= function (g)
local i, j, ng, L, G, k, klist;
klist := [];;
L:= NumericalSemigroupsWithGenus(g);;
ng:=Length(L);
G:=List(L,Gaps);
for i in [1..ng] do
k:= G[i][2] - G[i][1];
for j in [1..g-2] do
if k <= G[i][j+2] - G[i][j+1] then
k:= G[i][j+2] - G[i][j+1];
fi;
od;
Add(klist, k);
od;
return klist;
end;
