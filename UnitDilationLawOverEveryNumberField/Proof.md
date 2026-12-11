# The unit dilation law over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

Conventions are those of the package UnitDilationLaw. Groups carry constants; DP(G) is the Diophantine problem (solvability of finite systems of equations with constants from a fixed finitely generated subgroup). A structure is *pe-interpretable* in G if it is interpreted by positive-existential formulas with constants. K is a number field, O_K its ring of integers, O_{K,S} its ring of S-integers for a finite set S of primes. For a linear algebraic group G ⊆ GL_n over K and a subring R ⊆ K, G(R) = G(K) ∩ GL_n(R).

Inputs.

- **(★)** For every number field K, ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4). Hence H10(K) is Σ⁰₁-complete.
- **(UDL)** From UnitDilationLaw: Lemma 1.1 (dilation lemma), Lemma 2.1 (norm trick over any number field), Lemma 2.2 (Waring with a fixed pattern over any field of characteristic 0), Lemma 3.3 (finite generation of centralisers over a number field), Definition 3.1 of (SD), the interpretation part of Theorem 3.2 (if G satisfies (SD) over k then (k, +, ·) is pe-interpretable in G(k) with finitely many constants, so H10(k) Karp-reduces to DP(G(k))), and Proposition 3.4 (cases where (SD) holds). All of these were proved there for an arbitrary number field k; only the final undecidability step was restricted to k = ℚ or k totally real.
- **(DG)** Dahmani–Guirardel (arXiv 0901.1830): DP is decidable for hyperbolic groups, possibly with torsion, and for virtually free groups.
- **(VA)** Finitely generated virtually abelian groups have decidable first-order theory (Ershov, Romanovskii, Noskov), hence decidable DP.

## 1. The dilation law over every number field

**Theorem 1.1.** Let K be a number field and G a linear algebraic group over K satisfying (SD) over K. Then DP(G(K)) is Σ⁰₁-complete under many-one reductions.

*Proof.* G(K) is a computable group (K is a computable field and G is given by equations), so DP(G(K)) is Σ⁰₁: enumerate tuples of K-points and check the equations. By (UDL) Theorem 3.2, H10(K) Karp-reduces to DP(G(K)). By (★), H10(K) is Σ⁰₁-complete. ∎

**Corollary 1.2.** For every number field K, DP is Σ⁰₁-complete for:
Aff(K) = K ⋊ K^×; B_2(K) (upper triangular, in SL_2 and in GL_2); SL_2(K), GL_2(K), PGL_2(K); SL_n(K), GL_n(K), Sp_{2n}(K) and every split or quasi-split absolutely almost simple G(K) of positive K-rank; SL_n(D) and GL_n(D) for n ≥ 2 and D a central division algebra over K; SO(q)(K) for every isotropic q = xy ⊥ q_0 with dim q_0 ∈ {1} ∪ [3, ∞); and products of any of these with arbitrary linear groups.

*Proof.* (UDL) Proposition 3.4 (a)–(e) gives (SD) over K in each case; apply Theorem 1.1. PGL_2: (SD) for PGL_2 holds by 3.4(b) (split, adjoint). ∎

The cases with K not totally real (imaginary quadratic fields, cyclotomic fields ℚ(ζ_m) with m ≥ 3, every field with a complex place) are new. The explicit interpretations of UnitDilationLaw carry over verbatim: for Aff(K), constants t = (2, 0), u = (1, 1), pattern N = 1, (+, +); for SL_2(K), constants diag(2, 1/2) and u(1), pattern N = 2, (+, +, −, −).

## 2. The integral obstruction over O_{K,S}

**Proposition 2.1 (scales are S-units).** Let G ⊆ GL_n be a linear algebraic group over K, V ⊆ G a commutative unipotent K-subgroup, R = O_{K,S}, and g ∈ G(R) an element normalising V and acting on it by a scalar c ∈ K^×. Then c ∈ O_{K,S}^×. In particular over R = O_K, c is a unit of O_K.

*Proof.* As in UnitDilationLaw, Proposition 4.1, with primes of K in place of rational primes. log: V(K) → Lie V(K) ⊆ M_n(K) is a group isomorphism, polynomial of degree < n. Let M = log(V(K) ∩ GL_n(R)), an additive subgroup. For X ∈ Lie V(K) nonzero, exp(sX) = Σ_{k<n} s^k X^k / k! lies in GL_n(O_K) for every rational integer s divisible by a suitable integer (clear the denominators of the entries of X^k/k!), so M ≠ 0; pick X_0 ∈ M ∖ {0}. For v ∈ V(K) ∩ GL_n(R), log v = Σ_{k<n} (−1)^{k+1}(v − 1)^k / k has entries in (1/n!)R. Conjugation by g and g⁻¹ preserves V(K) ∩ GL_n(R), and log(gvg⁻¹) = c·log v, so cM = M and c^j M = M for all j ∈ ℤ. If c ∉ R^×, there is a prime 𝔮 ∉ S with v_𝔮(c) ≠ 0; replacing c by c⁻¹ we may assume v_𝔮(c) < 0. Then v_𝔮 of some entry of c^j X_0 tends to −∞, while every entry of an element of M has v_𝔮 ≥ −v_𝔮(n!), because R ⊆ O_{K,𝔮}. Contradiction. ∎

**Corollary 2.2 (inert fields).** If O_K^× is finite, that is K = ℚ or K imaginary quadratic, then for every G, every finite F ⊆ G(O_K) and every V as in (SD), the scales of C_{G(O_K)}(F) on V are roots of unity in K, a finite group. The dilation lemma never applies to G(O_K) with an infinite ring.

## 3. The flip theorem over number fields

**Theorem 3.1 (number-field flip).** Let K be a number field and G a linear algebraic group over K such that
(i) G(O_K) is hyperbolic, virtually free, finitely generated virtually abelian, or a direct product of finitely many such groups; and
(ii) G satisfies (SD) over K.
Then DP(G(O_K)) is decidable and DP(G(K)) is Σ⁰₁-complete.

*Proof.* (ii) and Theorem 1.1 give the field side. (i), (DG) and (VA) give the integral side; a system over a direct product splits into independent systems over the factors. ∎

**Theorem 3.2 (the flip lives only over inert fields).** Let G satisfy (SD) over K with [K : ℚ] ≥ 2. If condition (i) of Theorem 3.1 holds, then K is imaginary quadratic. More precisely:
(a) if [K : ℚ] ≥ 2, then G(O_K) is neither hyperbolic nor virtually free;
(b) if O_K^× is infinite, then G(O_K) is not virtually abelian, and is not a direct product of hyperbolic, virtually free and virtually abelian groups.

*Proof.* Let V, C, χ be as in (SD) over K. V is K-isomorphic to G_a^m (m ≥ 1) via log, and V(O_K) = V(K) ∩ GL_n(O_K) is commensurable with a lattice in V(K) ⊗ ℝ ≅ ℝ^{m[K:ℚ]}, so it is free abelian of rank m[K : ℚ].

(a) V(O_K) ≅ ℤ^{m[K:ℚ]} contains ℤ². Hyperbolic groups, and in particular virtually free groups, contain no ℤ².

(b) By (UDL) Lemma 2.1 the character χ is nontrivial on a maximal K-torus T of C°, and K-rational characters of T restrict nontrivially to its maximal K-split subtorus S (a K-rational character trivial on S is trivial on T up to torsion, since X*(T)^{Gal} ⊗ ℚ = X*(S) ⊗ ℚ). S(O_K) = S(K) ∩ GL_n(O_K) is an arithmetic subgroup of S ≅ G_m^r, commensurable with (O_K^×)^r, so χ(S(O_K)) contains an element u of infinite order when O_K^× is infinite. Pick s ∈ S(O_K) with χ(s) = u. Then the subgroup generated by V(O_K) and s is V(O_K) ⋊ ⟨s⟩, with s acting by multiplication by u. This group is not virtually abelian: a finite-index subgroup contains s^k (k ≥ 1) and a finite-index sublattice Λ' of V(O_K), and s^k commutes with Λ' only if u^k = 1. A subgroup of a virtually abelian group is virtually abelian, so G(O_K) is not virtually abelian. It is not hyperbolic and not virtually free since it contains V(O_K) ⋊ ⟨s⟩, a solvable group that is not virtually cyclic (solvable subgroups of hyperbolic groups are virtually cyclic). For a direct product H_1 × ⋯ × H_r of hyperbolic, virtually free or virtually abelian groups: the solvable subgroup V(O_K) ⋊ ⟨s⟩ projects to each factor with virtually abelian image (solvable subgroups of hyperbolic groups are virtually cyclic, and subgroups of virtually abelian groups are virtually abelian), so it embeds in a virtually abelian group, a contradiction.

Combining: if O_K^× is infinite, (b) excludes (i). If O_K^× is finite and [K:ℚ] ≥ 2, K is imaginary quadratic. ∎

So among number fields K ≠ ℚ, Theorem 3.1 can apply only to imaginary quadratic K. There (a) still excludes a single hyperbolic or virtually free G(O_K), so the integral side must be virtually abelian or a product with at least one non-hyperbolic factor; Corollary 3.3 lists the virtually abelian cases.

**Corollary 3.3 (O_K / K flip list, K imaginary quadratic).** For every imaginary quadratic K:

| G | G(O_K) | integral side | field side |
|---|---|---|---|
| Aff = G_a ⋊ G_m | O_K ⋊ μ(K), virtually ℤ² | decidable (VA) | Σ⁰₁-complete |
| B_2 ⊆ SL_2 | {(ζ, b; 0, ζ⁻¹)} ≅ O_K ⋊ μ(K) | decidable (VA) | Σ⁰₁-complete |
| B_2 ⊆ GL_2 | {(ζ, b; 0, ζ')}, virtually ℤ² | decidable (VA) | Σ⁰₁-complete |
| B_n ⊆ GL_n, U ⋊ T with T split (n ≥ 2) | virtually nilpotent, not virtually abelian for n ≥ 3 | open for n ≥ 3 | Σ⁰₁-complete |
| G_a^m ⋊ G_m (scalar action) | O_K^m ⋊ μ(K) | decidable (VA) | Σ⁰₁-complete |

For K = ℚ(i) and ℚ(√−3) the root-of-unity groups have orders 4 and 6; the table is unchanged.

**Corollary 3.4 (fields with infinite unit group).** If O_K^× is infinite, then for every G with (SD) over K, G(O_K) contains the polycyclic group O_K-lattice ⋊ ⟨unit⟩ (of Sol type when [K : ℚ] = 2) and lies outside the classes (DG), (VA). Decidability of DP(G(O_K)) is open in this generality; DP(G(K)) is Σ⁰₁-complete. For K real quadratic and G = Aff this is the open Sol-lattice cell of UnitDilationLaw; the field side was already known there (totally real), and is now known for every K with infinite unit group, for example K = ℚ(∛2) and every field with a complex place other than imaginary quadratic fields.

## 4. Groups not covered

**Proposition 4.1 (anisotropic groups).** If G is K-anisotropic (no nontrivial K-split torus and no unipotent K-points other than 1), (SD) fails over K, and Theorem 1.1 says nothing. Example: SL_1(D)(K) for a quaternion division algebra D over K. Such G(K) can still interpret K by other means, but we did not find one. OPEN.

*Proof of the first sentence.* (SD) requires a commutative unipotent K-subgroup V ≠ 1, whose K-points are nontrivial (V ≅ G_a^m over K). ∎

## 5. Open cells after this package

1. DP(SL_2(O_K)) for K imaginary quadratic (Bianchi groups): relatively hyperbolic with virtually ℤ² cusp groups and with torsion; neither (DG) as cited nor (VA) applies. If decidable, SL_2 joins the imaginary-quadratic flip list.
2. DP(B_n(O_K)), n ≥ 3, K imaginary quadratic or ℚ: virtually nilpotent of class ≥ 2; DP over the Heisenberg group H_3(ℤ) is undecidable, which suggests undecidable (no flip).
3. DP(Aff(O_K)) for O_K^× infinite: polycyclic; at least as hard as linear unit equations over O_K, by the argument of UnitDilationLaw, Proposition 6.5, with O_K^× in place of ±S^ℤ.
4. Anisotropic G(K): SL_1(D)(K), SO(q)(K) for anisotropic q.
