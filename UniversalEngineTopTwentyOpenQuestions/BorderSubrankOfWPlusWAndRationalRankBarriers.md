# Border subrank of W ⊕ W is 2, and an elliptic barrier for rank ≤ 4 over Q in 3×3×3

## Headline

Border subrank of W ⊕ W is 2 over every algebraically closed field of characteristic ≠ 3. This is the first open case of additivity for factor-critical graph tensors. The proof is an explicit degree-12 SL₃³-invariant that vanishes on every sum of two tangent vectors to Seg(P²×P²×P²) and equals 5184 at U₃. In 3×3×3 at r = 4 there is an elliptic barrier: an explicit integer family T_{a,b} with rank_Q T_{a,b} ≤ 4 ⟺ rank E_{a,b}(Q) ≥ 1, for every E_{a,b}: y² = x³+ax²+bx with E(Q)_tors ≅ Z/2. The rank-one-locus question is settled at both sizes: no positive-genus curve components at r = 5, and an explicit elliptic component at r = 6.

## Results

| # | What we got | Status |
|---|---|---|
| Q11 | Explicit concise 3×3×3 integer family T_{a,b} with rank_Q T_{a,b} ≤ 4 ⟺ rank E_{a,b}(Q) ≥ 1 whenever E_{a,b}(Q)_tors ≅ Z/2. So deciding "rank_Q ≤ 4" on 3×3×3 decides Mordell–Weil positivity for all these curves | PROVED (reduction). Decidability itself: OPEN, now at least as hard as Mordell–Weil positivity |
| Q12 | Consequence of Q11: the arithmetic barrier sits at r = 4, the first value not known to be decidable. The least undecidable r is still unknown | OPEN (threshold map sharpened) |
| Q13 | r = 5: no irreducible component of positive geometric genus, for any concise L ⊂ K^{b×c} with b, c ≥ 3. r = 6: explicit 6×3×3 tensor whose rank-one locus is exactly an elliptic curve E (degree-6 normal embedding). Over Q it yields a Mordell–Weil barrier at r = 6 | PROVED (both) |
| Q14 | Conjecture TM not settled. Its graph-tensor consequence holds in the first case not covered before (two disjoint triangles) | OPEN |
| Q15 | Q̲(W⊕W) = 2 over every algebraically closed field of characteristic ≠ 3 (char 2 from the cited char-2 bound). Corollary: Q̲(T_G) = ν(G) for a new class of graphs. Additivity for general sums of factor-critical components remains open | PROVED (first case); general case OPEN |

Conventions are those of the repository notes UniversalEngineTopFiftyCrossingsII/HalfSliceSubrankBound.md (subrank Q, border subrank Q̲, U_r, graph tensors T_G) and UniversalEngineTopFiftyCrossingsII/RationalRankSmallFormats.md (concision, slice criterion). K̄ denotes an algebraic closure, and G = GL₃×GL₃×GL₃ acts on V = K³⊗K³⊗K³.

---

## Q15 Border subrank of W ⊕ W (PROVED, char ≠ 3)

**Theorem 1.** Let K be algebraically closed of characteristic ≠ 3. Then Q̲(W ⊕ W) = 2. Equivalently, U₃ is not in the Zariski closure X of {Θ₁ + Θ₂}, where Θ_t = p_t⊗q_t⊗s'_t + p_t⊗q'_t⊗s_t + p'_t⊗q_t⊗s_t (p_t, …, s'_t ∈ K³).

**Step 0 (reduction).** Write W_t = e₀e₀e₁ + e₀e₁e₀ + e₁e₀e₀ on the t-th copy. A triple of maps K⁴→K³ sends e₀, e₁ of copy t to p_t, p'_t in mode 1, and likewise to q_t, q'_t and s_t, s'_t in modes 2 and 3. It sends W⊕W to Θ₁+Θ₂, and every Θ₁+Θ₂ arises this way. So Q̲(W⊕W) ≥ 3 ⟺ U₃ ∈ X. The lower bound Q̲ ≥ 2 holds by restricting to one index of each copy.

**Step 1 (X = closure of G·E₀).** Let E₀ ⊂ V be spanned by the 14 coordinate tensors e_{ijk} having at least two indices equal to 1, or at least two equal to 2. This is the sum of the affine tangent spaces of the Segre variety at e₁⊗e₁⊗e₁ and e₂⊗e₂⊗e₂. If p₁, p₂ are independent, and likewise q₁, q₂ and s₁, s₂, some g ∈ G maps them to e₁, e₂, and then g·(Θ₁+Θ₂) ∈ E₀. Such tuples are dense, so X = closure(G·E₀).

**Step 2 (weight lemma).** Let F be a homogeneous polynomial on V invariant under SL₃³. Invariance under the diagonal torus of SL₃³, over the infinite field K, forces every monomial of F to use each index value equally often in each mode. So deg F = 3k, with counts (k, k, k) in every mode. Restrict to E₀ and put u₁ = x₁₁₃, u₂ = x₁₃₁, u₃ = x₃₁₁, v₁ = x₂₂₃, v₂ = x₂₃₂, v₃ = x₃₂₂.

* Every coordinate of E₀ carries index 3 at most once.
* A monomial of degree 3k with k threes in each mode therefore consists only of u's and v's.
* Count index 3 in mode 3: #u₁ + #v₁ = k. Count index 1 in modes 1, 2 and 3: #u₁ + #u₂ = #u₁ + #u₃ = #u₂ + #u₃ = k.
* So #u_i = #v_i = k/2.

Hence F|_{E₀} = 0 if k is odd, and F|_{E₀} = F(Z₀)·(u₁u₂u₃v₁v₂v₃)^{k/2} if k is even, where

  Z₀ = e₁₁₃ + e₁₃₁ + e₃₁₁ + e₂₂₃ + e₂₃₂ + e₃₂₂ ∈ E₀.

In particular F|_{E₀} ≡ 0 whenever F(Z₀) = 0.

**Step 3 (the invariant).** A full contraction of copies of T with Levi-Civita symbols, two (resp. four) in each mode, is an SL₃³-invariant with integer coefficients. It is semi-invariant under G: F(g·T) = (det g₁ det g₂ det g₃)^{k}F(T). Let I₆ (degree 6) and J (degree 12) be the contractions whose groupings of tensor copies are listed in the output of `wwcert.cpp`:

* I₆: mode 1 {1,2,3}{4,5,6}; mode 2 {6,2,3}{1,5,4}; mode 3 {1,4,2}{6,3,5};
* J: mode 1 {1,2,3}{4,5,6}{7,8,9}{10,11,12}; mode 2 {3,7,2}{4,8,9}{6,1,10}{11,5,12}; mode 3 {9,2,10}{11,5,4}{1,3,6}{7,8,12}.

`wwcert.cpp` evaluates these exactly in 128-bit integer arithmetic. This is a finite computation on 0/1 tensors:

  I₆(U₃) = −6, J(U₃) = 0, I₆(Z₀) = −48, J(Z₀) = −144.

Put F = I₆(Z₀)²·J − J(Z₀)·I₆² = 2304·J + 144·I₆². It is an integer SL₃³-invariant of degree 12 with F(Z₀) = 0, and

  F(U₃) = 2304·0 + 144·36 = 5184 = 2⁶·3⁴.

**Step 4 (conclusion).** By Step 2, F|_{E₀} ≡ 0, as a polynomial identity over Z, hence over K. By semi-invariance F vanishes on G·E₀, and so on its closure X (Step 1). But F(U₃) = 5184 ≠ 0 in characteristic ≠ 2, 3. Hence U₃ ∉ X and Q̲(W⊕W) ≤ 2. In characteristic 2 the bound Q̲ ≤ ν(supp) = 2 is the hyperdeterminant bound quoted in HalfSliceSubrankBound.md §6 (from the repository note on subrank complexity). ∎

**Remark (conceptual proof in characteristic 0).** Over C, Step 2 shows that π(X) lies on the weighted line π(C·Z₀), where π is the SL₃³ quotient map. Both Z₀ and U₃ have all three marginals scalar: the slices of Z₀ in each mode have disjoint supports of size 2. So both are critical points, and by Kempf–Ness their orbits are closed. If U₃ ∈ X, the fibre of π through U₃ would contain the closed orbits of U₃ and λZ₀, so Z₀ ∈ G·U₃. That is impossible: the mode-3 slice space of Z₀ is {[[z₃,0,z₁],[0,z₃,z₂],[z₁,z₂,0]]}, which contains no rank-one matrix (the (1,2)×(1,2) minor forces z₃ = 0, then the (1,3)×(1,3) minor forces z₁ = 0, and so on). The slice space of every element of G·U₃ is spanned by rank-one matrices. So the same argument shows U₃ ∈ X ⟺ Z₀ ∈ G·U₃.

**Corollary 2.** Let char K ≠ 3 and let G be a 3-coloured graph with Gallai–Edmonds partition (D, A, C). Suppose the components of G[D] with more than one vertex are either at most one factor-critical graph or exactly two triangles, and τ(G[C]) = |C|/2 (e.g. G[C] bipartite). Then Q̲(T_G) = Q(T_G) = ν(G).

*Proof.* We use four inputs.

* HalfSliceSubrankBound.md, Corollary (e): Q̲(T_G) ≤ |A| + Q̲(T_{G−A}).
* T_{G−A} is the direct sum over components.
* The argument in the proof of that note's Theorem 1 (quotient by the saturated images of slice spaces, then the corank lemma) shows Q̲(T ⊕ T') ≤ Q̲(T) + SR(T') for any T, T'.
* SR(T_{G[C]}) = τ(G[C]) = |C|/2 (Theorem 2 there).

The D-part contributes Q̲(W⊕W) = 2 = Σ(|K|−1)/2 by Theorem 1, or ⌊|K|/2⌋ = (|K|−1)/2 for a single factor-critical K by Theorem 2 there, since K has a near-perfect matching. Singletons contribute 0. The Gallai–Edmonds formula gives ν = |A| + Σ_{K ⊂ D}(|K|−1)/2 + |C|/2, and ν ≤ Q holds always. ∎

**Open.** Q̲(W^{⊕k}) = k for k ≥ 3, and additivity over arbitrary factor-critical sums. The weight lemma no longer forces a single torus-invariant monomial on the analogous E₀ ⊂ (K^{k+1})^{⊗3}, so the argument does not extend directly. Characteristic 3 is also open: there I₆(U₃) ≡ J(U₃) ≡ 0.

---

## Q11 Rank ≤ 4 over Q in 3×3×3: an elliptic barrier (PROVED reduction)

**The family.** For a, b ∈ Z with b(a²−4b) ≠ 0, let T_{a,b} ∈ Z³⊗Z³⊗Z³ have mode-3 slice pencil

  M(X,Y,Z) = [[−X, 0, Y], [0, Z, X], [Y, X, −aX − bZ]],  det M = X³ + aX²Z + bXZ² − Y²Z.

So the determinant cubic is the Weierstrass curve E = E_{a,b}: y² = x³ + ax² + bx, with flex O = (0:1:0) and rational 2-torsion point t = (0,0). T_{a,b} is concise: a smooth determinant is neither identically 0 nor a cone.

**Theorem 3.** If E(Q)_tors ≅ Z/2, then rank_Q T_{a,b} ≤ 4 ⟺ rank E(Q) ≥ 1. Over Q̄ the rank is 4 in all cases.

So any algorithm for "rank_Q T ≤ 4" on concise integer 3×3×3 tensors would decide Mordell–Weil positivity for every curve y² = x³+ax²+bx with torsion Z/2. Torsion is computable (Nagell–Lutz), and positivity is not known to be decidable for this family; it is decidable if Ш is finite.

**Lemma A (decompositions see a quadrilateral inscribed in C).** Let T be a 3×3×3 tensor whose mode-3 determinant cubic C is smooth, and T = Σ_{i=1}^4 a_i⊗b_i⊗c_i. Put ℓ_i(z) = c_i·z. Then:

* (i) the ℓ_i are pairwise non-proportional;
* (ii) det T(z) = Σ_i κ_i Π_{j≠i} ℓ_j(z) with κ_i = det A_{−i} det B_{−i} ≠ 0, where A = [a₁…a₄], B = [b₁…b₄], and A_{−i} is A without column i;
* (iii) ℓ_i ∩ C is exactly the three vertices v_{ij} = ℓ_i ∩ ℓ_j, j ≠ i, with multiplicity.

*Proof.* (ii) is Cauchy–Binet for T(z) = A·diag(ℓ(z))·Bᵀ. If ℓ₁ ∝ ℓ₂, then on ℓ₁ = 0 the matrix T(z) = ℓ₃x₃ + ℓ₄x₄ has rank ≤ 2, so ℓ₁ divides det T, which is impossible for smooth C. On ℓ_i = 0 every term of (ii) except the i-th vanishes. This gives (iii), and κ_i ≠ 0, since otherwise ℓ_i | C. ∎

**Lemma B (the class of the representation).** For z ∈ C, T(z) has rank exactly 2: rank ≤ 1 would make z a singular point. Let κ_R : C → P² send z to the right kernel of T(z), and let F = κ_R*O(1), H = O_C(1) and N = F − H ∈ Pic⁰(C). Then:

* (a) In a decomposition as in Lemma A, the three vertices not on ℓ_i form a divisor in |F|, and the three on ℓ_i form one in |H|. Consequently 2N = 0, N ≠ 0, and with the labels p = v₁₂, q₁ = v₁₃, q₂ = v₁₄, r₁ = v₂₃, r₂ = v₂₄, s = v₃₄, N equals the point p + q₁ + r₁ − q₂ − r₂ − s of E = Jac(C) (group law with origin a flex).
* (b) Conversely, for q₁, q₂ ∈ C and t ∈ E[2]∖{0} put p = −q₁−q₂, r₁ = q₂+t, r₂ = q₁+t, s = −q₁−q₂−t. Then the lines ℓ₁ = pq₁q₂, ℓ₂ = pr₁r₂, ℓ₃ = q₁r₁s, ℓ₄ = q₂r₂s form such a configuration, with N = t.

*Proof.* (a) In a basis with A = [I | α], B = [I | β], the kernel of T(z) = diag(ℓ₁,ℓ₂,ℓ₃) + ℓ₄αβᵀ is [α₁ℓ₂ℓ₃ : α₂ℓ₁ℓ₃ : α₃ℓ₁ℓ₂]. This is a net of conics with simple base points v₁₂, v₁₃, v₂₃, so deg F = 6 − 3 = 3. At v_{jk} the matrix is a sum of the two rank-one terms m, n ∉ {j,k}, so its kernel is b_m × b_n. Hence the three vertices off ℓ_i map into the line b_i^⊥, and since deg F = 3 they form a divisor in |F|. The vertices on ℓ_i are ℓ_i ∩ C ∈ |H| by Lemma A(iii). Subtracting the F-divisors off ℓ₃ and off ℓ₄ from the H-divisors on ℓ₁ and on ℓ₂ gives 2F ~ 2H. The group-law expression follows from N = (v₁₂+v₁₃+v₂₃) − (v₁₄+v₂₄+v₃₄). N ≠ 0 because a nonzero 2-torsion difference is forced: collinearity gives q₁+q₂ = r₁+r₂, and then r₁ = q₂ + N, where r₁ ≠ q₂ for distinct lines. (b) The collinearities are p+q₁+q₂ = 0, p+r₁+r₂ = 0, q₁+r₁+s = 0 and q₂+r₂+s = 0, and substituting gives N = t. ∎

**Lemma C (realising a configuration).** Let C be a smooth plane cubic over a field k of characteristic 0, and let ℓ₁, …, ℓ₄ be k-rational lines in a configuration of Lemma B(b). Then there is T' over k with det T' = C, rank_k T' ≤ 4 and N(T') = t.

*Proof.* No four of the six vertices are collinear, so they impose independent conditions on cubics. The four products Π_{j≠i}ℓ_j are independent, since only the i-th survives on ℓ_i, so they span the 4-dimensional space of cubics through the vertices. Hence C = Σγ_iΠ_{j≠i}ℓ_j with γ_i ∈ k, all γ_i ≠ 0 by smoothness. Choose A ∈ k^{3×4} with maximal minors γ_i, and B with all maximal minors 1 (any Plücker vector of Gr(3,4) is realised). Put T' = Σ a_i⊗b_i⊗c_i. N(T') = t by Lemma B(a). ∎

**Lemma D (classification, with descent).** Two 3×3 linear determinantal representations over Q of the same smooth cubic with isomorphic F are equivalent under GL₃(Q)×GL₃(Q) acting on modes 1 and 2.

*Proof.* Over Q̄ this is Beauville, *Determinantal hypersurfaces*, Michigan Math. J. 48 (2000), Prop. 3.1, applied to the transposed pencil, whose cokernel sheaf is F. The equivalences from one representation to the other form a torsor under the stabiliser. The stabiliser is the group of automorphisms of the line bundle F, namely G_m acting as (λ, λ⁻¹). By Hilbert 90 the torsor has a rational point. ∎

*Proof of Theorem 3.*

* **Q̄-rank 4.** M is symmetric, so the left and right kernel maps agree. The adjugate, which has no zeros on C, is the Segre product of the two kernels, so 2F ~ O_C(2) and 2N = 0. Also N ≠ 0, since otherwise F ≅ O(1), contradicting Beauville's condition H⁰(F(−1)) = 0. By Lemmas B(b), C and D over Q̄, T_{a,b} has rank ≤ 4 there. It has rank ≥ 4, since rank 3 would make the cubic a triangle.
* **N = t.** N is a Galois-invariant nonzero 2-torsion class, and E(Q)[2] = {O, t}.
* **(⇐)** If E(Q) is infinite it is Zariski dense, so q₁, q₂ ∈ E(Q) can be chosen with the six points p, …, s distinct and the four lines distinct. All are rational because t ∈ E(Q). Lemma C gives a rational T' with rank_Q ≤ 4, the same cubic and N(T') = t = N(T_{a,b}). Lemma D gives T_{a,b} ≅ T' over Q.
* **(⇒)** A rational decomposition gives four pairwise distinct rational lines (Lemma A(i)) whose six vertices lie in E(Q) = {O, t}. Two distinct lines meet in O or t. Let m be the line Ot. If some ℓ ≠ m passes through O and some ℓ' ≠ m through t, then ℓ ∩ ℓ' ∉ {O, t}. So at least three of the ℓ_i pass through the same point, say O. Each of them then meets C at O with multiplicity ≥ 2 (Lemma A(iii)), that is, it is tangent at O. A smooth point has only one tangent line, a contradiction. ∎

*Check.* `cubic4.cpp`, over F_p for four primes and 160 random curves and point pairs, builds the configuration of Lemma B(b), reads a_i, b_i from kernels at the vertices and solves for the four coefficients. The 27 equations are consistent in all 160 cases with t = (0,0). They are inconsistent in all 81 cases with the other 2-torsion points.

---

## Q13 Positive-genus rank-one loci at r = 5, 6 (PROVED)

"Contain a curve" is read as "has an irreducible component that is a curve". A rank-one locus that contains a surface such as P¹×P¹ trivially contains curves of every genus.

**Theorem 4 (r = 5: no).** Let K be algebraically closed, b, c ≥ 3, and L ⊂ K^{b×c} concise with dim L = 5. No irreducible component of X = P(L) ∩ {rank ≤ 1} is a curve of positive geometric genus.

*Proof.* Let C be a curve component, ν : C̃ → C its normalisation, and A, B the pullbacks of O(1) under the two Segre projections. Let V ⊂ H⁰(C̃, A) and W ⊂ H⁰(C̃, B) be the restrictions of linear forms. The linear span of C is P((VW)^∗), so dim VW ≤ 5. Hopf's lemma gives dim VW ≥ dim V + dim W − 1.

* dim V = 1: C lies in the linear space P(L ∩ u⊗K^c) ⊂ X. Being a component, C is a line. The same holds for dim W = 1.
* dim V = dim W = 2: C ⊂ P(ℓ̂₁⊗ℓ̂₂) ≅ P³. If dim VW = 4, X contains the quadric surface P¹×P¹ ⊃ C, so C is not a component. If dim VW = 3, C is a plane section of a quadric: a conic or a line.
* dim V = 2, dim W ∈ {3, 4}: C ⊂ P(ℓ̂₁⊗Ŵ). If dim VW = 5, then P(L) = span C ⊂ P(ℓ̂₁⊗K^c), contradicting concision since b ≥ 3. If dim VW = 4 (only possible for dim W = 3), C lies in Λ ∩ Seg(P¹×P²) with Λ ≅ P³. Either C lies on a surface component, and so is not a component of X, or it is a component of a proper intersection with a cubic threefold. Then deg C ≤ 3 (refined Bézout, Fulton 8.4.6), and C spans P³, so it is a twisted cubic.
* dim V = dim W = 3 (the only remaining case). Remove base points and take a general pencil U ⊂ V; it is base-point-free. The base-point-free pencil trick identifies the kernel of U⊗W → H⁰(AB) with {σ ∈ H⁰(BA⁻¹) : σU ⊂ W}. Since dim(U⊗W) = 6 > 5 ≥ dim UW, there is σ ≠ 0, so deg B ≥ deg A. By symmetry deg A ≥ deg B. So BA⁻¹ is a degree-0 bundle with a section, hence trivial, and σ is constant. Then U ⊂ W for general U, so V = W. Now dim Sym²V = 6 > 5 = dim V·V, so the plane curve ν(C̃)'s first projection lies on a conic. Being nondegenerate and irreducible, it is that (smooth) conic. Both projections factor through it, so C is rational. ∎

**Theorem 5 (r = 6: yes).** Let E: y² = x³+ax+b over K (characteristic ≠ 2, 3), O at infinity, and P = (x₀, y₀) ∈ E(K)∖{O}. Put A = O(3O) with basis {1, x, y} and B = O(2O+P) with basis {1, x, g}, where g = (y+y₀)/(x−x₀) ∈ L(O+P). Take coordinates w₀, …, w₅ = z(1), z(x), z(y), z(x²), z(xy), z(g) on L(5O+P)^∗. Then

  Ω(w) = [[w₀, w₁, w₅], [w₁, w₃, w₂ + y₀w₀ + x₀w₅], [w₂, w₄, w₃ + x₀w₁ + (x₀²+a)w₀ + y₀w₅]]

is a concise 6-dimensional L ⊂ K^{3×3}, and its rank-one locus is exactly the image of E under |5O+P|.

*Proof.* We use xg = y + y₀ + x₀g and yg = x² + x₀x + x₀² + a + y₀g. Multiplication H⁰(A)⊗H⁰(B) → H⁰(AB) is onto, since the products contain the basis {1, x, y, x², xy, g}. So w ↦ Ω(w) is injective, and concision in the matrix modes is clear.

If Ω(w) = αβᵀ has rank 1, then w vanishes on K_A·H⁰(B), where K_A = ker α is a pencil in H⁰(A). Let D be its base divisor. A base-point-free pencil needs degree ≥ 2, so deg D ≤ 1.

* If D = 0, the pencil trick gives kernel H⁰(BA⁻¹) = 0, because B ≇ A as P ≠ O. Then K_A·H⁰(B) is 6-dimensional and w = 0.
* If D = P₀, then K_A = H⁰(A(−P₀)). The kernel is H⁰(BA⁻¹(P₀)), of degree 1 and dimension 1, so K_A·H⁰(B) = H⁰(AB(−P₀)). Hence w ∝ ev_{P₀}.

Each ev_{P₀} has rank 1. ∎

*Arithmetic consequence (K = Q, P ∈ E(Q)∖{O}).* By the slice criterion and Abel's theorem, as in Theorem 4 of RationalRankSmallFormats.md: rank_Q T ≤ 6 ⟺ E(Q) is infinite, or |E(Q)| ≥ 7, or |E(Q)| = 6 and P is not the point of order 2. For curves with a rational 2-torsion point P and |E(Q)_tors| ≤ 5, this is exactly Mordell–Weil positivity, in format 6×3×3.

*Check.* `locus6.cpp` counts the rank-one points of Ω over F_p (p = 7, 11, 13, 17; eight (E, P) pairs). In every case the count equals #E(F_p).

---

## Q12 The least r with rank_Q ≤ r undecidable (OPEN)

The threshold map of RationalRankSmallFormats.md §5 becomes:

* r ≤ 3: decidable.
* r = 4: decidable outside 3×3×3, and in 3×3×3 it contains Mordell–Weil positivity for y² = x³+ax²+bx with torsion Z/2 (Theorem 3).
* r = 5: rank-one loci have no positive-genus curve components (Theorem 4), but surface components are not analysed.
* r = 6: 6×3×3 contains Mordell–Weil positivity (Theorem 5).
* r = ℓ+3: undecidable.

So the first open value of r already carries the elliptic barrier. We could prove no undecidability at small r: this needs a Diophantine encoding inside a 3-dimensional slice space, which none of our tools provides.

## Q14 Conjecture TM (OPEN)

We did not prove or refute TM. Two facts bear on it. Theorem 1 confirms the graph-tensor consequence Q̲(T_G) = ν(G) in its first case not covered by ⌊ν*⌋ = ν. The proof shows what a general proof needs: a certificate-free obstruction, here an invariant, as the note's open question 4 predicts. Z₀ shows that the weight-lemma method applies to non-tight supports as well: Z₀'s support is not tight, since tightness would force α(1) = α(2).

## What is new relative to the sources

1. Theorem 1: Q̲(W⊕W) = 2 (char ≠ 3), by an explicit degree-12 invariant. The source had only the exact-subrank version and numerics.
2. The weight lemma and the criterion U₃ ∈ X ⟺ Z₀ ∈ G·U₃ (char 0).
3. Corollary 2: Q̲(T_G) = ν(G) for graphs whose Gallai–Edmonds odd part is two triangles or a single factor-critical graph, with τ(G[C]) = |C|/2.
4. Theorem 3: an elliptic barrier at r = 4 in 3×3×3, through symmetric determinantal representations and inscribed quadrilaterals. Previously the barrier was at r = 7.
5. Theorem 4: no positive-genus curve components at r = 5.
6. Theorem 5: an explicit elliptic rank-one locus at r = 6, and a Mordell–Weil barrier in format 6×3×3.

## Enumeration-only data

All programs are in this folder and build with `g++ -O2 -std=c++17`; each runs in under 10 s.

* `weightsep.cpp`: polynomials vanishing on X in torus-weight spaces (a,b,c) per mode with degree ≤ 6. Weights (1,1,1), (2,1,1), (2,2,1), (2,2,2), (3,1,1) and (3,2,1) all have kernel 0: no equation of X of degree ≤ 6 in these weights. This is consistent with degree 12 being needed.
* `invcheck.cpp`: an independent pair (I₆, J) on random sums of two tangent vectors always has the invariant ratio of Z₀, never that of U₃.
* `wwcert.cpp`: the exact integers of Step 3 (this is part of the proof of Theorem 1), and F ≡ 0 mod p at 5 of 5 random tangent sums.
* `cubic4.cpp`, `locus6.cpp`: the checks quoted above.

## Questions that remain open

1. Is rank_Q T ≤ 4 decidable on concise 3×3×3 tensors assuming finiteness of Ш? The smooth-cubic stratum reduces to genus-1 curves (Theorem 3's method). The singular strata are not treated.
2. Least r with rank_Q ≤ r undecidable in some format; it is now known to be at least 4, with r = 4 carrying Mordell–Weil positivity.
3. At r = 5, can a surface component of the rank-one locus have arithmetic that is not decidable (e.g. a cubic or del Pezzo surface)?
4. Conjecture TM in characteristic 0, even for exact subrank.
5. Q̲(W^{⊕k}) = k for k ≥ 3; additivity of Q̲ over sums of factor-critical graph tensors; Q̲(W⊕W) in characteristic 3.

Authored by AI; not verified by humans.
