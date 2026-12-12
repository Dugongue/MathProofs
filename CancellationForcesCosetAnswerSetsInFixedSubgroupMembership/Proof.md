# Proofs

Status: informal, not independently audited.

## 1. The cancellation barrier

**Theorem 1.** Let G be a group, H ≤ G, a, g_0, g_1, g_2 ∈ G, and φ : ℤ → G a homomorphism. For e ∈ ℕ put x_e(n) = g_0 a^e g_1 φ(n) g_2 and R_e = {n ∈ ℕ : x_e(n) ∈ H}. Let D = {k ∈ ℤ : φ(k) ∈ g_2 H g_2⁻¹}, a subgroup dℤ of ℤ (d ≥ 0). Then for each e, R_e = ∅ or R_e = (n_0 + D) ∩ ℕ for any n_0 ∈ R_e.

*Proof.* If n, n′ ∈ R_e, then x_e(n)⁻¹x_e(n′) = g_2⁻¹φ(n′ − n)g_2 ∈ H, so n′ − n ∈ D. Conversely, if n ∈ R_e and k ∈ D with n + k ≥ 0, then x_e(n + k) = x_e(n)·g_2⁻¹φ(k)g_2 ∈ H. D is a subgroup because φ is a homomorphism and g_2Hg_2⁻¹ is a subgroup. ∎

The proof uses only that the marked parameter enters through a homomorphism ℤ → G placed between fixed elements, that the e-part is the same for both n and n′, and that H is closed under products and inverses. The e-dependence is arbitrary.

**Corollary 2.** In the situation of Theorem 1:
1. every R_e is decidable, given (n_0, d);
2. {e : R_e infinite} = {e : |R_e| ≥ 2} and {e : R_e cofinite} = {e : ∃n, n ∈ R_e and n + 1 ∈ R_e} (cofinite iff d = 1 and R_e ≠ ∅) are Σ⁰₁ when membership in H is c.e.;
3. there is no such problem with R_e = W_e for all e. Take e with W_e = {0, 1, 3}: it is not of the form (n_0 + dℤ) ∩ ℕ.
In the strongly universal situation (base package Cor 2.2), "R_e infinite" is Π⁰₂-complete and "R_e cofinite" is Σ⁰₃-complete. So power-marked subgroup membership sits strictly lower in the index-set hierarchy, whatever H is.

*Proof.* Immediate from Theorem 1. For (2), when membership is c.e. one searches for two (consecutive) elements. ∎

**What this says about known fixed-subgroup results.** Mikhailova's construction (H ≤ F_2 × F_2 fixed, membership undecidable), the B_4 and Aut(F_2) subgroups of this repository, and Kazachkov's A(C_5) subgroup all give one fixed H whose membership problem is Σ⁰₁-complete. The targets there are a computable sequence β_n, not linearly marked elements. Theorem 1 shows they cannot be upgraded to strong fixed-object universality by marking powers of fixed elements. What survives is the weak form: the single set {n : β_n ∈ H} is Σ⁰₁-complete.

**Where the barrier stops.**
- *Equations.* In FixedSystemUniversalityInNilpotentGroups the parameters are central constants w^e, w^n in a system of equations, and the unknowns occur several times. No subgroup is fixed, so the argument above does not apply.
- *Submonoids.* If H is only a submonoid, x_e(n)⁻¹ is unavailable and Theorem 1 fails.
- *Non-homomorphic markings.* See Proposition 3.

**Proposition 3.** Let X(e, n) = A_e + nC_e with A_e invertible and det X(e, n) = det A_e for all n. Put N_e = A_e⁻¹C_e. Then N_e is nilpotent. If N_e² = 0, then n ↦ I + nN_e is a homomorphism ℤ → GL_k, and Theorem 1 applies to X(e, n) = A_e(I + nN_e), with g_2 = 1 and the e-part A_e. If N_e² ≠ 0, then (I + nN)(I + n′N) ≠ I + (n + n′)N and the barrier does not apply.

*Proof.* det(I + nN) = 1 for all n ∈ ℤ forces the characteristic polynomial of N to be t^k, so N is nilpotent. The rest is direct computation. ∎

Remark: Theorem 1 needs the *same* subgroup D for every n_0. With a non-homomorphic marking the differences x_e(n)⁻¹x_e(n′) depend on n, not only on n′ − n.

## 2. Nontriviality

**Definition.** A fixed-object universality statement for a marked decision problem P on a class 𝒪 is *nontrivial* if:
- (N1) 𝒪 and P are defined without reference to computation: P is a standard question for 𝒪 (solvability, realisability, extension, membership, completion);
- (N2) the markings are elements of a finitely generated abelian group of invariants of the object, and the parameters enter through a homomorphism ℤ² → Mark(X);
- (N3) the same P on the same 𝒪 has a natural decidable regime: complete data, lower rank, affine interface, or fewer parameters;
- (N4) strong form: R_e = W_e for all e.

**Proposition 4 (witness criterion).** If P(X*, m) is c.e. and there is a computable function f such that P(X*, m) holds iff it has a witness of size ≤ f(|m|), then all R_e are uniformly decidable. So N4 forces witnesses that are not computably bounded in the marking.

*Proof.* Search all witnesses of size ≤ f(|m|). ∎

**Proposition 5.** Every problem with a pinned bilinear interface satisfies N3: on affine patterns its answer sets are cosets or semilinear (base package, Thm 3.1).

**Why N1 and N3 are needed.** Fix a universal 3-counter Minsky machine U that, started with counters (e, n, 0), halts iff n ∈ W_e. Halting of U from (c_1, c_2, c_3) has linear markings (N2) and the strong form (N4). Only N1 fails, and N3 fails as well, since no natural regime of "halting of U" is decidable. So linear markings by themselves do not exclude a machine. This is why the base package's mechanism (Theorem B together with Theorem C) is the content: the dividing line N3 comes for free from the bilinear structure.

The verdicts in the README table apply these definitions to the cited results.
