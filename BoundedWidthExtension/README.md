# Extension problems on sources of bounded width

> **Status.** Informal written proofs, self-checked, for review. The literature search was short.

## 0. Setting and results

Y is a fixed finite simply connected simplicial complex, d ≥ 3 is fixed, and W = P_{d-1}Y is the Postnikov stage with homotopy groups π_i(Y), i < d. An input is a finite pair (X, A), dim X ≤ d, with a simplicial map f: A → Y. Since Y → W is an isomorphism on π_i for i < d and π_d(W) = 0, the pair (W, Y) is d-connected, so **f extends to X → Y iff it extends to X → W**. Four cases:

- (0) W contractible.
- (F) W has finite homotopy groups, not all zero. Sub-cases (FH): W is an H-space; (FN): it is not.
- (QH) some π_i(Y), i < d, is infinite, and W is rationally an H-space (d < N(Y)).
- (N) W is not rationally an H-space (d ≥ N(Y)).

**Strips.** X is presented by a word. Reading the word maintains a "bag", a complex with at most w simplices (all faces counted). A letter introduces a simplex whose proper faces are in the bag, optionally marked with the simplex of Y to which it must go, or forgets a vertex together with the simplices containing it. X is the union of everything introduced. For fixed w the alphabet Σ_w is finite. This is a path decomposition supplied in order. EXT_w ⊆ Σ_w* is the set of solvable words, among well-formed ones.

**Theorem 1 (bounded width).** For every w at least a constant w₀(Y, d):

| case | EXT_w |
|---|---|
| (0) | every word is solvable |
| (F), H-space or not | NC¹-complete; hence not in AC⁰[p] for any prime p |
| (QH) | in P; coprimality of binary integers reduces to it |
| (N) | c.e.-complete |

Upper bounds hold for every w, and P in (QH) also holds for bounded tree-width. So on sources of bounded width, *decidable and polynomial-time are the same*, and the NP-complete cases of the unbounded problem (finite or rational H-space, not integral H-space) disappear. Example: EXT(S⁵, 10) is NP-complete in general (the Whitehead square in π₉(S⁵) has order 2) and is in P on each bounded width.

**Theorem 2 (memory; unconditional).** Let M(w) be log₂ of the number of states of the least deterministic automaton for EXT_w.

- (0): constant for checking solvability of well-formed words.
- (FH): M(w) = Θ(w²).
- (FN): M(w) = 2^{Θ(w)}.
- (QH), (N): M(w) = ∞ for w ≥ w₀: EXT_w is not regular.

Thus EXT_w is regular for all w iff π_i(Y) is finite for all i < d, and then H-space or not is decided by polynomial or exponential memory. The lower bounds hold for randomized bounded-error one-pass algorithms. Moreover any randomized p-pass algorithm needs Ω(2^{cw}/p) bits in case (FN), on words of length 2^{O(w)}, and Ω(n/(p log n)) bits at *constant* width in cases (QH) and (N), on words of length n. In case (FN) with w = O(log n) this is n^{Ω(1)}/p bits, against O(log² n) bits in one pass in case (FH).

**Theorem 3 (no width bound, the finite H-space case exactly).** Let W be an H-space with finite homotopy groups, and m > 1 the product of the primes dividing some |π_i(Y)|, i < d. Then EXT(Y, d) is coMod_mL-complete under NC¹ reductions. Case (FN) is NP-complete. So for finite homotopy the problem is trivial, coMod_mL-complete, or NP-complete. (Earlier work in this repository had "in P" for the middle case.)

**Remark.** At constant width the H-space condition is invisible to circuit classes: permuting five tubes S^k × I already gives NC¹-hardness, whatever the target. The separation by the H-space condition appears in the dependence on the width (Theorem 2).

## 1. Two kinds of gadget

**1.1 Linear gadgets (any Y).** Let 2 ≤ k < d. Attach (k+1)-cells to a wedge of spheres S^k, some marked by fixed classes in π_k(Y). A map of the spheres is a tuple x in π_k(Y), and a cell attached along Σ a_i S_i extends iff Σ a_i x_i = 0. So EXT(Y, d) contains linear systems over the group π_k(Y), with constants from any fixed finite list. One equation with boundedly many bounded coefficients is a fixed finite gadget. A cylinder S^k × I copies a value.

**1.2 Boolean gadgets (case FN).** Let V be the disjoint union of one sphere S^j for each 2 ≤ j < d. Maps V → W up to homotopy form the finite set P = ∏_j π_j(W) (W is simply connected, so base points do not matter). For a finite complex G of dimension ≤ d containing m disjoint copies of V, some further spheres of dimension < d carrying prescribed classes, let R_G ⊆ P^m be the set of restrictions of maps G → W respecting the prescription. Let 𝔸 be the relational structure on P with all the R_G. It contains all singletons, so its polymorphisms are idempotent.

**Lemma 1.** If W has finite homotopy groups and 𝔸 has a Taylor polymorphism, then W is an H-space.

*Proof.* By Barto–Kozik, 𝔸 has a cyclic polymorphism t of some prime arity r: t(x₁,…,x_r) = t(x₂,…,x_r,x₁). W^r has finite homotopy groups, so a model with finite skeleta. Let K be its d-skeleton, and for every ξ ∈ P^r = ∏_j π_j(W^r) take a copy V_ξ of V with the map V_ξ → K representing ξ. Let G be the mapping cylinder of ⊔V_ξ → K; its dimension is ≤ d because spheres in V have dimension < d. Then R_G = {(α_*ξ)_ξ : α: K → W}. The r projections of W^r show that (ξ_i)_ξ ∈ R_G for i = 1,…,r. As t preserves R_G, there is α: K → W with α_*(ξ) = t(ξ) for all ξ. Since π_i(W) = 0 for i ≥ d, α extends to T: W^r → W, and T_* = t. An induced map on π_j(W)^r is additive: t(ξ) = Σ s_i(ξ_i), with s_i the map induced by T on the i-th axis. Cyclicity gives s₁ = … = s_r = s and idempotence gives r s = id. So the axis maps σ₁, σ₂: W → W of T are isomorphisms on homotopy groups, hence homotopy equivalences, and μ(x, y) = T(σ₁⁻¹x, σ₂⁻¹y, *, …, *) is the identity on both axes up to homotopy. ∎

**Lemma 2.** In case (FN) there are disjoint nonempty P₀, P₁ ⊆ P such that for every m and ρ ⊆ {0,1}^m the relation ρ̂ = ⋃_{a∈ρ} P_{a₁} × … × P_{a_m} equals R_G for some G of dimension ≤ d.

*Proof.* By Lemma 1 the idempotent algebra (P; Pol 𝔸) is not Taylor. So it has a subalgebra B with a congruence whose quotient has two elements and only projections as operations (Bulatov–Jeavons–Krokhin); let P₀, P₁ be the classes. Each ρ̂ is then invariant under Pol 𝔸, so it is primitive positive definable from finitely many R_G, as P is finite. Conjunction is gluing along copies of V, an existential variable is a copy of V left free, and equality is V × I. By homotopy extension, the glued complex has the required restriction set. ∎

So in case (FN) a Boolean variable is one copy of V, a fixed complex, and each clause with at most three literals is a fixed gadget. A Boolean circuit or formula with clauses processed in an order of pathwidth w becomes a strip of width O(w). In particular Lemma 2 reproves NP-hardness of (FN).

## 2. Finite homotopy: automata

Use an ordered simplicial model: W a minimal Kan complex, with finitely many simplices in each dimension. Order the vertices of A by their images in Y (Y ordered), then all remaining ties and vertices by time of introduction; then A → Y → W is simplicial for ordered complexes. Extensions are assignments of simplices of W to simplices of X compatible with faces. The state after reading a word is the set R ⊆ W^{bag} of those assignments of the bag that extend to everything already read, together with the bag. Introducing a simplex and forgetting a vertex act on R by intersection, cylinder and projection. Since a bag has at most C^w assignments, the automaton has at most 2^{2^{O(w)}} states. For fixed w the transitions are Boolean matrices of constant size, so the answer is an iterated product of these: **EXT_w ∈ NC¹**.

**Case (FH).** A simply connected H-space W (CW type) has an up-to-homotopy division, (x/y)·y ≃ x, because (x, y) ↦ (xy, y) is an equivalence; t(x,y,z) = (x/y)z satisfies t(x,x,z) ≃ z and t(x,y,y) ≃ x. The two homotopies restrict to the diagonal x=y=z as two paths from t(x,x,x) to x. They differ by a loop h_x at x; append h_z to the first homotopy on {(x,x,z)}. Now they agree on the diagonal, up to homotopy rel ends, so they glue, and homotopy extension makes t strict: a simplicial map t: W³ → W with t(x,x,z) = z and t(x,y,y) = x. All sets R above are closed under t applied coordinatewise (marks are fixed since t(x,x,x) = x). Let C bound the number of simplices of W of each dimension ≤ d. *A nonempty R ⊆ D^w closed under t, |D| = C, is generated under t by at most 2wC² + 1 elements*: for each i ≤ w and a, b for which R contains two elements agreeing in coordinates < i with i-th coordinates a and b, choose such a pair; add one element if needed. To generate u ∈ R, start from any chosen v; if v agrees with u before i, and (p, p') is the pair chosen for (i, v_i, u_i), then t(v, p, p') agrees with u up to i. So the number of possible R is 2^{O(w²)}, and bags add a factor 2^{O(w²)} at most. Hence M(w) = O(w²). (This is the standard few-subpowers argument.)

*Lower bound w².* Take k with π_k(Y) ≠ 0 and 0 ≠ g ∈ π_k(Y). With s = Θ(w) spheres x_i and s spheres y_j, and a 0/1 matrix M, force y_j = Σ_i M_{ij}x_i, adding one term at a time (width O(s)). Then, for a query (i, j), mark x_i by g, the other x's by 0, and y_j by g. Solvable iff M_{ij} = 1. This is the INDEX problem on s² bits, whose one-way bounded-error communication is Ω(s²).

**Case (FN), lower bound.** For F ⊆ {0,1}^s, Alice writes on s Boolean variables (Lemma 2) the conjunction over a ∉ F of "x ≠ a", each tested by a chain of 3-clauses, width O(s), length O(s2^s). Bob writes the same for a set G on the same variables, which stay in the bag. Solvable iff F ∩ G ≠ ∅. Randomized communication of set disjointness on 2^s points is Ω(2^s); a p-pass algorithm with memory μ gives a protocol with O(pμ) bits. So μ = Ω(2^s/p). In particular M(w) = 2^{Ω(w)}.

**NC¹-hardness in (F).** Let 0 ≠ g ∈ π_k(Y), k < d. Given permutations σ₁,…,σ_n of five points, whose product by Barrington's theorem is the identity or a fixed σ with σ(1) ≠ 1 (an AC⁰, indeed projection, reduction from any NC¹ problem): take five tubes S^k × I in each of n layers, joining sphere l of one layer to sphere σ_i(l) of the next. Mark the first layer by (g,0,0,0,0) and the first sphere of the last layer by g. Solvable iff the product fixes 1. The width is constant. Not in AC⁰[p]: NC¹ contains MOD_q for primes q ≠ p (Razborov–Smolensky). This proves the (F) rows of Theorems 1 and 2. The same reduction applies in (QH). ∎

## 3. Infinite homotopy

**Lower bounds, any Y with π_k(Y) infinite, k < d.** Write π_k(Y) = Z·g ⊕ U. For a binary integer a and an unknown x, the chain z ← 2z + (bit)x starting from z = 0 gives z = ax with O(1) live spheres (1.1). So with z = ax and z' = by and the equation z + z' = g, the strip is solvable iff ax + by = 1 in Z (the U-part can be 0), iff **gcd(a, b) = 1**. Let Alice hold a = ∏_{i∈J} p_i and Bob b = ∏_{i∈J'} p_i over the first r primes: coprime iff J ∩ J' = ∅. The word has n = O(r log r) letters and disjointness costs Ω(r) bits, so a p-pass randomized algorithm needs Ω(n/(p log n)) bits; in particular EXT_w is not regular. This covers (QH) and (N).

**Case (N).** By ManinTop20/ManinNewProofs.md §2 (which uses Manin, arXiv 2007.10632, §8), there is a fixed pair (X₀, A₀), dim X₀ = N(Y), and a family f_t: A₀ → Y, varying only by tγ on one sphere S^k ⊂ A₀, k < N(Y), with c.e.-complete extension. Unmark that sphere and force its class to be f_0|S^k + tγ by a doubling chain of constant width that starts from a sphere marked γ (1.1). The result has constant width, dimension N(Y) ≤ d, and length O(log t). ∎

**Case (QH): polynomial time.**

**Lemma 3 (arithmetic pull-back).** If W is rationally an H-space, there are N ≥ 1, ranks r_n, a space W' with finite homotopy groups and a map W' → E_N := ∏_{n<d} K((Z/N)^{r_n}, n) such that W ≃ E ×^h_{E_N} W', where E = ∏_{n<d} K(Z^{r_n}, n).

*Proof.* W_Q is a product of Eilenberg–MacLane spaces, so after multiplying by integers there are integral classes giving W → E that is a rational equivalence. The fibre F has finite homotopy groups; it is connected since π₁(E) = 0. Take the Moore–Postnikov tower W_(i) of W → E, i.e. W_(0) = E and W_(i) → W_(i−1) has fibre K(π_i(F), i). All W_(i) are simply connected (π₂(E) → π₁(F) is onto, because π₁(W) = 0), so each W_(i) is the fibre of a class κ_i ∈ H^{i+1}(W_(i−1); π_iF) with untwisted finite coefficients. There are finitely many stages. Suppose W_(i−1) = E ×^h_{E_N} W'_{N}, W'_N with finite homotopy. For a multiple N' of N put W'_{N'} = E_{N'} ×^h_{E_N} W'_N. Then W_(i−1) = E ×^h_{E_{N'}} W'_{N'}, with finite homotopy again, and the fibre Φ_{N'} of W_(i−1) → W'_{N'} is the fibre of E → E_{N'}, a product of K(Z^{r_n}, n), n ≥ 2; so W'_{N'} is simply connected.

Claim: colim_{N'} H^m(W'_{N'}; π) → H^m(W_(i−1); π) is an isomorphism for finite π. By the Serre spectral sequences it is enough that colim_{N'} H^q(Φ_{N'}; π) = 0 for q > 0. The transition maps are multiplication by integers on E's homotopy. For π of exponent a power of ℓ (enough), consider multiplication by ℓ on E, with mapping telescope ∏K(Z[1/ℓ]^{r_n}, n), whose reduced mod-ℓ, hence π-, cohomology vanishes. So the inverse limit of the finite group H^q(E; π) under the endomorphism [ℓ]^* is zero (it is a quotient of the cohomology of the telescope by Milnor's sequence), whence [ℓ]^* is nilpotent on H^q(E; π). Thus a composite of enough transition maps is zero, and the colimit is zero.

By the claim κ_i is pulled back from a class on some W'_{N'}; its fibre W'' there has finite homotopy and W_(i) = E ×^h_{E_{N'}} W''. Induct. ∎

Use the simplicial models in which a map X → K(Z^r, n) is a cocycle. Reduction E → E_N is a Kan fibration (a surjection of simplicial abelian groups), so the strict pull-back E ×_{E_N} W', with W' a minimal Kan complex, is a Kan model of W. Choose Y → E ×_{E_N} W' simplicial. So an extension of f over X is the same as

- integers z_v, v ranging over the finite set Var of (simplex of dimension n, coordinate ≤ r_n), satisfying a **linear system Mz = b** (cocycle conditions, and the values prescribed on A), each equation inside one simplex; and
- a simplicial assignment X → W', i.e. y in a finite domain per simplex with **local constraints**, each inside one simplex, some of which read z only **modulo N**.

**Lemma 4.** For fixed N and w, such systems with a tree decomposition of width w are solvable in polynomial time.

*Proof.* Compute an integer solution z⁰ of Mz = b and a basis of L = ker M (Hermite form); reject if there is none. Let K̄ ⊆ (Z/N)^Var be the image of L. The system is solvable iff some x̄ ∈ z⁰ + K̄ satisfies the local constraints with some y.

Fix an edge e of the decomposition tree. It splits Var into V⁻ ∪ V⁺ with V⁻ ∩ V⁺ = S, |S| = O(1), each equation having all its variables in V⁻ or all in V⁺. Let L₋, L₊ ⊆ L be the vectors zero on V⁺, respectively on V⁻, and K̄₋, K̄₊ ⊆ K̄ the words zero on V⁺, respectively V⁻. If z ∈ L is zero on S then its restriction to either side extended by zero is in L, so z ∈ L₋ + L₊. Hence L/(L₋+L₊) embeds in Z^S and is generated by |S| elements. Its quotient Q_e := K̄/(K̄₋ + K̄₊) is killed by N, so **|Q_e| ≤ N^{|S|} = O(1)**. Call the class of a word of K̄ in Q_e its state at e.

*Gluing.* If c, c' ∈ K̄ have equal state at e, write c − c' = k₋ + k₊. Then c'' = c − k₋ = c' + k₊ ∈ K̄ agrees with c on V⁺ and with c' on V⁻. If e' is an edge on the + side, all variables outside V⁺ lie strictly on one side of e' (those in the separator of e' belong to V⁺), so k₋ has state 0 at e', and c'' has the state of c there; similarly on the − side with c'. By induction over edges: a word x̄ lies in K̄ iff there is a choice of one state at each edge such that, at each node τ of the tree, some c_τ ∈ K̄ has x̄|bag(τ) = c_τ|bag(τ) and the chosen states at the edges at τ.

Taking a binary tree, the set of allowed (bag values, incident states) at τ has size O(1) and is computed by linear algebra over Z/N from generators of K̄. So after this preprocessing the question is a constraint problem with constant-size domains (x̄ and y on the bag, and the states) along the tree, solved by dynamic programming. ∎

Lemmas 3 and 4 give the P bound of Theorem 1: each simplex of X has its vertices in a bag, there are O(1) variables per bag, and for strips a decomposition is given. N, W' are constants depending on (Y, d). ∎

## 4. Theorem 3

**Hardness.** LCON_m (feasibility of linear congruences mod m) is coMod_mL-complete under NC¹ reductions (Buntrock–Damm–Hertrampf–Meinel for primes; de Beaudrap, arXiv 1202.3949, in general), and L ∈ coMod_mL iff L = ⋂_{p|m} L_p with L_p ∈ Mod_pL. So it suffices to reduce a linear system Mx = b over F_p, p | |π_k(Y)|, and to take disjoint unions over p. Choose g ∈ π_k(Y) of order p. Impose p·x_i = 0 for every unknown and Mx = b·g, via 1.1, splitting long equations with auxiliary spheres. Solutions live in π_k(Y)[p] ≅ F_p^s, s ≥ 1, and exist iff Mx = b is solvable over F_p (apply a functional equal to 1 on g; conversely multiply by g).

**Membership.** W is the product of its p-localizations, so EXT is the intersection over p | m of the extension problems for W_p (the repeated use of W_p's being retracts shows that they are H-spaces). Fix p; we show that the problem is in Mod_pL. Write W for W_p and q for a power of p killing all π_i. We use that L^{Mod_pL} = Mod_pL for p prime (Hertrampf–Reith–Vollmer) and that solutions and kernel generators of linear systems over Z/q are computable in FL^{Mod_pL} (de Beaudrap, Proposition 6 and the LCONNULL theorem); these function classes compose a constant number of times.

*Models.* W_j = P_jW is an H-space, and W → W_j, W_{j+1} → W_j are H-maps. The k-invariant κ_j ∈ H^{j+2}(W_j; π_{j+1}) is primitive: μ_j^*κ_j dies on W_{j+1}², so is φ₁p₁^*κ_j + φ₂p₂^*κ_j for endomorphisms φ_i of π_{j+1}, and restricting to the axes gives φ_iκ_j = κ_j. Take a cocycle c_j for κ_j and the model in which a simplex of W_{j+1} is (x, b), x in W_j and b a cochain with δb = c_j(x). With μ_j strictly unital, there is a cochain θ_j on W_j², zero on W_j ∨ W_j, with μ_j^*c_j − p₁^*c_j − p₂^*c_j = δθ_j (the map H^*(W_j², W_j∨W_j) → H^*(W_j²) is injective), and
 (x,b)·(y,b') = (xy, b + b' + θ_j(x,y))
is a strictly unital multiplication on W_{j+1}. The given one is homotopic to one of this form: two multiplications over μ_j differ by a class in H^{j+1}(W_{j+1}∧W_{j+1}; π_{j+1}) = H^{j+1}(W_j∧W_j; π_{j+1}), which is absorbed in θ_j. So all multiplications are fixed finite local rules.

*Algebra of solutions.* Fix (X, A, f). Let Λ_j be the set of homotopy classes rel A of maps X → W_j that are constant on A, and Ext_j the set of those that equal f_j on A. Pointwise multiplication makes Λ_j a loop (unique division), and if F ∈ Ext_j then g ↦ F·g is a bijection Λ_j → Ext_j, because (x, y) ↦ (x, xy) is a fibrewise equivalence over the first factor taking the section (x, e) to (x, x). Let κ: Λ_j → H^{j+2}(X, A; π_{j+1}) be pull-back of κ_j, and o(F) ∈ H^{j+2}(X, A; π_{j+1}) the obstruction to lifting F ∈ Ext_j to W_{j+1} rel f_{j+1} on A. From the θ-formula, as θ_j vanishes when its second argument is e,
 κ(gg') = κ(g) + κ(g'),  o(F·g) = o(F) + κ(g).  (1)
The maps Λ_{j+1} → Λ_j are loop homomorphisms with image ker κ and fibres the orbits of H := H^{j+1}(X, A; π_{j+1}), and (a·x)(a'·x') = (a+a')·(xx') for a, a' ∈ H, immediately from the formula for the product.

Put Fil_i = ker(Λ_j → Λ_{i−1}). The image of Fil_i in Λ_i is the orbit of the trivial map under H^i(X, A; π_i), an abelian group killed by q; call gr_i the group Fil_i/Fil_{i+1}. An *adapted system* for Λ_j is a family of lists G_i ⊂ Fil_i, 2 ≤ i ≤ j, with the classes of G_i generating gr_i. Dividing repeatedly on the left, every element of Fil_i is
 y_i(y_{i+1}(⋯ y_j)), y_l = left-normed product of the g ∈ G_l with exponents e_g ∈ [0, q).  (2)

*The algorithm.* Inductively in j we have some F ∈ Ext_j, with the data for it, and an adapted system for Λ_j of polynomial size, all computed in FL^{Mod_pL}.

1. Solve, over Z/q-modules, for integers e_g and a relative cochain: o(F) + Σ e_g κ(g) = 0 in H^{j+2}(X, A; π_{j+1}). If there is no solution, then by (1), (2) no element of Ext_j lifts: reject. This is correct since every extension to W_{j+1} projects into Ext_j. Otherwise replace F by F·(the element (2) with these exponents), whose obstruction vanishes, and solve a linear system for the cochain lifting it to F' ∈ Ext_{j+1}.
2. For each i ≤ j, compute generators of the Z/q-module of vectors (e_g), g ∈ G_i ∪ … ∪ G_j, with Σ e_gκ(g) = 0. For each generator form the element (2); it is in Fil_i ∩ ker κ. Lift it to Λ_{j+1} by solving for a cochain. Let G'_i be the list of these lifts. Let G'_{j+1} be given by generators of H^{j+1}(X, A; π_{j+1}) acting on the trivial map.

(G'_i) is adapted for Λ_{j+1}: for i ≤ j, an element of Fil_i(Λ_{j+1}) maps to some y ∈ Fil_i ∩ ker κ; write y as (2). By (1) its exponent vector is in the module of step 2, hence modulo q a combination of the generators, so as gr_i is killed by q the class of y in gr_i is in the span of the classes of G'_i. For i = j+1 it is clear.

Evaluating (2) at a simplex of X is a computation in a finite magma with nested products scanned sequentially, so it needs O(log) space. There are d − 2 rounds, a constant. So the problem is in L^{Mod_pL} = Mod_pL. ∎

## 5. What is cited, what is not proved, prior art

**Cited.** Barto–Kozik (cyclic terms) and Bulatov–Jeavons–Krokhin (non-Taylor algebras; Geiger, Bodnarchuk et al. for pp-definability); Barrington; Razborov–Smolensky; disjointness and INDEX lower bounds; Buntrock et al., Hertrampf–Reith–Vollmer, de Beaudrap (Mod_kL linear algebra; only the opening pages of the last, with its quoted results, were read). From this repository: the fixed hard pair of ManinTop20 §2 (row N only), which rests on Manin's §8; and LiftingComplexityCutoff for NP-completeness upper bounds in (FN) and for the S⁵ example. Nothing is conditional on Yu or on ETH.

**Prior art.** LiftingComplexityCutoff (this repository) has P/NP-complete/c.e. for unbounded width, with a Taylor-template argument for finite homotopy; Lemma 1 is a shorter variant whose gadgets are homotopy invariant and local. LensHomotopyCounting and HomogeneousBilinear §8 (this repository) note dynamic programming at bounded width for finite targets. The few-subpowers count in §2 is standard, and the polynomial-versus-exponential number of subpowers is the dichotomy of Berman–Idziak–Marković–McKenzie–Valeriote–Willard; what is added is that for homotopy targets the gap is exactly w² against 2^{Θ(w)}, with the H-space condition as the divide. LCON_m is classical. A few web searches found no bounded-width or Mod_kL result for extension problems; the search was short.

**Not proved.** Case (QH) beyond P: neither NC relative to a gcd oracle nor a tight memory bound in w. In case (QH), when W is moreover not an integral H-space, no exponential-in-w lower bound is claimed. Finding the decomposition is not treated: NC¹ is for strips given in order. No bounded-height or bounded-bit capture theorem was attempted.

**Weakest steps.** (a) §4, the reduction of the H-structures to the cochain form with all μ_j compatible. (b) Lemma 3's colimit argument. (c) Row (N) inherits the fixed-pair theorem it cites.
