# Homotopy-class counts and fibrewise prime spectra: proofs

**Status: written proof, not independently audited.** Items marked CONDITIONAL use a Hexagon theorem at the named step. This package builds on the package FiniteHSpaceExtensionPrimeSpectra (cited as [FHS]); its notation is kept: L_p, S(C), C+, FPR_Ω, and the cochain model of a Postnikov stage with strict multiplication and strict left division ([FHS] §1).

## Part I. Counting homotopy classes of extensions

### I.0 Setting

As in [FHS] §0: Y is finite and simply connected, d ≥ 3, all π_i(Y) for i < d are finite and not all trivial, and P_Y, m = ∏P_Y are as there. W = P_{d−1}Y is the cochain model, 𝕎 is the template (simplices of dimension ≤ d, faces, marks), and e is the base vertex with its degeneracies. The marks include e, which is the image of the vertex of Y.

For an input (X, A, f), with X an ordered simplicial complex, dim X ≤ d and f: A → Y, let

- N_str(X, A, f) be the number of simplicial maps X → W extending f (strict extensions), and
- N_htp(X, A, f) be the number of homotopy classes rel A of such extensions.

Homotopy rel A means a map X × Δ[1] → W that is constant along A. Here X × Δ[1] is the simplicial-set product, which for an ordered complex is the ordered complex with the staircase triangulation. Since W is Kan, this is an equivalence relation.

**Lemma 0 (coskeletality).** In the cochain model, W is d-coskeletal: every map ∂Δ[n] → W with n ≥ d + 1 has exactly one filler. Hence for any simplicial set K, maps K → W correspond bijectively to maps sk_d K → W.

*Proof.* An n-simplex of W_{j+1} is (x, b), with b a normalized (j+1)-cochain on Δ[n] and δb = x^*c_j. The top stage has j + 1 = d − 1. If n ≥ d + 1 > j + 2, then every (j+1)-face and every (j+2)-face of Δ[n] lies in ∂Δ[n]. So b is determined by the boundary, and the cocycle condition is already imposed there. Induct on j. ∎

So homotopies are maps of sk_d(X × Δ[1]), an instance of dimension ≤ d. It is first-order interpretable from X, since d is fixed.

### I.1 The translation identity

Assume W is an H-space, so W has a strictly unital multiplication with strict left division commuting with faces and degeneracies ([FHS] §1). Define, for the pair (X, A),

- N_path = #{H: sk_d(X × Δ[1]) → W : H = e on X × 0 and on A × Δ[1]},
- N_loop = #{H as above, with also H = e on X × 1}.

**Proposition 1.** If N_str(X, A, f) > 0, then

 N_htp(X, A, f) = N_str(X, A, f) · N_loop / N_path.

*Proof.* Let C(e) be the set of maps G: X → W with G|_A = e and G ≃ e rel A.

*Every homotopy class of extensions has |C(e)| elements.* Fix an extension F. The map G ↦ F·G (pointwise strict product) sends C(e) into the class of F: (F·G)|_A = f·e = f, and if G_t is a homotopy rel A from e to G, then F·G_t is a homotopy rel A from F to F·G. The inverse is F' ↦ F\F'. On A it gives f\f = e. A homotopy rel A from F to F' divides to a homotopy rel A from e to F\F', because division is simplicial.

*|C(e)| = N_path / N_loop.* The end map H ↦ H|_{X×1} sends the paths onto C(e). Fix G ∈ C(e) and a path H_G ending at G. Then K ↦ H_G·K is a bijection from loops to paths ending at G, with inverse H ↦ H_G\H. Indeed, at X × 0 and on A × Δ[1] we get e·e = e and e\e = e, and at X × 1 we get G·e = G and G\G = e. So every fibre of the end map has N_loop elements.

So N_str = N_htp · N_path / N_loop. ∎

**Corollary 2 (unconditional arithmetic).** If W is an H-space, N_htp(X, A, f) is 0 or equals |[X/A, W]_*|. That is independent of f, and it is a product of primes in P_Y.

*Proof.* By the bijection above, when extensions exist the homotopy classes rel A of extensions correspond to homotopy classes rel A of maps that are e on A, that is, to [X/A, W]_*. The order is prime to every prime outside P_Y by [FHS] §2 Step 1. ∎

### I.2 Rank logic

**Lemma 3 (arithmetic on the number sort).** Let N_1, N_2, N_3 < 2^{p(|X|)}, for a polynomial p, be numbers whose bit graphs (bit index given by a tuple of the number sort) are definable in FPR_Ω, with N_3 dividing N_1N_2. Then the bit graph of N_1N_2/N_3 is definable in FPR_Ω.

*Proof.* The number sort is linearly ordered and of polynomial size. On it, inflationary fixed-point logic defines every polynomial-time computable relation of the given bit relations (Immerman–Vardi), and FPR_Ω contains this logic. Multiplication and exact division of polynomial-length binary numbers are polynomial-time. ∎

**Theorem 4.** In the finite case, and for any set of primes Ω, consider the bit graph of N_htp (equivalently, the threshold queries N_htp ≥ t). It is FPR_Ω-definable ⟺ W is an H-space and P_Y ⊆ Ω.

- "⇒" is unconditional. N_htp ≥ 1 iff an extension exists, so definability of the bits gives definability of EXT(Y, d), and [FHS] Corollary D "⇒" applies.
- "⇐" is CONDITIONAL on Hexagon 2612.00692 Theorem 1 ((3) ⇒ (1)). By [FHS] Corollary E, which rests on that theorem together with [FHS] Lemma C and Theorem B, the bit graphs of N_str are FPR_{P_Y}-definable on all well-formed inputs. N_path and N_loop are values of N_str on the inputs sk_d(X × Δ[1]) with marks e on X × 0, A × Δ[1] (and X × 1). These inputs are first-order interpretable in (X, A, f), and FPR_Ω is closed under first-order interpretations. Proposition 1 and Lemma 3 then give N_htp, after a first-order test of N_str > 0. ∎

This answers the "homotopy-class counts" question left open in [FHS] §6, conditionally on 2612.00692 for the upper bound.

## Part II. Fibrewise cyclic polymorphisms

### II.0 Setting

B is a finite simply connected simplicial set. p: E → B is a map of finite simplicial sets whose homotopy fibre F is simply connected, with π_i(F) finite for 2 ≤ i < d and not all trivial. P_F is the set of primes dividing these orders, and m_F = ∏P_F. Since B and F are simply connected, the Moore–Postnikov tower of p has principal stages. We use a cochain model over B:

 W_1 = B,  (W_{j+1})_n = {(x, b) : x ∈ (W_j)_n, b ∈ C^{j+1}(Δ[n]; π_{j+1}F) normalized, δb = x^*c_j},

where c_j is a normalized cocycle on W_j representing the k-invariant. Each W_{j+1} → W_j is a Kan fibration (pull-back of the Kan fibration of simplicial abelian groups E(π, j+1) → K(π, j+2)), and every stage has finitely many simplices in each dimension. Put W = W_{d−1}, and fix a map E → W over B inducing isomorphisms on π_i of homotopy fibres for i < d.

LIFT(p, d): given (X, A), dim X ≤ d, g: X → B and f: A → E with pf = g|_A, decide whether a lift X → E of g extending f exists. By relative obstruction theory this is equivalent to lifting into W.

**Template.** 𝕎_p has a sort for each pair (n, β), n ≤ d, β ∈ B_n, consisting of the n-simplices of W over β. It has the face relations, which go from sort (n, β) to sort (n−1, ∂_iβ), and singleton marks for the images of simplices of E. 𝕎_p+ also has all singletons. As usual, sorts are merged into one domain with unary sort predicates. In every relation, all entries in one coordinate have the same sort.

**Fibrewise H-structure.** W is a *fibrewise H-space* if there is a section s: B → W and a map μ: W ×_B W → W over B such that s is a two-sided unit up to fibrewise homotopy.

### II.1 Strict models

**Lemma 5.** If W is a fibrewise H-space, the cocycles c_j can be chosen with s_j^*c_j = 0, together with cochains θ_j on W_j ×_B W_j vanishing on the fibrewise wedge W_j ∨_B W_j = W_j ×_B s(B) ∪ s(B) ×_B W_j, such that

 (x, b)·(y, b') = (xy, b + b' + θ_j(x, y)),  s_{j+1} = (s_j, 0)

is a strictly unital fibrewise multiplication on every W_{j+1}, fibrewise homotopic to the given one. Every left translation is a bijection on simplices over each β, and strict left division x\z commutes with faces and degeneracies.

*Proof.* This is the argument of [BoundedWidthExtension §4, "Models"] over B. We give the three points where B enters.

(1) The section lifts through every stage, so s_j^*κ_j = 0. If s_j^*c_j = δβ, replace c_j by c_j − δ(p_j^*β); then s_j^*c_j = 0 as a cochain.

(2) *Primitivity.* The principal fibration W_{j+1} ×_B W_{j+1} → W_j ×_B W_j has fibre K(π, j+1)², and the base is simply connected. By the Serre exact sequence, the kernel of H^{j+2}(W_j ×_B W_j) → H^{j+2}(W_{j+1} ×_B W_{j+1}) is {φ_1 p_1^*κ_j + φ_2 p_2^*κ_j}, with φ_i ∈ End(π). The class μ_j^*κ_j lies in this kernel, because μ lifts. Pulling back along (id, s p) gives φ_1κ_j + φ_2 p^*s^*κ_j = φ_1κ_j. Since μ∘(id, sp) ≃ id, this equals κ_j. Symmetrically φ_2κ_j = κ_j, so μ_j^*κ_j = p_1^*κ_j + p_2^*κ_j.

(3) *Relative classes.* The cocycle μ_j^*c_j − p_1^*c_j − p_2^*c_j vanishes on the fibrewise wedge: on W_j ×_B s(B) it is c_j − c_j − p^*s^*c_j = 0. Its absolute class is 0 by (2). The map H^*(W_j ×_B W_j, W_j ∨_B W_j) → H^*(W_j ×_B W_j) is injective, because restriction to the fibrewise wedge is onto: a pair (a, b) agreeing on B is the restriction of p_1^*a + p_2^*b − q^*(a|_B), where q is the projection to B. So the cocycle is δθ_j with θ_j relative. Changing θ_j by relative cocycles realises every fibrewise homotopy class of strictly unital lift of μ_j, which gives the comparison with the given multiplication.

Division: on each fibre-sort, the inductive argument of [FHS] §1 applies verbatim. ∎

### II.2 The fibrewise Theorem A

**Theorem 6.** Suppose W is a fibrewise H-space and gcd(l, m_F) = 1, l ≥ 2. Then there is a simplicial map T: sk_d(W ×_B ⋯ ×_B W) → W over B (l factors) that is strictly cyclic and strictly idempotent: T(x, …, x) = x. Consequently 𝕎_p, 𝕎_p+ and the core of 𝕎_p have idempotent cyclic polymorphisms of every arity l coprime to m_F.

*Proof.* We follow [FHS] §2, with all maps over B and all homotopies vertical (over B).

*Step 1 (counting).* For a finite simplicial set K with k: K → B and a subset L ⊆ K, let Λ_j be the set of vertical homotopy classes rel L of lifts F: K → W_j of k with F|_L = s_j k. With the pointwise fibrewise product, Λ_j has the unit s_j k and bijective left translations (Lemma 5). The following maps preserve products:

- κ: Λ_j → H^{j+2}(K, L; π), F ↦ [F^*c_j] (relative because s_j^*c_j = 0; additive because (F, G)^*θ_j vanishes on L);
- pr: Λ_{j+1} → Λ_j, whose image is ker κ by the relative lifting criterion;
- the fibre of pr over the unit, which is the image of H^{j+1}(K, L; π) under b ↦ (s_j k, b).

The fibre-size argument of [FHS] §2 Step 1 then gives |Λ_{j+1}|·|κ(Λ_j)| = |Λ_j|·|pr^{-1}(unit)|. Every term on the right except |Λ_j| is the order of a subgroup of a finite group whose order involves only primes in P_F. Starting from |Λ_1| = 1 (the only lift of k to B is k), |Λ_j| has only prime factors in P_F.

*Step 2.* Let S = sk_d(W ×_B ⋯ ×_B W), k the projection to B, Δ the diagonal, and g the cyclic shift, which is a map over B fixing Δ. Let E be the set of maps F: S → W over B with F∘Δ = id. It is nonempty (p_1 ∈ E), and G ↦ p_1·G is a bijection from the lifts G of k with G∘Δ = s k onto E, compatible with vertical homotopy rel Δ. So π_0(E) has the size of Λ(S, Δ), which is prime to l. For l a power of a prime q ∉ P_F, the C_l-orbits on π_0(E) have q-power size, so some class is fixed.

*Step 3 (averaging).* This is verbatim [FHS] §2 Step 3, with cochains in C^{j+1}(S, Δ; π), vertical homotopies, and l·l' ≡ 1 modulo the exponents of the π_i(F). Averaging b̄ = l' Σ_k (g^k)^*b_0 preserves δb̄ = T_j^*c_j because T_j is invariant, preserves the values on Δ, and stays in the coset of the C_l-stable subgroup D.

*Step 4.* Start from T_1 = k: S → B = W_1, which is invariant, and lift d − 2 times. General l coprime to m_F follows by composing cyclic terms. The inner l-tuples in that composition are again fibrewise tuples.

*Template.* On mixed-sort tuples, return the least entry in a fixed order. Since no relation mixes sorts within a coordinate, this is a polymorphism. A retraction onto the core transports it. ∎

**Theorem 7 (fibrewise spectrum).** If W is a fibrewise H-space, then S(𝕎_p+) ⊆ P_F. The core of 𝕎_p (and 𝕎_p+) has a cyclic polymorphism of every arity coprime to m_F, hence a WNU. If moreover

 (R) for every p ∈ P_F some element of order p in some π_k(F), k < d, is represented by a map of a triangulated k-sphere into a fibre p^{-1}(b_0) ⊆ E, b_0 a vertex,

then S(core 𝕎_p) = S(𝕎_p) = S(𝕎_p+) = P_F, and the core has a cyclic polymorphism of arity l iff gcd(l, m_F) = 1.

*Proof.* "⊆ P_F": Theorem 6 and the computation of [FHS] §3. A cyclic idempotent polymorphism of arity l (l = p for odd p, l = 4 for p = 2) transported to L_p would force l·a = 1 in F_p.

"⊇ P_F" under (R): this is the sphere-gadget pp-interpretation of [FHS] §3, carried out entirely in the sorts over the degenerate simplices of b_0. Those sorts form the template of the fibre W_{b_0}, a Kan complex with π_k(W_{b_0}) ≅ π_k(F) for k < d. The constant g is supplied by the marked sphere of (R). The arity statement follows as in [FHS] Theorem B(2). ∎

**Corollary 8.** Let W be a fibrewise H-space.

- (Upper bound; CONDITIONAL on Hexagon 2612.00676 Theorem 1.) If P_F ⊆ Ω, then CSP(𝕎_p+), and in particular LIFT(p, d), is definable in FPR_Ω, by a counting-free solvability sentence over the F_p, p ∈ P_F.
- (Lower bound; unconditional, under (R).) If LIFT(p, d) is FPR_Ω-definable, then P_F ⊆ Ω. The sphere gadgets over b_0 give a first-order reduction from solvability of linear systems over F_p to LIFT(p, d), and for p ∉ Ω that problem is not FPR_Ω-definable (Grädel–Pakusa).
- (Counting.) The strict-division argument of [FHS] Lemma C, run sort by sort, shows that 𝕎_p is strongly balanced, so counting strict lifts is in FP. CONDITIONAL on 2612.00692 Theorem 1, the bits of the number of strict lifts, and by Part I (with fibrewise products) the bits of the number of vertical homotopy classes rel A of lifts, are FPR_Ω-definable iff P_F ⊆ Ω (under (R) for "only if").

The sufficiency half of Corollary 8 needs only S(𝕎_p+) ⊆ Ω and a WNU. This is why it does not need (R).

## What is not claimed

- No converse "fibrewise non-H-space ⇒ S = all primes". The absolute proof uses sphere-gadget recognition of a Taylor term ([BoundedWidthExtension] Lemma 1), and its fibrewise analogue was not worked out.
- Non-simply-connected B (twisted coefficients) is not treated, although Steps 1–4 appear to go through with local coefficients.
- Infinite homotopy groups.

## References

- Hexagon 2612.00676, Q. Peng, P. Wu, *Exact Prime Spectra of Rank Logic for Finite-Domain and Valued CSPs* (Theorem 1, named condition).
- Hexagon 2612.00692, Q. Peng, P. Wu, *Exact Counting Constraint Satisfaction Problems in Prime-Field Rank Logic* (Theorem 1, named condition).
- This repository: FiniteHSpaceExtensionPrimeSpectra, BoundedWidthExtension, LiftingCountingCutoff.
- N. Immerman (1986), M. Vardi (1982): fixed-point logic captures P on ordered structures.
- E. Grädel, W. Pakusa, Rank logic is dead, long live rank logic!, J. Symb. Logic 84 (2019).
- L. Barto, J. Opršal, M. Pinsker, The wonderland of reflections, Israel J. Math. 223 (2018).
- J. P. May, *Simplicial Objects in Algebraic Topology* (twisted cartesian products, Moore–Postnikov towers).
