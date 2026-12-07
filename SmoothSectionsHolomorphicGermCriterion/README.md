# SmoothSectionsHolomorphicGermCriterion

**Status: written proof, not independently audited.** Cited inputs: Artin approximation (1968, 1969), Greenberg's theorem (1966), Ax–Kochen–Ershov, Łojasiewicz / o-minimal Puiseux, Thom–Mather isotopy, Tarski–Seidenberg. No priority claimed.

## Question

Hilbert's tenth problem with the constant z (coefficients in Q̄[z], plain language {0, 1, +, ·, z} included) over C^∞(C) and C^ω(C), complex-valued smooth and real-analytic functions of one complex variable. For continuous functions it is decidable (`ContinuousComplexFunctionsOneVariable`); for these two rings it was open.

## Results

| Claim | Status |
|---|---|
| **Theorem 2.1 (local).** A C^∞ section germ at any point b gives a holomorphic section germ through the same point and in the same branch class along a ray. Proof: Taylor series in (z − b, z̄ − b̄), Artin approximation, then the homotopy Ũ(ζ, t ζ̄), t: 1 → 0 | PROVED |
| **Corollary 2.2.** Local solvability at b is the same for C^∞, C^ω, holomorphic, formal and algebraic power series germs, with the same reachable branch classes | PROVED |
| **Theorem 3.1 (necessity).** Solvable in C^∞(C) (or C^ω, O(C)) ⇒ criterion (HG): one component c of a generic fibre whose transport to each atypical value b is reached by a holomorphic germ at b | PROVED |
| **Theorem 4.1.** (HG) is decidable. Two semi-decision procedures: algebraic germ witnesses, and Tarski decisions on truncated solutions mod t^M, ended by the existence of Greenberg's bound (no effective bound needed) | PROVED |
| **Theorem 5.1.** For generically smooth systems (no singular or critical points of z ↦ z on V over a cofinite set; decidable property): C^∞-solvable ⇔ (HG). So H10 over C^∞(C) is decidable on this class, and solutions can be taken holomorphic near the atypical points | PROVED |
| **Proposition 6.1.** C^ω-solvable ⇒ some horizontal irreducible component satisfies (HG) (decidable) | PROVED |
| Transition lemma: smooth passage from a stratum X into an adjacent stratum Y along curves, at generic points (normalisation argument) | PROVED |
| H10 over C^∞(C) for all systems, with criterion (HG) | CONDITIONAL on Lemma R (stratified smoothing of sections over the regular region) |
| Sufficiency for C^ω (is the necessary condition of Proposition 6.1 also sufficient?) | OPEN |

Example: a^m b^n = z (m, n ≥ 2 coprime) is continuously solvable but has no formal solution at 0, so (HG) fails. This recovers the known C^∞ non-solvability by a purely local test.

## Method

Taylor expansion at b turns a smooth germ into a formal power series in ζ = z − b and ω = z̄ − b̄. The equations involve only ζ, so setting ω = 0 gives a formal holomorphic solution. Artin approximation makes it convergent. A Łojasiewicz separation estimate between branches along a ray shows that high-order contact keeps the branch, and the family ζ ↦ Ũ(ζ, tζ̄) moves the real-analytic approximant to the holomorphic one inside a single branch. Globally, the continuous-section argument for one complex variable goes through. Only the local data change, from Milnor-monodromy-fixed components to holomorphic germs.

## Open questions

1. Lemma R: over the regular region, can a continuous section be smoothed rel a closed set when it must cross strata? This would make H10 over C^∞(C) decidable for all systems.
2. C^ω: does (HG) for one irreducible horizontal component imply a real-analytic solution? That requires gluing without partitions of unity. Possible routes: complexify to a thin Stein neighbourhood of the totally real plane {w = z̄} in C², or glue holomorphic sections over Cartan pairs.
3. C^k for finite k: the Taylor argument needs all orders. Is Sol(C^k) between Sol(C^0) and Sol(C^∞) given by k-jet conditions?

## Credits

- M. Artin (1968, 1969): approximation theorems. M. Greenberg (1966): strong approximation over henselian DVRs. J. Ax, S. Kochen, Yu. Ershov: model theory of henselian fields. G. Rond: survey of Artin approximation.
- S. Łojasiewicz; M. Coste (o-minimal geometry); Thom and Mather (isotopy lemmas); G. Collins, A. Tarski, A. Seidenberg.
- Earlier packages of this repository: `ContinuousComplexFunctionsOneVariable`, `SmoothEntireFunctionsOneComplexVariable`, `RealAnalyticVersusSmoothOneComplexVariable`.
- Prior-art check (web, 2026-12-07): no treatment of H10 for smooth or real-analytic functions of one complex variable was found. The local step is a direct use of Artin approximation.

See [Proof.md](Proof.md).
