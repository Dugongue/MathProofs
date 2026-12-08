# Existence of an elliptic curve with given conductor is in NP: proofs

Written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.

Announced inputs (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public), in the form recorded in our catalogue of the drop:

- (SZ) SzpiroConjecture.OverRationals: for every n ≥ 1, ε = 1/(n + 6), K = tower(3, 12n + 150), and every globally minimal integral Weierstrass model over Z with conductor N: max(|c_4|³, c_6², 1728|Δ|) ≤ B¹², B = 6(K(36N)^{1+ε})^{1/(2(1−5ε))}.
- (GO) GenusOneFibresHaveShortIntegralPoints, Result 1 (from EffectiveMordell, CurveHeights.Plane): integral points of y² = f(x), f ∈ Z[x] cubic with nonzero discriminant, satisfy log max(|x|, |y|) ≤ C_0(1 + H(f)).
- (BS) ClassGroupsAndFields, through Brumer–Silverman (EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds, Theorems 1–2): the number of E/Q of conductor N is ≤ C_ε N^ε; the number with good reduction outside a set S of primes is ≤ C_ε N_S^ε, N_S = Π_{p∈S} p.

Standard facts used. (K) Kraus (1989): integers c_4, c_6 with c_4³ − c_6² = 1728Δ ≠ 0 are the invariants of an integral Weierstrass model iff v_3(c_6) ≠ 2 and either c_6 ≡ −1 (mod 4), or v_2(c_4) ≥ 4 and c_6 ≡ 0 or 8 (mod 32); the model is then given by explicit polynomial formulas of bounded degree in c_4, c_6 with bounded denominators, normalised so that a_1, a_3 ∈ {0, 1}, a_2 ∈ {−1, 0, 1} (Cremona, *Algorithms for modular elliptic curves*, §3.2). (M) A model is minimal at p ≥ 5 iff not (p⁴ | c_4 and p⁶ | c_6); at p = 2, 3 minimality is decided by (K) applied to (c_4/p⁴, c_6/p⁶). Q has class number 1, so every E/Q has a global minimal model, and the reduced minimal model (normalised as in (K)) is unique in its Q-isomorphism class. (O) Ogg's formula f_p = v_p(Δ_min) + 1 − m_p; for p ≥ 5, f_p = 0 if p ∤ Δ_min, 1 if p | Δ_min and p ∤ c_4 (minimal model), 2 otherwise.

## 1. Minimal discriminant

**Theorem 1.** ELLDISC = {Δ : some E/Q has minimal discriminant Δ} is in NP (from the announced EffectiveMordell).

*Proof.* If E has minimal model with invariants c_4, c_6 and discriminant Δ, then (X, Y) = (c_4, c_6) is an integral point on Y² = X³ − 1728Δ, a Weierstrass cubic with nonzero discriminant. By (GO), log max(|c_4|, |c_6|) ≤ C_0(1 + log(1728|Δ|)). Certificate: (c_4, c_6) and the factorisation of Δ (with prime certificates). Verifier: check c_4³ − c_6² = 1728Δ, Kraus's conditions (K) (an integral model exists), and minimality (M) at each prime p with p¹² | Δ (all such p appear in the factorisation). All checks are polynomial. ∎

## 2. Conductor

**Lemma 2.1 (size).** Every E/Q of conductor N has a reduced minimal model with log max|a_i| ≤ 12 log N + c_0, c_0 absolute.

*Proof.* Apply (SZ) with n = 1: ε = 1/7, exponent 1/(2(1 − 5/7)) = 7/4, so B = 6K^{7/4}(36N)², B¹² = 6¹²K²¹(36N)²⁴. Hence log|c_4| ≤ 8 log N + O(log K) and log|c_6| ≤ 12 log N + O(log K). The reduced model's a_i are polynomials of bounded degree in c_4, c_6 with bounded denominators, and their sizes are at most those of c_4 (for a_4) and c_6 (for a_6) up to absolute factors (a_4 ≈ −c_4/48, a_6 ≈ −c_6/864 plus lower-order terms in a_1, a_2, a_3 ∈ {−1, 0, 1}). ∎

The constant c_0 = O(log K) = O(tower(3, 161)) is absolute but astronomically large.

**Theorem 2.** ELLCOND = {N : some E/Q has conductor N} is in NP (from the announced Szpiro statement).

*Certificate.* A reduced Weierstrass model (a_1, …, a_6) of the size in Lemma 2.1, and the factorisation N = Π p^{f_p} with prime certificates.

*Verification.*
1. Compute b_2, b_4, b_6, b_8, c_4, c_6, Δ; check Δ ≠ 0.
2. Check minimality at each p | N by (M), and that every prime dividing Δ divides N: divide Δ by the primes of N as long as possible and check that ±1 remains.
3. For p | N, p ≥ 5: compute f_p by (O) and compare with v_p(N).
4. For p ∈ {2, 3} dividing N: run Tate's algorithm on the model over Z_p. Every step is a change of coordinates by integers < p or a test of divisibility, and every root that the algorithm needs (singular point mod p, double or triple roots of auxiliary polynomials mod p) lies in F_p and is found by trying the p elements. The number of steps is O(v_p(Δ)) = O(log|Δ|). The algorithm returns the Kodaira type, hence m_p, and f_p = v_p(Δ) + 1 − m_p (Ogg; at p = 2, 3 Ogg's formula holds as proved by Ogg and Saito). Compare with v_p(N). If 2 ∤ N or 3 ∤ N, step 2 already guarantees good reduction there (minimal model, p ∤ Δ).
All steps are deterministic and polynomial in the certificate length.

*Completeness.* If E has conductor N, its reduced minimal model satisfies Lemma 2.1, its minimal discriminant has prime support exactly the bad primes, all dividing N, and the conductor exponents match. *Soundness.* An accepted certificate is an elliptic curve whose bad primes divide N (step 2, with the model minimal at those primes and Δ coprime to all other primes, so good reduction elsewhere) and whose conductor exponents equal those of N. ∎

## 3. Counting and listing

**Theorem 3.** (a) #ELL: N ↦ #{E/Q of conductor N}/≅ is in #P. (b) #ELL(N) ≤ C_ε N^ε (from the announced class-group bounds, via Brumer–Silverman). (c) For every ε > 0 the list of all reduced minimal models of conductor N can be computed in time 2^{εn}·poly(n) with an NP oracle, n = log₂ N.

*Proof.* (a) The witnesses of Theorem 2 with the model reduced and minimal at every prime, and the factorisation written in canonical increasing order, are in bijection with isomorphism classes (uniqueness of the reduced minimal model; uniqueness of prime factorisation). (b) is (BS). (c) Order models lexicographically by (a_1, …, a_6) in the size range of Lemma 2.1. The NP set {(N, v): some reduced minimal model of conductor N is lexicographically > v} allows binary search for the successor of v with O(n) queries of polynomial length. Iterating from v = −∞ lists all #ELL(N) ≤ C_ε 2^{εn} models. ∎

## 4. Variants

**Theorem 4.** In NP, with the same certificates: (i) ELLCOND_| = {N : some E/Q has conductor dividing N}; (ii) GOOD_S = {N : some E/Q has good reduction at every p ∤ N}; and the number of curves in (ii) is ≤ C_ε N^ε.

*Proof.* (i): verify f_p ≤ v_p(N) instead of equality; the size bound of Lemma 2.1 holds with N replaced by the conductor N' | N. (ii): the conductor N' of such a curve divides 2⁸·3⁵·Π_{p | N, p ≥ 5} p², so log N' ≤ 2 log N + O(1), and Lemma 2.1 applies to N'; verification as in (i) without the exponent comparison. The count is (BS) with N_S = rad(N) ≤ N. ∎


## 5. What remains open

- coNP: a refutation of "conductor N" must exclude all discriminants Δ supported on the primes of N with |Δ| ≤ κN^{6+ε} (there are N^{o(1)} of them, superpolynomially many in log N) and all integral points of each Mordell curve Y² = X³ − 1728Δ. No short certificate is known. Modular symbols give a coNP-type certificate only of length poly(N).
- Lower bounds: ELLCOND has at most C_ε N^ε witnesses per instance; this does not by itself rule out NP-hardness. Whether ELLCOND is in P given the factorisation of N is open.

References. L. Szpiro; G. Frey; A. Brumer and J. H. Silverman, The number of elliptic curves over Q with conductor N (1996); A. Kraus, Quelques remarques à propos des invariants c_4, c_6 et Δ d'une courbe elliptique (1989); J. E. Cremona, Algorithms for modular elliptic curves (1997); J. Tate, Algorithm for determining the type of a singular fiber (1975); A. P. Ogg (1967); T. Saito (1988); R. von Känel, Modularity and integral points on moduli schemes (arXiv 1310.7263); announced statements of L. Alpöge and coauthor (December 2026).
