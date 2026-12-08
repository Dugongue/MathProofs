# Compressing bilinear maps are never collision resistant over a field; over the integers the box is the whole question

Written proof, not independently audited.

## 0. Setting

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p (or its reduction over a field F). A coefficient array a = (a^{(q)}_{ij}) with 1 ≤ q ≤ s, 1 ≤ i, j ≤ r defines the map

  f_a(U, V) = ( Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) )_{q=1..s},  U = (u_1, …, u_r), V = (v_1, …, v_r),

the left-hand side of a B-system (FeasibleManinBilinearSystems, §0). Over F it is a bilinear map F^{rm} × F^{rn} → F^{sp}. It is *compressing* when sp < r(m + n). A *collision* is a pair (U, V) ≠ (U', V') with f_a(U, V) = f_a(U', V').

## 1. Fields

**Theorem 1.1 (PROVED).** Let F be any field and Φ: X × Y → Z any F-bilinear map of finite-dimensional spaces with dim Z < 2·dim Y. For every pair x ≠ x' in X there are y, y' in Y, not both zero, with Φ(x, y) = Φ(x', y'), and (y, y') is found by solving a homogeneous linear system (Gaussian elimination, O((dim Y + dim Z)^3) field operations). In particular (x, y) ≠ (x', y') is a collision. The same holds with the roles of X and Y swapped when dim Z < 2·dim X.

*Proof.* The map (y, y') ↦ Φ(x, y) − Φ(x', y') is linear Y × Y → Z, from a space of dimension 2 dim Y > dim Z, so it has a nonzero kernel vector. The inputs differ in the first component. ∎

**Corollary 1.2 (PROVED).** Every compressing bilinear map Φ: X × Y → Z over a field (dim Z < dim X + dim Y) has collisions computable in deterministic polynomial time, with the first components (or the second components) prescribed arbitrarily, as long as they are distinct. For B-systems: every compressing f_a (sp < r(m + n)) has such collisions, for every a and every B.

*Proof.* dim X + dim Y ≤ 2·max(dim X, dim Y); apply Theorem 1.1 on the larger side. ∎

No genericity, distribution or field size enters. The collisions are not merely the symmetry collisions (tx, t^{-1}y) or (Ax, Dy) with (A, D) ∈ Aut(β): x and x' are arbitrary.

*Remark 1.3 (KNOWN, folklore).* For an arbitrary quadratic map P: F^n → F^m the difference P(z + Δ) − P(z) is affine in z, so a collision with prescribed difference Δ is a linear system; this is the standard reason why a single compressing quadratic map is not used as a hash, and why Billet, Robshaw and Peyrin (MQ-HASH, ACISP 2007) compose an expanding and a compressing quadratic map and conjecture collision resistance separately; Aumasson and Meier (2007) exhibit collisions for sparse variants. Theorem 1.1 is the bilinear form of this observation. It needs no surjectivity of a differential: the homogeneous system always has a kernel. Not found stated in this form for bilinear maps; it is elementary.

**Proposition 1.4 (second preimages; PROVED).** Over F_q with a uniform, let P' be the span of the image of B, p' = dim P', and ρ ≥ 1 the least rank of a nonzero bilinear form λ∘B with λ ∈ (F_q^p)^* not vanishing on P'. Assume r ≥ m. If ρ r ≥ s p' + k, then with probability at least 1 − q^{−k} over a, for every (U, V) and every U' whose entries span F_q^m, a V' with f_a(U', V') = f_a(U, V) is found by Gaussian elimination. So f_a is not second-preimage resistant either in this regime.

*Proof.* This is Theorem 2.1 of the companion package BoundedBilinearSystemsAsStructuredQuadraticSystems: under the hypothesis, V ↦ f_a(U', V) is onto (P')^s. ∎

Second-preimage resistance in the window ρ r < s p' < r(m + n) is not settled here; collision resistance is already gone there.

## 2. Integers with a box

Over Z the domain is a box D_N = ([−N, N]^m)^r × ([−N, N]^n)^r and the output is in Z^{sp}.

**Proposition 2.1 (the symmetric box always has trivial collisions; PROVED).** f_a(−U, −V) = f_a(U, V). So f_a restricted to D_N is never collision resistant unless the domain is restricted to one representative of each pair {(U, V), (−U, −V)} (for instance by a sign convention on the first nonzero coordinate, or the box [0, N]). More generally every (A, D) ∈ Aut(β) that maps the box to itself gives collisions (AU, DV).

*Proof.* Bilinearity; (−1, −1) ∈ Aut(β). ∎

**Proposition 2.2 (collisions in the box are short kernel vectors; PROVED).** Fix U, U' ∈ ([−N, N]^m)^r. The linear map L_{U,U'}: Z^{2rn} → Z^{sp}, (V, V') ↦ f_a(U, V) − f_a(U', V'), has kernel of rank at least 2rn − sp. A collision with these first components is exactly a kernel vector with both halves in [−N, N]^{rn}. With U' = U, collisions (U, V), (U, V − δ) exist for some V in the box if and only if δ is a nonzero kernel vector of L_U: V ↦ f_a(U, V) with every coordinate in [−2N, 2N].

*Proof.* Linearity in (V, V'). For U' = U: L_{U,U}(V, V') = L_U(V − V'); given δ with |δ_k| ≤ 2N choose V_k = δ_k − N if δ_k ≥ 0 and V_k = N + δ_k if δ_k < 0 (then V_k and V_k − δ_k lie in [−N, N]); conversely V − V' has coordinates in [−2N, 2N]. ∎

So over Z collision resistance of f_a on a sign-normalised box is equivalent to: for every U the attacker may choose, finding an ℓ∞-short nonzero vector in the kernel of the integer matrix of L_U (an inhomogeneous-free, ℓ∞ short-integer-solution problem), together with the analogous problem for pairs U ≠ U'. The matrix of L_U is not uniform: its columns are B(Σ_i a^{(q)}_{ij} u_i, ·). Whether this structured short-integer-solution problem inherits the worst-case to average-case reductions of Ajtai and Micciancio–Regev is the subject of the lattice-reduction analysis of B-systems and is not decided here.

**Proposition 2.3 (compression is impossible without the box being small relative to the coefficients; PROVED).** If the coefficients satisfy |a^{(q)}_{ij}| ≤ M, then every output coordinate lies in [−K, K] with K = r² M N² ‖B‖, where ‖B‖ = mn · max |B_{kl}^t| over the entries of the structure tensor of B. So f_a on D_N is compressing (as a map of finite sets) as soon as (2N + 1)^{r(m+n)} > (2K + 1)^{sp}, and a collision then exists by pigeonhole; whether it is efficiently findable is Proposition 2.2.

*Proof.* Counting. ∎

## 3. Self-check

- Theorem 1.1: the kernel vector may have y = 0 and y' ≠ 0; then Φ(x, 0) = 0 = Φ(x', y'), still a collision since x ≠ x'. If one wants both outputs nonzero, take dim Z < 2 dim Y − 1 and intersect the kernel with the complement of the two coordinate subspaces {y = 0}, {y' = 0}, possible when the kernel has dimension at least 2 and is not contained in their union; not needed for the theorem.
- Corollary 1.2 needs nothing about a; it holds for every coefficient array, structured or random.
- Proposition 2.2 is an equivalence, not a hardness claim.
- Weakest step: none in §1. §2 claims no security.

## References

O. Billet, M. J. B. Robshaw, T. Peyrin, On building hash functions from multivariate quadratic equations, ACISP 2007. J.-P. Aumasson, W. Meier, Analysis of multivariate hash functions, ICISC 2007. M. Ajtai, Generating hard instances of lattice problems, STOC 1996. D. Micciancio, O. Regev, Worst-case to average-case reductions based on Gaussian measures, SIAM J. Comput. 2007. Repository packages: FeasibleManinBilinearSystems, BoundedBilinearSystemsAsStructuredQuadraticSystems.
