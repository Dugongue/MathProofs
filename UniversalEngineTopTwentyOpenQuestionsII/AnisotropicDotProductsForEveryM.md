# Anisotropic dot products of m plane vectors cost C(m,2)+m for every m ≥ 5

## Headline

Q17 is settled for every m. Take a field of characteristic ≠ 2 in which −1 is not a square (ℚ, ℝ, F_3, F_7, …). For m ≥ 5, computing the C(m,2) pairwise dot products of m plane vectors takes exactly **C(m,2) + m** multiplications and divisions. Together with the known values 2, 5, 9 for m = 2, 3, 4, this answers Open question 4 of UniversalEngineTopFiftyCrossings/MinorsOfTwoRowMatrices.md in full. K_5 is the first graph whose anisotropic cost exceeds |E| + |V| − c(G).

The proof is a new algebraic step on top of the known Galois lower bound. In an optimal algorithm, the base locus of the products restricted to an isotropic subspace is a set of exactly 2^{m−1} reduced points on coordinate lines. Counting these points against the coordinate planes, which hold at most 4 points each, is impossible once m ≥ 5.

## Results

| Q | What was obtained | Status |
|---|---|---|
| Q17 | For m ≥ 5 the anisotropic cost of K_m is exactly C(m,2) + m, so the value is C(m,2)+m−1 for m ≤ 4 and C(m,2)+m for m ≥ 5. Corollary: the anisotropic cost of a graph is not always \|E\|+\|V\|−c(G) (K_5). Side result: every 9-product algorithm for K_4 has a reduced base locus of 8 points with no vertex points | PROVED |
| Q18 | The recoding method cannot prove rigidity of (a, b, [a,b]). No finite complete code over these directions maps injectively onto a set that freely generates a free semigroup (in particular, onto a free basis), and no complete code maps into an amenable subgroup. Rigidity itself is not decided | PARTIAL (negative result about a method); rigidity OPEN |
| Q16 | Separators with three components: the end space is either a product K² ⊗ M or has dimension ≥ 5 (Lemma Q16-B). But inequality (★) of the source then gives only \|E\|+\|V\|−2 for the windmill of three triangles, and it already does so at a two-component separator of K_{2,3} plus an edge. So the slice method needs a new ingredient, not just more cases | PARTIAL; Conjecture A with divisions OPEN |
| Q20 | Nothing beyond the sources | OPEN |

Notation follows the repository note UniversalEngineTopTwentyOpenQuestions/AnisotropicDotProductsKernelsAndDivisionEdgeDeterminants.md (cited as [ADK]). It also uses UniversalEngineTopFiftyCrossingsII/EdgeDeterminantsBilinearRank.md ([EDB]), UniversalEngineTopFiftyCrossings/MinorsOfTwoRowMatrices.md ([MTR]) and UniversalEngineTopFiftyCrossings/ForwardRulesAmenableDirections.md ([FRA]).

---

## Q17. Anisotropic K_m for m ≥ 5

### Setting

Let F be a field with char F ≠ 2 in which −1 is not a square. Let K be an algebraic closure, i ∈ K with i² = −1, and σ ∈ Aut(K/F) with σ(i) = −i. For z_a = (x_a, y_a), 1 ≤ a ≤ m, put q_ab = x_a x_b + y_a y_b and Y = span_K{q_ab : a < b}.

**Input 1 (reduction to products; [EDB] Theorem 3, "Reduction to products over F").** Every straight-line program over F that computes all q_ab with N nonscalar multiplications and divisions gives N products P_j = L_j M_j of F-linear forms in (x, y) whose K-span W contains Y. This covers programs with divisions over infinite F and division-free programs. For a finite F = F_q (then q ≡ 3 mod 4) with divisions, one passes to F_{q^d} with d odd, where −1 is still a non-square. Division-free programs over a commutative ring reduce modulo a maximal ideal whose residue field is of this kind; for ℤ, use F_3.

**Input 2 ([EDB] Theorem 3, lower bound).** Let Ω = {z_a = t_a(1, i) for all a} ⊂ K^{2m}. Then dim W|_Ω ≥ m − 1. Since Y vanishes on Ω, N ≥ dim W ≥ C(m,2) + dim W|_Ω ≥ C(m,2) + m − 1.

**Input 3 ([EDB] Theorem 4(a)).** N = C(m,2) + m products always suffice, over every commutative ring.

### Theorem Q17-B. PROVED.

For every m ≥ 5 and every F as above, every program over F computing the C(m,2) dot products uses at least C(m,2) + m multiplications and divisions. With Input 3 the exact cost is C(m,2) + m, for programs with divisions and for division-free programs. Over ℤ the division-free optimum is also C(m,2) + m.

Combined with [EDB] Theorem 4(d) (m = 2, 3) and [ADK] Theorem Q17-A (m = 4), the cost over such F is

  2, 5, 9 for m = 2, 3, 4 (that is, C(m,2) + m − 1), and C(m,2) + m for every m ≥ 5.

By Inputs 1 and 2 it suffices to rule out N = C(m,2) + m − 1. Assume it, so that equality holds in Input 2. In particular

  dim W|_Ω = m − 1.  (1)

### Coordinates

Put u_a = x_a + i y_a and v_a = x_a − i y_a. Then x_a = (u_a + v_a)/2 and y_a = (u_a − v_a)/(2i), so

  q_ab = (u_a v_b + u_b v_a)/2.  (2)

An F-linear form L = a·x + b·y (a, b ∈ F^m) becomes L = α·u + σ(α)·v with α = (a − ib)/2 ∈ F(i)^m. Here σ acts on coefficients, and σ²α = α. In these coordinates Ω = {u = 0}, with coordinate v = 2t. The automorphism σ, applied to points coordinatewise in (x, y), sends the point (u, v) to (σ(v), σ(u)).

Write P_j = L_j M_j with L_j = α_j·u + ᾱ_j·v and M_j = β_j·u + β̄_j·v, where ᾱ := σ(α). Expanding,

  P_j = (α_j·u)(β_j·u) + u^T B_j v + C_j(v),  B_j = α_j β̄_j^T + β_j ᾱ_j^T,  C_j(v) = (ᾱ_j·v)(β̄_j·v).  (3)

The restriction P_j|_Ω is the quadratic form C_j in v. So U := W|_Ω = span_K{C_j} is a space of quadratic forms on K^m of dimension m − 1, by (1). For w ∈ W write w = A_w(u) + u^T B_w v + C_w(v) in the same way; w ↦ B_w is linear. For y = q_ab, (2) gives B_y = (E_ab + E_ba)/2.

Let Z ⊂ P^{m−1}(K) be the common zero set of U. For a quadratic form C and p ∈ K^m, write ∇C(p) ∈ K^m for its gradient. For C = (ᾱ·v)(β̄·v) this is (β̄·p)ᾱ + (ᾱ·p)β̄. By Euler's identity, ∇C(p)·p = 2C(p).

### Step 1: points of Z have support at most 2, and Z is finite

Let p ∈ Z and put p̂ = (u = 0, v = p) ∈ Ω. Each C_j(p) = P_j(p̂) = 0, so a factor of P_j vanishes at p̂. That factor is F-rational, so it also vanishes at σ(p̂) = (u = σ(p), v = 0). Hence the polar form of every P_j vanishes at (p̂, σ(p̂)), and so does the polar form of every element of W ⊇ Y. For q_ab, by (2), the polar form at these two points is (σ(p_a)p_b + σ(p_b)p_a)/4. So

  p_a σ(p_b) + p_b σ(p_a) = 0 for all a ≠ b.  (∗)

This is relation (∗) of [EDB] Theorem 3, applied to a single point. Suppose three coordinates p_a, p_b, p_c are nonzero, and let g(x) = σ(x)/x. Then (∗) gives g(p_b) = −g(p_a), g(p_c) = −g(p_a) and g(p_c) = −g(p_b). So g(p_a) = −g(p_a), hence g(p_a) = 0 and σ(p_a) = 0, which is impossible. So every point of Z lies on a coordinate line ℓ_ab = P(span(e_a, e_b)), possibly at a vertex e_a.

Z is finite. If not, it contains infinitely many points of one of the finitely many coordinate lines ℓ_ab. Being Zariski closed, it then contains all of ℓ_ab, in particular e_a + e_b. But (∗) at e_a + e_b reads 2 = 0. ∎

### Step 2: every point of Z is a transversal (reduced) point

**Lemma Q17-C.** For every p ∈ Z, the gradients {∇C(p) : C ∈ U} span the whole hyperplane p^⊥ = {w ∈ K^m : w·p = 0}.

*Proof.* Put G_p = span{∇C(p) : C ∈ U} = span_j{∇C_j(p)}. By Euler's identity, G_p ⊆ p^⊥, which has dimension m − 1.

Fix j. Suppose first that ᾱ_j·p = 0. Then α_j·σ(p) = σ(ᾱ_j·p) = 0, and β_j·σ(p) = σ(β̄_j·p). By (3),

  B_j^T σ(p) = (α_j·σ(p)) β̄_j + (β_j·σ(p)) ᾱ_j = σ(s_j) ᾱ_j,  ∇C_j(p) = s_j ᾱ_j,  where s_j = β̄_j·p.

If β̄_j·p = 0 instead, the same holds with the roles of the two factors exchanged. In every case B_j^T σ(p) is a scalar multiple of ∇C_j(p); both vanish if s_j = 0. So B_w^T σ(p) ∈ G_p for every w ∈ W = span{P_j}, by linearity of w ↦ B_w.

Apply this to w = q_ab ∈ Y ⊆ W. Then B_w^T σ(p) = (σ(p_b) e_a + σ(p_a) e_b)/2. So G_p contains the space Y_σ(p) spanned by these vectors over all a < b. Its dimension is m − 1:
- If p = e_a (up to scalar), the vectors σ(p_a)e_b for b ≠ a span all vectors with a-th coordinate 0.
- If p has support {a, b}, then σ(p_a), σ(p_b) ≠ 0. For c ∉ {a, b}, the pairs ac and bc give e_c, so all e_c with c ∉ {a,b} lie in the span. The pair ab gives σ(p_b)e_a + σ(p_a)e_b, and no pair gives anything else in span(e_a, e_b). So the dimension is (m − 2) + 1.

Hence dim G_p ≥ m − 1, and G_p = p^⊥. ∎

In particular, choose a basis Q_1, …, Q_{m−1} of U. At each p ∈ Z the gradients ∇Q_k(p) span p^⊥, which is the cotangent space of P^{m−1} at p. So the m − 1 quadrics meet transversally at every common point.

### Step 3: Bézout, and counting against coordinate planes

**(a) |Z| = 2^{m−1}.** The m − 1 quadrics Q_k in P^{m−1} have the finite common zero set Z (Step 1), and they meet transversally at each point of Z (Step 2). By Bézout's theorem, the number of intersection points counted with multiplicity is 2^{m−1}, and transversality makes every multiplicity 1. So Z has exactly 2^{m−1} points.

In algebraic terms: the ideal I = (Q_1, …, Q_{m−1}) of K[v_1, …, v_m] has height m − 1, so its generators form a regular sequence (Matsumura, *Commutative Ring Theory*, Thm 17.4). Then K[v]/I has Hilbert polynomial 2^{m−1}, which equals the sum of the local lengths of Proj(K[v]/I). Each local length is 1 by the Jacobian criterion and Lemma Q17-C.

**(b) A coordinate plane contains at most 4 points of Z.** Let S = {a, b, c} and Π_S = P(span(e_a, e_b, e_c)). The restrictions of U to Π_S form a linear system of conics whose base locus Z ∩ Π_S is finite. So the system has no fixed component. Pick any nonzero member C_1. Each of its at most two components is not fixed, so the members containing it form a proper subspace. A member C_2 outside these finitely many proper subspaces shares no component with C_1. By Bézout, |Z ∩ Π_S| ≤ |C_1 ∩ C_2| ≤ 4.

**(c) Counting.** Let n_v be the number of vertices e_a in Z and n_ℓ the number of other points. By Step 1 these lie on coordinate lines, and n_v + n_ℓ = 2^{m−1}. A non-vertex point with support {a, b} lies in exactly m − 2 coordinate planes Π_{abc}, and a vertex lies in C(m−1, 2) ≥ m − 2 of them. Summing (b) over the C(m,3) coordinate planes,

  (m−2)·2^{m−1} ≤ (m−2) n_ℓ + C(m−1,2) n_v = Σ_S |Z ∩ Π_S| ≤ 4·C(m,3) = (2/3) m(m−1)(m−2).

So 2^{m−1} ≤ (2/3) m(m−1). For m = 5 this reads 16 ≤ 40/3, which is false. If 2^{m−1} > (2/3)m(m−1) for some m ≥ 3, then 2^m > (4/3)m(m−1) ≥ (2/3)(m+1)m, because 2(m−1) ≥ m+1. So the inequality fails for every m ≥ 5. This contradicts N = C(m,2) + m − 1, and proves Theorem Q17-B. ∎

### Consequences

**Corollary Q17-D (the case m = 4, structure of every optimal algorithm). PROVED.** For m = 4 the argument gives equality: 8 ≤ 8. So every 9-product algorithm for the anisotropic K_4 has the following properties:
- its restricted net U has exactly 8 reduced base points;
- none of them is a vertex e_a, because a vertex would make the count strict;
- every coordinate plane contains exactly 4 of them.

The explicit formula of [ADK] Theorem Q17-A has base points e_a ± i e_b, a ∈ {1,2}, b ∈ {3,4}, as required. [ADK] enumerated over F_3 only reduced base loci and left the non-reduced ones unsearched. Lemma Q17-C shows that non-reduced loci never occur, so that enumeration (three nets, one for each bipartition {12|34}, {13|24}, {14|23}) already covers every 9-product algorithm over F_3. This last statement rests on the correctness of that program.

**Corollary Q17-E (anisotropic general graphs). PROVED.** [EDB] Open question 3 asked whether the anisotropic cost of every graph is |E| + |V| − c(G), and whether a non-bipartite component costs one more once it contains K_4. The first is false: K_5 costs |E| + |V| = 15 > 14. For the second, K_4 does not cost more ([ADK]), and K_m does for every m ≥ 5. For a general graph G, the exact value is still open.

**Why the proof needs all pairs.** Step 1 uses (∗) for all pairs a ≠ b, and Lemma Q17-C uses that Y_σ(p) has dimension m − 1; both come from having every edge of K_m. For a graph G the analogue of Y_σ(p) is spanned only by the edges at the support of p, so the same proof bounds only graphs that are dense near every support.

---

## Q18. Rigidity of (a, b, [a,b]) in F₂: the recoding method cannot work

**Setting.** As in [FRA] §1: S = (a, b, c) with c = [a,b] = a⁻¹b⁻¹ab in F₂ = ⟨a, b⟩ ⊆ Γ. A solution satisfies Z_g = F(Z_{ag}, Z_{bg}, Z_{cg}).

**Recoding by a barrier.** Let 𝒯 be a finite rooted tree in which every internal node u (a word over the alphabet {a, b, c}) has exactly the three children au, bu, cu. Let C be its set of leaves, a finite *complete code*: every sufficiently long word has exactly one suffix in C. Unfolding the rule along 𝒯 gives a fixed map Φ with Z_g = Φ((Z_{φ(t)g})_{t∈C}), where φ maps words to F₂. So Z solves a rule with the directions φ(C), repeated entries allowed. If φ(C) were a rigid direction set, then S would be rigid. This is the converse direction to [ADK] Lemma Q18-A, which recodes S *into* positive words of a rigid T. [ADK] Proposition Q18-B rules that direction out. This direction is not covered by Q18-B: it never needs a, b ∈ ⟨φ(C)⟩. The known rigid direction sets are free bases ([FRA] A(c)) and sets generating an amenable group with e ∉ T⁺ ([FRA] A(b)).

**Proposition Q18-C. PROVED.** Let C be any finite complete code over {a, b, c}.
(i) If φ is injective on C, then φ(C) does not freely generate a free subsemigroup of F₂. In particular it is not a free basis of a free subgroup.
(ii) φ(C) does not lie in any amenable subgroup of F₂.
So barrier recoding never reduces the rigidity of (a, b, [a,b]) to [FRA] Theorem A, except possibly through a code C on which φ is not injective and whose distinct images form a free basis.

*Proof.* (i) **A collision of equal length.** b·a·c = b a a⁻¹ b⁻¹ a b = ab. Hence abbac = ab·(bac) = abab and bacab = (bac)·ab = abab. So the distinct words u = abbac and v = bacab of length 5 are equal in F₂. Cut a word of length n = 5k + r into k blocks of length 5 and a tail of r letters. Replacing every block equal to v by u does not change the product. So the number of distinct elements of F₂ represented by words of length n is at most 242^k·3^r ≤ 9·(242^{1/5})^n, and 242^{1/5} < 3.

**Counting factorizations.** Let D be the depth of 𝒯 and c_n the number of words of length n that factor completely into codewords. Factorization is unique, because C is suffix-free and is peeled off from the right. Read a uniformly random infinite word from the right and cut it into codewords. The cut points form a renewal sequence with gaps at most D, and P(n is a cut point) = c_n 3^{−n}. There are at least ⌊N/D⌋ cut points up to N, so Σ_{n≤N} c_n 3^{−n} ≥ N/D − 1. Hence c_n ≥ 3^n/(2D) for infinitely many n.

If φ is injective on C and φ(C) freely generates a free subsemigroup, then distinct codeword sequences give distinct elements. So for those n there are at least 3^n/(2D) distinct elements represented by words of length n, which contradicts 9·(242^{1/5})^n for large n.

(ii) The amenable subgroups of F₂ are cyclic. The word c^D has a suffix c^j ∈ C (j ≥ 1), and a^D has a suffix a^i ∈ C (i ≥ 1). If both lie in ⟨g⟩, map to the abelianization ℤ², where c ↦ 0 and a ↦ (1,0). From c^j = g^r with r ≠ 0 (c^j ≠ e) we get g ↦ 0, so a^i ↦ 0, which is false. ∎

**What remains (OPEN).** Whether (a, b, [a,b]) is rigid. Proposition Q18-C shows that the free semigroup generated by S collapses (the positive cone has exponential growth rate < 3), while every positive relation-free recoding would need growth rate 3. Neither the Følner entropy argument of [FRA] A(b) nor the free-basis counting applies. A proof would have to handle a non-amenable, non-free positive cone directly.

---

## Q16. Conjecture A with divisions: separators with three components

**Setting.** We use [ADK] Tools 1–3 (slices K_0(ℓ) of dimension ≥ n − k, end spaces F_σ, and inequality (★) N ≥ R(π(Y_G)) + dim(Y_G ∩ ker π)) and the notation there.

**Lemma Q16-B (end spaces at a separator with c components). PROVED.** Suppose a separator T with column-type components C_1, …, C_c and a single σ* satisfy K_0(ℓ) ⊆ F_{σ*} for infinitely many generic lines ℓ, with dim K_0(ℓ) = d ≥ 2. Identify ⊕_C λ_C ⊗ K² with K² ⊗ K^c, so that w ↦ (z_T = 0, z_a = λ_{C(a),a} w_{C(a)}). Then K_0(ℓ) = ℓ ⊗ M_ℓ for subspaces M_ℓ ⊆ K^c of dimension d. Let F* be the span of these K_0(ℓ); every product vanishes on it. Then F* ⊇ K² ⊗ M if all M_ℓ equal one M. For c = 3, d = 2, if the M_ℓ are not all equal, then dim F* ≥ 5.

*Proof.* By Tool 2, K_0(ℓ) ⊆ F_{σ*} ∩ Ω_ℓ ⊆ ℓ ⊗ K^c, so K_0(ℓ) = ℓ ⊗ M_ℓ. If M_1 ≠ M_2, then ℓ_1⊗M_1 + ℓ_2⊗M_2 has dimension 4. Take a third line ℓ_3 = K(αv_1 + βv_2) with αβ ≠ 0. An element v_3 ⊗ m lies in that sum iff m ∈ M_1 ∩ M_2, a space of dimension ≤ 1. So adding ℓ_3⊗M_3 raises the dimension to at least 5. ∎

For c = 2 this is the source's F* = K² ⊗ K² (the M_ℓ are all of K²). For c = 3 the smallest case is the product K² ⊗ M, with M = ker(μ_1, μ_2, μ_3). It plays the role of [ADK]'s F* with the extra form v = Σ μ_C w_C in A*.

**The method stops one short, even before three components arise. PROVED (computations).**

*(a) The windmill* (three triangles 0p_jq_j sharing the vertex 0; |E| = 9, |V| = 7, Conjecture A predicts 15). Assume N ≤ 14, so k ≤ 5 and dim K_0 ≥ 2. Take T = {0}, with three components {p_j, q_j}, and the product case of Lemma Q16-B, μ_1 ≠ 0. On F*, z_{q_j} = κ_j z_{p_j}. Put u_j = z_{q_j} − κ_j z_{p_j} and v = Σ μ_j z_{p_j}, let A* be the coordinates of z_0, u_1, u_2, u_3, v, and let B* be the coordinates of z_{p_2}, z_{p_3}. Write D_{0j} = det(z_0, z_{p_j}) and E_j = det(u_j, z_{p_j}).

The projections of the nine edge determinants are:
- p_{0p_j} ↦ D_{0j} for j = 2, 3, and p_{0p_1} ↦ −(μ_2/μ_1)D_{02} − (μ_3/μ_1)D_{03};
- p_{0q_j} ↦ κ_j times the projection of p_{0p_j};
- p_{p_jq_j} ↦ −E_j for j = 2, 3, and p_{p_1q_1} ↦ μ_1^{−1} det(u_1, μ_2 z_{p_2} + μ_3 z_{p_3}).

So dim π(Y) = 5 and dim(Y ∩ ker π) = 4. The tensor π(Y) has rank exactly 10: the substitution lemma gives at least 2 + 2 + 2 + 4, and the obvious decomposition gives at most 10 (four terms for D_{02}, D_{03}, two for each of the three other outputs). So (★) gives only N ≥ 14 and no contradiction.

*(b) K_{2,3} plus the edge s_1s_2* (|E| = 7, |V| = 5, Conjecture A predicts 11; named as a next target in [ADK]). Already the two-component separator T = {s_1, s_2, t_1} gives F* = {z_{s_1} = z_{s_2} = z_{t_1} = 0}. Here π(Y) is the 2×2 by 2×2 matrix product on {s_1,s_2} × {t_2,t_3}, of rank 7, and Y ∩ ker π = span{p_{s_1s_2}, p_{s_1t_1}, p_{s_2t_1}}. So (★) gives N ≥ 10 and no contradiction. The three-component separator {s_1, s_2} gives the same count, N ≥ 10.

These computations use the natural choice of the complement B*. Other complements B* ≡ (z_{p_2}, z_{p_3}) mod A* change π, and were not analysed. So "(★) cannot work" is shown only for this choice.

**Status.** PARTIAL: Lemma Q16-B, plus the precise point where the method stops. Conjecture A in the division model for all graphs: OPEN. The missing ingredient is a bound on dim(W ∩ (A*,A*)-forms) better than dim(Y ∩ ker π). In both examples that space contains the edge determinants of a triangle, (s_1, s_2, t_1) or (0, ·, ·), whose own cost is 5, not 3.

---

## Q20. Larsson–Wästlund Q3

**Statement.** Is there a finite M ⊂ ℤ³, or M ⊂ ℤ² with a crossing pair, whose invariant subtraction game has an uncomputable outcome function? (U. Larsson, J. Wästlund, "From heaps of matches to the limits of computability", Electron. J. Combin. 20(3) (2013) P41, arXiv 1202.0664.)

**Status: OPEN.** Nothing beyond the repository note UniversalEngineTopFiftyCrossingsII/ThreeHeapGamesExptimeHard.md and [ADK]. Its obstacle stands: equality tests on the position use two complementary bounded heaps, which leaves one heap as a counter. The live part is then a one-counter game, and these are decidable.

---

## What is new relative to the sources

- Q17-B: new. The exact anisotropic cost C(m,2) + m for every m ≥ 5. This answers [MTR] Open question 4 completely and [EDB] Open question 2 for all m ≥ 5.
- Q17-C (transversality of the restricted net at every base point): new. It is the step that makes Bézout counting possible.
- Q17-D: new. Every optimal K_4 algorithm has 8 reduced base points and none at a vertex. It also shows that the earlier F_3 search over reduced loci was exhaustive.
- Q17-E: new. K_5 refutes |E| + |V| − c(G) for anisotropic dot products of general graphs ([EDB] Open question 3).
- Q18-C: new. The positive cone of (a, b, [a,b]) has a length-5 collision, so barrier recoding never reaches a free basis injectively, and never reaches an amenable group. This complements [ADK] Proposition Q18-B.
- Q16-B and the two computations: new. They show where the slice method stops, including at a two-component separator.
- Q20: nothing new.

## Sanity checks

`k4_baselocus.cpp` (C++, `g++ -O2 -std=c++17`, under one second). It restricts the nine products of the K_4 formula of [ADK] to Ω over F_9 and checks the m = 4 equality case of the proof. Output: dim U = 3; the base locus in P³(F_9) has 8 points, all of support 2; the gradient rank at each point is 3 (reduced, as Lemma Q17-C requires); and each coordinate plane contains exactly 4 points (equality in Step 3(b)–(c)). This only checks a hand-proved statement; no proof above depends on it.

## Questions that remain open

1. Anisotropic dot products on a general graph G: what is the exact cost between |E| + |V| − b(G) ([EDB]) and |E| + |V|? For example, K_5 minus an edge, or K_4 plus a pendant vertex.
2. Is the forward-rule tuple (a, b, [a,b]) in F₂ rigid? Does some complete code over it map non-injectively onto a free basis?
3. Conjecture A in the division model for every graph. First test cases: the windmill of three triangles (15?) and K_{2,3} plus an edge (11?). In both, the slice method stops at |E| + |V| − 2.
4. Larsson–Wästlund Q3 for three heaps, and for two heaps with a crossing pair.

Authored by AI; not verified by humans.
