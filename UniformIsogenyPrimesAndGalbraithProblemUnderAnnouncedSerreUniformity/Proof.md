# Proofs

Source: SerreUniformityQuestion.lean, announced by L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); full proof not yet public. Its `Statement` is the conjunction of four clauses:

- `LargeImageAbove (2^2^2^20)`: for every number field F, every elliptic W/F without geometric CM (only integer multipliers for every complex embedding), and every prime p > c·[F:Q]^4 with c = 2^(2^(2^20)), the image of Gal(F̄/F) on W[p] contains SL_2(F_p), and it is all of GL_2(F_p) if p ∤ disc F;
- `StrongUniformity`: the same conclusion for p > 2^2^2^(360[F:Q]² + 13);
- `SerreUniformity`: surjectivity for p > 2^2^(252500·2^[F:Q] + 8)·(2 + log₂|disc F|)^120 with p ∤ disc F;
- `SerreUniformityRatAbove (2^2^161)`: surjectivity over Q for p > 2^2^161.

Throughout, "non-CM" means the Lean predicate, which is equivalent to End_{F̄}(E) = Z. We write c = 2^(2^(2^20)).

## 0. Redundancy among the clauses

**Prop 0.** StrongUniformity follows from LargeImageAbove. SerreUniformity follows from LargeImageAbove when [F:Q] ≥ 3, and from RatAbove when F = Q.

*Proof.* The two clauses have identical conclusions. Since 2^2^2^(360d² + 13) ≥ 2^2^2^373 > c·d^4 for all d ≥ 1, the threshold of StrongUniformity is larger. For d ≥ 3, 252500·2^d + 8 ≥ 2 020 008 > 2^20, and 2^2^(252500·2^d + 8) exceeds c·d^4 by a margin that grows doubly exponentially in 2^d. For d = 1, 2^2^505008 > 2^2^161. ∎

So the content of SerreUniformity beyond the others is confined to quadratic fields.

## 1. Theorem 1 (uniform isogeny primes)

**Theorem 1.** Let [F:Q] ≤ d, let E/F be non-CM, and let p > c·d^4 be prime. Then E[p] is an irreducible F_p[G_F]-module. In particular E has no F-rational cyclic subgroup of order p, no F-rational p-isogeny and no F-rational point of order p. This holds also when p | disc F.

*Proof.* c·[F:Q]^4 ≤ c·d^4 < p, so LargeImageAbove gives SL_2(F_p) ⊆ image. SL_2(F_p) acts transitively on the p + 1 lines of F_p², so no line is stable. ∎

## 2. Theorem 2 (modular curves of bounded degree)

**Theorem 2.** Let p > c·d^4 and let H ⊆ GL_2(F_p) be a subgroup with −I ∈ H and SL_2(F_p) ⊄ H. Every point of degree ≤ d on X_H is a cusp or a CM point. This applies to X_0(p), X_sp^+(p), X_ns^+(p), X_{S4}(p) and their covers. If N has a prime factor p > c·d^4, every point of degree ≤ d on X_0(N) or X_1(N) is a cusp or a CM point.

*Proof.* Let x be a non-cuspidal point with residue field F, [F:Q] ≤ d, and j(x) ≠ 0, 1728 (otherwise x is CM). Since −I ∈ H, the moduli interpretation gives an elliptic E/F with j(E) = j(x) and ρ_{E,p}(G_F) contained in a conjugate of H (Deligne–Rapoport; see Zywina, *On the possible images of the mod ℓ representations*, §2). If E were non-CM, Theorem 1 would give SL_2(F_p) inside the image, contradicting SL_2 ⊄ H. For level N, map X_0(N) → X_0(p) and X_1(N) → X_0(p); the degree of the image point is at most the degree of x. ∎

**Corollary 2a (Galbraith's problem for large primes).** For every prime p > 16c, X_0^+(p)(Q) consists of the cusp and CM points.

*Proof.* Let x ∈ X_0^+(p)(Q) be non-cuspidal. Its fibre in X_0(p) consists of non-cuspidal points of degree ≤ 2, because both cusps of X_0(p) lie over the one cusp of X_0^+(p). Take y in the fibre. If x were non-CM, y would be non-CM: w_p sends E to an isogenous curve, and CM is an isogeny invariant. Theorem 2 with d = 2 then gives a contradiction. ∎

Galbraith conjectured that the exceptional rational points of X_0^+(p) occur only for p ∈ {73, 103, 137, 191, 311}. Quadratic Chabauty (Balakrishnan–Dogra–Müller–Tuitman–Vonk, Adžaga et al.) verified this for genus ≤ 6. Arul–Müller note that the large-p statement is beyond current methods. Corollary 2a supplies the large-p statement with an explicit threshold. The announced EffectiveMordell statements make each remaining X_0^+(p) with genus ≥ 2 and p ≤ 16c a finite computation. So the full conjecture is reduced to a finite, astronomically long check.

**Corollary 2b (Q-curves).** Let ω(N) be the number of prime factors of N. If N has a prime factor p > c·16^{ω(N)}, then X_0^*(N)(Q) = X_0(N)/W(N) consists of cusps and CM points. *Proof:* the fibre over a rational point has points of degree ≤ |W(N)| = 2^{ω(N)}. Apply Theorem 2 with d = 2^{ω(N)}. ∎

**Corollary 2c (quadratic fields).** Over all quadratic fields together, the non-CM isogeny primes lie in [2, 16c]. This is the strong-uniformity question for d = 2 in the sense of Banwait–Derickx et al., arXiv 2302.08350.

## 3. Theorem 3 (two-sided threshold)

Let T(d) be the largest prime p such that some non-CM elliptic curve over some field of degree ≤ d has a rational p-isogeny.

**Theorem 3.** (a) Unconditionally, T(d) ≥ max{p prime : p ≤ 12d − 13}, so T(d) ≥ (12 − o(1))d. (b) Conditionally on LargeImageAbove, T(d) ≤ c·d^4.

*Proof of (a).* g = g(X_0(p)) ≤ (p + 1)/12. The cusp ∞ is rational, and Riemann–Roch gives ℓ((g+1)∞) ≥ 2. So there is f ∈ Q(X_0(p)) of degree m ≤ g + 1 ≤ (p + 13)/12 ≤ d. X_0(p) is geometrically irreducible, so Q(X_0(p))/Q(f) is a degree-m extension. By Hilbert irreducibility, infinitely many t ∈ Q have f^{-1}(t) a single closed point of degree m. Only finitely many t have fibres meeting cusps or CM points of degree ≤ m (finitely many singular moduli of degree ≤ m). Any other such point gives a non-CM E over a field of degree m ≤ d with a rational p-isogeny. The asymptotic follows from the prime number theorem. (b) is Theorem 1. ∎

## 4. Theorem 4 (large Galois orbits of isogeny points, uniform in the height)

**Theorem 4.** If j_1, j_2 are j-invariants of non-CM elliptic curves over Q̄ linked by a cyclic N-isogeny, then [Q(j_1, j_2):Q] ≥ (P(N)/c)^{1/4}, where P(N) is the largest prime factor of N.

*Proof.* The pair comes from a point x = (E, C) of Y_0(N). For non-CM E, x is determined by (j(E), j(E/C)). Suppose E/C ≅ E/C'. Then the composite of the dual of φ', the isomorphism ι and φ is an endomorphism of degree N². In End(E) = Z it equals ±N. Cancelling the dual of φ' gives ιφ = ±φ', so C = C'. The map x ↦ (j_1, j_2) is Galois-equivariant and injective on non-CM points, so the residue field of x is Q(j_1, j_2). Apply Theorem 2. ∎

Unconditional lower bounds of this kind either fix j (Serre's open image theorem) or depend on the height (Masser–Wüstholz). Theorem 4 is independent of both. It is the "large Galois orbits" input of the Pila–Zannier strategy for isogeny points.

## 5. Theorem 5 (computable exceptional sets)

Let Exc(F) be the set of primes p such that some non-CM E/F has ρ_{E,p}(G_F) ⊉ SL_2(F_p).

**Theorem 5.** Conditionally on LargeImageAbove and the announced EffectiveMordell, Exc(F) ⊆ [2, c[F:Q]^4] for every number field F. It is computable from F together with an oracle returning F-points (finite list, or "infinite") for a fixed finite list Λ of genus-one modular curves X_H(p) (independent of F). Over Q: Exc(Q) ⊆ {2, 3, 5, 7, 11, 13, 17, 37} ∪ {37 < p ≤ 2^2^161 : X_ns^+(p)(Q) has a non-CM point}, and deciding the second set is a finite computation.

*Proof.* By Dickson, a subgroup of GL_2(F_p) not containing SL_2(F_p) lies in a Borel, a normaliser of a split or non-split Cartan, or an exceptional group (projective image A_4, S_4, A_5). After adjoining scalars, each contains −I. So p ∈ Exc(F) iff one of these finitely many X_H(p), each defined over a subfield of Q(ζ_p), has a non-cuspidal non-CM F-point (Theorem 2's moduli argument).

For p ≤ c[F:Q]^4 and each H:
- Genus ≥ 2: X_H(F) is finite and computable by the announced effective Mordell. The CM test is decidable.
- Genus 0: decide whether X_H(F) ≠ ∅ (Hasse–Minkowski, effective). If it is non-empty, X_H ≅ P^1_F has infinitely many points, all but finitely many non-CM, so p ∈ Exc(F).
- Genus 1: these occur only for finitely many pairs (p, H), since the genus of each family tends to ∞ with p. Use the oracle.

Over Q: by Mazur, a non-CM E/Q has a rational p-isogeny only for p ∈ {2, 3, 5, 7, 11, 13, 17, 37} (the isogeny primes 19, 43, 67, 163 occur only for CM curves). Bilu–Parent–Rebolledo (p ≥ 11, p ≠ 13) and Balakrishnan–Dogra–Müller–Tuitman–Vonk (p = 13) exclude split Cartan normalisers. Serre excludes exceptional images for p > 13. RatAbove covers p > 2^2^161. Each X_ns^+(p) with p ≥ 13 has genus ≥ 3, so the announced effective Mordell decides it. ∎

## 6. Self-check

- *Fidelity.* LargeImageAbove is stated for every number field with the explicit bound c·[F:Q]^4. Its SL_2 clause has no hypothesis p ∤ disc F, and Theorem 1 uses only that clause.
- *Moduli step.* For −I ∈ H and j ≠ 0, 1728, a point of X_H over F is represented by some E/F, possibly after a quadratic twist, which preserves "image ⊆ H". This is standard, but it is the weakest step in Theorems 2 and 5, together with the bookkeeping of fields of definition of X_H inside Q(ζ_p).
- *What is not claimed.* No bound on prime-power isogeny degrees ℓ^e for small ℓ: the announcement speaks only about mod-p images. No uniform bound on the index of the adelic image.
