# Testes de src/gap/buchweitz.g, src/gap/saltos.g e src/gap/ponte_c.g
# Fontes dos valores esperados: [mão] = calculado à mão (docs/definicoes.md);
# [EGMV] = Eliahou, García-García, Marín-Aragón, Vigneron-Tenorio (2023);
# [KY/Komeda] = tabela de Komeda (1998) reproduzida em Kaplan & Ye (2013);
# [época] = saída guardada nas anotações da IC; [Tuples] = função original como oráculo.

# --- somas de lacunas ---------------------------------------------------
# [mão] S = <2,5>, L = {1,3}: 1L={1,3}, 2L={2,4,6}, 3L={3,5,7,9}
gap> CardinalidadesDasSomas([1,3], 3);
[ 2, 3, 4 ]
gap> SomasDeNLacunas([1,3], 2);
[ 2, 4, 6 ]

# [mão] S = <4,5,6>, L = {1,2,3,7} (gênero 4)
gap> SomasDeNLacunas([1,2,3,7], 2);
[ 2, 3, 4, 5, 6, 8, 9, 10, 14 ]
gap> Genus(NumericalSemigroup(4,5,6));
4

# [Tuples] a função nova concorda com a original em vários conjuntos pequenos
gap> somaTuples := function(gaps, n) return Length(Set(List(Tuples(gaps, n), Sum))); end;;
gap> ForAll([2..7], g -> ForAll(List(NumericalSemigroupsWithGenus(g), Gaps),
>      L -> ForAll([1..4], n -> somaDosElementosNova(L, n) = somaTuples(L, n))));
true

# --- condição de Buchweitz ----------------------------------------------
# [EGMV, Introdução] exemplo de Buchweitz, gênero 16: #2L = 46 > 45
gap> L := Concatenation([1..12], [19,21,24,25]);;
gap> CardinalidadesDasSomas(L, 2);
[ 16, 46 ]
gap> ConjuntoDeBuchweitz(L, 8);
[ 2 ]
gap> ViolaBuchweitz(NumericalSemigroupByGaps(L), 2);
true

# [EGMV, Exemplo 1.4] Buch(<3,7>) é vazio
gap> ViolaBuchweitz(NumericalSemigroup(3,7), 20);
false

# gênero < 2: a desigualdade não se aplica
gap> ConjuntoDeBuchweitz([1], 5);
[  ]
gap> ConjuntoDeBuchweitz([], 5);
[  ]

# [Tuples, logs/fase4/01] gênero 19 que passa em n=2 (#2L=54=limite) e falha em n=3
gap> L19 := Concatenation([1..15], [26,27,30,31]);;
gap> CardinalidadesDasSomas(L19, 3);
[ 19, 54, 91 ]
gap> ConjuntoDeBuchweitz(L19, 10);
[ 3 ]

# versão exata (todos os n; Granville-Walker), docs/extras/D-verificacao-exata.md
gap> [ConjuntoDeBuchweitzExato(L), ConjuntoDeBuchweitzExato(L19), ConjuntoDeBuchweitzExato(Gaps(NumericalSemigroup(3,7)))];
[ [ 2 ], [ 3 ], [  ] ]
gap> ForAll([3..12], g -> ForAll(List(NumericalSemigroupsWithGenus(g), Gaps),
>      G -> ConjuntoDeBuchweitzExato(G) = ConjuntoDeBuchweitz(G, 30)));
true

# [KY/Komeda] gênero 16: 4806 semigrupos, 2 violam com n = 2
gap> r := VarreduraBuchweitz(16, 3);;
gap> [r.total, r.falhamN2];
[ 4806, 2 ]
gap> Set(List(r.violadores, v -> v.multiplicidade));
[ 13 ]

# [época, saidas-da-epoca/04] main(16,3,13): os dois gapsets violadores
gap> Set(List(VarreduraBuchweitz(16, 3, 13).violadores, v -> v.lacunas))
>  = [ Concatenation([1..12], [19,20,23,25]), Concatenation([1..12], [19,21,24,25]) ];
true

# --- saltos (Erick e Téo) -----------------------------------------------
gap> MaiorSalto([1,3,5,7,9]);
2
gap> MaiorSalto([1]);
0

# [época, saidas-da-epoca/02] showk(kjump(10),10)
gap> c := showkCorrigida(kjumpCorrigida(10), 10);;
1[ 1 ]
2[ 27 ]
3[ 51 ]
4[ 49 ]
5[ 34 ]
6[ 22 ]
7[ 12 ]
8[ 5 ]
9[ 2 ]
10[ 1 ]
gap> Sum(c);
204
gap> ForAll(ksgpsCorrigida(6), L -> 3 * MaiorSalto(L) = 12);
true

# --- ponte GAP -> C -----------------------------------------------------
gap> ConjuntoDeBuchweitzEmC([[1,3], L, L19], 3) = [ rec(card := [2,3,4], ns := []),
>      rec(card := [16,46,73], ns := [2]), rec(card := [19,54,91], ns := [3]) ];
true
gap> gs := List(NumericalSemigroupsWithGenus(12), Gaps);;
gap> List(ConjuntoDeBuchweitzEmC(gs, 5), x -> x.card) = List(gs, L -> CardinalidadesDasSomas(L, 5));
true

# [KY/Komeda] n_g e NB2(g) para g = 16..25
gap> tab := ArvoreBuchweitzEmC(25, 3);;
gap> List(tab{[17..26]}, x -> x.ng);
[ 4806, 8045, 13467, 22464, 37396, 62194, 103246, 170963, 282828, 467224 ]
gap> List(tab{[17..26]}, x -> x.falhamN2);
[ 2, 6, 15, 31, 67, 145, 293, 542, 1053, 1944 ]
gap> ForAll([0..12], g -> tab[g+1].ng = Length(NumericalSemigroupsWithGenus(g)));
true
gap> ex := ArvoreExataEmC(25);;
gap> List(ex{[17..26]}, x -> x.falhamAte) = List(ArvoreBuchweitzEmC(25, 10){[17..26]}, x -> x.falhamAte);
true
