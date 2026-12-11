# Uniform adelic Galois index over fields of bounded degree, at every level

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 33 (Serre uniformity, `LargeImageAbove`) and 20 (effective Faltings, `OffCosetsWith`). Theorem A uses 33 only and is ineffective; Theorem B uses 33 + 20 jointly and is computable. The derivations are proved. Lemmas 1–4 are unconditional.

## Question

The package PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly bounded Borel and split Cartan levels over fields of degree ≤ d from 33 + 23, and proved that its isogeny-chain method stops at non-split and ramified Cartan levels ℓ^k with ℓ ≤ c·d⁴: a non-split structure produces at most two points on any fixed modular curve, so a point count cannot see the depth k. Does the conjunction bound the full adelic index uniformly over fields of degree ≤ d (Serre's uniformity question at all levels)?

## Results

Notation: E/K non-CM (no geometric CM), [K:ℚ] ≤ d, G = ρ_E(G_K) ⊆ GL₂(Ẑ). P(d) = c·d⁴ with c = 2^2^2^20 the constant of 33; S = S(d) = {primes ℓ ≤ P(d)}; G_S = image in GL₂(ℤ_S), ℤ_S = ∏_{ℓ∈S} ℤ_ℓ.

| # | Statement | Status |
|---|---|---|
| Thm A | There is I(d) < ∞ with [GL₂(Ẑ) : ρ_E(G_K)] ≤ I(d) for every non-CM E over every field of degree ≤ d | PROVED given 33 (ineffective) |
| Thm B | I(d) is computable: I(d) ≤ d·(∏_{ℓ∈S} ℓ)^{12}·I_S(d)^{6|S|} with I_S(d) ≤ max(458 d², 2d·Λ(d, H_d)), where H_d is a computable height bound produced by 20 and Λ is Lombardo's explicit index function | PROVED given 33 + 20 |
| Cor C | **All Cartan types at all small primes.** If G mod ℓ^k lies in the normaliser of a non-split Cartan, then ℓ^{2k−1}(ℓ−1) ≤ 2I(d). Ramified-Cartan normalisers, split Cartans and Borels obey the same type of bound. So the non-split and ramified cells left open by the isogeny-chain method are closed | PROVED given 33 (+20 for explicit k) |
| Cor D | Over ℚ the index is bounded by a computable I(1) given 33 + 14 (effective Mordell replaces 20 when d = 1) | PROVED given 33 + 14 |
| Lemma 1 | (unconditional) Fixed finite S: the S-adic index of non-CM E over fields of degree ≤ d is uniformly bounded (ineffective). The proof is a decreasing-chain argument on modular curves of large gonality | PROVED (Arai / Cadoret–Tamagawa type; our proof is self-contained) |
| Lemma 2 | (unconditional) Open H ⊆ GL₂(ℤ_ℓ) of index ≤ I contains 1 + ℓ^a M₂(ℤ_ℓ) with a ≤ 2 + log_ℓ I | PROVED |
| Lemma 3 | (unconditional) For a ≥ 1 the closed commutator subgroup of 1 + ℓ^a M₂(ℤ_ℓ) is SL₂(ℤ_ℓ) ∩ (1 + ℓ^{2a} M₂(ℤ_ℓ)), for every ℓ including 2 | PROVED |
| Lemma 4 | (unconditional) If x + B ⊆ W_e(X) for an abelian subvariety B ≠ 0, then gon(X) ≤ 2e | PROVED (Abramovich–Harris lemma; proof included) |

## Why the statements are needed jointly

- **33** removes every prime ℓ > P(d): there the mod-ℓ image contains SL₂(F_ℓ), hence the ℓ-adic image contains SL₂(ℤ_ℓ), and a Goursat argument removes the whole tail ∏_{ℓ>P(d)} at once. Without it, infinitely many primes remain. Lemma 1 bounds each fixed finite set of primes, but not all primes together; that is exactly Serre's uniformity question.
- **20** makes the small-prime part computable. Lemma 1 is ineffective because the finiteness of degree-≤d points on a modular curve of gonality > 2d comes from Faltings' theorem on W_e ⊆ Pic^e. Statement 20 gives a height bound for every point of W_e(F) that does not lie in a translate of an infinite subgroup inside W_e. Lemma 4 says there is no such translate once gon > 2d.
- **23 is not enough.** Uniform counting bounds the number of points on one curve over one field. It cannot bound the depth k of a non-split structure, because a curve with deep non-split image contributes a bounded number of points to every fixed X_H (Prop 5 of PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly), and the curves with ever deeper images may live over ever different fields. The degree-uniform finiteness used here is finiteness across all fields of degree ≤ d at once, which counting does not give.

Neither 33 nor 20 alone gives Theorem B: 33 alone gives only the ineffective Theorem A, and 20 alone gives computable bounds for each fixed finite set of primes only.

## Corollaries and comparison

- Theorem A over ℚ was noted as a plausible adaptation of Zywina's argument (arXiv 1508.07663, Thm 1.3) in the earlier crossover catalogue, where it was left unchecked. Here it is proved over every field of bounded degree, with the non-split levels included.
- Corollary C answers the open question 1 of PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly: non-split and ramified Cartan levels at small ℓ are uniformly bounded. The mechanism is not an isogeny chain but gonality plus finiteness of bounded-degree points.
- Consequences for torsion over K^ab and for degrees of torsion fields are in UniformTorsionOverAbelianClosuresOfBoundedDegreeFields. The classification consequences (Mazur's Program B) are in EffectiveProgramBForGaloisImagesUnderAnnouncedStatements.
- The bound is an iterated tower and is far from the conjectured size (index ≤ 1536 over ℚ in Zywina's conjecture; cited by name).

## Prior art

K. Arai (uniform lower bound for ℓ-adic Galois images over fields of bounded degree) and A. Cadoret–A. Tamagawa (uniform open image for one-parameter families) prove the fixed-ℓ statement ineffectively. Both are cited by name, not opened. D. Abramovich, gonality of modular curves (arXiv alg-geom/9609012, Thm 0.1, opened; §2 records the Faltings + Abramovich–Harris + Frey step). D. Lombardo, explicit adelic index (arXiv 1403.3813, Thm 1.1, opened). J.-P. Serre (open image theorem; lemma on lifting SL₂ from F_ℓ to ℤ_ℓ for ℓ ≥ 5). D. Zywina (arXiv 1508.07663). The derivation that "Serre uniformity at large primes + gonality/Faltings at small primes gives a uniform adelic bound over degree-d fields" may well be folklore. What is new here: it is written out with the Goursat step and the commutator level bound, and made computable via 20.

## Open questions

1. Is there a joint route with a non-tower bound? The tower enters through 20 (Ack(17)) and through Lombardo's constants.
2. Elkies' question for X_0^*(N) with ω(N) unbounded is still not reached. A point of X_0^*(N)(ℚ) lifts only to a field of degree up to 2^{ω(N)}, while every degree-uniform bound here is a tower in the degree, and N is at least the primorial of ω(N).
3. Abelian varieties of dimension ≥ 2: there is no large-image statement among the 41, so there is no analogue of the 33 step.

## Credits

L. Alpöge and coauthor, announced statements (December 2026, statement files only). J.-P. Serre; K. Arai; A. Cadoret, A. Tamagawa; D. Abramovich; J. Harris; G. Frey; G. Faltings; D. Lombardo; E. Gaudron, G. Rémond; D. Zywina. Packages of this collection: PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly, UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree.

Proofs: [Proof.md](Proof.md).
