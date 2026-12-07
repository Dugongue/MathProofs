# Exact prime spectra of finite H-space extension problems: proofs

**Status: written proof, not independently audited.** Items marked CONDITIONAL use a Hexagon work at the named step.

## 0. Setting

Y is a fixed finite simply connected simplicial complex, d ≥ 3, and W = P_{d−1}Y is its Postnikov stage. We are in the *finite case*: π_i(Y) is finite for 2 ≤ i < d and not all of these groups vanish. Put

- P_Y = the set of primes dividing |π_i(Y)| for some 2 ≤ i < d (nonempty), and m = ∏_{p ∈ P_Y} p.

EXT(Y,d): given a finite simplicial pair (X, A) with dim X ≤ d and a simplicial map f: A → Y, decide whether f extends to X → Y. Since (W, Y) is d-connected, this is the same as extension to X → W.

**Template.** Fix a Kan complex model of W with finitely many simplices in each dimension and a simplicial map Y → W. The template 𝕎 has one sort W_n of n-simplices for each n ≤ d, the face relations {(ω, ∂_iω)}, and a singleton unary relation {ω} (a *mark*) for every simplex ω in the image of Y → W. Sorts are merged into one domain with unary sort predicates. On ordered inputs, EXT(Y,d) is CSP(𝕎) restricted to a first-order definable class of well-formed inputs; this and the following are from [HexagonManinCrossovers, §X1(a)] and [BoundedWidthExtension, §2]:

- if W is an H-space, 𝕎 has a Mal'cev polymorphism, so its core has a WNU;
- if W is not an H-space, the core of 𝕎 has no Taylor (equivalently no WNU) polymorphism.

**Choice of model.** We use the cochain (Postnikov tower) model of §1. It is a minimal Kan complex, being built from a point by principal twisted cartesian products with minimal fibres K(π, n). Minimal Kan complexes of the same homotopy type are isomorphic (May, *Simplicial Objects*, §9–10). So the template coincides, up to isomorphism, with the one built on "the minimal Kan model" in the earlier work, with the marks transported along the isomorphism.

**Notation from the two Hexagon works.** L_p is the structure on F_p with the ternary relations x + y − z = c, c ∈ F_p. For a structure C, S(C) = {p : C pp-constructs L_p}. C+ is C expanded by all singleton unary relations. FPR_Ω is fixed-point logic with counting and rank operators over F_p, p ∈ Ω (Hexagon 2612.00676, §1; 2612.00692, §1).

## 1. The cochain model and its multiplication

Build W by its Postnikov tower: W_1 = Δ^0 and

 (W_{j+1})_n = { (x, b) : x ∈ (W_j)_n, b ∈ C^{j+1}(Δ[n]; π_{j+1}) normalized, δb = x^*c_j },

where c_j is a normalized cocycle on W_j representing the k-invariant κ_j ∈ H^{j+2}(W_j; π_{j+1}). Each W_{j+1} → W_j is a Kan fibration with fibre the minimal model of K(π_{j+1}, j+1), each W_j has one vertex and finitely many simplices in each dimension, and W = W_{d−1}. Lifting a simplicial map h: S → W_j (S any simplicial set) to W_{j+1} is the same as choosing a normalized cochain b ∈ C^{j+1}(S; π_{j+1}) with δb = h^*c_j. Write e for the unique vertex and its degeneracies.

When W is an H-space, [BoundedWidthExtension, §4, "Models"] gives a choice of the c_j and cochains θ_j on W_j × W_j vanishing on W_j ∨ W_j such that

 (x, b)·(y, b') = (xy, b + b' + θ_j(x, y))

is a strictly unital simplicial multiplication on every W_{j+1}, with each projection W_{j+1} → W_j a strict homomorphism, and with μ_j^*c_j − p_1^*c_j − p_2^*c_j = δθ_j (so κ_j is primitive). By induction on j, for every simplex x the left translation y ↦ x·y and the right translation y ↦ y·x are bijections of the n-simplices: at the bottom stage the operation is addition of cocycles, and at stage j+1 the equation (x,b)·(y,b') = (z,b'') determines y by induction and then b' = b'' − b − θ_j(x, y). Hence *strict left division* x\z exists, is unique, and commutes with faces.

## 2. Cyclic polymorphisms

**Theorem A.** Suppose W is an H-space and l ≥ 2 is coprime to m. Then there is a simplicial map T: W^l → W, defined on the d-skeleton of W^l, such that

- T(x_1, …, x_l) = T(x_2, …, x_l, x_1) for all simplices (strict cyclicity), and
- T(x, …, x) = x for every simplex x of dimension ≤ d (strict idempotence).

Consequently 𝕎 and 𝕎+ have an idempotent cyclic polymorphism of arity l, and so does the core of 𝕎.

Write S = sk_d(W^l), a finite simplicial set, Δ: sk_d W → S the diagonal (a simplicial subset fixed pointwise by the cyclic group C_l rotating the factors), g the generator of C_l, and ι: sk_d W → W the inclusion. Fix l' with l·l' ≡ 1 modulo the exponents of all π_i, i < d.

**Step 1 (counting based maps).** *For every finite pointed simplicial set K, the set Λ(K) = [K, W]_* of based homotopy classes is finite of order prime to l.*

Let Λ_j = [K, W_j]_*. Pointwise strict multiplication makes Λ_j a finite set with a two-sided unit in which every left translation is a bijection (strict left division, §1). The following maps preserve products:

- κ: Λ_j → H^{j+2}(K, *; π_{j+1}), F ↦ F^*[c_j] (because μ_j^*c_j − p_1^*c_j − p_2^*c_j is a coboundary);
- pr: Λ_{j+1} → Λ_j;
- i: H^{j+1}(K, *; π_{j+1}) → Λ_{j+1}, induced by the fibre inclusion b ↦ (e, b), a strict homomorphism since θ_j(e, e) = 0.

If ψ: L → L' preserves products, L has bijective left translations and L' has injective ones, then all nonempty fibres of ψ have the same size: ψ(y) = ψ(x) iff ψ(x\y) is the unit, so the fibre over ψ(x) is x·ψ^{-1}(unit). Hence |L| = |ψ^{-1}(unit)|·|ψ(L)|. The image of κ is a finite subset of a finite abelian group closed under addition, so a subgroup, and its order divides |H^{j+2}(K,*;π_{j+1})|. By the lifting criterion, pr(Λ_{j+1}) = κ^{-1}(0). By homotopy lifting, pr^{-1}(unit) = i(H^{j+1}(K,*;π_{j+1})), whose order divides |H^{j+1}(K,*;π_{j+1})|. Therefore

 |Λ_{j+1}| · |κ(Λ_j)| = |Λ_j| · |i(H^{j+1})|.

The cohomology groups are finite with orders made of primes in P_Y. Starting from |Λ_1| = 1, induction gives that |Λ_j| is prime to l for all j. ∎

**Step 2 (an invariant homotopy class).** *If l is a power of a prime q ∉ P_Y, there is a simplicial F: S → W with F∘Δ = ι and F∘g ≃ F rel Δ.*

Let E be the set of simplicial maps F: S → W with F∘Δ = ι, and π_0(E) its set of homotopy classes rel Δ. E is nonempty: it contains p_1, the projection to the first factor. The map G ↦ p_1·G (pointwise strict product) is a bijection from {G: S → W, G∘Δ = e} to E, with inverse F ↦ p_1\F. Indeed (p_1·G)∘Δ = ι·e = ι and (p_1\F)∘Δ = ι\ι = e. The same formulas applied to S × Δ[1] carry homotopies rel Δ to homotopies rel Δ. Hence π_0(E) is in bijection with [S/Δ, W]_*, which is finite of order prime to q by Step 1. The group C_l acts on π_0(E) by F ↦ F∘g, because g fixes Δ pointwise. Every orbit has size a power of q, and |π_0(E)| is prime to q, so some orbit is a single point. ∎

**Step 3 (lifting one stage, keeping invariance).** Suppose T_j: S → W_j is simplicial, strictly C_l-invariant, satisfies T_j∘Δ = pr_j∘ι, and is homotopic rel Δ to pr_j∘F with F as in Step 2. Then there is a strictly invariant T_{j+1}: S → W_{j+1} over T_j with T_{j+1}∘Δ = pr_{j+1}∘ι and T_{j+1} ≃ pr_{j+1}∘F rel Δ.

*Proof.* Lift a homotopy rel Δ from pr_j∘F to T_j through the Kan fibration W_{j+1} → W_j, starting at pr_{j+1}∘F and constant on Δ. Its end is (T_j, b_0) for a cochain b_0 with δb_0 = T_j^*c_j, b_0 equal to the given cochain on Δ, and (T_j, b_0) ≃ pr_{j+1}∘F rel Δ.

Let Γ be the set of cochains b with δb = T_j^*c_j, b|_Δ = b_0|_Δ and (T_j, b) ≃ pr_{j+1}∘F rel Δ.

(a) *Γ is C_l-stable.* If b ∈ Γ then (T_j, g^*b) = (T_j, b)∘g ≃ pr_{j+1}∘F∘g ≃ pr_{j+1}∘F rel Δ.

(b) *Γ is a union of cosets b_0 + {z : [z] ∈ D} for a C_l-stable subgroup D ≤ H := H^{j+1}(S, Δ; π_{j+1}).* For a loop h of maps S → W_j rel Δ based at T_j, lift h starting from (T_j, b), constant on Δ, and let d(h) ∈ H be the class of (end cochain) − b. This does not depend on the chosen lift: two lifts differ by a relative cocycle on (S × Δ[1], S × 0 ∪ Δ × Δ[1]), a pair with zero relative cohomology. It does not depend on b: replacing b by b + z, with z a relative cocycle, shifts every lift by z. The map d is additive under concatenation, so D = {d(h)} is a subgroup. Two lifts (T_j, b), (T_j, b') are homotopic rel Δ iff [b' − b] ∈ D: a homotopy projects to such a loop h, and conversely lifts differing by a relative coboundary are vertically homotopic. Finally g^*d(h) = d(h∘g), so D is C_l-stable. Thus Γ = {b : [b − b_0] ∈ D}.

(c) *Averaging.* Put b̄ = l' Σ_{k=0}^{l−1} (g^k)^*b_0. Then b̄ is C_l-invariant. Also δb̄ = l'·l·T_j^*c_j = T_j^*c_j, since T_j is invariant. On Δ, which g fixes, b̄ = l'l·b_0 = b_0. Further b̄ − b_0 = l' Σ_k ((g^k)^*b_0 − b_0), because (l'l − 1) kills the coefficients. Each (g^k)^*b_0 − b_0 is a relative cocycle whose class lies in D, by (a) and (b). So [b̄ − b_0] ∈ D and b̄ ∈ Γ. Put T_{j+1} = (T_j, b̄). It is strictly invariant because both coordinates are. ∎

**Step 4 (induction).** Let l be a power of a prime q ∉ P_Y and choose F by Step 2. Start with T_1 = the constant map to the point W_1. The hypotheses of Step 3 hold at every stage. Lifting is possible at stage j because pr_j∘F lifts and the relative obstruction class is a homotopy invariant rel Δ. After d − 2 steps, T = T_{d−1}: S → W is strictly C_l-invariant, with T∘Δ = ι. That is Theorem A for prime powers.

For general l coprime to m, write l = l_1 l_2 ⋯ as a product of prime powers. Cyclic idempotent terms compose: if c_a, c_b are cyclic of arities a, b, then

 t(x_1, …, x_{ab}) = c_a( c_b(x_1, x_{1+a}, …, x_{1+(b−1)a}), …, c_b(x_a, x_{2a}, …, x_{ab}) )

is cyclic of arity ab. Rotating the input by one place cyclically permutes the first a − 1 inner blocks into the next ones, and turns the last block into the first block rotated by one place; c_b absorbs that rotation and c_a absorbs the permutation of blocks. The term is again strictly simplicial and idempotent. ∎

**Passing to the relational template.** For n ≤ d, the n-simplices of W^l are the l-tuples of n-simplices, and T commutes with faces. On mixed-sort tuples, let T return the least entry in a fixed linear order of the domain; this value is invariant under rotation. No relation of 𝕎 has entries of different sorts in one coordinate, so T is a polymorphism. It is idempotent everywhere, so it also preserves all singletons and is a polymorphism of 𝕎+. If r: 𝕎 → C is a retraction onto the core, then r∘T restricted to C is cyclic and idempotent. ∎

**Remark (sharpness).** BoundedWidthExtension Lemma 1 shows that a cyclic polymorphism of prime arity r on the homotopy-class structure forces r·s = id on all π_i, so r ∉ P_Y. Theorem A is the converse for the simplicial template.

## 3. The spectrum

**Theorem B.** In the finite case:

1. If W is an H-space, then S(core 𝕎) = S(𝕎) = S(𝕎+) = P_Y.
2. If W is an H-space, then for every l ≥ 2 the following are equivalent: the core of 𝕎 has a cyclic polymorphism of arity l; it has a WNU polymorphism of arity l (for l ≥ 3); gcd(l, m) = 1. The same holds for 𝕎+.
3. If W is not an H-space, S(core 𝕎) is the set of all primes.

*Proof of "P_Y ⊆ S(𝕎)".* Let p ∈ P_Y, choose k < d and g ∈ π_k(Y) of order p, and represent g by a simplicial map of a triangulated sphere Σ_g into Y; its image in W consists of marked simplices. Consider the following pp-interpretation in 𝕎.

- *Domain.* Tuples of simplices forming a simplicial map x: Σ → W from a fixed ordered triangulation Σ of S^k that extends over a fixed finite complex C_p ⊇ Σ: the mapping cone of a simplicial degree-p map of spheres into Σ. Since W is Kan, x extends iff p[x] = 0, so the classes realised are exactly π_k(W)[p].
- *Equivalence.* "Homotopic": there is a map of a fixed triangulated cylinder Σ × I with the two given ends. W is Kan and simply connected, so this is free homotopy, which is the relation [x] = [x'] in π_k(W).
- *Relations.* R_c(x, y, z) for c ∈ F_p: the linear gadget of [BoundedWidthExtension, §1.1] imposing [x] + [y] − [z] = c·g. It consists of spheres joined to x, y, z by cylinders, the marked sphere Σ_g, and one (k+1)-cell.

All of these are pp formulas in the face relations and marks, of dimension ≤ d. The interpreted structure has domain π_k(W)[p] ≅ F_p^s, s ≥ 1, and relations [x] + [y] − [z] = c·g. It is homomorphically equivalent to L_p. In one direction use c ↦ c·g. In the other use any F_p-linear φ: π_k(W)[p] → F_p with φ(g) = 1. pp-interpretations are pp-constructions (Barto–Opršal–Pinsker 2018), so p ∈ S(𝕎). This is the gadget argument of [HexagonManinCrossovers, §X1(b)] written as a pp-construction instead of a first-order reduction.

*Proof of "S(𝕎+) ⊆ P_Y".* Let p ∉ P_Y and put l = p if p is odd and l = 4 if p = 2. By Theorem A, 𝕎+ has an idempotent cyclic polymorphism of arity l. Suppose 𝕎+ pp-constructed L_p. Height-one identities pass along pp-constructions (Barto–Opršal–Pinsker), so L_p would have a polymorphism f of arity l with f(x_1, …, x_l) = f(x_2, …, x_l, x_1). Every polymorphism of L_p is idempotent, since x + x − x = c pins x = c. Preserving x + y − z = 0 makes f additive, so f(x) = Σ a_i x_i with Σ a_i = 1. Cyclicity makes all a_i equal to some a, so l·a = 1 in F_p. This is impossible, since p | l. (This is the elementary half of Lemma 2.1 of Hexagon 2612.00676, re-proved here.)

*Item 1.* S(𝕎) = S(core 𝕎) by homomorphic equivalence, and S(𝕎) ⊆ S(𝕎+). Hence P_Y ⊆ S(𝕎) ⊆ S(𝕎+) ⊆ P_Y.

*Item 2.* If gcd(l, m) = 1, Theorem A gives a cyclic polymorphism, which is a WNU when l ≥ 3. Conversely, let p | gcd(l, m) and let w be a WNU or cyclic polymorphism of the core, of arity l. Then p ∈ S(core) by item 1. Transferring w to L_p as above gives coefficients a with l·a = 1 in F_p: for a WNU, the identities w(y,x,…,x) = w(x,y,x,…,x) = … force equal coefficients. That contradicts p | l.

*Item 3.* The core has no WNU, so by the finite-core Taylor criterion it pp-constructs K_3, which pp-constructs every L_p (Barto–Opršal–Pinsker; this is also the lower-bound paragraph of 2612.00676 §2). ∎

**Remark (no prime is lost without pins).** Proposition 7.1 of 2612.00676 shows that in general omitting singleton pins can lose a prime. Here S(core 𝕎) = S(𝕎+), because the cyclic polymorphisms of Theorem A are idempotent on all of 𝕎.

## 4. Strong balance

**Lemma C.** If W is an H-space, the template 𝕎 built on the cochain model of §1 is strongly balanced in the sense of Dyer–Richerby. Consequently the number of simplicial extensions X → W of f (in that model) is computable in polynomial time (Dyer–Richerby 2013).

*Proof.* Let ψ(x̄) be a pp formula with free variables split into blocks X, Y, Z, and R the relation it defines. After merging equal variables, the variables of ψ are typed (they occur in a sort predicate, a face atom or a mark) or untyped. If the typing is inconsistent then R = ∅. Untyped variables range freely over the whole domain U and contribute a product factor. So consider the typed part. Its solution set Sol is a set of sort-respecting assignments compatible with faces and marks. If Sol ≠ ∅, fix F_0 ∈ Sol. The map G ↦ F_0·G (pointwise strict product) is a bijection from

 Λ_ψ = {typed assignments compatible with faces, sending every marked variable to e}

onto Sol, with inverse F ↦ F_0\F. This uses strict unitality (σ·e = σ, σ\σ = e) and the fact that product and division commute with faces. Λ_ψ is closed under pointwise product. Projecting to the free variables, R_typed = π(F_0)·Q with Q = π(Λ_ψ). Q is closed under product, contains the unit, and has injective (hence, being finite, bijective) left translations. By the fibre-size argument of §2 Step 1, all nonempty fibres of the projection Q → Q_{X∪Y} have the same size. Left translation by π(F_0) is a bijection that respects the block decomposition. Hence the matrix M(a, b) = #{z : R(a, b, z)} is constant on its support. 𝕎 has a Mal'cev polymorphism, so the support, a pp-definable binary relation, is rectangular: its connected components are products A_i × B_i. A constant matrix on a rectangle has rank one. ∎

This is the strict counterpart of the translation property noted in [LiftingCountingCutoff], which classifies the counting complexity of homotopy classes of lifts.

## 5. Consequences for rank logic

**Corollary D (decision).** In the finite case, and for any set of primes Ω:

 EXT(Y, d) is definable in FPR_Ω ⟺ W is an H-space and P_Y ⊆ Ω.

- "⇒" is unconditional. It is [HexagonManinCrossovers, §X1(b),(c)], via Grädel–Pakusa 2019; equivalently it is Theorem B with the lower bound of 2612.00676 §2.
- "⇐" is CONDITIONAL on Theorem 1 of Hexagon 2612.00676: CSP(C) ∈ FPR_Ω whenever C has a WNU and S(C) ⊆ Ω. Apply it to the core of 𝕎, where S = P_Y by Theorem B, and intersect with the first-order well-formedness test. By the same theorem, a single counting-free solvability sentence over the fields F_p, p ∈ P_Y, decides EXT(Y,d).

This settles the "exact prime spectrum conjecture" stated as open in [HexagonManinCrossovers, §X1], conditional on 2612.00676. The earlier conditional upper bound, from Hexagon 2612.00515, needed all primes up to the size of the core. Note the match with complexity: EXT(Y, d) is coMod_mL-complete with m = ∏ P_Y [BoundedWidthExtension, Theorem 3]. The same set of primes P_Y governs both the modular counting class and the rank-logic characteristics.

**Corollary E (exact counts).** Let N(X, A, f) be the number of simplicial extensions in the cochain model. In the finite case, the bit graph of N is definable in FPR_Ω, and so is the threshold query N ≥ t ⟺ W is an H-space and P_Y ⊆ Ω.

- "⇒" is unconditional: N ≥ 1 iff an extension exists, so a definition of the bits defines EXT, and Corollary D "⇒" applies.
- "⇐" is CONDITIONAL on Theorem 1 ((3)⇒(1)) of Hexagon 2612.00692, which requires a strongly balanced template with S(𝕎+) ⊆ Ω. Both hold, by Lemma C and Theorem B.

## 6. Open

- *Homotopy-class counts.* Is the bit graph of the number of homotopy classes rel A of extensions definable in FPR_{P_Y}? (Its complexity is settled in LiftingCountingCutoff.)
- *Fibrewise version.* For lifting problems along a fixed map E → B with finite fibre homotopy, the analogue of Theorem A for fibrewise H-spaces is expected to give the spectrum "primes dividing the fibre homotopy groups"; the averaging step goes through verbatim, but the counting step of §2 needs a fibrewise loop structure.
- *Infinite homotopy.* When some π_i(Y) is infinite the template is infinite, and Theorems 1 of 2612.00676/2612.00692 do not apply.

## References

- Hexagon 2612.00676, Q. Peng and P. Wu, *Exact Prime Spectra of Rank Logic for Finite-Domain and Valued CSPs*. Theorem 1 is used as a named condition; the elementary half of Lemma 2.1 is re-proved.
- Hexagon 2612.00692, Q. Peng and P. Wu, *Exact Counting Constraint Satisfaction Problems in Prime-Field Rank Logic*. Theorem 1 is used as a named condition.
- Hexagon 2612.00515, Q. Peng and P. Wu, *A prime-field rank logic dichotomy for finite-template CSPs* (earlier, weaker upper bound).
- L. Barto, J. Opršal, M. Pinsker, The wonderland of reflections, Israel J. Math. 223 (2018).
- E. Grädel, W. Pakusa, Rank logic is dead, long live rank logic!, J. Symb. Logic 84 (2019).
- M. Dyer, D. Richerby, An effective dichotomy for the counting constraint satisfaction problem, SIAM J. Comput. 42 (2013).
- M. Maróti, R. McKenzie, Existence theorems for weakly symmetric operations, Algebra Universalis 59 (2008).
- J. P. May, *Simplicial Objects in Algebraic Topology* (Postnikov towers, minimal complexes, twisted cartesian products).
- This repository: [BoundedWidthExtension](../BoundedWidthExtension), [HexagonManinCrossovers](../HexagonManinCrossovers) §X1, [LiftingCountingCutoff](../LiftingCountingCutoff).
