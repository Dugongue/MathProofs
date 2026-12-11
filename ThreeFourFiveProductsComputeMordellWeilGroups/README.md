# ThreeFourFiveProductsComputeMordellWeilGroups

**Status: written proof, not independently audited.**

A *hypoworld* (hypothesis world) is an open hypothesis H together with everything already proved, closed under every implication we hold. This package runs the worlds of the product-threshold hypotheses "H_n is decidable" (n = 3, 4, 5), of "Hilbert's tenth problem over Z in three unknowns is decidable", and of "Mordell–Weil ranks over Q are computable" (RANK). H_n asks whether a linear system over Z together with n product constraints x_i·x_j = x_k has an integer solution; it is decidable for n ≤ 2 and undecidable for n ≥ 109 (D. Ganz, Hexagon 2612.00860), so the product threshold m* (least n with H_n undecidable) satisfies 3 ≤ m* ≤ 109.

Summary. Deciding H_3 already computes the whole Mordell–Weil group of every elliptic curve over Q with full rational 2-torsion (rank, generators, and the 2-torsion of Ш), by a truth-table reduction to finitely many three-product instances; before this, H_3 was known to decide only rank *positivity*, and the full rank needed H_4. Four products suffice for curves with one rational 2-torsion point, and five for every elliptic curve over Q. One cubic equation in three integer unknowns also suffices. Read in the worlds where ranks are **not** computable, this pins thresholds: m* = 3 exactly if ranks of full-2-torsion curves are not computable, and m* ≤ 5 and Hilbert's tenth problem is undecidable in three unknowns if ranks are not computable in general.

## Worlds used

- **H_3, H_4, H_5** (single worlds): decidability of three-, four-, five-product systems.
- **U_3**: decidability of single polynomial equations over Z in three unknowns (we need only cubics).
- **RANK** and **¬RANK**; **RANK₂** and **¬RANK₂** (the same restricted to curves with full rational 2-torsion).
- **Pair worlds:** H_n ∧ ¬RANK, U_3 ∧ ¬RANK, ¬QS(4) ∧ (m* ≥ 11), ¬Δ ∧ (m* ≥ 9), H_3 ∧ (QS(4) core Γ).
- Inputs: Sha-finiteness is **not** assumed anywhere.

## Results

| # | Statement | Type | Status | Score |
|---|---|---|---|---|
| 1 | If H_3 is decidable, then for every E/Q with full rational 2-torsion, E(Q)/2E(Q), the rank, a Mordell–Weil basis and dim Ш(E/Q)[2] are computable. The rank is a truth-table reduction to finitely many H_3 instances | D | PROVED | 5.5 |
| 2 | If H_4 is decidable, the same holds for every E/Q with a rational 2-torsion point | D | PROVED | 4.5 |
| 3 | If H_5 is decidable, the same holds for every E/Q | D | PROVED | 5 |
| 4 | If single cubic equations in three integer unknowns are decidable, the same holds for every E/Q | D | PROVED (in spirit folklore via 3-descent; the route here is elementary) | 4 |
| 5 | ¬(H_3 decidable ∧ ¬RANK₂); equivalently, if ranks of full-2-torsion curves are not computable then **m* = 3** | B | PROVED | 5 |
| 6 | ¬(H_5 decidable ∧ ¬RANK) and ¬(U_3 decidable ∧ ¬RANK); so in the ¬RANK world m* ≤ 5 and the unknown threshold k* ∈ {2, 3} (Sun: k* ≤ 11 unconditionally) | B | PROVED | 5 |
| 7 | QS(4) ≤_m H_10 and core (Δ) ≤_m H_8; so m* ≥ 11 would decide QS(4), and m* ≥ 9 would decide integral points on affine quartic del Pezzo surfaces (Δ) | D | PROVED | 4 |
| 8 | H_5 decidable ⇒ core (Γ) of QS(4) decidable; H_3 (resp. H_4) decidable ⇒ (Γ) decidable when Jac(E_0) has full (resp. one) rational 2-torsion | D | PROVED (uses the Γ filter package) | 4.5 |
| 9 | Four products for every E/Q (no rational 2-torsion) | — | OPEN | — |
| 10 | "Rank ≥ 2 in H_3?" (open question 2 of CongruentNumbersInsideThreeProductSystems) | — | ANSWERED in the Turing / truth-table sense by #1; a many-one embedding remains OPEN | — |

Killed: "rank positivity for full-2-torsion curves is in H_3" (prior art: CongruentNumbersInsideThreeProductSystems, Thm 5.1); "H_4 computes ranks with full 2-torsion" (prior art: TwoCoveringsAndRanksInsideFourProductSystems, Cor 1.3, which #1 improves); "deciding rational points on genus-one curves computes ranks" (classical; we only use the integral, unknown-counting form).

## Method

The new point is to use **only the trivial 2-covering**, i.e. E itself, embedded in P³ by |4O| as an intersection of two quadrics written with few products, and to read every class of E(Q)/2E(Q) through congruences. After adding finitely many auxiliary primes chosen so that every nonzero element of the finite Selmer-type group L(S,2) is a non-square at one of them, the map E(Q)/2E(Q) → ∏ E(Q_p)/2E(Q_p) is injective. Each local class is a union of residue classes of primitive coordinates, so "some rational point has local class tuple π" is a finite disjunction of product instances with congruences. Asking this for every π gives the image, hence |E(Q)/2E(Q)|, non-adaptively. The model y² = x³ + ax² + bx + c becomes x0x3 = x1², x2² = x1(x3 + bx0) + x0(ax3 + cx0): five products in general, four when c = 0, and three for the diagonal model with full 2-torsion.

## Open questions

1. Is four products enough for every E/Q? Equivalently, does every |4O|-type quadric pencil of E lie in the span of four rational products?
2. Can the rank (not only positivity) of full-2-torsion curves be many-one embedded in H_3?
3. Does H_3 decide anything about curves *without* rational 2-torsion? (Three-product curves must have rational points on six rational planes, by ThreeProductGenusOneCurves, Thm 3.)
4. Does ¬RANK force k* = 2, i.e. undecidability already for two unknowns?

## Credits

Kummer map and 2-descent: J. W. S. Cassels, J. H. Silverman (AEC Ch. X), E. Schaefer and M. Stoll. Saturation: S. Siksek (1995). Decidability of Th(Q_p): J. Ax, S. Kochen, Yu. Ershov. Eleven unknowns: Z.-W. Sun (Sci. China Math. 2021). The product systems H_n, the class R_3 and the congruent-number system: D. Ganz, Hexagon 2612.00860, and the packages ProductSystemsExactRankReduction, CongruentNumbersInsideThreeProductSystems, TwoCoveringsAndRanksInsideFourProductSystems, ThreeProductGenusOneCurves, GammaCoreCongruenceFilterIsEffective, QuadraticSystemsInFourUnknownsThreeHardCores.

Proofs: [Proof.md](Proof.md).
