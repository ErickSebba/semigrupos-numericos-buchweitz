#############################################################################
##  saltos.g — maior salto entre lacunas consecutivas (versão corrigida, 2026)
##
##  Código original: Erick G. B. Sebba e Téo Mattos P. da Silva (IC UFMT,
##  orientação: Prof. Gilberto Brito de Almeida Filho), ver original/anotacoes/01-05.
##  Contexto: Almeida Filho & Bernardini, "On pure k-sparse gapsets" (2022).
##
##  Requer: LoadPackage("numericalsgps");
#############################################################################

# MaiorSalto(gaps): maior diferença entre lacunas consecutivas.
# Correção: o original acessava G[i][2] e quebrava no gênero 1; aqui, com menos
# de duas lacunas não existe salto e o valor é 0.
MaiorSalto := function(gaps)
    if Length(gaps) < 2 then return 0; fi;
    return Maximum(List([1..Length(gaps) - 1], j -> gaps[j + 1] - gaps[j]));
end;

# kjumpCorrigida(g): mesma saída da kjump(g) original (lista com o maior salto
# de cada semigrupo de gênero g, na ordem de NumericalSemigroupsWithGenus).
kjumpCorrigida := function(g)
    return List(NumericalSemigroupsWithGenus(g), S -> MaiorSalto(Gaps(S)));
end;

# showkCorrigida(kj, g): imprime no mesmo formato da showk original
# ("k[ quantidade ]") e também DEVOLVE a contagem, para poder ser testada.
showkCorrigida := function(kj, g)
    local contagem, k;
    contagem := List([1..Maximum(g, 1)], k -> 0);
    for k in kj do
        if k >= 1 then contagem[k] := contagem[k] + 1; fi;
    od;
    for k in [1..Length(contagem)] do
        Print(k, [ contagem[k] ], "\n");
    od;
    return contagem;
end;

# ksgpsCorrigida(g): semigrupos de gênero g com 3k = 2g (k = maior salto).
# Correção: o original usava a variável n, que não existia (o parâmetro é g).
# Devolve a lista de lacunas desses semigrupos (o original só imprimia).
ksgpsCorrigida := function(g)
    return Filtered(List(NumericalSemigroupsWithGenus(g), Gaps),
                    L -> 3 * MaiorSalto(L) = 2 * g);
end;
