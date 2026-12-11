# Proofs — Andrews–Curtis moves in the fidelity hierarchy

Informal, not independently audited.

## 0. Conventions

F_n is the free group on x_1,…,x_n. Following Lackenby (arXiv 2606.06122, §6), a balanced presentation is an n-tuple P = (r_1,…,r_n) ∈ F_n^n of free-group elements, so free cancellation (Lackenby's move (0)) is built in. The AC moves are:

- (1) r_i ↦ r_i^{−1};
- (2) r_i ↦ r_i r_j (j ≠ i);
- (3) r_i ↦ x_j^{±1} r_i x_j^{∓1};
- (P) permutations of the r_i. Lackenby treats relators as an unordered set; including permutations is the same thing.

Each move is a bijection of F_n^n, and its inverse is a composite of moves. For (2), the inverse r_i ↦ r_i r_j^{−1} is (1) on r_j, then (2), then (1) on r_j. Let 𝒜_n ≤ Sym(F_n^n) be the group they generate. Then AC-equivalence is the orbit relation of 𝒜_n. Let E = E_n = (x_1,…,x_n), and let BT_n ⊆ F_n^n be the set of tuples whose normal closure N(P) is F_n, i.e. the balanced presentations of the trivial group. Every move preserves N(P), so 𝒜_n preserves N(P) and BT_n. Conjugating a single r_i by an arbitrary word w is a composite of moves (3), and so is conjugating every r_i by w.

Fidelity notions are those of the foundations package of this series. An enriched problem (X,S) assigns to each instance a c.e.-presented simplicial set S(x). A reduction f is fidelity n (pointwise) if τ_{≤n}S(x) ≃ τ_{≤n}T(f x) for all x. A tier-n invariant is a function of the equivalence class of τ_{≤n}S(x). "Structured" means the same with a fixed diagram shape (group actions, Galois actions), truncated objectwise.

## 1. The enriched AC problem and the homotopy target (Row 1)

Let Γ_n be the Schreier graph of the action. Its vertices are F_n^n, and it has one edge from P to m(P) for each generating move m (self-loops allowed). Define:

- **AC^path**: instance P ∈ F_n^n, and S(P) = the space of paths in |Γ_n| from P to E (a c.e.-presented simplicial set, for example the singular complex restricted to edge-paths, or Kan's Ex^∞ of the edge-path model).
- **HOM**: instance P, and T(P) = the space of null-homotopies of id_{K_P}, where K_P is the presentation complex (paths in Map(K_P,K_P) from the identity to the subspace of constant maps).

**Proposition 1.1.** (a) Each S(P) is homotopy discrete. It is empty if P ∉ 𝒜_n·E. Otherwise π₀S(P) is a torsor for π₁(|Γ_n|,E), and that group is infinite.
(b) T(P) is nonempty iff K_P is contractible, i.e. iff P ∈ BT_n. In that case T(P) is contractible.
(c) The identity map of instances, viewed as a reduction AC^path → HOM restricted to BT_n, is never fidelity 0. It is fidelity −1 iff every P ∈ BT_n is AC-trivial (ACC with n generators). On all balanced presentations it is fidelity −1 iff ACC holds with n generators.
(d) For every n ∈ {−1,0,1,…,∞} and every tier-n invariant I of HOM (structured or not, for instance with any group acting compatibly), I(T(P)) takes the same value for all P ∈ BT_n.

*Proof.* (a) |Γ_n| is a 1-dimensional CW complex, so each component is a K(F,1) with F free. The space of paths between two points of such a space has π_k = π_{k+1} = 0 for k ≥ 1 on each component, and its π₀ is the set of homotopy classes of paths, a torsor for π₁ at the endpoint. At E the move "conjugate r_1 by x_1" fixes E, because x_1 x_1 x_1^{−1} = x_1. So it is a self-loop edge at E, and a self-loop edge of a graph has infinite order in π₁.
(b) A complex has a null-homotopy of its identity iff it is contractible. K_P is a 2-complex with π₁ = F_n/N(P), and when P is balanced with N(P) = F_n we have H₂(K_P) = 0 (Euler characteristic 1 and H₁ = 0, with H₂ free), so K_P is contractible by Whitehead and Hurewicz. Conversely, if K_P is contractible then π₁ = 1. If K is contractible then Map(K,K) is contractible and so is its subspace of constant maps (≅ K). Hence the space of paths from id to that subspace is contractible.
(c) For P ∈ BT_n, T(P) ≃ ∗, while S(P) is either empty or has infinitely many components. So τ_{≤0} never agrees, and τ_{≤−1} agrees iff S(P) ≠ ∅, i.e. iff P is AC-trivial. Off BT_n both sides are empty.
(d) By (b), τ_{≤n}T(P) is the contractible object for all P ∈ BT_n. With a structure diagram, a contractible-valued diagram is still terminal objectwise, provided the structure acts on T(P) through the presentation complex, which for P ∈ BT_n is contractible. ∎

*Remark.* This is the case n = ∞ of the general blindness theorem of the foundations package: a yes-class certified by a tier-n condition makes every tier-≤n invariant of the certifying object constant on it. It is also a refinement of Result 5 of `AndrewsCurtisConjectureLogicalFormAndStatusOfAkThree`. The new point is (c): the natural reduction fails at tier 0 *unconditionally*, because the AC solution space has a large symmetry group. So even under ACC, the homotopy bridge is fidelity exactly −1.

## 2. Normality lemma (Row 2)

Aut(F_n) acts on F_n^n componentwise: φ·(r_1,…,r_n) = (φ(r_1),…,φ(r_n)). These are Lackenby's Nielsen moves.

**Lemma 2.1.** (a) φ𝒜_nφ^{−1} = 𝒜_n for every φ ∈ Aut(F_n). (b) Aut(F_n)·E ⊆ 𝒜_n·E.

*Proof.* (a) Moves (1), (2) and (P) commute with φ, since φ is a homomorphism applied componentwise. For the move c_{i,j} : r_i ↦ x_j r_i x_j^{−1}, we get φ c_{i,j} φ^{−1}(r)_i = φ(x_j) r_i φ(x_j)^{−1}, with the other entries unchanged. This is conjugation of r_i by the word φ(x_j), a composite of moves (3). So φ maps generators of 𝒜_n into 𝒜_n, and applying the same argument to φ^{−1} gives equality.
(b) φ·E = (φ(x_1),…,φ(x_n)) is a basis of F_n. By Nielsen's theorem, any basis is obtained from (x_1,…,x_n) by elementary Nielsen transformations of the tuple: y_i ↦ y_i^{−1}, y_i ↦ y_i y_j, and permutations. These are exactly the AC moves (1), (2), (P) applied to the tuple. ∎

**Corollary 2.2.** Let 𝒬_n = ⟨𝒜_n, Aut(F_n)⟩. Then 𝒬_n = 𝒜_n·Aut(F_n), and 𝒬_n·P = 𝒜_n·Aut(F_n)·P. If Q·P = E for some Q ∈ 𝒬_n, then P ∈ 𝒜_n·E (Lackenby's Theorem 6.4).

*Proof.* The first two claims follow from normality. If aφP = E with a ∈ 𝒜_n and φ ∈ Aut(F_n), then P = φ^{−1}a^{−1}E = (φ^{−1}a^{−1}φ)(φ^{−1}E). This lies in 𝒜_n·𝒜_n·E = 𝒜_n·E, by Lemma 2.1(a) for the first factor and (b) for φ^{−1}E. ∎

This is the content of Lackenby's Lemma 6.5 and his proof of Theorem 6.4, organised as a normal-subgroup statement. The organisation gives Row 3 for free.

## 3. Out(F_n) acting on AC classes (Row 3)

Let 𝒞_n = BT_n/𝒜_n. By Lemma 2.1(a), φ(𝒜_nP) = 𝒜_n φ(P), and φ preserves BT_n because N(φP) = φ(N(P)). So Aut(F_n) acts on 𝒞_n. The inner automorphism ι_w acts on tuples as conjugation of every entry by w, which lies in 𝒜_n (§0), so Inn(F_n) acts trivially and Out(F_n) acts. By Lemma 2.1(b) it fixes [E]. By Corollary 2.2 the Q-class of P is ⋃_φ 𝒜_n φ(P), the union of the AC classes in the Out(F_n)-orbit of [P].

Hence the map "AC class ↦ Q class" (instance: P; target solution set: Q-paths to E; on the class problem, the quotient map 𝒞_n → 𝒞_n/Out(F_n)) is a bijection on π₀ iff Out(F_n) acts trivially on 𝒞_n. Under ACC, 𝒞_n is a point.

*Off BT_n the action can be nontrivial.* Take P = (x_1², x_2), a presentation of ℤ/2, and σ the swap of x_1 and x_2. Then σP = (x_2², x_1). The normal closures are N(P) = ker(F_2 → ℤ/2; x_1 ↦ 1, x_2 ↦ 0) and N(σP) = ker(x_1 ↦ 0, x_2 ↦ 1). They differ, and N is an AC invariant, so P and σP are not AC-equivalent, although they are Q-equivalent. On BT_n, N ≡ F_n, so this invariant is blind: a tier-0 blindness of the same type as Proposition 1.1(d).

## 4. The ladder of bridges (Row 4)

On instances P ∈ BT_n consider the solution notions

AC ⊆ Q ⊆ SAC ⊆ 3D ⊆ 4D ⊆ HOM

where Q allows Nielsen moves, SAC allows stabilisation (Lackenby's move (4)), 3D (resp. 4D) is the existence of a 3-deformation (resp. 4-deformation) from K_P to a point, and HOM is contractibility. Each inclusion is a reduction (identity on instances) that is at least one-sided at tier −1: a solution on the left gives one on the right.

- AC → Q: fidelity −1 on BT_n by Corollary 2.2. **PROVED** (Lackenby).
- Q → SAC: fidelity −1 iff every stably AC-trivial P ∈ BT_n is AC-trivial. **OPEN.** By Corollary 2.2 this equals "SAC-trivial ⇒ AC-trivial".
- SAC → 3D: by Wright (1975), recalled and not opened, the Q-transformations with stabilisation correspond to 3-deformations of presentation complexes. For the trivial group, Lackenby §2 states that the broader moves he considers reduce to stable AC moves. So this is a bijection on classes (fidelity 0 on the class problem). **Cited.**
- 3D → 4D: fidelity −1 iff every contractible presentation complex 3-deforms to a point. This is the generalised AC question. **OPEN.** By a theorem of Wall (formal deformations; recalled, not opened), simple-homotopy equivalent 2-complexes are 4-deformation equivalent, and Wh(1) = 0. So 4D is constant ("yes") on BT_n, like HOM.
- 4D → HOM: both are constant "yes" on BT_n. Every tier of HOM is constant (Prop. 1.1(d)).

The ladder is not the truncation ladder. Every step is at tier −1 or 0, and the only steps with content are open questions that are themselves tier −1 statements about the move groupoid.

## 5. The 4-dimensional handlebody bridge (Row 5)

Let Y_n = ♮^n (S¹×B³), with ∂Y_n = #^n (S¹×S²) and π₁(∂Y_n) = F_n. A *diagram* D is an oriented framed link L = L_1 ⊔ … ⊔ L_n ⊂ ∂Y_n together with arcs γ_i from a base point to L_i. Let N(D) be Y_n with 2-handles attached along L. Then π₁(N(D)) = F_n/⟨⟨r⟩⟩, where r_i ∈ F_n is the class of L_i based by γ_i. Put π(D) = (r_1,…,r_n). Changing the arcs conjugates the r_i, and reversing orientations inverts them. Both are AC moves, so the AC class [π(D)] depends only on the framed link.

**Lemma 5.1 (surjectivity).** Every P ∈ F_n^n equals π(D) for some D.
*Proof.* Represent each r_i by a loop in the 3-manifold ∂Y_n. By general position in dimension 3, finitely many loops can be perturbed to disjoint embeddings without changing their based homotopy classes (after adjusting the arcs). Choose any framings. ∎

**Lemma 5.2 (lifting).** Let D be a diagram and P → P′ an AC move with P = π(D) (up to moves (1), (3)). Then there is a diagram D′, equal to D or obtained from D by one 2-handle slide, with π(D′) = P′ up to moves (1), (3). In particular N(D′) ≅ N(D).
*Proof.* Moves (1), (3) and (P) need no change of D. For (2), r_i ↦ r_i r_j: slide the 2-handle on L_i over the one on L_j along a band b that runs from the base point of L_i back along γ_i and out along γ_j. By general position b misses the rest of L. The new attaching circle is the band sum of L_i with a framing push-off of L_j, and its based class is r_i·w r_j w^{−1}, where w is the word read along b relative to the arcs. Here w = 1. Handle slides do not change the diffeomorphism type. ∎

**Lemma 5.3 (a fibre with two different manifolds).** The fibre π^{−1}([E_1]) contains a diagram with N ≅ B⁴ (a cancelling 1-/2-handle pair) and a diagram with N ≅ W, Mazur's manifold, where W is S¹×B³ with one 2-handle attached along a knot in S¹×S² homotopic to S¹×pt (Mazur 1961). The boundary ∂W is not simply connected (Mazur), so W ≇ B⁴. For general n, the boundary sum with n − 1 cancelling pairs gives B⁴ and W in the fibre over [E_n].
*Proof.* In both diagrams the attaching circle represents a generator of π₁(S¹×S²) = ℤ, so π(D) = (x^{±1}), which is AC-equivalent to E_1. ∎

**Theorem 5.4.** Let J be any function of diagrams that is invariant under 2-handle slides and isotopy, for example any diffeomorphism invariant of N(D). Then the following are equivalent:
(i) J descends to presentations: J(D) = J(D′) whenever π(D) and π(D′) are AC-equivalent;
(ii) J is constant on each fibre π^{−1}([P]);
(iii) J = I∘π for an AC-invariant function I of presentations.
Every such J takes the same value on Mazur's manifold and on B⁴. In particular "the isomorphism type of π₁(∂N(D))" and "the diffeomorphism type of N(D)" do not descend.

*Proof.* (i) ⇒ (ii) is immediate. (ii) ⇒ (i): given an AC path P_0 = π(D) → … → P_k ∼ π(D′), use Lemma 5.2 to lift it step by step to diagrams D = D_0, …, D_k with J(D_k) = J(D) and π(D_k) ∼ P_k ∼ π(D′). Then D_k and D′ lie in one fibre, so J(D′) = J(D_k) = J(D). (i) ⇔ (iii) by Lemma 5.1. The last statement follows from Lemma 5.3. ∎

*Reading.* In fidelity terms, the "4-manifold bridge" P ↦ N(D) is not a reduction on presentations, because it depends on the framed link, which P does not determine. The invariants it supplies that do descend are exactly the AC invariants one had already, so it adds nothing. The invariants that could see exotic or non-standard thickenings (boundary fundamental group, smooth structure) do not descend: Mazur's manifold already lies over the standard presentation. This explains why statements such as Gompf's 1991 theorem that the Akbulut–Kirby homotopy 4-sphere is standard leave the AC status of AK(n) untouched. The opposite direction (handle trivialisations project to Q-moves with stabilisation) is a backward map, and we do not need it.

## 6. The 3-manifold bridge is one-sided (Row 6)

Let P ∈ BT_n be thickenable. Following Lackenby's proof of Theorem 6.3 (Guo's argument), the regular neighbourhood N(K_P) in a 3-manifold is a 3-ball by Perelman. Capping it gives S³ with a Heegaard splitting and meridian systems (D_1, D_2) that read off P. Waldhausen's Theorem 6.1 makes the splitting standard, and Lemma 6.2 gives a sequence of disc slides to the standard pair. Each slide maps to AC moves (slides of D_2) or Nielsen moves (slides of D_1). Corollary 2.2 (Lackenby's Theorem 6.4) then converts the resulting Q-path into an AC path, effectively: the proof of Lemma 2.1 is constructive.

So the bridge provides an *effective backward map* Φ_P : {disc-slide sequences for (D_1,D_2)} → {AC paths from P to E}. This is the one-sided, Weihrauch-direction notion at tier −1, not an equivalence. The following properties hold.

- Its domain is the thickenable presentations. By Lackenby's Theorem 1.3 every presentation AC-equivalent to a thickenable one is AC-trivial. So the AC class of any counterexample to ACC is disjoint from the domain, and the bridge says nothing about any potential counterexample. A backward map can only transfer inhabitedness from target to source.
- Waldhausen's theorem gives no bound on the number of slides. Lackenby notes that the proof gives no information about AC(P). Φ is effective but carries no length information.
- Lackenby's Theorem 1.2 is a different bridge, through Pachner moves on triangulations of S³. It is again backward, but now with an explicit length distortion (double exponential in ℓ²).

## 7. A metric no-go (Row 7)

Write Δ(0) = 2 and Δ(m+1) = 2^{Δ(m)}. A tower of 2's of height h is then Δ(h−1).

**Inputs (opened).** Lackenby 2606.06122 Theorem 1.1 (Bridson; Lishak with other constants): for each n ≥ 4 and infinitely many ℓ, there is P_ℓ ∈ BT_n of length ≤ 24(ℓ+1) with SAC(P_ℓ) at least a tower of 2's of height ⌊log₂ ℓ⌋, so SAC(P_ℓ) ≥ Δ(⌊log₂ ℓ⌋ − 1). Lackenby Theorem 1.2: a thickenable balanced presentation of the trivial group of length ℓ has SAC ≤ 2^{2^{cℓ²}}, with c = 2·10⁶.

**Theorem 7.1.** Let β be a map from balanced presentations of the trivial group to thickenable ones. Let g, h be nondecreasing with d_SAC(P, β(P)) ≤ g(|P|) and |β(P)| ≤ h(|P|). Then for infinitely many ℓ,

g(24(ℓ+1)) + 2^{2^{c·h(24(ℓ+1))²}} ≥ Δ(⌊log₂ ℓ⌋ − 1).

Consequently, for no fixed k are both g and h bounded by T_k, the tower of height k with top argument m (T_0(m) = m, T_{k+1}(m) = 2^{T_k(m)}).

*Proof.* SAC is the distance to the standard presentation in the graph of stable moves, so SAC(P) ≤ d_SAC(P, β(P)) + SAC(β(P)) ≤ g(|P|) + 2^{2^{c h(|P|)²}}. Apply this to P_ℓ and use monotonicity with |P_ℓ| ≤ 24(ℓ+1).

For the consequence, suppose g, h ≤ T_k on [m_0, ∞). For large m, c·T_k(m)² ≤ T_{k+1}(m), so the left side is at most T_k(m) + T_{k+3}(m) ≤ T_{k+4}(m). With m = 24(ℓ+1) ≤ 2^ℓ (ℓ ≥ 8) this is ≤ T_{k+5}(ℓ). Let a(ℓ) be the least a with ℓ ≤ Δ(a). Then T_{k+5}(ℓ) ≤ Δ(k+5+a(ℓ)). Since a(ℓ) is the iterated logarithm, k + 5 + a(ℓ) < ⌊log₂ ℓ⌋ − 1 for all large ℓ, and Δ is increasing, so the inequality fails for all large ℓ. That contradicts "infinitely many ℓ". ∎

*Reading.* Lackenby observes that converting balanced presentations into thickenable ones "would require a vast number of" moves. Theorem 7.1 makes this exact, and it applies to the joint cost (number of moves, output size). In a length-filtered version of the fidelity hierarchy, where reductions carry a distortion function on solution lengths, the thickenable subproblem has elementary-distortion transfers to S³ triangulations, while BT_n admits no elementary-distortion map into it. That is a genuine separation, but on the length axis, not on the truncation axis.

## 8. Correction (Row 8)

Thickenable means that K_P embeds in some 3-manifold (Lackenby §1). The proofs of his Theorems 1.2 and 1.3 use Perelman's theorem, Pachner moves on triangulations of S³, and Waldhausen's theorem on Heegaard splittings of S³, all in dimension 3. A description of this as a "4-manifold bridge" is inaccurate. The 4-dimensional bridge is the one in §5, and it behaves differently: it is not even a function of P.

## 9. Assessment (Row 9)

- Where the hierarchy helps: it separates forward bridges (§1, §5: blind or ill-defined) from backward ones (§6: confirm only), and it locates AC classes at tier 0 of the move groupoid, below every geometric enrichment. Proposition 1.1(c) is a clean fidelity statement: the homotopy bridge is fidelity exactly −1 even if ACC holds.
- Where it does not: it produces no candidate invariant. Every quantitative result (Bridson, Lishak, Lackenby, Theorem 7.1) lives on the length filtration, which homotopy truncation ignores.
- Most likely weak point: Proposition 1.1(d) and §4 are close to restatements of known facts. The novelty is in the organisation and in Theorems 5.4 and 7.1, both elementary.
