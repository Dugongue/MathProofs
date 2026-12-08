# Structure queries see a hidden transporter only through its determinants

Status: informal, for review. Written proof, not independently audited. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.

Notation. F = F_q with q ≥ 3, n ≥ 3, V = F^n. G = GL(V)^3 acts on V⊗V⊗V. Z₃ = {(xI, yI, zI)} is the group of scalar triples (central in G). Σ = SL(V)^3, a normal subgroup of G; G/Σ ≅ (F^×)^3 via the determinant triple det(g) = (det g₁, det g₂, det g₃). A tensor T is *strongly rigid* if Aut(T) = {(x,y,z) ∈ Z₃ : xyz = 1}. Write m_n = (q^n − 1)/(q − 1) and ε = 2·gcd(n, q−1)·q^{−(n−1)}.

## 1. The query model

A *structure* over a finite list of sorts U₁, …, U_k (finite-dimensional F-spaces) is a finite tuple of tensors, each living in a tensor product of some of the U_i and their duals. The group 𝔊 = ∏ GL(U_i) acts on structures of a fixed type in the obvious (contragredient on duals) way. Two structures X, X′ of the same type are *isomorphic* if γX = X′ for some γ ∈ 𝔊. Isomorphism of structures of polynomial total size reduces to one ordinary 3-tensor isomorphism query of polynomial size (Grochow–Qiao, TI-completeness of tensor-tuple and multi-format isomorphism), so every structure query below is one TI query.

**Model S.** On input a pair of n×n×n tensors (T, T′) the algorithm (randomised, adaptive, computationally unbounded, and allowed to know T completely) accesses T′ only through *structure queries*: it outputs two structures X, X′ of the same type and receives the bit [X ≅ X′]. Each entry of X and X′ is either

- an *explicit* tensor (any format over the sorts, any entries, chosen by the algorithm), or
- a *copy*: h·T or h·T′, with h ∈ G explicit, placed on a triple (U_a, U_b, U_c) of n-dimensional sorts, each mode possibly dualised, with a fixed identification of each sort with V. Sorts may be shared between copies and between modes.

Model S contains: vector, subspace, flag, frame and decomposition marks (explicit tensors on the input sorts); individualisation and pin searches; marked and multi-marked isomorphism; common-transporter (simultaneous) queries; swap and conjugation patterns in which copies of T and T′ appear on both sides; arbitrary explicit gadgets on auxiliary sorts linked to the input sorts, including the exterior-power volume gadgets and every fixed gadget in the literature on this question; direct sums and Boolean combinations (the algorithm combines answers freely). It does not contain: data computed from the coordinates of T′ (covariant point sets of T′, character sums of T′, canonical forms of T′), and copies of nonlinear functorial images of T′ such as T′⊗T′.

## 2. Reduction of a query to one coset condition

Fix a query (X, X′) and put T′ = g₀T. Assume Aut(T) ⊆ Z₃ (true for strongly rigid T).

Index the copies by j. The j-th entry of X is a copy u_j·A_j and of X′ a copy u′_j·A′_j on the same sort triple τ_j, with A_j, A′_j ∈ {T, T′}. For γ ∈ 𝔊 write γ_{(j)} ∈ G for the triple of components of γ on τ_j (with inverse-transpose on dualised modes; this is a group homomorphism 𝔊 → G). The constraint γ_{(j)} u_j A_j = u′_j A′_j says γ_{(j)} ∈ x_j(g₀)·Aut(T), where, using that Aut(T) is central,

- (T, T): x_j = u′_j u_j^{−1};  (T′, T′): x_j = u′_j g₀ Aut(T) g₀^{−1} u_j^{−1} = u′_j u_j^{−1}Aut(T), so again x_j = u′_j u_j^{−1};
- (T, T′): x_j = u′_j g₀ u_j^{−1} (*forward*);  (T′, T): x_j = u′_j g₀^{−1} u_j^{−1} (*backward*).

The explicit entries cut out a set {γ : γ fixes the explicit data of X to that of X′} which is empty or a left coset cS of the stabiliser S of the explicit data of X. Let r be the number of copies and define the homomorphism

ρ : 𝔊 × Aut(T)^r → G^r,  ρ(γ, a) = (γ_{(j)} a_j^{−1})_j.

(It is a homomorphism because the a_j are central.) Then

**(1)** [X ≅ X′] = [ (x_j(g₀))_j ∈ ρ(c, 1)·M̃ ],  M̃ := ρ(S × Aut(T)^r),

a left coset of a subgroup of G^r. (If cS is empty the answer is constantly NO.)

Now fix a coset g′Σ of Σ in G and write g₀ = g′s with s ∈ Σ. Componentwise, in each mode m ∈ {1,2,3} and each copy j:

- forward: (u′_j g′ s u_j^{−1})_m = A_{j,m} · κ_{j,m}(s_m) with A_{j,m} = (u′_j g′ u_j^{−1})_m and κ_{j,m} = conjugation by (u_j)_m (an automorphism of SL_n(q), composed with inverse-transpose on a dualised mode);
- backward: (u′_j s^{−1} g′^{−1} u_j^{−1})_m = κ_{j,m}(s_m)^{−1}·B_{j,m}, which equals B_{j,m}·κ′_{j,m}(s_m)^{−1} with κ′ = conjugation by B^{−1}(u′_j)_m;
- (T,T) and (T′,T′): constant.

Moving constants into the coset, (1) becomes, for this fixed g′,

**(2)** [X ≅ X′] = [ Θ(s) ∈ zM̃′ ],

where M̃′ is a conjugate of M̃, z is a constant, and Θ = (θ_i)_i is indexed by *slots* i = (j, m): θ_i(s) = κ_i(s_m) (forward slot), κ_i(s_m)^{−1} (backward slot) or 1 (inactive slot). Each active θ_i is an automorphism or an anti-automorphism of SL_n(q) applied to the mode-m component of s, and maps the uniform distribution to the uniform distribution.

Slice off the inactive slots: {y_act : (y_act, 1) ∈ zM̃′} is empty or a coset of a subgroup M̃_act. Let Π = ∏_{active i} SL_n(q) and N = M̃_act ∩ Π. Since Θ_act(s) ∈ Π, if the event is ever true its set of values is p·N for some p ∈ Π (because pM̃_act ∩ Π = p(M̃_act ∩ Π)). So

**(3)** [X ≅ X′] = [ Θ_act(s) ∈ pN ],  p ∈ Π, N ≤ Π.

## 3. The dichotomy

**Lemma 1 (minimal index).** For n ≥ 3, q ≥ 3, every proper subgroup of SL_n(q) has index at least m_n.

*Proof.* If H < SL_n(q) and HZ = SL_n(q) (Z the centre) then H ⊇ [HZ, HZ] = [SL_n(q), SL_n(q)] = SL_n(q), a contradiction; so HZ/Z is a proper subgroup of PSL_n(q), whose index is at least m_n by the minimal-degree theorem of Patton and Cooperstein (the exception (n, q) = (4, 2) has q = 2). ∎

**Lemma 2 (twisted norm).** Let n ≥ 3, κ an automorphism of SL_n(q), u, d ∈ GL_n(q). For y uniform in SL_n(q), Pr[κ(y)·u·y = d] ≤ 2q^{−(n−1)}.

*Proof.* By Schreier–van der Waerden, κ(y) = w y^{(φ)} w^{−1} (type I) or κ(y) = w (y^{(φ)})^{−T} w^{−1} (type II), with w ∈ GL_n(q) and φ a field automorphism acting entrywise. Put p = y e₁; p is uniform on nonzero vectors, and conditioned on p, y is uniform on y₀·Stab(e₁) where Stab(e₁) ≤ SL_n(q) fixes e₁. For n ≥ 3, Stab(e₁) acts transitively on V ∖ Fe₁, and on covectors with a fixed value at e₁ with orbits of size at least q^{n−1} − 1 (write h = [[1, x],[0, A]] with det A = 1; a covector (c₁, c′) goes to (c₁, c₁x + c′A)).

Type I. Apply the equation to e₁: w y^{(φ)} w^{−1} u p = d e₁, i.e. y·a(p) = b with a(p) = (w^{−1}up)^{(φ^{−1})} and b = (w^{−1}de₁)^{(φ^{−1})} ≠ 0. If a(p) ∉ Fe₁, write a(p) = αe₁ + r with r ∉ Fe₁; given p, y·r is uniform on V ∖ Fp, so Pr ≤ 1/(q^n − q). If a(p) ∈ Fe₁ the equation forces p ∈ Fb, probability ≤ (q−1)/(q^n − 1). Total ≤ 2q^{−(n−1)}.

Type II. Rewriting w (y^{(φ)})^{−T} w^{−1} u y = d gives w^{−1}u y = (y^{(φ)})^{T} m̃ with m̃ := w^{−1}d applied columnwise; applied to e₁ this reads w^{−1}u p = (y^{(φ)})^{T} m with m = w^{−1}de₁ ≠ 0. The i-th entry of the right side is (mᵀ y^{(φ)})_i = ((m′ᵀ y)_i)^{(φ)} with m′ = m^{(φ^{−1})}. So the covector m′ᵀy equals β(p) := ((w^{−1}up)^{(φ^{−1})})ᵀ, a covector determined by p. Given p, the covector m′ᵀy ranges uniformly over an orbit of Stab(e₁) of size at least q^{n−1} − 1, so Pr ≤ 1/(q^{n−1} − 1) ≤ 2q^{−(n−1)}. ∎

**Proposition 3 (dichotomy for one query).** In (3), as a function of s uniform in Σ: either the event is constant in s, or its probability is at most ε.

*Proof.* Case A: N = Π. Then pN = Π and the event is always true.

Otherwise N < Π. Write N̄ for the image of N in Π̄ = ∏ PSL_n(q).

Case B1: some projection N → SL_n(q) (slot i) is proper. The event implies θ_i(s) ∈ p_i·proj_i(N), a coset of a proper subgroup; θ_i(s) is uniform, so by Lemma 1 the probability is at most 1/m_n ≤ q^{−(n−1)}.

Case B2: all projections are onto. Then N̄ is a subdirect product of copies of the simple group PSL_n(q). If N̄ = Π̄ then NZ = Π and, since Π is perfect, N ⊇ [NZ, NZ] = Π, a contradiction. So N̄ is proper, and by the standard lemma on subdirect products of nonabelian simple groups (Scott) it is a product of full diagonals over a partition of the slots, with at least one block containing two slots i ≠ i′; on that block ν̄_{i′} = σ(ν̄_i) for all ν ∈ N, with σ ∈ Aut PSL_n(q). The event implies the relation \overline{p_{i′}^{−1}θ_{i′}(s)} = σ(\overline{p_i^{−1}θ_i(s)}). Let m, m′ be the modes of the two slots.
- m ≠ m′: s_m and s_{m′} are independent and uniform; probability 1/|PSL_n(q)|.
- m = m′, both slots forward or both backward (replace s_m by s_m^{−1} in the backward case): the relation reads κ(y) y^{−1} = d̄ for y uniform in PSL_n(q), an automorphism κ and a constant d̄. Its solution set is empty or y₀·Fix(κ). If κ ≠ id, Fix(κ) is proper and Lemma 1 gives ≤ 1/m_n. If κ = id the relation is constant in s; call such a pair *compatible*.
- m = m′, one slot forward and one backward: the relation reads κ(y)·ū·y = d̄ for y uniform in PSL_n(q). Lift to SL_n(q): κ(y)uy ∈ dZ, and Lemma 2 applied to each of the gcd(n, q−1) central elements gives ≤ 2·gcd(n, q−1)·q^{−(n−1)} = ε. (Such a pair is never compatible: κ(y)ūy constant for all y would make an automorphism equal to an anti-automorphism.)

If some block contains an incompatible pair, the probability is at most ε. It remains to treat N̄ proper with every block compatible; then every block lies in one mode and one direction. Compatibility makes Θ̄(s) ∈ p̄N̄ hold for all s or for none. If for all s, then (s = 1) p ∈ NZ and Θ(s) ∈ NZ for all s. Split the active slots into forward slots F and backward slots B; since no block mixes directions, NZ = P_F × P_B for the preimages of the block products. The maps s ↦ (Θ_F(s), 1)·N and s ↦ (1, Θ_B(s)^{−1})·N are homomorphisms from the perfect group Σ to the abelian group NZ/N, hence trivial. So Θ(s) ∈ N for all s and the event is [p ∈ N], constant in s. ∎

## 4. Main theorem

**Theorem A (determinant simulation).** Let n ≥ 3, q ≥ 3, and let T be an n×n×n tensor over F_q with Aut(T) central (for instance strongly rigid). Let 𝒜 be any algorithm in model S making at most Q queries, and let g₀ be drawn from any distribution on G that is invariant under right multiplication by Σ. Then there is a function Fake(coins, det(g₀)) of the coins of 𝒜 and the determinant triple of g₀ alone such that

Pr[ transcript of 𝒜 on (T, g₀T) ≠ Fake(coins, det g₀) ] ≤ Q·ε = 2Q·gcd(n, q−1)·q^{−(n−1)}.

*Proof.* Define the fake oracle: on a query asked when g₀ ∈ g′Σ, answer the constant value if the event (3) is constant on g′Σ, and NO otherwise. This depends on the query, the coins and det(g₀) only, so the fake transcript (queries asked in response to fake answers) is a function Fake(coins, det g₀). Conditioned on the coset g₀Σ, g₀ is uniform in it, and each query on the fake path is answered wrongly by the fake oracle with probability at most ε (Proposition 3). The real and fake transcripts coincide until the first query on the fake path where the answers differ; a union bound over the at most Q queries gives the claim. ∎

**Corollary B (adaptivity buys nothing beyond determinant queries).** Call a structure query (for this T) a *charge query* if its fake answer is not constant as a function of det(g₀) on G/Σ. If a Q-query algorithm in model S decides TI_SL with error at most 1/3 on all pairs (T, g₀T), and none of the queries it can issue is a charge query, then Q ≥ q^{n−1}/(12·gcd(n, q−1)).

*Proof.* T ≅_SL g₀T iff g₀ ∈ Σ·Aut(T), so TI_SL(T, g₀T) is the predicate det(g₀) ∈ D with D = det(Σ·Aut(T)) ⊆ {(x^n, y^n, z^n) : xyz = 1}; every element of D has coordinate product 1. Take c = (diag(a, 1, …, 1), I, I) with a ∈ F^× ∖ {1} (q ≥ 3); det(c) = (a, 1, 1) has product a ≠ 1, so det(c) ∉ D. Let D₀ be uniform on Σ·Aut(T) (YES instances) and D₁ uniform on cΣ·Aut(T) (NO instances). Both are right-Σ-invariant. With no charge queries the fake transcript does not depend on det(g₀) at all, so the output distributions under D₀ and D₁ differ by at most 2Qε in total variation, while correctness requires a gap of at least 1/3. ∎

**Corollary C (determinant queries do not give search).** Even if charge queries are allowed (so the algorithm effectively has a TI_SL oracle and any other determinant-class oracle on these instances), every algorithm in model S that outputs g₀ modulo Aut(T) on input (T, g₀T), with g₀ uniform in G, succeeds with probability at most Qε + |Aut(T)|/|Σ| ≤ Qε + 8(q−1)²q^{−3(n²−1)}. So search with success probability 1/2 needs Q ≥ q^{n−1}/(5·gcd(n, q−1)) queries.

*Proof.* By Theorem A the output is, up to probability Qε, a function of (coins, det g₀). Conditioned on det(g₀), g₀ is uniform on a coset of Σ of size |Σ|, and the output names one coset of Aut(T), so it is correct with probability at most |Aut(T)|/|Σ|. ∎

So within model S the randomised route "TI search-to-decision ⇒ TI_SL ≤ TI" (blinding) is strictly stronger than OQ 1.9 itself: a positive answer obtained from charge gadgets would not yield search.

**Matching upper bound.** In model S, TI_SL on strongly rigid T is decided with O(n·q^{n−1}) queries: locate the line g₀⟨e_i⟩ among the m_n lines by queries "(T, ⟨e₁⟩, …, ⟨e_i⟩) ≅ (T′, ℓ₁, …, ℓ_i)" (lines as explicit subspace marks), in each of the three modes, then fix the remaining scalars with vector marks (q − 1 candidates each), recover g₀ modulo Aut(T) and read det(g₀). So the bound of Corollary B is tight up to a factor poly(n)·gcd(n, q−1).

## 5. Strongly rigid tensors exist

**Lemma R.** For n ≥ 8 and every q, a uniformly random n×n×n tensor over F_q is strongly rigid with probability at least 1 − 64·q^{−n²+6n+3}.

*Proof.* For g = (g₁, g₂, g₃) ∈ G, the fixed space of g on V⊗(V⊗V) is {X ∈ Hom(·) : g₁X(g₂⊗g₃)ᵀ = X}, i.e. the space of intertwiners between g₁ and (g₂⊗g₃)^{−T}. Its dimension is Σ over pairs of Jordan blocks with equal eigenvalue of the smaller size, which is at most Σ_λ dim ker(g₁ − λ)·a_λ ≤ (n − r₁)·n², where r₁ = min_λ rank(g₁ − λ) over λ ∈ F̄ and a_λ are algebraic multiplicities on the n²-dimensional side. So the fixed space has codimension at least r·n² with r = max(r₁, r₂, r₃). If r = 0 every g_i is scalar and g fixes a nonzero tensor iff it lies in {xyz = 1}. If 1 ≤ r < n/2, the minimising λ is unique, hence in F_q, and the number of matrices with rank(g_i − λ) ≤ r for some λ ∈ F_q is at most q·4q^{r(2n−r)} ≤ 4q^{2nr+1}; so at most 64q^{6nr+3} triples have max r_i = r, each fixing at most q^{n³−rn²} tensors. For r ≥ n/2 use |G| ≤ q^{3n²} and codimension ≥ n³/2. Summing, the number of tensors fixed by some g outside the allowed scalar triples is at most q^{n³}·(64·Σ_{r≥1} q^{−r(n²−6n)+3} + q^{3n²−n³/2}) ≤ 64·q^{n³−n²+6n+3}·(1 + o(1)) for n ≥ 8. ∎

(For 3 ≤ n ≤ 7 Theorem A still applies to any T with central Aut(T); certified rigid instances in small formats would come from exhaustive computation and are not claimed here.)

## 5a. Update: nonlinear copies in direction-consistent queries

Earlier analyses of this question singled out copies of nonlinear functorial images of the input (for instance T′⊗T′, or exterior constructions containing the determinant line) as the place where determinant-reading gadgets must live. Theorem A extends to them as follows.

**Model S′.** As model S, but a copy may be F(h·T) or F(h·T′), where F is any functor that sends g ∈ G to a linear map F(g) on a fixed list of sorts, is a group homomorphism on G, and sends tensors on (V, V, V) to tensors on those sorts with F(g·A) = F(g)·F(A) (tensor powers, Kronecker products, Schur functors, contractions with fixed tensors, direct sums of these). A query is *direction-consistent* if every copy pair (entry of X, entry of X′) is of type (T, T) or (T, T′), never (T′, T) or (T′, T′). For a copy j let A_j be the stabiliser of F_j(T) in the group of its sorts, C_j its intersection with the centre, and M = ∏_j [A_j : C_j].

**Proposition 3′.** For a direction-consistent query in model S′ and T′ = g₀T, restricted to any coset g′Σ, the event is either constant or has probability at most M/m_n.

*Proof.* The constraint of copy j is γ_{(j)} ∈ x_j·A_j with x_j = F_j(u′_j)F_j(g₀)F_j(u_j)^{−1} for a (T, T′) pair and x_j constant for a (T, T) pair (then the constraint is γ_{(j)} ∈ F_j(u′_j)A_jF_j(u_j)^{−1}, a fixed set). Writing A_j as a union of [A_j : C_j] cosets a·C_j, the event is a union over the M choices of (a_j)_j of events of the form (1) with central C_j in place of Aut(T); for each such choice the ρ-construction of Section 2 applies verbatim. With g₀ = g′s, every active slot is θ_j(s) = (conjugate of) F_j(s), and Θ = (θ_j)_j : Σ → ∏ GL is a group homomorphism because no slot is backward. The set {s : Θ(s) ∈ pN} is empty or a coset of the subgroup J = Θ^{−1}(N) of Σ = SL_n(q)^3. If J = Σ the sub-event is constant; otherwise J is a proper subgroup of SL_n(q)^3, and every proper subgroup of SL_n(q)^3 has index at least m_n (if some projection is proper, Lemma 1; if all projections are onto, Goursat's lemma and perfectness show J would contain a subgroup of index at least |PSL_n(q)| ≥ m_n). If some sub-event is constantly true on g′Σ the event is constantly true; otherwise the event has probability at most M/m_n. ∎

**Theorem A′.** Theorem A, Corollary B and Corollary C hold for algorithms in model S′ whose queries are all direction-consistent, with ε replaced by M/m_n, M the maximum over the queries asked.

So a determinant-reading query built from nonlinear copies of T′, in direction-consistent form, is again a charge query in the sense of Corollary B: it reads det(g₀) in Case A (J = Σ with a value depending on g′), and its size is governed by the controller question, not by adaptivity. Queries that place nonlinear copies of T′ on both sides (backward slots of nonlinear type) are not covered.

## 6. What this does and does not say

1. Every structure query, however adaptive, sees a hidden transporter only through its determinant triple, up to probability ε per query. All the information a TI oracle can give about (T, g₀T) in model S is "TI_H answers" for groups H ⊇ SL^3, plus rare events.
2. Hence, inside model S, OQ 1.9 is equivalent to the existence of polynomial-size charge queries, that is, explicit structures whose isomorphism answer depends nontrivially on det(g₀). One charge query of the right profile is itself a many-one reduction. For field-uniform constructions such queries are SL-controllers and need an auxiliary sort of dimension at least C(n, ⌈n/3⌉) by the volume-optimum theorem recorded earlier in this project (stated there for single-copy gadgets; the identification for multi-copy coupled gadgets is not checked here). For a fixed finite field the existence of polynomial-size charge queries is open (Frobenius-twisted and field-specific markers are not excluded).
3. Positive results that read the coordinates of T′ (geometric rank frames, covariant line sets, character sums of slice determinants) lie outside model S, as they must: Theorem A shows any successful polynomial reduction has to extract g₀-compatible data from T′ itself or use a charge gadget.

## 7. Weakest steps

- Lemma 2, type II, and the use of the classification of automorphisms of SL_n(q) (including lifting automorphisms of PSL_n(q) to SL_n(q) for n ≥ 3); the conditional-uniformity claims for Stab(e₁).
- Proposition 3, Case B2: the compatible-block argument through the abelian quotient NZ/N.
- Model S itself: the reduction of every structure query to one TI query is standard, but the theorem says nothing about queries built from coordinates of T′ or from nonlinear images of T′.
