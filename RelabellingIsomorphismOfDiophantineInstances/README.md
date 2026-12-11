# Isomorphism of Diophantine and bilinear instances under relabelling

Status: informal, not independently audited.

## The problem

Our undecidability and NP-completeness results are about Diophantine systems, bilinear systems (B-systems, the input language of Manin's Conjecture 7.2) and point–line schemes. When are two instances "the same up to renaming"? The answer depends on which renamings are allowed. Under the full linear group the answer is tensor isomorphism (companion package BilinearSystemInstanceEquivalence). This package classifies the combinatorial renamings: permutations, signed permutations and monomial changes of unknowns, reordering and rescaling of equations, and relabelling of points and lines.

Background: GI ≤ TI and code equivalence ≤ TI (Grochow–Qiao, arXiv:1907.00309, §3.2); GI ≤ code equivalence (Petrank–Roth 1997); D'Alconzo (Des. Codes Cryptogr. 2024, Theorem 8) shows d-tensor isomorphism with one monomial mode is TI-complete for d ≥ 4 and in TI for every d; bounded-valence GI is in P (Luks 1982).

## Results

| # | Objects, allowed renamings | Classification | Status |
|---|---|---|---|
| 1.1 | Sparse polynomial systems over ℤ, ℚ or F_q; variable permutation, equation permutation, scaling of equations by units (or no scaling) | GI-complete | proved |
| 2.1 | Same over ℤ with signed relabelling x_i ↦ ±x_{σ(i)} and equation signs | GI-hard; GI-complete when every term has odd support ≤ k (k fixed, e.g. bounded degree) | proved; unbounded odd support open |
| 3.1 | B-system arrays, permutations in all three modes | GI-complete over every ring | proved |
| 3.2 | B-system arrays, monomial changes in all three modes, over F_q (q unary) and over ℤ (signed permutations) | GI-complete | proved; over ℚ GI-hard, upper bound open |
| 3.3 | Arrays, linear changes of unknowns, equations only reordered (GL, GL, S) or reordered and rescaled (GL, GL, Mon) | (GL,GL,S) ≤ (GL,GL,Mon) over every field; equivalent over F_q with q unary | proved (padding + Krull–Remak–Schmidt) |
| 3.4 | the same two cells | permutation (resp. monomial) code equivalence reduces to them; they reduce to 3-TI; so they lie between code equivalence and TI, GI-hard, in NP ∩ coAM | proved, using D'Alconzo Thm 8 for the upper bound |
| — | (GL, GL, GL) | TI-complete | companion package |
| — | (GL, GL, 1): matrix tuples, rows fixed | P | known (Chistov–Ivanyos–Karpinski; Brooksbank–Luks) |
| 4.1 | Lexicographic leader in the (GL,GL,S) and (GL,GL,Mon) cells | NP-complete over every F_q, from minimum distance; not computable with an oracle for the cell unless PH = Σ₂ᵖ | proved |
| 5.1a | Point–line schemes with point degree and line size bounded, including the degree-3 wall (points on 3 lines, lines ≤ 8 points) | P | proved (Luks) |
| 5.1b | Schemes with point degree ≤ 2, unbounded lines (realisable over every infinite field) | GI-complete | proved |
| 5.1c | Realised configurations in P²(ℚ) or P²(F_q) up to projective transformation | P | proved |

## What it means

- Up to the combinatorial renamings, our objects are graphs: every "relabelling" notion of sameness is GI-complete, and adding linear changes on two sides lands strictly between code equivalence and TI. Only the full linear action on all three sides is TI-complete.
- At the degree-3 concurrence wall, realisability is as hard as the existential theory of the field, while isomorphism of the schemes is polynomial-time.
- Lexicographic canonical forms are NP-hard already in the one-permutation cells, which are below TI.

## Prior art

- GI-completeness of hypergraph and coloured-structure isomorphism, and the incidence-graph and cover techniques used here, are standard. The specific classifications for our objects are routine consequences; we did not find them stated.
- Isomorphism of switching classes of graphs (signed quadratic forms with ±1 coefficients, Theorem 2.1 in degree 2) is classically known to be GI-complete (two-graph literature; we did not re-open the source); our Theorem 2.1 extends the upper bound to bounded odd support.
- Bounded point degree and bounded line size in P is a direct application of Luks (1982); linear 3-uniform hypergraphs (line size 3, unbounded point degree) are likewise GI-complete by the standard edge-triple encoding.
- The lexicographic leader of graphs is NP-hard (Babai–Luks 1983); Theorem 4.1 is the coding-theory analogue of the tensor result in TensorLexLeaderNPComplete.

## Open questions

- Is 3-TI reducible to (GL, GL, Mon)-equivalence (three modes, one monomial)? D'Alconzo settles four modes.
- Is permutation code equivalence equivalent to (GL, GL, S)-equivalence?
- Monomial equivalence of 3-way arrays over ℚ: in GI?
- Signed relabelling of systems with unbounded odd support: in GI?

## Credits

E. M. Luks; E. Petrank and R. M. Roth; J. A. Grochow and Y. Qiao; G. D'Alconzo; A. Chistov, G. Ivanyos, M. Karpinski; P. A. Brooksbank and E. M. Luks; A. Vardy; P. Austrin and S. Khot; L. Babai and E. M. Luks; and the authors of the two-graph isomorphism results.

See [Proof.md](Proof.md).
