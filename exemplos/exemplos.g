#############################################################################
##  exemplos.g — demonstração guiada (aberta pelo rodar_exemplos.bat)
##
##  Mostra, passo a passo, o que o projeto calcula. A cada passo o GAP espera
##  a tecla Enter. No fim, o GAP fica aberto para novos comandos.
##
##  Para rodar sem pausas (testes): defina EXEMPLOS_SEM_PAUSA := true; antes.
#############################################################################

LoadPackage("numericalsgps", false);;
SizeScreen([4096, 45]);;   # sem quebras de linha artificiais do GAP
Read("src/gap/buchweitz.g");
Read("src/gap/saltos.g");
Read("src/gap/ponte_c.g");

Titulo := function(texto)
    Print("\n============================================================\n");
    Print(texto, "\n");
    Print("============================================================\n");
end;;

Pausa := function()
    if IsBound(EXEMPLOS_SEM_PAUSA) then return; fi;
    Print("\n   [Enter] para continuar...");
    ReadLine(InputTextUser());
end;;

Titulo("1. Um semigrupo numérico pequeno: S = <4, 5, 6>");
S := NumericalSemigroup(4, 5, 6);;
Print("Elementos de S até 12:   ", Filtered([0..12], x -> x in S), "\n");
Print("Lacunas L (fora de S):   ", Gaps(S), "\n");
Print("Gênero g = #L:           ", Genus(S), "\n");
Print("Multiplicidade m:        ", Multiplicity(S), "\n");
Print("Número de Frobenius F:   ", FrobeniusNumber(S), "\n");
Pausa();

Titulo("2. Somas de lacunas e a condição de Buchweitz em <4, 5, 6>");
L := Gaps(S);;
Print("2L = somas de 2 lacunas (com repetição): ", SomasDeNLacunas(L, 2), "\n");
Print("#2L = ", Length(SomasDeNLacunas(L, 2)),
      "   limite (2n-1)(g-1) = 3*3 = ", 3 * 3, "\n");
Print("Valores de n em [2..10] que violam: ", String(ConjuntoDeBuchweitz(L, 10)),
      "   (lista vazia = nenhuma violação até n = 10)\n");
Pausa();

Titulo("3. O exemplo de Buchweitz (gênero 16), dos slides do seminário");
L := Concatenation([1..12], [19, 21, 24, 25]);;
Print("Lacunas: ", L, "\n");
Print("#nL para n = 1, 2, 3: ", CardinalidadesDasSomas(L, 3), "\n");
Print("Em n = 2: #2L = 46 > 45 = 3*(16-1)  ->  viola a condição.\n");
Print("Valores de n que violam (até 10): ", ConjuntoDeBuchweitz(L, 10), "\n");
Print("Logo, esse semigrupo NÃO é de Weierstrass.\n");
Pausa();

Titulo("4. Todos os semigrupos de gênero 16 (a varredura que estourava a memória)");
t := Runtime();;
r := VarreduraBuchweitz(16, 10);;
Print("Semigrupos de gênero 16 testados: ", r.total, "\n");
Print("Violam a condição (algum n <= 10): ", r.falhamAte, "\n");
for v in r.violadores do
    Print("   multiplicidade ", v.multiplicidade, ", n violados ", String(v.ns),
          ", lacunas:\n      ", String(v.lacunas), "\n");
od;
Print("Tempo: ", Runtime() - t, " ms   (o código original levava minutos ou horas)\n");
Pausa();

Titulo("5. Um semigrupo que passa em n = 2 e falha em n = 3 (gênero 19)");
L := Concatenation([1..15], [26, 27, 30, 31]);;
Print("S = ", MinimalGenerators(NumericalSemigroupByGaps(L)), "\n");
Print("#2L = ", CardinalidadesDasSomas(L, 2)[2], "  <=  54 = 3*18   (passa)\n");
Print("#3L = ", CardinalidadesDasSomas(L, 3)[3], "  >   90 = 5*18   (falha)\n");
Print("Por isso não basta testar só n = 2.\n");
Pausa();

Titulo("6. Gêneros maiores com o programa em C (se estiver disponível)");
exe := Filename(DirectoryCurrent(), "bin/buchweitz.exe");;
if exe <> fail and IsExistingFile(exe) then
    BUCHWEITZ_EXE := exe;;
    tab := ArvoreBuchweitzEmC(25, 5);;
    Print("  g    semigrupos   violam em n = 2   violam em algum n <= 5\n");
    for x in tab{[17..26]} do
        Print(String(x.genero, 3), String(x.ng, 13), String(x.falhamN2, 18),
              String(x.falhamAte, 25), "\n");
    od;
    Print("A coluna 'semigrupos' confere com a OEIS A007323, e a coluna 'n = 2'\n");
    Print("confere com a tabela de Komeda (1998), citada por Kaplan e Ye (2013).\n");
else
    Print("bin/buchweitz.exe não encontrado (veja docs/como-rodar.md, passo 4).\n");
    Print("Os resultados até o gênero 44 estão em docs/resultados.md.\n");
fi;
Pausa();

Titulo("Fim da demonstração. Experimente você mesmo, por exemplo:");
Print("   S := NumericalSemigroup(5, 7, 9);;\n");
Print("   Gaps(S);\n");
Print("   ConjuntoDeBuchweitz(Gaps(S), 10);\n");
Print("   VarreduraBuchweitz(17, 10).falhamAte;\n");
Print("Para sair, digite   quit;   e Enter.\n\n");
