# Adelic compactness law for bounded equations

**Status:** informal, not independently audited. Full proofs are in `Proof.md`. Inputs treated as proved: Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130) and MRDP.

## Why a mathematician outside logic should care

"Look for solutions of bounded size" is the standard way to make an infinite search finite. Over the integers it works. Over the rationals it depends entirely on what "size" means. With the usual absolute value, deciding whether a polynomial system has a rational solution in [−1, 1] is exactly as hard as Hilbert's tenth problem over ℚ, which is undecidable. With the arithmetic height, the problem is NP-complete, just as over ℤ. The same dichotomy holds for discrete dynamical systems. For a piecewise-affine map with rational data, the height of the state measures the memory used, so height-bounded reachability is PSPACE-complete on both sides. The apparent "integers decidable, rationals undecidable" flip for bounded problems is therefore an artefact of measuring rationals at one place only. Measured at all places (adelically), ℤ and ℚ behave the same.

## Theorems

Notation: R_U = ℤ[1/p : p ∈ U] for a set U of primes. Box_B(R) asks whether an integer polynomial system has a solution with all coordinates in R ∩ [−B, B].

1. **Nonzero by approximation (Lemma 1.3).** Let g(w) = (w² − 13)(w² − 17)(w² − 221). It has roots modulo every integer, no rational root, and the real root √13. For every nonempty U and z ∈ R_U: z ≠ 0 ⇔ ∃ w, t ∈ R_U ∩ [−4, 4] with z·t = g(w). The bounded nonzero predicate is thus positive-existential with bounded witnesses. The mechanism is density plus an irrational real point.
2. **The box flip is isolated (Theorem 2.1, Proposition 2.3).** For every nonempty set U of primes and every B > 0, H10(ℚ) ≤_m Box_B(R_U), so Box_B(R_U) is Σ⁰₁-hard (Σ⁰₁-complete for c.e. U). Box(ℤ) is decidable and NP-complete. *Among all subrings of ℚ, ℤ is the only one whose bounded Hilbert tenth problem is decidable.* Exact degree (Theorem 2.5): Box_B(R_U) ≡_m H10(R_U) for every nonempty U, which is the universal set enumeration-reducible to U (companion package DiophantineSetsOverSubringsOfQ). So the archimedean box changes the degree at exactly one point of the subring axis, U = ∅.
3. **Adelic compactness law (Theorem 3.1).** For an adelic box A_β = {x ∈ ℚ : |x|_v ≤ β_v for every place v}, the following are equivalent: the bounded problem over A_β is decidable; A_β is finite; β bounds every place; A_β has bounded height. Otherwise the bounded problem is Σ⁰₁-hard. The archimedean box on ℤ bounds every place, because ℤ is already bounded at every prime. The archimedean box on ℚ does not (Corollary 3.2).
4. **Bounded height: no flip (Theorem 4.1, Proposition 4.2).** For every polynomial-time set U of primes, the height-bounded problem HBox(R_U) is NP-complete. It is the same for ℤ, every ℤ[1/S] and ℚ. For arbitrary U, HBox(R_U) ≡_T U: in the sandwich "degree of U ≤ problem ≤ universal U-enumerable set" that every unit-sensitive existential problem obeys (PhaseDiagramOfSubringsOfQ), height boxes sit at the bottom and archimedean boxes at the top.
5. **Height is space (Theorem 5.1).** Box-bounded reachability for integer piecewise-affine maps with congruence pieces on ℤ³ is PSPACE-complete. Height-bounded reachability for rational piecewise-affine maps on [0, 1]³ is PSPACE-complete. With only the box [0, 1]^d the rational problem is undecidable (d = 2, quoted).
6. **Fields (Proposition 6.1, Corollary 6.2).** For a subfield K ⊆ ℝ missing some √q, H10(K) ≤_m Box_B(K). Box(ℚ) ≡_m H10(ℚ). For the real algebraic numbers the bounded problem is decidable, and the gadget fails precisely because there is no irrational real point to approximate.
7. **Byproduct (Corollary 2.4).** H10(ℚ) ≤_m H10(R_U) for every U, so every subring of ℚ has an undecidable Hilbert tenth problem. This is immediate from Bhargava–Burungale and Shlapentokh's theorem that "nonzero" is Diophantine in every subring of ℚ. We do not claim novelty.

## Corollary and prior-art table

| Known or folklore | Here |
|---|---|
| Bounded integer equations are NP-complete (folklore; Manders–Adleman for quadratics) | Proposition 2.3; case (3) of Theorem 3.1 |
| H10(ℚ) undecidable (Bhargava–Burungale 2611.16130) | the ℚ input of Theorems 2.1 and 3.1 |
| "Rational points on a variety" ≡ "rational points in a compact region" (folklore) | Corollary 6.2, with an explicit gadget and its exact requirement (an irrational real point) |
| Tarski: real algebraic numbers decidable | the boundary case of Proposition 6.1 |
| Northcott's theorem | Theorem 4.1; the "right metric" |
| Koiran–Cosnard–Garzon (1994): rational PAM reachability undecidable in dimension 2; dimension 1 open | Remark 5(a); the archimedean-box column of the dynamics table |
| Conway (1972): generalised Collatz maps | the unbounded ℤ column |
| **New (we did not find these stated):** Theorems 2.1 and 2.5 for every nonempty U; the adelic equivalence of Theorem 3.1; Theorem 4.1 as a constant phase diagram; Theorem 5.1 "height = space" with both sides PSPACE-complete | |

## Phase tables

| subring R_U | archimedean box | height box | no bound |
|---|---|---|---|
| ℤ (U = ∅) | NP-complete | NP-complete | Σ⁰₁-complete (MRDP) |
| ℤ[1/S], S ≠ ∅ finite | Σ⁰₁-complete | NP-complete | Σ⁰₁-complete |
| R_U, U infinite and co-infinite | ≡_m H10(R_U) (every degree ≥ 0′ occurs) | ≡_T U, NP^U-complete | ≡_m H10(R_U) |
| ℚ | Σ⁰₁-complete | NP-complete | Σ⁰₁-complete |

| dynamics | ℤ^d, congruence pieces | ℚ ∩ [0, 1]^d, interval pieces |
|---|---|---|
| unbounded | undecidable (d = 1) | — |
| archimedean box | PSPACE-complete (B binary) | undecidable (d = 2); open (d = 1) |
| height bound | PSPACE-complete | PSPACE-complete |

## Open questions

1. Dimension one. Is height-bounded reachability for rational PAMs on [0, 1] PSPACE-hard, given that unbounded reachability there is open?
2. Number fields. For a real number field K, the archimedean box at one real place of K: is Box(O_K[1/S]) Σ⁰₁-hard for every nonempty S? The gadget needs an irrational real point with roots modulo every ideal, and the target needs H10(K), which is open for general K.
3. Boxes at a single p-adic place: Box_{|x|_p ≤ 1}(ℚ) is H10(ℤ_(p)). The p-adic analogue of Lemma 1.3, with a p-adic square that is not a rational square, gives H10(ℚ) ≤_m H10(ℤ_(p)) directly. Is there a uniform statement covering all finite sets of bounded places in a number field?

## Credits

Shlapentokh (nonzero elements Diophantine in subrings of ℚ). The companion packages DiophantineSetsOverSubringsOfQ and PhaseDiagramOfSubringsOfQ supply the degree K_U and the sandwich law.

Bhargava and Burungale; Matiyasevich, Robinson, Davis and Putnam; Northcott; Tarski; Koiran, Cosnard and Garzon; Conway; Manders and Adleman; Agrawal, Kayal and Saxena (primality in P). The intersective polynomial (w² − 13)(w² − 17)(w² − 221) is a classical example. It is checked from scratch in Lemma 1.1.
