# FixedDiophantineFamiliesAndLogSpecialLoci

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

By NP = D (J. Yu, hexagon 2612.00279; a second proof, verified in Lean, in [ShortProofNPEqualsD](../ShortProofNPEqualsD/)), every NP language is L_F = {x : F(x, w) = 0 has a short integer solution w} for one fixed polynomial F. This package asks which geometry of the *total space* S_F = {(x, w) : F(x, w) = 0} ⊂ A^{1+k} allows L_F to be hard. It uses the integral-point Lang–Vojta statement announced by L. Alpöge and coauthor (December 2026, alpo.ge/statements_only.tar.gz; full proofs not yet public).

The answer has two halves.
- Nothing about S_F *as a whole* can obstruct hardness: every NP language is the value set of a polynomial, so S_F may be taken to be affine space.
- Hardness can only live on the Zariski closure Σ_F of the integral points. Each component of Σ_F of dimension ≥ 2 is a variety with dense integral points that is not of log general type. If Σ_F has dimension ≤ 1, L_F is in P.

Only the *qualitative* Lang–Vojta statement is used: for one fixed family, a polynomial-time algorithm may contain finitely many hard-wired curves, so no effective bound is needed. This differs from decidability with the coefficients in the input (the earlier package PointsOffSpecialSubvarietiesDecidable), which needs effective heights.

## Results

Notation. F ∈ Z[x, w_1..w_k], p a polynomial, L_{F,p} = {x ∈ N : ∃ w ∈ Z^k, |w_i| < 2^{p(ℓ(x))}, F(x, w) = 0}. S_F(Z) = integer points of S_F with x ≥ 0. Σ_F = Zariski closure of S_F(Z) in A^{1+k}_Q. Log general type is meant for the affine variety, with boundary at infinity.

| # | Statement | Status |
|---|---|---|
| 1 | **Total space is no obstruction.** For every NP language L there is P ∈ Z[y_0..y_k] with L = P(N^{k+1}) ∩ N, every x ∈ L having a preimage of polynomial length. Equivalently, L = L_{x − P(y)} with total space the graph of P, ≅ A^{k+1}. Over Z, substitute Gauss's triangular sums for each variable | PROVED (Putnam's trick + NP = D in the form "sound over all of Z", Yu; ShortProofNPEqualsD §2 guard (ii)) |
| 2 | **Localisation.** Every irreducible component Z of Σ_F of positive dimension is geometrically irreducible, has Zariski-dense integral points, and is not of log general type | PROVED using BombieriLangConjecture.lean `LangVojtaGenerated` |
| 3 | **Curve case is easy.** If dim Σ_F ≤ 1, then L_{F,p} ∈ P for every p. In particular L_{F,p} ∈ P whenever every irreducible closed subvariety of S_F of dimension ≥ 2 is of log general type | PROVED using `LangVojtaGenerated` + Siegel's theorem |
| 4 | **Where hardness lives.** If L_{F,p} ∉ P (e.g. it is NP-complete and P ≠ NP), then Σ_F has a component Z of dimension ≥ 2, not of log general type, on which x is non-constant, with dense integral points and with L_{Z,p} ∉ P | PROVED from 2–3 |
| 5 | **Surfaces.** If such a Z is a surface with smooth affine part, then κ̄(Z) ∈ {−∞, 0, 1}. For κ̄ = −∞, Z contains an A¹-cylinder (A¹-fibration over a curve). For κ̄ = 1, Z is G_m-fibred: fibres P¹ minus two points, i.e. Pell-type conic bundles; affine surfaces contain no elliptic fibres. For κ̄ = 0, Z is log Calabi–Yau type (examples: G_m², Markoff-type and sum-of-three-cubes surfaces) | PROVED from 4 + classical classification (Kawamata, Miyanishi–Sugie, Fujita) |
| 6 | **Both mechanisms occur in actual NP-hardness proofs.** Manders–Adleman hardness lives on A¹-fibred loci (parabolas αy₁² + βy₂ = γ). The power gadget of NP = D lives on the G_m-fibred Pell surface s² − Cst + t² = 1 over the C-line, which has κ̄ ≤ 1 and dense integral points | PROVED (inspection) |
| 7 | Uniformity remark: the algorithm in 3 is uniform in x but not computable from F. Under the effective heights of BombieriLangHeights.lean it becomes computable from F | PROVED (remark) |

## Known versus new

KNOWN: Putnam's trick (Diophantine sets are positive parts of polynomial value sets); Siegel's theorem and the structure of integral points on genus-0 curves with ≤ 2 places at infinity; Kawamata's structure theorem for open surfaces with κ̄ = 1; Miyanishi–Sugie and Fujita (smooth affine surfaces with κ̄ = −∞ contain cylinders); Fujita's classification for κ̄ = 0; the decidability counterpart (earlier package PointsOffSpecialSubvarietiesDecidable, which uses effective heights). Lang–Vojta is announced.

New here: the complexity statements 2–4 for fixed families. They need only the qualitative conjecture, give P rather than decidability, and come with the total-space no-go (1) that rules out any purely global geometric criterion. A literature search found no complexity class attached to fixed Diophantine families via Lang–Vojta.

## Weakest step

Result 1 needs the form of NP = D that is sound over all of Z: every integer zero of F(x, ·), not only the short ones, certifies x ∈ L. This is Yu's theorem with his elliptic-curve window, and §2 guard (ii) of ShortProofNPEqualsD. The Lean-verified form bounds the witnesses only. Results 2–5 do not depend on this. A second point is the reading of the Lean predicate `IsLogGeneralType` (log pluriforms regular at all valuation rings, with poles allowed only along the boundary) as log general type of the affine variety; this is the same reading as in PointsOffSpecialSubvarietiesDecidable.

## Open questions

1. Is there an NP-complete fixed family whose Σ_F has a component of dimension 2 (a surface stratum)? This requires a hard A¹-fibred, Pell-type or log Calabi–Yau surface (Result 5). The smallest number of unknowns is treated in FewestUnknownsForNPCompleteFixedDiophantineFamilies.
2. Can a log Calabi–Yau surface (κ̄ = 0, e.g. x³ + y³ + z³ = n with n the input, or Markoff-type) carry NP-hardness?
3. Is Result 3 true over O_K, for fixed K with infinite unit group? The P argument uses Siegel's theorem over Z; over O_K, genus-0 curves with ≤ 2 places carry rank-≥2 unit groups, and the membership test becomes an exponential equation in several exponents.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz: BombieriLangConjecture.lean (`LangVojtaGenerated`), BombieriLangHeights.lean (Result 7 only). J. Yu (NP = D, hexagon 2612.00279); H. Putnam; C. L. Siegel; C. F. Gauss; K. Manders and L. Adleman; Y. Kawamata; M. Miyanishi and T. Sugie; T. Fujita; S. Lang; P. Vojta; A. K. Lenstra (factoring over number fields). Companion packages: PointsOffSpecialSubvarietiesDecidable, ConstantAmbiguityBarrierForHyperbolicDiophantineProblems, ShortProofNPEqualsD.
