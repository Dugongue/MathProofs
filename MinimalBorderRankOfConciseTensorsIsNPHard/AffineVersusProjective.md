# Affine versus projective feasibility and complex border rank

> Informal written proofs for review; not independently audited, not formalised. Labels: BR is the problem "is the complex border rank of a given rational tensor at most s"; HN is feasibility of a polynomial system over the complex numbers; APS is approximate polynomial satisfiability. H1 is "HN reduces to BR", H2 is "a natural restriction of BR is complete for a named class, with both directions proved", H3 is "APS reduces to BR", H4 is "minimal border rank is hard on concise tensors". BSTW, AHPS and AGS are the preprints arXiv 2610.00644, 2610.42138 and 2602.17904. "The projective note" and "the sections note" are [Projective.md](../BorderRankExtensions/Projective.md) and [Sections.md](../BorderRankExtensions/Sections.md); "the NP-hardness paper" is [Hexagon 2612.02001](https://hexagonmath.org/abs/2612.02001v1).

Conventions. All fields of definition are Q; solutions and border rank are over C. Input polynomials are given densely (all coefficients up to the stated degree, degrees in unary), coefficients in binary.

- HN: given f_1,…,f_m ∈ Q[x_1,…,x_n], is there a ∈ C^n with f(a)=0?
- H2N: given homogeneous F_1,…,F_m ∈ Q[x_0,…,x_n] of positive degrees, is there a nonzero a ∈ C^{n+1} with F(a)=0 (a point of projective space)?
- BR: given a three-way tensor T over Q and s, is the complex border rank at most s? Border rank means the Zariski (equivalently Euclidean) closure of the rank-at-most-s locus. Border cactus rank uses the closure of the cactus-rank-at-most-s locus.

All reductions below are deterministic polynomial-time many-one reductions unless stated otherwise.

## 1. Verdict table

| # | Claim | Status | What it rests on |
|---|---|---|---|
| A1 | Veronese step: homogeneous forms of degree ≤ d become quadrics on the degree-⌈d/2⌉ monomials, with the same projective scheme, in polynomial size | PROVED | own proof (§2.1); the repo's chart proof is also correct |
| A2 | Column step: minors plus quadrics on every column cut out X × P^{N-1} as a scheme; a point with nonzero trace exists over every field where X has a point | PROVED | §2.1 |
| A3 | Extension theorem (rank-one section of W = section of A ⊔ 2l²s reduced rational points; W ∩ original block = A; B ∩ A = K; dim W = 2l²s+1; polynomial size; entries affine-linear in the coefficients) | PROVED-MODULO | the repo proof, checked step by step here (§2.2), verdict: correct |
| A4 | Hilbert-function test: an r-dimensional slice space with b<r rank-one points, all reduced, gives border cactus rank > r, and after every grouped power > r^a | PROVED-MODULO | the repo proof, checked here (§2.3), verdict: correct |
| A5 | H2N (dense) ≤_m BR, and the same reduction works for rank, cactus rank and border cactus rank and at every grouped power a with threshold r^a; all slices but one are rank one; the entries are affine-linear in the input coefficients | PROVED-MODULO | A1–A4 |
| A6 | Promise converse: on tensors with r independent slices, the first r−1 of rank one, promised to have either rank r or rank-one section equal to those r−1 reduced points, all four threshold decisions coincide and are ≤_m H2N (quadrics) | PROVED-MODULO | own check of all three cases (§2.4) + A4 |
| A7 | Real and p-adic versions; ETR-INV route; resultant-pullback paragraph | PARTIAL | checked in outline only; the arXiv id quoted for ETR-INV was not verified |
| B1 | H2N ≤_m HN | PROVED-MODULO | Grenet–Koiran–Portier, Proposition 1 (statement and proof read) |
| B2 | HN ≤_m H2N in the bit model | OPEN | not found in any source read; the BSS analogue is stated as unknown by Bürgisser (2026) and as a long-standing open problem by Isik (2016) |
| C1 | No reduction from HN to BR exists whose output tensor and threshold, within each input format, depend continuously (e.g. polynomially) on the input coefficients | PROVED | §3.1; witness family u·x − 1 |
| C2 | The same obstruction for APS → BR and for HN → H2N | PROVED | §3.1 |
| C3 | HN restricted to systems with no zeros at infinity (top-degree forms have only the trivial common zero) ≤_m BR; includes Boolean systems | PROVED-MODULO | A5 |
| C4 | Within the family produced by A5 (the promise class of A6): HN ≤_m BR through that class ⟺ HN ≤_m H2N | PROVED-MODULO | A5, A6 |
| C5 | Huge-ratio lemma: a homogeneous integer system with a solution in which one coordinate exceeds S times every other (S = largest coefficient ℓ¹-norm of a form) also vanishes at that coordinate point. Repeated-squaring gadgets therefore always create roots at infinity | PROVED | §3.3 |
| H1 | HN ≤_m BR | OPEN | reduces (via C4) to B2 for any proof through the projective family; C1 rules out every coefficient-continuous reduction |

## 2. Audit of the projective reduction

### 2.1 Reduction to quadrics and the column trick (A1, A2)

Input: homogeneous F_1,…,F_m in n variables, positive degrees d_i ≤ d.

If n=1, replace c·x^{d_i} by c·x². In P^0 both define Spec Q/(c_1,…,c_m), so the scheme is the same. This also works when degrees are given in binary.

If n≥2, dense input lists all C(n+d−1,d) ≥ d+1 coefficients of a degree-d form, so d is bounded by the input length. Put e = ⌈d/2⌉ (e=1 for an empty list). Take one coordinate z_α for each monomial x^α of degree e, so N = C(n+e−1,e), and impose:

- the binomial quadrics z_α z_β − z_γ z_δ whenever α+β = γ+δ;
- for each i and each monomial μ of degree 2e−d_i, the form μF_i written as a quadric by splitting each degree-2e monomial as a product of two degree-e monomials.

Since 2e ≤ d+1, the number of degree-2e monomials is at most n times the number of degree-d monomials, so the size is polynomial.

Proof that the scheme is preserved (own argument). The binomial quadrics generate the whole kernel of Q[z] → Q[x], z_α ↦ x^α (the Veronese ideal is generated by these quadrics over every field). So the quotient by them is the Veronese subring S^{(e)} = ⊕_k S_{ke}, where S = Q[x]. Let J be the ideal generated in it by the forms μF_i. In degree k ≥ 2, J_{ke} = S_{(k−2)e}·(F)_{2e} = Σ_i S_{(k−2)e}S_{2e−d_i}F_i = Σ_i S_{ke−d_i}F_i = (F)_{ke}, because products of monomials of fixed degrees cover all monomials of the sum degree. Thus Proj(S^{(e)}/J) = Proj(S^{(e)}/(F)^{(e)}) ≅ Proj(S/(F)) in every characteristic. Call the resulting quadrics Q and the solution scheme X.

Column step. Take an N×N matrix of coordinates Z. Impose its 2×2 minors and Q(Z_{·j}) for every column j. The minors cut out the Segre P^{N−1}×P^{N−1}, with Z = x u^T. On it, Q(Z_{·j}) = Q(x)u_j². In bidegree (k,k) the generated ideal is (Q)_k ⊗ S_{u,k}, so the scheme is X × P^{N−1}. If x ∈ X(L) with x_i ≠ 0, then Z = x e_i^T has trace x_i ≠ 0. Verdict: correct.

### 2.2 Linear presentation and the extension theorem (A3)

The space is A = {diag(M, q_1(M),…,q_b(M)) : M symmetric N²×N²}, where the q_j are the linearisations (z_a z_b ↦ M_ab) of all minors and column quadrics.

- A rank-one element has at most one nonzero diagonal block. If M=0, everything is 0, so M = c·zz^T and q_j(M) = c·Q_j(z) = 0.
- On a chart with M_aa = 1, the local scheme is {m : m_a = 1, Q_j(m) = 0}, using the minors M_ab q_j that kill the extra entries. So the rank-one section of P(A) is the second Veronese image of X × P^{N−1} as a scheme.
- ℓ(M) = Σ_{i,j} M_{(ii),(jj)} gives ℓ(zz^T) = (tr Z)². H is the image of E_{(11),(11)}, with ℓ(H) = 1. K = ker ℓ has basis G_ab − ℓ(G_ab)H, independent for every specialisation.

Extension theorem (checked line by line):

1. Configuration: triples P_ij = (i,j,i+j) and N_ij = (i,j,i+j+1) on three groups of size l, with l ≥ 3. YJY^T = 0 holds: every cross-group pair and every diagonal entry is covered equally often by P and N triples.
2. The relations among the squares y_f y_f^T are unique up to scale. Pair equations force opposite coefficients on adjacent triples. P_ij is adjacent to N_ij, N_{i,j−1} and N_{i−1,j}, so after contracting the P_ij–N_ij edges the graph is the l×l torus grid, which is connected.
3. The only rank-one points in the span S of the squares are the y_f y_f^T. Within-group off-diagonal zeros leave at most one entry per group. Group-sum differences annihilate S, so the three entries are equal.
4. Missing triple (a,b,c) with c ∉ {a+b, a+b+1}. The deleted row-a edge lies between cells (a,c−a) and (a,c−a−1), and the deleted column-b edge between (c−b,b) and (c−b−1,b). Neither touches cell (a,b). Intact rows ≠ a and columns ≠ b connect all other cells. P_ab is attached to cell (a,b−1) and N_ab to cell (a,b+1). So the remaining graph is connected, the coefficients alternate everywhere, and the three deleted pair sums are 0 ≠ 1. Contradiction, valid in every characteristic.
5. Reducedness at y_f y_f^T: use a diagonal pivot. Within-group equations kill first-order changes of unused coordinates, and group sums kill the rest.
6. Lifting: dim U ≤ 3l−2, so U^⊥/U is nondegenerate of dimension ≥ 2(l²−3l+2) ≥ 2h. Then P,Q satisfy PJQ^T = I_h, X = LP, X' = RQ, XJX'^T = M and XJY^T = X'JY^T = 0. All checked. The symmetric variant is also checked: F is Lagrangian, and Q − ½(QJQ^T)P is isotropic with PJ(·)^T = I.
7. Assembly: the signed sum of the B_f equals M. Vanishing auxiliary diagonal blocks force c^{(t)} = λ_t J, so the mixed blocks vanish and B ∩ (original block) = K. The B_f are independent, A ∩ B = K, W ∩ (original block) = A, and dim W = 2l²s+1.
8. Scheme structure:
   - At a point of the A-section with an original-block pivot, the mixed blocks of any element of W are fixed linear functions of its auxiliary diagonal blocks. So each auxiliary coordinate of the normalised column and row lies in I_aux², and Nakayama gives I_aux = 0 in the local ring.
   - At a B_f point, the off-block zeros give exact vanishing of the other auxiliary blocks. The reduced point of P(S) fixes u_t and v_t, which determine the mixed and original parts. The local ring is the residue field.

Verdict: correct.

The application uses l = h+3. Then l² − 3l + 2 = h² + 3h + 2 ≥ h. Since the K basis is affine-linear in the coefficients, the factorisation M' = M'·I makes each B_f equal to (affine-linear vector) × (constant vector)^T.

### 2.3 Hilbert-function test and products (A4)

Let R be the coordinate ring modulo the minors and W^⊥, not saturated. Suppose the tensor lies in the span of a finite scheme Z of length ≤ r.

- A form φ on the first two factors that vanishes on Z gives φ⊗γ vanishing on Z for every third-factor form γ, so φ ∈ W^⊥. Hence the restriction of linear forms to Z has rank ≥ r, so it is onto H^0(O_Z), which has dimension length(Z) ≤ r.
- Multiplying by λ^{d−1}, with λ nonzero on the support, shows that dim R_d ≥ r for all d ≥ 1.
- The condition "dim R_d ≥ r" is closed on the open set where the third flattening has full rank. So it passes to border cactus rank.
- The Hilbert polynomial of b reduced points is b < r. Contradiction.

Product rule. A rank-one point of W⊗V has rank-one factor arrays, by the no-line argument. Its contractions lie in W and in V. Over the dual numbers, the first-order change of each column lies in W ∩ (tangent space of the Segre) = span of the point, by reducedness. The pivot coordinates in the other factor are constant, so the change is zero.

Verdict: correct over algebraically closed fields. The topological (real or local field) paragraph was checked in outline: limits of the r rank-one bases, collision, normalised difference, quadratic identity.

### 2.4 Decisions and the promise converse (A5, A6)

Decisions:

- If X(L) ≠ ∅, the point diag(zz^T, 0) has ℓ ≠ 0. It lies outside B, so together with the B_f it is a rank-one basis of W, and the rank is r.
- Conversely, extend ℓ by 0 on B. Some rank-one basis element has ℓ ≠ 0, and by A3 it lies in the A-section, which gives a solution.
- At a grouped power: extend ℓ̃ to the whole matrix space; this is implicit in the source. If ℓ̃^{⊗a}(P) ≠ 0 for a rank-one P ∈ W^{⊗a}, then some contraction P_{i'j'} ∈ W has ℓ̃ ≠ 0 and rank one.
- No case: r−1 reduced points, so A4 applies at every power.

Converse. Write P = Σ z_i M_i. The coefficients of z_i² (i < r) in the minors vanish. Put y_ij (i ≠ j) and y_rr, keep the linear equations, and add all existing 2×2 minors y_ab y_cd − y_ac y_bd of the symmetric array. Three cases:

- **y_rr ≠ 0.** The minor (i,r;j,r) gives y_ij = y_ir y_jr. This is a rank-one point with z_r = 1.
- **Triangle 1,2,3, all < r.** An edge at r is impossible, by y_ir y_jr = y_ij y_rr = 0. Rescale so that y_23 = y_12 y_13. The minors (2,1;i,3) and (i,1;j,2) give y = zz^T off the diagonal, and (r,1;r,2) gives z_r = 0. This is an extra rank-one point.
- **No triangle.** Disjoint edges ab, cd would force ac, bd, ad and bc to be edges, which gives a triangle. So the graph is a star, with centre i < r. The vector v_j = y_ij is a nonzero tangent at M_i, because the linear equations are exactly the derivatives of the minors at e_i.

Every case contradicts the negative promise. Verdict: correct.

Caveat. The reduction needs degrees in unary for n ≥ 2. Sparse H2N is not covered: degree reduction by repeated squaring creates roots at infinity, as Grenet–Koiran–Portier point out (see C5).

## 3. Results on the affine case

### 3.1 Theorem (C1, C2): continuous reductions are impossible

Let 𝒫 be a decision problem whose yes-set within each output format is closed in the Euclidean topology. Examples: BR with fixed format and threshold; border cactus rank; H2N with fixed numbers of variables and degrees (closed by the main theorem of elimination theory). Suppose a reduction from HN to 𝒫 maps every instance of a fixed input format to an instance of a fixed output format, by a map Φ that is continuous on the rational coefficient vectors at one point (for example, polynomial in the coefficients). Then the reduction is incorrect.

Proof. Take n = m = 1 and f_u = u·x − 1, with u ∈ Q.

- f_u has a zero iff u ≠ 0.
- For u_k = 1/k, Φ(u_k) is a yes-instance. The yes-set is closed and Φ is continuous at 0, so Φ(0) is a yes-instance.
- But f_0 = −1 has no zero. ∎

The same family settles APS: u·x − 1 is an APS yes-instance iff u ≠ 0, since for u = 0 the image is {−1}. So no coefficient-continuous reduction APS → BR exists, and none HN → H2N.

The theorem does not apply to Bläser-style reductions to exact rank, whose yes-set is not closed, nor to HN → APS. The Balaji–Shirmohammadi–Tavenas–Worrell reduction copies coefficients continuously, which is consistent because the APS yes-set is not closed in coefficient space. It does apply to every construction of the type in §2: entries affine-linear in the coefficients, threshold depending only on the format.

Consequence. Any proof of H1 or H3 must use operations that are discontinuous in the coefficients: zero tests, case distinctions, or constructions that depend on bit lengths or heights. With zero tests no topological obstruction remains, since every constructible set is relatively closed on a dense Zariski-open set.

### 3.2 Proposition (C3): no zeros at infinity

Suppose the top-degree forms f_{i,top} have no common nonzero zero. Then V_P(f^h) = {(1:a) : f(a) = 0}, because points with x_0 = 0 satisfy f_top = 0. Therefore HN(f) = H2N(f^h), and A5 gives HN(f) ⟺ brank T(f^h) ≤ r.

This covers every system containing x_j² − x_j for all j, so it gives NP-hardness again. As a promise problem, the class is exactly "HN with finite-dimensional quotient algebra and regular behaviour at infinity".

### 3.3 Lemma (C5): huge ratios force a coordinate root

Let G be homogeneous forms with integer coefficients, each with coefficient ℓ¹-norm ≤ S. Let ξ ∈ V_P(G) satisfy |ξ_k| > S·max_{j≠k}|ξ_j|. Then e_k ∈ V_P(G).

Proof. Suppose a form g of degree δ has a coefficient c ≠ 0 at x_k^δ. Then |c ξ_k^δ| ≥ |ξ_k|^δ. Every other monomial contains some x_j with j ≠ k, so in absolute value it is at most |ξ_k|^{δ−1}·max_{j≠k}|ξ_j| < |ξ_k|^δ / S. So the other terms sum to less than |ξ_k|^δ, and g(ξ) ≠ 0, a contradiction. Hence no form contains x_k^δ, and every form vanishes at e_k. ∎

Corollary. Suppose a homogeneous gadget forces, in its yes-instances, a coordinate ratio larger than its coefficient size (for example a doubly-exponential constant built by repeated squaring) and has a monomial support independent of the input. Then it has the root e_k on every instance, so it cannot be used in a correct reduction to H2N. This is the precise form of the "unwanted roots at infinity" remark of Grenet–Koiran–Portier, and it blocks the most direct homogenisation of Koiran-style deterministic genericity gadgets.

### 3.4 Proposition (C4): what the projective route can give

Let 𝒞 be the promise class of A6. If HN ≤_m BR with all images in 𝒞, then composing with the converse of A6 gives HN ≤_m H2N. Conversely, HN ≤_m H2N together with A5 gives H1 with images in 𝒞. So, through this family, H1 is equivalent to the open problem B2.

## 4. Kills and obstructions

- **Continuous reductions** (C1, C2): killed for HN → BR, APS → BR and HN → H2N.
- **Homogenising and then applying A5** is wrong in general: the system x+y−1, x+y−2 is infeasible but its homogenisation has the root (1:−1:0).
- **Amplification of Balaji–Shirmohammadi–Tavenas–Worrell** (adding x_j^{B+1}p_i) does not help projectively. Its top forms x_j^{B+1}p_{i,top} have the same zeros at infinity as p_top. It works for APS only because APS is about valuations, not exact zeros.
- **Constant gadgets with huge ratios** necessarily create coordinate roots (C5).

## 5. Prior art

Read (statement and proof unless noted):

- Grenet–Koiran–Portier, "On the complexity of the multivariate resultant" (arXiv 1210.1451): Prop. 1 (H2N ≤_m HN); Lemma 1 (H2N NP-hard, statement); the remarks that repeated squaring creates roots at infinity, "no solution to avoid these unwanted roots" known to them; improving the NP lower bound for resultants would carry over to HN. Also downloaded the MFCS version (arXiv 0912.2607).
- Balaji–Shirmohammadi–Tavenas–Worrell (arXiv 2610.00644, preprint), Theorem 15 (statement and proof). The reduction uses the sparse encoding (x_j^{B+1} with B = δ^n in binary), Jelonek's degree bound and a valuation argument. Nothing projective.
- Bürgisser–Cucker, "Counting complexity classes for numeric computations II" (arXiv cs/0312007): statement of Thm 2.6 (Dim⁰_C ≡_m HN⁰_C). No projective feasibility problem appears there.
- Bürgisser, "Intractability of Hilbert's Nullstellensatz implies algebraic hardness of permanent" (arXiv 2606.25121, preprint), §5 introduction: "it is unknown whether the projective version of the Hilbert Nullstellensatz problem is NP_C-complete" (BSS model). HN is reduced to resultants only through oracle gates plus trailing-coefficient gates.
- Andrews–Garg–Schost (arXiv 2602.17904, preprint), §1.3.4 and the statement of Prop. 4.4: affine to resultant via the generalised characteristic polynomial of Canny and Ierardi. This is randomised and needs trailing coefficients of resultants, so it is a counting reduction, not a many-one reduction to H2N.
- Isik, "Complexity classes and completeness in algebraic geometry" (arXiv 1609.02562), abstract: NP-completeness of the resultant is a long-standing open problem in BSS theory.

Repository search for "infinity", "affine" and "homogeni" found no claim of HN → BR. [GeometryForecasts/Border.md](../GeometryForecasts/Border.md) §4 states the same need to control the projective boundary.

Not read: the Blum–Cucker–Shub–Smale book and Koiran 1996, which are not on arXiv. No source claims HN ≤_m H2N.

## 6. Open questions, most promising first

1. **B2.** Is HN ≤_m H2N in the bit model, with degrees in unary? By C1 any reduction must use tests or bit-length information; by C5 it cannot use huge-ratio constant gadgets naively. A natural attempt is to realise the generalised-characteristic-polynomial limit set by a projective system with auxiliary variables.
2. **A direct HN → BR route** exploiting closure: border rank sees limit sets, as the generalised characteristic polynomial does, but by C1 the construction must depend discontinuously on the coefficients.
3. **H2N for sparse input with n ≥ 2** (exponential degrees) ≤ BR? This is open for the same reason as in GKP.
4. **Turing version of H1**: can HN be decided with polynomially many BR (or H2N) queries? Nothing in the literature read gives this.
