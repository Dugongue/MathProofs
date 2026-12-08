# CyclicReductionDensitiesUniformLowerBound

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

For an elliptic curve E over a number field F, the primes 𝔭 at which the reduction E(k_𝔭) is a cyclic group have,
under the generalized Riemann hypothesis for the Dedekind zeta functions of the division fields F(E[n]), a natural
density δ_E (Serre 1977, Murty 1983 over Q; Campagna–Stevenhagen over number fields). Over Q, δ_E = 0 exactly when
Q(E[2]) = Q (Serre). Nothing was known about how small a nonzero δ_E can be as E varies: the density is an
alternating sum over the division fields, and entanglements between division fields of different primes can make
it small in uncontrolled ways.

This package combines the announced extended Riemann hypothesis with the announced uniform Serre open-image
statements (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public) and
proves that nonzero cyclicity densities are bounded below uniformly.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For every non-CM E/Q and every x ≥ x₀(E): #{p ≤ x : E(F_p) cyclic} = δ_E li(x)(1 + o(1)), with δ_E = Σ_n μ(n)/[Q(E[n]):Q] | PROVED from ExtendedRiemannHypothesis.lean `Statement` (Serre, Murty, Cojocaru–Murty; KNOWN-IMPLICATION) |
| Thm 2 | (group theory, unconditional) Let E/Q be non-CM with Q(E[2]) ≠ Q, and let L ≥ 5 be such that the mod-ℓ image is GL₂(F_ℓ) for every prime ℓ > L. Then δ_E ≥ (1/3)(1 − 1/(2L(L+1))) ∏_{3≤p≤L} (p−2)/(p−1) ≥ 0.24/log L | PROVED (unconditional, as a statement about the constant δ_E) |
| Cor 3 | For every non-CM E/Q with Q(E[2]) ≠ Q: δ_E ≥ 2^(−163). Hence the primes of cyclic reduction of every such curve have density at least 2^(−163), with one absolute constant | PROVED from ExtendedRiemannHypothesis.lean and SerreUniformityQuestion.lean `SerreUniformityRatAbove (2^2^161)` |
| Cor 4 | If Serre's uniformity question holds with the classical bound 37, the same argument gives δ_E ≥ 0.065 | conditional on Serre's question (not announced in that form) |
| Thm 5 | For every d there is an explicit c(d) > 0 such that for every number field F of degree ≤ d and every non-CM E/F, the density of primes of cyclic reduction is either 0 or ≥ c(d); one can take c(d) = exp(−5 L_d), L_d = 2^(2^(2^20)) d⁴ | PROVED from ExtendedRiemannHypothesis.lean and SerreUniformityQuestion.lean `LargeImageAbove (2^2^2^20)` |
| Cor 6 | For fixed F, positivity of δ_{E/F} is equivalent to a finite group-theoretic condition on the image of Galois mod M_d = ∏_{p ≤ L_d} p | PROVED (same inputs) |
| Rem 7 | Over Q the proof of Thm 2 also reproves Serre's criterion δ_E > 0 ⟺ Q(E[2]) ≠ Q for non-CM E | KNOWN result, new short proof via the determinant |

## Known versus new

Known: the conditional density theorem and the formula for δ_E (Serre; Murty; Cojocaru–Murty with error term;
Campagna–Stevenhagen over number fields); Serre's vanishing criterion over Q; averages of δ_E over families (Jones
2009, using Serre's uniformity question for the average). We did not find a uniform lower bound for nonzero δ_E in
the literature (search: cyclicity constant, uniform lower bound, Serre uniformity; Jones; Jones–Lee;
Campagna–Stevenhagen; Akbal–Güloğlu). New here: Theorem 2 (an explicit lower bound in terms of the largest
non-surjective prime only), Corollary 3 and Theorem 5 (uniform constants from the announced statements), and the
entanglement lemma behind them (Lemma 2.2: above the surjectivity threshold, the division field F(E[ℓ]) meets the
compositum of the small division fields only inside an abelian extension of degree ≤ ℓ − 1).

## Weakest step

Theorem 5 over number fields relies on the conditional density theorem over F in the form "δ_{E/F} is the Haar
measure of the set of Frobenius-good elements" (Campagna–Stevenhagen); we use it as stated there and do not re-derive
the sieve. Over Q the corresponding input (Murty 1983) is standard. The constants in Corollary 3 and Theorem 5 are
of course absurdly small; the content is uniformity.

## Open questions

1. CM curves: the image mod ℓ lies in the normaliser of a Cartan subgroup, whose abelianisation is large, and the
   entanglement lemma fails as stated. Is there a uniform lower bound for nonzero δ_E over all CM curves over Q (all
   twists of the 13 CM j-invariants)?
2. Cyclic reduction in arithmetic progressions p ≡ a (mod n) (Akbal–Güloğlu, Jones–Lee): uniform lower bound
   depending only on n?
3. A sharp uniform constant over Q: the minimum of δ_E over non-CM E/Q with Q(E[2]) ≠ Q.

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (alpo.ge/statements_only.tar.gz): ExtendedRiemannHypothesis,
SerreUniformityQuestion. J.-P. Serre (density theorem, criterion, open image theorem); M. R. Murty; A. C. Cojocaru;
F. Campagna and P. Stevenhagen; L. E. Dickson (subgroups of PSL₂); J. B. Rosser and L. Schoenfeld (Mertens bounds);
J. C. Lagarias and A. M. Odlyzko (effective Chebotarev); N. Jones.
