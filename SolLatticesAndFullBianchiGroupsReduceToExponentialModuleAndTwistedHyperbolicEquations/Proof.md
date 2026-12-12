# Sol lattices and full Bianchi groups reduce to exponential-module and twisted hyperbolic equations: proofs

Status: written proof of the reductions and of the decidable fragment, not independently audited. Decidability of DP for Sol lattices and for full Bianchi groups remains OPEN. This is a partial result.

## 0. Setting

F is a number field, O = O_{F,S}, and U ≤ O^× is a subgroup. G_U := O ⋊ U, with (x, u)(y, w) = (x + uy, uw). Examples:
- U = O^×: G_U = Aff(O).
- F real quadratic, U = ⟨ε⟩ with ε a unit of infinite order: G_U ≅ ℤ² ⋊_A ℤ with A the hyperbolic matrix of multiplication by ε. Every Sol lattice is commensurable with one of these.

DP is solvability of systems of equations with constants.

(★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971).

## 1. Sol-type groups are exactly exponential-module problems

**Definition.** ELM(O, U) is the following problem. The input is a finite system of:
- (i) module equations Σ_j P_ij(t̄) x_j = c_i, where the P_ij are Laurent polynomials in unknowns t_1, …, t_m with coefficients in ℤ[U] ⊂ O, and c_i ∈ O;
- (ii) unit equations t̄^{a} = η, with a ∈ ℤ^m and η ∈ U.

The question is whether there are t̄ ∈ U^m and x̄ ∈ O^r satisfying all equations.

**Theorem 1.1.** DP(G_U) ≡_m ELM(O, U), uniformly in (O, U) given a presentation of U.

*Proof.* (≤) Write each variable as g_k = (x_k, t_k). By induction on word length, every word evaluates to (Σ_k P_k(t̄)x_k + Σ Q(t̄)c, M(t̄)). Here M is a monomial, and P_k, Q are Laurent polynomials whose monomials come from prefixes. Use g^{-1} = (−t^{-1}x, t^{-1}) for inverses. An equation w = 1 is therefore one module equation and one unit equation.

(≥) The centraliser of (1, 1) is O × {1}: (1 + y, w) = (y + w, w) forces w = 1. Encode:
- a module unknown x as a variable X with X·(1, 1) = (1, 1)·X;
- a unit unknown t_k as an unrestricted variable g_k. The map Y ↦ g_k Y g_k^{-1} multiplies O × {1} by t_k.

A monomial t̄^{a} acting on (x, 1) is a word of conjugations. An integer coefficient is a power, a coefficient in ℤ[U] uses the constants (0, η), sums are products in O × {1}, and c_i is the constant (c_i, 1). A unit equation t̄^{a} = η becomes W(ḡ)(1, 1)W(ḡ)^{-1} = (η, 1), since U acts faithfully on 1. Solutions correspond in both directions. ∎

**Remark 1.2 (what (★) does not give).** In ELM, two unknowns of O are never multiplied. Products only pair an unknown unit with an element of O. So the field-side machinery does not apply. Over F the group F ⋊ F^× = Aff(F) has Σ⁰₁-complete DP (UnitDilationLawOverEveryNumberField), because every element of F^× is a scale. In G_U the scales are exactly U, and the integral obstruction of that package (scales on G(O_{F,S}) are S-units) is the reason the reduction lands in ELM rather than in H10.

**Theorem 1.3 (the pure-unit fragment is decidable).** Consider ELM instances with no module unknowns. After clearing, these are systems Σ_i a_i t̄^{α_i} = c with a_i, c ∈ O, together with unit equations. Their solvability is decidable for every F, S and every finitely generated U.

*Proof.* Each equation says that a point of the finitely generated group Γ = U^m lies on a fixed linear variety after the monomial map. By the effective subspace theorem with height bounds on the exceptional subspaces (Alpöge et al., statement 13, EffectiveSubspace, confirmed), the method of Evertse–Schlickewei–Schmidt becomes effective. One enumerates the vanishing-subsum partitions. For each nondegenerate partition the solutions have height bounded by an explicit constant, and the degenerate partitions are handled by recursion on the number of terms. This computes a finite union of cosets of subgroups of Γ, described by generators, containing every solution, and solvability is then checked on each coset. Unit equations cut Γ by a computable subgroup coset. ∎

So ELM(O, U) is decidable when module unknowns are absent, and when U is finite (Presburger arithmetic over ℤ^n). The open part is the interaction of module unknowns with several unit unknowns. Eliminating x̄ by Smith normal form over ℤ turns it into divisibility conditions between exponential polynomials, of the shape "P(t̄) divides Q(t̄) in O". These are beyond Theorem 1.3.

**Comparison.** For U = ⟨n⟩ acting on ℤ[1/n] (the solvable Baumslag–Solitar group BS(1, n)) the literature reports decidable DP (Kharlampovich–López–Miasnikov; NP-completeness by later work; we did not re-read these). The Gray–Levine undecidability for ⟨a, s, t | sas^{-1} = a^p, tat^{-1} = a^q⟩ (arXiv 2605.30535, Theorem A) uses the amalgam normal form and exponent sums, not the metabelian quotient ℤ[1/pq] ⋊ ℤ². So it does not transfer to G_U with U of rank 2.

## 2. Full Bianchi groups reduce to twisted equations in a torsion-free relatively hyperbolic group

Let F be imaginary quadratic, G = SL_2(O_F), and Γ = Γ(m) the principal congruence subgroup with m ≥ 5. Γ is normal of finite index, torsion-free, and hyperbolic relative to its cusp subgroups ≅ ℤ² (as recalled in TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot). Fix coset representatives s_1, …, s_N and the automorphisms φ_i = (γ ↦ s_i γ s_i^{-1}) of Γ.

**Proposition 2.1.** The existential theory with constants of G many-one reduces to the existential theory with constants of the structure (Γ, φ_1, …, φ_N) (twisted equations).

*Proof.* Guess, for each variable x, its coset: x = γ_x s_{i(x)}. There are finitely many guesses, and the existential theory is closed under finite disjunction. Write each constant c as γ_c s_{i(c)}. In a word, move every s to the right using s_i γ = φ_i(γ) s_i, and s_i s_j = γ_{ij} s_{k(i,j)} with γ_{ij} ∈ Γ constants. A word then becomes W(γ̄, φ̄(γ̄), constants)·s_k. Its value is 1 iff s_k ∈ Γ (decided by the guess) and the Γ-word equals the matching constant. Inequations transform the same way. ∎

**What is missing.** Dahmani (Israel J. Math. 173, 2009) decides the existential theory of torsion-free relatively hyperbolic groups with abelian parabolics, without twisting. Twisting by the outer automorphisms φ_i (conjugation by torsion elements of SL_2(O_F), and by the Galois-type symmetries of the cusps) is not covered. A proof for (Γ, φ̄) would decide DP(SL_2(O_F)) and complete the imaginary-quadratic flip list of UnitDilationLawOverEveryNumberField (SL_2(O_F) decidable versus SL_2(F) Σ⁰₁-complete).

**Corollary 2.2 (Borel subgroups).** For every F and S, the Borel subgroup B(O) = {(u, x; 0, u^{-1})} of SL_2(O), O = O_{F,S}, is isomorphic to O ⋊ O^× with u acting on O by multiplication by u². Theorem 1.1 holds verbatim for O ⋊_χ V with V any finitely generated abelian group acting through a computable character χ: V → O^× (in the proof, replace "t_k" by "χ(t_k)"; the unit equations now live in V). So DP(B(O)) ≡_m ELM(O, χ), where χ(u) = u². When O^× is infinite this is a Sol-type problem. Its module equations never multiply two unknowns of O, so (★) yields no lower bound through this subgroup. ∎

## 3. Not attempted

The upstairs degree for second-type unitary division data SU(D, τ) (TrapFieldLawIsUnconditionalForEveryUniformization, §6) was not attempted here.

## References

L. Alpöge et al. (Dec 2026, confirmed; statement 13, EffectiveSubspace). M. Bhargava, A. Burungale, arXiv 2612.08971. J.-H. Evertse, H. P. Schlickewei, W. M. Schmidt, Ann. of Math. 155 (2002). F. Dahmani, Israel J. Math. 173 (2009). R. D. Gray, A. Levine, arXiv 2605.30535. O. Kharlampovich, L. López, A. Miasnikov, Math. Comp. (2020). Companion packages: UnitDilationLawOverEveryNumberField, TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot.
