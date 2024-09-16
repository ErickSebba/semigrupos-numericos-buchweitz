showk:= function (kj,g)
local i, j, ng, contagem;
contagem:= [];;
ng:=Length(kj);
for i in [1..g] do contagem[i]:= [0]; od;
for i in [1..ng] do
contagem[kj[i]]:= contagem[kj[i]] + [1];
od;
for i in [1..g] do
Print(i , contagem[i]);
Print("\n");
od;
end;
