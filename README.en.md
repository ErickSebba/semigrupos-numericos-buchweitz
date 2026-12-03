# The Buchweitz condition via programming

This is the English summary. The full documentation is in Portuguese ([`README.md`](README.md)).

This repository contains the undergraduate research project **"O estudo da condição de Buchweitz via programação"** (*The study of the Buchweitz condition via programming*), part of the project *Algebraic curves and numerical semigroups* (VIC programme, Federal University of Mato Grosso, UFMT, 2024–2025), and its 2026 revision.

**Authors:**
- Erick G. B. Sebba (Computer Engineering, UFMT): author of the project and of the revision;
- Téo M. P. da Silva (UFMT): co-author of the work on the largest jump between consecutive gaps and of the CNMAC 2024 abstracts;
- Prof. Dr. Gilberto Brito de Almeida Filho (UFMT): advisor.

## Start here

No programming needed for any of these:

| I want to… | Open |
|---|---|
| **understand what was done**, in 2 pages (Portuguese) | [Summary](docs/resumo.md) |
| **see the results**: tables and charts | [Results table](docs/resultados.md) and [charts](resultados/figuras/README.md) |
| **see the new results, still under study** | [Extras](docs/extras/README.md) |
| **run it on my computer** (Windows) | [Step-by-step guide](docs/como-rodar.md): install GAP, then double-click `rodar_exemplos.bat` or `menu.bat` |
| see the original 2024–2025 code | [Original code](original/README.md) |

## The problem

A **numerical semigroup** S is a subset of ℕ₀ that contains 0, is closed under addition and misses only finitely many naturals. The missing numbers are the **gaps** L, and the **genus** g is their number. If S is a Weierstrass semigroup, the **Buchweitz condition** holds:

  #nL ≤ (2n − 1)(g − 1) for every n ≥ 2,

where nL is the set of sums of n gaps, with repetition. If the inequality fails for some n, S is **not** Weierstrass. The project checks this condition by computer for every semigroup of a given genus.

## Main results

**All numerical semigroups of genus g ≤ 45** (about 2.3 × 10¹⁰) were checked **exactly**, for every n ≥ 2, in 6 h 04 min on a 16-thread desktop. The counts agree with the literature:
- **number of semigroups per genus (n_g):** matches OEIS A007323 for every g ≤ 45;
- **semigroups failing at n = 2:** match Komeda's table (1998, as reproduced by Kaplan and Ye, 2013) for g = 16…25.

| g | n_g | fail at n = 2 | fail (some n) | fail only at n ≥ 3 | largest failing n |
|---|---|---|---|---|---|
| 16 | 4 806 | 2 | 2 | 0 | 2 |
| 19 | 22 464 | 31 | 32 | 1 | 3 |
| 25 | 467 224 | 1 944 | 1 973 | 29 | 5 |
| 30 | 5 646 773 | 37 598 | 37 825 | 227 | 7 |
| 35 | 66 687 201 | 615 762 | 617 538 | 1 776 | 8 |
| 40 | 774 614 284 | 9 131 247 | 9 144 274 | 13 027 | 9 |
| 45 | 8 888 486 816 | 127 956 709 | 128 044 958 | 88 249 | 11 |

- The smallest semigroup found that satisfies the condition at n = 2 but fails it at n = 3 has genus 19: ⟨16, …, 25, 28, 29⟩, with #2L = 54 = 3·18 and #3L = 91 > 5·18. It starts an infinite family whose Buchweitz set is exactly {3} (extra C, with a proof).
- The largest failing n grows slowly with g: n = 10 first occurs at g = 41 and n = 11 at g = 45.
- Satisfying the condition does not prove that S is Weierstrass: the condition is only necessary.

## What was done

**In 2024–2025:** GAP functions (package NumericalSgps) to test the condition on every semigroup of a genus, and, with Téo, functions for the largest jump between consecutive gaps. The code ran out of memory after hours or days of computation.

**In 2026:**
1. The original code, of which no `.g` file had survived, was recovered from the reports and notes and rerun unchanged. Every saved output was reproduced, including the out-of-memory error.
2. The cause was `Tuples`, which generates gⁿ tuples. The new version builds kL from (k − 1)L. For example, `main(16,5,13)` went from 639 s to 0.20 s, and `main(16,7,13)` from out-of-memory to 0.25 s.
3. A C program walks the tree of numerical semigroups depth-first, without storing it, using bitsets and OpenMP.
4. Sixteen problems were fixed, each with a reason and a before/after comparison. All tests run with a single command, and running times were predicted from the complexity analysis before each long run, with errors between −18% and +11%.

## Extras: new results, under study (not peer reviewed)

| | Topic |
|---|---|
| A | [Charts](resultados/figuras/README.md) generated directly from the logs |
| B | [Largest jump between gaps](docs/extras/B-maior-salto.md) (*pure κ-sparse gapsets*): Table 3 of Almeida Filho and Bernardini (2022) extended to g = 45, new terms of OEIS A348619 and A374773, checks of their Questions 6.1 and 6.2, failures of the Buchweitz condition by largest jump |
| C | [A family with Buchweitz set {3}](docs/extras/C-familia-so-n3.md), with a proof |
| D | [An exact check for every n](docs/extras/D-verificacao-exata.md), based on Theorem 1 of Granville and Walker (2021) |
| E | [Pattern search](docs/extras/README.md): 54 candidate families (1 constant, 3 that stabilise at [3, 4] or [3, 5], 50 growing); every Buchweitz set with g ≤ 32 is an interval (Question 4.1 of Eliahou et al.) |
| F | [Genus 45](docs/extras/README.md), exact, with tables by largest jump and by depth: the largest depth of a failing semigroup grows slowly (q = 6 from g = 37, q = 7 at g = 44) |

## Repository map

| Folder | Contents |
|---|---|
| [`docs/`](docs/README.md) | all texts (Portuguese): summary, results, definitions, methodology, extras, references |
| [`resultados/`](resultados/README.md) | charts and data tables (CSV) |
| `rodar_exemplos.bat`, `menu.bat` | guided demo and interactive menu (Windows) |
| [`original/`](original/README.md) | the 2024–2025 code, unchanged |
| [`src/`](src/README.md) | the new code: GAP (`src/gap/`) and C (`src/c/`) |
| [`logs/`](logs/README.md) | full log of every run: command, versions, date, time, output |
| `tests/`, `scripts/`, `experimentos/`, `exemplos/` | tests, runners, experiment inputs, demo and menu |

## For programmers

- **Requirements:** GAP ≥ 4.14 with NumericalSgps (GAP 4.16.1 and NumericalSgps 1.4.0 were used) and GCC with OpenMP (GCC 16.2 was used).
- **Build:** `gcc -O3 -mpopcnt -fopenmp -static -o bin/buchweitz.exe src/c/buchweitz.c`.
- **Exact check up to genus 30:** `./bin/buchweitz.exe exato 30`.
- **Tests:** `bash tests/rodar_testes.sh`. On GitHub, the C tests run automatically on every push.

## License and citation

Code: MIT ([`LICENSE`](LICENSE)). Text and data: CC BY 4.0 ([`LICENSE-CC-BY-4.0.md`](LICENSE-CC-BY-4.0.md)). To cite, see [`CITATION.cff`](CITATION.cff) or use GitHub's "Cite this repository" button.

## Main references

- ALMEIDA FILHO, G. B.; BERNARDINI, M. On pure κ-sparse gapsets. *Semigroup Forum* 104 (2022), 213–227.
- ELIAHOU, S. et al. The Buchweitz set of a numerical semigroup. *Bull. Braz. Math. Soc., New Series* 54 (2023), art. 4.
- GRANVILLE, A.; WALKER, A. A tight structure theorem for sumsets. *Proc. Amer. Math. Soc.* 149 (2021).
- KAPLAN, N.; YE, L. The proportion of Weierstrass semigroups. *J. Algebra* 373 (2013), 377–391.
- KOMEDA, J. Non-Weierstrass numerical semigroups. *Semigroup Forum* 57 (1998), 157–185.

Full list (ABNT format): [`docs/referencias.md`](docs/referencias.md).
