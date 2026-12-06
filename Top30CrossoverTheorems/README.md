# Top-30 crossover theorems

Thirty results already in this repository were crossed with each other. A crossover takes two or more of them and proves something that none of them states. It might transfer a technique, feed one result's output into another, transfer a sharp constant, merge two dichotomies, or transfer an obstruction.

**Status:** these are written informal proofs, self-checked only and not independently audited. There is no Lean and no computation. Four results inherit a conditional input from a source result, and the table marks them. Treat everything here as for review.

A label like #12 is a position in a working list of thirty results from this repository. Each file names the exact repository file and theorem it uses from every source.

## Files

- [ArithmeticGeometryTopology.md](ArithmeticGeometryTopology.md): stable bundles, immersions, Nil Dehn fillings, sums of three cubes.
- [CanonizationAndTensorIsomorphism.md](CanonizationAndTensorIsomorphism.md): canonical forms and P vs NP, channel equivalence, Cayley tables, transporter counts.
- [QuantumStochasticAnalysis.md](QuantumStochasticAnalysis.md): identifiability, channel inversion, finitely correlated states, unitary similarity.
- [RankCompletionAndRealAlgebra.md](RankCompletionAndRealAlgebra.md): rank-3 matrix completion, Putinar certificates for max-cut.

## Results

| id | sources | statement | status |
|---|---|---|---|
| A1 | #27×#2 | The rank-c stable bundle question on simply connected 2c-complexes is c.e.-complete on one fixed complex. Already (b_c,b_2c)=(7,5) decides sums of three cubes. It is decidable when b_c ≤ 2 or b_2c ≤ 1. | (a)–(c) proved; (d) conditional on #27 §5 |
| A2 | #27×#2 | Immersibility in R^{m+c} is decidable for all m when b_c ≤ 2. There is a homotopy-equivalent family W_κ that immerses iff κ is a sum of three cubes. | conditional on #27 |
| A3 | #27×#12 | The immersion family is c.e.-complete on every residue class, so mod-q characteristic data never suffice. | proved relative to #27 |
| A4 | #2×#12 | The Theorem E hard family is c.e.-complete on every progression. Torsion targets see only t mod e. | proved |
| A5 | #12×#2 | A Nil-filling theorem for every number field K, via Koymans–Pagano. | proved relative to #12 |
| A6 | #12×#2 | One exterior whose Nil fillings encode sums of three cubes. | proved relative to #12 |
| B1 | #3×#9 | For read-two families, any poly-time canonical form (not just shortlex) exists iff P=NP, for hard canalizing libraries and NAE_3. Includes a dichotomy and a relativization barrier. | proved |
| B2 | #3×#19 | Channel equivalence has a computable complete invariant but no continuous canonical form. Finite alphabets have a Hölder-1/2 canonical form. | proved |
| B3 | #3×#25 | A logspace canonical form for the same-subgroup relation on Cayley tables. | proved |
| B4 | #5×#26 | Exact orthogonal and unitary transporter counts on the singleton-leg class. | proved |
| B5 | #5×#26 | Transporter counts on the full-matrix-algebra branch. | proved |
| C1 | #19×#11 | Identifiability from one exact output is Π¹₁-complete. The set of compatible laws is empty, a single law, or a continuum. | proved |
| C2 | #19×#3 | Channel equivalence has no Borel canonical form and no Borel transversal. Overlaps B2. | proved |
| C3 | #11×#15×#16 | For finite-memory sources, identifiability is decidable and coC=L-hard, in contrast with #11. | proved |
| C4 | #17×#16×#15 | A finite marginal determines the chain of #17, yet NPT stays c.e.-complete. No onset bound is computable. | proved |
| C5 | #16×#5 | Simultaneous unitary similarity of rational tuples is C=L-complete. | proved (hardness part new) |
| D1 | #18×#11 | For a fixed degree-7 pattern, uniqueness of integral rank-3 completion is co-c.e.-complete. | proved |
| D2 | #18×#9 | The lex-first rank-3 completion over F_q is FP^NP-complete. | proved |
| D3 | #18×#26 | Counting rank-3 completions over finite local rings is #P-complete. | proved (modest) |
| D4 | #18×#14 | Rational completion with bounded scheme dimension is equivalent to rational points in that dimension. | proved |
| D5 | #22×#30 | A max-cut Putinar certificate on the box exists at zero margin, and has degree Ω(\|V\|) on the family of #30. | proved |
| D6 | #18×#16 | Real rank-3 completion is ER-complete. | known in substance |

About 92 candidates were considered and about 70 were rejected: some as prior art, some because the hypotheses do not match, some by a known barrier. Each file ends with its list of rejected candidates.

## Open near-misses

- Undecidable CHSH nonlocality from #17×#30: postselection dilutes CHSH.
- Border strength of det_n for composite n.
- Remove the canalizing hypothesis from B1(b).
- Rank-2 lex-first completion over F_q: is it in logspace or FP^NP-hard?

## Credits

The source results are the repository packages cited in each file, together with the published literature named at each step: Koymans–Pagano, Poonen, Sun, Ax–Kochen–Ershov, Kleene, Grunewald–Segal and others.
