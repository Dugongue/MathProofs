# "face counts are Smith counts" — results

**Status:** written proofs by hand. No computation. Unaudited. 

**Verdict in one line.** As stated, the hypothesis is either vacuous or false. With matrices that are only required to be poly-time computable, it is vacuous (§1). With matrices built locally from the input, it is false on the relational face (§3, killed by the S₃ coset language on one-vertex probes). The true shape on the face is a *layered* formula: local Smith factors corrected by *obstruction indices*. These indices are exactly the k-invariants, or the non-abelian extension data (§5). The homotopy face for 1-types is exactly the single-Smith case. The relational face is strictly larger.

Repo self-check (done before any novelty remark). I ran `git grep` over this repository for Smith, Mal'cev/Maltsev and H-space, and read the 18 files that mention both Smith and Mal'cev. They use Smith normal form as an algorithm, in Congruence, FurtherCollapses, MixedPostnikov/MixedDiagram trichotomies, MinimalFiniteLoopQuotients and ProblemClassesOverACommonDomain/TractableRegions. None of them states a "face count = local Smith count" principle, an integrality law, or the S₃ separation. Literature: the Bulatov–Dalmau necessity of Mal'cev and the Dyer–Richerby strong balance were confirmed by search ([Oxford abstract](https://www.cs.ox.ac.uk/publications/publication2579-abstract.html), [Dyer–Richerby](https://arxiv.org/abs/1003.3879)). The integrality law below is the abelian case of group-characterisable entropy ([Chan–Yeung 2002], recall). That connection is noted, but its novelty is not claimed.

---

## §1 Vacuity of the unrestricted hypothesis — PROVED (trivial, but it fixes the problem)

Fix m. Let 𝒮_m be the set of functions X ↦ |coker_{ℤ/m} M(X)| (or |ker|, or products and quotients of these) with M(X) a poly-time computable integer matrix. Then 𝒮_m = {f ∈ FP : every value of f is a positive m-smooth integer}.

Proof. ⊆: SNF is poly-time. ⊇: compute f(X) = ∏ p^{e_p} (p | m) and take M(X) = diag of e_p copies of p. Then |coker_{ℤ/m}| = ∏ |ℤ/(p,m)|^{e_p} = f(X), and p | m gives (p,m) = p. ∎

If m may grow, or integer matrices are allowed, every FP function with values ≥ 1 is a Smith count (a 1×1 matrix). So "the count is a product of Smith orders of computable matrices" has no content beyond FP. The hypothesis must therefore restrict *how* the matrix is built from X.

**Definition (local Smith count, LSC).** Fix a finite abelian group M. Let Φ be a *local linearisation*: each element of X gets a fixed tuple of M-variables, and each R-tuple of X gets a fixed gadget. A gadget is a fixed system of affine equations over M in the scope variables plus fresh private variables. An LSC is f(X) = λ^{|X|} ∏_R μ_R^{|R^X|} · #Sol(Φ(X)), with λ, μ_R positive rationals. For simplicial probes, use simplices of each dimension as elements and face incidences as tuples. Bounded positive sums of LSCs are called *LSC-sums*.

Examples. Counting solutions of linear systems over finite abelian groups is an LSC. So is |H^n(X;π)| for finite abelian π, since |H^n| = |ker δ^n|·|ker δ^{n−1}|/|C^{n−1}|; this is an LSC with λ = |π|^{−1} on (n−1)-cells and a block-diagonal system. Another example is |Hom(π₁X, G)| = |Hom(H₁X, G)| for abelian G.

---

## §2 The integrality law — PROVED

**Theorem 1.** Let f be an LSC, X a probe, and t₀, t₁ two tuples (with all their elements already in X). Suppose f(X), f(X+t₀), f(X+t₁) and f(X+t₀+t₁) are all nonzero. Then

  ρ_f(X;t₀,t₁) := f(X) f(X+t₀+t₁) / ( f(X+t₀) f(X+t₁) )

is a positive **integer**. It equals the group index [K : (K∩P₀) + (K∩P₁)] for the subgroups defined below. In particular every LSC is log-supermodular under adding constraints.

Proof. Put S = Sol Φ(X). It is a coset of K = Sol of the homogeneous system. The gadget of t adds private variables w and equations B w = −A x_scope + c. Projecting to the old variables, Sol Φ(X+t) maps onto S ∩ P̃_t, where P̃_t = {x : A x_scope − c ∈ im B} is a coset of a subgroup P_t. Every nonempty fibre is a coset of ker B, so it has size |ker B|. This depends only on the gadget. Hence f(X+t) = μ_t |ker B_t| · λ^{|X|}(…) · |S ∩ P̃_t|.

The private variables of t₀ and t₁ are disjoint, so f(X+t₀+t₁) carries the factor |S ∩ P̃₀ ∩ P̃₁|. All the constants cancel in ρ. All four sets are nonempty, so translate by a point of S ∩ P̃₀ ∩ P̃₁. Then ρ = |K||K∩P₀∩P₁| / (|K∩P₀||K∩P₁|). In an abelian group |A + B| = |A||B|/|A∩B|, so ρ = |K| / |(K∩P₀)+(K∩P₁)|, an index. ∎

Remark. More generally S ↦ log [K : K ∩ ⋂_{t∈S} P_t] is an abelian-group-characterisable entropy function. Theorem 1 is the elementary two-variable shadow of that fact. It is the tool for every kill below.

**Corollary (degree-moment test for graphs).** Take X = three isolated vertices u, v, w, with t₀ = uv and t₁ = vw. For a graph H this gives ρ = n·Σ_v deg(v)² / (Σ_v deg v)² = E[deg²]/E[deg]². Hence hom(·,H) is an LSC only if this ratio is an integer.

---

## §3 KILL: the relational face is not single-Smith — KILLED (hypothesis "face ⇒ one local Smith count")

**Target.** A = S₃ with the two unary relations U₀ = ⟨(12)⟩ and U₁ = ⟨(13)⟩, or more generally the full coset language of S₃.

*It lies on the face.* x y⁻¹ z is a polymorphism, because it preserves cosets of subgroups of S₃^k. Every pp-definable relation is then a coset C of some J ≤ S₃^k. For a split of the coordinates into (a,b,w), consider N(a,b) = #{w : (a,b,w) ∈ C}. By Goursat, the support pr_{ab}C is a fibred product {(a,b) : φ(aN₁) = bN₂}, which is a disjoint union of rectangles. All nonempty fibres of the homomorphism projection have the same size. So N is block-rank-one, and A is strongly balanced (Dyer–Richerby), i.e. D_X(A) = 0 for every X (TractableRegions Thm 5–6).

Direct FP algorithm: the solution set is ∅ or a coset of a subgroup H ≤ S₃^V. Bulatov–Dalmau gives a polynomial generating set, and Schreier–Sims in Sym(6|V|) gives |H|.

*It is not an LSC.* Take the one-vertex probe X = {v} and additions t_b = U_b(v). Then f(X) = 6, f(X+t₀) = f(X+t₁) = 2 and f(X+t₀+t₁) = |U₀∩U₁| = 1. So ρ = 6/4 = 3/2 ∉ ℤ, which contradicts Theorem 1. ∎

The failure happens on a *connected*, indeed one-element, probe. So it is not an artefact of summing over blocks. It is the non-permutability of the subgroups U₀ and U₁: |U₀U₁| = 4 does not divide 6. **The same argument kills every finite group G that has subgroups A, B ≤ H ≤ G with |AB| ∤ |H|, for any coset language that contains H, A and B as unary relations.**

**Second kill (graphs, needs a disconnected probe).** H = K_{1,2} is on the face (complete bipartite). The degree-moment test gives (a+b)²/(4ab) = 9/8.

**Theorem 2 (single-LSC graphs among connected face graphs).** Let H be connected and on the face, i.e. H = K_n° (looped complete) or H = K_{a,b}. Then hom(·,H) is an LSC iff H = K_n° or a = b. Proof. Sufficiency: n^{|V|} is trivial, and K_{a,a} = K₂ × K_a°, so hom = a^{|V|}·#Sol{x_u + x_v = 1 over ℤ/2}. Necessity: (a+b)²/(4ab) = k forces b/a = (2k−1) ± 2√(k(k−1)). This is rational only if k(k−1) is a square, so k = 1 and a = b. ∎

**Contrast with the homotopy face.** For 1-types, the homotopy face is exactly the abelian vertex groups (TractableRegions Thm 9 corollary, Cor. 2). There h Map(X,B𝒢) = Σ_{[v]} |H¹(X;G_v)|/|G_v| for connected X, which is an LSC-sum with one term per component of 𝒢. So **on the homotopy side the hypothesis holds for 1-types, while on the relational side the face strictly contains non-Smith counts** (S₃ cosets on the relational face; BS₃ is off the homotopy face). The difference is that a relational structure may carry the non-abelian group *as a domain* while being strongly balanced. In the homotopy class the same group must appear as π₁, and there Mal'cev forces it to be abelian.

Status of the next weakening: whether S₃-coset counting is an LSC-*sum* (a bounded number of terms) is **OPEN**. Per vertex a 2-term sum works: (6,2,2,1) = (3,1,1,1/3) + (3,1,1,2/3). An LSC profile on the four configurations is (α, αc₀/n₀, αc₁/n₁, αc₀c₁d/(n₀n₁)), with d = [K : Q₀+Q₁] dividing n₀ and n₁. The first term is n = 3, c = 1, d = 1. The second is n = 6, c = 2, d = 2, realised by K = ℤ/2 × (ℤ/3)², Q₀ = 0×ℤ/3×0, Q₁ = 0×0×ℤ/3. On m vertices, however, the natural expansion has 2^{#components} terms (§5).

---

## §4 Homotopy side: Thm 13 as an explicit Smith complex — PROVED (UCT part KNOWN)

*Local factors.* Let ∂_k be the integer boundary matrices of the simplicial chain complex of X, b_n the Betti numbers, d_{k,i} > 1 the nonunit invariant factors of ∂_k, and π finite abelian. By UCT, H^n(X;π) ≅ Hom(H_nX,π) ⊕ Ext(H_{n−1}X,π). Using |π[d]| = |π/dπ| this gives

  |H^n(X;π)| = |π|^{b_n} ∏_i |π/d_{n+1,i}π| ∏_j |π/d_{n,j}π|.

This is a Smith count of the integer complex (∂_n, ∂_{n+1}), and it is an LSC (§1). So for a GEM target Z = ∏ K(π_n,n), Thm 13 reads |[X,Z]| = ∏_n |H^n(X;π_n)|, a single LSC. Likewise h Map(X,Z) = ∏_n |H^n|^{±}… is an alternating product of LSCs.

*What the k-invariants contribute.* In Thm 13, |[X,Z]| = ∏ |H^n(X;π_n)| / (|im o_n||im δ_n|). The numerator is local. The denominators are images of the homomorphisms o_n(a) = a*k_n on [X,Z(n−1)] and δ_n = (Ωk_n)_* on [X,ΩZ(n−1)]. Their domains are not local, and the generators come from Bulatov–Dalmau. Their orders are Smith counts of *computed* generator matrices, which by §1 says nothing structural on its own.

**Proposition 3.** For a connected π-finite H-space Z, the following are equivalent:
- (i) all k-invariants vanish (Z is a GEM);
- (ii) o_n ≡ 0 and δ_n ≡ 0 on every finite complex X, for all n;
- (iii) |im o_n| = 1 for all X and n.

Proof. (i)⇒(ii): o_n and δ_n are induced by k_n and Ωk_n. (ii)⇒(iii) is trivial. (iii)⇒(i): suppose not, and let n be minimal with k_n ≠ 0. Then Z(n−1) is a GEM with finite skeleta. Take X = Z(n−1)^{(n+1)} and a the inclusion. Restriction H^{n+1}(Z(n−1);π_n) → H^{n+1}(X;π_n) is injective, since the relative cells have dimension ≥ n+2. So o_n(a) = a*k_n ≠ 0. ∎

So **the k-invariants are exactly the obstruction indices**: on the H-space face, |[X,Z]| = (local Smith count) / (obstruction indices). The indices vanish identically iff Z splits.

Whether a non-split H-space can still have an LSC count *by another encoding* is **OPEN**. Test case: Z = ΩW with W the 2-stage space with k = Sq²ι₃, i.e. π₂ = π₃ = ℤ/2, k = ι₂². Then |[X,Z]| = |ker(Sq²: H²(X;𝔽₂) → H⁴)|·|H³(X;𝔽₂)| (δ₃ = 0 because Sq²ι₁ = 0). On X = CP² minus two 4-simplices, with t₀, t₁ re-adding them, f = 4, 2, 2, 1, so ρ = 1: Theorem 1 does not kill it. Natural linear cochain operations of positive degree induce zero on cohomology (Yoneda argument over simplicial operators). So Sq² has no direct local linear model, but an LSC could use auxiliary variables, and that is not excluded here.

---

## §5 The layered face formula (the universal statement that survives) — PARTIAL

**Theorem 4 (layered Smith form).** Let A be one of:
- (R) a relational target whose language is coset-generating over a finite **solvable** group G (Mal'cev x y⁻¹ z). This includes all abelian affine targets.
- (G) a finite groupoid with abelian vertex groups (homotopy class, weighted).
- (H) a π-finite space whose components are H-spaces; (F) the fibrewise version of Thm 14.

For connected probes X:

  h(X,A) = Σ_{β ∈ B(X)} ∏_i |L_{β,i}(X)|^{ε_i} · ∏_j [ L′_{β,j}(X) : I_{β,j}(X) ]^{−1},

where:
- |B(X)| ≤ the number of components of A;
- each L is a *local* Smith group (kernel or cohomology of a locally built integer or ℤ/m matrix);
- each I ≤ L′ is the image of a homomorphism out of a non-local solution group, with generators from Bulatov–Dalmau.

All orders are given by SNF. The indices are identically 1 when the extension data are trivial: (R) G abelian; (G) always; (H) all k-invariants zero, and conversely by Prop. 3.

Proof.
- (H), (F): Thm 13 and Thm 14 together with §4.
- (G): the formula displayed in §3; no indices.
- (R): the solution set is ∅ or a coset of H ≤ G^V. Take a normal series 1 = G₀ ◁ … ◁ G_r = G with abelian factors A_i. Then |H| = ∏_i |π_i(H ∩ G_i^V)|, where π_i : G_i^V → A_i^V.
  - The bottom factor H ∩ G₁^V is the solution group of the local abelian system with constraints J ∩ G₁^k, so it is an LSC.
  - The factor at level i sits in the local relaxation L_i(X) ≤ A_i^V, cut out by the images of J ∩ G_i^k. It equals L_i(X) divided by the index of the actual image. The image is a subgroup because H is a group.
  - The test for 0 vs. a coset is one Bulatov–Dalmau solvability call. ∎

*Converse.* Off the face, every class here is #P-hard (TractableRegions Thms 6, 12). Every expression of the displayed form is FP, so off the face no such expression exists unless #P ⊆ FP. This is a restatement of the known dichotomies. **No converse at the level of single LSCs holds**: §3 shows that the LSC-expressible targets form a proper subset of the relational face.

*What is restatement and what is new.*
- Restatement: Bulatov–Dalmau (Mal'cev necessary, generating sets), Dyer–Richerby (strong balance), Bulatov–Grohe, UCT, and TractableRegions Thms 13 and 14.
- New here (unaudited):
  - the vacuity lemma;
  - the integrality law as the invariant that separates local Smith counts;
  - the S₃ kill, and with it the asymmetry "relational face ⊋ homotopy face in the Smith sense";
  - the classification of single-LSC connected face graphs;
  - Prop. 3 (obstruction indices ⇔ k-invariants).

*Open.* Whether the layered form holds for non-solvable G, which needs non-abelian simple layers; and for general strongly balanced non-group Mal'cev targets, whose counts Dyer–Richerby compute by a polynomial-size sum/product expression with no known layered shape. Also open: whether nilpotent non-abelian G, for which Theorem 1 is vacuous because |AB| ≤ |H| are both p-powers, give LSCs; and the LSC-sum question for S₃.

---

## §6 TI side: the determinant quotient is a face/Smith instance — PROVED (given CharacterFraming's hypotheses)

*Q is an LSC of the incidence data.* In CharacterFraming the gauge group is the diagonal stabiliser group ker_R A, R = ℤ/N. It is abelian and is the solution group of the local incidence system. Since |C(ker A)| = |ker A| / |ker A ∩ ker C|,

  |Q| = |R³/C(ker_R A)| = N³ · |ker_R [A; C]| / |ker_R A|,

a ratio of kernel orders of two locally built incidence matrices, i.e. an LSC of the support hypergraph.

*Meaning as a count.* Assume, as Theorems 1 and 2 there establish on their source classes, that every transporter has the same determinant class mod D. Then χ(Stab T) = D. The ordinary orbit of T then splits into exactly |R³/χ(Stab T)| = |Q| orbits of the prescribed-determinant group: the orbit set is Γ/(Γ₁ Stab T) ≅ R³/χ(Stab T). So **the number of determinant-refined classes in an ordinary class is a local Smith count**. That is a face statement in the sense of §5, with gauge group = the abelian layer.

**Proposition 5 (abelian refinement ⇒ Smith + one query).** Let Γ act on inputs and let χ : Γ → Q be a homomorphism onto a finite abelian group. Suppose that for all inputs:
- (a) χ(Stab T) = D(T) is computable (for example by SNF);
- (b) there is a poly-time readout ℓ(T) ∈ Q/D(T) with ℓ(gT) = χ(g)·ℓ(T) for every g.

Then "∃ g : gT = T′, χ(g) ∈ c" holds iff the ordinary query is YES and ℓ(T′)ℓ(T)^{−1} ∈ cD(T). This is one ordinary query.

Proof. The transporter set is g₀ Stab T, so its χ-image is χ(g₀)D(T). By (b) this equals ℓ(T′)ℓ(T)^{−1}D(T). ∎

CharacterFraming Thm 1 constructs ℓ from the character sums L_h, with h running over the annihilator 𝓗. Thm 2 uses covariant exponents. Its hypotheses ("q even or m odd", the coefficient image test) are exactly what is needed to make ℓ well defined: they make the sign drop out and make L_h independent of y. So the general statement holds: **on the abelian (face) part of the symmetry, comparison = SNF + character readout + one ordinary isomorphism query.** The non-abelian frame permutations are what the single ordinary query absorbs. This mirrors the layered formula: the abelian bottom layer is local Smith, and the non-abelian top is not.

---

## §7 Fourier squares — PROVED (interpretation)

- *Fibre = Smith count.* The spectrum map factors through the restriction Hom(L,𝕋) → Hom(S,𝕋) = I. Its kernel is Hom(L/S, 𝕋) ≅ (L/S)^∨, so the fibre size is |L/S| = |coker(S ↪ L)|. This is the product of the invariant factors of the integer inclusion matrix, or equivalently (det Gram_S / det Gram_L)^{1/2}. The README's p^{p(p−1)/2} is this Smith count.
- *The configuration automorphism factor* [p(p−1)]^{p−1}(p−1)! is the order of a non-abelian group (affine maps per slope, and slope permutations). It is not Smith. This is the same split as TI: torus part Smith, non-abelian symmetry separate.
- *The maximum-defect set is the "face".* Each mixed cycle contributes at most one eigenvalue 1. So Δ(Q) = D_max − D(Q) = Σ_cycles (1 − [h_c(Q) = 1]) ≥ 0, with equality iff every h_c = 1.
  - Each h_{m,r,s} is the character of Hom(L,𝕋) with exponent 2v_r − v_{r−s} − v_{r+s} ∈ S. The README shows that step-one second differences generate all steps.
  - So the attaining set is the annihilator S^⊥ = Hom(L/S,𝕋), a finite subgroup of order [L:S]. This agrees with the README: Q = ζ^{q} with q a mixed polynomial of degree ≤ p.

  So the maximum-defect locus has the structure of the face: a family of non-negative deficiencies that all vanish exactly there. Here it is the common kernel of characters, a subgroup whose order is the Smith count. It is not literally a D_X-face of a counting class, because no counting class is attached here.
