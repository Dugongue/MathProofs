# Proof: Manin's bilinear conjecture over every ring of S-integers, by one reduction

Status: written proof, not independently audited.

## 0. Setting and inputs

Fix a nonzero integral bilinear map B: ℤ^m × ℤ^n → ℤ^p. For a commutative ring R, the **literal problem** RAW^lit_R(B) is: given integer coefficients a^{(q)}_{ij} and integer right sides c_q ∈ ℤ^p, are there u_i ∈ R^m, v_j ∈ R^n with

  Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q  for all q?

This is Manin's Conjecture 7.2 format (arXiv:2007.10632) with unknowns in R. It is the hardest reading to make undecidable: no element of R other than integers can be named.

K is a number field and S an arbitrary set of finite places of K; O_{K,S} = {x ∈ K : v(x) ≥ 0 for every finite v ∉ S}. S = ∅ gives O_K and S = all places gives K. These are exactly the integrally closed subrings of K with fraction field K; in particular the subrings of ℚ are exactly the rings ℤ[S⁻¹].

Inputs:

- **(★)** ℤ is Diophantine in every number field (Bhargava–Burungale, arXiv 2612.08971, Theorem B and Corollary 1.4, with abc over the field from Alpöge et al., Dec 2026, confirmed).
- **(U)** Repository package HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, Corollary 2.2: for every number field M there is F_M ∈ ℤ[X, W_1, …, W_μ] such that for **every** unital subring R' ⊆ M and x ∈ R': x ∈ ℤ ⟺ ∃ w ∈ R'^μ, F_M(x, w) = 0; for x ∈ ℤ the witnesses can be taken in ℤ^μ. (It extends Bhargava–Burungale's Proposition 4.3 from fields with a real place to all number fields, using (★) and a denominator polynomial with roots modulo every integer but none in M.)
- For §3 only: DPRM, and the repository package DiophantineSetsOverSubringsOfQ, Corollary 2: HTP(ℤ[S⁻¹]) is computably isomorphic to the enumeration jump K_{S°} of S° = {n : p_n ∈ S}.

## 1. The theorem

**Theorem 1.1.** There is a computable map P ↦ Σ(P), from integer polynomials to literal raw systems for B, depending on B and K but **not on S**, such that for every set S of finite places of K:

  P has a zero in ℤ  ⟺  Σ(P) has a solution in O_{K,S}.

Hence RAW^lit_{O_{K,S}}(B) is Σ⁰₁-hard for every S, and Σ⁰₁-complete whenever S is c.e. (then O_{K,S} is a c.e. subset of K and solutions can be enumerated).

**Corollary 1.2 (every subring of ℚ).** For every set S of primes, Manin's Conjecture 7.2 holds over ℤ[S⁻¹] for every nonzero B, in the literal reading, by one reduction for all 2^{ℵ₀} subrings at once.

**Corollary 1.3 (every integrally closed subring of a number field).** If R is an integrally closed subring of a number field, then RAW^lit_R(B) is Σ⁰₁-hard for every nonzero B. *Proof.* R = O_{F,S} for F = Frac(R) and a set S; apply Theorem 1.1 over F. ∎

The proof occupies §2. Write R = O_{K,S} throughout.

## 2. Proof of Theorem 1.1

### 2.1 Radicals

Let rad_L ⊆ ℤ^m, rad_R ⊆ ℤ^n be the radicals of B. They are saturated, so U' = ℤ^m/rad_L and V' = ℤ^n/rad_R are free and nonzero, and B descends to β: U' × V' → ℤ^p with zero radicals. R is torsion-free, hence flat over ℤ, so the radicals of B ⊗ R are rad ⊗ R and U'_R = U' ⊗ R, V'_R = V' ⊗ R are free R-modules on which β_R has zero radicals. Fix ℤ-bases (e_i) of U', (f_j) of V' and integer lifts. Rows written with β and R-unknowns are rows written with B; solutions project and lift (R^m → U'_R is onto). All data below are integral and independent of S.

### 2.2 Frames over R

Add frame unknowns a_i ∈ R^m, b_j ∈ R^n and the rows B(a_i, b_j) = β(e_i, f_j) ∈ ℤ^p. Define A ∈ End_R(U'_R), D ∈ End_R(V'_R) by A e_i = ā_i, D f_j = b̄_j. Then β(Au, Dv) = β(u, v), and as over a field A, D are invertible over K (zero radicals).

**Lemma 2.1.** det A and det D are units of R. Hence A^{-1} ∈ End_R(U'_R) and D^{-1} ∈ End_R(V'_R).

*Proof.* Let Φ: U'_ℚ → Hom_ℚ(V'_ℚ, ℚ^p), Φ(u)(v) = β(u, v). It is injective, so it has a ℚ-linear left inverse Λ; fix N ∈ ℤ_{>0} such that NΛ maps integer matrices to integer vectors. Then NΛ ⊗ R maps Hom_R(V'_R, R^p) into U'_R. For k ≥ 1 and u ∈ U'_R, applying β(A^k x, D^k v) = β(x, v) with x = A^{-k}u gives Φ(A^{-k}u) = Φ(u) ∘ D^k, which has entries in R. Therefore N A^{-k} u = NΛ(Φ(u) ∘ D^k) ∈ U'_R, so N A^{-k} ∈ End_R(U'_R) and

  N^a · (det A)^{-k} = det(N A^{-k}) ∈ R  for all k ≥ 1  (a = rank U').

R is a Dedekind domain. For each maximal ideal 𝔭 of R, v_𝔭(N^a) − k v_𝔭(det A) ≥ 0 for all k forces v_𝔭(det A) ≤ 0; since det A ∈ R also v_𝔭(det A) ≥ 0. So v_𝔭(det A) = 0 for all 𝔭, and det A ∈ R^×. Swap the roles of the two sides for D. ∎

So (A^{-1}, D^{-1}) is defined over R and preserves β. Applying it to all unknowns preserves every row and moves the frames to (e, f). Fixed integer vectors inside pairings become integer combinations of frame unknowns. (Over ℤ this is the unimodularity argument of BilinearDiophantineUndecidability; the valuation form above is what makes it work over every O_{K,S}, including non-finitely-generated ones.)

### 2.3 Centre and gates

Let 𝒜_ℤ be the integral adjoint ring of β and C_ℤ its centre (computable, free of finite rank, 1 ∈ C_ℤ). By flatness, 𝒜_R = 𝒜_ℤ ⊗ R and C_R := Z(𝒜_R) = C_ℤ ⊗ R, and C_R ⊆ C_K = C_ℤ ⊗ K because C_ℤ is free.

Use exactly the rows of the companion package ManinConjectureHoldsOverEveryNumberField, §2.3: for each ring variable X, unknowns x^X_i ∈ R^m, y^X_j ∈ R^n with adjoint rows B(x^X_i, b_j) − B(a_i, y^X_j) = 0, commutation rows against a ℤ-basis of 𝒜_ℤ (integer coefficients, since L_E e_i and R_E f_j are integer vectors), and gates for +, ·, and integer constants. After frame normalization a solution is the same as a point of C_R satisfying the encoded polynomial system, and conversely. The rows have integer coefficients and right sides in ℤ^p and do not depend on S. Hence, for every polynomial system Q with integer coefficients,

  Q has a zero in C_R ⟺ its compiled raw system has a solution over R.   (2.3)

### 2.4 A number-field quotient that sees every S

C_K is a nonzero finite-dimensional commutative K-algebra. Fix once and for all a maximal ideal 𝔪 of C_K and let π: C_K → M = C_K/𝔪, a number field. For every S, π restricts to a unital ring homomorphism π_S: C_R → M whose image R'_S is a unital subring of M.

### 2.5 The reduction

Let F_M be the polynomial of (U). For P ∈ ℤ[X_1, …, X_n] let Q_P be the system

  P(X) = 0,  F_M(X_k, W^{(k)}) = 0 (1 ≤ k ≤ n),

and let Σ(P) be its compilation by §2.3. Σ(P) depends on B, K (through M) and P only.

(⇒) If z ∈ ℤ^n with P(z) = 0, (U) gives integer witnesses w^{(k)} ∈ ℤ^μ. Integers lie in C_R as multiples of 1, so (z, w) is a zero of Q_P in C_R, and by (2.3) Σ(P) is solvable over R.

(⇐) If Σ(P) is solvable over R, (2.3) gives a zero (X, W) of Q_P in C_R. Apply π_S: (π_S X_k, π_S W^{(k)}) lies in the unital subring R'_S ⊆ M and satisfies F_M, so π_S X_k ∈ ℤ by (U); and P(π_S X) = π_S P(X) = 0. ∎

**Remark 2.2 (where each input is used).** Rational witnesses (companion package, Lemma 1.1) suffice when C_R ⊇ ℚ, i.e. S = all places. For smaller S the integers need integer witnesses, which is exactly what (U) provides. Before (U), Bhargava–Burungale's Proposition 4.3 gave this only when M has a real place; so before today the theorem was available for those B and K for which some residue field of C_K has a real place and ℤ was known Diophantine in it (in practice: M totally real).

## 3. Exact degree over the subrings of ℚ

For S a set of rational primes put R_S = ℤ[S⁻¹].

**Theorem 3.1.** For every nonzero integral B and every set S of primes, RAW^lit_{R_S}(B) ≡_m HTP(R_S), hence ≡_m K_{S°}. So Manin's problem over R_S has exactly the degree of Hilbert's tenth problem over R_S, whatever B ≠ 0 is.

*Proof.* (≤) Writing each unknown vector in coordinates turns a literal raw system into a system of integer polynomial equations over R_S. 

(≥) By DiophantineSetsOverSubringsOfQ, Corollary 2, it suffices to reduce K_{S°} = {⟨e, x⟩ : x ∈ Ψ_e(S°)}. Now x ∈ Ψ_e(S°) iff there is a canonical index d of a finite set D_d with ⟨x, d⟩ ∈ W_e and D_d ⊆ S°. Let Q(d) = ∏_{n ∈ D_d} p_n. The relation {(e, x, d, q) : ⟨x, d⟩ ∈ W_e, q = Q(d)} is c.e., hence Diophantine over ℤ by DPRM, say via G(e, x, d, q, t) = 0. And D_d ⊆ S° iff Q(d) is a unit of R_S. Map ⟨e, x⟩ to the compilation (§2.3) of the system over C_{R_S}:

  G(e, x, D, Qv, T) = 0,  Qv · Y = 1,  F_M(Z, W_Z) = 0 for Z ∈ {D, Qv, T_1, T_2, …}.

If x ∈ Ψ_e(S°), take integer D, Qv, T, integer witnesses, and Y = Q(d)^{-1} · 1 ∈ R_S · 1 ⊆ C_{R_S}. Conversely, apply π: the images of D, Qv, T are integers satisfying G, so π(Qv) = Q(d) for d = π(D), and π(Qv)π(Y) = 1 in R'_S. Then Q(d)^{-1} ∈ R'_S ∩ ℚ. R'_S is integral over R_S (it is a quotient of the finite R_S-algebra C_{R_S}), so Q(d)^{-1} ∈ ℚ is integral over R_S, and R_S is integrally closed in ℚ; hence Q(d)^{-1} ∈ R_S and D_d ⊆ S°. ∎

In particular RAW^lit_{R_S}(B) is never decidable (it is always ≥ ∅′), and every degree statement of DiophantineSetsOverSubringsOfQ about HTP(R_S) (complement law, the relative decidability region, the generic value S ⊕ ∅′) holds verbatim for Manin's problem over R_S, for every B ≠ 0.

**Remark 3.2 (number fields).** The same argument should give RAW^lit_{O_{K,S}}(B) ≡_m HTP_ℤ(O_{K,S}) for every number field K, by naming K inside M through a root of the minimal polynomial of a primitive element (any root gives an embedding K → M, and integer-coefficient solvability is invariant under it) and using R'_S ∩ σ(K) = σ(O_{K,S}) (integral closure). We have not written out the step that expresses "x ∈ σ(K)" with integer data inside every R'_S, so this is recorded as a sketch.

## 4. What is not covered

1. **Non-integrally-closed subrings** with infinitely many inverted primes (for example ℤ[√−3][S⁻¹]-type orders with S infinite): Lemma 2.1 uses that R is Dedekind. For finitely generated rings the finite-image dichotomy (ManinBilinearBaseRingTable) already applies.
2. **Rings over infinite algebraic extensions** (ℤ̄ is decidable; ℤ^tr, O over ℚ^ab are open).
3. **Topological reading.** Whether Theorem 1.1 has an R-local extension-problem counterpart (maps into Y localized at the primes outside S) is open: Manin's degree-ℓ mapping cylinders need the degrees to be units, which they are not for general S.

## References

- F. Manin, arXiv:2007.10632, Conjecture 7.2, §7.
- M. Bhargava, A. Burungale, arXiv:2611.16130; arXiv:2612.08971 (Theorem B, Corollary 1.4, Proposition 4.3).
- L. Alpöge et al., the 41 statements (Dec 2026, confirmed).
- P. Koymans, C. Pagano, arXiv:2412.01768; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman.
- R. Miller; K. Kramer and R. Miller (subrings of ℚ, as used in DiophantineSetsOverSubringsOfQ).
- Repository packages: BilinearDiophantineUndecidability, ManinBilinearBaseRingTable, HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, DiophantineSetsOverSubringsOfQ, ManinConjectureHoldsOverEveryNumberField.
