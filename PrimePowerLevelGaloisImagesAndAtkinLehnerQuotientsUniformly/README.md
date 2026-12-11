# Prime-power level Galois images and Atkin–Lehner quotients, uniformly in the degree

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 33 (Serre uniformity, `LargeImageAbove`) and 23 (uniform Mordell count, `Count`), through the package UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree. The derivations are proved. Proposition 5 (where the method stops) is unconditional.

## Question

Serre's uniformity question, in its adelic form, asks for a bound on the index of the image of Galois on E[ℓ^∞] for every ℓ, uniform over non-CM E over fields of degree ≤ d. The announced statement 33 settles all ℓ > P(d) = c·d⁴. For ℓ ≤ P(d) the image mod ℓ^k can a priori be small for large k, in each of the classical maximal-subgroup types:
- Borel;
- split Cartan and its normaliser;
- non-split Cartan and its normaliser;
- ramified-Cartan type.

Which of these do the 41 statements jointly bound, and for which modular curves of composite level does this give the Mazur–Kenku/Galbraith type conclusion?

N_0(d) is as in UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree (class E^11 in d).

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Borel level.** If the image of G_K mod ℓ^k lies in a Borel subgroup (equivalently, E has a K-rational cyclic subgroup of order ℓ^k), then ℓ^k ∣ N_0(d) | PROVED given 33 + 23 |
| Thm 2 | **Split Cartan level.** If it lies in a split Cartan subgroup C_s(ℓ^k), then ℓ^{2k} ∣ N_0(d). If it lies in the normaliser N_s(ℓ^k), then ℓ^{2k} ∣ N_0(2d). The proof is an explicit K-rational cyclic ℓ^{2k}-isogeny E/C_1 → E → E/C_2 | PROVED given 33 + 23 |
| Cor 3 | For [K:Q] ≤ d, the non-cuspidal non-CM K-points of X_split(ℓ^k), X_split^+(ℓ^k) and X_0^+(N) exist only if ℓ^{2k} ∣ N_0(d), ℓ^{2k} ∣ N_0(2d), N ∣ N_0(2d) respectively. For X_0^*(N) (all Atkin–Lehner involutions): only if N ∣ N_0(2^{ω(N)}·d) | PROVED given 33 + 23 |
| Cor 4 | **Over Q: the set of levels N for which X_0^+(N)(Q) has a non-cuspidal non-CM point is finite**, contained in the divisors of N_0(2). For each w, the same holds for X_0^*(N)(Q) with ω(N) = w | PROVED given 33 + 23 |
| Prop 5 | **Where the method stops.** Suppose the image of G_K mod ℓ^k contains the full non-split Cartan C_ns(ℓ^k), or contains a subgroup whose Z/ℓ^k-span is the ring of a ramified quadratic order modulo ℓ^k. Then E has no K-rational cyclic subgroup of order ℓ² (non-split case: not even of order ℓ). Every chain of K-rational ℓ-power isogenies out of E has length ≤ 1 before returning to E up to isomorphism. So the counting argument produces at most two points on any fixed X_H(ℓ^j). The joint statements, used this way, leave exactly the non-split and ramified Cartan types open at small ℓ | PROVED, unconditional |

## Why the statements are needed jointly

As in the parent package: 33 removes every ℓ > P(d), and 23 bounds the length of ℓ-power isogeny chains for ℓ ≤ P(d). Theorem 2 converts a split Cartan structure into one long cyclic isogeny, so it inherits both halves. Corollary 4 needs both halves because composite levels N have small prime factors with large exponents (the content of 23) as well as possibly large primes (the content of 33).

## Corollaries, comparison, prior art

- Over Q, Bilu–Parent–Rebolledo (split Cartan of prime level), Momose (X_0^+(p^r), split Cartan), Galbraith's conjecture for X_0^+(p), Elkies (Q-curves) and Rouse–Sutherland–Zureick-Brown (ℓ-adic images over Q) give much sharper unconditional results. All are cited by name, not opened.
- The new content is uniformity over all fields of degree d, and over Q the finiteness of the full set of exceptional levels N for X_0^+(N), composite N included.
- The earlier package UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity treated prime levels > 16c only.
- Elkies' finiteness question for X_0^*(N) over all N, with ω(N) unbounded, is **not** reached: lifting to X_0(N) costs a field of degree 2^{ω(N)}, and N_0(2^w) grows with w.

## Open questions

1. Non-split and ramified Cartan levels at ℓ ≤ P(d) (Prop 5): a uniform bound would complete the uniform adelic index over degree-d fields. The point count on X_ns^+(ℓ^k) cannot be multiplied by isogenies, so a new idea is needed: a large-image statement at prime-power level, or a uniform Chabauty-type input.
2. X_0^*(N) with ω(N) → ∞.

## Credits

L. Alpöge and coauthor, announced statements (December 2026, statement files only). J.-P. Serre; B. Mazur; M. Kenku; F. Momose; Yu. Bilu, P. Parent, M. Rebolledo; S. Galbraith; N. Elkies; J. Rouse, A. Sutherland, D. Zureick-Brown. Packages of this collection: UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree, UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity.

Proofs: [Proof.md](Proof.md).
