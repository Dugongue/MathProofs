# Exact query complexity of algebraic and arithmetic predicates

**Status.** Written proofs, not independently audited. In addition, every exact formula below was compared with exhaustive enumeration on small sizes (about 34,700 comparisons, no mismatch). Items marked PARTIAL or OPEN in the files are not claimed.

**What this is.** 79 numbered results giving exact values of the standard query measures of explicit Boolean functions: decision-tree depth D, sensitivity s (s_0, s_1), block sensitivity bs, certificate complexity C (C_0, C_1), real degree deg and F_2-degree deg_2. A function on N bits is *evasive* if D = N. The functions are matrix and tensor predicates over F_2 (each query reads one entry), predicates on integers given in binary (each query reads one bit), point-set predicates on grids, and algebraically defined classes (graph quadratic forms, linear codes, symmetric functions).

## Files

| File | Contents | Items |
|---|---|---|
| [MatricesOverF2.md](MatricesOverF2.md) | singularity, rank thresholds, symmetric and alternating matrices, perfect matchings, solvability of Ax = b | 16 |
| [TensorsAndLines.md](TensorsAndLines.md) | tensor rank at most one, slice predicates, linear dependence, permutation arrays, tic-tac-toe, collinear triples, rectangles | 22 |
| [ArithmeticPredicates.md](ArithmeticPredicates.md) | thresholds, intervals, divisibility, comparison, addition, Fibonacci words, perfect squares | 20 |
| [GraphFormsCodesAndSymmetricFunctions.md](GraphFormsCodesAndSymmetricFunctions.md) | quadratic forms of graphs, indicators of linear codes, block-parity compositions, symmetric functions | 21 |

## Selected results

| Result | Where |
|---|---|
| The signed count Σ (-1)^{weight} over invertible symmetric n x n matrices over F_2 equals ε_n 2^{floor(n^2/4)}, with ε_n = +1 iff n ≡ 0, 2 (mod 8). Hence symmetric singularity has full real degree n(n+1)/2 for every n. | Matrices, 11 |
| [rank <= r] on m x n matrices over F_2: s = bs = C = D = deg = mn (evasive); s_0 = r^2 + r + 1; bs_0 = (r+1)^2 - floor((r+1)/2); C_0 = (r+1)^2 - 1; signed count 2^r N(m-1, n-1, r), where N counts matrices of a given rank. | Matrices, 2–8 |
| Singularity at an invertible A: the sensitive entries are the ones of A^{-1} (transposed); a set of entries may be left free by a certificate iff all the corresponding minors of A^{-1} over partial matchings vanish. | Matrices, 5–6 |
| The signed count of graphs on n vertices with an odd number of perfect matchings is (-1)^{n/2} 2^{(n/2)(n/2-1)}; the predicate has s_1 = floor(n^2/3). | Matrices, 12 |
| "Ax = b is solvable", with (A, b) as input, has full degree and is evasive for all m, n. | Matrices, 16 |
| Tensor rank at most one, any format with two sides of length at least 2: s_0 = bs_0 = C_0 = 3, every other measure is N, and deg_2 = N - max_i n_i. | Tensors, 1–4 |
| Linear independence of m vectors of F_2^a as an F_2-polynomial: the sum of all monomials whose column supports are nonempty and pairwise disjoint; s_0 = m^2 - m + 1. | Tensors, 9–10 |
| Tic-tac-toe on [n]^2 (a full row, column or main diagonal): C_0 = 2n - 1, evasive, deg_2 = n^2, n^2, n^2 - 1, n^2 - 2 for n ≡ 1, 2, 3, 0 (mod 4). | Tensors, 17 |
| Three collinear points in [n]^2: s = bs = C = n^2 - g(n), g(n) the least size of a maximal no-three-in-line set. Axis-parallel rectangle in [n] x [m]: C_0 = (n-1)(m-1), deg_2 = nm iff n, m are both even. | Tensors, 19, 22 |
| Quadratic form Q_G + L_S of a graph G with adjacency matrix A: at x, with y = Ax + s, the sensitive set is supp(y), bs_x = wt(y) + ν(G[Z]) and C_x = wt(y) + τ(G[Z]) for the zero set Z of y; the Fourier spectrum is flat on a coset of col(A). Exact values for paths, cycles, complete and complete bipartite graphs and every S. | Graph forms, 1–13 |
| D(Q_G + L_S) is not determined by s, C and deg; a 7-vertex example shows adaptive strategies beat every "query a vertex cover first" strategy. | Graph forms, 6, 7, 9 |
| Indicator of a linear code V: every measure in terms of the dual code (support, maximum weight, spanning weight, column multiplicities). | Graph forms, 14–15 |
| Interval [a <= x <= b] of n-bit integers, t = min(v_2(a), v_2(b+1)): D = n - t; deg = n - t or n - t - 1 by an explicit parity rule; deg_2 = n - t or n - t - 1 according to whether the valuations differ. | Arithmetic, 2–5 |
| Divisibility by m (not a power of 2) is evasive for every n. Complete table for m = 3; deg for m = 5, 7, 11 (for example deg DIV_7 = n - [n ≡ 3 mod 6]); deg_2 = n iff the n-th binary digit of 1/m is 0. | Arithmetic, 7–14 |
| The k-th bit of x + y: s = bs = C = k + 3, D = deg = 2k + 2, deg_2 = k + 1. | Arithmetic, 16 |
| [popcount mod 3 in R] has degree n - [n ≡ 3 + 2r mod 6]; exact degrees for all residue sets mod 4 and for weight intervals. | Graph forms, 18–20 |

## Enumeration-only data (not theorems)

These values come from exhaustive enumeration and bear on the open questions in the files.

- deg_2 [rank <= r] on 5 x 5 matrices is 15 for r = 2 and 10 for r = 3, which agrees with the conjectured max(m,n)(min(m,n) - r) in the first cases the proof does not cover.
- Three collinear points in [4]^2: D = deg = 16 (evasive), deg_2 = 15.
- Axis-parallel rectangle in [3] x [4] and [3] x [5]: deg = 12 and 15 (full).
- Symmetric singularity: s_1 = 3, 5, 8, 12 for n = 2, 3, 4, 5.
- "Ax = b solvable" on m x n: s_1 = m^2 for m <= n and s_1 = mn + m for m > n, and s_0 = n^2 + n + 1 for m > n, in every case with mn + m <= 16.
- Linear dependence of 3 vectors in F_2^3: bs_0 = 8 = C_0.
- deg_2 of divisibility by 9 and by 17 equals n minus the length of the run of ones ending at the n-th binary digit of 1/m, for n <= 20. The same rule fails for m = 11 (proved in the file).
- A^2 = 0, nilpotent, idempotent, involution on n x n matrices, as (s_0, s_1, D, deg, deg_2): n = 3: (2, 9, 9, 9, 7), (3, 9, 9, 9, 6), (3, 9, 9, 8, 8), (2, 9, 9, 9, 7); n = 4: (3, 16, 16, 16, 12), (8, 16, 16, 15, 10), (5, 16, 16, 16, 15), (3, 16, 16, 16, 12).

## Main open questions

1. A closed formula for D(Q_G + L_S); is it the max-min bound of item 9 for bipartite G?
2. deg_2 [rank <= r] = max(m,n)(min(m,n) - r) for all m, n, r?
3. Is "three collinear points in [n]^2" evasive for every n? What is g(n)?
4. Exact C_0 of linear dependence for m >= 4 (between m^2 - m + 1 and m^2 - 1).
5. Can deg of divisibility by an odd m drop to n - 2? Exact C_0 and bs_0 of divisibility by m >= 5.
6. Sensitivity and certificate complexity of the perfect-square predicate on the 0-side.

## Known results used

Rivest–Vuillemin (transitive group actions of prime-power degree), Yao (monotone bipartite graph properties are evasive), Beniamini–Nisan (the dual polynomial of bipartite perfect matching), Nisan (s = bs = C for monotone functions), Frobenius–König, Aichholzer–Eppstein–Hainzl (geometric dominating sets of the grid), and the spanning of Reed–Muller codes by minimum-weight words. Items that restate known facts say so where they occur.
