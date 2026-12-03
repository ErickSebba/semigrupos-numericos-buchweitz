# The Buchweitz condition via programming (summary in English)

The main documentation is in Portuguese ([`README.md`](README.md)). This page is a short summary.

This repository holds an undergraduate research project (VIC/UFMT, 2024–2025) by Erick G. B. Sebba, Téo M. P. da Silva and Prof. Gilberto Brito de Almeida Filho (advisor) on the **Buchweitz condition** for numerical semigroups. A numerical semigroup S of genus g ≥ 2 with gap set L is Weierstrass only if

  #nL ≤ (2n − 1)(g − 1) for every n ≥ 2,

where nL is the set of sums of n gaps, with repetition. The project checks this condition by computer.

## Contents

- **`original/`**: the 2024–2025 GAP and C code, recovered verbatim from reports and notes (no `.g` files had survived), with the session outputs of the time.
- **`src/`**: the 2026 revision.
  - `src/gap/`: GAP code that computes #nL iteratively, as kL = (k−1)L + L, instead of enumerating all gⁿ tuples.
  - `src/c/`: a C program that walks the tree of numerical semigroups depth-first, without storing it, using bitsets and OpenMP.
- **`logs/`**: full logs of every run, with command, versions, time and output.
- **`docs/`**: definitions, methodology, before/after comparison, complexity analysis, results and open questions (Portuguese).

## Main results

All numerical semigroups of genus g ≤ 45 (about 2.3 × 10¹⁰) were checked exactly, for every n ≥ 2, in 6 h 04 min on a 16-thread desktop.
- The counts n_g match OEIS A007323 for every g ≤ 45.
- The number of semigroups failing at n = 2 matches Komeda's table (1998, as reproduced by Kaplan and Ye, 2013) for g = 16…25.
- The smallest semigroup found that satisfies the condition at n = 2 but fails it at n = 3 has genus 19: ⟨16, …, 25, 28, 29⟩, with #3L = 91 > 90.
- The largest violated n grows slowly with g: n = 10 first occurs at g = 41 and n = 11 at g = 45.

Full tables are in [`docs/resultados.md`](docs/resultados.md).

## Running

On Windows, install GAP and double-click `rodar_exemplos.bat`. A step-by-step guide is in [`docs/como-rodar.md`](docs/como-rodar.md). The tests run with `bash tests/rodar_testes.sh`.

## License

Code: MIT ([`LICENSE`](LICENSE)). Text and data: CC BY 4.0 ([`LICENSE-CC-BY-4.0.md`](LICENSE-CC-BY-4.0.md)). To cite, see [`CITATION.cff`](CITATION.cff).
