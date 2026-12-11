# The fidelity hierarchy of reductions: definitions, transfer, conservation, separations — proofs

Status: informal, not independently audited.

Throughout, "space" means simplicial set up to weak equivalence (equivalently, ∞-groupoid); Spaces denotes the ∞-category of spaces. Standard facts used: cellular/simplicial approximation, Whitehead's theorem, the Hurewicz theorem, objectwise computation of truncation in presheaf ∞-categories, and Dwyer–Kan rectification of homotopy-coherent diagrams indexed by a small category.

---

## 1. Definitions

### 1.1 Enriched problems

**Definition 1.1 (enriched problem).** An *enriched problem* is a pair (X, S) where X ⊆ ℕ is a decidable set of instances and S assigns to each x ∈ X a simplicial set S(x), *presented uniformly*: there is a computable procedure which, given x and k, enumerates the k-simplices S(x)_k (as a c.e. subset of ℕ), and the face and degeneracy maps are given by partial computable functions defined on these sets. The *bare problem* of (X, S) is the set {x : S(x) ≠ ∅}.

* (X, S) is *of finite type* if each S(x) is a finite simplicial set (finitely many non-degenerate simplices) and x ↦ (list of non-degenerate simplices with their faces) is a total computable function.
* (X, S) is *discrete* if each S(x) is a discrete simplicial set (a set of witnesses). A classical decision problem with witness relation R gives the discrete problem S(x) = {w : R(x, w)}.
* Replacing S(x) by Kan's Ex^∞ S(x) is computable and uniform, so one may assume Kan complexes when convenient.

### 1.2 Indexing (point 1)

We use the standard homotopy-truncation convention. For a space A and n ≥ −1:

* τ≤−1 A is ∅ if A = ∅ and a point otherwise (a mere proposition);
* τ≤0 A is the set π₀A;
* τ≤1 A is the fundamental groupoid Π₁A;
* τ≤n A is the n-type of A (Postnikov section: π_k killed for k > n at every basepoint);
* τ≤∞ A = A.

In homotopy type theory the n-types are the types of h-level n+2. A map g: A → B is an *n-equivalence* if it induces an equivalence τ≤n A → τ≤n B, i.e. (for n ≥ 0) a bijection on π₀ and an isomorphism on π_k for 1 ≤ k ≤ n at every basepoint; for n = −1, a map g: A → B is a (−1)-equivalence iff B ≠ ∅ ⇒ A ≠ ∅ (the other implication is automatic from the existence of g).

### 1.3 Fidelity-n reductions and the three uniformity strengths (point 3)

Let (X, S), (Y, T) be enriched problems and n ∈ {−1, 0, 1, …, ∞}.

**Definition 1.2 (pointwise fidelity-n).** A *pointwise fidelity-n reduction* is a total computable f: X → Y such that τ≤n S(x) ≃ τ≤n T(f x) for every x ∈ X. Write S ≤ⁿ_pw T.

**Definition 1.3 (effective fidelity-n).** An *effective fidelity-n reduction* is a total computable f: X → Y together with, uniformly computably in x, a finite zigzag of computable simplicial maps between uniformly presented simplicial sets

  S(x) = Z₀(x) — Z₁(x) — ⋯ — Z_m(x) = T(f x)

(arrows in either direction, m fixed), each of which is an n-equivalence. For n = −1 we require partial computable maps in both directions S(x) ⇄ T(fx), total on vertices whenever the domain is nonempty (a computable way to transport witnesses each way). Write S ≤ⁿ_eff T.

**Definition 1.4 (natural fidelity-n).** Suppose the instances carry the structure of a small category 𝒳 (objects X; morphisms an instance-transformation notion, e.g. relabelings, isomorphisms of input structures, or a group acting on instances) and similarly 𝒴, and S: 𝒳 → sSet, T: 𝒴 → sSet are functors. A *natural fidelity-n reduction* is a functor f: 𝒳 → 𝒴 (computable on objects and morphisms) and a zigzag of natural transformations S = Z₀ — ⋯ — Z_m = T∘f whose components are n-equivalences. Write S ≤ⁿ_nat T.

**Remark 1.5 (coherence is automatic).** One might ask for a homotopy-coherent natural equivalence τ≤n S ≃ τ≤n (T∘f) in Fun(𝒳, Spaces) instead of a strict natural zigzag. By Dwyer–Kan rectification (Fun(𝒳, Spaces) is presented by the projective model structure on Fun(𝒳, sSet)), every equivalence in Fun(𝒳, Spaces) is represented by a zigzag of strict natural weak equivalences, and truncation is objectwise. So "coherent natural" = "strict natural zigzag"; the meaningful distinctions are pointwise / effective / natural. A *single* natural transformation (no zigzag) is strictly stronger than needed and is not used.

**Which version the theorems need (point 3, decided).**
* Transfer of *values* of tier-n invariants (Theorem 2.1): pointwise suffices.
* Transfer of *algorithms and witnesses* (computing the target's invariant or witnesses and pulling them back): effective.
* Transfer of *family invariants* — monodromy over instance space, Galois or group actions, homological stability along instance families, anything defined by functoriality in x: natural.

### 1.4 Structure: the ∞⁺ level (point 2)

**Definition 1.6 (structured enriched problem).** Fix a small category I (the *structure category*). A *structured enriched problem* assigns to x a functor S(x): I^op → sSet, uniformly presented. Examples: I = BG (one object, morphisms G): a *Borel* G-action. I = O_G, the orbit category of a finite group G: a *genuine* G-space, S(x)(G/H) = "H-fixed points" (Elmendorf). For a profinite Galois group Γ one uses the category of finite continuous Γ-sets (discrete orbits Γ/U, U open) — the genuine Galois structure — or its full subcategory on the free orbits — the Borel (homotopy-fixed-point) structure.

**Definition 1.7 (structured truncation and fidelity).** The structured n-truncation τ≤n^I S(x) is the n-truncation in the ∞-category Fun(I^op, Spaces). Since this is a presheaf ∞-category, truncation is computed objectwise: (τ≤n^I S(x))(i) = τ≤n (S(x)(i)). An *I-fidelity-n reduction* is f with τ≤n^I S(x) ≃ τ≤n^I T(fx) in Fun(I^op, Spaces) (pointwise / effective / natural variants as before). The *∞⁺ ladder* is the family of these relations indexed by pairs (I, n).

Answer to point 2: "truncate in the structured category" and "forget, then truncate" commute objectwise (Lemma 1.8), but structured fidelity demands an equivalence *of diagrams*, at all objects of I simultaneously and compatibly; the two ladders differ (Proposition 1.9), and the genuine and Borel structures give different ladders (Proposition 1.10). So ∞⁺ is not a decoration: it is a second axis.

**Lemma 1.8.** For any functor j: J → I, restriction j*: Fun(I^op, Spaces) → Fun(J^op, Spaces) commutes with n-truncation. Hence an I-fidelity-n reduction is a J-fidelity-n reduction; in particular (J = one object, the underlying space) it is an underlying fidelity-n reduction.

*Proof.* Truncation is objectwise on both sides and j* is precomposition. ∎

**Proposition 1.9 (structure is a genuine extension).** Let G = ℤ/2 and I = O_G. Let S(0) be the genuine G-space EG (free, contractible) and S(1) = point with trivial action. The identity-type map between the one-instance problems "{EG}" and "{pt}" is an underlying fidelity-∞ reduction and a Borel (I = BG) fidelity-∞ reduction, but not an O_G-fidelity-(−1) reduction.

*Proof.* Underlying: EG ≃ pt. Borel: the G-map EG → pt is an underlying equivalence, hence an equivalence in Fun(BG, Spaces). Genuine: evaluating at G/G gives the fixed points (EG)^G = ∅ and pt^G = pt; these differ already in τ≤−1. ∎

**Proposition 1.10 (genuine vs Borel are different ladders; arithmetic instance).** For a variety V over a number field k with Γ = Gal(k̄/k), the genuine Galois structure on the solution space has fixed points V(k) at the trivial orbit; the Borel structure sees only the homotopy fixed points of the étale homotopy type of V_{k̄} with its Γ-action. A variety with no k-points but with nonempty homotopy-fixed-point set (equivalently, by Harpaz–Schlank, Homotopy obstructions to rational points (2013), nonempty étale–Brauer set; e.g. Poonen's threefold, Annals 2010) is Borel-indistinguishable at τ≤−1 from a variety with points, but genuinely distinguished at τ≤−1.

*Proof.* Immediate from Definition 1.7 and the cited existence statements; we use only the existence of such a variety, which is the content of Poonen's counterexample to the sufficiency of the étale–Brauer obstruction together with the Harpaz–Schlank identification of the étale–Brauer obstruction with the homotopy-fixed-point obstruction (both cited, statements not re-derived here). ∎

**Remark 1.11 (the section conjecture as a fidelity statement).** Grothendieck's section conjecture asserts that for a hyperbolic curve C over a finitely generated field of characteristic 0, the map C(k) → {sections of π₁^ét(C) → Γ}/conjugacy is a bijection (with the usual modification for cusps). In the present language: passing from the genuine Galois structure to the Borel structure (homotopy fixed points of the étale homotopy type, which for a K(π,1) is the set of sections up to conjugacy at π₀) is a *fidelity-0* comparison on the class of hyperbolic curves. This is a reformulation, not progress.

### 1.5 Tier-n invariants and spectra

**Definition 1.12.** A *tier-n invariant* of (X, S) is a function x ↦ I(τ≤n S(x)) where I is any function on equivalence classes of n-types (structured version: of objects of Fun(I^op, Spaces)≤n). The *n-spectrum* of S is Spec_n(S) = {[τ≤n S(x)] : x ∈ X}.

---

## 2. Transfer (point 4)

**Theorem 2.1 (transfer, one-way).** If f is a pointwise fidelity-n reduction from (X, S) to (Y, T), then for every tier-n invariant I and every x, I(S(x)) = I(T(fx)). Consequently: (a) any theorem of the form "I(T(y)) ∈ V for all y ∈ f(X)" yields "I(S(x)) ∈ V for all x"; (b) if f is effective and y ↦ I(T(y)) is computable then x ↦ I(S(x)) is computable; (c) if f is natural over 𝒳 then every functorial tier-n invariant of the family (e.g. the monodromy action of 𝒳 on π_k S(x), k ≤ n) is carried over.

*Proof.* I depends only on the class of τ≤n, which agrees. (b): compose. (c): naturality of the zigzag gives isomorphisms of the functors x ↦ π_k(S(x)) and x ↦ π_k(T(fx)) on 𝒳 for k ≤ n. ∎

**Proposition 2.2 (the literal converse is false).** There are reductions of fidelity exactly −1 along which a given tier-0 invariant is nevertheless determined.

*Proof.* Let S(x) be a finite set of size x and T(y) a set of size 2y, f = id. Then τ≤0 S(x) ≄ τ≤0 T(x) for x ≥ 1, so fidelity is −1, yet |S(x)| = |T(fx)|/2. ∎

**Theorem 2.3 (correct converse: recoded fidelity).** For computable f: X → Y the following are equivalent:
1. every tier-n invariant of S is determined by tier-n data of the target: for every function I on n-type classes there is a function J on n-type classes with I(S(x)) = J(T(fx)) for all x;
2. there is a function h on n-type classes with [τ≤n S(x)] = h([τ≤n T(fx)]) for all x;
3. whenever [τ≤n T(fx)] = [τ≤n T(fx')], also [τ≤n S(x)] = [τ≤n S(x')].
Fidelity-n is the special case h = id (on Spec_n(T∘f)).

*Proof.* (1⇒2) Apply (1) to the complete invariant I = class. (2⇒1) J = I∘h. (2⇔3) A function h exists on the image iff the fibres of x ↦ [τ≤n T(fx)] refine those of x ↦ [τ≤n S(x)]. ∎

**Theorem 2.4 (strict failure of transfer one tier up).** For every n ≥ −1 and every enriched problem S whose spectrum contains a space with π_{n+1} ≠ 0 (π₀ having ≥ 2 elements when n = −1) at some basepoint, the identity on instances is a pointwise (indeed natural) fidelity-n reduction from S to τ≤n S (the problem with solution spaces τ≤n S(x), which is uniformly presentable, e.g. by the coskeleton construction cosk_{n+1} Ex^∞ S(x)), and the tier-(n+1) invariant "π_{n+1} at some basepoint is nonzero" (for n = −1: |π₀| ≥ 2) is not transferred: it is false for every target value and true for some source value. Moreover there is *no* pointwise fidelity-(n+1) reduction from S to τ≤n S at all.

*Proof.* The canonical map S(x) → τ≤n S(x) is natural and an n-equivalence. Every space in the spectrum of τ≤n S has vanishing π_{n+1} (resp. is empty or contractible if n = −1), so Spec_{n+1}(S) ⊄ Spec_{n+1}(τ≤n S) and Corollary 3.2 applies. ∎

---

## 3. Conservation

**Lemma 3.1 (spectrum monotonicity).** If S ≤ⁿ_pw T then Spec_n(S) ⊆ Spec_n(T). ∎

**Corollary 3.2.** If Spec_n(S) ⊄ Spec_n(T) there is no pointwise fidelity-n reduction S → T, computable or not. ∎

**Theorem 3.3 (conservation).** Let 𝒞 be a class of enriched problems and T fidelity-n complete for 𝒞 (every member reduces to T at fidelity n, any strength). If the union of the n-spectra of members of 𝒞 contains every finite n-type (n-types of finite simplicial sets), then Spec_n(T) contains every finite n-type. Consequently, for every tier-n invariant I and every proper subset V of the set of values {I(A) : A a finite n-type}, the statement "I(T(y)) ∈ V for all y" is false. In words: a fidelity-n universal target satisfies no nontrivial tier-n constraint, so no tier-n tool (vanishing theorem, bound, stability statement) holds uniformly on it; tier-n information about a source can be extracted from a universal target only through a characterisation of the image f(X), never from a uniform theorem about T.

*Proof.* By Lemma 3.1, Spec_n(T) ⊇ ⋃_{S∈𝒞} Spec_n(S). If V is proper pick a finite n-type A with I(A) ∉ V; A = τ≤n T(y) for some y. ∎

**Examples (prior art; we only reinterpret).** Mnëv's universality theorem (realisation spaces of rank-3 oriented matroids realise every primary basic semialgebraic set over ℚ up to stable equivalence), Kapovich–Millson universality for planar linkages, and Vakil's "Murphy's law" for moduli spaces are fidelity-∞ (resp. structured) completeness statements of exactly the kind in Theorem 3.3, and their standard moral ("these spaces can be arbitrarily bad") is the conservation conclusion. The useful bridges in the literature (Lovász's neighbourhood-complex bound, modularity, Riemann–Hilbert) instead map at high fidelity into targets with a constrained spectrum.

---

## 4. Strictness of the ladder: natural separations

**Proposition 4.1 (fidelity −1 but not 0: colourings).** Let SAT be the discrete problem with S(φ) = satisfying assignments of a CNF formula φ, 3COL the discrete problem with T(G) = proper colourings V(G) → {1,2,3}, and 2COL likewise with 2 colours. Then Karp's reduction is a polynomial-time fidelity −1 reduction SAT → 3COL, but there is no pointwise fidelity-0 reduction SAT → 3COL or SAT → 2COL, computable or not.

*Proof.* Spec_0(SAT) contains 2 (the formula (x ∨ ¬x) in one variable). For a graph G with at least one edge, every proper 3-colouring uses at least two colours, so the only permutation of {1,2,3} fixing it is the identity; S_3 acts freely on proper colourings and their number is divisible by 6. For an edgeless graph on v vertices the number is 3^v. So Spec_0(3COL) ⊆ {0} ∪ 6ℕ ∪ {3^v} ∌ 2. For 2COL the number is 0 or 2^{c(G)} (c = number of connected components), so Spec_0(2COL) ∌ 3 while 3 ∈ Spec_0(SAT) (e.g. x ∨ y). Corollary 3.2. ∎

**Proposition 4.2 (fidelity 0 but not 1: colourings up to renaming).** Let A(G) = Col₄(G)//S₄ (action groupoid of S₄ on proper 4-colourings) and B(G) = Col₄(G)/S₄ (orbit set). The identity is a natural fidelity-0 reduction A → B, and there is no pointwise fidelity-1 reduction A → B.

*Proof.* π₀ of an action groupoid is the orbit set. For G = K₂ (one edge), Col₄(K₂) = injective maps {1,2} → {1,…,4}; S₄ acts transitively with stabiliser Sym of the two unused colours ≅ ℤ/2, so A(K₂) ≃ B(ℤ/2) has π₁ ≠ 1; all values of B are discrete. Corollary 3.2. ∎

**Proposition 4.3 (every level is strict, with geometric examples).** For every n ≥ 0 let Q_{n+1} be the enriched problem whose single instance has solution space the real points of x₀² + ⋯ + x_{n+1}² = 1, i.e. S^{n+1} (presented by any computable triangulation). Then Q_{n+1} ≤ⁿ τ≤n Q_{n+1} but not at fidelity n+1. This is Theorem 2.4 with π_{n+1}(S^{n+1}) = ℤ.

**Proposition 4.4 (effective but not natural: Joyal's species).** Let the instance category be the groupoid of finite sets and bijections, L(A) = set of linear orders on A, P(A) = set of permutations of A with Sym(A) acting by conjugation. For each A there is a computable bijection L(A) ≅ P(A) (both have |A|! elements; enumerate both), so L ≤^∞_eff P with f = id. But there is no natural fidelity-(−1) reduction P → L along the identity (no natural transformation P → L exists), and no natural fidelity-0 equivalence either way.

*Proof.* A natural transformation P → L sends the identity permutation, fixed by all of Sym(A), to a linear order fixed by all of Sym(A); none exists for |A| ≥ 2. A natural bijection would be a Sym(A)-equivariant bijection between a free transitive Sym(A)-set and one with a fixed point. ∎

**Proposition 4.5 (pointwise but not effective).** See the companion package FidelityReducibilityArithmeticalComplexityAndBlindness, Theorem 3.1: there are c.e.-presented problems with S ≤^∞_pw T and S ≤^{−1}_eff T but S ≰^0_eff T; and for finite-type problems pointwise and effective coincide at every level.

**Summary of strictness.** For each n: ≤^{n+1} ⊊ ≤^n (Theorem 2.4, Propositions 4.1–4.3); natural ⊊ effective (4.4); effective ⊊ pointwise for c.e. presentations (4.5); genuine-structured ⊊ Borel-structured ⊊ underlying (1.9, 1.10).

---

## 5. Degree structure

**Proposition 5.1 (preorder, composition, joins).** For each n and each strength, ≤ⁿ is a preorder (zigzags concatenate; pointwise equivalences compose), ≤^{n+1} ⊆ ≤^n, natural ⊆ effective ⊆ pointwise (when instance categories are given). The disjoint sum S ⊕ T (instances X ⊔ Y coded as 2x, 2y+1) is a least upper bound in every one of these preorders.

*Proof.* Inclusions S → S ⊕ T, T → S ⊕ T are identities on solution spaces. If S, T ≤ U via f, g, then the case split h(2x) = f(x), h(2y+1) = g(y) with the corresponding zigzags is a reduction S ⊕ T → U; it is computable since parity is decidable. ∎

The full lattice structure in the finite-type case, meets, atoms, and the non-isomorphism of the degree lattices at levels 0 and 1, are proved in the companion package (Theorems 2.4–2.6 there).

---

## 6. Where the existing notions sit (exact comparison)

| Notion | Position in the ladder | Proof of the identification |
|---|---|---|
| Many-one / Karp reduction | pointwise fidelity −1 (discrete problems; resource-bounded version) | Definition 1.2 with n = −1 is "S(x) ≠ ∅ ⟺ T(fx) ≠ ∅". |
| Parsimonious reduction (Simon; Valiant) | pointwise fidelity 0 on finite discrete problems | τ≤0 of a finite set is its cardinality class. |
| Levin reduction | effective fidelity −1 (maps of witnesses both ways, poly time) | Definition 1.3, n = −1. |
| Witness-bijective (strongly parsimonious) reductions | effective fidelity 0 on discrete problems | zigzag of bijections. |
| Weihrauch reducibility | one-sided weakening of effective fidelity −1: instance map plus a computable backward witness map T(fx) → S(x), no forward map, no count | Definition of ≤_W (pre- and post-processing). |
| #P-type counting with symmetry, groupoid cardinality | tier-1 invariant (Baez–Dolan groupoid cardinality Σ 1/|Aut|) | function of τ≤1. |
| HoTT truncation levels | identical indexing (h-level n+2); a natural fidelity-n reduction over an instance groupoid is literally a map of type families whose fibrewise n-truncation is an equivalence | Remark 1.5. |
| Harpaz–Schlank homotopy obstructions | genuine vs Borel Galois structure at τ≤−1 and τ≤0, with truncated homotopy fixed points giving intermediate obstruction sets | Proposition 1.10. |
| Section conjecture | genuine→Borel comparison is fidelity 0 on hyperbolic curves | Remark 1.11. |
| Derived algebraic geometry | an orthogonal axis: derived truncation t₀ truncates the structure sheaf, not the homotopy type of the solution space; both axes are needed to separate e.g. x = 0 from x² = 0 (same points, different scheme) | Definition 1.6 with I a site and values in derived rings is outside our ladder. |

**Verdict on novelty of the definitions.** The definitions are a renaming: the ladder is the HoTT truncation ladder applied fibrewise over the instance set, its levels −1 and 0 are many-one and parsimonious reducibility, and natural fidelity is fibrewise equivalence of families. What is not in any of the above sources (to our knowledge; not exhaustively searched) is the *uniform comparison of reducibilities across truncation levels together with the uniformity axis (pointwise/effective/natural) and the structure axis*, and the theorems that need all three: transfer/recoding (2.3), conservation (3.3), the separations of §4, and the computability results of the companion package.
