# Quadratic equations over entire functions, the Oka principle, and random instances of Hilbert's tenth problem over O(C)

Written proof, not independently audited.

## 0. Setting

O(C) is the ring of entire functions of one complex variable, with the constant z. An instance of **H10(O(C))** is a finite system F_1, …, F_s ∈ Z[z, x_1, …, x_m]; the question is whether there is x ∈ O(C)^m with F_i(z, x(z)) ≡ 0. Whether H10(O(C)) is decidable is a well-known open problem (it is undecidable for entire functions of bounded order by Pasten, arXiv:2406.12791, for lacunary entire functions of finite order by Garcia-Fritz–Pasten, and for exponential polynomials by Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux). Over C[z] it is undecidable (Denef 1978). By the companion package ManinBilinearProblemOverFieldsAndFunctionRings (Theorem 2.2(b)), Manin's bilinear problem over O(C) with coefficients in Z[z] is many-one equivalent to H10(O(C)), so everything below applies to B-systems with polynomial coefficients.

**Distribution.** A shape is (s, m, d_i = deg_x F_i, e_i = deg_z F_i). Height box H: every coefficient of every monomial z^k x^α with k ≤ e_i, |α| ≤ d_i independent and uniform in {−H, …, H}; density means H → ∞ at fixed shape. A **generic-case** algorithm answers correctly or abstains, and answers on a set of density 1.

Notation for one quadratic equation: F(z, x) = x^T Q(z) x + 2ℓ(z)^T x + c(z) with Q symmetric (entries in (1/2)Z[z]), and the homogenised symmetric (m+1) × (m+1) matrix M(z) = [[c, ℓ^T], [ℓ, Q]]. For z_0 ∈ C, F(z_0, ·) is an affine quadric in C^m.

## 1. One unknown, and linear systems: decidable outright

**Proposition 1.1 (PROVED).** If x ∈ O(C) is a root of a polynomial F(z, X) = Σ_{k ≤ d} a_k(z)X^k with a_d ≢ 0 and deg a_k ≤ e, then x is a polynomial of degree ≤ e. Hence H10(O(C)) with one unknown (any number of equations) is decidable and equivalent to DegBd-H10(C[z]) with D = max e_i, so it lies in PSPACE, in the counting hierarchy, and in AM from the announced ExtendedRiemannHypothesis.Statement (announced December 2026, full proof not yet public), via the companion package DegreeBoundedHilbertTenthOverPolynomialRings.

*Proof.* For |z| ≥ R, a_d(z) ≠ 0 and |a_k(z)/a_d(z)| ≤ C|z|^e. Cauchy's root bound gives |x(z)| ≤ 1 + max_k |a_k/a_d| ≤ C'|z|^e there. An entire function with |x(z)| = O(|z|^e) is a polynomial of degree ≤ e (Cauchy estimates). If every F_i is the zero polynomial in X the system is trivially solvable; otherwise apply this to one nonzero F_i. ∎

**Generic answer, one unknown.** If e_i ≥ 1 for some i, the density of solvable instances is 0: by Proposition 1.1 it suffices to consider polynomial solutions of degree ≤ e_i of the single equation F_i, and the companion package RandomNullstellensatzInstancesAndSmalesSeventeenthProblem (Theorem 5.1(b), with m = 1, D = e_i: e_i + 1 < e_i + d_ie_i + 1) gives density 0. If all e_i = 0 the system has no z and the answer is the one for HN.

**Proposition 1.2 (PROVED).** A linear system A(z)x = b(z) over Z[z] is solvable in O(C) iff it is solvable in C[z], iff it is solvable in Q[z]. This is decidable in polynomial time (Smith normal form over Q[z], Kannan–Bachem).

*Proof.* O(C) is a torsion-free module over the principal ideal domain C[z], hence flat. It is faithfully flat because (z − a)O(C) ≠ O(C) for every a (evaluate at a). For a faithfully flat extension, the map coker(A) → coker(A) ⊗ O(C) is injective, so b̄ = 0 in coker(A) ⊗ O(C) forces b̄ = 0 in coker(A). The same argument works for C[z] over Q[z] (C is free over Q). ∎

## 2. Quadratic equations: the main theorem

**Definition.** Say F satisfies
- (G1) rank M(z_0) ≥ 2 for every z_0 ∈ C;
- (G3) the generic fibre is connected, i.e. for z outside a finite set the pair (rank Q(z), rank M(z)) = (r_Q, r_M) is not (1, 2) and not (2, 2).

**Theorem 2.1 (PROVED from KNOWN: Forstnerič's Oka principle for stratified fibre bundles; Grauert).** If F has x-degree ≤ 2 and satisfies (G1) and (G3), then F(z, x) = 0 has a solution x ∈ O(C)^m.

The proof occupies Sections 2.1–2.5.

### 2.1 Affine quadrics with a smooth point

Up to affine automorphisms of C^m, an affine quadric q = 0 is determined by (r_Q, r_M), the ranks of its quadratic part and of its homogenised matrix. The normal forms with r_M ≥ 2 are:

| type | normal form | (r_Q, r_M) | smooth locus (points with ∇q ≠ 0) |
|---|---|---|---|
| α_r, r ≥ 1 | y_1² + … + y_r² = 1 | (r, r+1) | all of it: Q_r × C^{m−r}, Q_r = {Σ y_i² = 1} ⊂ C^r |
| β_r, r ≥ 2 | y_1² + … + y_r² = 0 | (r, r) | (cone ∖ {y_1 = … = y_r = 0}) × C^{m−r} |
| γ_r, 0 ≤ r < m | y_1² + … + y_r² = y_{r+1} | (r, r+2) | all of it, a graph ≅ C^{m−1} |

(The case r_Q = 0 is a hyperplane, type γ_0.) Derivation: diagonalise the quadratic part, complete the squares, normalise a remaining nonzero linear part to y_{r+1}, and otherwise scale the constant to 1 or 0. The excluded cases r_M ≤ 1 are q = λ·(affine form)², a nonzero constant, and 0: exactly the quadrics with no point where q = 0 and ∇q ≠ 0. Conversely every quadric with r_M ≥ 2 has such a point, by the table. For an affine point, ∇_x q ≠ 0 is equivalent to smoothness of the projective closure there (Euler's identity), so "smooth locus" is unambiguous.

**Lemma 2.2.** Every smooth locus in the table is an Oka manifold. The connected ones are exactly α_r (r ≥ 2), β_r (r ≥ 3) and γ_r.

*Proof.* Q_r ≅ SO_r(C)/SO_{r−1}(C) for r ≥ 2, and the punctured cone {Σ y_i² = 0} ∖ {0} ⊂ C^r (r ≥ 3) is a single orbit of C^* × SO_r(C) (Witt's theorem). Complex homogeneous manifolds of complex Lie groups are Oka (Grauert; see F. Forstnerič, *Stein manifolds and holomorphic mappings*, 2nd ed., Ch. 5). Q_1 is two points, and the punctured cone for r = 2 is the two punctured lines y_1 = ±iy_2, i.e. C^* ⊔ C^*. Products with C^k, and disjoint unions of Oka manifolds, are Oka. ∎

### 2.2 The submersion

Let Z = {(z, x) ∈ C × C^m : F(z, x) = 0, ∇_x F(z, x) ≠ 0} and π(z, x) = z. Z is a complex submanifold of dimension m (∇F ≠ 0 there), and π|_Z is a submersion: for (z, x) ∈ Z pick v ∈ C^m with ∇_x F · v = −∂_z F; then (1, v) ∈ T Z. The fibre Z_{z_0} is the smooth locus of the quadric F(z_0, ·) = 0, nonempty by (G1) and §2.1.

### 2.3 The stratification

The ranks of Q(z) and M(z) are constant, equal to (r_Q, r_M), outside the finite set S of common zeros of suitable minors. **Claim:** Z|_{C∖S} → C ∖ S is a holomorphic fibre bundle.

Fix a disc Δ ⊂ C ∖ S. Since Q(z) has constant rank, ker Q(z) is a holomorphic subbundle over Δ; choose a holomorphic frame P(z) whose first r_Q columns span a complement, so P^T Q P = diag(Q_1(z), 0) with Q_1 invertible. After shrinking Δ, Q_1(z) = P_1^T(I + E(z))P_1 with E(z) small and symmetric, and (I + E)^{−1/2} (power series) diagonalises it holomorphically to I. In the new coordinates y = (y', y''), F = y'^T y' + 2a^T y' + 2b^T y'' + c. Complete the square in y': F = (y' + a)^T(y' + a) + 2b^T y'' + κ, κ = c − a^T a. On Δ, either b ≡ 0, and then κ is either nowhere zero (r_M = r_Q + 1; rescale by a holomorphic square root of −κ on the disc to reach α_{r_Q}) or identically zero (r_M = r_Q, type β); or b is nowhere zero (r_M = r_Q + 2), and then y''_1 := −(2b^T y'' + κ), completed to a holomorphic frame, gives γ_{r_Q}. Each step is a holomorphic family of affine automorphisms of C^m over Δ, so Z|_Δ ≅ Δ × (smooth locus of the normal form). ∎ (Claim)

Thus C = X_0 ⊃ X_1 = S ⊃ ∅ is a stratification by complex manifolds, Z restricted to each stratum is a holomorphic fibre bundle (over the points of S trivially), and all fibres are Oka (Lemma 2.2), hence enjoy the Convex Approximation Property. So π: Z → C is a stratified holomorphic fibre bundle in the sense of F. Forstnerič, *The Oka principle for sections of stratified fiber bundles*, Pure Appl. Math. Q. 6 (2010) 843–874 (Definitions 1.2–1.3), whose fibres all satisfy CAP.

### 2.4 A continuous section

Around each z_k ∈ S choose a point of Z_{z_k}; since π is a submersion there is a holomorphic local section s_k on a disc Δ_k ∋ z_k. Choose smaller closed discs Δ'_k ⊂ Δ_k, pairwise disjoint, and let X' = C ∖ ∪_k int(Δ'_k). By (G3) and Lemma 2.2 the fibre of Z over X' is connected. Let Γ ⊂ X' be the union of the circles ∂Δ'_k and k − 1 disjoint arcs joining them in a chain. The inclusion Γ ⊂ X' is a homotopy equivalence of CW pairs (both are homotopy equivalent to a wedge of k circles), so Γ is a strong deformation retract of X' (Whitehead). Define a section on the circles by the s_k and extend it along the arcs (the bundle is trivial over an arc and the fibre is path-connected). Pull this back by the retraction r: X' → Γ to a map covering r, and use the relative homotopy lifting property of the fibre bundle Z|_{X'} → X' (a Hurewicz fibration over a paracompact base; (X', Γ) is a cofibration) along the deformation from r to id rel Γ. The result is a continuous section over X' agreeing with s_k on ∂Δ'_k; glue with the s_k on the Δ'_k. ∎

### 2.5 Conclusion

Forstnerič's Theorem 1.4(A) (loc. cit.): if X is a reduced Stein space and π: Z → X a holomorphic submersion which is a stratified holomorphic fibre bundle with CAP fibres (over an exhaustion), every continuous section is homotopic to a holomorphic section. C is Stein, so there is a holomorphic section σ(z) = (z, x(z)), i.e. x ∈ O(C)^m with F(z, x(z)) ≡ 0. ∎ (Theorem 2.1)

**Remarks.** (i) The solution also lies in C^ω(C), C^∞(C) and C(C, C), so the same equations are solvable in all the larger rings of the chain. (ii) (G3) is needed in the proof: for x_1² = κ with κ having a zero of odd order there is no entire square root; (G1) fails there anyway. (iii) For m = 1, (G1) and (G3) force F to be linear with constant leading coefficient, in line with Proposition 1.1.

## 3. Random quadratic equations

**Theorem 3.1 (PROVED).** Fix m ≥ 2 and e ≥ 0, and let F be a random quadratic equation of shape (s = 1, m, d = 2, e) in the height box H. Then (G1) and (G3) hold with probability 1 − O(1/H). Consequently:
(a) the density of instances solvable in O(C) (and in C^ω(C), C^∞(C), C(C, C)) is 1;
(b) the following is a polynomial-time generic-case algorithm for H10(O(C)) on single quadratic equations: compute the 2 × 2 minors of M(z) and their gcd in Q[z]; compute the generic ranks of Q(z) and M(z) over Q(z); answer YES if the gcd is 1 and (r_Q, r_M) ∉ {(1,2), (2,2)}, otherwise abstain. It never errs and answers on a density-1 set.

*Proof.* (G3) fails only if r_Q ≤ 2 generically, i.e. all 3 × 3 minors of Q(z) vanish identically. That is a closed condition on the coefficients, and it is not satisfied by Σ x_i² − 1 when m ≥ 3; for m = 2 we need (r_Q, r_M) ≠ (2, 2), i.e. det M ≢ 0, again violated only on a proper closed set. (G1) fails iff some z_0 has rank M(z_0) ≤ 1. Consider the incidence {(F, z_0) : rank M_F(z_0) ≤ 1}. For each z_0 the map F ↦ M_F(z_0) is a surjective linear map onto symmetric matrices (the z-constant coefficients alone already cover them), and rank ≤ 1 has codimension C(m+2, 2) − (m+1) = m(m+1)/2 ≥ 3 in Sym_{m+1}. So the incidence has dimension ≤ dim P + 1 − 3, and its projection lies in a proper closed subset of the coefficient space. Schwartz–Zippel gives O(1/H). (b) G1 ⟺ the 2 × 2 minors (polynomials in Q[z]) have no common complex zero ⟺ their gcd is a unit; ranks over Q(z) by fraction-free elimination. Correctness of YES is Theorem 2.1. ∎

**Corollary 3.2 (random one-row B-systems with polynomial coefficients; PROVED).** For the scalar map B = uv, a random single row Σ_{i ≤ I, j ≤ J} a_{ij}(z)u_iv_j = c(z) (entries of degree ≤ e in the height box) with IJ ≥ 2 is solvable in O(C) with probability 1 − O(1/H), certified in polynomial time. With I = J = 1 the row a(z)uv = c(z) is solvable iff a divides c in O(C), i.e. iff every zero of a is a zero of c of at least the same order; for deg a ≥ 1 this fails with probability 1 − O(1/H).

*Proof.* Here M(z) = [[−c, 0], [0, (1/2)[[0, A],[A^T, 0]]]] with A = (a_ij). rank M(z_0) ≤ 1 iff A(z_0) = 0, which for IJ ≥ 2 generic entries has codimension ≥ 2 in the incidence and fails generically. Generically r_Q = 2 min(I, J) ≥ 2 and c ≢ 0, so (r_Q, r_M) = (2 min(I,J), 2 min(I,J) + 1), type α with r ≥ 2: connected. Apply Theorem 2.1. For I = J = 1 the claim is immediate (u = 1, v = c/a is entire iff a | c, and conversely uv = c/a must be entire). ∎

## 4. Entire versus polynomial solutions

**Proposition 4.1 (PROVED).** (a) For every polynomial Δ ∈ C[z], x = cosh(√Δ), y = sinh(√Δ)/√Δ are entire and x² − Δy² = 1. (b) For every squarefree non-constant Δ and every κ ∈ C[z], x² − Δy² = κ has an entire solution. (c) x² − (z³ + 1)y² = z has an entire solution and no polynomial solution.

*Proof.* (a) Both are power series in Δ. (b) This is a direct proof of a special case of Theorem 2.1, independent of the Oka principle. Let Y = {w² = Δ(z)}, a smooth connected open Riemann surface with involution σ: w ↦ −w and branched double cover π: Y → C, simply branched over the roots of Δ. Choose an effective divisor E on Y with E + σE = π^*(κ)_0: over a non-branch zero of κ of order j use j·p; over a branch point q above a zero of order j, π^*(z − z_0) = 2q, so use j·q. On an open Riemann surface every divisor is principal (Weierstrass theorem, Florack 1948), so E = div g with g holomorphic. Then u = g·g^σ/κ is holomorphic, nowhere zero and σ-invariant, so it descends to a nowhere-zero entire function of z, u = e^{φ(z)}. Put f = g·e^{−φ/2}; then f·f^σ = κ. Set x = (f + f^σ)/2 and y = (f − f^σ)/(2w). Both are σ-invariant, and x is holomorphic, hence entire in z (at a branch point an invariant function is even in the local coordinate t, t² = z − z_0). For y, f − f^σ is odd in t, hence divisible by t, and w = t·(unit) because Δ has a simple zero. Finally x² − Δy² = f·f^σ = κ. (c) Entire: (b), or Theorem 2.1 (M = diag(−z, 1, −(z³+1)) has rank ≥ 2 everywhere; the type is α_2). Polynomial: if y ≠ 0, deg x² is even and deg((z³+1)y²) is odd, so the leading terms cannot cancel and deg(x² − (z³+1)y²) ≥ 3 > 1; if y = 0 then x² = z, impossible. ∎

So on random quadratic equations in two unknowns, solvability over O(C) is generically YES (Theorem 3.1), while over C[z] solutions of every bounded degree D ≤ e + 1 are generically absent (companion package, Theorem 5.1(b) with m = 2, d = 2, e ≥ 2). For unbounded D over C[z] the question reduces, by the norm-form argument of (b), to whether a fixed divisor class on the Jacobian of w² = Δ lies in the cyclic group generated by [∞₊ − ∞₋]. That is a function-field Pell / discrete-logarithm condition, and its generic density is **OPEN** here.

## 5. What remains open for random H10(O(C))

| shape | generic answer over O(C) | status |
|---|---|---|
| one unknown, any degrees | NO if some e_i ≥ 1 (polynomial roots only) | PROVED (decidable outright) |
| linear systems | same as over Q[z] | PROVED (decidable outright, polynomial time) |
| one quadratic equation, m ≥ 2 | YES | PROVED from KNOWN (Theorem 3.1) |
| one equation of degree d ≥ 3, m = 2 | expected NO | CONJECTURE |
| one equation of degree d ≥ 3, m ≥ 3; systems of s ≥ 2 quadrics | ? | OPEN |

*Reason for the conjecture.* For d ≥ 3 the generic fibre is an affine plane curve of genus (d−1)(d−2)/2 with d punctures, which is hyperbolic. A big-Picard / Kobayashi–Kwack extension theorem for the relative family near z = ∞ (of the kind proved by Noguchi for hyperbolically embedded fibre spaces) would make every entire section algebraic, hence polynomial (Proposition 1.1's argument), and polynomial sections of bounded degree are generically absent. The uniform degree bound and the extension hypothesis were not checked.

*Obstacle in the open rows.* The method needs the generic fibre to be Oka. Whether a general smooth affine hypersurface of degree ≥ 3, or a general affine complete intersection of quadrics, is Oka is not known.

## 6. Self-check

- §2.1: the table covers all r_M ≥ 2 cases; the codimension count in Theorem 3.1 uses that rank ≤ 1 symmetric (m+1) × (m+1) matrices form a variety of dimension m + 1.
- §2.3: the stratification is by constancy of (r_Q, r_M). On a disc in the open stratum, "b ≡ 0 or nowhere zero" and "κ ≡ 0 or nowhere zero" hold because their vanishing changes r_M.
- §2.4: connectedness of the generic fibre is used only over X'. Special fibres may be disconnected (e.g. β_2), but only a point of them is used.
- §2.5: Forstnerič's Theorem 1.4 needs π to be a holomorphic submersion (true on Z by construction) and the base to be a reduced Stein space (C).
- Prop. 4.1(b) needs Δ squarefree only for the divisibility of f − f^σ by w; Theorem 2.1 covers all Δ ≢ 0 with κ ≢ 0.
- Weakest step: the application of Forstnerič's stratified Oka principle. The definitions were checked against the paper's abstract and its Definitions 1.2–1.3 and Theorem 1.4 as quoted, not re-proved. A second weak point is the local holomorphic normal form of §2.3, which is standard but written here only in outline.
