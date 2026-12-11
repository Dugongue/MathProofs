# Fidelity reducibility: arithmetical complexity, degree lattices, uniformity, blindness — proofs

Status: informal, not independently audited.

Definitions (enriched problem, finite type, n-equivalence, pointwise/effective/natural fidelity-n reduction ≤ⁿ_pw, ≤ⁿ_eff, ≤ⁿ_nat, tier-n invariant, n-spectrum Spec_n) are those of the companion package FidelityHierarchyOfReductionsFoundations, §1. "Finite simplicial set" means finitely many non-degenerate simplices, given by a finite list. E_n denotes the relation "τ≤n A ≃ τ≤n B" on codes of finite simplicial sets.

---

## 1. n-equivalence of finite simplicial sets is Σ⁰₁

**Theorem 1.1.** For every n ∈ {−1, 0, 1, …, ∞}, E_n is a c.e. relation (Σ⁰₁), uniformly in n. Moreover, from any pair in E_n one can compute an explicit zigzag of computable simplicial maps between computably presented simplicial sets, each an n-equivalence, joining A to B. E_{−1} and E_0 are decidable; for every n ≥ 1 (including ∞), E_n is undecidable.

*Proof.* n = −1: A ≃₋₁ B iff both or neither are empty; decidable. n = 0: compute π₀ of a finite simplicial set (connected components of the 1-skeleton graph); decidable. n = ∞: homotopy equivalence of finite simplicial sets is Σ⁰₁ by the standard argument (after barycentric subdivision assume simplicial complexes; a homotopy equivalence is witnessed, by simplicial approximation, by simplicial maps Sd^k A → B, Sd^l B → A and simplicial homotopies on subdivided cylinders, all finite data, checkable).

Finite n ≥ 0. Replace A, B by their (n+1)-skeleta: the inclusion A^{(n+1)} → A is an n-equivalence (cellular approximation), so τ≤n A ≃ τ≤n A^{(n+1)}. After subdividing assume A, B are finite simplicial complexes of dimension ≤ n+1. Define the c.e.-presented complex

  B⁺ = B ∪ ⋃_φ Cone(φ),

where φ ranges over all simplicial maps φ: Sd^j ∂Δ^{n+2} → B (all j), and Cone(φ) is the simplicial cone on Sd^j ∂Δ^{n+2} glued along φ (formally the mapping cone of φ, a simplicial complex after one subdivision). The set of such φ is decidable, so B⁺ has a decidable set of simplices. Facts:
(i) B → B⁺ is an n-equivalence (attaching (n+2)-cells does not change π_k for k ≤ n);
(ii) π_{n+1}(B⁺) = 0 at every basepoint (every element of π_{n+1}(B, b), indeed every free homotopy class of maps S^{n+1} → B, is represented by some φ by simplicial approximation, and is killed by its cone; π_{n+1}(B⁺) is generated as a π₁-module by images of such classes since B⁺'s (n+1)-skeleton is B);
(iii) hence the map B⁺ → τ≤n B⁺ ≃ τ≤n B is (n+2)-connected, and by Whitehead's theorem the induced map [K, B⁺] → [K, τ≤n B] is a bijection for every CW complex K of dimension ≤ n+1 (and surjective for dimension n+2).

*Claim.* τ≤n A ≃ τ≤n B iff there exist: simplicial maps g: Sd^k A → B⁺ and h: Sd^l B → A⁺; extensions g⁺ of g over the finitely many cones of A⁺ met by h(Sd^l B) (after further subdivision) and h⁺ of h over the finitely many cones of B⁺ met by g(Sd^k A); and simplicial homotopies (on subdivided cylinders) h⁺∘g ≃ ι_A in A⁺ and g⁺∘h ≃ ι_B in B⁺, where ι is the canonical inclusion.

All items are finite data in decidably presented complexes, so existence is Σ⁰₁.

(⇐) g and h induce maps τ≤n A → τ≤n B → τ≤n A whose composites are homotopic to the identities (the homotopies live in complexes n-equivalent to A, B, mapping to τ≤n), so τ≤n g is an equivalence.
(⇒) Given an equivalence ψ: τ≤n A → τ≤n B, by (iii) (applied to K = A, dimension ≤ n+1) ψ∘(A → τ≤n A) is represented by a map A → B⁺, simplicial after subdivision; likewise for the inverse. Extensions over cones exist because the restriction of h to the base sphere of a cone of B⁺ is a map S^{n+1} → A⁺, null-homotopic by (ii). The required homotopies exist because h⁺∘g and ι_A agree in [A, τ≤n A] and, A having dimension ≤ n+1, the map [A, A⁺] → [A, τ≤n A] is injective by (iii); likewise for B. (The map A⁺ → τ≤n A is (n+2)-connected: isomorphism on π_k for k ≤ n+1, both sides having π_{n+1} = 0, and trivially surjective on π_{n+2}.) Simplicial approximation makes all maps and homotopies simplicial.

The zigzag claimed in the theorem is A ← Sd^k A^{(n+1)} → B⁺ ← B^{(n+1)} → B (last-vertex maps and inclusions), each an n-equivalence (g is one by (⇐)).

Undecidability for n ≥ 1. For a finite presentation P = ⟨x₁, …, x_g | r₁, …, r_r⟩ with r ≥ g (add trivial relators if necessary) let K_P be its presentation complex and Q the presentation ⟨x₁,…,x_g | x₁,…,x_g, 1, …, 1⟩ with r − g trivial relators, so K_Q ≃ ∨^{r−g} S². If π₁(K_P) = 1, then K_P is a simply connected finite 2-complex with H₁ = 0 and Euler characteristic 1 − g + r, so H₂(K_P) ≅ ℤ^{r−g} is free and, by Hurewicz and Whitehead, K_P ≃ ∨^{r−g} S² ≃ K_Q. If π₁(K_P) ≠ 1 then already τ≤1 K_P ≄ τ≤1 K_Q. So for every n ≥ 1, (K_P, K_Q) ∈ E_n ⟺ π₁(K_P) = 1, which is undecidable (Adian–Rabin). ∎

---

## 2. Finite type: spectrum characterisation, uniformity is free, Π⁰₂-completeness, degree lattices

**Theorem 2.1 (spectrum characterisation).** Let (X, S), (Y, T) be of finite type and n ∈ {−1, …, ∞}. The following are equivalent:
1. S ≤ⁿ_pw T;
2. Spec_n(S) ⊆ Spec_n(T);
3. S ≤ⁿ_eff T.

*Proof.* (3⇒1) trivial; (1⇒2) spectrum monotonicity. (2⇒3) Given x, dovetail over y ∈ Y and over candidate witnesses of Theorem 1.1 for (S(x), T(y)) ∈ E_n; by (2) the search halts; output f(x) = the first y found and the zigzag computed from the witness. ∎

**Corollary 2.2 (point 3 for finite type).** For finite-type problems, at the level of computability (no resource bounds), the pointwise/effective distinction is void at every level n. Separating them requires resource bounds, infinite (c.e.) presentations (§3), or naturality (Joyal's species, companion package Prop. 4.4).

**Theorem 2.3 (Π⁰₂-completeness).** Consider pairs (i, j) of indices of finite-type enriched problems (i.e. of total computable functions x ↦ code of a finite simplicial set; X = Y = ℕ). For every n ≥ 0, {(i, j) : S_i ≤ⁿ_pw S_j} is Π⁰₂-complete (as a promise problem on such indices; Π⁰₂ upper bound and Π⁰₂-hardness via indices of total families). For n = −1 it is a Boolean combination of Σ⁰₁ sets, hence Δ⁰₂.

*Proof.* Upper bound: by Theorem 2.1 the condition is ∀x ∃y (S_i(x), S_j(y)) ∈ E_n, which is Π⁰₂ by Theorem 1.1. Hardness: let S(x) be the discrete set with x points, and T_e(⟨y, s⟩) the discrete set with y points if φ_e(y) halts in at most s steps and with 0 points otherwise. Finite discrete sets have the same n-type iff they have the same cardinality, for every n ≥ 0. So Spec_n(S) = ℕ ⊆ Spec_n(T_e) iff φ_e(y) converges for every y ≥ 1; the map e ↦ (index of S, index of T_e) reduces (a shifted copy of) Tot to the relation, and Tot is Π⁰₂-complete. For n = −1, spectra are subsets of {∅, pt} and the condition is [∃x S(x) = ∅ ⇒ ∃y T(y) = ∅] ∧ [∃x S(x) ≠ ∅ ⇒ ∃y T(y) ≠ ∅]. ∎

So for finite type the fidelity-n reducibility relation is Π⁰₂, one quantifier below the naive Σ⁰₃ bound ∃e ∀x[…].

**Theorem 2.4 (degree lattices).** Let 𝔇_n be the partial order of finite-type enriched problems modulo mutual ≤ⁿ. Then 𝔇_n ≅ L(E_n), the lattice under inclusion of E_n-closed c.e. sets of codes of finite simplicial sets. In particular 𝔇_n is a distributive lattice with least element (the empty problem), greatest element (any problem realising every finite n-type), join = disjoint sum, meet = intersection of spectra, and its atoms are exactly the problems realising a single n-type.

*Proof.* By Theorem 2.1, S ↦ Spec_n(S) (closed under E_n, and c.e. since it is the E_n-closure of a computable range, E_n being c.e.) is an order embedding of 𝔇_n into L(E_n). Surjective: the empty set is the spectrum of the empty problem; a nonempty E_n-closed c.e. set A, enumerated as a computable sequence c₀, c₁, …, is the spectrum of X = ℕ, S(i) = c_i. Intersections of E_n-closed c.e. sets are E_n-closed c.e., unions likewise, so L(E_n) is a sublattice of the power set (distributive). An E_n-class [c] is c.e. (E_n is c.e.), and it is an atom. ∎

**Theorem 2.5.** 𝔇_0 ≅ 𝔇_∞^{disc} ≅ ℰ, the lattice of c.e. subsets of ℕ (here 𝔇_∞^{disc} is the discrete-problem part). 𝔇_{−1} is the four-element Boolean lattice.

*Proof.* E_0 is "same number of components", decidable, with classes indexed by ℕ via the computable map c ↦ |π₀c|; E_0-closed c.e. sets correspond bijectively to c.e. subsets of ℕ. For discrete problems all n-types are cardinalities. E_{−1} has two classes. ∎

**Theorem 2.6 (the level-1 lattice is not the level-0 lattice).** 𝔇_1 ≇ 𝔇_0. More precisely: in ℰ every atom has a complement, while in L(E_1) the atom [pt] (problems all of whose solution spaces are connected and simply connected) has no complement.

*Proof.* In ℰ the atom {k} has complement ℕ ∖ {k}, which is c.e. In L(E_n) an atom [c] has a complement iff there is an E_n-closed c.e. set B with B ∩ [c] = ∅ and B ∪ [c] = everything, i.e. iff the complement of [c] is c.e., i.e. (since [c] is c.e.) iff [c] is decidable. For n = 1, c = pt: [pt]_1 is the set of codes of finite simplicial sets that are connected and simply connected. If it were decidable, then applying it to presentation complexes K_P would decide triviality of finitely presented groups, contradicting Adian–Rabin. Lattice isomorphisms preserve atoms and complemented elements. ∎

**Remark 2.7 (n ≥ 2).** The same argument gives 𝔇_n ≇ 𝔇_0 for n ≥ 2 as soon as some single n-type class is undecidable. By the proof of Theorem 1.1 the class [∨^k S²]_n restricted to presentation complexes with r − g = k is undecidable whenever triviality is undecidable among presentations with fixed r − g = k; the standard Adian–Rabin construction, which from a fixed presentation with unsolvable word problem produces presentations P_w whose numbers of generators and relators do not depend on the word w, gives this. Label: PROVED MODULO that structural feature of the Adian–Rabin construction (not re-derived here).

**Remark 2.8 (what Theorem 2.1 means for the programme).** At the level of computability, finite-type fidelity reducibility is nothing but inclusion of spectra: the hierarchy of reductions collapses to a hierarchy of *sets of homotopy n-types*, and the only computability content is the complexity of E_n (decidable for n ≤ 0, Σ⁰₁-complete-type undecidable for n ≥ 1). The interesting cases are therefore resource-bounded (counting complexity: parsimonious vs Karp), c.e./infinite (Diophantine solution sets, §3–4), or structured/natural.

---

## 3. c.e. presentations: pointwise does not imply effective

**Theorem 3.1.** There are enriched problems S (finite type, discrete) and T (c.e.-presented, 1-dimensional, with decidable vertex sets) with
  S ≤^∞_pw T and S ≤^{−1}_eff T, but S ≰^0_eff T.

*Proof.* Let S(e) be the discrete set with e + 3 points. For an index e let G_e be the graph with vertex set {a, b} ∪ {d_s : s ∈ ℕ} and edges enumerated as follows, where "φ_e(e) halts at s₀" means its computation has length exactly s₀:
* for every s, if φ_e(e) has not halted within s steps, enumerate the edge d_s — a at stage s;
* if φ_e(e) halts at s₀, enumerate a — b, and d_s — d_{s+1} for every s ≥ s₀.
Let T(e) = G_e ⊔ {z₀, …, z_e} (e + 1 isolated vertices). Components of G_e: if φ_e(e) diverges, {a, d₀, d₁, …} (a star) and {b}; if it halts at s₀, {a, b, d₀, …, d_{s₀−1}} (a tree) and {d_{s₀}, d_{s₀+1}, …} (a ray). In all cases T(e) has exactly e + 3 components, each contractible, so T(e) ≃ S(e) and the identity is a pointwise fidelity-∞ reduction. Effective fidelity −1: map every point of S(e) to z₀ and every vertex of T(e) to a fixed point of S(e).

Suppose (f, zigzag) were an effective fidelity-0 reduction. Cardinality of π₀ forces f(e) = e. From the zigzag one computes, uniformly in e, e + 3 vertices of T(e) lying in pairwise distinct components (for each point p of S(e), chase p along the zigzag: across a forward arrow apply the map; across a backward arrow Z_{i+1} → Z_i search the c.e. presentation for a vertex of Z_{i+1} whose image is joined by an edge path to the current vertex; π₀-surjectivity makes each search halt and π₀-injectivity makes the final vertices lie in distinct components). Call this computable map Ψ. Since there are e + 3 components, Ψ(e) contains exactly two vertices u, v of G_e, in different components. By the recursion theorem pick e such that φ_e(e) computes Ψ(e), reads off {u, v}, and then:
* if {u, v} = {a, b}: halts — then a ~ b, contradiction;
* if {u, v} = {a, d_s}: diverges — then d_s ~ a, contradiction;
* if {u, v} = {b, d_s}: pads its running time beyond s and halts at some s₀ > s — then d_s — a — b, contradiction;
* if {u, v} = {d_s, d_t} with s < t: diverges — then both are joined to a, contradiction.
(If Ψ(e) diverges, Ψ is not total, contradiction.) ∎

**Remark 3.2.** The phenomenon is exactly "components of a c.e. graph are not uniformly locatable": a c.e. equivalence relation with finitely many classes is decidable, but not uniformly in an index. For Diophantine problems (solution spaces = c.e. sets of integer points) this is the generic situation, which is why fidelity questions about compilers into Diophantine problems split into pointwise and effective versions.

**Proposition 3.3 (upper bounds for c.e. presentations).** For discrete c.e.-presented problems: "|W| = |W′|" for c.e. sets is Σ⁰₃; pointwise fidelity-0 reducibility between indices is Σ⁰₅; pointwise fidelity −1 is many-one reducibility of the bare problems (Σ⁰₁ sets), whose index relation is Σ⁰₃.

*Proof.* |W| = |W′| ⟺ (both infinite: Π⁰₂) ∨ ∃k (|W| = k = |W′|: Σ⁰₂ ∧ Π⁰₂ inside an ∃, so Σ⁰₃). Reducibility: ∃e [φ_e total (Π⁰₂) ∧ ∀x Σ⁰₃] = Σ⁰₅. Many-one: ∃e[φ_e total ∧ ∀x (x ∈ W ⟺ φ_e(x) ∈ W′)], the matrix Π⁰₂, so Σ⁰₃. ∎
(We do not claim these bounds are sharp except at n = −1, where Σ⁰₃-completeness of many-one reducibility among c.e. sets is standard.)

---

## 4. Fidelity and Diophantine compilation

**Proposition 4.1 (MRDP and the single-fold question).** Let W be a c.e. set, with the discrete enriched problem S_W(a) = {the halting computation witnessing a ∈ W} (one point or empty), and DIOPH the discrete problem "polynomial Q ∈ ℤ[y₁,…,y_m] ↦ its set of zeros in ℕ^m".
(a) MRDP gives a polynomial-time fidelity −1 reduction a ↦ P(a, ·) for every W.
(b) If W has a single-fold Diophantine representation (each a ∈ W has exactly one solution y), then a ↦ P(a, ·) is a pointwise fidelity-0 (= fidelity-∞, the spaces being discrete) reduction S_W → DIOPH. Hence Matiyasevich's single-fold conjecture (every c.e. set has a single-fold Diophantine representation) implies that Diophantine compilation can be made fidelity 0 for every c.e. set. Whether a fidelity-0 reduction S_K → DIOPH (K the halting set, f an arbitrary computable map to polynomials) exists is OPEN; it is implied by the single-fold conjecture.
(c) With exponential Diophantine targets, fidelity 0 holds: PROVED MODULO Matiyasevich's theorem that every c.e. set has a single-fold exponential Diophantine representation (cited, not re-opened here).

*Proof.* (a) is MRDP. (b), (c): the number of solutions of the image equals |S_W(a)| ∈ {0, 1}. ∎

So the obstruction to "compiling with fidelity" already at the bottom of the arithmetical hierarchy is a famous open problem; the hierarchy names it, it does not solve it.

**Proposition 4.2 (the Σ¹₁ compiler is fidelity −1; what fidelity 0 would require).** The compiler of D. Ganz, Hexagon 2612.00734 (Diophantine solvability over W(ℤ) with F, V, or over O(ℂ²) with e^{2πi z_j}, is Σ¹₁-complete) is stated and proved as a many-one reduction of a Σ¹₁-complete problem to solvability, i.e. at fidelity −1. For the Σ¹₁-complete problem of ill-foundedness of computable trees with S(x) = [T_x] (the set of infinite branches, a closed subset of Baire space), Spec_0 contains every finite cardinal, ℵ₀ and 2^{ℵ₀}. Hence any fidelity-0 upgrade of the compiler must land in a target whose solution sets (as discrete sets) realise all of these cardinalities; and if one uses the natural topology of the solution set, any fidelity-0 upgrade must match π₀ of the topological solution space, which the encoding of branches as points does not control. Status of an upgrade: OPEN.

*Proof.* Cardinalities: finite trees with k branches, a tree with countably many branches, the full binary tree. Corollary 3.2 of the companion package. ∎

---

## 5. High fidelity and low complexity

**Proposition 5.1.** (a) If S ≤⁰_eff T and T is of finite type then x ↦ |π₀ S(x)| is computable; in particular the bare problem of S is decidable. (b) More generally fidelity transports the complexity of every tier-n invariant down: if S ≤ⁿ_eff T then for every tier-n invariant I, I∘S = I∘T∘f, so I∘S is computable relative to I∘T (indeed many-one reducible to it as a function). (c) The tier-n refutation barrier: if a statement "∀x I(S(x)) = v" is true, then I∘S is constant, hence computable; so any proof that I∘S is hard (non-computable, or hard for a complexity class) refutes the statement. For n = −1 and I = inhabitedness this is the observation that a true universal statement ∀x P(x) makes {x : P(x)} decidable, so existence-level hardness can only refute.

*Proof.* Theorem 2.1 of the companion package plus composition; (c) is immediate. ∎

---

## 6. A general blindness theorem

**Theorem 6.1 (certification–discrimination trade-off).** Let Φ: X → (spaces) be a construction (any assignment, not necessarily computable) and A ⊆ X a set of instances. Suppose membership in A is *certified at tier n* by Φ: there is an n-type K with x ∈ A ⟺ τ≤n Φ(x) ≃ K. Then every tier-m invariant of Φ with m ≤ n is constant on A; consequently no tier-≤n invariant of Φ separates any two instances of A, and any equivalence relation ∼ on A (e.g. an equivalence generated by moves) is invisible to tier-≤n invariants of Φ. To separate ∼-classes inside A one needs either tier > n information about Φ or structure in the sense of the ∞⁺ level (Definition 1.6 of the companion package). When the certificate forces the whole homotopy type (Corollary 6.2), all tiers are blind.

*Proof.* For m ≤ n, τ≤m Φ(x) ≃ τ≤m K for x ∈ A. ∎

**Corollary 6.2 (total blindness).** If, for x ∈ A, Φ(x) is a CW complex that is simply connected and acyclic (e.g. membership is certified at tier 1 by π₁ = 1 and a homology computation forces H̃_* = 0), then Φ(x) is contractible for x ∈ A and *every* homotopy invariant of Φ, at every tier, is constant on A.

*Proof.* Simply connected and acyclic CW complexes are contractible (Hurewicz + Whitehead). ∎

**Example 6.3 (Andrews–Curtis).** A = balanced presentations of the trivial group, Φ(P) = presentation complex K_P. For P balanced with π₁(K_P) = 1: K_P is simply connected, H₁ = 0, and χ(K_P) = 1 forces H₂ = 0; so K_P is contractible (Corollary 6.2). Hence every homotopy invariant, at every tier, is constant on A, and any invariant that could separate Andrews–Curtis classes must be a non-homotopy-invariant structure (simple-homotopy information is also useless here since Wh(1) = 0; what remains is 3-deformation structure). This recovers, in general form, the tier-blindness recorded in the package AndrewsCurtisConjectureLogicalFormAndStatusOfAkThree.

**Example 6.4 (n = −1).** A = yes-instances of any decision problem, Φ = S with τ≤−1 certifying membership: all tier-(−1) information is the bare bit. A bridge that factors through a fidelity −1 reduction into a target with propositional solution spaces (all S(y) empty or contractible) carries, to any tier-n tool on the target, exactly one bit per instance.

**Remark 6.5 (honesty).** Theorem 6.1 is elementary. Its use is diagnostic: it predicts, before any computation, that a construction designed so that "yes" is equivalent to a homotopy-theoretic condition at tier n cannot also be a discriminating invariant within the yes-class at tiers ≤ n.
