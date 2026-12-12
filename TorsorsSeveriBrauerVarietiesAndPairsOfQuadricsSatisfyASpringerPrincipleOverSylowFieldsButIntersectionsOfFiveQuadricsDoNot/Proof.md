# Torsors, Severi–Brauer varieties and pairs of quadrics satisfy a Springer principle over Sylow fields, but intersections of five quadrics do not

Status: written proof, not independently audited.

## 0. Setting

K is a number field, p a prime, and K_(p) a Sylow p-field of K (the fixed field of a Sylow pro-p subgroup of G_K). We use from the companion packages:

- **(TA)** X(K_(p)) ≠ ∅ iff X has a closed point of degree prime to p;
- **(L1)** finite subextensions of K_(p)/K have degree prime to p.

**Definition.** A K-variety X has the **Springer property at p** if X(K_(p)) ≠ ∅ implies X(K) ≠ ∅. Equivalently: a closed point of degree prime to p forces a K-point. Write Spr_p(K) for the class of such varieties.

The name comes from Springer's theorem: an anisotropic quadratic form stays anisotropic over odd-degree extensions. So quadrics lie in Spr_2(K).

## 1. The transfer principle

**Theorem 1.** Let 𝒞 be a computably presented class of K-varieties with 𝒞 ⊆ Spr_p(K). Then on 𝒞 the K-point problem and the K_(p)-point problem coincide. In particular:
1. if the K-point problem on 𝒞 is many-one Σ⁰₁-hard, then H10(K_(p)) is many-one Σ⁰₁-complete, and so is the problem "p ∤ ind X" (for p = 2: odd-degree points);
2. if H10(K_(p)) is decidable, then the K-point problem on every such class 𝒞 is decidable.

*Proof.* For X ∈ 𝒞, X(K) ≠ ∅ ⇒ X(K_(p)) ≠ ∅ always, and the converse is the Springer property. H10(K_(p)) is c.e. by (TA). "p ∤ ind X" is many-one equivalent to H10(K_(p)) by (TA). ∎

This is the only route to hardness for odd-degree points that survives the largeness obstruction. By Fehm's theorem ℤ is not Diophantine in K_(p), so hardness must come from a hard class of varieties whose K_(p)-points are already K-points. The rest of the package determines which natural classes have this property.

## 2. Torsors under semiabelian varieties

**Theorem 2.** Let A be a semiabelian variety over K of dimension g, and X an A-torsor with class α ∈ H¹(K, A). Let per(X) be the order of α, and ind(X) the gcd of the degrees of closed points. Then
1. per(X) | ind(X) | per(X)^{2g}; in particular per and ind have the same prime divisors;
2. X(K_(p)) ≠ ∅ ⟺ α_(p) = 0, where α_(p) is the p-primary component of α;
3. if p^k α = 0 for some k, then X ∈ Spr_p(K).

*Proof.* (1) If x is a closed point of degree m, then α restricts to 0 over k(x). Since cor ∘ res is multiplication by m, mα = 0, so per | ind.

Let n = per. Multiplication by n on A is surjective on K̄-points, because semiabelian varieties have divisible groups of points. Its kernel A[n] is a finite étale group scheme of order n^{2a+t} ≤ n^{2g}, where a is the abelian rank and t the toric rank. The Kummer sequence shows that α is the image of some β ∈ H¹(K, A[n]). Let Y be the A[n]-torsor of class β. It is a finite étale K-scheme of degree |A[n]|, so the degrees of its closed points add up to |A[n]|. For each closed point y, β and hence α vanish over k(y), so X has a k(y)-point. Thus ind(X) divides the gcd of the deg y, which divides |A[n]|, which divides n^{2g}.

(2) By (TA), X(K_(p)) ≠ ∅ ⟺ p ∤ ind(X) ⟺ p ∤ per(X) by (1) ⟺ α_(p) = 0.

(3) If p^k α = 0 then α = α_(p), so X(K_(p)) ≠ ∅ ⇒ α = 0 ⇒ X(K) ≠ ∅. ∎

**Corollary 2.1 (genus one).** Let C be a smooth projective genus-one curve over K with a K-rational divisor class of degree p^k. Then C ∈ Spr_p(K). This holds because Pic^d_C is a torsor of class d·[C] under the Jacobian, so p^k α = 0. Examples:
- p = 3: smooth plane cubics: a point of degree prime to 3 forces a rational point (the classical curve case of the Cassels–Swinnerton-Dyer question).
- p = 2: 2-coverings y² = f₄(x) (the fibres of x are rational divisors of degree 2); intersections of two quadrics in ℙ³ (degree 4); genus-one normal curves of degree 2^k.

**Corollary 2.2 (Ш).** For an A-torsor X, the K_(p)-point problem is: decide α_(p) = 0. Locally, α_(p) restricted to K_v vanishes for v outside a computable finite set. If α_(p) is locally trivial everywhere, it is an element of Ш(A/K)[p^∞]. So the torsor fragment of H10(K_(p)) is many-one equivalent to the problem "given A and a locally trivial p-primary class, is it zero", once the finitely many local conditions are decided. If Ш(A/K)[p^∞] is finite this is decidable (companion package, Corollary D.2). Consequently a hard Springer class of torsors would need some Ш(A/K)[p^∞] to be infinite, against the standard conjecture.

## 3. Severi–Brauer varieties

**Theorem 3.** Let A be a central simple K-algebra, and SB_r(A) the generalised Severi–Brauer variety of right ideals of reduced dimension r. Then
1. ind(A ⊗ K_(p)) = ind(A)_p, the p-part of the index;
2. SB_r(A)(K_(p)) ≠ ∅ ⟺ ind(A)_p | r;
3. if ind(A) is a power of p, then SB_r(A) ∈ Spr_p(K);
4. the K_(p)-point problem for generalised Severi–Brauer varieties, given by A in structure constants, is decidable.

*Proof.* (1) Decompose [A] = [A_p] + [A_{p′}] into p-primary and prime-to-p parts in Br K. A_{p′} has index prime to p, so it is split by a maximal subfield of degree ind(A_{p′}). That subfield embeds into K_(p) by (L1), so A_{p′} splits over K_(p). For a finite extension M/K of degree m, ind(A) divides m · ind(A ⊗ M). If p ∤ m, the p-part of the index is therefore unchanged. Since K_(p) is the union of such M, ind(A ⊗ K_(p)) = ind(A_p) = ind(A)_p.

(2) Over any field F, SB_r(A)(F) ≠ ∅ ⟺ ind(A ⊗ F) | r.

(3) If ind(A) = p^k, then ind(A)_p = ind(A), so (2) gives the same condition over K_(p) as over K.

(4) Over a number field, index equals exponent (Albert–Brauer–Hasse–Noether). The exponent is the lcm of the orders of the local invariants. These are read off from the local discriminants of a maximal order, and maximal orders are computable (Ivanyos–Rónyai). So ind(A) is computable, and (2) decides. ∎

## 4. Quadrics and pairs of quadrics

**Theorem 4.**
1. (p = 2) Every quadric Q = {q = 0} ⊂ ℙ^{n−1} lies in Spr_2(K), and Q(K_(2)) ≠ ∅ is decidable.
2. (p = 2) Every intersection of two quadrics X = {f = g = 0} ⊂ ℙ^{n−1} lies in Spr_2(K). So on intersections of two quadrics, odd-degree points and K-points coincide.
3. (p odd) Every nonempty quadric and every nonempty intersection of two quadrics has a K_(p)-point.

*Proof.* (1) This is Springer's theorem: if q is isotropic over an extension M of odd degree, it is isotropic over K. Decidability follows from Hasse–Minkowski.

(2) Suppose f and g have a common nontrivial zero over M with [M:K] odd. Then f + t g is isotropic over M(t). Since [M(t) : K(t)] = [M:K] is odd, Springer's theorem over K(t) (characteristic ≠ 2) shows that f + t g is isotropic over K(t). By the Amer–Brumer theorem (f and g have a common nontrivial zero over a field F iff f + t g is isotropic over F(t)), they have a common zero over K.

(3) For a quadric, a K-line not contained in Q meets it in a degree-2 subscheme, whose closed points have degree 1 or 2, so prime to p. For X = Q₁ ∩ Q₂, pick a general K-rational linear subspace of codimension dim X meeting X properly. This is possible because K is infinite. The intersection is a zero-dimensional K-scheme of degree 4 if X has the expected dimension. If X is a degenerate intersection (a quadric component), apply the quadric case. Its closed points x_i, with multiplicities n_i, satisfy Σ n_i deg(x_i) = 4 (resp. 2 in the quadric case). If an odd prime p divided every deg(x_i) it would divide 4 (resp. 2). So some closed point has degree prime to p. ∎

## 5. The Springer property fails for intersections of five quadrics

**Theorem 5.** For every number field K there is a smooth genus-one curve C ⊂ ℙ⁴, scheme-theoretically an intersection of five quadrics, with a closed point of odd degree and no K-point. So C ∉ Spr_2(K). Over ℚ there is also a sextic example in ℙ⁵ cut out by nine quadrics: the curve 3x³ + 4y³ + 5z³ = 0 in the embedding by twice a line section.

*Proof.* By Clark (There are genus one curves of every index over every number field, J. reine angew. Math. 594, 2006), K has a genus-one curve C whose class in Ш(E/K) has order 5. In Ш, period equals index (Cassels), so ind C = 5. In particular C(K) = ∅, and C has a K-rational divisor D of degree 5 (a combination of closed points with degree gcd 5). The complete linear system |D| is defined over K and embeds C as a genus-one normal curve of degree 5 in ℙ⁴. Such a curve is cut out by 5 quadrics (the 4 × 4 Pfaffians of a 5 × 5 alternating matrix of linear forms). A K-rational hyperplane section is an effective K-divisor of degree 5. The degrees of its closed points add up to 5, so one of them is odd.

For the sextic: the Selmer curve C has index 3 over ℚ (line sections give degree-3 zero-cycles, and it has no rational point). Its embedding by |2H| is a genus-one normal curve of degree 6 in ℙ⁵, cut out by 9 quadrics. A line section is a closed point of degree 3, which is odd. ∎

**Corollary 5.1.** The K-point problem for intersections of quadrics (unbounded number and dimension) is many-one Σ⁰₁-complete over every K. Reason: K-points on projective varieties are Σ⁰₁-complete (SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField), and a d-uple Veronese re-embedding with d at least the Castelnuovo–Mumford regularity, which is computable, presents every projective variety as an intersection of quadrics. But this class is not contained in Spr_2(K) (Theorem 5), so Theorem 1 cannot be applied to it directly. The **Springer boundary for intersections of r quadrics is: r ≤ 2 holds (Theorem 4), r ≥ 5 fails (Theorem 5), r ∈ {3, 4} open.**

## 6. Summary table (over every number field K)

| class | Springer at p | K_(p)-point problem |
|---|---|---|
| torsors under semiabelian A, class of p-power order | yes | ⟺ α = 0; decidable iff the p-primary Ш question is (finite Ш ⇒ decidable) |
| torsors under semiabelian A, general | no (prime-to-p part ignored) | ⟺ α_(p) = 0 |
| genus-one curves with rational class of degree p^k (plane cubics p = 3; quartic 2-coverings, two quadrics in ℙ³ for p = 2) | yes | = K-points |
| generalised Severi–Brauer SB_r(A) | yes if ind A is a p-power | decidable (ind(A)_p ∣ r) |
| quadrics | yes (p = 2); trivial (p odd) | decidable |
| intersections of two quadrics | yes (p = 2); trivial (p odd) | = K-points (p = 2) |
| intersections of r ≥ 5 quadrics | no (p = 2) | open |
| r ∈ {3, 4} quadrics | open | open |

## 7. What is and is not settled

- Settled: the transfer principle (Theorem 1); the Springer property and K_(p)-criteria for semiabelian torsors, Severi–Brauer varieties, quadrics and pairs of quadrics; the failure for five quadrics.
- Not obtained: a Springer class with Σ⁰₁-hard K-point problem. The natural hard classes (Poonen-type fibrations, intersections of many quadrics) are not Springer. The Springer classes found here have K-point problems that are decidable or conjecturally decidable (finite Ш; Brauer–Manin for two quadrics). So neither hardness nor decidability of H10(K_(p)) follows. Both remain open.

## References

T. A. Springer (odd-degree extensions, 1952). M. Amer (thesis, 1976); A. Brumer, Remarques sur les couples de formes quadratiques, C. R. Acad. Sci. Paris 286 (1978). S. Lang, J. Tate, Principal homogeneous spaces over abelian varieties (1958). J. W. S. Cassels (period = index in Ш). P. L. Clark, J. reine angew. Math. 594 (2006). E. Selmer. G. Ivanyos, L. Rónyai (maximal orders). A. Fehm (subfields of ample fields). D. Mumford (quadrics cut out Veronese re-embeddings). Alpöge et al. (Dec 2026, confirmed) and M. Bhargava, A. Burungale, arXiv 2612.08971, for context; (★) is used only through Corollary 5.1. Companion packages: PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex; SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals; SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField.
