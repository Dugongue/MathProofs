# Module structure of bilinear SIS hashes: the centroid, not the centre, decides

Written proof, not independently audited.

## 0. Setting

Notation is that of the companion package SISHashesFromFixedBilinearMaps. B: Z^m × Z^n → Z^p is bilinear and Φ(w) is the p × m matrix of u ↦ B(u, w). The B-hash with key W = (w_{qi}) ∈ (Z_q^n)^{s×r} is h_W(u) = M(W)u = (Σ_i B(u_i, w_{qi}))_q. B-SIS asks for a short u ≠ 0 with M(W)u ≡ 0 (mod q).

The question asked: when the centre C of the adjoint ring 𝒜 = {(L, R) : B(Lu, v) = B(u, Rv)}, or 𝒜 itself, is an order in a number field or a matrix ring over one, does the B-hash become ring-SIS or module-SIS over it? The answer is: only the part of C that also acts on the values of B does.

## 1. The ring of kernel symmetries is the left centroid

Define the **left centroid**

  LC(B) = { L ∈ End(Z^m) : there is S ∈ End(Q^p) with B(Lu, v) = S·B(u, v) for all u, v }.

It is a subring of End(Z^m) containing Z. The (full) centroid consists of the triples (L, R, S) with B(Lu, v) = B(u, Rv) = S·B(u, v) (cf. J. B. Wilson's work on centroids of bilinear maps).

**Proposition 1.1 (PROVED).** Assume the values of B span Q^p (and F_q^p, for q ∤ D_B).
(a) If L ∈ LC(B), then L maps ker M(W) into itself for every key W.
(b) Conversely, let the key have one row w_1, …, w_r spanning F_q^n. If L, acting blockwise, preserves ker M(W) mod q, then L ∈ LC(B) mod q.
(c) If B is left-nondegenerate, every centroid triple commutes with 𝒜: the L-parts of centroid triples lie in the centre C of 𝒜.

*Proof.* (a) Φ(w)L = SΦ(w) for every w, so M(W)(I_r ⊗ L) = (I_s ⊗ S)M(W).
(b) Here M = [Φ(w_1) | … | Φ(w_r)]. M has rank p, since c with cᵀΦ(w) = 0 for all w in a spanning set would make cᵀB vanish identically. ker M ⊆ ker M(I ⊗ L) gives rowspace(M(I ⊗ L)) ⊆ rowspace(M), and M has full row rank, so M(I ⊗ L) = S M for a unique S. That is, Φ(w_{qi})L = SΦ(w_{qi}) for all i. By linearity this holds for every w in their span, which is everything.
(c) For (L', R') ∈ 𝒜: B(LL'u, v) = S·B(L'u, v) = S·B(u, R'v) = B(Lu, R'v) = B(L'Lu, v). So (LL' − L'L)u lies in the left radical, which is 0. ∎

So the kernel lattices Λ^⊥(M(W)) are modules over LC(B), and over nothing larger for keys with spanning rows. B-SIS is a module-SIS problem over (a commutative suborder of) LC(B), which lies inside C. **The centre C itself can be much larger than LC(B), and then the extra structure is invisible to the hash:**

**Example 1.2 (trace forms; PROVED).** Let O be an order of degree d and B(u, v) = Tr(uv) (m = n = d, p = 1). Then 𝒜 contains all pairs (c, c), c ∈ O, so C ⊇ O. But LC(B) = Z, because B(Lu, v) = s·B(u, v) for all v forces Lu = su when the trace form is nondegenerate. And by Theorem 1.1 of the companion package (with q ∤ disc O), the B-hash is *exactly* unstructured Ajtai SIS_{s, dr}. So "C is an order" does not make the hash ring-SIS.

## 2. Multiplication maps: module-SIS

Let R be a unital associative Z-algebra, free of rank d, and B = μ_R its multiplication (m = n = p = d). Then LC(B) ⊇ R (left multiplications, S = left multiplication), and the B-hash is

  h_W(u) = (Σ_i u_i w_{qi})_q ∈ (R/qR)^s,  u ∈ R^r:

**R-module-SIS with s rows and r columns**, by definition.

**Theorem 2.1 (KNOWN; cited).** (i) R = Z[x]/(f), f monic irreducible with small expansion factor, s = 1: ring-SIS is as hard as worst-case approximate SVP on ideal lattices of Z[x]/(f) (Lyubashevsky–Micciancio 2006; Peikert–Rosen 2006 for cyclotomic f). (ii) R = O_K for any number field K: module-SIS with s rows is as hard as worst-case approximate SIVP on rank-s O_K-modules (Langlois–Stehlé 2015). These theorems are asymptotic in d. For a *fixed* B (fixed d) they give a worst-case base in dimension ds, compared with dimension s from the generic Theorem 2.2 of the companion package.

**Proposition 2.2 (factor collapse; PROVED; the case x^d − 1 is KNOWN, Micciancio 2002 and the papers in 2.1).** Let R = Z[x]/(f) with f = g·h in Z[x], g and h monic of positive degree, and g, h coprime mod q. Then any short solution z ∈ (Z[x]/(g))^r of the Z[x]/(g)-SIS instance with key (w_{qi} mod g) gives the solution u_i = h·z_i of the R-instance, with ‖u‖ ≤ ‖h‖₁‖z‖. The reduced key is uniform when W is. So R-SIS is no harder than SIS over Z[x]/(g): the dimension drops from d·s to deg(g)·s. For f = x^d − 1 and g = x − 1 this is the dimension-s attack, which is tight against the generic lower bound.

*Proof.* Take z_i of degree < deg g. Then h·z_i has degree < d, so it is its own reduction mod f. Σ_i h z_i w_{qi} = h·Σ_i z_i w_{qi}. If Σ_i z_i w_{qi} ∈ (g) + qZ[x], then h·(…) ∈ (f) + qZ[x]. Nonzero: if hz ≡ 0 mod (f, q) with g, h coprime mod q, then g | z mod q, impossible for 0 ≠ z of degree < deg g with entries < q. The reduction map Z_q[x]/(f) → Z_q[x]/(g) is surjective and linear, so it preserves uniformity. ∎

**Proposition 2.3 (non-maximal orders; PROVED).** Let O' ⊆ O_K be an order of index f₀ and q ∤ f₀. Then O'/qO' → O_K/qO_K is a ring isomorphism, and the O'-hash and the O_K-hash have the same keys. An O'-solution is an O_K-solution. An O_K-solution u gives the O'-solution f₀u (f₀O_K ⊆ O'), whose norm is at most f₀·‖u‖ in O_K-coordinates, and changing bases between O' and O_K costs a constant for fixed K. So for fixed K the two problems are equivalent up to constant factors in β.

*Proof.* O' ⊗ Z_q = O_K ⊗ Z_q because the index is invertible mod q. f₀ annihilates O_K/O'. ∎

**Proposition 2.4 (matrix algebras; PROVED).** For R = M_k(O), R-SIS with s rows and r columns is equivalent to O-module-SIS with the uniform O-matrix of size kr × ks (row-vector convention) obtained by stacking the key.

*Proof.* Σ_i U_i W_{qi} = 0 holds iff for each row index a, Σ_i row_a(U_i)W_{qi} = 0 ∈ O^{1×k}. The unknown x = (row_a(U_i))_i ∈ O^{kr} satisfies ks equations with the fixed matrix 𝐖 = [W_{qi}]. A nonzero U has a nonzero row a. Conversely an O-solution x gives U with row a equal to x and the other rows 0. ∎

## 3. Ring-SIS attacks and their reach here

- Reducible defining polynomials collapse the dimension (Proposition 2.2). For a fixed B, this costs at most the factor p = d, never going below the generic dimension s.
- Quantum algorithms for approximate Ideal-SVP (Cramer–Ducas–Peikert–Regev 2016; Cramer–Ducas–Wesolowski 2017; Pellet-Mary–Hanrot–Stehlé 2019) reach approximation factors 2^{Õ(√d)} in cyclotomic and related fields. That lies far above the polynomial factors used by the reductions in Theorem 2.1. These algorithms weaken the ideal-lattice worst-case base asymptotically, but they give no known attack on ring-SIS or module-SIS themselves at polynomial factors, and none at all for fixed d.
- Small units, subfields and similar structure matter only through such worst-case bases, which are asymptotic in d. With B fixed, the B-hash is a lattice problem of dimension Θ(s) whatever algebra sits inside B (companion package, Theorem 2.2 and Proposition 2.3).

## 4. Norm forms

N_{K/Q} is a form of degree d, not bilinear. Its full polarisation is a symmetric d-linear form, outside the bilinear setting. Writing a norm-form equation as a B-system needs auxiliary unknowns (the centre compiler encodes multiplication in C). The resulting systems have the multiplication map of O as their essential bilinear part, so for SIS purposes they fall under §2.

## 5. Self-check

- Proposition 1.1(b) needs full row rank p of the block row. That rank is exactly "the values of B span F_q^p", which holds for q ∤ D_B whenever it holds over Q. If the values do not span, replace Z^p by their span first.
- Example 1.2: the trace form is nondegenerate mod q iff q ∤ disc O; then Φ(w) = (Tr(·w)) ranges over all linear forms, which is V-surjectivity.
- Proposition 2.2: coprimality of g and h mod q is used only for the nonvanishing of u. For x^d − 1 = (x − 1)(1 + … + x^{d−1}) it holds iff q ∤ d.
- Weakest step: Theorem 2.1 is quoted, not reproved. Its parameter conditions (expansion factor, modulus size, approximation factor) are those of the cited papers, and for fixed d they degenerate to constant-factor statements.

## References

V. Lyubashevsky, D. Micciancio, Generalized compact knapsacks are collision resistant, ICALP 2006. C. Peikert, A. Rosen, Efficient collision-resistant hashing from worst-case assumptions on cyclic lattices, TCC 2006. D. Micciancio, Generalized compact knapsacks, cyclic lattices, and efficient one-way functions, FOCS 2002 / Comput. Complexity 2007. A. Langlois, D. Stehlé, Worst-case to average-case reductions for module lattices, Des. Codes Cryptogr. 2015. R. Cramer, L. Ducas, C. Peikert, O. Regev, Recovering short generators of principal ideals in cyclotomic rings, EUROCRYPT 2016. R. Cramer, L. Ducas, B. Wesolowski, Short Stickelberger class relations and application to Ideal-SVP, EUROCRYPT 2017. A. Pellet-Mary, G. Hanrot, D. Stehlé, Approx-SVP in ideal lattices with pre-processing, EUROCRYPT 2019. C. Peikert, Z. Pepin, Algebraically structured LWE, revisited, TCC 2019. J. B. Wilson, Decomposing p-groups via Jordan algebras, J. Algebra 2009 (centroids of bilinear maps). F. Manin, arXiv:2007.10632.
