# Exponent equations in virtually special groups, and rank-two completion over imaginary quadratic rings: proofs

Status: informal, not independently audited. Proved modulo: Lohrey–Zetzsche, arXiv 1509.05957, Theorem 14 (opened; exponent equations over graph groups, repeated variables allowed, have effectively semilinear solution sets) and Lemma 19 (opened; rewriting into a finite-index subgroup); Wise's theorem that fundamental groups of cusped finite-volume hyperbolic 3-manifolds are virtually compact special, and Haglund–Wise (compact special groups embed in right-angled Artin groups), both cited by name, not opened; Selberg's lemma (standard).

## 0. Conventions

A *graph group* (right-angled Artin group) is A(Γ). A finitely generated group H is *virtually special* if it has a finite-index subgroup that embeds in a graph group (the definition used by Lohrey–Zetzsche, §9).

An *exponent equation* over a finitely generated group H is

  v_0 u_1^{x_1} v_1 u_2^{x_2} v_2 ⋯ u_n^{x_n} v_n = 1,

with u_i, v_i ∈ H given as words in the generators and x_1, …, x_n variables ranging over ℕ, **not necessarily distinct** (Lohrey–Zetzsche §3). A *system* is a finite set of exponent equations that may share variables. Integer-valued exponents are covered by writing u^x = u^{x⁺}(u^{−1})^{x⁻}, with the same pair (x⁺, x⁻) at every occurrence of x. A subset of ℕ^k is *semilinear* if it is a finite union of sets a + ℕb_1 + ⋯ + ℕb_l; semilinear sets are exactly the Presburger-definable sets, and Boolean operations and affine images are effective on them (Ginsburg–Spanier).

## 1. The finite-extension transfer with repeated variables

### 1.0 The gap
Lohrey–Zetzsche, Theorem 17, states: if H is a finite extension of G and solvability of knapsack *(resp. compressed exponent equations)* is in NP for G, then also for H. Compressed exponent equations allow repeated variables. The proof given there reduces "exponential expressions where each variable occurs only once" and says explicitly that the reduction "preserves the property that each variable occurs only once". It rewrites each **occurrence** x_i as x_i = m + k_i y_i + r_i, where k_i, r_i depend on the coset guessed at that occurrence. If x_i and x_j are the same variable, the new variables are tied by m + k_iy_i + r_i = m + k_jy_j + r_j, which the produced equation over G does not express. So the written proof does not cover repeated variables, and Theorem 18 (virtually special groups) inherits the gap for repeated variables. The repair below is elementary.

### Lemma 1.1 (coset action is a permutation)
Let G ≤ H have index m and let C be a set of right coset representatives with 1 ∈ C. For u ∈ H let f_u : C → C send c to the representative of Gcu. Then f_u is a permutation of C, and f_u^K = id for K = m!. For d ∈ C and every y ∈ ℕ, d u^{Ky} d^{−1} = (d u^K d^{−1})^y with d u^K d^{−1} ∈ G.

*Proof.* Right multiplication by u permutes the right cosets of G, and f_u is that permutation transported to C. Its order divides m!. Then G d u^K = G f_u^K(d) = G d, so d u^K d^{−1} ∈ G. ∎

(Lohrey–Zetzsche treat f_i as a function and use eventual periodicity f_i^{m+k_i} = f_i^m with an occurrence-dependent period. Pure periodicity with the common period m! is what makes repetition harmless.)

### Theorem 1.2 (transfer, repeated variables allowed)
Let H be finitely generated and G ≤ H of finite index m.
(a) If every finite system of exponent equations over G has an effectively semilinear solution set, then so does every finite system over H.
(b) If solvability of compressed exponent equations (repeated variables allowed) over G is in NP, then so it is over H.

*Proof.* Put K = m!. Take one equation E: v_0 u_1^{x_1} v_1 ⋯ u_n^{x_n} v_n = 1 over H. For a solution, let d_0 be the representative of Gv_0, c_i that of G v_0u_1^{x_1}⋯u_i^{x_i}, and d_i that of G v_0u_1^{x_1}⋯u_i^{x_i}v_i. Then

  f_{u_i}^{x_i}(d_{i−1}) = c_i,  G c_i v_i = G d_i,  d_n = 1 (the product is 1 ∈ G),   (1)

and the product telescopes:

  v_0u_1^{x_1}⋯u_n^{x_n}v_n = (v_0d_0^{−1}) ∏_{i=1}^n (d_{i−1}u_i^{x_i}c_i^{−1})(c_iv_id_i^{−1}),   (2)

with every factor in G.

*Guesses.* For every **variable** x guess r_x ∈ {0, …, K−1} and put x = Ky_x + r_x with a new variable y_x ∈ ℕ; for every occurrence guess d_{i−1}, c_i, d_i ∈ C. Keep the guess if (1) holds with x_i replaced by r_{x_i} (that is, f_{u_i}^{r_{x_i}}(d_{i−1}) = c_i; by Lemma 1.1, f_u^{x} = f_u^{r_x}), if Gv_0 = Gd_0, Gc_iv_i = Gd_i, and d_n = 1. All of this is a finite check, since H, G, C are fixed and the coset of a word is computable.

*Rewriting.* By Lemma 1.1, for x = Ky + r,

  d u^x c^{−1} = (d u^K d^{−1})^y · (d u^r c^{−1}),

and both factors lie in G (the second because f_u^r(d) = c). Substituting into (2) gives an exponent equation E_γ over G in the variables y_x, in which **the same y_x appears at every occurrence of x**. The constants (v_0d_0^{−1}, d_{i−1}u_i^Kd_{i−1}^{−1}, d_{i−1}u_i^{r}c_i^{−1}, c_iv_id_i^{−1}) are rewritten as words over the generators of G by Lemma 19 of Lohrey–Zetzsche (for fixed H, G, C this is a fixed rewriting process; in the compressed setting it is polynomial time, and u^K costs O(log K) = O(1) extra SLP productions).

*Correctness.* A solution x of E determines a guess γ (the cosets and r_x = x mod K) that passes the checks, and y_x = (x − r_x)/K solves E_γ by (2). Conversely a solution y of E_γ for a passing guess gives x = Ky + r with E true, since (2) holds as an identity in H.

For a system, guess r_x once per variable and the cosets per occurrence in every equation; the variables y_x are shared across the equations. So the solution set of a system S over H is

  Sol_H(S) = ⋃_γ { (Ky_x + r_x)_x : y ∈ Sol_G(S_γ) },

a finite union of affine images of solution sets over G. This proves (a). For (b), the guess has constant size per occurrence, the rewritten instance has polynomial size, and the NP procedure for G is run on it. ∎

### Theorem 1.3 (virtually special groups)
Let H be a finitely generated virtually special group.
(a) Every finite system of exponent equations over H (repeated variables allowed) has an effectively semilinear solution set. Hence solvability of such systems, even with additional Presburger constraints on the exponents, is decidable.
(b) Solvability of one compressed exponent equation over H is in NP. (This is Lohrey–Zetzsche Theorem 18, now with a proof covering repeated variables.)

*Proof.* Let G ≤ H have finite index with an embedding ι : G → A(Γ); fix words for ι of the generators of G. An exponent equation over G is, via ι, an exponent equation over A(Γ) with the same solutions (ι is injective). Occurrences with u_i = 1 are deleted (that variable is then unconstrained by the occurrence). By Lohrey–Zetzsche Theorem 14 (repeated variables allowed) the solution set over A(Γ) is semilinear, and a semilinear representation is produced effectively (their §8, first displayed claim, and the construction in the proof of Theorem 14 via their Lemma 12). Intersections over the equations of a system are effective. Theorem 1.2(a) transfers to H. Presburger constraints are intersected with the semilinear set, and emptiness of a semilinear set is decidable. Part (b): Lohrey–Zetzsche Theorem 15 gives NP for G ≤ A(Γ) (an equation over G is one over the fixed graph group A(Γ)), and Theorem 1.2(b) transfers it. ∎

## 2. Rank-two determinant systems over imaginary quadratic rings

Throughout, K is an imaginary quadratic field and O = O_K its ring of integers, of any class number. O^× is finite (|O^×| ∈ {2, 4, 6}), and the additive group of O is ℤ².

**Problem.** A *determinant system* over O has unknown vectors x_1, …, x_n ∈ O², given constant vectors g_1, …, g_m ∈ O², and equations det(x_i, x_j) = c and det(x_i, g_k) = c with c ∈ O.

The cross systems u_i · w_j = c_ij (rows and columns in O², pairing u_1w_1 + u_2w_2) are the special case with two families, after the bijection w ↦ w′ = (−w_2, w_1), since u · w = det(u, w′). Rank-≤2 completion of a partial matrix with entries in O and a prescribed 2 × 2 identity block is exactly the cross system: the anchor normalisation of RankTwoCompletionAndTheUnitsOfTheRing §1 is valid over every commutative ring, and factors through the anchor are integral.

For a vector v ∈ O² ∖ 0 let 𝔠(v) = Ov_1 + Ov_2, its *content ideal*.

### Lemma 2.1 (lines and kernels)
For v ≠ 0 with 𝔠(v) = 𝔞: (i) Kv ∩ O² = 𝔞^{−1}v; (ii) det(v, ·) : O² → O has image 𝔞 and kernel 𝔞^{−1}v.

*Proof.* (i) λv ∈ O² iff λv_1, λv_2 ∈ O iff λ𝔞 ⊆ O iff λ ∈ 𝔞^{−1}. (ii) det(v, (y_1, y_2)) = v_1y_2 − v_2y_1 runs over Ov_1 + Ov_2 = 𝔞. The kernel is O² ∩ Kv, which is (i). ∎

### Lemma 2.2 (orbits are content classes)
SL_2(O) acts transitively on {v ∈ O² : 𝔠(v) = 𝔞} for every nonzero ideal 𝔞.

*Proof.* Let 𝔠(v) = 𝔠(w) = 𝔞. By Lemma 2.1 there are exact sequences 0 → 𝔞^{−1}v → O² → 𝔞 → 0 (the last map det(v, ·)) and likewise for w. Since 𝔞 is projective they split: O² = 𝔞^{−1}v ⊕ N_v, with det(v, ·) : N_v → 𝔞 an isomorphism, and similarly O² = 𝔞^{−1}w ⊕ N_w. Define g : O² → O² by g(λv) = λw for λ ∈ 𝔞^{−1}, and on N_v by g(n) = the unique n′ ∈ N_w with det(w, n′) = det(v, n). Then g is an O-module automorphism and g(v) = w. For x = λv + n and y = μv + n′ (λ, μ ∈ 𝔞^{−1}, n, n′ ∈ N_v),

  det(x, y) = λ det(v, n′) − μ det(v, n) + det(n, n′) = λ det(v, n′) − μ det(v, n),

because N_v has rank one (N_v ⊗ K is a line, on which det vanishes). The same computation for gx, gy gives λ det(w, gn′) − μ det(w, gn), which is equal by construction. So g preserves det, det g = 1, and g ∈ SL_2(O). ∎

### Lemma 2.3 (stabilisers)
For v with 𝔠(v) = 𝔞, the stabiliser of v in SL_2(O) is

  P_v = { p_t : x ↦ x + t·det(v, x)·v  |  t ∈ 𝔞^{−2} } ≅ (𝔞^{−2}, +) ≅ ℤ².

*Proof.* If g ∈ SL_2(K) fixes v, then in a basis (v, z) of K², g = (1 s; 0 1) (determinant one), so g(x) = x + φ(x)v with φ linear and φ(v) = 0, i.e. φ = t·det(v, ·) for some t ∈ K. Conversely p_t has determinant one (p_t − 1 is nilpotent) and p_tp_{t′} = p_{t+t′}. p_t preserves O² iff t·det(v, x)·v ∈ O² for all x ∈ O², iff t𝔞 ⊆ 𝔞^{−1} (Lemma 2.1), iff t ∈ 𝔞^{−2}. ∎

So P_v is generated by p_τ, p_{τ′} for a ℤ-basis τ, τ′ of 𝔞^{−2}, and every element of P_v is p_τ^a p_{τ′}^b with a, b ∈ ℤ.

### Lemma 2.4 (transfer sets are finite unions of double cosets)
Let v, w ∈ O² ∖ 0 with 𝔠(v) = 𝔞, 𝔠(w) = 𝔟, and c ∈ O. The set

  S(v, w, c) = { g ∈ SL_2(O) : det(v, gw) = c }

is a finite union of double cosets P_v g_k P_w, and representatives g_k are computable from (v, w, c).

*Proof.* P_v × P_w acts on S by (p, q)·g = pgq^{−1}: det(v, pgq^{−1}w) = det(p^{−1}v, gw) = det(v, gw). The map g ↦ gw identifies S/P_w with Y = {y ∈ O² : 𝔠(y) = 𝔟, det(v, y) = c} (surjective by Lemma 2.2, fibres gP_w), compatibly with the action of P_v, which on Y is y ↦ p_t(y) = y + tc·v. So P_v∖S/P_w ≅ P_v∖Y.

*c ≠ 0.* By Lemma 2.1, {y ∈ O² : det(v, y) = c} is empty or a coset y_0 + 𝔞^{−1}v. P_v translates by c𝔞^{−2}v. Since c ∈ 𝔞 (Lemma 2.1(ii)), c𝔞^{−2} ⊆ 𝔞^{−1}, and both are lattices of rank two in K, so the index is finite. Contents are SL_2(O)-invariant, so Y is a union of some of these finitely many orbits. Representatives: enumerate y_0 + (representatives of 𝔞^{−1}/c𝔞^{−2})v, keep those with 𝔠(y) = 𝔟 (ideal equality is decidable), and for each find g with gw = y by search (it exists by Lemma 2.2).

*c = 0.* Then y = λv with λ ∈ 𝔞^{−1} and 𝔠(y) = λ𝔞 = 𝔟, i.e. λ generates the fractional ideal 𝔟𝔞^{−1}. If that ideal is not principal, S = ∅. Otherwise λ ∈ λ_0O^×, a finite set, each y fixed by P_v. ∎

### Lemma 2.5 (contents)
(i) det(x, y) ∈ 𝔠(x)𝔠(y). Hence if x occurs in an equation with right side c ≠ 0, then 𝔠(x) ⊇ (c), one of finitely many ideals. (ii) Fix ideals 𝔞_1, …, 𝔞_h representing the class group. If x occurs only in equations with right side 0, then x may be replaced by a vector of content in {𝔞_1, …, 𝔞_h} without affecting any equation.

*Proof.* (i) is bilinearity. (ii) If 𝔠(x) = 𝔞 with 𝔞_k = λ𝔞, then λx ∈ O² (its coordinates lie in λ𝔞 = 𝔞_k ⊆ O), 𝔠(λx) = 𝔞_k, and every equation det(x, ·) = 0 still holds. ∎

### Theorem 2.6
For every imaginary quadratic field K, determinant systems over O_K are decidable. In particular rank-≤2 completion of partial matrices over O_K with a prescribed 2 × 2 identity block (equivalently, one-term rank-two systems u_i · w_j = c_ij over O_K²) is decidable.

*Proof.* *Guesses.* Guess the set of unknowns equal to 0; reject if one meets an equation with c ≠ 0, and delete the equations meeting it. For each remaining unknown guess its content ideal: among the divisors of (c) for each c ≠ 0 at it (it must be one ideal dividing all of them), or among 𝔞_1, …, 𝔞_h if it occurs only in zero equations (Lemma 2.5). Fix computable representative vectors v_𝔞 with 𝔠(v_𝔞) = 𝔞 (e.g. v_𝔞 = (α, β) for two generators of 𝔞). For each constant g_k compute A_k ∈ SL_2(O) with g_k = A_kv_{𝔠(g_k)} (search; exists by Lemma 2.2).

*Group form.* By Lemma 2.2 each unknown is x_i = A_iv_{𝔞_i} with A_i ∈ SL_2(O), determined up to right multiplication by P_i := P_{v_{𝔞_i}}; for a constant, A ∈ A_kP_{v_{𝔠(g_k)}}. Since det(Av, A′w) = det(v, A^{−1}A′w), an equation det(x_i, x_j) = c becomes A_i^{−1}A_j ∈ S(v_{𝔞_i}, v_{𝔞_j}, c), and similarly with constants. By Lemma 2.4 each such set is ⋃_k P_ig_kP_j; guess k for each equation. Then every constraint reads

  A_i^{−1}A_j = p_i^{a}p_i′^{b} g_k q_j^{a′}q_j′^{b′}  (a, b, a′, b′ ∈ ℤ fresh),

with p_i, p_i′ and q_j, q_j′ the generators of P_i and P_j from Lemma 2.3; a constant vertex reads A = A_k q^{a}q′^{b}.

*Exponent system.* In each connected component of the equation graph, choose a spanning tree and a root. If the component contains no constant, the simultaneous substitution A ↦ hA (h ∈ SL_2(O)) preserves all constraints, so put A_root = 1; otherwise take a constant vertex as root, with A_root = A_kq^aq′^b. Tree edges express every A_i as a product of the exponent expressions along the tree path. Every non-tree equation and every further constant vertex becomes one exponent equation over SL_2(O) in which the exponent variables of tree edges recur. Split integer exponents into pairs of natural ones. This is a finite system of exponent equations over SL_2(O), with repeated variables, solvable iff the guessed branch has a solution.

*Virtual specialness.* By Selberg's lemma SL_2(O) has a torsion-free subgroup Γ′ of finite index; Γ′ ∩ {±1} = 1, so Γ′ maps isomorphically onto a torsion-free finite-index subgroup of the Bianchi group PSL_2(O), a non-cocompact lattice in PSL_2(ℂ). So Γ′ is the fundamental group of a cusped finite-volume hyperbolic 3-manifold, virtually compact special by Wise's theorem, and a finite-index subgroup embeds in a graph group (Haglund–Wise). So SL_2(O) is finitely generated and virtually special.

By Theorem 1.3(a) each branch is decidable; there are finitely many branches. ∎

**Remarks.** (1) For O = ℤ the same proof, with SL_2(ℤ) virtually free, is an alternative to the Diekert–Elder route of Theorem A. (2) No complexity bound is claimed; NP would follow from Theorem 1.3(b) and the free-product combination of the units package if the double coset representatives can be guessed and verified in polynomial time, which we have not checked for class number > 1. (3) The proof uses finiteness of O^× twice: for c = 0 in Lemma 2.4, and through virtual specialness, which fails when O^× is infinite (then SL_2(O_S) has finite abelianisation on every finite-index subgroup by Margulis's normal subgroup theorem, cited by name, while nontrivial finitely generated subgroups of graph groups have infinite abelianisation; RankTwoCompletionAndTheUnitsOfTheRing, Remark 5.4). Among rings of integers of number fields, O^× is finite exactly for ℤ and the imaginary quadratic rings (Dirichlet). So Theorem 2.6 and Theorem A together cover every number ring for which this method can work.

## 3. Heisenberg groups over imaginary quadratic rings and the Plücker conjecture

### Corollary 3.1
For every imaginary quadratic O = O_K, commutator-value systems ([U, V] = c and [U, g] = c, with c central constants) in the Heisenberg group H_3(O) are decidable; in particular so is the single equation [X, Y] = g.

*Proof.* By Proposition 6 of OneCommutatorSystemsInClassTwoGroups (round 1), H_3(O)/Z = O², γ_2 = Z = O, and [x, y] is determined by det(x̄, ȳ); so CV(H_3(O)) is computably equivalent to determinant systems over O, with the constants g contributing constant vectors ḡ. Apply Theorem 2.6. (A central constant c ∉ γ_2 makes the equation unsolvable; here γ_2 = Z.) ∎

### Proposition 3.2 (H_3(O_K) is not coordinate)
Regard G = H_3(O_K) as a finitely generated torsion-free class-two group: G/Z(G) ≅ ℤ⁴, γ_2(G) = Z(G) ≅ ℤ². Let 𝒦 = ker(Λ²(G/Z) ⊗ ℚ → γ_2 ⊗ ℚ). There is no basis of (G/Z) ⊗ ℚ in which 𝒦 is spanned by basis bivectors.

*Proof.* Put V = K² as a 4-dimensional ℚ-space and β = det : V × V → K. The alternating ℚ-forms on V vanishing on 𝒦 are exactly λ ∘ β with λ ∈ Hom_ℚ(K, ℚ), i.e. φ_μ(x, y) = Tr_{K/ℚ}(μ det(x, y)), μ ∈ K. For μ ≠ 0, φ_μ is nondegenerate: if φ_μ(x, ·) = 0 with x ≠ 0, then since det(x, ·) : V → K is onto, Tr(μK) = 0, so μ = 0. Hence every nonzero form in 𝒦^⊥ has rank 4. If 𝒦 were spanned by the basis bivectors e_i ∧ e_j, (ij) ∈ S, then 𝒦^⊥ would be spanned by the Plücker coordinates π_ij, (ij) ∉ S, a nonempty set (γ_2 ≠ 0), and π_ij has rank 2. Contradiction. ∎

### Corollary 3.3 (the Plücker conjecture fails)
The Plücker conjecture of SharpThresholdLawIndex (§7.3: CV-systems in a finitely generated torsion-free class-two group are decidable iff the commutator relations are coordinate in some basis, and have a fixed universal system otherwise) is false: H_3(O_K), K imaginary quadratic, is not coordinate (Proposition 3.2) and has decidable CV-systems (Corollary 3.1).

What goes wrong is instructive. Its commutator relations include two- and three-term combinations of Plücker coordinates (with O = ℤ + ℤθ, θ² = sθ + n, the bivectors e_1 ∧ θe_2 − θe_1 ∧ e_2 and θe_1 ∧ θe_2 − s·e_1 ∧ θe_2 − n·e_1 ∧ e_2 lie in 𝒦). But these combinations are O-linear: the commutator map is O-bilinear of O-rank two, so the multi-term relations are absorbed by the ring of scalars and never act as a second term. Every scalar shadow φ_μ has rank 4, exactly like the universal group H_5(ℤ). So neither "symplectic rank of a scalar functional ≥ 4" nor "multi-term Plücker relations" detects universality. The rank has to be computed over the ring of scalars of the commutator map (in the sense of Myasnikov; Garreta–Miasnikov–Ovchinnikov, arXiv 1805.02573, Definitions 3.1–3.2, opened). This is the scalar-ring form of the law in ProductReadoutLawAndTheDecidableSide.
