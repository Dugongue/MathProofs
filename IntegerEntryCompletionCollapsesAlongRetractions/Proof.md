# Proofs

Status: informal, not independently audited.

Conventions (as in RankTwoCompletionAndTheUnitsOfTheRing and TensorRankTwoCompletionIsUndecidable). R is a commutative ring with 1. COMPL_r(R): given a partial matrix with **integer** entries, are there U ∈ R^{I×r}, W ∈ R^{J×r} with (UWᵀ)_{ij} equal to the given entry at every specified position? TCOMPL_2(R): the same for partial 3-tensors and sums of two rank-one tensors. POLY(R): solvability in R of finite systems of polynomial equations with integer coefficients. COMPL_r(R; P), POLY(R; P): the same with entries or coefficients in ℤ[P] for named elements P of R.

A subring A ⊆ R is a **retract** if there is a ring homomorphism ρ : R → A with ρ(a) = a for a ∈ A.

## 1. The retraction principle

**Theorem 1.** Let A be a retract of R. Let Φ be a positive-existential sentence in the language of rings with constants 0, 1 (equivalently: a finite system of polynomial equations with integer coefficients, possibly a disjunction of such). Then R ⊨ Φ iff A ⊨ Φ.

*Proof.* If ā ∈ A^N solves the system in A, it solves it in R, because A is a subring and the coefficients are integers. If r̄ ∈ R^N solves it in R, apply ρ coordinatewise. Since ρ is a ring homomorphism fixing ℤ·1, it maps every polynomial identity with integer coefficients to the same identity, so ρ(r̄) ∈ A^N solves the system in A. ∎

**Corollary 2.** For A a retract of R and every r: COMPL_r(R) = COMPL_r(A), TCOMPL_2(R) = TCOMPL_2(A), POLY(R) = POLY(A), as sets of instances. The same holds for every problem whose instances are integer-coefficient positive-existential sentences: Gram and cross-Gram realisation with integer data, symmetric and skew completion, determinant systems.

*Proof.* Each instance is an integer-coefficient system: the unknowns are the factor entries, and every specified entry gives one polynomial equation. Apply Theorem 1. ∎

Note that the problem is unchanged, not just equivalent. The identity map is the reduction.

## 2. Rings with retractions

**Proposition 3.** The following are retracts:
1. k ⊂ k[t_1, …, t_m] and k ⊂ k[t_1^{±1}, …, t_m^{±1}], via t_i ↦ 0 (polynomial) or t_i ↦ 1 (Laurent), for every commutative ring k;
2. k ⊂ k[[t_1, …, t_m]] via t_i ↦ 0;
3. k ⊂ k[G] for every group G, via the augmentation Σ a_g g ↦ Σ a_g;
4. F_q ⊂ O_S, where K is a global function field with full constant field F_q, S is a nonempty finite set of places, O_S is the ring of S-integers, and there is a place P ∉ S of degree one. The retraction is reduction modulo P.

*Proof.* (1)–(3) are evaluation maps. They are ring homomorphisms that fix the coefficient ring. (4) P ∉ S gives a maximal ideal 𝔭 of O_S with residue field O_S/𝔭 of degree 1 over F_q, that is F_q. The composite F_q ⊂ O_S → O_S/𝔭 = F_q is a field map from F_q to itself that fixes 1, so it is injective, hence bijective. Compose the reduction with the inverse of this map. ∎

**Corollary 4.** Let q be a prime power.
1. For R ∈ {F_q[t], F_q[t, 1/t]}, and every R as in Proposition 3(4), COMPL_r(R) and TCOMPL_2(R) are decidable for every r. They are in NP: a certificate is a completion over F_q.
2. For R ∈ {ℤ[t_1, …, t_m], ℤ[t^{±1}], ℤ[G]}: COMPL_1(R) and COMPL_2(R) are decidable, by the rank-1 algorithm (FixedObjectUniversalityForDecisionProblems, Thm 4.2) and RankTwoIntegerMatrixCompletionIsDecidable. For r ≥ 3 there is one fixed partial integer matrix with two entries e, n which has a completion over R iff n ∈ W_e (Thm 4.3 there, transported by Corollary 2).
3. COMPL_r(ℚ[t]) = COMPL_r(ℚ). For r ≥ 2 it is undecidable and has one universal fixed pattern (RankTwoRationalMatrixCompletionIsUndecidable, GenericGadgets addendum, with Bhargava–Burungale arXiv 2611.16130). COMPL_r(ℂ[t]) = COMPL_r(ℂ) is decidable for every r (Tarski–Chevalley: POLY(ℂ) with integer coefficients is decidable).

*Proof.* Corollary 2 and Proposition 3. For (1): over a finite field the factor entries range over a finite set. ∎

## 3. The unit law fails over function fields

RankTwoCompletionAndTheUnitsOfTheRing, Conjecture 7, reads: *for a ring of S-integers O_S of a global field, rank-2 completion over O_S is decidable iff O_S^× is finite; equivalently, iff SL_2(O_S) is a lattice in a rank-one group.*

**Theorem 5.** Let O_S = F_q[t, 1/t]. This is the ring of S-integers of the global field F_q(t) for S = {(t), ∞}. Then:
- O_S^× = F_q^× × t^ℤ is infinite;
- SL_2(O_S) is an irreducible lattice in SL_2(F_q((t))) × SL_2(F_q((1/t))), a product of two rank-one groups, and not a lattice in a rank-one group;
- COMPL_2(O_S) is decidable.
So both directions of the stated equivalence fail at this ring.

*Proof.* The units of a Laurent polynomial ring over a field are the monomials c t^a. The lattice statement is the standard S-arithmetic fact for |S| = 2 (Borel–Harder in positive characteristic). Decidability: Corollary 4(1), with the retraction t ↦ 1. ∎

The same retraction disposes of every F_q[t, 1/f] with f(a) ≠ 0 for some a ∈ F_q.

## 4. Corrections

(a) RankTwoCompletionAndTheUnitsOfTheRing, phase table, row F_q[t]: rank 2 "open (predicted decidable)" is decidable (Corollary 4(1)). Rank 3 "undecidable (Shitov + Koymans–Pagano)" is wrong: it is decidable. Shitov's theorem gives COMPL_3(F_q[t]) ≡ POLY(F_q[t]) with integer coefficients, and that is POLY(F_q) by Theorem 1, which is decidable.

(b) SharpThresholdLawIndex, row "F_q[t], ℤ[t]": the rank-2 cell is decidable for both rings. The rank ≥ 3 cells are universal for ℤ[t] and decidable for F_q[t].

(c) TensorRankTwoCompletionIsUndecidable, Corollary 4: "TCOMPL_2 is undecidable over … every infinite finitely generated integral domain (Koymans–Pagano)". Its Theorem 1 gives TCOMPL_2(R) ≡ POLY(R) with integer coefficients. For R = F_q[t], an infinite finitely generated domain, POLY(R) = POLY(F_q) is decidable. The statement holds for infinite finitely generated domains of characteristic 0. It fails in positive characteristic whenever the domain has a point over its own constant field.

## 5. Entries from the ring

**Theorem 6.** For every prime power q, COMPL_3(F_q[t]; t), completion with entries in ℤ[t] (equivalently F_p[t]), is undecidable.

*Proof.* POLY(F_q[t]; t) is undecidable: Pheidas (Invent. Math. 103, 1991) for q odd, Videla (Proc. AMS 120, 1994) for q even; cited by name, not opened. We reduce it to COMPL_3 with entries in ℤ[t]. Use the carrier construction of FixedObjectUniversalityForDecisionProblems, Theorem 4.3, over the domain F_q[t]:
- frame rows E_a and columns F_b with prescribed identity block;
- carriers R^b(x), C^b(x) pinned to 1 in two coordinates;
- linear links, product and sum gadgets as there;
- each constant c ∈ ℤ[t] of the system pinned by the one-term entry B(R^1(z), F_1) = c.

Every gadget identity used there is a polynomial identity over ℤ, so it holds over every commutative ring. Lemma 4.1 there holds over any domain D. If a completion M′ of rank ≤ 3 over Frac(D) has M′[E, F] = I, then M′ = M′[:, F]·M′[E, :], and both factors have entries in D. So solutions of the system in F_q[t] correspond to completions over F_q[t]. ∎

The same argument gives COMPL_3(R; P) ≥ POLY(R; P) for every domain R and named elements P.

## 6. Linear markings in positive characteristic

**Proposition 7.** Let R have characteristic p > 0. Let Q(c) be any property of right-hand sides c ∈ R^s, and let c^0, d_1, d_2 ∈ R^s. Then A = {(e, n) ∈ ℕ² : Q(c^0 + e d_1 + n d_2)} satisfies (e, n) ∈ A ⟺ (e mod p, n mod p) ∈ A. In particular A is decidable, given its finitely many residues.

*Proof.* e d_1 depends only on e mod p, since p d_1 = 0. ∎

So no fixed object over a ring of positive characteristic is fixed-object universal in the sense of FixedObjectUniversalityForDecisionProblems (markings entering through a homomorphism from ℤ²). In characteristic p the Diophantine encodings of ℕ use nonlinear markings: n ↦ t^n or n ↦ t^{p^n} in Pheidas's method. With such markings, Theorem 6 gives one fixed partial matrix over F_q[t] whose answer set {n : M(t^n) completable} is Σ⁰₁-complete. This holds provided Pheidas's ℕ-encoding is Diophantine in the form n ↦ t^n. We did not check this and record it as OPEN.

## 7. Scope

Nothing here bears on rings without a retraction to a ring where the problem is decided: ℤ[1/p], O_K, O_{K,S} of number fields, ℤ_(p). The OPEN cells for ℤ[1/p] and real quadratic O_K in RankTwoCompletionOverSIntegers and ExponentialUnitEquationsInsideRankTwoCompletion are unchanged.
