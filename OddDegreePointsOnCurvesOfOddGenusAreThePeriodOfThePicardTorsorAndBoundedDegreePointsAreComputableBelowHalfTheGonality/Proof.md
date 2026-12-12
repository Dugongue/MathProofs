# Odd-degree points on curves of odd genus are the period of the Picard torsor, and bounded-degree points are computable below half the gonality

Status: written proof, not independently audited. §3 uses the confirmed effective Faltings statement of Alpöge et al.

## 0. Setting

K is a number field, p a prime, and K_(p) a Sylow p-field of K. C is a smooth projective geometrically integral curve over K of genus g, with Jacobian J. Put

- β = β_C ∈ H¹(K, J), the class of the J-torsor Pic¹_C;
- Pic^d_C, the torsor of class dβ;
- per(C), the order of β;
- ind(C), the gcd of the degrees of closed points.

We use these facts from the companion Sylow-field packages:
- (L1) finite subextensions of K_(p)/K have degree prime to p, and finite extensions of K_(p) have p-power degree;
- (TA) a variety has a K_(p)-point iff it has a closed point of degree prime to p;
- (BrS) every central simple algebra over K_(p) has p-power index (TorsorsSeveriBrauer…, Theorem 3(1), applied over a finite subfield of definition).

## 1. A torsor lemma for every commutative group

**Lemma 1.1.** Let G be a smooth commutative algebraic group over K and α ∈ H¹(K, G), with α = α_p + α_{p′} its decomposition into p-primary and prime-to-p parts. (H¹ is torsion: α dies over a finite extension, so cor∘res kills it by a degree.) Then res_{K_(p)} α = 0 ⟺ α_p = 0. So a G-torsor with class of p-power order is in Spr_p(K).

*Proof.* H¹(K_(p), G) is p-primary: it is lim H¹(P/U, G(K̄)^U) over open normal U of the pro-p group P = G_{K_(p)}, and each term is killed by the p-power |P/U|. So res α_{p′} = 0. If res α_p = 0, then α_p dies over some finite M ⊂ K_(p). Since cor∘res = [M:K] is prime to p by (L1), α_p = 0. ∎

This extends Theorem 2 of the torsor package from semiabelian varieties to all commutative groups, in particular tori.

## 2. The period theorem

**Theorem 2.1.** Suppose g ≥ 1, and either p is odd or g is odd. Then

  C(K_(p)) ≠ ∅ ⟺ β_p = 0 ⟺ p ∤ per(C).

So p ∤ ind(C) ⟺ p ∤ per(C), and ind(C) and per(C) have the same prime divisors, except possibly 2 when g is even.

*Proof.* Choose d ≥ 2g − 1 with p ∤ d and p ∤ (d − g + 1). Such a d exists:
- for p odd, avoid the two residues 0 and g − 1 mod p;
- for p = 2, take d odd; then d − g + 1 is odd because g is odd.

(⇒) C(K_(p)) ≠ ∅ gives Pic^d_C(K_(p)) ≠ ∅. So res(dβ) = 0, and by Lemma 1.1 dβ_p = 0. Since d is prime to p, β_p = 0.

(⇐) If β_p = 0, then (dβ)_p = 0, so by Lemma 1.1 there is a point y ∈ Pic^d_C(K_(p)). Since d ≥ 2g − 1, the Abel–Jacobi map Sym^d C → Pic^d_C is a Brauer–Severi scheme of relative dimension d − g. Its fibre over y is a Brauer–Severi variety over K_(p) of dimension d − g. Its class has index dividing d − g + 1, and by (BrS) that index is a power of p. Since p ∤ (d − g + 1), the class is trivial. So the fibre is ℙ^{d−g} and has a K_(p)-point, which is an effective K_(p)-divisor D of degree d.

The closed points of D over K_(p) have p-power degrees by (L1), and Σ n_i deg x_i = d is prime to p. So some x_i has degree 1, and C(K_(p)) ≠ ∅.

The last equivalence is the definition of the p-part of the order. The statement about ind follows from (TA). ∎

**Corollary 2.2 (odd-degree points as a K-point problem on a Jacobian torsor).** Let g be odd. Compute any closed point of C (search terminates), of degree N, and let N′ be the odd part of N. Then

  C has a point of odd degree ⟺ Pic^{N′}_C(K) ≠ ∅.

The torsor Pic^{N′}_C has class N′β, of 2-power order. It is therefore a Springer torsor, and its K-points are its K_(2)-points.

*Proof.* per(C) | N because N·β is the class of Pic^N_C, which has the K-point [x]. So N′ kills β_{2′}, and N′β = N′β₂. Since N′ is odd, N′β = 0 ⟺ β₂ = 0. Apply Theorem 2.1 with p = 2. ∎

A model of Pic^{N′}_C is computable. Over a finite Galois L/K where C has a point P₀, Pic^{N′}_{C_L} ≅ J_L via translation by N′P₀, and the descent datum is the explicit cocycle σ ↦ N′(σP₀ − P₀). Galois descent of a projective variety with an explicit linearised descent datum is effective.

So, for curves of odd genus, odd-degree points are exactly the 2-primary period problem for the Picard torsor:
- decidable once the finitely many local conditions are settled and membership in Ш(J/K)[2^∞] is decidable;
- in particular decidable if Ш(J/K)[2^∞] is finite. This finiteness is not among the confirmed statements and is not assumed.

**Remark 2.3 (even genus, p = 2).** The proof breaks exactly here. For d odd, d − g + 1 is even, and the Brauer class δ(y) ∈ Br(K_(2)) of a fibre may be nonzero. The equivalence then holds only up to that 2-primary Brauer obstruction, which is the global analogue of Lichtenbaum's local phenomenon "ind = 2·per". The canonical class (degree 2g − 2) shows that p ∤ 2g − 2 ⇒ C(K_(p)) ≠ ∅ for every g ≥ 1. So for odd p the theorem has content only when p | g − 1.

## 3. Bounded-degree points are computable below half the gonality

**Theorem 3.1.** Let g ≥ 2 and d ≥ 1, and suppose the geometric gonality gon(C_{K̄}) exceeds 2d. Then the set of closed points of C of degree ≤ d is finite and computable from C, uniformly in K. In particular "C has a point of odd degree ≤ d" is decidable on such curves.

*Proof.* Fix e ≤ d. Since gon > 2d ≥ e, no effective divisor of degree e moves in a pencil, so the Abel–Jacobi map Sym^e C → Pic^e_C is a closed embedding with image W_e.

*No cosets.* Suppose W_e contained a translate x + B of a positive-dimensional abelian subvariety B over K̄. Then for b ∈ B both x + b and x − b lie in W_e. So the class 2x contains the positive-dimensional family {D_{x+b} + D_{x−b}} of effective divisors of degree 2e, which gives a g¹_{2e} with 2e ≤ 2d < gon, a contradiction (Abramovich–Harris).

*Effective Faltings.* Compute a finite extension L where C has a point P₀. Translation by eP₀ identifies Pic^e_{C_L} with J_L, carrying W_e to a closed subvariety X ⊂ J_L. Charts and addition laws for J_L of bounded degree are computable. The confirmed statement EffectiveFaltings (alternative "OffCosetsWith") says that every L-point of X either lies on a translate of an infinite subgroup contained in X, or has logarithmic height at most an explicit bound in g, [L:ℚ], disc L and the heights of the equations. The first alternative is excluded: the Zariski closure of such a translate is a coset of a positive-dimensional algebraic subgroup, whose identity component is an abelian subvariety. So X(L) is a finite set of explicitly bounded height. By Northcott it can be enumerated and checked. The K-rational effective divisors of degree e are the Galois-invariant ones among these.

Each such divisor splits into closed points. Collecting over e ≤ d gives all closed points of degree ≤ d. Gonality over K̄ is computable, since the Brill–Noether loci W¹_k are given by computable determinantal equations and their nonemptiness over K̄ is decidable by elimination. ∎

**Contrast.** Points of large degree always exist when the degree is a large multiple of ind(C). A K-rational divisor of degree n ≥ 2g + 1 moves in a very ample complete linear system whose incidence correspondence is geometrically irreducible, so Hilbert irreducibility gives a closed point of degree n. So the unbounded odd-degree problem is the index problem of §2, while every bounded window below gon/2 is decidable. Theorem 3.1 does not cover windows d ≥ gon/2, where W_d may contain abelian cosets and the K-points of those cosets need Mordell–Weil data.

## 4. The genus-one 2-primary layer embeds into odd-degree points on curves of odd genus

**Theorem 4.1.** Let GO^{(2)}(K) be the genus-one curves C/K with C(K_(2)) ≠ ∅ (equivalently, 2 ∤ per C). There is a computable map C ↦ C′, where C′ is a curve of odd genus ≥ 5 with a degree-3 map C′ → C, such that

  C(K_(2)) ≠ ∅ ⟺ C′ has a closed point of odd degree.

*Proof.* Let h ∈ K(C) be nonconstant, of degree m ≥ 2. Choose c₁ ≠ c₂ ∈ K that are not branch values of h, and put f = (h − c₁)/(h − c₂). Then f has m simple zeros and m simple poles. Let C′ be the smooth projective model of z³ = f. It is geometrically integral, since f is not a cube. Riemann–Hurwitz for the cyclic triple cover, totally ramified at the 2m zeros and poles of f, gives 2g(C′) − 2 = 2·2m, so g(C′) = 2m + 1 is odd and ≥ 5.

(⇐) A point of C′ of odd degree maps to a point of C whose degree divides it, hence is odd.

(⇒) Let x ∈ C(K_(2)). The fibre of C′ → C over x is a K_(2)-scheme of degree 3. Its closed points have 2-power degrees summing (with multiplicities) to 3, so one has degree 1. ∎

**Corollary 4.2.** For curves of odd genus over K:

  GO^{(2)}(K) ≤_m {odd-degree points on curves of odd genus} ≤_m {K-points on Jacobian torsors of 2-power class} ⊆ Spr₂(K).

Both reductions are uniform in K. By the companion package OddDegreePointsOverTheRationalsComputeMordellWeilRanksOfAbelianVarietiesOverEveryNumberField, the first problem already computes Mordell–Weil ranks of all elliptic curves over K. So any algorithm for odd-degree points on curves of genus ≥ 5 computes elliptic ranks over K.

The effective Mordell statements (Alpöge 14–18) make C(K) computable for every curve of genus ≥ 2. Theorem 4.1 shows that this computability does not extend from K to K_(2): the odd-degree problem on curves of genus ≥ 5 is at least as hard as the 2-primary genus-one layer.

## 5. Summary over every number field

| problem on curves C/K | status |
|---|---|
| C(K), g ≥ 2 | computable (effective Mordell) |
| points of degree ≤ d, gon > 2d | finite, computable (Theorem 3.1, effective Faltings) |
| C(K_(p)), p ∤ 2g − 2 | always nonempty |
| C(K_(p)), p odd or g odd | ⟺ p ∤ per(Pic¹_C): p-primary Ш(J) period problem (Theorem 2.1) |
| C(K_(2)), g even | period problem plus a 2-primary Brauer obstruction (Remark 2.3), open |
| odd-degree points, g odd ≥ 5 | ≥_m GO^{(2)}(K) ≥_T elliptic ranks over K (Corollary 4.2) |

## References

S. Lang, J. Tate (1958); S. Lichtenbaum, Duality theorems for curves over p-adic fields (1969); P. L. Clark (period–index for curves); D. Abramovich, J. Harris, Abelian varieties and curves in W_d(C) (1991); G. Frey, Curves with infinitely many points of fixed degree (1994); G. Faltings (1991). Alpöge et al. (Dec 2026, confirmed): EffectiveFaltings and the effective Mordell statements. M. Bhargava, A. Burungale, arXiv 2612.08971, for the surrounding programme. Companion packages: SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals; TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot; OddDegreePointsOverTheRationalsComputeMordellWeilRanksOfAbelianVarietiesOverEveryNumberField.
