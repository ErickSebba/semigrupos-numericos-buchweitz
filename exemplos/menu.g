#############################################################################
##  menu.g — menu interativo (aberto pelo menu.bat)
##
##  Permite testar as funções do projeto escolhendo opções e digitando os
##  valores, sem precisar conhecer a linguagem do GAP. Cada resultado pode ser
##  gravado num arquivo de log (a opção 8 escolhe a pasta; padrão: logs/menu).
##  Para testes automáticos: defina MENU_SEM_PAUSA := true; antes de ler.
#############################################################################

LoadPackage("numericalsgps", false);;
SizeScreen([4096, 45]);;   # sem quebras de linha artificiais do GAP
Read("src/gap/buchweitz.g");
Read("src/gap/saltos.g");
Read("src/gap/ponte_c.g");

MENU := rec(pasta := "logs/menu", salvar := true, contador := 0, buffer := "",
            inicio := "sessao");
if IsBound(GAPInfo.SystemEnvironment.MENU_INICIO) then
    MENU.inicio := GAPInfo.SystemEnvironment.MENU_INICIO;
fi;
if IsExistingFile("bin/buchweitz.exe") then
    BUCHWEITZ_EXE := Filename(DirectoryCurrent(), "bin/buchweitz.exe");
fi;

# ---------- saída: imprime na tela e guarda no texto do log ------------------
MENU.P := function(arg)
    local s;
    s := Concatenation(List(arg, function(x)
             if IsString(x) and x <> [] then return x; fi;   # [] (lista vazia) sai como "[ ]"
             return String(x); end));
    Print(s);
    Append(MENU.buffer, s);
end;

# ---------- entrada -----------------------------------------------------------
MENU.Ler := function(pergunta, padrao)
    local s;
    Print(pergunta);
    if padrao <> "" then Print(" [", padrao, "]"); fi;
    Print(": ");
    s := ReadLine(InputTextUser());
    if s = fail then return padrao; fi;
    s := Filtered(s, c -> not c in "\r\n");
    NormalizeWhitespace(s);
    if s = "" then return padrao; fi;
    return s;
end;

# "4 5 6" ou "4,5,6" -> [4,5,6]; fail se não forem todos inteiros
MENU.Numeros := function(s)
    local partes, v;
    partes := Filtered(SplitString(s, " ,;"), x -> x <> "");
    v := List(partes, Int);
    if partes = [] or fail in v then return fail; fi;
    return v;
end;

MENU.Inteiro := function(pergunta, padrao, minimo, maximo)
    local v;
    repeat
        v := MENU.Numeros(MENU.Ler(pergunta, String(padrao)));
        if v = fail or Length(v) <> 1 or v[1] < minimo or v[1] > maximo then
            Print("   valor inválido: digite um inteiro entre ", minimo, " e ", maximo, ".\n");
            v := fail;
        fi;
    until v <> fail;
    return v[1];
end;

# L é conjunto de lacunas de um semigrupo se, para toda lacuna l e 1 <= x < l,
# x ou l - x também é lacuna (definição de gapset).
MENU.EhGapset := v -> ForAll(v, x -> x >= 1) and
                      ForAll(v, l -> ForAll([1..l - 1], x -> x in v or l - x in v));

# Lê um semigrupo: geradores (ex.: 4 5 6) ou lacunas com prefixo l (ex.: l 1 2 3 7)
MENU.LerSemigrupo := function()
    local s, v, S;
    Print("   Digite os GERADORES (ex.: 4 5 6) ou as LACUNAS começando com l (ex.: l 1 2 3 7)\n");
    repeat
        s := MENU.Ler("   semigrupo", "4 5 6");
        S := fail;
        if s[1] in "lL" then
            v := MENU.Numeros(s{[2..Length(s)]});
            if v <> fail and MENU.EhGapset(Set(v)) then S := NumericalSemigroupByGaps(Set(v)); fi;
        else
            v := MENU.Numeros(s);
            if v <> fail and ForAll(v, x -> x >= 1) and Gcd(v) = 1 then S := NumericalSemigroup(v); fi;
        fi;
        if S = fail then
            Print("   não reconheci um semigrupo numérico: os geradores precisam ter mdc 1,\n",
                  "   e as lacunas precisam ser o complementar de um semigrupo.\n");
        fi;
    until S <> fail;
    return S;
end;

# ---------- gravação ----------------------------------------------------------
MENU.Gravar := function(nome)
    local arq;
    if not MENU.salvar then return; fi;
    MENU.contador := MENU.contador + 1;
    Exec(Concatenation("mkdir -p '", MENU.pasta, "'"));
    arq := Concatenation(MENU.pasta, "/", MENU.inicio, "_", String(MENU.contador), "_", nome, ".txt");
    PrintTo(arq, "# Menu do projeto semigrupos-numericos-buchweitz\n",
                 "# GAP ", GAPInfo.Version, ", NumericalSgps ",
                 GAPInfo.PackagesLoaded.numericalsgps[2], "\n",
                 "# sessão iniciada em ", MENU.inicio, "\n", MENU.buffer);
    Print("\n   (resultado gravado em ", arq, ")\n");
end;

MENU.Cabecalho := function(titulo)
    MENU.buffer := "";
    MENU.P("\n=== ", titulo, " ===\n");
end;

MENU.Tempo := function(t0)
    MENU.P("tempo: ", QuoInt(NanosecondsSinceEpoch() - t0, 1000000), " ms\n");
end;

# ---------- opções ------------------------------------------------------------
MENU.Op1 := function()
    local S, L, F, t0;
    MENU.Cabecalho("1. Ver um semigrupo");
    S := MENU.LerSemigrupo();
    t0 := NanosecondsSinceEpoch();
    L := Gaps(S); F := FrobeniusNumber(S);
    MENU.P("geradores mínimos:       ", Concatenation([], MinimalGenerators(S)), "\n");
    MENU.P("elementos até ", F + 1, ":      ", Filtered([0..F + 1], x -> x in S), " ...\n");
    MENU.P("lacunas L:               ", L, "\n");
    MENU.P("gênero g = #L:           ", Length(L), "\n");
    MENU.P("multiplicidade m:        ", Multiplicity(S), "\n");
    MENU.P("número de Frobenius F:   ", F, "\n");
    MENU.P("condutor c = F + 1:      ", Conductor(S), "\n");
    MENU.P("maior salto entre lacunas consecutivas: ", MaiorSalto(L), "\n");
    MENU.Tempo(t0);
    MENU.Gravar("semigrupo");
end;

MENU.Op2 := function()
    local S, L, g, N, card, n, ns, sit, t0;
    MENU.Cabecalho("2. Testar a condição de Buchweitz em um semigrupo");
    S := MENU.LerSemigrupo();
    N := MENU.Inteiro("   mostrar a tabela até n =", 6, 2, 30);
    t0 := NanosecondsSinceEpoch();
    L := Gaps(S); g := Length(L);
    MENU.P("lacunas: ", L, "   (gênero ", g, ")\n");
    MENU.P("condição: #nL <= (2n-1)(g-1) para todo n >= 2\n\n");
    MENU.P("   n     #nL   limite   situação\n");
    card := CardinalidadesDasSomas(L, N);
    for n in [2..N] do
        if g >= 2 and card[n] > (2*n - 1)*(g - 1) then sit := "VIOLA"; else sit := "ok"; fi;
        MENU.P(String(n, 4), String(card[n], 8), String((2*n - 1)*(g - 1), 9), "   ", sit, "\n");
    od;
    ns := ConjuntoDeBuchweitzExato(L);
    MENU.P("\nverificação EXATA (todos os n >= 2): ");
    if ns = [] then
        MENU.P("nenhuma violação; S satisfaz a condição de Buchweitz\n",
               "(isso NÃO prova que S é de Weierstrass: a condição é só necessária).\n");
    else
        MENU.P("viola em n = ", ns, ". Logo S NÃO é semigrupo de Weierstrass.\n");
    fi;
    MENU.Tempo(t0);
    MENU.Gravar("buchweitz_semigrupo");
end;

MENU.Op3 := function()
    local g, m, sgps, viol, S, L, ns, t0, k, linha;
    MENU.Cabecalho("3. Testar todos os semigrupos de um gênero");
    Print("   (no GAP, até o gênero 22 leva segundos; para gêneros maiores, use a opção 4)\n");
    g := MENU.Inteiro("   gênero g", 16, 1, 26);
    m := MENU.Inteiro("   multiplicidade (0 = todas)", 0, 0, g + 1);
    t0 := NanosecondsSinceEpoch();
    sgps := NumericalSemigroupsWithGenus(g);
    if m > 0 then sgps := Filtered(sgps, S -> Multiplicity(S) = m); fi;
    viol := [];
    for S in sgps do
        L := Gaps(S); ns := ConjuntoDeBuchweitzExato(L);
        if ns <> [] then Add(viol, [L, Multiplicity(S), ns]); fi;
    od;
    if m = 0 then MENU.P("gênero ", g, ", todas as multiplicidades\n");
    else MENU.P("gênero ", g, ", multiplicidade ", m, "\n"); fi;
    MENU.P("semigrupos testados: ", Length(sgps), "\n");
    MENU.P("violam a condição (verificação exata, todos os n): ", Length(viol), "\n");
    for k in [1..Length(viol)] do
        linha := Concatenation("   m = ", String(viol[k][2]), ", n violados ", String(viol[k][3]),
                               ", lacunas ", String(viol[k][1]), "\n");
        if k <= 20 then Print(linha); fi;
        Append(MENU.buffer, linha);
    od;
    if Length(viol) > 20 then Print("   ... e outros ", Length(viol) - 20, " (todos no arquivo de log)\n"); fi;
    MENU.Tempo(t0);
    MENU.Gravar(Concatenation("genero", String(g)));
end;

MENU.Op4 := function()
    local G, tab, x, t0;
    MENU.Cabecalho("4. Contar os violadores por gênero (programa em C, verificação exata)");
    if not IsBound(BUCHWEITZ_EXE) or not IsExistingFile(BUCHWEITZ_EXE) then
        MENU.P("bin/buchweitz.exe não encontrado (veja docs/como-rodar.md, passo 4).\n");
        return;
    fi;
    Print("   tempo aproximado (16 threads): g = 30 -> 15 s; 34 -> 1 min; 36 -> 2 min; 40 -> 15 min\n");
    G := MENU.Inteiro("   até o gênero G", 30, 1, 40);
    t0 := NanosecondsSinceEpoch();
    tab := ArvoreExataEmC(G);
    MENU.P("   g        semigrupos   violam em n = 2   violam (algum n)   maior n\n");
    for x in tab do
        MENU.P(String(x.genero, 4), String(x.ng, 18), String(x.falhamN2, 18),
               String(x.falhamAte, 19), String(x.maiorN, 10), "\n");
    od;
    MENU.P("(n_g confere com a OEIS A007323; 'n = 2' confere com Komeda (1998) para g = 16..25)\n");
    MENU.Tempo(t0);
    MENU.Gravar(Concatenation("ate_genero", String(G)));
end;

MENU.Op5 := function()
    local g, kj, c, k, t0;
    MENU.Cabecalho("5. Maior salto entre lacunas (trabalho com o Téo)");
    Print("   conta quantos semigrupos de gênero g têm cada maior salto k\n",
          "   (= #G_k(g), Tabela 3 de Almeida Filho e Bernardini, 2022)\n");
    g := MENU.Inteiro("   gênero g", 10, 1, 24);
    t0 := NanosecondsSinceEpoch();
    kj := kjumpCorrigida(g);
    c := List([1..Maximum(kj)], k -> Number(kj, x -> x = k));
    MENU.P("gênero ", g, "\n   k   quantidade\n");
    for k in [1..Length(c)] do MENU.P(String(k, 4), String(c[k], 12), "\n"); od;
    MENU.P("total: ", Sum(c), " semigrupos\n");
    MENU.Tempo(t0);
    MENU.Gravar(Concatenation("maior_salto_g", String(g)));
end;

MENU.Op6 := function()
    local m, L, g, card, t0;
    MENU.Cabecalho("6. A família que viola só em n = 3 (extra C)");
    Print("   L_m = [1, m-1] U {2m-6, 2m-5, 2m-2, 2m-1}; demonstração em docs/extras/C-familia-so-n3.md\n");
    m := MENU.Inteiro("   m", 16, 7, 80);
    t0 := NanosecondsSinceEpoch();
    L := Concatenation([1..m - 1], [2*m - 6, 2*m - 5, 2*m - 2, 2*m - 1]);
    g := Length(L); card := CardinalidadesDasSomas(L, 3);
    MENU.P("m = ", m, ", geradores mínimos: ", Concatenation([], MinimalGenerators(NumericalSemigroupByGaps(L))),
           "   (gênero ", g, ")\n");
    MENU.P("#2L = ", card[2], "   limite 3(g-1) = ", 3*(g - 1), "\n");
    MENU.P("#3L = ", card[3], "   limite 5(g-1) = ", 5*(g - 1), "\n");
    MENU.P("conjunto de Buchweitz (exato): ", ConjuntoDeBuchweitzExato(L), "\n");
    if m >= 16 then MENU.P("previsto pela demonstração: [ 3 ]\n");
    else MENU.P("previsto pela demonstração: [ ] (nenhuma violação)\n"); fi;
    MENU.Tempo(t0);
    MENU.Gravar(Concatenation("familia_m", String(m)));
end;

MENU.Op7 := function()
    local g, n, m, t0, r, v;
    MENU.Cabecalho("7. Comparar com o código original da IC (main com Tuples)");
    Print("   ATENÇÃO: o original fica lento rápido. g = 16 e n = 5 levam cerca de 10 min;\n",
          "   n = 6 leva horas, e n >= 7 estoura a memória. Para testar, use n <= 4.\n");
    g := MENU.Inteiro("   gênero g", 16, 2, 20);
    n := MENU.Inteiro("   n máximo", 3, 2, 5);
    m := MENU.Inteiro("   multiplicidade", 13, 2, g + 1);
    if not IsBoundGlobal("main") then Read("original/anotacoes/14_main_multiplicidade_nao_testada.g"); fi;
    MENU.P("-- código original: main(", g, ",", n, ",", m, ")\n");
    t0 := NanosecondsSinceEpoch();
    ValueGlobal("main")(g, n, m); Print("\n");
    MENU.P("(saída do original acima, no formato da época: [ [ ], [lacunas], ... ])\n");
    MENU.P("tempo do original: ", QuoInt(NanosecondsSinceEpoch() - t0, 1000000), " ms\n");
    MENU.P("-- versão nova: VarreduraBuchweitz(", g, ",", n, ",", m, ")\n");
    t0 := NanosecondsSinceEpoch();
    r := VarreduraBuchweitz(g, n, m);
    MENU.P(r.falhamAte, " de ", r.total, " semigrupos violam:\n");
    for v in r.violadores do MENU.P("   lacunas ", v.lacunas, "  n = ", v.ns, "\n"); od;
    MENU.P("tempo da versão nova: ", QuoInt(NanosecondsSinceEpoch() - t0, 1000000), " ms\n");
    MENU.Gravar(Concatenation("original_x_nova_", String(g), "_", String(n), "_", String(m)));
end;

MENU.Op8 := function()
    local s;
    Print("\n   Pasta atual dos logs: ", MENU.pasta, "\n");
    if MENU.salvar then Print("   gravação LIGADA\n"); else Print("   gravação DESLIGADA\n"); fi;
    s := MENU.Ler("   nova pasta (Enter mantém; 'nao' desliga a gravação)", "");
    if s = "" then return; fi;
    if LowercaseString(s) in ["nao", "não", "n"] then
        MENU.salvar := false; Print("   gravação desligada.\n"); return;
    fi;
    MENU.pasta := s; MENU.salvar := true;
    Print("   os próximos resultados vão para ", MENU.pasta, "\n");
end;

# ---------- laço principal ----------------------------------------------------
MENU.Laco := function()
    local op;
    while true do
        Print("\n================ Condição de Buchweitz: menu ================\n",
              "  1  Ver um semigrupo (lacunas, gênero, multiplicidade, Frobenius)\n",
              "  2  Testar a condição de Buchweitz em um semigrupo\n",
              "  3  Testar todos os semigrupos de um gênero (GAP)\n",
              "  4  Contar violadores por gênero até G (programa em C)\n",
              "  5  Maior salto entre lacunas (trabalho com o Téo)\n",
              "  6  Família que viola só em n = 3 (extra C)\n",
              "  7  Comparar com o código original da IC\n",
              "  8  Escolher a pasta dos logs (atual: ", MENU.pasta, ")\n",
              "  0  Sair\n");
        op := MENU.Inteiro("escolha", 0, 0, 8);
        if op = 0 then Print("até logo!\n"); return; fi;
        if   op = 1 then MENU.Op1();
        elif op = 2 then MENU.Op2();
        elif op = 3 then MENU.Op3();
        elif op = 4 then MENU.Op4();
        elif op = 5 then MENU.Op5();
        elif op = 6 then MENU.Op6();
        elif op = 7 then MENU.Op7();
        elif op = 8 then MENU.Op8();
        fi;
        if not IsBound(MENU_SEM_PAUSA) then MENU.Ler("\n[Enter] volta ao menu", ""); fi;
    od;
end;

MENU.Laco();
QUIT;
