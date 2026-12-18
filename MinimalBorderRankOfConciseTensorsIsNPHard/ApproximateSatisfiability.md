# Border rank and approximate polynomial satisfiability

> Informal written proofs for review; not independently audited, not formalised. Labels: BR is the problem "is the complex border rank of a given rational tensor at most s"; HN is feasibility of a polynomial system over the complex numbers; APS is approximate polynomial satisfiability. H1 is "HN reduces to BR", H2 is "a natural restriction of BR is complete for a named class, with both directions proved", H3 is "APS reduces to BR", H4 is "minimal border rank is hard on concise tensors". BSTW, AHPS and AGS are the preprints arXiv 2610.00644, 2610.42138 and 2602.17904. "The projective note" and "the sections note" are [Projective.md](../BorderRankExtensions/Projective.md) and [Sections.md](../BorderRankExtensions/Sections.md); "the NP-hardness paper" is [Hexagon 2612.02001](https://hexagonmath.org/abs/2612.02001v1).

Throughout, A, B, C are finite-dimensional complex vector spaces, Seg is the cone of rank-at-most-one tensors (or matrices, as the context says), σ_r^0 is the set of tensors of rank at most r, and V_r is its closure (Zariski = Euclidean). BR is border rank over C. For a matrix space W we write Σ_W for the scheme-theoretic intersection P(W) ∩ Seg in P(A⊗B). APS: given f = (f_1,…,f_m) over Q, decide whether 0 lies in the closure of f(C^n). Reductions are deterministic polynomial-time many-one unless stated.

## 1. Verdict table

| # | Claim | Status | Rests on |
|---|---|---|---|
| H3 | APS reduces to BR | OPEN | not killed; obstructions in Sections 3–4 |
| K | No implausible consequence of H3 found; consequences listed (Prop. 1) | PROVED (the implications) | AHPS Thm 1.11 (preprint) for item (b) only |
| A | Cone normal form: APS ≡ "point in the closure of the image of a homogeneous map" ≡ "q ∈ closure(Veronese cone + K)" | PROVED | elementary |
| B | Minimal threshold: for T concise in C with dim C = r, BR(T) ≤ r iff the slice space is a limit of spans of r rank-one matrices | PROVED | standard; proof included |
| C | Limit-scheme lemma at minimal threshold (smoothable length-r subscheme of Σ_W) | PROVED | Hilbert scheme of the Segre variety (standard) |
| D | Border-exactness of rigid families (r−1 reduced isolated rank-one slices plus one): Σ_W = {p_i} ⇒ BR > r; Σ_W ⊄ P(B) ⇒ R ≤ r | PROVED | elementary (pigeonhole + tangent lines) |
| D′ | Consequence: any reduction from APS whose outputs lie in that class (as the known universality family does pointwise) yields APS ≤_m HN, settling an open question of AHPS | PROVED (as implication) | D; for the application to the existing constructions, MODULO their unaudited claim that the fixed slices are reduced isolated points |
| E | Closed-projection principle: V closed cone, S ∩ V = 0 ⇒ V + S closed | PROVED | elementary |
| F | Exact substitution: R(T_0 + Σ a_ib_i⊗e_i) = m + min_w R(T_0 + Σ a_ib_i⊗w_i) | PROVED | standard substitution argument |
| F′ | Border substitution, one direction: T_0 ∈ cl(V_r + ⊕_i a_ib_i⊗C) ⇒ BR(T_0 + Σ a_ib_i⊗e_i) ≤ r + m | PROVED | F |
| F″ | Converse of F′ | OPEN | W-state example consistent; smallest case checked by hand on two strata only |
| G | Retraction criterion: a V_r-preserving linear retraction onto the span of a universality family makes the completion problem equivalent to APS | PROVED (criterion) | elementary; applicability OPEN |
| L | APS with witnesses of polynomially bounded pole order reduces to HN | PROVED | elementary |

## 2. Results

### Proposition 1 (what H3 would imply)

(a) BR reduces to APS (by the standard parametrisation), so H3 would make BR and APS polynomial-time many-one equivalent.
(b) AHPS (Theorem 1.11, statement read, proof not read; preprint) state that non-existence of an approximate solution is many-one equivalent to integral-closure membership. Under H3 the complement of BR would therefore be equivalent to integral-closure membership.
(c) The open question of AHPS (Section 8: does APS reduce to HN?) would become: does BR reduce to HN?
(d) If every tensor of border rank at most r in a given format had an approximation of error degree polynomial in the format, then BR ≤_m HN. With H3 this would give APS ≤_m HN.
(e) For each fixed r, deciding BR ≤ r is in P. So any reduction proving H3 must use unbounded thresholds.

Proof. (a)–(c) are immediate. (d): BR(T) ≤ r iff there are u_i, v_i, w_i ∈ C[ε]^• with Σ_{i≤r} u_i⊗v_i⊗w_i = ε^h T + O(ε^{h+1}). Terms of ε-degree above h do not matter, so truncate them. The coefficients of ε^0,…,ε^{h−1} must vanish and that of ε^h must equal T. This is a polynomial system with r(a+b+c)(h+1) unknowns and polynomially many equations of degree 3, an HN instance. (e): border rank at most r forces all three flattening ranks to be at most r. Restricting to the images of the flattenings (rational linear algebra) gives a tensor in C^r⊗C^r⊗C^r with the same border rank. For fixed r the variety V_r ⊂ C^{r³} is cut out by a fixed finite list of integer polynomials, which are evaluated in polynomial time. ∎

None of these is implausible: (a) to (d) relate open questions to each other, and (e) is satisfied by every known hardness reduction. **H3 is not killed.**

### Proposition A (cone normal form)

Let f: C^n → C^m have degree at most d. Put G(x_0, x) = (x_0^{d+1}, x_0^{d+1} f(x/x_0)), a homogeneous map of degree d+1 from C^{n+1} to C^{1+m}. Then 0 ∈ cl f(C^n) iff (1,0) ∈ cl G(C^{n+1}).

More generally, for a closed cone V in a space X, a linear map L and a point p: if p ∉ L(X) then p ∉ cl L(V), and if L(q) = p then p ∈ cl L(V) iff q ∈ cl(V + ker L). Since G = L∘ν with ν the Veronese map of degree d+1, APS is equivalent to deciding q ∈ cl(Ver + K) for the Veronese cone Ver and a subspace K. For dense input, or circuits of polynomially bounded degree, the sizes are polynomial.

Proof. Each monomial of f has degree at most d < d+1, so G(0,x) = 0. For x_0 ≠ 0, G(x_0,x) = (s, s f(y)) with s = x_0^{d+1} ∈ C^* and y = x/x_0 arbitrary. Hence im G = {(s, s f(y)) : s ≠ 0} ∪ {0}.
- If f(y_k) → 0, then (1, f(y_k)) → (1,0).
- If (s_k, s_k f(y_k)) → (1,0), then s_k → 1 and f(y_k) → 0.

For the second statement, L(X) is closed, so the first part holds. If L(v_k) → p = L(q), let R be a right inverse of L on its image and put s_k = (q − v_k) − RL(q − v_k) ∈ ker L. Then v_k + s_k = q − R(p − L v_k) → q. The converse follows by applying L. ∎

Interpretation. BR is the instance q = T, V = V_r, K = 0. In APS the whole closure phenomenon sits in the projection kernel K (Proposition E shows it needs K ∩ Ver ≠ 0, which means a homogeneous solution at infinity). In BR it sits entirely in the secant closure V_r = cl σ_r^0. So H3 requires moving closure content from a projection kernel into a secant closure.

### Proposition B (minimal threshold as a Grassmannian limit)

Let T ∈ A⊗B⊗C have injective third flattening and dim C = r. Let W = T(C^*) ⊂ A⊗B. Then BR(T) ≤ r iff W lies in the closure, in Gr(r, A⊗B), of the set of r-dimensional spans of r rank-one matrices.

Proof. (⇒) Let T_k → T with rank at most r. For large k the third flattening of T_k has rank r. Its image lies in the span of the r rank-one matrices of a decomposition, so it equals that span. The images converge to W because the flattenings converge with constant rank.
(⇐) Let W_k → W with W_k spanned by r rank-one matrices. Write T = Σ_j M_j⊗c_j with (M_j) a basis of W, and choose bases M_j^k of W_k with M_j^k → M_j. Then T_k = Σ_j M_j^k⊗c_j → T. Each T_k lies in W_k⊗C, and expressing each M_j^k in the rank-one basis of W_k shows that T_k has rank at most r. ∎

### Proposition C (limit-scheme lemma)

In the setting of B, suppose BR(T) ≤ r. Then there is a subscheme Z ⊂ Σ_W of length r which is a limit, in the Hilbert scheme of the Segre variety, of reduced r-point subschemes. Conversely, if such a Z exists with linear span ⟨Z⟩ = P(W), then BR(T) ≤ r.

Proof. Take W_k → W as in B, spanned by reduced Z_k of r points of the Segre variety. Pass to a subsequence with Z_k → Z in the (projective) Hilbert scheme. The incidence {(Z,U) : Z ⊂ P(U)} is closed, so Z ⊂ P(W) and therefore Z ⊂ Σ_W.
Conversely, let Z_k → Z with Z_k reduced. Linear forms vanishing on lim⟨Z_k⟩ are limits of forms vanishing on Z_k, so they vanish on Z. Hence ⟨Z⟩ ⊆ lim⟨Z_k⟩. Both sides have dimension r−1 when ⟨Z⟩ = P(W), so they are equal, and B gives the claim. ∎

So at minimal threshold, the only sources of non-exactness are (i) non-reduced limit schemes, where smoothability is the closure condition, and (ii) span drops, where ⟨Z⟩ ⊊ P(W).

### Theorem D (border-exactness of rigid families)

Let W ⊂ A⊗B have dimension r and let B ⊂ W be a hyperplane spanned by rank-one matrices p_1,…,p_{r−1}. Suppose each [p_i] is a reduced isolated point of Σ_W. Let T be a tensor with slice space W and dim C = r.
1. If Σ_W = {[p_1],…,[p_{r−1}]} as a set, then BR(T) > r.
2. If Σ_W contains a point outside P(B), then R(T) ≤ r.
3. Hence on the promise class where Σ_W ≠ {[p_i]} implies Σ_W ⊄ P(B), the conditions R(T) ≤ r and BR(T) ≤ r are equivalent. Both are equivalent to "Σ_W ≠ {[p_i]}", which reduces many-one to HN.

Proof. (1) By Proposition B there are W_k → W with W_k = span(q_1^k,…,q_r^k) for independent rank-one q_j^k. Pass to a subsequence with [q_j^k] → x_j. Then x_j ∈ Σ_W, because each [q_j^k] lies in P(W_k) and W_k → W. By hypothesis every x_j is some [p_i]. There are r points and r−1 targets, so two indices j ≠ j′ have the same limit [p_i]. The secant lines through [q_j^k] and [q_{j′}^k] lie in P(W_k). Pass to a further subsequence along which they converge to a line ℓ ⊂ P(W) through [p_i]. The Segre variety is smooth at p_i, so limits of secant lines whose endpoints both converge to p_i lie in the embedded tangent space T̂_{p_i}Seg. Hence ℓ ⊂ P(W) ∩ T̂_{p_i}Seg. This intersection is the projectivised Zariski tangent space of Σ_W at [p_i], because the equations of P(W) are linear. Since [p_i] is a reduced isolated point, that tangent space is zero, which is a contradiction.

(2) A rank-one x ∈ W \ B gives W = B ⊕ ⟨x⟩, a basis of rank-one matrices. Writing the slices of T in this basis gives a decomposition of length r.

(3) Choose a basis M_1,…,M_r of W with M_i = p_i for i < r. The condition "Σ_W ≠ {[p_i]}" says: there are u, v and c ∈ C^r with u⊗v = Σ c_i M_i, and either c_r ≠ 0 or c_ic_j ≠ 0 for some i ≠ j < r. Each alternative is a bilinear system with one inequation, which a Rabinowitsch variable removes. A disjunction of polynomially many HN instances in disjoint variables is one HN instance, using the products of generators. ∎

Remark. Part 1 needs reducedness only at the p_i, not finiteness or reducedness of the rest of Σ_W. It is an elementary alternative to the Hilbert-function argument for the case where the whole section is the r−1 fixed points. It is also a no-promise strengthening of the negative side of the promise-class converse for projective feasibility.

### Corollary D′ (the naive route cannot give H3 without settling the AHPS question)

Suppose a reduction from APS to BR only produced tensors at threshold r with r−1 fixed rank-one slices that are reduced isolated points of Σ_W, in the promise class of D(3). Then composing with D(3) would give APS ≤_m HN. That would answer positively the open question of AHPS (Section 8). The affine-linear universality family, with its first r−1 slices fixed rank-one matrices and only the last slice moving, and the projective-feasibility family are both claimed to have this structure at every parameter value; in the projective-feasibility family the middle case of D(3) does not occur. So evaluating those families at a point cannot prove H3 unless APS ≤_m HN. The same holds for any family in which border rank equals rank.

### Proposition E (closed-projection principle)

Let V be a closed cone and S a subspace with V ∩ S = {0}. Then V + S is closed.

Proof. Let v_k + s_k → z. If (v_k) is bounded, pass to a convergent subsequence; then z ∈ V + S. Otherwise divide by |v_k| → ∞. A subsequence gives v_k/|v_k| → v′ ∈ V with |v′| = 1, and s_k/|v_k| → −v′, which lies in S. This contradicts V ∩ S = {0}. ∎

Consequence. A completion-type question "T_0 ∈ cl(V_r + S)" is exact, and lies in the class of HN by B-type arguments, unless S contains nonzero tensors of border rank at most r. Approximation phenomena enter only through such directions at infinity, exactly as solutions at infinity do in APS.

### Proposition F (exact substitution) and F′ (border, one direction)

Let T_0 ∈ A⊗B⊗C. Let a_1⊗b_1,…,a_m⊗b_m be linearly independent rank-one matrices, and let E have basis e_1,…,e_m. Put T′ = T_0 + Σ_i a_i⊗b_i⊗e_i ∈ A⊗B⊗(C⊕E) and S = ⊕_i (a_i⊗b_i)⊗C. Then:
- R(T′) = m + min_{s∈S} R(T_0 + s);
- if T_0 ∈ cl(V_r + S), then BR(T′) ≤ r + m.

Proof. Upper bound: T′ = (T_0 + Σ a_ib_i⊗w_i) + Σ a_ib_i⊗(e_i − w_i) for any w_i ∈ C.

Lower bound: let T′ = Σ_{j≤R} u_j⊗v_j⊗(γ_j + ε_j) with γ_j ∈ C and ε_j ∈ E. The E-part of T′ is Σ_j u_jv_j⊗ε_j = Σ_i a_ib_i⊗e_i. If the ε_j failed to span E, some e^* ≠ 0 would kill them all, and then Σ e^*(e_i) a_ib_i = 0, contradicting independence. Choose J with |J| = m such that (ε_j)_{j∈J} is a basis of E. Then U = span(γ_j + ε_j : j ∈ J) is a complement of C. Projecting C⊕E onto C along U kills the J-terms and sends T′ to T_0 + Σ a_ib_i⊗π(e_i), which has rank at most R − m.

Border: let X_k + s_k → T_0 with X_k ∈ σ_r^0 and s_k = Σ a_ib_i⊗w_{ik}. Then X_k + Σ a_ib_i⊗(e_i − w_{ik}) has rank at most r + m and converges to T′. ∎

Example. Take A = ⟨a, a′⟩, B = ⟨b, b′⟩, C = ⟨c⟩, m = 1, a_1b_1 = ab and T_0 = (ab′ + a′b)⊗c. Then T′ is the W-tensor, with BR = 2 and R = 3. Every T_0 + λ ab⊗c has rank 2, yet T_0 ∈ cl(σ_1^0 + S): take the rank-one matrices [[−λ, 1], [1, −1/λ]] plus λE_11, and let λ → ∞. This is the APS instance (xy − 1, x) with x = −1/λ and y = −λ. In this small case the completion problem has exactly the structure of APS.

### Proposition G (retraction criterion)

Let T(x,y) = T_0 + Σ_j x_jX_j + Σ_l y_lY_l, where T_0, the X_j and the Y_l are linearly independent tensors. Suppose that for all (x,y), T(x,y) ∈ V_r iff y = f(x), and put S = span(X_j).
1. If 0 ∈ cl f(C^n), then T_0 ∈ cl(V_r + S).
2. Suppose there is a linear map ρ from tensor space into span(T_0, X, Y) with ρ(V_r) ⊂ V_r, ρ(T_0) = T_0 and ρ(X_j) = X_j. Then the converse of 1 holds.

Proof. (1) T(x_k, f(x_k)) ∈ V_r, and T_0 = T(x_k, f(x_k)) − Σ x_{kj}X_j − Σ f_l(x_k)Y_l with the last sum tending to 0.
(2) Let Z_k ∈ V_r with Z_k − T(x_k, 0) → 0. Then ρ(Z_k) = T(x_k, 0) + δ_k with δ_k ∈ span(T_0, X, Y) and δ_k → 0. Write δ_k = σ_kT_0 + Σ ξ_{kj}X_j + Σ η_{kl}Y_l. Since the tensors T_0, X_j, Y_l are independent, the coordinates σ_k, ξ_k, η_k all tend to 0. Then ρ(Z_k) = (1+σ_k)T_0 + Σ (x_{kj} + ξ_{kj})X_j + Σ η_{kl}Y_l lies in V_r. Since V_r is a cone, dividing by 1+σ_k ≠ 0 gives T(x′_k, η_k/(1+σ_k)) ∈ V_r with x′_k = (x_k + ξ_k)/(1+σ_k). Hence f(x′_k) = η_k/(1+σ_k) → 0. ∎

The universality theorem supplies families with the first property; it holds even scheme-theoretically. The obstacle is the second: the only V_r-preserving linear maps we know with small image are products α⊗β⊗γ, whose images are boxes A′⊗B′⊗C′, and a universality family does not span a box.

### Lemma L (bounded order is exact)

Suppose an APS instance is promised to have, when positive, a witness x(ε) ∈ C((ε))^n with pole order at most h and val f_i(x(ε)) > 0 for all i. Then deciding it reduces many-one to HN with size polynomial in h, deg f and the input size.

Proof. Write the coefficients of x(ε) from ε^{−h} up to ε^{dh} as unknowns. The coefficients of ε^k for k ≤ 0 in f(x(ε)) depend only on these, and are polynomials in them. Their vanishing is the HN instance. ∎

So any subclass of APS that is meaningful for H3, that is, not trivially in HN, must contain instances that need unbounded order.

## 3. Kills and obstructions

1. **Naive route killed, conditionally (D′).** Tensors with r−1 fixed reduced isolated rank-one slices plus one free slice are border-exact. Using them for H3 forces APS ≤_m HN. Both the affine universality theorem evaluated at a point and the projective-feasibility construction live in this class. The NP-hardness reduction for border rank uses slices of the same kind, independent rank-one slices with threshold equal to the number of slices, so it also stays inside exact behaviour.
2. **Sections versus projections.** The universality theorem realises the scheme V(I) as T^{-1}(V_r), which is a linear section. APS is the closure of a projection. Eliminating the free parameters means either quantifying over them, which projectivises them (F, and border substitution in general) and creates limits at infinity, or making them decomposition parameters. In the first case the at-infinity limits are uncontrolled unless a V_r-compatible retraction exists (G). In the second, Theorem D and Proposition C show that at minimal threshold the closure content lies in smoothability and span drops, never in a single free slice.
3. **Where APS content can live at minimal threshold.** By C, if Σ_W is finite then BR ≤ r iff some length-r subscheme of Σ_W is smoothable in the Segre variety, up to the span-drop proviso. H3 restricted to tensors with finite rank-one section therefore needs smoothability of embedded finite schemes, a degeneration or orbit-closure containment problem, to be APS-hard. We found no result in either direction.
4. **No implausible consequence (Proposition 1).** The search found no reason H3 is false.

## 4. Prior-art notes

- Read (statements): AHPS Problem 1.1, Theorem 1.3, Corollary 1.7 (border rank in CH), Theorem 1.11, Lemma 7.11 and the Section 8 open questions; proofs not read. BSTW: the valuation formulation of APS and Theorem 15 (HN ≤_m APS, statement and proof read). Its reduction uses monomials x_j^{B+1} with B exponential, so it needs circuit or sparse input. BSTW Theorem 16 (APS ≤ ETR), statement only. BILPS introduction: orbit-closure containment for GL×GL×GL is NP-hard, and border rank is stated open. BIJL abstract and Theorem 3: border completion rank, in their slice-wise approximation sense, is NP-hard. That notion differs from cl(V_r + S) used here. Universality theorem of the tensor-sections paper: overview and affine statements read, proof not re-read. Unaudited repo notes on the extension theorem, schemes and projective feasibility: read in full, not audited (another worker is auditing).
- The repo was grepped for APS-hardness, smoothability hardness and border completion: nothing proving APS-hardness of border rank or of smoothability was found. A Minimal-border-rank package uses smoothability for upper bounds. The orbit-closure-intersection package treats intersection, not containment.
- Standard facts used with proofs included (B, C, E, F): the Grassmannian description of minimal border rank, limits of secant lines, the substitution method. Facts not used because not read: the irreducibility of Hilbert schemes of at most 7 points, and intrinsic smoothability of embedded schemes.
- Not found: any published hardness of smoothability or algebra degeneration beyond NP; any polynomial bound on the error degree of border rank.

## 5. Open questions, most promising first

1. **Approximate completion with rank-one free directions.** Is it APS-hard to decide T_0 ∈ cl(V_r + ⊕_i (a_i⊗b_i)⊗C)? A special case is approximate low-rank matrix completion: is a partial matrix on Ω in the closure of the coordinate projection of the rank-at-most-r matrices? Together with the converse F″ this would give H3. The W-tensor example shows that this problem has APS behaviour at its smallest size.
2. **Converse of F′.** Does BR(T_0 + Σ a_ib_i⊗e_i) ≤ r + m imply T_0 ∈ cl(V_r + S)? It is equivalent to approximating sequences being choosable with their E-slices exactly rank one, and it is true in the smallest case on the strata checked.
3. **Retractions.** Is there a universality family whose span admits a V_r-preserving retraction fixing the base point and the free directions? If so, G gives H3 for the completion problem outright.
4. **Smoothability.** Is deciding whether a finite commutative algebra (structure constants given) is smoothable APS-hard? By C this is the APS content of border rank at minimal threshold with finite rank-one section.
5. **Error degree.** Is the error degree of border rank polynomially bounded in the format? If yes, BR ≤_m HN (Proposition 1(d)), and H3 would then answer the AHPS question.
