# Zero-cycles of degree one lie above every Sylow-field problem, and Chern numbers prime to p force points

Status: written proof, not independently audited. Corollary 5.2 is a sketch that relies on standard effectivity of descent.

## 0. Setting

K is a number field. For a nonempty K-variety X (a K-scheme of finite type), ind(X) is the gcd of the degrees of its closed points. Equivalently, ind(X)·ℤ is the image of the degree map on zero-cycles Z_0(X) → ℤ, and also on CH_0(X), since rational equivalence preserves degree on proper X. X has a **zero-cycle of degree 1** iff ind(X) = 1. Write Z1(K) for the set of such X (systems given by equations). K_(p) is a Sylow p-field of K. From the companion packages:

- **(TA)** X(K_(p)) ≠ ∅ iff p ∤ ind(X) (for nonempty X);
- **(D)** H10_K(K_(p)) ≤_m H10_ℚ(ℚ_(p)) (SylowFieldsAreComputable…);
- **(S)** the Springer criteria for torsors, Severi–Brauer varieties and quadrics (TorsorsSeveriBrauerVarieties…).

## 1. Reductions between zero-cycles and Sylow fields

**Theorem 1.**
1. Z1(K) is Σ⁰₁.
2. For every prime p, H10_K(K_(p)) ≤_m Z1(K), uniformly in p, by X ↦ X ⊔ Spec F_p, where F_p/K is a computable extension of degree p.
3. Z1(K) ≤_T ⊕_p H10_K(K_(p)) by a conjunctive procedure. Find one closed point x₀ (degree e₀). Then ind X = 1 iff X(K_(p)) ≠ ∅ for every prime p | e₀.
4. Hence Z1(K) ≤_T ⊕_p H10_ℚ(ℚ_(p)) for every K, by (D). Z1(K) is decidable iff the H10_K(K_(p)) are decidable uniformly in p. If H10_K(K_(p)) is Σ⁰₁-hard for a single p, then Z1(K) is many-one Σ⁰₁-complete.

*Proof.* (1) Search for finitely many closed points whose degrees have gcd 1.

(2) Let 𝔭 be a prime of O_K and π ∈ O_K with v_𝔭(π) = 1. Then X^p − π is Eisenstein at 𝔭, hence irreducible, and F_p = K[X]/(X^p − π) has degree p. The disjoint union Y = X ⊔ Spec F_p has ind(Y) = gcd(ind X, p) when X ≠ ∅, and ind(Y) = p when X = ∅. So ind Y = 1 iff X ≠ ∅ and p ∤ ind X, iff X(K_(p)) ≠ ∅ by (TA).

(3) Emptiness of X over K̄ is decidable (Nullstellensatz), and if X is nonempty, a closed point is found by search. ind X divides e₀, and ind X = 1 iff no prime p | e₀ divides ind X. By (TA), p ∤ ind X iff X(K_(p)) ≠ ∅.

(4) The first two claims follow from (3) and (2). The last follows from (2) and (1). ∎

**Remark.** The target in (2) is disconnected. A geometrically integral variant replaces Spec F_p by SB(D) for a central division algebra D of degree p over K (local invariants 1/p and −1/p at two places), which has index p. The disjoint union is still disconnected. A single geometrically integral OR-gadget for the index is not constructed here.

## 2. Chern numbers and projective degrees bound the index

**Theorem 2.** Let X be a smooth projective K-variety of pure dimension n.
1. ind(X) divides every Chern number ∫ c_{i_1}(T_X) ⋯ c_{i_r}(T_X) (Σ i_j = n), and every intersection number of these classes with K-rational divisor classes. In particular ind(X) | χ_top(X) = ∫ c_n(T_X), and ind(X) | (−K_X)^n.
2. For any closed K-embedding X ⊂ ℙ^N (X projective, not necessarily smooth, of pure dimension n), ind(X) | deg X.
3. Consequently, if p does not divide one of these numbers, then X(K_(p)) ≠ ∅. For p = 2: a smooth projective variety with an odd Chern number, or an embedding of odd degree, has a closed point of odd degree.

*Proof.* (1) T_X is a locally free sheaf on X over K, so its Chern classes are classes in the Chow groups CH^i(X) of the K-variety X. Products with each other and with classes of K-rational divisors are again in CH^*(X). A class in CH^n(X) = CH_0(X) is represented by a K-rational zero-cycle, so its degree is a multiple of ind(X).

(2) Since K is infinite, a general K-rational linear subspace Λ of codimension n meets X properly. Then X ∩ Λ is a zero-dimensional K-scheme of length deg X, and its closed points x_i, with local lengths n_i, satisfy Σ n_i deg(x_i) = deg X.

(3) follows from (TA). ∎

**Corollary 2.1 (sanity checks and curves).**
- Curves of genus g: ind | 2g − 2. The divisor of a nonzero K-rational differential has degree 2g − 2. So for g ≥ 2 and p ∤ 2(g − 1), every curve of genus g has a K_(p)-point. Since 2 | 2g − 2, the odd-degree question for curves is never settled this way.
- Del Pezzo surfaces of degree d: K² = d and c₂ = 12 − d, so ind | gcd(d, 12). This gives index 1 for d = 1, 5, 7, matching the known existence of rational points there. It gives ind | 3 for cubic surfaces, ind | 2 for d = 2, ind | 4 for d = 4 and d = 8, and ind | 3 for d = 9 (Severi–Brauer surfaces).
- K3 surfaces: ind | 24, and ind | H² (which is even). So every K3 surface has a K_(p)-point for p ≥ 5. Enriques surfaces: ind | 12.
- Abelian varieties and their torsors: every Chern number is 0, and indeed torsors of every index exist (Clark).

## 3. Classes on which a zero-cycle of degree one is a rational point

**Theorem 3.** On each of the following classes, ind X = 1 ⟺ X(K) ≠ ∅:
1. torsors under abelian varieties (in particular genus-one curves);
2. generalised Severi–Brauer varieties SB_r(A);
3. quadrics, and intersections of two quadrics;
4. any class with the Springer property at some prime p.

*Proof.* (1) Let A be the abelian variety. For a closed point x of degree d, summing its geometric conjugates gives a K-point of the torsor X^{(d)} of class dα. For a zero-cycle Σ n_i x_i with Σ n_i d_i = 1, the combination of these sums gives a K-point of X^{(1)} = X. (For genus-one curves, this is also Riemann–Roch: a K-rational divisor of degree 1 is linearly equivalent to an effective one, which is a K-point.)

(2) Over any field F, SB_r(A)(F) ≠ ∅ iff ind(A ⊗ F) | r. Suppose ind X = 1, and let ℓ be a prime. Some closed point x has ℓ ∤ [k(x):K]. Then ind(A ⊗ k(x)) | r, and the ℓ-part of ind(A ⊗ k(x)) equals the ℓ-part of ind A, because ind A | [k(x):K]·ind(A ⊗ k(x)). So the ℓ-part of ind A divides r. This holds for every ℓ, so ind A | r and X(K) ≠ ∅.

(3) and (4): ind X = 1 gives a closed point of odd degree, or more generally of degree prime to p. Springer's theorem, Amer–Brumer (TorsorsSeveriBrauerVarieties…, Theorem 4), or the Springer property then give a K-point. ∎

So Z1 restricted to these classes is the K-point problem. A class of varieties with Σ⁰₁-hard K-point problem on which "index one ⇒ rational point" holds would make Z1(K) many-one Σ⁰₁-complete. This condition is weaker than the Springer property at a fixed p. For example, the genus-one normal quintics, which are intersections of five quadrics and not Springer at 2, still satisfy it. No such hard class is known. The hard families of the series (Poonen-type Châtelet fibrations, smooth projective encodings) all contain conics over K and so have index dividing 2. On them, Z1 is exactly the odd-degree problem.

## 4. Curves

**Theorem 4.** For a smooth projective geometrically integral curve C over K:
- g = 0: Z1 and all K_(p)-point problems are decidable (conics; Hasse–Minkowski).
- g = 1: ind C = 1 ⟺ C(K) ≠ ∅. For each p, C(K_(p)) ≠ ∅ ⟺ the p-primary part of the class of C is zero.
- g ≥ 2: ind C | 2g − 2. So C(K_(p)) ≠ ∅ for p ∤ 2g − 2, and Z1 is decided by the finitely many p | 2g − 2.

*Proof.* Theorems 2, 3 and (S). ∎

## 5. What the confirmed and classical results give unconditionally

**Corollary 5.1.** On Severi–Brauer varieties, quadrics and conics, Z1 and every K_(p)-point problem are decidable over every K.

**Corollary 5.2 (sketch).** Let C/ℚ be a genus-one curve whose Jacobian E has analytic rank ≤ 1. Then for every p, C(ℚ_(p)) ≠ ∅ is decided by a procedure that halts on every such curve and is never wrong. So is ind C = 1.

*Sketch.* Run in parallel:
- (Y) a search for closed points of degree prime to p;
- (N) the following certification.

Certify r_an(E) ≤ 1 by rigorous evaluation of L(E,1), or of L′(E,1) when the root number is −1. By modularity, Gross–Zagier and Kolyvagin, rank E(ℚ) = r_an and Ш(E/ℚ) is finite. Compute E(ℚ). Compute Ш[p^k] = Sel^{p^k}/E(ℚ)/p^k for k = 1, 2, …, until Ш[p^{k+1}] = Ш[p^k], which then equals Ш[p^∞]. Then decide whether the p-primary part of the class of C vanishes: decide the local conditions at the finitely many bad places, then test membership of the Selmer lift in the Kummer image, as in the companion's Corollary D.2. Every step uses the standard effective descent machinery (Cassels; Cremona–Fisher–O'Neil–Simon–Stoll). No step uses (★). ∎

## 6. Status

- Settled: Z1 lies many-one above every H10(K_(p)) and Turing below their join, and below ⊕_p H10(ℚ_(p)) (Theorem 1). Chern numbers and projective degrees bound the index, so they give K_(p)-points for every p not dividing them (Theorem 2). On torsors, Severi–Brauer varieties, quadrics, pairs of quadrics and Springer classes, Z1 coincides with K-points (Theorem 3). The curve case is reduced to genus one and to primes dividing 2g − 2 (Theorem 4).
- Open: decidability or hardness of Z1(K) for any K; a hard class on which "index one ⇒ rational point" holds; odd-degree points on curves of genus ≥ 2.

## References

S. Lang, J. Tate; J. W. S. Cassels; P. L. Clark; T. A. Springer; M. Amer, A. Brumer; B. Gross, D. Zagier; V. Kolyvagin; C. Breuil, B. Conrad, F. Diamond, R. Taylor (modularity); J. Cremona, T. Fisher, C. O'Neil, D. Simon, M. Stoll (explicit descent); W. Fulton, Intersection Theory (Chern classes in Chow groups). Alpöge et al. (Dec 2026, confirmed) and M. Bhargava, A. Burungale, arXiv 2612.08971, for context. Companion packages: PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex; SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals; TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot; RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField.
