# Dynamical Mordell–Lang: exact arithmetical position, and point-hitting ⇔ effective DML

**Status: informal, not independently audited.** Written proofs in [Proof.md](Proof.md). No result here proves the Dynamical Mordell–Lang conjecture (DML) or decides the Skolem problem; both remain OPEN.

## Setting
An *instance* is (K, X, Φ, x, V): a finitely generated field K of characteristic 0 given by a finite presentation, an affine variety X over K (quasi-projective X: use a finite affine cover), an endomorphism Φ of X given by polynomials, a point x ∈ X(K), and a closed subvariety V. The *return set* is R = {n ≥ 0 : Φⁿ(x) ∈ V}. DML(I) says R is a finite union of arithmetic progressions (singletons allowed). Every instance over ℂ is isomorphic to a coded one (its coefficients generate a finitely generated subfield of ℂ), and R does not change.

## Results

| # | Statement | Status |
|---|---|---|
| A1 | R is a decidable set, uniformly in the code of the instance. A subset of ℕ is a finite union of progressions iff it is eventually periodic. So DML(I) is a Σ⁰₂ property of I, the index set {I : DML(I)} is Σ⁰₂, and uniform DML is a single Π⁰₃ sentence | PROVED |
| A2 | CORRECTION: DML is not Σ¹₁/Π¹₁. The witness is a pair (N, P) of integers, not an infinite object. Quantifying over all complex points ("every x ∈ X(ℂ) satisfies DML" for fixed X, Φ, V) looks Π¹₁ but collapses to Π⁰₃ by the finitely-generated-field reduction | PROVED |
| B | **Tail lemma.** Given (Φ, V), q ≥ 1 and a point y, it is decidable whether Φ^{qk}(y) ∈ V for all k ≥ 0. The chain V ∩ Φ^{−q}V ∩ … ∩ Φ^{−jq}V stabilises, and the first repetition is detectable | PROVED |
| C | **Point-hitting ⇔ effective DML.** Let C be a class of instances closed under (Φ, x) ↦ (Φ^q, Φ^r(x)) on which DML holds. Then: deciding "R ≠ ∅" on C ⇔ computing (N, P, R ∩ [0, N+P)) on C ⇔ "R = ∅" is r.e. on C. The only undecidable part of DML return sets is progression *avoidance* (a Π⁰₁ condition). Progression *containment* is decidable by B | PROVED |
| C1 | Under DML alone, return data are computable relative to 0′ (uniformly Δ⁰₂). On any class, DML is equivalent to the totality of one explicit 0′-partial search | PROVED |
| C2 | Unconditional case: on étale endomorphisms (where DML is a theorem of Bell–Ghioca–Tucker), point-hitting is decidable iff DML is effective. This is at least as hard as the Skolem problem | PROVED, modulo the cited DML theorem for étale maps |
| D | **Linear maps, arbitrary targets ≡ Skolem.** "∃n Aⁿx ∈ V" for A ∈ M_d(ℚ̄), x ∈ ℚ̄^d and V an arbitrary subvariety is many-one equivalent to the Skolem problem for integer recurrences, via w = Σ u_j ū_j and a Galois norm | PROVED (folklore in pieces; this assembly written out) |
| E | Characteristic p: R can be {pᵏ : k ≥ 0} (explicit torus example), so DML is false. The p-set version (Ghioca–Scanlon) is still Σ⁰₂ per instance, because membership in a described p-set is decidable in Büchi arithmetic | PROVED (the example is standard) |
| F | Positive-dimensional sources (Bell, arXiv 2610.22123): for a fixed quadratic map of 𝔸¹⁷_ℚ and a fixed Z, "{n : fⁿ(Z) ∩ V ≠ ∅} ≠ ∅" is Σ⁰₁-complete. This does **not** transfer to points. The generic-point transfer only gives the containment set {n : fⁿ(Z) ⊆ V}, which is the decidable side of Theorem B | PROVED (reading Bell's Thms 1.1–1.2, opened) |
| G | "Geometry step": p-adic analytic interpolation (Skolem; Bell; Bell–Ghioca–Tucker) is exactly a collapse of ∀n to the vanishing of an analytic function on the compact set ℤ_p. Strassmann's theorem bounds the *number* of returns in each non-full residue class but does not locate them. By C, locating them is equivalent to point-hitting | PARTIAL (relies on the cited interpolation theorems, theorem numbers not opened) |

## What the Σ¹₁ method did and did not give
- Step 1 (extraction) is the real content: DML has no infinite witness. A1/A2 give its exact syntactic place (Σ⁰₂ per instance, Π⁰₃ uniform), and the apparent Σ¹₁ over complex points collapses.
- Step 2: no Σ¹₁ compilation is warranted. The problem is arithmetical, and its hard decidability core (point-hitting) is Σ⁰₁.
- Step 3: the geometric tool that does work is p-adic analytic interpolation. It turns "for all n" into an identity on compact ℤ_p, which is a Σ¹₁ → compact collapse. Its limits (it needs étale/good-reduction structure along the orbit) are exactly where DML is open. Its non-effectivity (Strassmann counts, it does not locate) is exactly Theorem C's avoidance gap.

## Prior art and credits
Skolem–Mahler–Lech; Bell (2006, automorphisms of affine varieties); Bell–Ghioca–Tucker (étale maps; monograph "The Dynamical Mordell–Lang Conjecture", AMS 2016); Ghioca–Scanlon (p-DML); Xie (endomorphisms of 𝔸²); J. Bell, arXiv 2610.22123 (subvariety return sets, Lee–Nam construction); Büchi arithmetic and automaticity (Bruyère–Hansel–Michaux–Villemaire). The equivalence "Skolem decidable ⇔ effective SML" is folklore; Theorem C extends it to any DML class closed under powers and shifts. The companion packages DynamicalMordellLangUnipotentManinCrossover (several commuting maps) and OrbitIntersectionDiophantineSlices (Bell's theorem as a black box) treat semigroup and subvariety orbits. Neither treats the point/single-map effectivity equivalence.

## Open questions
1. Is point-hitting decidable for a single polynomial endomorphism of 𝔸^d over ℚ (d fixed)? Theorem D shows this is at least the Skolem problem. Is there a fixed nonlinear Φ with Σ⁰₁-complete point-hitting (a point analogue of Bell's theorem)?
2. Is {I : DML(I)} decidable? This is trivially true if DML holds. A proof that it is Σ⁰₂-complete would refute DML.
3. Char p: is the p-set description of return sets computable whenever it exists?
