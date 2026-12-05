# Cycle-weighted permanents: dichotomy, face, defect and mixture law

**Status:** informal written proofs, not audited. No computation was used. Citations marked (recall) were not re-checked against the source.

**Review note on the one literature input.** Section 1 identifies the x = 0 line of the Chung–Graham cover polynomial with the α-permanent. That identification is wrong for the factorial cover polynomial, whose cycle variable enters through rising factorials y(y+1)⋯(y+j−1). It is right for the *geometric* cover polynomial, Σ c(i,j) xⁱ yʲ.

The journal abstract of Bläser–Dell–Fouz (Comput. Complexity 21 (2012) 359–419) says the geometric version is #P-hard in almost the whole plane, with two easy points. That list has not been checked.

A direct source exists for the needed points. The α-permanent at α = −D is, up to sign, the fermionant Ferm_D, which weights each permutation by (−D)^{#cycles}. [Mertens and Moore](https://arxiv.org/abs/1110.1821) (Theory of Computing 9 (2013)) prove:
- Ferm_k is #P-hard under Turing reductions for every constant k > 2, already on planar adjacency matrices;
- Ferm_2 is ⊕P-hard, so it is not in P unless NP ⊆ RP.

#P-hardness of Ferm_2 is their open conjecture. Consequently:
- Theorem 5 holds as stated whenever Proposition 4 reduces from Ferm_D with D ≥ 3, or when Proposition 4 is not needed.
- When the reduction lands at D = 2, the conclusion is ⊕P-hardness, not #P-hardness.

Closing that corner is equivalent, within this argument, to the Mertens–Moore conjecture.

## 0. Setting and notation

- f : {1,2,…} → K, where K is a fixed number field. Assume f(k) is computable in time poly(k); then its bit size is poly(k).
- Per_f(X) = Σ_{σ∈S_n} w_f(σ) ∏ x_{iσ(i)}, with w_f(σ) = ∏_{cycles c of σ} f(|c|). Matrices have entries in K.
- h(k) := (−1)^{k−1} f(k). Since sgn of a k-cycle is (−1)^{k−1}, sgn(σ)·w_f(σ) = ∏_c h(|c|).
- **Tractable form (TF):** f(k) = −(−c)^k for all k ≥ 2, for some c ∈ K̄ (c = 0 allowed), with f(1) arbitrary. Equivalently h(k) = c^k for k ≥ 2.
- **Zero-diagonal instances.** On a matrix with zero diagonal, Per_f does not depend on f(1). Every hardness result below is proved on zero-diagonal 0/1 matrices, so it holds for every value of f(1). This disposes of the f(1) = 0 corner.
- **Vertex blow-up X^{(m)}.** Replace each vertex v by a directed path v¹→…→v^m with weight-1 arcs, and each entry x_{uv}, u = v included, by the arc u^m → v¹. Interior path vertices have a unique in-arc and a unique out-arc. So cycle covers of X^{(m)} correspond bijectively to cycle covers of X, with every length multiplied by m and with equal weights. Hence Per_f(X^{(m)}) = Per_{f_m}(X), where f_m(k) := f(mk). For m ≥ 2 and X a 0/1 matrix, X^{(m)} is 0/1 with zero diagonal.
- **Gauge.** Per_{f·t^k}(X) = t^n Per_f(X). If f(1) ≠ 0, rescaling the diagonal changes f(1) freely.

## 1. Prior art (time-boxed)

| Item | Status |
|---|---|
| Chung–Graham cover polynomial, evaluation dichotomy: Bläser–Dell, *Complexity of the cover polynomial*, ICALP 2007 (LNCS 4596), and Bläser–Dell–Fouz, *Complexity and approximability of the cover polynomial*, Comput. Complexity 21 (2012) 359–419. The abstract reads: "#P-hard in almost the whole plane … only three points are easy". | KNOWN. The easy points (0,0), (0,−1), (1,−1) are **(recall)**; the abstract does not list them. |
| The x = 0 line of the cover polynomial is C(D;0,y) = Σ_{cycle covers} y^{#cycles}, i.e. Per_f with f ≡ y on 0/1 digraphs with loops. So BD give #P-hardness of the α-permanent for α ∉ {0,−1}. | KNOWN, via the recall above. This is the only literature input used below, and only for α = −D, D ≥ 2. |
| Bläser–Curticapean, planar bounded-degree version of the cover polynomial dichotomy (WG/LNCS 2011). | KNOWN (not used). |
| Crane, *Some algebraic identities for the α-permanent*, arXiv:1304.1772, §3.3. It says the complexity of the α-permanent has "not been studied" and conjectures #P-completeness except possibly at negative integers {−1,…,−K}. It does not cite BD. | KNOWN. Their heuristic is matched exactly by §2.2 below: at α = −D the one-call reduction degenerates. |
| Manthey, restricted cycle covers (cs/0504038): decision and optimisation dichotomy for L-cycle covers. | KNOWN, but it is the Boolean shadow, not counting. |
| **Our repo.** `Top30InformalProofs/14/cycle-restrictions.md`: per_L (f = 1_L), char 2, VP versus VNP-complete for p-dense L. `Top30InformalProofs/02/class-functions.md`: noncommutative class-function permanents. | In-repo, but a different model (algebraic or nc, 0/1-valued f). |
| A counting (#P, Turing) dichotomy for general multiplicative f, its face description, or its relation to the defect. | **Not found.** The priority check covers only the searches listed here. |

## 2. The dichotomy

### 2.1 Tractable side (PROVED; trivial)

If f is TF with constant c, and a = f(1), then w_f(σ) = sgn(σ)·c^{n−fix σ}·a^{fix σ}. Hence

  Per_f(X) = det(Z), where z_ij = c·x_ij for i ≠ j and z_ii = a·x_ii.

This is in FP. Examples: det (c = −1, a = 1); f ≡ 0 off the diagonal (c = 0, Per_f = a^n ∏ x_ii); the α-permanent at α = −1.

### 2.2 The bipartite K-trick (PROVED)

For n×n matrices A and B, let Y(A,B) be the 2n×2n matrix with rows-to-columns block A and columns-to-rows block B, and zero diagonal blocks. More generally, let Y_m(A,B) blow up each row vertex into a path of p vertices and each column vertex into a path of q vertices, with p + q = m.

**Lemma 1.** Per_f(Y_m(A,J)) = perm(A)·K_n^{(m)}, where J is the all-ones matrix and

  K_n^{(m)} := Σ_{π∈S_n} ∏_{c∈π} f(m|c|) = n!·[z^n] exp(φ_m(z)),  φ_m(z) := Σ_{k≥1} f(mk) z^k / k.

*Proof.* A cycle cover of Y(A,B) is a pair of bijections: σ from rows to columns, and τ from columns to rows. The cover is r_i → c_{σ(i)} → r_{τσ(i)}, so its cycles are those of π = τσ on rows, with every length doubled (multiplied by m = p + q after blow-up). The weight is a_σ·b_τ. With B = J, b_τ = 1. For fixed σ, the map τ ↦ τσ is a bijection of S_n. Hence the sum factors as perm(A)·Σ_π ∏_c f(m|c|). The generating-function identity is the exponential formula. ∎

K_n^{(m)} is computable in poly(n) operations from n·e_n = Σ_{k=1}^{n} f(mk)·e_{n−k}, where e_n = [z^n] exp φ_m, and its bit size is poly(n).

**Corollary 1 (PROVED).** Suppose that for some m ≥ 2 the set {n : K_n^{(m)} ≠ 0} is p-dense: for every N it contains some n ∈ [N, poly(N)]. Then Per_f is #P-hard under one-query Turing reductions, on 0/1 zero-diagonal instances.

*Proof.* Take a 0/1 matrix A of size N. Pad it to A ⊕ I_t with n = N + t and K_n^{(m)} ≠ 0. Then perm(A) = Per_f(Y_m(A ⊕ I_t, J)) / K_n^{(m)}. The 0/1 permanent is #P-complete (Valiant 1979). ∎

**Example (α-permanent, f ≡ α).** K_n^{(m)} = α(α+1)⋯(α+n−1). So the α-permanent is #P-hard by a single call for every α ∉ {0,−1,−2,…}. This is probably folklore; we did not find it stated. At α = −D the rising factorial vanishes for n > D, which is exactly Crane's heuristic, so this route says nothing there.

### 2.3 When does the K-trick fail? (PROVED)

**Lemma 2.** K_n^{(m)} = 0 for all large n if and only if exp φ_m is a polynomial P(z) = ∏_{i=1}^{D}(1 − β_i z), with β_i ≠ 0. This holds if and only if

  f(mk) = −p_k(B_m) := −Σ_{i=1}^{D} β_i^k  for all k ≥ 1,

where B_m = {β_i} is a finite multiset with positive integer multiplicities. Call this "f_m is power-sum of rank D".

*Proof.* log ∏(1 − β_i z) = −Σ_k p_k(B) z^k / k. Compare coefficients with φ_m. ∎

**Uniqueness remark.** (p_k(B))_{k≥2} determines p_1(B): two polynomials P and P·e^{δz} cannot both be polynomials unless δ = 0.

**Lemma 3 (regularity gives density, PROVED).** Suppose (f(mk))_{k≥1} is an exponential polynomial Σ_i P_i(k)λ_i^k. This holds, for example, whenever f is an exponential polynomial on k ≥ 2. Then the support of K^{(m)} is either finite or has bounded gaps, so in particular it is p-dense.

*Proof.* zφ_m′ = U/V is rational, with V(0) = 1 and U(0) = 0. Put E = exp φ_m. Then V·zE′ = U·E, which gives n·e_n = −Σ_{j≥1} v_j (n−j) e_{n−j} + Σ_{j≥1} u_j e_{n−j}. So d = max(deg U, deg V) consecutive zeros force all later e_n to vanish. Hence E is a polynomial, or among any d consecutive large indices some e_n ≠ 0. ∎

### 2.4 Power-sum case of rank D ≥ 2 reduces to the (−D)-permanent (PROVED reduction)

Assume f(k) = −p_k(B) for all k ≥ 1, with |B| = D. Expand ∏_c(−Σ_i β_i^{|c|}) by colouring each cycle with an index i. On colour class S_i, the sum Σ_{σ_i∈Sym(S_i)} (−1)^{cyc σ_i} x_{σ_i} equals (−1)^{|S_i|} det X[S_i]. This gives

  Per_f(X) = (−1)^n Φ_X(β_1,…,β_D),  Φ_X(t) := Σ_{S_1⊔…⊔S_D=[n]} ∏_i t_i^{|S_i|} det X[S_i],

and Per_{−D}(X) = (−1)^n Φ_X(1,…,1).

**Proposition 4.** Per_{−D} ≤_T Per_f with poly(n) queries, for fixed D.

*Proof.* Per_f(X^{(m)}) = Per_{f_m}(X) = (−1)^n Φ_X(β^m), because f_m(k) = −p_k(B^m). Write Φ_X(t) = Σ_{a∈Comp(n,D)} c_a(X) t^a, which has at most C(n+D−1, D−1) monomials. Group them by the value λ = β^a; the set Λ of these values is computable from the fixed constants B. Then Φ_X(β^m) = Σ_{λ∈Λ} C_λ λ^m with lumped coefficients C_λ. Querying m = 2, …, |Λ|+1 gives a nonsingular Vandermonde system, since the λ are distinct and nonzero, and it returns every C_λ. Then Φ_X(1) = Σ_λ C_λ. The instances have size O(n^D) and are 0/1 with zero diagonal. ∎

By BD (recall), Per_{−D} is #P-hard for every D ≥ 2. For D = 1, Per_{−1} = (−1)^n det, which is consistent with §2.1.

### 2.5 Assembly

**Theorem 5 (dichotomy; PROVED modulo BD at α = −D and hypothesis (H)).**

(H): for every m ≥ 2, {n : K_n^{(m)} ≠ 0} is finite or p-dense. (H) holds whenever every f(m·) is an exponential polynomial (Lemma 3).

Under (H): Per_f ∈ FP if f is TF; otherwise Per_f is #P-hard under Turing reductions, already on 0/1 zero-diagonal matrices.

*Proof.* Suppose f is not TF.

1. If some m ≥ 2 has K^{(m)} not eventually zero, then by (H) and Corollary 1, Per_f is #P-hard.
2. Otherwise every f_m is power-sum (Lemma 2). Let D = |B_2|. Per_{f_2}(X) = Per_f(X^{(2)}), and f_2 is power-sum for all k ≥ 1, including k = 1.
   - If D ≥ 2, Proposition 4 and BD give hardness.
3. **D = 0.** For odd m, B_m² = B_{2m} = ∅, so B_m = ∅. Hence f(k) = 0 for all k ≥ 2, which is TF with c = 0. Contradiction.
4. **D = 1, B_2 = {β}.** Fix c with c² = β. For odd m, B_m² = {β^m}, so B_m = {γ_m} with γ_m = ε_m c^m and ε_m = ±1.
   - For odd m, m′, f(mm′k) gives γ_m^{m′} = γ_{m′}^{m}, so ε_m = ε_{m′} =: ε.
   - Then f(k) = −c^k for even k and f(k) = −εc^k for odd k ≥ 3.
   - ε = 1 is TF with constant −c, and ε = −1 is TF with constant c. Contradiction. ∎

**Corner cases.** f(1) = 0 needs no special treatment (zero-diagonal instances). f(2) = 0 alone is harmless: the K-trick uses all f(2k), and the D-analysis covers f(2k) ≡ 0. Characteristic p and finite fields are not treated, because K_n mod p and the Vandermonde step both change.

**Gap (OPEN).** Pathological f violating (H): every exp φ_m is non-polynomial with super-polynomially gapped support, and f_2 is not power-sum. Lacunary exp φ_2 can be realised by computable f. Whether some f of this kind is actually easy, or whether another gadget closes the gap, is open. This is the analogue of the repo's p-density hypothesis for per_L.

**Dependency (OPEN to remove).** We have no self-contained proof that the (−D)-permanent, i.e. Σ over ordered D-partitions of ∏ det X[S_i], is #P-hard. The K-trick vanishes identically there for every m, and blow-ups act trivially because β = 1. If the BD recall is wrong at α = −D, then the conjecture is still open on exactly the set {f : f_2 is power-sum of rank ≥ 2}.

## 3. Face language (PROVED)

**Probe M_{k,l}.** Let σ = (1…k)(k+1…k+l). Choose i in the first cycle and j in the second, and put ρ = σ∘(i j), a single (k+l)-cycle. Let M_{k,l} = P_σ + P_ρ. Its rows i and j are equal, each with 1s in columns σ(i) and σ(j). Every other row has a single 1. It is 0/1 with zero diagonal, and its only permutations are σ and ρ. Hence

  D_{k,l}(f) := h(M_{k,l}, f) = f(k)f(l) + f(k+l).

**Theorem 6.** The following are equivalent:

- (i) f is TF;
- (ii) D_{k,l}(f) = 0 for all k, l ≥ 2;
- (iii) Per_f vanishes on every zero-diagonal matrix with two equal rows.

*Proof.*
- (i)⇒(iii): on zero-diagonal matrices Per_f = c^n det.
- (iii)⇒(ii): M_{k,l} has two equal rows.
- (ii)⇒(i): the condition gives h(k)h(l) = h(k+l) for k, l ≥ 2.
  - If h(2) = 0, then h(3)² = h(6) = h(2)³ = 0. Every k ≥ 2 is a sum of 2s and 3s, so h ≡ 0 on k ≥ 2.
  - Otherwise put c := h(3)/h(2). Then c² = h(2) from h(3)² = h(2)³, h(3) = c³, and h(k+2) = c²h(k) by induction. ∎

So the tractable set is the **alternating locus**: the class intersected with the linear subspace {h(M_{k,l}) = 0} of coordinate space. Each deficiency is a single coordinate, the direct analogue of hom(P₃,H) − hom(C₄,H). D_{2,k} for k ≥ 2 together with D_{3,3} already suffice. Infinitely many are needed only because the coordinates are infinite.

For real f, h(M_{k,l} ⊕ M_{k,l}, f) = D_{k,l}² ≥ 0 by multiplicativity, so T is the zero set of non-negative coordinates. The non-negativity is trivial here, unlike the Cauchy–Schwarz D_X of TractableRegions §2. Over ℂ there is no cone, only a linear section.

**Check.** For f ≡ α, D_{2,2} = α² + α = α(α+1), which vanishes exactly at α ∈ {0,−1}, the BD y-axis points.

**Second family of coordinates.** K_n^{(m)} = h(Y_m(I_n, J_n), f) is also a single probe coordinate. TF implies it vanishes for n ≥ 2. Off the face, Corollary 1 says non-vanishing on a p-dense set already yields a one-query hardness reduction. So the hardness witnesses are themselves coordinates.

## 4. Defect-order law inside the class

Defect δ_n(w), as in DefectOrderLaw/UpperBound.md: the least r such that sgn·w is a combination of r-juntas on S_n.

**Theorem 7 (PROVED).**
- (a) δ_n(w_f) = 0 for all n if and only if f(k) = −(−a)^k for all k ≥ 1, i.e. TF with c = f(1). Then Per_f = a^n det.
- (b) If h(k) ≠ h(1)^k for some k ≥ 2 and h(1) ≠ 0, then δ_n(w_f) ≥ ⌊n/k⌋ for all n.
- (c) If h(1) = 0 and h(k) ≠ 0 for some k ≥ 2, then δ_n ≥ n/k for all n ≡ 0 (mod k).

So within the class the defect is 0 or linear, with no intermediate values.

*Proof.* Take q = ⌊n/k⌋ disjoint k-blocks and let σ_ε = ∏_i (k-cycle on block i)^{ε_i}, for ε ∈ {0,1}^q. Then

  sgn·w_f(σ_ε) = h(1)^{n−kq} ∏_i (h(1)^k (1−ε_i) + h(k) ε_i).

A junta 1[σ|_S = τ] restricted to this cube depends only on the ε_i of blocks meeting S, so it has multilinear degree ≤ |S|. Hence δ ≥ the multilinear degree of the right-hand side. That degree is q when h(k) ≠ h(1)^k and the prefactor is nonzero. For (c) take n = kq, so the prefactor is 1. For (a), the "if" direction is immediate since sgn·w ≡ a^n. "Only if" follows from (b) and (c). ∎

**Verdict on the conjectured "δ finite ⇔ tractable".** KILLED in literal form. The diagonal-rescaled determinant (TF with f(1) ≠ c) is in FP, but by (b) with k = 2 it has δ_n ≥ ⌊n/2⌋. This is the DefectOrderLaw "one-body charge" phenomenon.

**Corrected statement (PROVED modulo Theorem 5).** Let δ*_n(f) := min over a of δ_n(w_{f[f(1)=a]}), the gauge-fixed defect. Then δ* ≡ 0 ⇔ f is TF ⇔ Per_f ∈ FP. Otherwise δ*_n ≥ n/k_0 along an infinite arithmetic progression of n, and Per_f is #P-hard.

Why the bound is uniform in a: for a ≠ 0, the conditions h(2) = a² and h(3) = a³ hold for at most one value a*. Every other a ≠ 0 gives δ_n ≥ ⌊n/3⌋ by (b). The value a* gives ⌊n/k*⌋ by (b), and a = 0 gives n/k′ for n ≡ 0 (mod k′) by (c). Take k_0 = max(3, k*, k′) and n ≡ 0 (mod k′). So in the class, bounded gauge-defect ⇔ FP, and the n^{O(δ)} law is never tight in an intermediate regime: there is no dial inside the class. Intermediate dials need non-multiplicative weights.

## 5. Universal mixture law

Setting: an arbitrary counting class (𝒟, ⊕, h), as in ProblemClasses.

**Theorem 8 (PROVED; (a) is Thm 2 restated, (b)–(d) new framing).**

(a) **Bounded mixtures never cancel.** If Q = Σ_{i≤N} c_i P_{A_i} with N fixed, the A_i distinct and c_i ≠ 0, then Q ≡_T (P_{A_1}, …, P_{A_N}) with O(1) domain-preserving queries. If Q ∈ FP, then every P_{A_i} ∈ FP.

(b) **Unbounded mixtures can cancel, even in the class basis.** In the cycle class, take f_α ≡ α. Then Per_{f_α}(X) = Σ_{j=1}^{n} α^j c_j(X), where c_j sums over permutations with j cycles. With n+1 values α_0, …, α_n ∉ Z≤0, Lagrange weights give Q = c_n = ∏ x_ii, which is in FP. Each constituent is #P-hard by Corollary 1. So (a) is sharp: constant N cannot be replaced by N = n + 1. Theorem 2's query count C(N−1+m, m) becomes exponential.

(c) **Jets of tractable curves are tractable (PROVED).** Let a ↦ P_{γ(a)} be a family that is polynomial in a of degree ≤ poly(n) with every member in FP uniformly. Then every jet ∂_a^j P_{γ(a)}|_{a_0} is in FP, by interpolation at poly(n) points.

(d) **The DefectOrderLaw cancellation is a jet in the class.** sgn(σ)·C(fix σ, b) = (1/b!) ∂_a^b [sgn(σ)·a^{fix σ}] at a = 1, and sgn·a^{fix} = w_{f_a} with f_a(1) = a and f_a(k) = (−1)^{k−1}, which is TF for every a. So that Q is a combination of n+1 *tractable* class members: there is no cancellation in the class basis. The "cancellation" exists only in the immanant basis, and immanants are not ⊕-characters, since χ_λ is not multiplicative over cycles. A degree-b polynomial in fix is not a fixed finite combination of exponentials a^{fix}, by uniqueness of exponential polynomials. So this Q does lie outside the bounded span of the class.

**Exact universal statement.** Hardness can cancel in a mixture only if (i) the number of class constituents is unbounded, or (ii) the decomposition is taken in a basis that is not one of class characters. Both escape routes occur: (b) for (i), and DefectOrderLaw's immanant sum for (ii). Within the bounded span of class characters, cancellation is impossible. The stronger slogan "no cancellation unless the mixture leaves the class closure" is KILLED by (d): the cancelling sum lies in the jet closure of the class.

## 6. Ledger

| # | Claim | Tag |
|---|---|---|
| 1 | Bipartite K-trick, Per_f(Y_m(A,J)) = perm(A)·K_n^{(m)}; one-call hardness whenever the support of K is p-dense; α-permanent hard for α ∉ Z≤0 | PROVED (the α case is probably folklore) |
| 2 | K eventually zero ⇔ f_m is power-sum (finite multiset, positive multiplicities) | PROVED |
| 3 | Power-sum of rank D ≥ 2: Per_{−D} ≤_T Per_f | PROVED |
| 4 | Per_{−D} #P-hard for D ≥ 2 | KNOWN (recall): Bläser–Dell 2007 / BDF 2012, cover polynomial at x = 0 |
| 5 | Dichotomy (TF ⇔ FP, else #P-hard) | PROVED modulo row 4 and (H); (H) is automatic for exponential-polynomial f |
| 6 | f violating (H) | OPEN |
| 7 | Self-contained hardness of Per_{−D} | OPEN |
| 8 | Face = alternating locus {Per_f(M_{k,l}) = 0}; real form D² = h(M⊕M) ≥ 0; K-coordinates as hardness witnesses | PROVED |
| 9 | Defect in the class is 0 or ≥ ⌊n/k⌋ | PROVED |
| 10 | "δ finite ⇔ tractable" (literal) | KILLED (diagonal-rescaled det) |
| 11 | Gauge-defect δ* bounded ⇔ FP | PROVED modulo row 5 |
| 12 | Bounded mixtures never cancel; n+1 constituents can; DefectOrderLaw example is a tractable jet, cancellation is basis-relative | PROVED |
| 13 | "No cancellation inside the class closure" | KILLED by row 12 |
| 14 | Characteristic p version | OPEN (not attempted) |
