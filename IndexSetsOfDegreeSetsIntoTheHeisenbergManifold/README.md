# Index sets of degree sets into the Heisenberg manifold, and Liu's count

Status: Informal, for review.

Crossover with X. Peng, *Mapping degrees to the Heisenberg manifold and undecidability of three-manifold domination*, Hexagon 2612.03117v1 (Dec 2026). All of Peng's theorems are his; what is below is what they imply, combined with classical index-set theory, for the arithmetic hierarchy.

## Summary

Peng's realization theorem (his Theorem 1.3) is *uniform*: from an index of a c.e. set A one computes a closed hyperbolic M with D(M,Y_e) = S(A), where S(A) = {0} ∪ {k²t : k ∈ Z, t ∈ A}. Together with the uniform enumerability of D(M,Y_e) this gives an exact transfer principle: every property of degree sets into Y_e has an index set that is m-equivalent to an ordinary index set of c.e. sets (Lemma 1). From it we get a Rice and a Rice–Shapiro theorem for degree sets into Y_e, and the exact level, with completeness, of about fifteen natural properties. Among them, "D(M,Y) is finite" is only Π⁰₁-complete, because a degree set into Y_e is either {0} or infinite. This contrasts with Σ⁰₂-completeness for the fixed aspherical 9-manifold. A fixed target set B has an index set that is Π⁰₁-, D₂- or Π⁰₂-complete, according to whether B is {0}, finitely generated under squares, or not. The degree sets form an effective distributive lattice into which every countable distributive lattice embeds. They realize every c.e. Turing degree, and they can be simple or maximal. For Liu's count τ_X: its Turing degree is always c.e., and τ_{S³} is computable. On Peng's source, τ_X restricted to *any* infinite set of arguments D computes the halting set relative to D. This strengthens Peng's statement that the graph has no infinite c.e. subset.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Transfer lemma: {M : D(M,Y_e) ∈ 𝒞} ≡_m {i : S(W_i) ∈ 𝒞} for every class 𝒞; hardness already on hyperbolic sources with one fixed H_1 | PROVED modulo Peng Thm 1.3 |
| 2 | Rice: the index set is decidable iff 𝒞 is trivial on square-closed c.e. sets. Rice–Shapiro: it is c.e. iff 𝒞 is given by a c.e. list of finite sets F with "F ⊆ B" | PROVED modulo Peng Thm 1.3 |
| 3 | Dichotomy: D(M,Y_e) is {0} or infinite. "D = {0}" (equivalently "D finite") is Π⁰₁-complete; "D infinite" is Σ⁰₁-complete | PROVED |
| 4 | "D finitely generated under squares" Σ⁰₂-c.; "D = Z", "D = −D", "D ⊆ D′", "D = D′" Π⁰₂-c.; "D cofinite", "D computable", "D creative (1-complete)" Σ⁰₃-c.; "D simple" Π⁰₃-c.; "D Turing complete" Σ⁰₄-c.; "D maximal" Π⁰₄-c. | PROVED modulo Peng and the classical index-set levels (Soare) |
| 5 | Fixed-target trichotomy: for a realizable B, {M : D(M,Y_e) = B} is Π⁰₁-complete if B = {0}, D₂-complete (Σ⁰₁ ∧ Π⁰₁) if B = S(F) with F finite, B ≠ {0}, and Π⁰₂-complete otherwise | PROVED modulo Peng Thm 1.3 |
| 6 | Degree sets into Y_e realize exactly the c.e. Turing degrees, and every c.e. m-degree of a nonempty set. They can be simple in every nonzero c.e. degree and maximal in every high c.e. degree | PROVED modulo Peng, Dekker, Martin |
| 7 | Lattice: the degree sets form a distributive lattice under ∪, ∩ with effective operations on sources. Connected sum of sources gives the sumset. The lattice of c.e. sets embeds with 0 and 1, and so does every countable distributive lattice | PROVED modulo Peng Thm 1.3 |
| 8 | Liu's count: deg_T(τ_M) is c.e. for every M; τ_{S³} is computable; Peng's X has K ≤_T τ_X↾D ⊕ D for every infinite D ⊆ N. Hence τ_X↾D ≡_T 0′ for every infinite c.e. D, and no partial computable function with infinite domain agrees with τ_X on its domain | PROVED (S³: modulo classification of spherical space forms) |
| 9 | Uniform 1-domination: X ↦ τ_X(1) is ≡_T 0′; "M dominates N" (degree 1, both varying) is Σ⁰₁-complete | PROVED modulo Peng Thm 1.1 |
| 10 | List problems: "some D(M_i,Y) ≠ {0}" ≡_W LPO; "infinitely many" ≡_W LPO′ | PROVED modulo the Weihrauch classification of Diophantine list problems |
| — | Which c.e. degrees are degrees of τ_M (only 0 and 0′ known); is the lattice of degree sets isomorphic to the lattice of c.e. sets; is τ_X i.o.-computable | OPEN |

## Conventions

Y_e is the principal circle bundle of Euler number e ≥ 1 over T², and Y = Y_1. For closed connected oriented 3-manifolds, D(M,N) is the set of degrees of maps M → N. 𝒯 is the decidable set of codes of finite triangulations of closed connected oriented 3-manifolds; links of vertices being 2-spheres and orientability are decidable. The degree set is a homotopy invariant, so every index set below is closed under homeomorphism. W_i is the i-th c.e. subset of Z.

S(A) = {0} ∪ {k²t : k ∈ Z, t ∈ A}. A set B is *square-closed* if 0 ∈ B and S(B) = B. 𝓕 is the set of nonzero signed squarefree integers, with a fixed computable bijection n ↦ f_n from N onto 𝓕. Every nonzero t is uniquely t = sf(t)·m² with sf(t) ∈ 𝓕 and m ≥ 1, and sf is computable. Write t ≼ t′ if t′ = k²t for some k ≠ 0. The *classes* {f m² : m ≥ 1}, f ∈ 𝓕, are the connected components of ≼, and a square-closed set is {0} together with an up-set for ≼.

"Γ-complete" means: the set {M ∈ 𝒯 : …} is in Γ, and some Γ-complete set m-reduces to it by a reduction with values closed hyperbolic manifolds with one fixed first homology group (Peng's group from Theorem 1.3, free when e = 1).

Two inputs are used throughout.

(U) *Uniform enumerability.* There is a computable δ : 𝒯 → N with W_{δ(M)} = D(M,Y_e), by simplicial approximation (Löh–Uschold, Computability 12 (2023), Prop. A.1; also Peng §6).

(R) *Uniform realization.* Peng, Hexagon 2612.03117, Theorem 1.3. There is a computable μ : N → 𝒯 such that μ(i) is closed hyperbolic with the fixed H_1, and D(μ(i),Y_e) = S(W_i). Moreover every D(M,Y_e) is square-closed.

## 1. Transfer lemma

**Lemma 1.** For every class 𝒞 of subsets of Z,

  Ind_e(𝒞) := {M ∈ 𝒯 : D(M,Y_e) ∈ 𝒞}  ≡_m  I(𝒞) := {i : S(W_i) ∈ 𝒞}.

I(𝒞) is the ordinary index set of the class 𝒞* = {W c.e. : S(W) ∈ 𝒞}. The reduction I(𝒞) ≤_m Ind_e(𝒞) takes values in hyperbolic manifolds with fixed H_1. The same holds for relations: {(M,M′) : (D(M,Y_e), D(M′,Y_e)) ∈ ℛ} ≡_m {(i,j) : (S(W_i), S(W_j)) ∈ ℛ}.

*Proof.* M ↦ δ(M) reduces Ind_e(𝒞) to I(𝒞), because D(M,Y_e) is square-closed, so S(W_{δ(M)}) = D(M,Y_e). And i ↦ μ(i) reduces I(𝒞) to Ind_e(𝒞) by (R). Inputs outside 𝒯 form a decidable set, sent to a fixed non-member. Pairs are handled coordinatewise. ∎

Two coding devices are used repeatedly. For a c.e. set W ⊆ N put

  A[W] = {f_n : n ∈ W},  A⁺[W] = A[W] ∪ {f p² : f ∈ 𝓕, p prime}.

**Lemma 2.** (a) S(A[W]) ∩ 𝓕 = A[W], and S(A[W]) ≡_T W uniformly. If W ≠ ∅ then S(A[W]) ≡_m W.
(b) S(A⁺[W]) = {0} ∪ A[W] ∪ {non-squarefree nonzero integers}. Its complement is {f_n : n ∉ W}, and S(A⁺[W]) ≡_m W ⊕ N.

*Proof.* (a) k²t with t squarefree is squarefree only if k = ±1. Membership of t ≠ 0 in S(A[W]) holds iff sf(t) ∈ A[W]. For m-reductions, n ↦ f_n reduces W to S(A[W]). For the converse, t ≠ 0 goes to the n with f_n = sf(t), and 0 goes to a fixed element of W. (b) If t = f m² with m ≥ 2, pick a prime p | m. Then t = (m/p)²·(f p²). Squarefree elements arise only from A[W]. ∎

## 2. Rice and Rice–Shapiro for Y_e

**Theorem 2.** Let 𝒞 be a class of square-closed c.e. sets (only its trace on realizable sets matters).
(a) Ind_e(𝒞) is decidable iff 𝒞 is empty or contains every square-closed c.e. set.
(b) Ind_e(𝒞) is c.e. iff there is a c.e. sequence of finite sets F_0, F_1, … with: B ∈ 𝒞 ⟺ ∃k F_k ⊆ B, for all square-closed c.e. B.

*Proof.* By Lemma 1 it is enough to treat I(𝒞) = index set of 𝒞* = {W : S(W) ∈ 𝒞}.
(a) If B_1 ∈ 𝒞 and B_2 ∉ 𝒞, then B_1 ∈ 𝒞* and B_2 ∉ 𝒞*, so 𝒞* is a nontrivial class of c.e. sets. Rice's theorem then makes I(𝒞) undecidable. The converse is trivial.
(b) If I(𝒞) is c.e., Rice–Shapiro gives a c.e. list of finite F_k with W ∈ 𝒞* ⟺ ∃k F_k ⊆ W. Apply this to W = B square-closed, where S(B) = B. Conversely, given such a list, M ∈ Ind_e(𝒞) iff ∃k ∃s F_k ⊆ D_s(M,Y_e), where D_s is the stage-s approximation from (U). This is c.e. ∎

So for instance "D(M,Y) ∋ d" is c.e. and undecidable (F = {d}), as Peng proved. "D(M,Y) ⊆ squares" is not c.e., since no finite set witnesses it. Every nontrivial property of degree sets into Y_e is undecidable, even on hyperbolic sources with fixed H_1.

## 3. The dichotomy and the low levels

**Proposition 3.** D(M,Y_e) is either {0} or infinite. "D(M,Y_e) = {0}" (equivalently "finite") is Π⁰₁-complete, and "D(M,Y_e) infinite" (equivalently "M has a map of nonzero degree to Y_e") is Σ⁰₁-complete.

*Proof.* If t ≠ 0 lies in D then so does tk² for all k, since self-maps of Y_e of degree k² exist (Peng eq. (self); Sun–Wang–Wu–Zheng). Upper bounds come from (U). For hardness take A_x = {1} if x ∈ K, enumerated when x enters K, and A_x = ∅ otherwise. Then S(A_x) is the set of squares together with 0, or {0}. This is Peng's own remark after his Theorem 1.3. ∎

*Contrast.* For the fixed aspherical 9-manifold of the repository package OneAsphericalNineManifoldRealizesAllMappingDegreeSets, "D(M,N) finite" is Σ⁰₂-complete (package RigidClassesDegreeGrowthAndDecidability). For Y_e it drops to Π⁰₁ because the self-degrees of Y_e are infinite. The Σ⁰₂ role of "finite" is taken over by "finitely generated under squares":

**Proposition 4.** "D(M,Y_e) = S(F) for some finite F" is Σ⁰₂-complete.

*Proof.* Upper bound: ∃F [F ⊆ D (Σ⁰₁) ∧ D ⊆ S(F) (Π⁰₁, since S(F) is decidable: t ∈ S(F) iff t = 0 or t/f is a nonzero square for some f ∈ F)]. Hardness: S(A[W_i]) is finitely generated iff W_i is finite, by Lemma 2(a), because different f_n lie in different classes. Fin is Σ⁰₂-complete. ∎

## 4. Π⁰₂ and above

**Theorem 5.** The following are complete at the stated level.
1. "D(M,Y_e) = Z": Π⁰₂. [Here S(Z) = Z.]
2. "D(M,Y_e) = −D(M,Y_e)": Π⁰₂.
3. "D(M,Y_e) ⊆ D(M′,Y_e)" and "D(M,Y_e) = D(M′,Y_e)", both varying: Π⁰₂.
4. "D(M,Y_e) cofinite": Σ⁰₃.
5. "D(M,Y_e) computable": Σ⁰₃.
6. "D(M,Y_e) creative (equivalently 1-complete, m-complete)": Σ⁰₃.
7. "D(M,Y_e) simple": Π⁰₃.
8. "D(M,Y_e) ≡_T 0′": Σ⁰₄.
9. "D(M,Y_e) maximal": Π⁰₄.

*Proof.* Upper bounds are the classical ones for c.e. sets with a uniformly c.e. index (U). Inclusion and equality of c.e. sets are Π⁰₂. Cof, Rec and Cre are Σ⁰₃, Simple is Π⁰₃, Comp is Σ⁰₄, Max is Π⁰₄. Hardness, through Lemma 1, uses the following classical complete sets (Soare, *Recursively enumerable sets and degrees*, Ch. IV and XII): Tot and Inf are Π⁰₂-complete, Cof, Rec and Cre are Σ⁰₃-complete, Simple is Π⁰₃-complete, Comp is Σ⁰₄-complete, Max is Π⁰₄-complete.
1. S(W) = Z iff 𝓕 ⊆ W, since squarefree elements of S(W) lie in W. Then i ↦ A[W_i] gives S(A[W_i]) = Z iff W_i = N (Tot).
2. Let 𝓕₊ = 𝓕 ∩ N with bijection n ↦ g_n. Use A_i = 𝓕₊ ∪ {−g_n : n ∈ W_i}. Then S(A_i) is symmetric iff W_i = N.
3. Fix M′ = μ(index of Z). Then D(M,Y_e) ⊇ D(M′,Y_e) iff D(M,Y_e) = Z, which is item 1. For "⊆", use D(M′,Y_e) ⊆ D(M,Y_e) with the roles swapped.
4. By Lemma 2(b), the complement of S(A⁺[W_i]) is {f_n : n ∉ W_i}. So it is cofinite iff W_i is cofinite (Cof).
5. S(A[W_i]) ≡_T W_i (Lemma 2(a)) (Rec).
6. If W_i is m-complete then K ≤_m W_i ≤_m S(A[W_i]). Conversely, if K ≤_m S(A[W_i]), then S(A[W_i]) is undecidable, so W_i ≠ ∅, and Lemma 2(a) gives S(A[W_i]) ≤_m W_i. So S(A[W_i]) is creative iff W_i is (Cre, using Myhill).
7. By Lemma 2(b), the complement of S(A⁺[W_i]) is the computable bijective image n ↦ f_n of the complement of W_i. Infinite and immune transfer both ways (Simple).
8. S(A[W_i]) ≡_T W_i (Comp).
9. With Lemma 2(b), c.e. supersets V ⊇ S(A⁺[W_i]) correspond to c.e. supersets {n : f_n ∈ V} ⊇ W_i. In the other direction U ⊇ W_i goes to S(A⁺[W_i]) ∪ A[U]. Both "V =* S(A⁺[W_i])" and "V cofinite" are preserved, since all the action is on the complement {f_n : n ∉ W_i} (Max). ∎

*Comparison.* The levels Π⁰₂ (uniform/total), Σ⁰₃ (decidable), Σ⁰₃ (1-complete) and Σ⁰₄ (Turing complete) are exactly the levels found for Hilbert's tenth problem over computable fields in the repository package HilbertTenthIndexSetsAndDegreeSpectra, Theorem B. Through Peng's encoding, degree sets into Y_e behave like H10 over a varying field, with S playing the role of the uniform closure.

## 5. Fixed target sets: a trichotomy

**Theorem 6.** Let B be realizable, i.e. B c.e. and square-closed (Peng Thm 1.3).
(a) If B = {0}, then {M : D(M,Y_e) = B} is Π⁰₁-complete.
(b) If B = S(F) ≠ {0} with F finite, it is D₂-complete, i.e. complete for {X ∩ Y′ : X, Y c.e.}. It is neither Σ⁰₁ nor Π⁰₁.
(c) If B is not of the form S(F) with F finite, it is Π⁰₂-complete.

*Proof.* (a) is Proposition 3.
(b) Upper bound: F ⊆ D is Σ⁰₁, and D ⊆ S(F) is Π⁰₁ because S(F) is decidable. Hardness: choose c ∈ 𝓕 \ B. It exists because S(F) meets only finitely many classes. Given (x,y), let A_{x,y} be the union of F, enumerated if x ∈ K, and {c}, enumerated if y ∈ K. If x ∉ K, then S(A_{x,y}) is {0} or contains c, so it is not B. If y ∈ K, then c ∈ S(A). If x ∈ K and y ∉ K, then S(A) = B. So {(x,y) : x ∈ K, y ∉ K}, which is D₂-complete, reduces. A D₂-complete set is neither Σ⁰₁ nor Π⁰₁.
(c) Upper bound: equality of c.e. sets is Π⁰₂. Hardness: list B \ {0} as b_0, b_1, … (B is infinite by Proposition 3). Put A_i = {b_n : n < |W_i|}, which is c.e. uniformly in i. If W_i is infinite, S(A_i) = B. If W_i is finite, S(A_i) is generated by a finite set, so it is not B. Inf is Π⁰₂-complete. ∎

Peng's Theorem 1.1 lives inside case (b). There B = S_d = S({d}) and the alternative S_d \ {d} = S({4d, 9d}) are both finitely generated, so his family realises the Σ⁰₁ half of D₂ on a promise.

## 6. Degrees realized; simple and maximal degree sets

**Theorem 7.** (a) {deg_T D(M,Y_e)} is exactly the set of c.e. Turing degrees, already on hyperbolic sources with fixed H_1. Every m-degree of a nonempty c.e. set is the m-degree of some D(M,Y_e).
(b) For every nonzero c.e. degree **a** there is a closed hyperbolic M with D(M,Y_e) simple of degree **a**. For every high c.e. degree **h** there is M with D(M,Y_e) maximal of degree **h**. In the maximal case the set of degrees *not* realized is cohesive: no computable set splits it into two infinite parts.

*Proof.* (a) D is c.e. by (U). Conversely use S(A[W]) ≡_T W, and ≡_m when W ≠ ∅ (Lemma 2(a)).
(b) Simple sets exist in every nonzero c.e. degree (Dekker), and maximal sets exactly in the high c.e. degrees (Martin). Take such W ⊆ N and use S(A⁺[W]) ≡_m W ⊕ N ≡_T W, together with Lemma 2(b) and items 7 and 9 of Theorem 5. ∎

So a hyperbolic 3-manifold can map onto Y with every non-squarefree degree, while the squarefree degrees it misses form a cohesive set.

## 7. The lattice of degree sets

Let ℒ_e = {D(M,Y_e)} = {square-closed c.e. sets}, ordered by inclusion.

**Theorem 8.**
(a) ℒ_e is closed under ∪, ∩ and the sumset B + B′. It is effective: from M, M′ one computes a hyperbolic M″ with D(M″,Y_e) = D(M,Y_e) ∪ D(M′,Y_e), and likewise for ∩. Moreover D(M # M′, Y_e) = D(M,Y_e) + D(M′,Y_e).
(b) The map W ↦ S(A[W]) is a lattice embedding of the lattice ℰ of c.e. subsets of N into ℒ_e, sending ∅ ↦ {0} and N ↦ Z.
(c) Every countable distributive lattice L lattice-embeds into ℒ_e. So there are closed hyperbolic M_x (x ∈ L) such that x ≤ y ⟺ D(M_x,Y_e) ⊆ D(M_y,Y_e), with joins realized by unions and meets by intersections.

*Proof.* (a) S(A ∪ A′) = S(A) ∪ S(A′), and the intersection of two square-closed sets is square-closed and c.e. Apply μ to the indices obtained from δ(M), δ(M′). For the sumset: Y_e is aspherical, so a map M # M′ → Y_e restricts to a null-homotopic map on the separating 2-sphere. By homotopy extension it factors through the pinch M # M′ → M ∨ M′, and the degrees add. Conversely, maps M → Y_e and M′ → Y_e can be homotoped to be constant on small balls and glued along the connected-sum sphere. This gives a map of degree equal to the sum. (Peng uses the same pinch argument in his Lemma 5.1.)
(b) Distinct f_n lie in distinct classes. So S(A[W]) ∩ S(A[V]) = S(A[W ∩ V]), and S(A[W]) ∪ S(A[V]) = S(A[W ∪ V]). Injectivity follows from Lemma 2(a).
(c) L embeds in a countable Boolean algebra (its free Boolean extension), hence in the countable atomless Boolean algebra, realized as the clopen sets of 2^N. Send a clopen set given as a union of cylinders [σ] with |σ| = ℓ to the union of the residue classes {n : n ≡ Σ_j σ_j 2^j mod 2^ℓ}. This is an injective Boolean homomorphism into the decidable subsets of N, hence a lattice embedding into ℰ. Compose with (b) and realize by μ. ∎

ℒ_e is atomless, like ℰ: S({t}) strictly contains S({4t}). Its complemented elements are exactly S(A) with A ⊆ 𝓕 decidable, a Boolean algebra isomorphic to that of the recursive sets. Indeed, a complement in ℒ_e must be an up-set whose complement is also an up-set, hence a union of whole classes. So ℰ and ℒ_e are bi-embeddable with the same complemented part. We do not know whether they are isomorphic.

*Remark (domination).* If M → M′ has degree 1, then D(M′,Y_e) ⊆ D(M,Y_e). The order of Theorem 8 is therefore a coarsening, reversed, of the domination preorder, as seen through Y_e.

## 8. Liu's cumulative count

τ_M(d) = #{N up to homeomorphism : ∃ j ∈ D(M,N), 0 < |j| ≤ d} (Liu, arXiv 1107.5855, Question 7.2). It is finite by Liu's Corollary 1.3.

**Theorem 9.**
(a) For every M, τ_M has a c.e. Turing degree, namely that of G_M = {(d,h) : τ_M(d) ≥ h}. In particular τ_M ≤_T 0′ (Peng).
(b) τ_{S³}(d) = #{spherical 3-manifolds N : |π_1 N| ≤ d}, which is computable.
(c) Let X be Peng's source from his Theorem 1.2. For every infinite D ⊆ N, K ≤_T τ_X↾D ⊕ D, uniformly in D. Hence τ_X↾D ≡_T 0′ for every infinite c.e. D, and no partial computable ψ with infinite domain agrees with τ_X on dom ψ. Peng's graph statement is the case where ψ has a c.e. graph.
(d) The co-graph {(d,h) : h ≠ τ_X(d)} has infinite c.e. subsets, e.g. {(d,h) : h < stage-s lower approximation}. So graph immunity cannot be strengthened to bi-immunity.

*Proof.* (a) G_M is c.e.: enumerate triangulated targets and simplicial maps from subdivisions of M, and remove duplicates by Kuperberg's homeomorphism algorithm (arXiv 1508.06720, Thm 1.1), testing both orientations. Clearly G_M ≤_T τ_M. Conversely τ_M(d) is the least h with (d,h+1) ∉ G_M, and this exists by finiteness, so τ_M ≤_T G_M.
(b) A map S³ → N of nonzero degree has image of finite index in π_1 N. The image is trivial, so π_1 N is finite and N is spherical (elliptization, Perelman). Every map S³ → N lifts to the universal cover S³, so D(S³,N) = |π_1 N|·Z. The spherical manifolds with |π_1| ≤ d form an explicit finite list: free isometric actions of finite subgroups of SO(4) of order ≤ d, up to conjugacy. Homeomorphic spherical manifolds are isometric (Reidemeister–Brody for lens spaces; in general by the classification of spherical space forms). This is PROVED modulo that classification.
(c) Given i, use the oracle D to find d ∈ D with d ≥ 2p_i². Then read τ_X(d) and continue exactly as in Peng's proof of Theorem 1.2. Enumerate targets until τ_X(d) distinct ones are found. This is the complete list. Take q prime with b < q < 2b, where b = ⌊d/(2p_i)⌋, and m = p_i q, so d/2 < m ≤ d. Then Y # L(m,1) is on the list iff i ∈ K, by Peng's (lens) and (prime). If ψ is partial computable with infinite domain and agrees with τ_X there, apply this with D = dom ψ, which is c.e., so K would be computable.
(d) is immediate from (a). ∎

**Proposition 10.** (a) The function X ↦ τ_X(1) is Turing equivalent to 0′, and so is the map X ↦ (finite list of targets dominated with degree ±1). (b) "M has a map of degree 1 (or ±1, or ±d) to N", with M and N both varying, is Σ⁰₁-complete.

*Proof.* (a) Upper bound by (a) of Theorem 9, uniformly in X. Lower bound: take Peng's Theorem 1.1 family with d = 1. Then D(M_n,Y) is either the set of squares with 0, or that set minus {1}. Since −1 is never a degree, Y is on the degree-±1 list of M_n iff n ∈ K. Knowing τ_{M_n}(1) one enumerates the full list and checks for Y.
(b) The upper bound is the search for maps. Hardness is Peng's Theorem 1.1 with N = Y. ∎

## 9. Weihrauch view of list problems

**Proposition 11.** For computable sequences of triangulated sources (M_i), the problem "is D(M_i,Y_e) ≠ {0} for some i" is Weihrauch-equivalent to LPO, and "for infinitely many i" to LPO′.

*Proof.* Peng's uniform encoding (R) and DPRM translate sources into Diophantine equations and back, computably and pointwise. A source with D ≠ {0} corresponds to a solvable equation. So both list problems are Weihrauch-equivalent to the corresponding Diophantine list problems. Those are ≡_W LPO and LPO′ by Theorem 2.1 of the repository package WeihrauchDegreesOfDiophantineDecisionAndSearch. Directly for LPO: given p ∈ 2^N, output M_i = Y if p(i) = 1 and S³ otherwise; the upper bound is one Σ⁰₁ question about the sequence. ∎

## Open questions

1. **Degrees of Liu's count.** Which c.e. degrees are deg_T(τ_M)? Only 0 (S³) and 0′ (Peng) are known. The obstruction to building an intermediate degree is the upper bound: τ_M counts *all* targets, so one must control D(M,N) ∩ [−d,d] for every N (Seifert, graph, other Nil manifolds, connected sums), not only for Y and Y # L(m,1). Conjecture: every c.e. degree occurs.
2. **i.o. computability.** Is there a total computable g with g(d) = τ_X(d) for infinitely many d, for Peng's X? Theorem 9(c) excludes this only when the correct arguments form a c.e. set.
3. **Computable bound.** Is τ_M bounded by a computable function of d, uniformly in M? Liu's finiteness proof may or may not be effective. If it is, τ_M is ω-c.e. uniformly.
4. **Index set of "τ_M computable".** It is Σ⁰₃. Is it Σ⁰₃-complete? Same obstruction as in 1.
5. **Lattice.** Is ℒ_e ≅ ℰ? Is the theory of ℒ_e (with S-closure structure forgotten) decidable or undecidable, as for ℰ (Harrington–Nies)?
6. **Domination order.** Does every computable partial order embed effectively into closed oriented 3-manifolds under degree-1 domination? What is the arithmetic complexity of the relation "D(M,N) ⊆ D(M′,N)" for N varying as well?
7. **Fixed cohomology ring.** Do Theorems 5–6 survive when the integral cohomology ring is fixed (as in Peng's Theorem 1.1) rather than only H_1?

## Credits

X. Peng, Hexagon 2612.03117 (Theorems 1.1–1.3, Lemma 5.1, the proof of Theorem 1.2). Löh–Uschold (c.e. of degree sets). Sun–Wang–Wu–Zheng (self-degrees of Y_e). Liu (finiteness, Question 7.2). Kuperberg (homeomorphism algorithm). Derbez–Sun–Wang (targets with infinite degree sets). Rice, Rice–Shapiro, Myhill, Dekker, Martin; index-set levels as in Soare, *Recursively enumerable sets and degrees*. DPRM (Davis, Putnam, Robinson, Matiyasevich). Perelman (elliptization); Reidemeister, Brody (lens spaces). Repository packages used: HilbertTenthIndexSetsAndDegreeSpectra, WeihrauchDegreesOfDiophantineDecisionAndSearch, RigidClassesDegreeGrowthAndDecidability, OneAsphericalNineManifoldRealizesAllMappingDegreeSets, HomotopyDominationAndDegreeOne. Prior art: the transfer lemma is an immediate consequence of Peng's uniform Theorem 1.3. We did not find the individual hierarchy placements, the trichotomy, the lattice embeddings or the strengthening of the Liu-count result in Peng's paper or in the packages read.
