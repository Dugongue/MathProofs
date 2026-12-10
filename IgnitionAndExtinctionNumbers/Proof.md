# Proofs

Notation: K is the halting set; ⟨·,·⟩ is a computable pairing; H = {⟨n, s⟩ : machine n halts at exactly step s}, a decidable set with K = {n : ∃s ⟨n,s⟩ ∈ H}. "Recalled, not opened" marks literature that was not reread for this package.

## Result 1 (minimality)

Let S be finite with every piece decidable and prob(C(S)) undecidable. Choose S′ ⊆ S minimal (under inclusion) with prob(C(S′)) undecidable. All proper nonempty subsets of S′ are decidable, and |S′| ≥ 2 because the pieces are decidable. So S′ is an ignition configuration. Dually: let every piece of S be undecidable and prob(C(S)) decidable, and choose S′ ⊆ S minimal with prob(C(S′)) decidable. Then |S′| ≥ 2 and every proper nonempty subset is undecidable. ∎

## Result 2 (emptiness laws)

(a) If prob(C(S)) = Φ(⊕_{P∈S} prob(P)) for a Turing functional Φ, then decidable pieces give a decidable combination. So no configuration ends in U.
(b) If prob(P) ≤_T prob(C(S)) for every P ∈ S, then for |S| ≥ 2 every piece of an extinction configuration is undecidable (it is a proper subset), and hence so is C(S), which is a contradiction.
(c) Δ is a computable functional, so Ign = ∅ by (a). Ext ⊇ {2,3,…} by Result 3, applied to the subspace spanned by the all-ones vector 1_[k]: then Δ of everything is decidable and every proper nonempty Δ is not. ∎

## Result 3 (linear-subspace law)

Write Δ_S = Δ_{i∈S} A_i, with Δ_∅ = ∅. For index sets S and T, Δ_{S △ T} = Δ_S Δ Δ_T, because each A_i with i ∈ S ∩ T cancels. Decidable sets are closed under Δ. So V = {S : Δ_S decidable} ∪ {∅} is closed under △, which makes it an 𝔽₂-subspace of 𝔽₂^k.

Conversely, let V ≤ 𝔽₂^k and let L : 𝔽₂^k → 𝔽₂^m be linear with kernel V. Let B_r = {⟨r, n⟩ : n ∈ K} for r = 1, …, m; these have disjoint supports. Put A_i = Δ_{r : L(e_i)_r = 1} B_r. By linearity, Δ_S = Δ_{r : L(1_S)_r = 1} B_r, which is the disjoint union of the blocks B_r with L(1_S)_r = 1. That set is decidable iff it is empty, i.e. iff L(1_S) = 0, i.e. iff S ∈ V. For k = 2 the nonzero subspaces are spanned by e₁, by e₂, by e₁ + e₂, or are everything. These give undecidable counts 2, 2, 2 and 0, and the zero subspace gives 3. So the count is never 1. ∎

## Result 4 (every spectrum)

**Ignition for ∃∘∩.** A piece is a decidable relation A ⊆ ℕ × ℕ, with prob(A) = {x : ∃w (x,w) ∈ A}. Combination: C(S) = ∩S, with problem its projection. For k ≥ 2 and i ≤ k, let

A^k_i = {(⟨k,n⟩, ⟨s,0⟩) : ⟨n,s⟩ ∈ H} ∪ {(⟨k,n⟩, ⟨t,c⟩) : 1 ≤ c ≤ k, c ≠ i, t, n ∈ ℕ}.

These are decidable. For S ⊆ [k], the set ∩_{i∈S} A^k_i is the H-part together with the witnesses of colour c ∉ S, c ≥ 1. If S ≠ [k], some colour c ∉ S exists, so the projection is all of block k (decidable). If S = [k], the projection is {⟨k,n⟩ : n ∈ K}, which is undecidable. Pieces from different blocks intersect in ∅, a decidable set. Take 𝒫_Σ = {A^k_i : k ∈ Σ, i ≤ k}. A set of pieces with undecidable combination must be a full block, and a full block of size k is an ignition configuration. So Ign = Σ.

**Extinction for ∩, with c.e. pieces.** Let B^k_j = {⟨k,⟨n,c⟩⟩ : n ∈ K, 1 ≤ c ≤ k, c ≠ j} ∪ (everything outside block k). For pieces from several blocks, the intersection restricted to block k is the block-k pattern for the indices S_k used there, or the whole block if no block-k piece is used. Within block k the pattern is {⟨k,⟨n,c⟩⟩ : n ∈ K, c ∉ S_k}: undecidable for ∅ ≠ S_k ≠ [k] and empty for S_k = [k]. So a combination is decidable iff every block it touches is used in full. An extinction configuration therefore needs all its proper subsets to touch some block partially while the whole touches blocks only in full. That forces exactly one full block. So Ext = Σ. Complementing gives Ext(∪) = Σ for co-c.e. pieces. For c.e. pieces under ∪, use U^k_j = {⟨k,⟨n,c⟩⟩ : n ∈ K} ∪ {⟨k,⟨n,j⟩⟩ : n ∈ ℕ} on block k (and ∅ elsewhere). The union over S ⊆ [k] is K-copies on colours outside S plus everything on colours in S: undecidable for proper S, everything for S = [k]. Cross-block unions are undecidable unless every block touched is full, and the argument above applies. ∎

## Result 5 (Diophantine systems)

By the DPRM theorem (Matiyasevich; recalled, not opened), every decidable relation R(a, w) has the form ∃z P(a, w, z) = 0 with P ∈ ℤ[a, w, z], over ℕ. Take R_i = A^k_i from Result 4 (one block, written in a and w) and polynomials P_i whose private unknowns z_i are disjoint. The system {P_i = 0 : i ∈ S}, with the shared unknown w, is solvable at a iff ∃w ∧_{i∈S} R_i(a, w), i.e. iff a is in the projection of ∩_{i∈S} A^k_i. That projection is ℕ for proper S and K for S = [k]. Disjunction: a product of polynomials in disjoint unknowns defines the union of the Diophantine sets. Unions of decidable sets are decidable, so Ign = ∅. The sets U^k_j of Result 4 are c.e., hence Diophantine, so Ext = {2,3,…}. ∎

## Result 6 (equal level with one successor)

Let T = {0,1}*, s₀(u) = u0, and u E v iff |u| = |v|. Call u a root if u is not of the form v0; the roots are ε and the words ending in 1, and there are roots at every length. MSO can express that a set X consists of roots with exactly one root at each length: ∀v ∃!x ∈ X, x E v. Given such an X, let G_X be the least set containing X and closed under s₀ (MSO-definable). Each p ∈ G_X is x_b 0^a for a unique root x_b ∈ X of length b and a unique a ≥ 0. Send p to (a, b). Define:

* Up(p, q): q = s₀(p), i.e. (a, b) ↦ (a+1, b).
* r(p): the unique x ∈ X with p in the s₀-closure of {x}.
* N(x) for x ∈ X: the unique y ∈ X with y E s₀(x), i.e. the root of the next length.
* Right(p, q): r(q) = N(r(p)) and q E s₀(p). This sends x_b 0^a to x_{b+1} 0^a, since both have length a + b + 1.

All of these are MSO-definable from s₀, E and X, and (G_X, Up, Right) ≅ (ℕ², (a,b)↦(a+1,b), (a,b)↦(a,b+1)). The MSO theory of the grid is undecidable, because it expresses tiling of the quadrant (Berger's theorem; recalled, not opened). A grid sentence φ translates to ∃X (X is a section ∧ φ^{G_X}). So MSO(T, s₀, E) is undecidable.

The reducts: (T, s₀) is a reduct of (T, s₀, s₁), whose MSO theory is decidable by Rabin's theorem (recalled, not opened). (T, E) is an equivalence relation with exactly one class of size 2^n for each n. Its MSO theory is that of a disjoint sum of finite pure sets over a pure index set. The composition method for MSO of disjoint sums (Shelah; recalled, not opened) reduces it to the computable map n ↦ (MSO_q-type of a 2^n-element set), which is eventually constant for each q. So it is decidable. Hence {s₀, E} is an ignition configuration of size 2. In {s₀, s₁, E} the subset {s₀, E} is already undecidable, so the triple is not a configuration of size 3. ∎

## Result 7 (thresholds)

Read off from the opened sources listed in the README. For mortality: M_d(1) is decidable since {X} is mortal iff X^d = 0 (arXiv 1404.0644, §5.2). M_d(k) reduces to M_{d+1}(k) via X ↦ diag(X, 0), because a product of such matrices is diag(product, 0). So M₁₅(2) undecidable gives τ = 2 for all d ≥ 15. M₂(2) is decidable (§5.1), so τ ≥ 3 for d = 2. For PCP: 2 pairs decidable and 5 pairs undecidable (Neary, Thm 11 and introduction), and PCP(k) reduces to PCP(k+1) by repeating a pair. For modal products: K × K is decidable and K^n undecidable for n ≥ 3 (HHK Thm 1; the two-dimensional case as recalled there). Kieroński–Otto Thm 1: 1 and 2 equivalence relations decidable, 3 undecidable. ∎

## Result 8 (unit law)

Let e ∈ 𝒞₂ with Q(c(x, e)) ⟺ Q(x), computably in x. Then x ↦ c(x, e) reduces the problem of 𝒞₁ to that of C(𝒞₁, 𝒞₂). So an undecidable 𝒞₁ makes the combination undecidable, whatever 𝒞₂ is, provided 𝒞₂ contains e. Collapse example: 𝒞₁ consists of machines accepting subsets of a⁺, 𝒞₂ of machines accepting subsets of b⁺. Both emptiness problems are undecidable, and every intersection is empty. ∎

## Result 9 (tested-store law)

*Same partition.* Alur–Madhusudan, Thm 1: VPLs over a fixed pushdown alphabet are closed under ∩, effectively. Emptiness of a VPA is emptiness of a pushdown automaton, which is decidable. For visibly one-counter automata over one partition, the two counters perform the same operation at every letter and both start at 0, so they are always equal. One counter simulates both, and emptiness of one-counter automata is decidable.

*Different partitions.* Let P₁, P₂ be pushdown automata over Σ. By Alur–Madhusudan, Prop 1, there are VPLs V_i over Σ × {c, r, ι} with L(P_i) = h(V_i), where h forgets the tag. Over the alphabet Σ × {c,r,ι} × {c,r,ι}, let W₁ be the words whose projection to (letter, first tag) lies in V₁, a VPL for the partition given by the first tag, and define W₂ likewise with the second tag. Then W₁ ∩ W₂ ≠ ∅ iff some word over Σ has tag sequences placing it in both V₁ and V₂, iff L(P₁) ∩ L(P₂) ≠ ∅. Intersection emptiness of CFLs is undecidable (Bar-Hillel–Perles–Shamir; recalled, not opened).

*One-counter, independent.* For a two-counter machine M, let L_i be the instruction sequences that are consistent with M's control and correct for counter i. Each is a one-counter language, and L₁ ∩ L₂ ≠ ∅ iff M halts (Minsky; recalled, not opened).

*Blind.* A product of blind counter systems is a blind counter system, i.e. a vector addition system with states, and its reachability is decidable (Mayr; Kosaraju; recalled, not opened). ∎

## Result 10 (union of relators)

Let A = F(x,y) × F(u,v) = F₂ × F₂, whose word problem is decidable. Let M ≤ A be finitely generated with undecidable membership (Mikhailova; recalled, not opened), generated by words m₁, …, m_r in the generators X of A. Use two copies X, X′ of the generators.
* R₁ = R_A(X) ∪ R_A(X′). This presents A ∗ A, which has a decidable word problem.
* R₂ = {m_j(X) m_j(X′)⁻¹}. This presents F(X) ∗_H F(X′), where H = ⟨m_j⟩ ≤ F(X) is identified with its copy. Membership in finitely generated subgroups of free groups is decidable (Stallings foldings), so the amalgam normal form gives a decidable word problem.
* R₁ ∪ R₂ presents D = A ∗_M A, the double. For a word w in X, w(X) w(X′)⁻¹ = 1 in D iff w ∈ M, by the normal form theorem for amalgams (recalled, not opened). So the word problem of D is undecidable: DD→U.

The other cells: DU→U from ∅ ∪ R_G; UU→U from R_G ∪ R_G; DU→D from {all generators} ∪ R_G (trivial group); UU→D, on generators Y ⊔ Z, from R_G(Y) ∪ Z and R_G(Z) ∪ Y, each presenting G, with union presenting the trivial group; DD→D from ∅ ∪ ∅. Here G is any finitely presented group with undecidable word problem. ∎

## Result 11 (tiling directions)

With only horizontal constraints H ⊆ T², a tiling of ℤ² exists iff the finite digraph (T, H) has a bi-infinite path, iff it has a cycle; this is decidable. The vertical case is the same. With both constraints we have Wang's domino problem, which is undecidable (Berger; recalled, not opened). For subshifts, X × Y = ∅ iff X = ∅ or Y = ∅, a computable function of the two answers. ∎

## Result 12 (union of constraint languages)

Pol(Γ₁ ∪ Γ₂) = Pol(Γ₁) ∩ Pol(Γ₂). By Zhuk, arXiv 1704.01914, Thm 1.4, CSP(Γ₁ ∪ Γ₂) is in P iff some WNU preserves Γ₁ ∪ Γ₂, i.e. iff a WNU preserves both, and NP-complete otherwise. Every instance of CSP(Γ₁) is an instance of CSP(Γ₁ ∪ Γ₂), so NP-c inputs force NP-c. No intermediate case arises, by the same theorem. ∎

## Result 13 (Boolean union)

Each Schaefer class is the set of relations preserved by one operation (constant 0, constant 1, ∧, ∨, majority, minority). So each class is closed under unions of relation sets. Schaefer's theorem (recalled, not opened) says a finite Boolean Γ is tractable iff it lies in one class (otherwise NP-complete). Hence Γ₁ ∪ Γ₂ is tractable iff one class contains both.

Example: Γ₁ = {¬x∨¬y∨z, {0}, {1}} is Horn, and Γ₂ = {x∨y∨¬z, {0}, {1}} is dual Horn. The constants rule out 0-valid and 1-valid. The relation ¬x∨¬y∨z is not bijunctive: the majority of (1,1,1), (1,0,0), (0,1,0) is (1,1,0), which is not in the relation. It is not affine: it has 7 tuples, not a power of 2. It is not dual Horn: (1,0,0) ∨ (0,1,0) = (1,1,0). Symmetrically, x∨y∨¬z is not Horn. So the union is NP-complete. ∎

## Result 14 (problem-level complexity cells)

∪, ∩, Δ and ⊕ are computed in polynomial time from the two answers, so P,P→NP-c is impossible. Write SAT for any NP-complete set and prefix strings with letters.
* ∪: A = 0·SAT ∪ 1·Σ*, B = 0·Σ* ∪ 1·SAT gives A ∪ B ⊇ {0,1}·Σ*, which is in P.
* ∩: 0·SAT ∩ 1·SAT = ∅.
* Δ: A Δ A = ∅.
* ⊕: forbidden, since A ≤_p A ⊕ B.
* NP-c,P→P: forbidden for Δ, since A = (A Δ B) Δ B; occurs for ∪ (A ∪ Σ*) and ∩ (A ∩ ∅).
* NP-intermediate union: let I be NP-intermediate (it exists if P ≠ NP, by Ladner; recalled, not opened). A = 0·I ∪ 1·SAT ∪ 2·Σ* and B = 0·I ∪ 1·Σ* ∪ 2·SAT are NP-complete, and A ∪ B = 0·I ∪ 1·Σ* ∪ 2·Σ* ≡_p I. ∎

## Result 15 (survival)

The polynomial versions of the computable, cancellation, absorption and monotone arguments are word-for-word copies of Results 2 and 14, with Turing functionals replaced by polynomial-time functionals. The Feferman–Vaught line is not established here (open). For the box operation, see Klingler et al., arXiv 2211.13532, Thm 2 and the examples there (bounded PCP and bounded mortality NP-hard, bounded tiling coNP-hard). ∎
