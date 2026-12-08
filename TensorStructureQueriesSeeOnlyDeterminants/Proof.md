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

(Update 2: both mathematical steps were re-derived line by line, Section 11. They hold.)

## 8. Update 2: there are no small charge queries (Theorem G)

Sections 1–6 left one door: a *charge query*, a structure query whose fake answer depends on det(g₀). This section closes it for every query of subexponential size, over every finite field, with no hypothesis on the stabiliser of the explicit data. So model S contains no polynomial-time reduction TI_SL ≤ TI at all.

**Size condition (★).** A structure query satisfies (★) if
- (a) every explicit component has ambient dimension (the product of the dimensions of its sorts) less than 2^n, and
- (b) N := (sum of the dimensions of all sorts) + (number of copies) ≤ 2^{n/2}/q.

For any fixed polynomial bound on the query size, every query satisfies (★) once n ≥ n₀.

**Theorem G (no small charge queries).** Let n ≥ 5, let q be any prime power, and let Aut(T) be central. Take a structure query satisfying (★). If its event holds for every g₀ in one coset g′Σ, then it holds for every g₀ ∈ G. Consequently the fake answer of Theorem A is the same on all cosets of Σ: the query is not a charge query.

**Corollary G1 (complete barrier for model S).** Let n ≥ 8 and take any algorithm in model S whose queries all satisfy (★). If it decides TI_SL with error at most 1/3 on all pairs (T, g₀T) with T strongly rigid, it makes at least q^{n−1}/(12·gcd(n, q−1)) queries. In particular, no polynomial-time randomised adaptive Turing reduction from TI_SL to TI lies in model S.

*Proof.* Theorem G makes the hypothesis of Corollary B automatic, and Lemma R supplies strongly rigid T. ∎

**Corollary G2 (fixed-field controllers, arbitrary kernel).** Let Σ be a typed system over F_q whose sorts include V₁, …, V_k ≅ F_q^n (n ≥ 5), with components and sorts obeying (★). Let π : Aut(Σ)(F_q) → ∏ GL(V_i) be the projection. If π(Aut(Σ)(F_q)) ⊇ SL_n(q)^k, then π(Aut(Σ)(F_q)) = GL_n(q)^k.

This removes the hypothesis of the earlier volume-gadget theorem in this project, which needed either field-uniformity or a kernel of order prime to q − 1. The "exotic kernel" door, a non-split torus preimage whose kernel shares primes with q − 1, does not exist below exponential size. (Proof: Steps 2–4 below with S = Aut(Σ), no copies, and Δ_SL = SL_n(q)^k.)

### Proof of Theorem G

Notation as in Section 2. Truth(g) means the event for g₀ = g. With e_j = a′_j − a_j ∈ {−1, 0, 1} (forward, inactive or backward slot), put Φ(g)_j = u′_j g^{e_j} u_j^{−1}. Then Truth(g) ⟺ Φ(g) ∈ ρ(c,1)·M̃ with M̃ = ρ(S × Z₀^r) ≤ G^r and Z₀ = Aut(T) (equation (1)). Assume Truth holds on g′Σ.

**Step 1 (decoupling).** Put Ψ(s) := Φ(g′)^{−1}Φ(g′s) ∈ M̃ for s ∈ Σ. On a forward slot Ψ(s)_j = u_j s u_j^{−1} =: Ψ_F(s)_j, a homomorphism. On a backward slot Ψ(s)_j = β_j(s^{−1}) with β_j(x) := u_j g′ x g′^{−1} u_j^{−1}, also a homomorphism. On inactive slots Ψ(s)_j = 1. A direct computation gives

  Ψ(ss′)^{−1}Ψ(s)Ψ(s′) = (1_F, β([s, s′])).

Since Σ is perfect, M̃ contains (1_F, β(Σ)), and hence also (Ψ_F(s), 1) for every s. So M̃ ⊇ Δ_SL := Ψ_F(Σ) × β(Σ) ≅ SL_n(q)^k. Here k counts the blocks b = (direction, mode) that carry at least one slot, and inactive coordinates are 1.

For δ ∈ G the same computation gives Φ(g′δ) = Φ(g′)·(Ψ_F(δ), β(δ^{−1})), with Ψ_F and β extended to G by the same formulas. Hence

  **Truth(g′δ) ⟺ (Ψ_F(δ), β(δ^{−1})) ∈ M̃.**

It therefore suffices to show M̃ ⊇ Δ := Ψ_F(G) × β(G). By symmetry it suffices to produce, for each block b and each λ ∈ F^×, an element of M̃ that is the image of δ_b(λ) = diag(λ, 1, …, 1) on the slots of block b and 1 on all other slots. Applying the result to g′s for each s ∈ Σ gives Truth on all of g′δΣ.

**Step 2 (a Frattini-minimal lift of SL^k).** Let 𝒜 = S × Z₀^r act on the sorts through S (Z₀^r acts trivially). Let 𝒜_Δ = 𝒜 ∩ ρ^{−1}(Δ_SL), and choose L₀ ≤ 𝒜_Δ minimal with ρ(L₀) = Δ_SL. Put K₀ = L₀ ∩ ker ρ.

- (a) K₀ ≤ Φ(L₀), the Frattini subgroup. Otherwise a maximal subgroup M with MK₀ = L₀ would also map onto Δ_SL. So K₀ is nilpotent. L₀ is perfect, because [L₀, L₀] maps onto the perfect group Δ_SL.
- (b) For each prime ℓ | q − 1, the group R = O_ℓ(K₀) is central in L₀. L₀ acts on the F_ℓ-space R/Φ(R), and K₀ = R × O_{ℓ′}(K₀) acts trivially, so SL_n(q)^k acts. Its dimension is at most log_ℓ|R| ≤ (Σ_i d_i² + 2r)·log₂ q ≤ N² log₂ q ≤ 2^n log₂ q / q², and this is less than q^{n−1} − 1 for q ≥ 3 and n ≥ 5 (q = 2 is trivial since SL = GL). By Landazuri–Seitz, every nontrivial irreducible representation of SL_n(q) in characteristic ℓ ≠ p has dimension at least q^{n−1} − 1 for n ≥ 5. The same bound holds for SL_n(q)^k, whose nontrivial irreducibles are tensor products with a nontrivial factor. So every composition factor of R/Φ(R) is trivial. The image of the perfect group in GL(R/Φ(R)) is then unitriangular, hence an ℓ-group, hence trivial. By Burnside, automorphisms of R that are trivial on R/Φ(R) form an ℓ-group, so L₀/C_{L₀}(R) is an ℓ-group, and therefore trivial.
- (c) Let K′ be the product of the O_ℓ(K₀) over primes ℓ ∤ (q − 1). Then L₀/K′ is a perfect central extension of Δ_SL ≅ SL_n(q)^k by K₀/K′. For n ≥ 5 the Schur multiplier of SL_n(q) is trivial, so that of SL_n(q)^k is trivial too (Künneth, perfect factors). Hence K₀ = K′, of order prime to q − 1.
- (d) Let 𝕋 ≅ (F^×)^{k(n−1)} be the diagonal torus of Δ_SL. Its preimage in L₀ is an extension of 𝕋 by K₀ of coprime order. By Schur–Zassenhaus it has a complement T̃ ≅ 𝕋, and all complements are conjugate. Lift any monomial w ∈ N_{Δ_SL}(𝕋) to L₀ and correct the lift by an element of the preimage so that it normalises T̃. Hence the T̃-weights of every sort form an S_n^k-stable set. T̃ is abelian of exponent dividing q − 1 and prime to p, so it is diagonalisable over F_q, with weights in X := ⊕_b (ℤ/(q−1))^n/diag.

**Step 3 (all weights are sparse).** For μ in one block of X, let t(μ) = n − (largest multiplicity of a coordinate value).
- If 1 ≤ t < n/2, the most frequent value is unique and the S_n-orbit has size at least C(n, t) ≥ 2^t.
- If t ≥ n/2, every value class has size at most n/2. Accumulate classes until the total reaches ⌈n/4⌉; the total then lies in [⌈n/4⌉, n − ⌈n/4⌉]. So the orbit in ℤ^n-coordinates has size at least C(n, ⌈n/4⌉) ≥ 2^{n/2}. Passing to the quotient by the diagonal divides by at most q − 1.

By (★b) every sort has dimension d < 2^{n/2}/q. Hence every weight μ of a sort has t_b(μ) < n/2 and t_b(μ) ≤ log₂ d in every block b. For such μ put f^{(b)}(μ) := μ_{b,1} − mode(μ_b), which is well defined modulo the diagonal.

*Lemma A (mod q − 1).* If μ₁ + … + μ_r = 0 and Σ_i t_b(μ_i) < n, then Σ_i f^{(b)}(μ_i) = 0. *Proof:* some coordinate j₀ has every μ_i equal to its mode there; compare coordinate j₀ with coordinate 1. ∎

Every explicit component is T̃-invariant, so each of its nonzero weight components has weights summing to 0 (dual sorts carry negated weights). By (★a), Σ t_b ≤ Σ log₂ d_i < n.

**Step 4 (the grading element).** Define g_λ^{(b)} ∈ ∏ GL(sorts) to act on each T̃-weight space of weight μ by λ^{f^{(b)}(μ)}. It is F_q-rational. By Lemma A it fixes every explicit component, so g_λ^{(b)} ∈ S.

Its action on copy sorts is computed as follows. Take a sort U carrying mode m of a forward slot j in block b′. On U, T̃ acts by (u_j)_m t (u_j)_m^{−1}·α(t), where α is a character recording the Z₀-component. So the weights of U are {e_i^{(b′)} + α : i ≤ n}, or their negatives on a dualised mode. S_n^k-stability of this n-element set forces α = 0 for n ≥ 3: σα − α would have to equal e_{π(i)} − e_i for every i, which is impossible unless it is 0, and the S_n-invariants of (ℤ/(q−1))^n/diag vanish. Hence
- g_λ^{(b)} acts on U as (u_j)_m δ(λ) (u_j)_m^{−1} if b′ = b, since f(e_i) = δ_{i1}, the mode of e_i being 0;
- it acts as the identity if b′ ≠ b.

The same holds for backward slots, with β, and inactive copy sorts get weight 0. So ρ(g_λ^{(b)}, 1) is δ_b(λ) transported to block b and 1 elsewhere, as required in Step 1. ∎

**Remarks.**
1. Where each hypothesis enters. (★a) and (★b) are used only in Step 3 and in the rank bound of Step 2(b). n ≥ 5 avoids the Landazuri–Seitz and Schur-multiplier exceptions, which all have n ≤ 4. The threshold is consistent with the exponential gadgets: the exterior volume gadget and its C(n, ⌈n/r⌉) optimisation violate (★) exactly.
2. Strength. Step 2 is what is new relative to the earlier fixed-gadget theorems. Those assumed either that the stabiliser's identity component maps onto SL_n, or that the kernel over the torus is prime to q − 1. The Frattini-minimal subgroup L₀ forces the second condition whenever the sorts are subexponential, because a non-split ℓ-part would have to carry a nontrivial SL_n(q)-module of dimension ≥ q^{n−1} − 1 (Landazuri–Seitz) or a Schur multiplier. The spin double cover is the model example: it is exactly the kind of non-split torus preimage that costs exponential dimension.

## 9. Update 2: nonlinear copies in both directions (question (2) of the README)

Theorem A′ covered nonlinear copies F(T′) only in direction-consistent queries. Here both directions and (F(T′), F(T′)) pairs are allowed, under three hypotheses on the functors used.

- (H1) Each F_j is a polynomial functor in each mode, of degree D ≤ n/16 per mode (Frobenius twists allowed), and every copy sort has dimension below 2^{n/2}/q.
- (H2) F_j is nondegenerate: its kernel on SL_n(q)^3, restricted to each mode it involves, is central.
- (H3) F_j(T) has clean symmetry: Stab(F_j(T)) = C_j·Ω_j, with C_j consisting of scalars on each sort and Ω_j a finite group commuting with F_j(G). (Example: the coordinate swap for T ⊗ T, provided T ⊗ T has no further symmetries. This is checked for no particular T and is a hypothesis.)

**Proposition 3″.** Under (H1)–(H3), for T with central Aut(T), every query restricted to a coset g′Σ is either constant or true with probability at most M·ε, where M = ∏_j |Ω_j|.

*Proof.* Split the event over the choice of ω ∈ ∏ Ω_j. Because ω commutes with F(G), forward slots read F(u′g′)·F(s)·(constant), backward slots read (constant)·F(s)^{−1}·(constant), and (F(T′), F(T′)) slots read F(u′g′s)ωF(s)^{−1}F(g′)^{−1}F(u)^{−1} = constant, which is inactive. Right constants are absorbed into a conjugate subgroup, slotwise. By (H2), F_j(SL^{modes}) is a central quotient of SL_n(q)^{k_j}, so after passing to PSL each slot splits into sub-slots (j, m), one for each mode involved. Proposition 3 then applies verbatim with sub-slots in place of slots:
- Case B1 uses "every proper subgroup of PSL_n(q)^k has index ≥ m_n";
- Case B2 is Goursat–Scott over sub-slots, where a mixed block is the relation κ(ȳ)ūȳ = d̄ in PSL_n(q), so Lemma 2 applies;
- compatible blocks go through NZ/N as before.

A constantly true sub-event makes the union constantly true. Otherwise the union has probability at most Mε. ∎

**Theorem A″ and G″.** Theorem A, Corollaries B and C hold for such queries with ε replaced by Mε. If moreover the explicit part satisfies (★), the query is not a charge query.

*Proof of G″.* Fix a sub-event that is constantly true on g′Σ (one exists if Mε < 1). Run Steps 1–4 with F_j(s) in place of s. Δ_SL becomes a central quotient of SL_n(q)^k, and in Step 2(c), L₀/K′ is a quotient of the universal cover SL_n(q)^k. So the image of the torus of SL_n(q)^k still lifts by Schur–Zassenhaus, with characters in a sublattice of X.

On a copy sort of F_j the T̃-weights are W_{F_j} + α. Weights of a polynomial functor have support at most D, so their mode is 0 and f^{(b)} equals the first coordinate, which is exactly the exponent of λ in F_j(δ_b(λ)). Here α need not vanish (over F₃ the weight set of V ⊗ V has nonzero periods). However, t(α) ≤ log₂ d + D by subadditivity of t, and α(T̃) ⊆ C_j gives α₁ + α₂ + α₃ = 0. So Lemma A shows that the correction (λ^{f(α_m)})_m lies in C_j. Hence ρ(g_λ) ∈ F_j(δ)·C_j on every copy, which is what the transfer needs. ∎

Weakest point: (H3) is a hypothesis on F(T), not a theorem. Queries using F with large per-mode degree, or with exotic symmetries of F(T), remain outside.

## 10. Update 2: conjugation slots and the two hinges (question (3) of the README)

The hinges in this question's literature are involution search in Aut(T) and mod-2 counting-to-decision. They are computational statements about a general T. In model S, T is known to the algorithm, which is unbounded, so Aut(T), its Sylow 2-subgroups and det(Aut T) are free. The in-model question for non-central Aut(T) = A is only whether queries learn det(g₀) modulo det(A). Two facts about the slots of conjugation type, s ↦ x·s a s^{−1}·y with a ∈ A non-central, which arise from (T′, T′) pairs:

**Lemma G4 (one conjugation slot).** Let a ∈ GL_n(q), let G* = ⟨SL_n(q), a⟩, let H < SL_n(q) and x ∈ GL_n(q). For s uniform in SL_n(q),

  Pr[s a s^{−1} ∈ xH] ≤ 1/[SL_n(q) : H] + max_χ |χ(a)|/χ(1),

where χ runs over the irreducible characters of G* that are nontrivial on SL_n(q).

*Proof.* As s runs over SL_n(q), s a s^{−1} runs uniformly over the G*-class C of a. Moreover s a s^{−1} ∈ xH exactly when it maps the point H of G*/H to xH. The class sum acts on the permutation module ℂ[G*/H] as Σ_χ (|C|χ(a)/χ(1))·E_χ, with E_χ the isotypic projections. Since |(E_χ)_{o,o′}| ≤ (E_χ)_{o,o} = m_χ χ(1)/[G* : H], the (o, o′) entry is at most |C|·Σ_χ m_χ |χ(a)|/[G* : H]. The characters trivial on SL_n(q) contribute [G* : SL_n(q)]/[G* : H] = 1/[SL_n(q) : H]. The others are bounded by the maximum ratio, because Σ m_χ χ(1) = [G* : H]. ∎

So a conjugation slot whose element has small character ratios behaves like an active slot of Proposition 3, and Landazuri–Seitz gives χ(1) ≥ q^{n−1} − 1. In contrast, coset-by-coset (fixed a) the dichotomy is **false**. Take a a reflection and H the stabiliser of a line ℓ: then Pr[s a s^{−1} ∈ H] ≈ 1/q, because the fixed hyperplane contains ℓ with probability about 1/q. In every example we checked, this sub-event is masked in the union over A by the identity branch, which makes the union constant. Whether the union is always constant or rare is the precise open form of the conjugation hinge in model S:

> **Open (conjugation dichotomy).** For every T and every structure query satisfying (★), is the event, restricted to a coset g′Σ, either constant or of probability at most poly(N)·(ε + max over non-central a ∈ Aut(T) of the character ratio of a)?

A positive answer, together with the transfer of Theorem G, would extend Corollary G1 to every T whose non-central automorphisms have small character ratios. Mod-2 counting is outside model S by design: a parity of exponentially many query answers is not a bounded number of queries. Theorem G controls each answer only up to an error of ε, so it says nothing about such parities.

## 11. Update 2: audit of the two weakest steps

- **Lemma 2, type II with a field twist.** Re-derived. From w(y^{(φ)})^{−T}w^{−1}uy = d, apply both sides to e₁. This gives the covector identity m′ᵀy = ((w^{−1}up)^{(φ^{−1})})ᵀ with m′ = (w^{−1}de₁)^{(φ^{−1})} ≠ 0. Conditioned on p = ye₁, the covector m′ᵀy is uniform on a Stab(e₁)-orbit of size q^{n−1} (if m′ᵀp ≠ 0) or q^{n−1} − 1 (if m′ᵀp = 0), because uniform measure on a group pushes forward to uniform measure on an orbit. The bound holds. The classification step is sound: an automorphism of SL_n(q) inducing the identity on PSL_n(q) has the form y ↦ y·z(y) with z a homomorphism to the centre, hence trivial because SL_n(q) is perfect.
- **Proposition 3, Case B2.** Re-derived. In the mixed case the constants u, d lie in SL_n(q), and the automorphism σ coming from Goursat may contain a field automorphism; Lemma 2 covers both. In the compatible case NZ = P_F × P_B, because no block mixes directions. Hence (Θ_F(s), 1) ∈ NZ, and the two homomorphisms Σ → NZ/N, which is abelian, vanish. The event reduces to [p ∈ N].
- No correction is needed.

## 12. Update 3: non-central automorphism groups, clean symmetry, audit of Step 2(b), coordinate models

Status of this section: informal, written proof, not independently audited. Items marked (sketch) are argued at sketch level only.

### 12.1 Audit of Theorem G, Step 2(b): holds

- R = O_ℓ(K₀) is characteristic in the normal subgroup K₀, so L₀ acts on R/Φ(R). R acts trivially (inner automorphisms of an ℓ-group are trivial on its Frattini quotient), and O_ℓ′(K₀) centralises R, so the action factors through L₀/K₀ ≅ SL_n(q)^k.
- The dimension bound log_ℓ|R| ≤ (Σd_i² + 2r)log₂q ≤ N²log₂q < q^{n−1} − 1 is correct under (★b).
- Landazuri–Seitz: every nontrivial irreducible representation of SL_n(q) in characteristic ℓ ≠ p has degree ≥ q^{n−1} − 1 for n ≥ 3, with exceptions (n, q) ∈ {(3,2), (3,4), (4,2), (4,3)}; n ≥ 5 avoids them. Irreducibles of SL_n(q)^k over the algebraic closure are outer tensor products, and an F_ℓ-irreducible nontrivial module has a nontrivial constituent over the closure, so the bound passes to F_ℓ-modules of the product.
- "All composition factors trivial ⇒ ℓ-part central": the image of the perfect group in GL(R/Φ(R)) stabilises a flag with trivial factors, so it is unipotent, hence an ℓ-group, hence nilpotent and perfect, hence trivial. By Burnside the kernel of Aut(R) → Aut(R/Φ(R)) is an ℓ-group, so the image of L₀ in Aut(R) is a perfect ℓ-group, hence trivial. Sound.
- Step 2(c) (Schur multiplier of SL_n(q) trivial for n ≥ 5; Künneth for perfect factors) and 2(d) (Schur–Zassenhaus, conjugacy of complements, Weyl-stable weights) are sound.

**Minor correction (Step 4).** The sentence "S_n^k-stability of this n-element set forces α = 0 for n ≥ 3" is false as stated for (n, q) = (4, 3) (e₁ + e₂ ≡ e₃ + e₄ modulo 2 and the diagonal, so τ = (12)(34) gives constant differences e_{τ(i)} − e_i) and for (n, q) = (3, 4) (the 3-cycle: e₂ − e₁ ≡ e₃ − e₂ ≡ e₁ − e₃ modulo 3 and the diagonal). For n ≥ 5 the argument is correct: equal values e_{τ(i)} − e_i for all i force τ = id (a coordinate outside the supports kills the diagonal term), so wα = α for all w, and the S_n-invariants of (ℤ/(q−1))^n/diag vanish. Theorem G assumes n ≥ 5, so it is unaffected.

### 12.2 Non-central Aut(T): branch decomposition and a barrier for nearly rigid tensors

Let A = Aut(T) be arbitrary and Z₀ = A ∩ Z₃ its central part. In Section 2 the constraint of a copy pair is γ_(j) ∈ x_j(g₀)·A. Writing A as a union of [A : Z₀] cosets aZ₀:
- forward (T, T′): u′g₀aZ₀u^{−1} is a forward slot with u replaced by u a^{−1};
- backward (T′, T): u′aZ₀g₀^{−1}u^{−1} is a backward slot with u′ replaced by u′a;
- (T′, T′): u′g₀aZ₀g₀^{−1}u^{−1} is inactive if a is central and a *conjugation slot* s ↦ s a s^{−1} otherwise.

So the event is a union over at most [A : Z₀]^r branches, and every branch of a query without (T′, T′) pairs is an event of the central type of Section 2 (the algebra of Sections 2–4 and the proof of Theorem G use only that Z₀ is a central group of scalar triples).

**Theorem M1 (conjugation-free queries, any T).** Let n ≥ 5, q ≥ 3, T arbitrary with det(Aut T) ≠ (F^×)³. Consider algorithms in model S whose queries satisfy (★), have at most R copies, and contain no (T′, T′) copy pair. If such an algorithm decides TI_SL with error ≤ 1/3 on all pairs (T, g₀T), it makes Q ≥ q^{n−1}/(12·gcd(n, q−1)·[A : Z₀]^R) queries.

*Proof.* Fake oracle: answer YES on coset g′Σ iff some branch is constantly true there. By Proposition 3 every other branch has probability ≤ ε, so the error per query is ≤ [A : Z₀]^R ε. By Theorem G applied to the branch, a branch constantly true on one coset is true on all of G, so the fake answer does not depend on the coset. Take c with det c ∉ det A; D₀ uniform on ΣA and D₁ uniform on cΣA are right-Σ-invariant, so Corollary B's argument gives 2Q[A : Z₀]^R ε ≥ 1/3. ∎

So Corollary G1 extends from strongly rigid T to every T with a small non-central part, for conjugation-free queries.

**Conjugation branches.** (sketch) If a branch containing a conjugation slot is constantly true on a coset, then (i) the slot's projection of N is all of SL_n(q), since the elements y a y^{−1}a^{−1} generate a non-central normal subgroup; (ii) the slot is not diagonally coupled to a forward or backward slot of the same mode, since y ∈ C_SL(a) would force y central, while C_SL(a) ⊇ F[a]^× ∩ SL is non-central; nor to a slot of another mode. So the slot is free or coupled only to compatible conjugation slots. A full transfer (Theorem G for such branches) is not written out here. Non-constant conjugation branches whose slot projection is proper are bounded only by Lemma G4: 1/m_n plus a character ratio of a, which can be of order 1/q (homologies, transvections). So for fixed q the union bound is useless there, and the conjugation dichotomy stays **open** in its fixed-q form. Over growing fields (character ratio → 0) a weaker barrier follows once the ratio bound is made explicit; that step is not done here.

### 12.3 The literal dichotomy is false; the exact single-copy law; charge reading through unions

**Example (constant-or-rare fails, even without conjugation).** Let H = ⟨e₁, …, e_{n−1}⟩ and T_H = (Σ_{i<n} e_i ⊗ e_i) ⊗ e_n. Its automorphisms (a₁, a₂, a₃) satisfy a₁, a₂ ∈ Stab(H), a₂|_H = κ·a₁|_H^{−T}, a₃e_n = κ^{−1}e_n, so the mode-1 projection is the full hyperplane stabiliser. Take the query X = (T; ℓ), X′ = (T′; ℓ) with a line mark ℓ ⊄ H in mode 1. The event is g₀^{−1}ℓ ⊄ H, which has probability 1 − m_{n−1}/m_n ≈ 1 − 1/q on every coset and is not constant. (det Aut(T_H) is everything, so TI_SL is trivial on T_H; the example refutes the dichotomy, not the barrier. The same T with the pattern (T′; ℓ) versus (T′; ℓ′) gives a pure-conjugation example with probability ≈ 1 − 2/q.) T_H contains transvections, whose character ratios are about 1/q, so the open form with a loss of poly(N)·(character ratio) is not refuted. That form is vacuous for fixed q, though.

**Proposition M2 (exact law for one forward copy, any T).** Let the query be (T, D) versus (T′, D′) with explicit data D, D′ on the input and auxiliary sorts. Let J ≤ G be the projection of the stabiliser of D, and y₀ an element carrying D to D′. Then for g₀ uniform on a coset with det g₀ = δ,

  Pr[event] = c · 1[δ ∈ det(y₀)·det J·det A],  c = |J∩Σ|·|A∩Σ|·|det J ∩ det A| / (|J∩A|·|Σ|).

*Proof.* The event is g₀ ∈ y₀JA. Every element of JA has exactly |J∩A| representations ja, so the count of elements with determinant δ is Σ over (ε, ε′) ∈ det J × det A with εε′ = δ/det y₀ of |J∩Σ||A∩Σ|, divided by |J∩A|. ∎

**Consequences.**
1. The coset dependence of a one-copy query is only through the subgroup det J·det A. Replacing T′ by sT′ with s random in Σ (an allowed copy) makes the answer a fresh sample with probability p(det g₀). So if det J ⊆ det A ≠ (F^×)³ and c ≥ 1/poly, then O(1/c) one-sided queries decide TI_SL on that T. This is a **genuine charge-reading pattern**, and a real (randomised) reduction for such T. An exact factorisation (J∩Σ)(A∩Σ) = Σ gives c = 1 and one deterministic query.
2. If J∩Σ = Σ, Theorem G gives det J = (F^×)³, so no charge is read. Otherwise [Σ : J∩Σ] ≥ m_n (Lemma 1), so c ≤ |A∩Σ|/m_n. **A charge-reading single-copy query requires |Aut(T) ∩ Σ| ≥ c·m_n ≈ c·q^{n−1}.** Such reductions can only work on tensors with large symmetry groups.
3. Candidate: n even, J = Sp(ω) in a mode (det J trivial there; ω has ambient dimension n² < 2^n), with A∩Σ containing a line-stabiliser complement (SL_n = Sp_n·P₁, since Sp is transitive on lines). Checked on e₁ ⊗ I_n, where det A = {(x, y, z) : yz ∈ F^{×n}} is proper. The modes-(2,3) part of A∩Σ is a twisted diagonal {(b, ζb^{−T})}. A complement must act transitively on M = bc^T by M ↦ j₂Mj₃^T, and this needs a factorisation SL = H₂H₃ with both det-restricted factors realised by small data. Sp·Sp and O·O have about q^{n/2} double cosets, so c is exponentially small. Sp·P₁ needs a small structure with stabiliser containing P₁∩SL and restricted determinant; we expect the Theorem G grading argument (Weyl group S_{n−1}) to exclude this, but have not proved it. **Status: no tensor with det A proper and a polynomial-density charge-reading union query is known; the criterion above is exact for single forward copies.**

**Proposition M3 (pure conjugation queries).** If no copy of T occurs, the event depends on g₀ only through Aut(T′) = g₀Ag₀^{−1}. Hence the answer is invariant under g₀ ↦ g₀ν for ν ∈ N_G(A), and the coset probabilities are invariant under δ ↦ δ·det N_G(A) ⊇ δ·det(A)·(F^{×n})³. Moreover, either D′ ∈ H_aux·D (the event is identically true), or Pr ≤ |Ā|/ℓ, where Ā is the image of A on the data and ℓ is the length of the suborbit of D′ under the stabiliser of D. Non-rare cases need short suborbits, that is, D′ a scalar shift of D, where the probability is a fixed-point ratio. *Proof.* The constraints read γ_(j) ∈ u′_j Aut(T′) u_j^{−1}. For the bound, the event is s·D′ ∈ (A × H_aux)·s·D, and for each a the pairs (sD, sD′) are uniform on one orbital. ∎ On strongly rigid T such queries are constant (Aut(T′) = Z₀).

### 12.4 Hypothesis (H3)

- **(H3) holds for split tensor powers.** Let F(T) = T^{⊗k}, or more generally T^{⊗k} ⊗ (fixed tensors), with each factor of T on its own n-dimensional sorts and the group of sorts G^k. Then Stab(F(T)) = {(h_i) : h_iT = λ_iT, ∏λ_i = 1}, because a decomposable tensor determines its factors up to scalars. For strongly rigid T, h·T ∈ F^×T forces h ∈ Z₃, so the stabiliser consists of scalars on each sort: Ω is trivial and (H3) holds. Proved for every strongly rigid T.
- **(H3) is needed only for (F(T′), F(T′)) pairs.** With Ω_j = Stab(F_j(T))/C_j any finite group (not necessarily commuting with F(G)), forward and backward pairs split into |Ω_j| branches that are forward or backward slots with constants: x = F(u′)F(g₀)ωC F(u)^{−1}, or the backward analogue. The proofs of Proposition 3″ and Theorem G″ go through branch by branch (sketch; the Step 4 conjugator becomes F(u)ω^{−1}, and the weights are unchanged). Only (F(T′), F(T′)) pairs produce F(s)ωF(s)^{−1}, a conjugation slot unless ω commutes with F(G). So failure of (H3) is exactly the conjugation problem of 12.2–12.3.
- **Merged sorts** (Kronecker squares on V⊗V with GL(V⊗V), Schur-functor sorts S_λV). Here GL(sorts) is much larger than F(G), and (H3) is a genuine symmetry-rigidity question. It fails for non-rigid T: for the unit tensor, ⟨n⟩ ⊠ ⟨n⟩ = ⟨n²⟩ has stabiliser S_{n²} ⋉ torus. For strongly rigid T it is **open**; no failure was found.

### 12.5 A model with coordinate evaluation (S+)

- **No unconditional barrier for full coordinate access.** TI_SL ∈ NP, so if P = NP then TI_SL ∈ P ⊆ P^{TI}. Any proof that no polynomial-time algorithm with unrestricted access to the coordinates of T′ and a TI oracle decides TI_SL would therefore prove P ≠ NP. Restrictions on the computation are necessary.
- **Lemma M4 (degree < q means algebraic).** Let f: F_q^N → F_q be a polynomial of degree < q in each variable with f(gT) = χ(g)f(T) for all g ∈ G(F_q) and T. Then χ = ∏det(g_i)^{k_i}, the identity holds as a polynomial identity, so f is an algebraic semi-invariant, and n·k_i = deg f for all i. The same holds for covariants Φ with Φ(gT) = ρ(g)Φ(T), ρ algebraic: Φ is an algebraic covariant, and Φ(T′) = F_Φ(g₀)Φ(T) is a nonlinear copy. *Proof.* A polynomial of degree < q in each variable that vanishes on all F_q-points is zero; compare degrees in the entries of each g_i. ∎
- **Model S+_alg(D).** Structure queries as in model S, plus polynomially many evaluations on T′ of F_q-equivariant polynomial maps of per-variable degree < q and per-mode degree ≤ D: semi-invariants (branching on values) and covariants (values placed as explicit components on sorts of dimension < 2^{n/2}/q).
- **Theorem M5.** Let n ≥ 8, D ≤ n/16, T strongly rigid, and γ = gcd(n, q−1) > 1. Any algorithm in S+_alg(D) whose queries satisfy (★) and contain no pair (Φ(T′), Φ(T′)) of covariant copies needs q^{n−1}/(poly(n)·M) queries to decide TI_SL. Here M bounds |Stab(Φ(T))/C| over the covariants used. *Proof.* By Lemma M4 a nonvanishing semi-invariant has weight (d₁d₂d₃)^k, since χ must be trivial on Aut(T)(F̄) ⊇ {xyz = 1}. Take c = (diag(λ,1,…), diag(λ^{−1},1,…), I) with λ ∉ F^{×γ}. Then det c has coordinate product 1 and det c ∉ det A, so semi-invariant values coincide on D₀ = ΣA and D₁ = cΣA. Covariant copies are forward or backward nonlinear copies, handled branch by branch as in 12.4 by Theorems A″ and G″. ∎ (sketch-level through the branchwise G″.) For γ = 1 the barrier must fail on classes where a semi-invariant of weight coprime to q − 1 is nonvanishing; this matches the conditional reduction for gcd(n, q−1) = 1 in the rigid-charge-splitting results recorded earlier in this project. So S+_alg sees exactly the geometric part, and the Kummer part needs evaluations of degree ≥ q (Frobenius-dependent functions) or both-sided covariant copies.

### 12.6 What remains

1. The conjugation dichotomy for fixed q: non-constant conjugation branches with proper slot projection (Lemma G4 gives only about 1/q).
2. A tensor with det A proper and a polynomial-density factorisation (J∩Σ)(A∩Σ) of Σ with det J ⊆ det A; by 12.3 this would be a genuine reduction on that tensor. It needs |Aut T| ≳ q^{n−1}.
3. (H3) for merged sorts (Kronecker, Schur) on strongly rigid T.
4. In S+: evaluations of degree ≥ q, and both-sided covariant copies.
