# A 4×4×8 tensor violating the Hasse principle for rank and border rank, and tensor rank versus Mordell–Weil rank

## Headline

Each smooth intersection of two quadrics C ⊂ P³ gives an explicit 4×4×8 tensor T_C. Over any field L of characteristic zero, T_C has rank 8 exactly when C has enough L-points, and its **border rank** is at least 9 when C(L) is empty. Two consequences follow:

- **A Hasse-principle failure for rank and border rank.** For the Lind–Reichardt curve, the integer tensor T_LR has rank and border rank 9 over Q. They are 8 over R, over every Q_p, over Q(√2) and over the adele ring.
- **Mordell–Weil rank reduces to rational tensor rank (Theorem 4).** An oracle that decides "rank over Q ≤ 8" for integer tensors of the fixed format 4×4×8 computes the Mordell–Weil rank and Sha[2] of every elliptic curve over Q. No unconditional algorithm for either is known.


## Results

| # | Statement | Status |
|---|---|---|
| 1 | Lemma: if the third slice space of T (dimension r) contains no rank-one matrix over a field k, then the border rank of T over k is at least r+1 | PROVED |
| 2 | For a smooth intersection C of two quadrics in P³: rank 8 over L ⇔ the Veronese images of C(L) span W_C. This holds when C(L) is infinite. C(L)=∅ ⇒ border rank ≥ 9. If C is everywhere locally soluble over a number field K: rank and border rank are 8 at every place, and rank ≤ 9 over K | PROVED |
| 3 | Explicit Lind–Reichardt tensor T_LR ∈ Z⁴⊗Z⁴⊗Z⁸: rank = border rank = 9 over Q; 8 over R, every Q_p, Q(√2), Z_p (p=11 and p ≥ 19, p ≠ 17), and the adele ring A_Q | PROVED |
| 4 | An oracle for "rank over Q ≤ 8" (or for border rank) on Z⁴⊗Z⁴⊗Z⁸ computes rank E(Q) and Sha(E/Q)[2] for every elliptic curve E/Q | PROVED (classical 2-descent as input) |
| 5 | Hasse principle holds for pencils (format 2×b×c) over every number field: rank over K equals the maximum of the local ranks | PROVED, using the Grigoriev–JáJá rank formula for pencils over infinite fields (cited, not re-derived) |
| 6 | Asymptotic rank of T_LR over Q is 8, so every point of Strassen's asymptotic spectrum over Q is ≤ 8 on T_LR. For every n, 8ⁿ+1 ≤ border rank ≤ rank of T_LR^{⊗n} over Q ≤ 3·8ⁿ | PROVED |
| 7 | Direct sums: rank over Q of T_LR^{⊕m} is 9m, while it is 8m over every completion. So the Hasse defect of rank is unbounded | PROVED, relying on the repository note IntegralRankAdditivity (field version of its additivity theorem) |

### Conventions

All tensors are order three, in k^a⊗k^b⊗k^c. The **third slices** of T are the matrices T(·,·,e_l^*). Their span W(T) ⊆ Mat_{a×b}(k) is the **slice space**, and r = dim W(T) is the third flattening rank.

**Rank** R_k(T) is the least s with T = Σ_{j≤s} a_j⊗b_j⊗c_j and factors over k. The same definition, with factors in A-modules Aⁿ, gives rank over a commutative ring A.

We use the standard fact that R_k(T) is the least number of rank-one matrices whose span contains W(T). In particular R_k(T) = r exactly when W(T) has a basis of rank-one matrices.

**Border rank** is the algebraic definition (Bini–Capovani–Lotti–Romani; Bürgisser–Clausen–Shokrollahi, *Algebraic Complexity Theory*, Ch. 15). B_k(T) ≤ s means the following: there exist h ≥ 0 and vectors a_j(ε), b_j(ε), c_j(ε) with entries in k[ε] such that Σ_{j≤s} a_j(ε)⊗b_j(ε)⊗c_j(ε) = ε^h T + ε^{h+1}T′(ε). Always r ≤ B_k(T) ≤ R_k(T). The lower bound holds because flattening rank is lower semicontinuous under such degenerations.

For a quadratic form Q on k⁴ write A_Q for its Gram matrix, so that Q(z) = zᵀA_Qz (characteristic ≠ 2). Put ℓ_Q(M) = tr(A_Q M) on Sym₄(k), so ℓ_Q(zzᵀ) = Q(z). The **Veronese image** of z is v(z) = zzᵀ.

---

### 1. Lemma (rank-one-free slice spaces)

**Statement.** Let k be any field and T ∈ k^a⊗k^b⊗k^c with slice space W of dimension r. If W contains no matrix of rank exactly one, then B_k(T) ≥ r+1. In particular R_k(T) ≥ r+1.

**Proof.**
1. Suppose B_k(T) ≤ r. Take a degeneration of length s ≤ r as in the definition. Put T(ε) = ε^{-h}Σ_j a_j⊗b_j⊗c_j. This is a tensor over R = k[[ε]] with T(0) = T. Let F = k((ε)).
2. Choose r third coordinates l whose slices X_l(0) of T form a basis of W, and let X_l(ε) be the corresponding slices of T(ε).
3. The X_l(ε) are F-linearly independent. Suppose Σ f_l X_l(ε) = 0 with not all f_l zero. Scale so the least valuation is 0 and reduce modulo ε. This gives a nontrivial relation among the X_l(0), which is impossible.
4. Every third slice of T(ε) lies in V = span_F{a_j b_jᵀ}, which has dimension ≤ s ≤ r. Hence s = r, V = span_F{X_l(ε)}, and every a_j b_jᵀ has rank exactly one.
5. Take one such term ab^T. Multiply a and b by powers of ε so that a, b are primitive vectors over R, meaning they lie in Rⁿ and not in εRⁿ. Then M = abᵀ lies in V ∩ Mat(R), and its reduction M̄ = ā b̄ᵀ has rank exactly one.
6. Every N ∈ V ∩ Mat(R) has the form Σ f_l X_l(ε) with all f_l ∈ R. Otherwise let −e < 0 be the least valuation and multiply by ε^e. The left side then lies in εMat(R), and reducing gives a nontrivial relation among the X_l(0).
7. So M̄ = Σ f̄_l X_l(0) ∈ W, and M̄ has rank one. This contradicts the hypothesis. ∎

**Remark.** Over an algebraically closed field this is the familiar fact that a limit of rank-one bases leaves rank-one points in the limit space. The content here is that it holds over **every** field, using only reduction of k((ε))-points to k-points. This is what makes arithmetic obstructions survive degeneration.

---

### 2. Theorem (tensors from intersections of two quadrics)

**Setup.**
- K is a field of characteristic 0. Q₁, Q₂ are linearly independent quadratic forms over K in four variables.
- C = {Q₁ = Q₂ = 0} ⊂ P³ is a smooth complete intersection, hence a smooth geometrically irreducible curve of genus one.
- W_C = {M ∈ Sym₄(K) : ℓ_{Q₁}(M) = ℓ_{Q₂}(M) = 0}, so dim W_C = 8.
- T_C = Σ_{l=1}^{8} B_l ⊗ e_l ∈ K⁴⊗K⁴⊗K⁸ for a basis B_1, …, B_8 of W_C. Its slice space is W_C and its third flattening rank is 8.

**Statement.** For every field L ⊇ K:
- (a) The rank-one matrices in W_C ⊗ L are exactly λzzᵀ with λ ∈ L^* and z ∈ L⁴ a cone point of C(L).
- (b) R_L(T_C) = 8 if and only if v(C(L)) spans W_C⊗L. This holds whenever C(L) is infinite. Then B_L(T_C) = 8 as well.
- (c) If C(L) = ∅, then B_L(T_C) ≥ 9 and R_L(T_C) ≥ 9.
- (d) Let K be a number field and suppose C(K_v) ≠ ∅ for every place v. Then R_{K_v}(T_C) = B_{K_v}(T_C) = 8 for every v, and R_K(T_C) ≤ 9.
- (e) Consequently, if C is a counterexample to the Hasse principle over K, then R_K(T_C) = B_K(T_C) = 9 while every completion gives 8.

**Proof.**

(a) A symmetric rank-one matrix uvᵀ = vuᵀ forces v = λu. Then ℓ_{Q_i}(λuuᵀ) = λQ_i(u), which vanishes exactly when the point [u] lies on C.

(b) The first equivalence follows from (a) and the conventions. Now suppose C(L) is infinite.
- C is an irreducible curve, so C(L) is Zariski dense in it.
- Let φ be a linear functional on W_C⊗L that vanishes on v(C(L)). Extend φ to Sym₄(L) as ℓ_Q for some quadric Q.
- Then Q vanishes on C(L), hence on C.
- C is a smooth complete intersection. Its homogeneous ideal is (Q₁, Q₂): a regular sequence gives a saturated, unmixed ideal, and it is radical because the scheme is smooth. So the quadrics through C are exactly span(Q₁, Q₂).
- Hence Q lies in span(Q₁, Q₂), and φ = 0 on W_C. So v(C(L)) spans W_C⊗L.

(c) By (a), W_C⊗L contains no rank-one matrix. Apply Lemma 1.

(d) Local rank 8:
- C is smooth, and C(K_v) is nonempty. The implicit function theorem over the complete field K_v gives a neighbourhood of a point homeomorphic to an open subset of K_v, so C(K_v) is infinite.
- Then (b) gives rank 8, and flattening gives border rank ≥ 8.

Global rank ≤ 9:
- The pencil λQ₁+μQ₂ has at most four singular members, so choose a nondegenerate member Q′ over K.
- Q′ vanishes on C(K_v) ≠ ∅, so Q′ is isotropic at every place. By Hasse–Minkowski, Q′ is isotropic over K.
- A nondegenerate isotropic quadric surface is rational: projection from a K-point is birational onto P². So its K-points are Zariski dense.
- The quadric is irreducible, so the only quadrics vanishing on it are multiples of Q′. Hence v(Q′(K)) spans the 9-dimensional space L′ = {ℓ_{Q′} = 0} ⊇ W_C.
- A rank-one basis of L′ gives a decomposition of length 9.

(e) Combine (c) and (d). ∎

---

### 3. Theorem (the explicit Lind–Reichardt tensor)

**The tensor.** Use coordinates (a, b, c, d) and indices 1–4, and set

Q₁ = ac − b²,  Q₂ = a² − 17c² − 2d².

So W = {M ∈ Sym₄ : M₁₃ = M₂₂, M₁₁ = 17M₃₃ + 2M₄₄}. Its integral basis is

- S₁ = E₁₂+E₂₁, S₂ = E₁₄+E₄₁, S₃ = E₂₃+E₃₂, S₄ = E₂₄+E₄₂, S₅ = E₃₄+E₄₃,
- S₆ = E₁₃+E₃₁+E₂₂, S₇ = 17E₁₁+E₃₃, S₈ = 2E₁₁+E₄₄.

T_LR = Σ_l S_l⊗e_l. As a trilinear form:

T_LR(x, y, w) = w₁(x₁y₂+x₂y₁) + w₂(x₁y₄+x₄y₁) + w₃(x₂y₃+x₃y₂) + w₄(x₂y₄+x₄y₂) + w₅(x₃y₄+x₄y₃) + w₆(x₁y₃+x₃y₁+x₂y₂) + w₇(17x₁y₁+x₃y₃) + w₈(2x₁y₁+x₄y₄).

Its entries lie in {0, 1, 2, 17}.

**Statement.**
1. R_Q(T_LR) = B_Q(T_LR) = 9.
2. R and B equal 8 over R, over every Q_p, over Q(√2), and over Z_p for p = 11 and every prime p ≥ 19.
3. R_{A_Q}(T_LR) = 8 over the adele ring. So T_LR has adelic rank 8, while over the diagonal copy of Q its rank is 9.

**Proof.**

*Geometry of C.*
- On the cone ac = b² the points not at the vertex (0,0,0,1) are (λx², λxz, λz², d). The conic ac = b² has the rational parametrisation (x²: xz: z²) over every field.
- The vertex does not lie on Q₂, because −2d² ≠ 0.
- Hence C(L) is in bijection with the points (x: z: y) of weighted projective space satisfying 2y² = x⁴ − 17z⁴ (with y = d/λ). This is the Lind–Reichardt curve.
- It is smooth of genus one because x⁴ − 17z⁴ is squarefree. Equivalently, det(λA₁+μA₂) = −(λμ/2)(λ²+68μ²) has four distinct roots.

*No rational point (Lind 1940, Reichardt 1942).* Proof:
1. Take coprime integers (x, z) ≠ (0, 0) and rational y with 2y² = x⁴ − 17z⁴.
2. Then y is an integer, because 2y² is an integer. Also y ≠ 0, because x⁴ = 17z⁴ has no rational solution.
3. 17 ∤ y. Otherwise 17 | x, and then v₁₇(x⁴ − 17z⁴) = 1 is odd, while v₁₇(2y²) is even.
4. Every odd prime q | y satisfies (q/17) = (17/q) = 1. Indeed q ∤ z, so 17 ≡ (x/z)⁴ is a square mod q.
5. Also (2/17) = (−1/17) = 1. Hence y ≡ t² (mod 17) with t ≢ 0.
6. Then 2t⁴ ≡ x⁴ (mod 17), with 17 ∤ x. So 2 would be a fourth power mod 17.
7. The fourth powers mod 17 are {1, 4, 13, 16}, so this is a contradiction.

*Points at every place.*
- **R, Q₁₇ and Q_p for p ≡ ±1 (mod 8):** 2 is a square there (6² ≡ 2 mod 17, then Hensel). Take (a, b, c, d) = (1, 0, 0, 1/√2).
- **Q₂:** 17 ≡ 1 (mod 16), so 17 = w⁴ in Z₂. Take (w², w, 1, 0).
- **Odd p ≠ 17:** the reduction is a smooth complete intersection of genus one. The roots 0, ∞, ±√−68 of the pencil discriminant stay distinct mod p. Weil's bound gives #C(F_p) ≥ p+1−2√p > 0, and Hensel lifts a smooth point.

*Ranks over Q.*
- Theorem 2(c) gives B_Q ≥ 9.
- An explicit length-9 decomposition: T_LR = Σ_{j=1}^9 z_j⊗z_j⊗γ_j with points on the cone Q₁ = 0:

z₁=(1,0,0,0), z₂=(0,0,1,0), z₃=(1,1,1,0), z₄=(1,−1,1,0), z₅=(4,2,1,0), z₆=(1,0,0,1), z₇=(0,0,1,1), z₈=(1,1,1,1), z₉=(0,0,0,1).

The coefficients S_l = Σ_j γ_{jl} z_jz_jᵀ are listed below (row l, entries j = 1…9). Each identity is checked by hand in two lines; for example S₆ = −E₁₁ − E₃₃ + ½z₃z₃ᵀ + ½z₄z₄ᵀ.

| l | γ_{1l} … γ_{9l} |
|---|---|
| 1 | −2, 1/2, −1/2, −1/6, 1/6, 0, 0, 0, 0 |
| 2 | −1, 0, 0, 0, 0, 1, 0, 0, −1 |
| 3 | 2, −1/2, 1, −1/3, −1/6, 0, 0, 0, 0 |
| 4 | 1, 1, −1, 0, 0, −1, −1, 1, 1 |
| 5 | 0, −1, 0, 0, 0, 0, 1, 0, −1 |
| 6 | −1, −1, 1/2, 1/2, 0, 0, 0, 0, 0 |
| 7 | 17, 1, 0, 0, 0, 0, 0, 0, 0 |
| 8 | 2, 0, 0, 0, 0, 0, 0, 0, 1 |

So R_Q = B_Q = 9. The spanning has an independent proof: the d-degree structure of v(z) on the cone is triangular, with five distinct ratios (x : z) at d = 0, three at d = 1, and z₉.

*Q(√2).*
1. The coprime solutions (x, z, s) of x⁴ − 17z⁴ = s² include (1,0,1), (±3,1,8) and (±7,3,32). These give Q(√2)-points P = (x², xz, z², s/√2) of C together with their conjugates.
2. In the coordinates (M₁₂, M₁₄, M₂₃, M₂₄, M₃₄, M₁₃, M₃₃, M₄₄) of W, the pair v(P), v(P̄) spans the same space over Q(√2) as two rational vectors:
   - the rational part (x³z, 0, xz³, 0, 0, x²z², z⁴, (x⁴−17z⁴)/2);
   - the √2 part (s/2)(0, x², 0, xz, z², 0, 0, 0).
3. The rational parts carry the five binary quartic monomials evaluated at five distinct points of P¹, so they are independent and span a 5-dimensional coordinate block.
4. The √2 parts carry s·(x², xz, z²) at three distinct points with s ≠ 0, so they span the remaining 3 coordinates.
5. Hence these ten rank-one matrices span W over Q(√2), and R_{Q(√2)}(T_LR) = 8. This also covers R and every Q_p with √2 ∈ Q_p, independently of the density argument.

*Z_p for p ≥ 19 (p ≠ 17).*
1. W_{Z_p} = Z_p-span(S_l) is saturated in Sym₄(Z_p), by the coordinate description.
2. The reduction C_{F_p} is a smooth complete intersection, and #C(F_p) ≥ p+1−2√p ≥ 12 > 8 for p ≥ 19.
3. A quadric not in the pencil cuts C in a divisor of degree 8, so it vanishes on at most 8 points. Hence the images of v on C(F_p) span W_{F_p}.
4. Choose 8 such points spanning W_{F_p}. Lift them by Hensel to primitive points z_j ∈ C(Z_p).
5. By Nakayama the matrices z_jz_jᵀ form a Z_p-basis of W_{Z_p}. So S_l = Σ g_{jl} z_jz_jᵀ with g ∈ GL₈(Z_p), and R_{Z_p} = 8.
6. For p = 11, direct enumeration shows the 12 points of C(F₁₁) span W_{F₁₁}; see the enumeration data.

*Adeles.*
- Use Z_p-decompositions for p = 11 and all p ≥ 19 (p ≠ 17), and Q_v-decompositions at the finitely many remaining places. Together they form a decomposition of length 8 with factors in A_Q, because a restricted product allows finitely many non-integral components.
- The lower bound 8 follows by projecting to any one component. ∎

---

### 4. Theorem (Mordell–Weil rank from rational tensor rank in fixed format)

**Statement.** There is an algorithm that, given an elliptic curve E/Q and an oracle for the predicate "R_Q(T) ≤ 8" on integer tensors T ∈ Z⁴⊗Z⁴⊗Z⁸, computes rank E(Q) and the group Sha(E/Q)[2]. The same holds for the predicate "B_Q(T) ≤ 8".

**Inputs used.** These are classical facts about complete 2-descent. References: Birch and Swinnerton-Dyer, *Notes on elliptic curves I*, J. reine angew. Math. 212 (1963); Cremona, *Algorithms for Modular Elliptic Curves* (2nd ed.), §3.6; Cremona, Fisher, O'Neil, Simon and Stoll, *Explicit n-descent on elliptic curves I*, J. reine angew. Math. 615 (2008).
- The 2-Selmer group Sel²(E/Q) is effectively computable.
- Each class c is represented by an integral binary quartic g_c that is squarefree and everywhere locally soluble.
- c lies in the image of the Kummer map δ: E(Q)/2E(Q) → Sel² if and only if the 2-covering D_c: y² = g_c(x, z) has a rational point. In that case D_c ≅ E over Q.
- The torsion subgroup E(Q)_tors and its image δ(E(Q)_tors) are computable (Nagell–Lutz).

**Proof.**
1. *Encoding each class.* For a class c write g_c = g₀x⁴ + g₁x³z + g₂x²z² + g₃xz³ + g₄z⁴. Put Q₁ = ac − b² and Q₂ = d² − (g₀a² + g₁ab + g₂ac + g₃bc + g₄c²).
   - As in Theorem 3, C_c = {Q₁ = Q₂ = 0} ≅ D_c, a smooth genus-one curve because g_c is squarefree.
   - W_{C_c} = {M₁₃ = M₂₂, M₄₄ = g₀M₁₁ + g₁M₁₂ + g₂M₁₃ + g₃M₂₃ + g₄M₃₃} has an explicit integral basis, giving an integer tensor T_c ∈ Z⁴⊗Z⁴⊗Z⁸.
2. *Deciding each class.* If c ∈ δ(E(Q)_tors), record c as in the image. Otherwise query the oracle on T_c.
   - If c is not in the image of δ, then C_c(Q) = ∅. Theorem 2(c) gives B_Q(T_c) ≥ 9, so the answer is "no".
   - If c = δ(P) is in the image, then P has infinite order, since c ∉ δ(E(Q)_tors). So E(Q) is infinite. C_c(Q) ≠ ∅ gives C_c ≅ E, so C_c(Q) is infinite, and Theorem 2(b) gives R_Q(T_c) = B_Q(T_c) = 8. The answer is "yes".
3. *Output.* This determines im δ ≅ E(Q)/2E(Q). Hence rank E(Q) = dim_{F₂} im δ − dim_{F₂} E(Q)[2], and Sha(E/Q)[2] ≅ Sel²/im δ. ∎

**Comment.** Existing algorithms for rank E(Q) terminate only under a hypothesis such as finiteness of Sha(E)[2^∞]. So an algorithm deciding rational rank of 4×4×8 integer tensors would give the first unconditional algorithm for Mordell–Weil ranks. For format 4×4×8, the predicate "rank ≤ 8" is semi-decidable by searching decompositions; certifying a rank of 9 is exactly as hard as certifying that a locally soluble 2-covering has no rational point.

This contrasts with unbounded formats, where the repository note GeometryReturn (Tensor.md) already gives undecidability via the Diophantine definition of Z in Q (Bhargava–Burungale, arXiv 2611.16130). Here the format is fixed and tiny.

---

### 5. Theorem (Hasse principle for pencils)

**Statement.** Let K be a number field and T ∈ K²⊗K^b⊗K^c. Then R_K(T) = max_v R_{K_v}(T). Moreover equality R_K(T) = R_{K_v}(T) holds for a set of finite places v of positive density.

**Input.** The Grigoriev–JáJá formula: Grigoriev (1978); JáJá, *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979); see Bürgisser–Clausen–Shokrollahi §19.1. For a pencil over an infinite field k,

R_k(T) = Σ(ε_i+1) + Σ(η_j+1) + N + δ_k.

- ε_i, η_j are the minimal indices and N is the size of the regular part.
- δ_k counts the invariant polynomials f₁ | f₂ | … | f_m of the regular part (binary forms) that are **not** products of pairwise non-proportional linear forms over k.

We use this formula in its version over arbitrary infinite fields and did not re-derive it. The minimal indices, N and the f_j are computed from gcds of minors, so they do not change under field extension.

**Proof.**
1. Call f "split-distinct over L" if it is a product of pairwise non-proportional linear forms over L.
2. If f_{j+1} is split-distinct, so is its divisor f_j. Hence δ_L = m − j_L, where j_L is the largest index with f_{j_L} split-distinct over L. Always δ_{K_v} ≤ δ_K.
3. If δ_K = 0 there is nothing to prove. Otherwise let f = f_{j_K+1}.
   - If f has a repeated factor, it is non-split-distinct over every K_v.
   - Otherwise f has an irreducible factor g over K of degree ≥ 2.
4. The Galois group of g acts transitively on its roots. By Jordan's lemma it contains an element with no fixed root. By Chebotarev, a positive density of places v is unramified with such a Frobenius element. At those v, g has no root in K_v, so f is not split-distinct over K_v.
5. At those v we get δ_{K_v} = δ_K, and hence R_{K_v}(T) = R_K(T). ∎

**Consequence.** A Hasse failure needs both of the two smaller dimensions to be ≥ 3. Our example is 4×4×8.

---

### 6. Proposition (asymptotic spectrum and tensor powers of T_LR)

**Statement.**
- (a) Let K/k be a finite extension of degree d with k-basis ω_α. Let λ: K → k be k-linear with λ(1) = 1, and put τ_λ = Σ λ(ω_αω_βω_γ) e_α⊗e_β⊗e_γ ∈ k^d⊗k^d⊗k^d. Then R_k(X) ≤ R_k(τ_λ)·R_K(X) for every tensor X over k. In particular the asymptotic rank R̃ (defined in the textbook *Arithmetic Tensor Geometry Done Right*, Ch. 5) satisfies R̃_k(X) = R̃_{k̄}(X).
- (b) R̃_Q(T_LR) = 8. Every spectral point φ over Q (textbook Def. 5.1) satisfies φ(T_LR) ≤ 8, with equality at the third cut rank (textbook Ch. 2).
- (c) For every n ≥ 1, 8ⁿ+1 ≤ B_Q(T_LR^{⊗n}) ≤ R_Q(T_LR^{⊗n}) ≤ 3·8ⁿ.

**Proof.**

(a) Write a K-decomposition X = Σ_j a_j⊗b_j⊗c_j, and expand each factor as a = Σ_α ω_α a^α with a^α over k.
- X has entries in k and λ fixes k, so applying λ entrywise gives X = Σ_j Σ λ(ω_αω_βω_γ) a_j^α⊗b_j^β⊗c_j^γ.
- Each inner sum is the image of τ_λ under the linear maps e_α ↦ a_j^α (and likewise for b, c).
- For the second claim: every k̄-decomposition of X^{⊗m} is defined over some finite extension K, so R_k(X^{⊗mn}) ≤ R_k(τ_λ)·R_{k̄}(X^{⊗m})ⁿ. Take n-th roots and let n → ∞, then m → ∞.

(b) and (c), upper bounds.
- Take K = Q(√2) and λ the rational part. Then τ_λ = e₀₀₀ + 2(e₀₁₁ + e₁₀₁ + e₁₁₀) is a 2×2×2 tensor, so its rank is ≤ 3. Its Cayley hyperdeterminant is 32, a non-square, so its rank is exactly 3.
- By Theorem 3, R_{Q(√2)}(T^{⊗n}) ≤ 8ⁿ. Part (a) then gives R_Q(T^{⊗n}) ≤ 3·8ⁿ, hence R̃_Q(T_LR) ≤ 8.

(b) and (c), lower bounds.
1. The third flattening rank of T^{⊗n} is 8ⁿ, so R̃_Q(T_LR) ≥ 8.
2. The slice space of T^{⊗n} is W^{⊗n}, embedded by Kronecker products.
3. Claim: if W ⊂ Mat_{a×b} and W′ ⊂ Mat_{a′×b′}, and Z = uvᵀ ∈ W⊗W′ has rank one, then W and W′ both contain rank-one matrices. To see this, write u = Σ_{i′} u_{i′}⊗e_{i′} and v = Σ_{j′} v_{j′}⊗e_{j′}. Then Z = Σ (u_{i′}v_{j′}ᵀ)⊗E_{i′j′}. Contracting with the functional dual to E_{i′j′} gives u_{i′}v_{j′}ᵀ ∈ W. Choose u_{i′} ≠ 0 ≠ v_{j′}. The same argument applies to W′.
4. By induction W^{⊗n} contains no rational rank-one matrix, and Lemma 1 gives B_Q ≥ 8ⁿ+1.
5. Spectral points are bounded by asymptotic rank: φ(T)ⁿ = φ(T^{⊗n}) ≤ R(T^{⊗n}). ∎

So the arithmetic obstruction appears in **every** tensor power, yet costs at most a bounded factor. Asymptotically, Strassen's spectrum over Q does not see it at all.

---

### 7. Corollary (unbounded Hasse defect for rank)

**Statement.** For every m ≥ 1, R_Q(T_LR^{⊕m}) = 9m, while R_{Q_v}(T_LR^{⊕m}) = 8m for every place v.

**Proof.**
- The upper bounds come from concatenating decompositions.
- For the lower bound we use the additivity theorem of the repository note IntegralRankAdditivity (Exact.md): R(⊕T_i) ≥ Σ r_i + #{i : R(T_i) > r_i}.
- That note states the theorem for integral rank. Its induction uses only dimensions over Q. In its final step, any basis of a space of matrices of rank ≤ 1 consists of rank-one matrices, and over Q the lattice argument is not needed. So the proof gives the same inequality for rank over Q.
- We did not re-check its component and weighted-dimension lemmas. ∎

The corresponding statement for border rank is open (Question 1).

---

## What is new relative to the sources

1. Lemma 1 is folklore over algebraically closed fields. The arithmetic use over Q, through reduction of Q((ε))-points, is new here.
2. Theorem 2 is a dictionary between tensor rank of 4×4×8 tensors and rational points on genus-one quartics, with border rank included. We know of no prior statement.
3. Theorem 3 gives the first Hasse failure for **border** rank, in format 4×4×8, together with adelic and Z_p ranks. The repository note GeometryReturn had 19×19×326 and rank only, and its slice space contains rational rank-one points at infinity, so Lemma 1 does not apply there.
4. Theorem 4 is a new fixed-format reduction from Mordell–Weil rank and Sha[2] to rational tensor rank.
5. Theorem 5 is new as stated: Hasse principle for pencils, by Chebotarev on the Grigoriev–JáJá invariants.
6. Proposition 6 computes the exact asymptotic rank and spectral bound for the counterexample tensor (textbook Ch. 5 crossed with Theorem 3). The persistence of the defect in all powers is new.
7. Corollary 7 combines IntegralRankAdditivity with Theorem 3.

## Enumeration-only data

All runs are C++ (`g++ -O2 -std=c++17`), each under two minutes. Programs are beside this report: search.cpp, checks.cpp, decomp9.cpp, integral.cpp.

- The 8 slices are independent (rank mod 10⁹+7).
- The nine cone points z₁ … z₉ have determinant −12 in the coordinates of L′ = {M₁₃ = M₂₂}. The table of γ was recomputed exactly in rational arithmetic, and all 8 systems are consistent.
- The ten Q(√2)-points give rank 8 (mod 10⁹+7).
- Solutions of x⁴ − 17z⁴ = s² with |x|, z ≤ 20000, as ratios (x : z): (1:0), (±3:1), (±7:3), (±9:4), (±33:4), (±49:24), (±143:21), (±1439:315), (±1889:672), (±2139:55), (±10467:2783), (±10641:2060), (±10913:3384), (±18603:9017).
- #C(F_p) and the rank of the Veronese images in W_{F_p}:

| p | #C(F_p) | rank in W_{F_p} |
|---|---:|---:|
| 3 | 4 | 4 |
| 5 | 2 | 2 |
| 7 | 8 | 7 |
| 11 | 12 | 8 |
| 13 | 8 | 7 |
| 19 | 20 | 8 |
| 23 | 24 | 8 |

  So the F_p-lifting argument gives Z_p-rank 8 for p = 11, 19, 23, but not for p = 3, 5, 7, 13.
- There are no rational points on 2y² = x⁴ − 17z⁴ with |x|, z ≤ 300, consistent with Theorem 3.
- Random searches (several million 9-subsets of small integral cone points) found no 9-term **integral** decomposition. Over Z only 9 ≤ R_Z(T_LR) ≤ 10 is known; the upper bound comes from the unimodular rank-one basis E_ii, (e_i+e_j)(e_i+e_j)ᵀ of Sym₄(Z).

## Open questions

1. Is B_Q(T_LR^{⊕m}) = 9m? Lemma 1 gives only 8m+1.
2. Determine lim_n R_Q(T_LR^{⊗n})/8ⁿ, which lies in [1, 3]. Is R_Q(T_LR⊗T_LR) = 65?
3. Smallest Hasse failure. Pencils satisfy the principle (Theorem 5). Does some 3×3×c tensor fail it? A natural candidate is the 3×3×6 tensor of a determinantal representation of a Selmer-type plane cubic whose Jacobian has positive rank. Is 4×4×8 minimal among tensors with both small dimensions equal to 4?
4. Find R_Z(T_LR) ∈ {9, 10}, and R_{Z_p}(T_LR) for p ∈ {2, 3, 5, 7, 13, 17}.
5. Is rank over Q decidable on Z⁴⊗Z⁴⊗Z⁸ assuming finiteness of Sha? General 4×4×8 tensors have rank-one loci other than genus-one curves.
6. Is "B_Q(T) = third flattening rank" undecidable in unbounded formats? A reduction from Hilbert's tenth problem over Q through Lemma 1 would need no-instances with rank-one-free slice spaces. Those require control of rational points at infinity, which the construction in GeometryReturn (Tensor.md) does not have.
