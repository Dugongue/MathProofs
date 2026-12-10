# The dual-pairing criterion for rank-two blocks: proofs

Status: informal, not independently audited. Universality uses DPRM and J. Robinson's identity only. Nothing external is used on the decidable side here (see the companion package RankTwoPencilsAndHeckeTwists).

## 0. Setting and notation

An *interface* is a finite family 𝒢 of integral bilinear forms G : ℤ^m × ℤ^n → ℤ. Instances have unknown rows u ∈ ℤ^m, unknown columns v ∈ ℤ^n, constant rows and columns, and one-term equations G(u, v) = κ (κ ∈ ℤ, one form per equation). Slices, links, gates, read-outs, realisability and the port number π are as in PortNumberOfBilinearInterfaces §1. K^L_G, K^R_G denote the left and right radicals of G.

A *row carrier* of a rank-two form λ is a realisable affine slice a + P of ℤ^m (over ℚ) with dim P = 2 and P ∩ K^L_λ = 0; a *column carrier* b + Q likewise. On a pair of carriers λ induces a nondegenerate form; in coordinates p_1, p_2 of P and q_1, q_2 of Q write λ(a + Σs_ip_i, b + Σt_jq_j) = λ(a,b) + (linear terms) + sᵀΛt, Λ ∈ GL_2(ℚ). When a, b can be chosen in the radicals of λ (as in every construction below) the linear terms vanish and λ(R, C) = R̄ᵀΛC̄ with R̄, C̄ ∈ ℚ² the carrier coordinates.

For functionals f on P and g on Q (row vectors in carrier coordinates) put

  λ*(f, g) := f Λ^{−T} gᵀ,

the pairing induced by λ on the duals (Λ^{−T} = (Λ^{−1})ᵀ). J = [[0, 1], [−1, 0]], so det(x, y) = xᵀJy and, for every 2×2 matrix M, M^{−T} = (det M)^{−1} J M J^{−1}.

## 1. The block identity

### Proposition 1.1 (block identity)
Let R_1, R_2 lie in a row carrier and C_1, C_2 in a column carrier of λ (with base points in the radicals), and suppose λ(R_i, C_j) = κδ_ij with κ ≠ 0. Write ℛ = [R̄_1 R̄_2], 𝒞 = [C̄_1 C̄_2] (columns) and δ = det ℛ. Then:
(a) ℛ and 𝒞 are invertible over ℚ and 𝒞 = κΛ^{−1}ℛ^{−T} = (κ/δ)Λ^{−1}JℛJ^{−1}.
(b) For every functional g on Q, g(C_1) = (κ/δ)g′(R_2) and g(C_2) = −(κ/δ)g′(R_1), where g′ is the functional g′(x) = gΛ^{−1}Jx on P.
(c) For all functionals f on P and g on Q,

  f(R_1)g(C_1) + f(R_2)g(C_2) = κ λ*(f, g).

(d) det[f; g′] = λ*(f, g). Hence the four numbers f(R_1), f(R_2), g(C_1), g(C_2) determine ℛ up to the scalar κ/δ iff λ*(f, g) ≠ 0; if λ*(f, g) = 0 then g′ is a multiple of f and g(C_1), g(C_2) are, up to the factor κ/δ, multiples of f(R_2), −f(R_1).

*Proof.* (a) ℛᵀΛ𝒞 = κI with κ ≠ 0 forces both factors to be invertible, and 𝒞 = κΛ^{−1}ℛ^{−T}; then use the adjugate identity. (b) g(C_j) = g𝒞e_j = (κ/δ) gΛ^{−1}Jℛ J^{−1}e_j, and J^{−1}e_1 = e_2, J^{−1}e_2 = −e_1. (c) Σ_j f(R_j)g(C_j) = fℛ𝒞ᵀgᵀ = κ fℛℛ^{−1}Λ^{−T}gᵀ = κλ*(f, g). (d) For row vectors p, q, det[p; q] = pJqᵀ. With q = gΛ^{−1}J: pJqᵀ = pJJᵀΛ^{−T}gᵀ = pΛ^{−T}gᵀ since JJᵀ = I. ∎

So a dual-basis block of λ is a *four-equation gate*: if f is readable on the row carrier and g on the column carrier, the readable values satisfy F_1G_1 + F_2G_2 = κλ*(f, g). When λ*(f, g) ≠ 0 the values F_1, G_1 are independent of each other (part (d)), and pinning F_2 turns the relation into a product F_1G_1 with linked output G_2. When λ*(f, g) = 0 the block only copies f-values into g-slots (part (b)).

### Proposition 1.2 (block read-outs never feed themselves)
If g is readable on a column carrier of λ, the block of Proposition 1.1 makes the row functional g′ readable (through four equations). This new readable functional never yields a nondegenerate block together with g: λ*(g′, g) = det[g′; g′] = 0.

*Proof.* Part (b) reads g′(R_2), g′(R_1); part (d) with f = g′. ∎

This is why a one-sided supply of readable functionals does not upgrade itself (Example 3.3).

## 2. Universality for monomial families

A form is *monomial* if G(u, v) = Σ_{e ∈ E_G} c_e u_{r(e)} v_{s(e)} with nonzero integers c_e, where e ↦ r(e) and e ↦ s(e) are injective (a weighted partial matching between row and column coordinates). Diagonal forms (r = s), alternating coordinate forms x_iy_j − x_jy_i, and every form in Smith normal form are monomial. A monomial form has rank |E_G|; it *sees* row coordinate i if i ∈ r(E_G).

### Theorem 2.1
Let 𝒢 be a family of monomial forms. Suppose there are λ, μ, ν ∈ 𝒢 with

  λ = c u_iv_j + c′ u_kv_l  (rank two, c, c′ ≠ 0),

μ of rank ≥ 2 seeing row coordinate k but not i, and ν of rank ≥ 2 seeing column coordinate l but not j (μ = ν allowed). Then 𝒢 has one fixed instance, with two right sides depending linearly on parameters e, n, solvable iff n ∈ W_e. Over every integral domain R, polynomial systems over R reduce to 𝒢-instances over R.

In the language of §1: f = e_k^* is affinely readable on the row carrier span(e_i, e_k) (by μ), g = e_l^* on the column carrier span(e_j, e_l) (by ν), and λ*(e_k^*, e_l^*) = 1/c′ ≠ 0 because u_kv_l is a term of λ.

*Proof.* **Pins.** A coordinate seen by some form can be pinned: for a row coordinate p seen by G through the term c_e u_pv_q, the equation G(u, e_q) = c_e·π pins u_p = π (constant column e_q). Likewise for columns. Coordinates seen by no form are irrelevant and ignored.

**Links (pin rule).** Write μ ∋ μ_k u_kv_m and choose a second term μ′ u_{k′}v_{m′} of μ (k′ ≠ k, k′ ≠ i, since μ misses i; m′ ≠ m). For a row R whose coordinate k is free and a column L whose coordinate m′ is free, pin R_{k′} = μ_k t, L_m = μ′ t (t a fixed positive integer), and pin to 0 all other coordinates of R and L seen by μ, except that coordinates of R seen by λ are left as they are (μ does not see i, and k is the free one). Then

  μ(R, L) = μ_kμ′t·(R_k + L_{m′}),

so prescribing μ_kμ′tσk′ forces L_{m′} = σk′ − R_k: an affine link of scale σ between the row-k slot of R and the column-m′ slot of L. A second μ-link from L_{m′} to the row-k slot of a fresh row R′ gives R′_k = R_k + (shift): copies and shifts by any multiple of σ inside the slot type "row coordinate k". In the same way ν gives links and copies for the slot type "column coordinate l" (with ν ∋ ν_l u_pv_l and a second term ν′u_{p′}v_{l′}, l′ ≠ l, l′ ≠ j). Write T for the row-k slots and S for the column-l slots; values in T carry scale σ_T, values in S scale σ_S. Choose σ_T = c and σ_S = 1 (any choice with c | c′σ_Tσ_S works).

**Gate I (T × S → S).** Fresh rows R_1, R_2 with coordinates i, k free (a_s at i, β_s at k) and all other λ-invisible coordinates pinned as needed for read-outs; fresh columns C_1, C_2 with coordinates j, l free (x_s at j, η_s at l). Impose

  λ(R_s, C_t) = κδ_st,  κ := c′σ_Tσ_S,  and pin β_2 = σ_T.

By Proposition 1.1(c) with Λ = diag(c, c′) and f = e_k^*, g = e_l^* (so λ*(f, g) = 1/c′), every solution satisfies β_1η_1 + β_2η_2 = σ_Tσ_S. If β_1 = σ_TB_1 and η_1 = σ_SH_1 with B_1, H_1 ∈ ℤ, then η_2 = σ_S(1 − B_1H_1). Conversely, for all integers B_1, H_1 put N = c′σ_Tσ_S/c ∈ ℤ, H_2 = 1 − B_1H_1 and

  x_1 = N, x_2 = −NB_1, a_1 = H_2, a_2 = −H_1, β_1 = σ_TB_1, β_2 = σ_T, η_t = σ_SH_t.

Check: c a_sx_t + c′β_sη_t = c′σ_Tσ_S·(stuff) with stuff = H_2 + B_1H_1 = 1, −B_1H_2 + B_1H_2 = 0, −H_1 + H_1 = 0, B_1H_1 + H_2 = 1 for (s, t) = (1,1), (1,2), (2,1), (2,2). The coordinates i, j, k, l are untouched by the read-out pins (μ misses i, so the pins of R_s used for μ-links are at coordinates ≠ i, k; ν misses j, so the pins of C_t used for ν-links are at coordinates ≠ j, l), and λ sees only i, k, j, l. So β_1 (slot T), η_1 and η_2 (slots S) are linked to the rest of the instance and

  η_2 = σ_S(1 − B_1H_1):

a product with three linked ports.

**Gate II (S × T → T)** is the mirror: same block, pin η_2 = σ_S instead of β_2; then β_2 = σ_T(1 − B_1H_1). Witnesses for given B_1, H_1 (now H_2 = 1, B_2 = 1 − B_1H_1): a_1 = N, a_2 = −NH_1, x_1 = B_2, x_2 = −B_1; the four values a_sx_t/N are B_2, −B_1, −H_1B_2, H_1B_1, which equal δ_st − B_sH_t.

**Transfers.** Gate I with H_1 pinned to −1 gives H_2 = 1 + B_1: a T-value becomes an S-value. Gate II with B_1 pinned to −1 gives B_2 = 1 + H_1. So every value can be moved to either slot type, and Gate I multiplies two values after one transfer.

**Forcing direction and integrality.** Every pin and right side is an integer. In any solution, a link c·(content_r + content_s) = c·σk′ (c ≠ 0) preserves "content ∈ σℤ"; every chain starts at a pin σ·(integer) or a gate output, and the gate outputs lie in σ_Sℤ (resp. σ_Tℤ) by the identity above, which holds over ℚ for every solution (Proposition 1.1 needs only κ ≠ 0). So every slot holds an integer value of its sort, and every gate enforces its relation.

**Compiling.** Exactly as SupportGraphDichotomyForDiagonalInterfaces Thm 2 Step 4: a fixed straight-line DPRM system with gates z = xy, z = x + 1, z = 1 and parameter pins z = e, z = n (FixedObjectUniversalityForDecisionProblems Lemma 1.1), addition replaced by Robinson's identity z = x + y ⟺ P(x+1, y, z+1) ∧ P(x+2, y, z+2), P(x, y, z): (xz + 1)(yz + 1) = z²(xy + 1) + 1, valid in every integral domain. Products z = xy come from Gate I and one link (z = −(1 − xy) + 1), successors from links, constants and the parameters from pins of home slots (right sides c′σ_T·e, c′σ_T·n). All gadget vectors are fresh. Over a domain R the same instance, with arbitrary pins, reduces POLY(R). ∎

### Corollary 2.2
(a) (TwoEdgePathIsUniversal, found first in a parallel analysis of this release.) A diagonal family is universal whenever its support graph has a vertex of degree ≥ 2: take λ on the edge {i, k}, μ = ν on an edge {k, l′} with l′ ≠ i, and l = k.
(b) The alternating triangle: unknown rows and columns in ℤ³ observed through the three coordinate forms ω_12, ω_13, ω_23 (ω_ab(x, y) = x_ay_b − x_by_a), one coordinate per equation, is universal. Take λ = ω_12 with the term u_1v_2, μ = ω_13 (sees u_1, not u_2), ν = ω_23 (sees v_2, not v_1). The same holds for one family of unknowns (use disjoint unknowns as rows and columns).
(c) Every interface with surjections φ : ℤ^m → ℤ^{m′}, ψ : ℤ^n → ℤ^{n′} through which a subfamily becomes a monomial family satisfying Theorem 2.1 is universal (lift as in PortNumberOfBilinearInterfaces Thm 2.1).

## 3. Degenerate blocks: what Theorem 2.1 does not reach

### Proposition 3.1 (readable functionals in monomial families of rank ≤ 2)
Let 𝒢 be a monomial family with all forms of rank ≤ 2, and λ = c u_iv_j + c′ u_kv_l. Then every functional that is affinely readable on a realisable row carrier of λ is, in λ's carrier coordinates (s, t) ↦ s e_i + t e_k + (rest), a multiple of e_i^* or of e_k^*; likewise on columns. Consequently λ admits a readable pair with λ*(f, g) ≠ 0 iff, for one of its two terms u_kv_l, the functional e_k^* is readable on some row carrier and e_l^* on some column carrier. For coordinate carriers (all coordinates other than i, k pinned) e_k^* is readable iff some form of rank 2 sees u_k and not u_i, which is the hypothesis of Theorem 2.1.

*Proof.* *Shape of realisable carriers.* Let a + P be a realisable row carrier, P ∩ K^L_λ = 0. Then P = {s e_i + t e_k + Σ_{p ∉ {i,k}} φ_p(s, t) e_p} for linear φ_p. Each single-form functional involves at most two coordinates (rank ≤ 2, monomial). A two-coordinate functional vanishing on P is of the form x_p − αx_q with φ_p = αφ_q, or x_p − αx_i with φ_p = αs, or x_p − αx_k with φ_p = αt (one supported on {i, k} cannot vanish on P). Realisability says P^⊥ is spanned by such functionals. Group the extra coordinates into classes linked by functionals x_p − αx_q; P^⊥ has dimension equal to the number of extra coordinates, so every class must contain a coordinate tied by a functional to x_i or x_k, or else consist of coordinates with φ_p = 0 (pinned). Hence every φ_p is a multiple of s or a multiple of t. Call the coordinates with φ_p ∈ ℚ^×s (together with i) the s-class, and those with φ_p ∈ ℚ^×t (together with k) the t-class.

*Readers.* By Lemma 1.1 of PortNumberOfBilinearInterfaces, a form μ of rank 2 reads on P exactly when P ∩ K^L_μ is a line, and then reads the functional vanishing on that line. K^L_μ is the set of vectors vanishing at the coordinates seen by μ. If μ sees coordinates in both classes, P ∩ K^L_μ = 0 and μ reads nothing. If μ sees only s-class coordinates, P ∩ K^L_μ = {s = 0} and μ reads s = e_i^*. If μ sees only t-class coordinates, μ reads e_k^*. Rank-one forms read nothing. Same for columns.

*Nondegeneracy.* Λ = [[c, 0], [0, c′]] in the bases (e_i, e_k), (e_j, e_l), so λ*(e_i^*, e_j^*) = 1/c, λ*(e_k^*, e_l^*) = 1/c′ and λ*(e_i^*, e_l^*) = λ*(e_k^*, e_j^*) = 0. ∎

**Remark.** On a non-coordinate carrier a form can read e_k^* without seeing u_k (it sees a t-class coordinate tied to k). The construction of Theorem 2.1 goes through verbatim on such carriers (the block vectors carry their tied coordinates along, λ does not see them), so the exact universality criterion for monomial families of rank ≤ 2 is: some term u_kv_l of a rank-two form with e_k^* readable on a row carrier and e_l^* readable on a column carrier. We have written out the integral bookkeeping only for coordinate carriers.

### Example 3.2 (the alternating two-edge path)
Rows and columns in ℤ³, forms ω_12, ω_23. The term u_1v_2 of ω_12 fails at u_1 (only ω_12 sees it); the term u_2v_1 fails at v_1. π = 2 (one readable carrier coordinate per side). Blocks give only copies: with f = g = e_2^*, λ*(f, g) = e_2J^{−T}e_2ᵀ = 0 and Proposition 1.1(b) gives g(C_1) = f(R_2)/δ, g(C_2) = −f(R_1)/δ. So separate observations of the Plücker coordinates 12 and 23 are *not* shown universal. This interface is open.

### Example 3.3 (one-sided readability)
Rows in ℤ², columns in ℤ³, λ = u_1v_1 + u_2v_2, μ = u_1v_3 + u_2v_2. Rows are trapped (both forms see both row coordinates). Columns have one readable coordinate (v_2) on the carriers of either form. The λ-block makes the row functional g′ = e_1^* readable, but λ*(g′, g) = 0 (Proposition 1.2). Open.

## 4. The corrected invariant

**Definition.** The *block port* of an interface is 3 if some form has rank ≥ 3, or some single-equation gate has three linked ports (π = 3), or some rank-two form λ admits carriers with affinely readable functionals f, g such that λ*(f, g) ≠ 0. Otherwise it is ≤ 2.

**Proved.** Block port 3 ⇒ universal, for monomial families and their minors (Theorem 2.1, Corollary 2.2, RankLawForIntegralBilinearForms Thm 2.1, SupportGraphDichotomy Thm 2). For diagonal families block port 3 ⟺ some support has size ≥ 3 or the support graph is not a matching.

**Conjecture (corrected necessity).** Block port ≤ 2 and no twist (companion package RankTwoPencilsAndHeckeTwists) ⇒ decidable. Proved: single forms of rank ≤ 2, diagonal sign-proportional matchings (SupportGraph Thm 3), and one-sided-twisted pencils with arbitrary rank-one forms (companion package). Open: the alternating two-edge path (Example 3.2), one-sided readability (Example 3.3), twisted pencils.

**Why only these two kinds of gate.** A product gate with three linked ports is a pp-definition of a set {(x, y, w) : w = φ(x, y)} with φ bilinear and nondegenerate in readable slots. In a one-term interface each equation contributes one bilinear relation. One equation alone gives the single-equation gate (π). Two equations sharing a carrier with only one free readable direction give at most a divisibility (the reused trapped coordinate is a common quotient of a *fixed* line of right sides, so its content divides a constant; SupportGraphDichotomy §4(a)). This is a heuristic, not a theorem. A unimodular block eliminates *all* trapped coordinates at once because the dual basis is unique, and leaves exactly the bilinear relation of Proposition 1.1(c). We do not have a proof that every pp-defined product gate in a rank-two family factors through one of these two shapes; that statement would be the necessity theorem.

## 5. Corrections

- PortNumberOfBilinearInterfaces §5 (port law): false as stated; the 2-edge path has π = 2 and is universal (TwoEdgePathIsUniversal). π must be replaced by the block port.
- TwoEdgePathIsUniversal "Open (2)" and the companion analysis that propose bare two-sided readability as the invariant: not sufficient. Readability on both sides with λ*(f, g) = 0 (Example 3.2) gives only copies. The nondegeneracy condition λ*(f, g) ≠ 0 is needed.
- SupportGraphDichotomy §4(a): the divisibility heuristic is correct for one carrier against one-parameter partners, wrong once two carriers meet in a unimodular block.
