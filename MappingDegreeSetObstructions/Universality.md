# Toward universality: degree sets as value sets on homomorphism varieties

Status: §§1–3 are written proofs, self-checked and not refereed. §4 is an analysis. **Diophantine universality is not proved here, and neither is the c.e. conjecture.** This file continues [PrimitiveDegreeSet.md](PrimitiveDegreeSet.md).

## 1. k-fold connected sums give intersections

**Proposition 3′.** Let A_1, …, A_k be closed nilmanifolds of dimension n ≥ 3, and let X_1, …, X_k be closed oriented n-manifolds with nilpotent fundamental groups. Assume D(X_i, A_j) = {0} whenever i ≠ j. Then

  D(X_1 # ⋯ # X_k, A_1 # ⋯ # A_k) = ⋂_i D_surj(X_i, A_i).

Proof of ⊇. Make each map single-ball and glue, as before.

Proof of ⊆.
- Let d ≠ 0. The image of each π₁X_i in G = *_j π₁A_j is nilpotent. By Kurosh it is cyclic, or conjugate into a single factor.
- Pinching onto A_j gives d as the sum of the degrees of those summands whose image is conjugate into π₁A_j (non-cyclic); a summand with cyclic image contributes 0. So every target needs a contributing summand, and the summands correspond to the targets bijectively. The hypothesis D(X_i, A_j) = {0} for i ≠ j kills every non-identity assignment.
- The image H has finite index m. Each generating subgroup P_i^{g_i} lies in a Kurosh factor of H, so the free part of H is trivial and H has n ≤ k nilpotent factors.
- Euler characteristics: χ(H) = 1 − n ≥ 1 − k, while χ(H) = m(1 − k). Hence m = 1 and H = G.
- Projecting G onto π₁A_i kills every other factor, so P_i = π₁A_i. Thus each X_i-summand is π₁-surjective, and d ∈ D_surj(X_i, A_i). ∎

## 2. Free nilpotent pieces give value sets of forms in Plücker coordinates

Let F(r, c) be the free nilpotent group of rank r and class c, and let A_{r,c} be its nilmanifold, of dimension n = Σ_{k≤c} N_k(r). Here N_k(r) = dim L_k(Z^r) is the rank of the degree-k part of the free Lie algebra.

Set e(r, c) = Σ_{k≤c} k N_k(r) / r. This is an integer, because GL_r acts on L_k by a character of degree k N_k(r).

**Theorem F.** Let s ≥ r, let N_ι (ι = 1, …, t) be integer s × r matrices, and let c_ι be integers. Then there is a closed oriented n-manifold X with π₁X = F(s, c) and

  D_surj(X, A_{r,c}) = {0} ∪ { Σ_ι c_ι det(M N_ι)^e : M ∈ Z^{r×s} surjective }.

By Cauchy–Binet, det(M N_ι) is a linear form ℓ_ι(p) in the Plücker vector p of M. Surjective M correspond exactly to primitive integer points of the Grassmannian cone Gr(r, s). So this is the set of values of the form Σ c_ι ℓ_ι(p)^e on those points. By polarization, every integral form of degree e in p, multiplied by e!, has this shape.

Proof.
- N_ι defines a homomorphism ι: F(r, c) → F(s, c), since the source is free. Represent ξ = Σ c_ι ι*[A_{r,c}] by a connected sum of |c_ι| copies of ±A_{r,c}. Add S¹ × S^{n−1} summands and do surgery on circles to get π₁X = F(s, c). This needs n ≥ 4; F(s, c) is finitely presented.
- Every homomorphism Φ: F(s, c) → F(r, c) is a free choice of images of generators, with abelianization M. Then deg Φ = Σ c_ι deg(Φι).
- Φι is an endomorphism of a free nilpotent lattice. Its degree is the product of the determinants on the graded pieces L_k, which is det(M N_ι)^e.
- Φ is surjective iff M is (nilpotent target). ∎

**Corollary (degree sets of connected sums).** Let X' have π₁ = Z^{n+1} and fundamental class [Tⁿ]. Then D(X # X', A_{r,c} # Tⁿ) equals the set in Theorem F.

Proof.
- D(X', A) = {0}, because abelian images in a non-abelian lattice have infinite index.
- D(X, Tⁿ) = {0}, because the pullback of the top class of Tⁿ to A is a product of n > r classes from the r-dimensional space H¹(A), so it is 0.
- D_surj(X', Tⁿ) = Z. Proposition 3′ with k = 2 gives the claim. ∎

**Examples.**
- **(r, c) = (4, 2):** n = 10 and e = 4. Take s = 9 and the form p₁₂₃₄⁴ plus the fourth powers of 19 of the coordinates p_{(1234 with one index replaced)}. On M = [I₄ | Y] these coordinates are 1 and ±Y_{ij}. By Hilbert–Waring (g(4) = 19), the values are exactly 1 + (sums of 19 fourth powers) = all n ≥ 1. All values are ≥ 0, and 0 occurs. So **D(M, N) = {0, 1, 2, 3, …}**: a one-sided infinite degree set, not closed under negation.
- **(r, c) = (3, 2):** n = 6 and e = 3. Here Gr(3, 4) is all of P³, so the sets are the values on primitive vectors of Z⁴ of any Σ c_ι ℓ_ι³. This includes 6 times every integral cubic form in 4 variables. These sets are not primitive in general: unused coordinates let (u, v) be non-coprime. The dimension-4 filiform example is still needed for primitivity.

## 3. Why the degree is a polynomial in the abelianization

For a copy class ι*[A], deg(Φι) = det(Φι) on the Lie algebra. This equals ∏_k det(gr_k Φι), and gr_k is determined by gr₁ = the abelianization. det is multiplicative on endomorphisms, so on the monoid of abelianizations of endomorphisms it is a character:
- a power of det for free targets, where the monoid is all matrices;
- a monomial in the diagonal entries for filiform-type targets, where the monoid is triangular.

Two consequences:
1. **Forced units.** The diagonal entries of a triangular monoid can be forced to ±1 by surjectivity. This is what fixed α = ±1 in the filiform example.
2. **Linear variables give cones.** A variable entering a degree to the first power belongs to a central direct factor. Its coefficient is then an unconstrained homomorphism to Z, so it sweeps out ideals, as in Theorem V.

## 4. Where universality stands

By Theorem F and Proposition 3′, every finite intersection of sets {G(p) : p a primitive integer point of a linear section Y of a Grassmannian cone} is a degree set. Linear sections arise when the source F(s, c) is replaced by its quotient by linear relations among brackets. The degree formula is unchanged, because the copies still factor through the free target.

**The obstruction is homogeneity.** Free nilpotent targets are graded, so dilations make every homomorphism variety a cone, and every G is a form. A value at a primitive point equals q^e · g(w), where w is a rational point of the dehomogenized variety and q is its denominator, the index [Z^r : span of the reference vectors]. So these sets encode Diophantine conditions over Q with a denominator weight, not over Z.
- Normalizing q = 1 would give full universality via MRDP and the Heisenberg encoding of ring operations: v_i ∧ v_j against a reference basis gives multiplication.
- Every forcing device found here fails to do this. Forcing through parallel axes plus surjectivity produces a basis, but its coordinates are again homogeneous. Units forced by uniqueness of block size enter only through characters (§3).

**Leads.**
1. **Non-graded targets.** Characteristically nilpotent Lie algebras have no dilations, so their homomorphism varieties are not cones. A forced unit could then enter non-homogeneously.
2. **Z Diophantine in Q.** This is announced by Bhargava–Burungale and recorded here as a fact. With q-weighted rational encodings it would reduce universality to controlling the weight q^e. The direct route fails, because witness denominators inflate q.
3. **Weight filtering by a second factor.** In the Putnam form G = p₁₂^{e−1−2d} Â (p₁₂^{2d} − P̂²), take e ≥ 2d + 3, with Â and P̂ integer forms in p. Then spurious values with |q| ≥ 2 are divisible by q^{e−1−2d}, hence by q². A second summand with degree set {0} ∪ {squarefree} would filter them out. Realizing the squarefree set is open.
