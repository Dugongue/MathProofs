# Rank-two completion over ℤ[1/p] and rings of integers: proofs

Status: informal, not independently audited. §1–§3 are proved in full. §4 states what remains open and why.

Throughout, R is a principal ideal domain of characteristic ≠ 2 whose arithmetic is computable and whose nonzero ideals have finite index. Examples: ℤ, ℤ[1/p], ℤ[i], and O_K for K a number field of class number one, together with its rings of S-integers of class number one. COMPL_2(R) is the problem: given a partial matrix with entries in R ∪ {∗}, is there a completion over R of rank ≤ 2? POLY and D(G) are as in the companion packages. D(G) is the Diophantine problem of the group G: finite systems of equations with constants.

## 1. Factorisation and bounded determinants

**Lemma 1.1.** A matrix N over R has rank ≤ 2 iff N = U·Wᵀ with U ∈ R^{m×2}, W ∈ R^{n×2}. Hence, as in RankTwoRationalMatrixCompletionIsUndecidable (sha 8e638fb), Lemma 1.1, COMPL_2(R) asks for vectors u_i, w_j ∈ R² with det(u_i, w_j) = c_ij on the specified positions.

*Proof.* The column space of N is a submodule of R^m of rank ≤ 2. Over a PID it is free of rank ≤ 2, and a basis gives U. The rest is as in 8e638fb. ∎

A row (or column) whose specified entries are all 0 can be taken to be the zero vector, so we delete it. From now on every u_i and every w_j has a nonzero specified entry, so it is nonzero. Write u = ν·ũ with ũ *primitive* (its two coordinates generate R) and ν ∈ R ∖ {0}. This determines ν up to units.

**Lemma 1.2 (bounded determinants).** In every completion, for each specified position with c_ij ≠ 0, ν_i η_j det(ũ_i, w̃_j) = c_ij, where w_j = η_j w̃_j. In particular ν_i, η_j and det(ũ_i, w̃_j) all divide c_ij. Up to units, each lies in the finite set of divisors of c_ij.

*Proof.* Bilinearity of the determinant, and finiteness of R/c_ij R. ∎

So the scales are *bounded* over every such R. This is the decisive difference from a field (8e638fb, Lemma 1.2), where the scales range over K* and only multi-ratios around cycles matter. Over ℤ[1/p] the scales range over divisors times the unit group ±p^ℤ.

## 2. Reduction to equations in SL_2(R)

Put T = (1 1; 0 1), U(R) = {(1 t; 0 1) : t ∈ R}, and B(R) = the upper triangular subgroup of SL_2(R).

**Lemma 2.1 (definability by equations).**
- (a) C(T) = ±U(R). Hence x ∈ ±U(R) iff xT = Tx.
- (b) x ∈ B(R) iff (xTx⁻¹)T = T(xTx⁻¹).
- (c) For d ≠ 0, L(d) := {g ∈ SL_2(R) : g₂₁ = d} is a finite union of double cosets U(R)·g·U(R). So, up to the sign ±, membership in L(d) is a finite disjunction of equations ∃y, z: x = y g z, yT = Ty, zT = Tz.

*Proof.* (a) Tx = xT gives x₂₁ = 0 and x₁₁ = x₂₂, and det = 1 gives x₁₁ = ±1. (b) By (a), xTx⁻¹ ∈ ±U. It has trace 2 ≠ −2 (characteristic ≠ 2), so it lies in U. So x maps the fixed line Re₁ of T to the fixed line of xTx⁻¹, which is Re₁, i.e. x ∈ B. The converse is clear. (c) Left multiplication by (1 t; 0 1) changes g₁₁ by td and leaves g₂₁ alone; right multiplication changes g₂₂ by td. So the double coset of g ∈ L(d) is determined by (g₁₁ mod d, g₂₂ mod d), which satisfies g₁₁g₂₂ ≡ 1 mod d. That gives finitely many classes. Every such pair lifts to an element of L(d), because a pair (a, d) with a invertible mod d is unimodular and extends to a matrix of determinant 1. ∎

The sign: y, z ∈ ±U only fixes x₂₁ = ±d. To pin the sign exactly, write U(R) = ⋃_r (1 r; 0 1)·U(R)², where r runs over representatives of R/2R. This is a finite set. Since (±(1 t; 0 1))² = (1 2t; 0 1), the elements of U(R)² are exactly the squares of elements of C(T). So y ∈ U(R) iff ∃v: vT = Tv and y = (1 r; 0 1)·v² for one of finitely many r. This is a finite disjunction of equations.

**Theorem 2.2.** COMPL_2(R) disjunctively truth-table reduces to D(SL_2(R)): an instance has a rank-≤ 2 completion iff at least one of finitely many computable systems of equations with constants in SL_2(R) is solvable.

*Proof.* Every primitive vector is g·e₁ for some g ∈ SL_2(R), since over a PID a unimodular column extends to a matrix of determinant 1. Units can be absorbed: ε·g e₁ = g·diag(ε, ε⁻¹)·e₁. So a completion is the same as data u_i = ν_i g_i e₁, w_j = η_j h_j e₁ with g_i, h_j ∈ SL_2(R) and ν_i, η_j from fixed finite sets of representatives of divisors modulo units (Lemma 1.2). Guess the ν_i and η_j; there are finitely many guesses. Since det(g e₁, h e₁) = (g⁻¹h)₂₁, the conditions become

  (g_i⁻¹ h_j)₂₁ = d_ij := c_ij / (ν_i η_j)  (with the guess rejected unless d_ij ∈ R),

and (g_i⁻¹h_j)₂₁ = 0, that is g_i⁻¹h_j ∈ B(R), for the zero entries. By Lemma 2.1 each condition is a finite disjunction of equations in fresh variables. Distributing the disjunctions gives finitely many systems. ∎

**Corollary 2.3 (ℤ, a second proof).** COMPL_2(ℤ) is decidable. Theorem 2.2 reduces it to *plain* equations in the virtually free group SL_2(ℤ), with no rational constraints. These are decidable by Diekert–Elder (arXiv 1701.03297, Thm 14.2 and Cor 15.1, which covers equations in SL(2, ℤ)). This confirms RankTwoIntegerMatrixCompletionIsDecidable (sha 8f376ca) by a different route: the rational constraints used there are replaced by the centraliser and normaliser equations of Lemma 2.1.

## 3. The barrier: the Borel subgroup is a Baumslag–Solitar or Sol group

**Theorem 3.1.**
- (a) For R = ℤ[1/p], D(BS(1, p²)) many-one reduces to D(SL_2(ℤ[1/p])).
- (b) For R = O_K with K real quadratic of class number one and ε a fundamental unit, D(O_K ⋊_{ε²} ℤ) many-one reduces to D(SL_2(O_K)). Here O_K ≅ ℤ² and the generator acts by multiplication by ε², a hyperbolic matrix in SL_2(ℤ) or GL_2(ℤ), so this is a Sol lattice.

*Proof.* B(R) = {(a b; 0 a⁻¹) : a ∈ R*, b ∈ R}, and B(R) = B⁺ × {±I} where B⁺ = {a ∈ ⟨p⟩} for (a), respectively a ∈ ⟨ε⟩ for (b). In B⁺, conjugation by diag(a, a⁻¹) multiplies b by a². So B⁺ ≅ R ⋊_{a ↦ a²} ⟨a⟩. For R = ℤ[1/p] = ℤ[1/p²], this is ℤ[1/p²] ⋊_{p²} ℤ ≅ BS(1, p²). For (b) it is O_K ⋊_{ε²} ℤ. Given a system Σ with constants in B⁺, form Σ′ in SL_2(R) by adding, for every variable x, the equation of Lemma 2.1(b) forcing x ∈ B(R). A solution of Σ′ lies in B = B⁺ × {±I}. The projection B → B⁺ is a retraction fixing the constants, so it maps it to a solution of Σ. Conversely, a solution of Σ is a solution of Σ′. ∎

**Consequence.** Theorem 2.2 cannot be completed to a decision procedure for COMPL_2(ℤ[1/p]) through general equations in SL_2(ℤ[1/p]) without also deciding D(BS(1, p²)). That problem is open: the published claim of decidability for BS(1, k) was withdrawn by Kharlampovich–Miasnikov (arXiv 2502.09442, §1: "the decidability of the Diophantine problem in such groups is still open"). Only its quadratic fragment is known to be decidable. For real quadratic O_K the same holds with a Sol lattice, whose Diophantine problem we did not find settled in the literature.

## 4. What completion sees of the unit group, and the open problem

Over ℤ[1/p], the configuration form of a completion is as follows. There are points of ℙ¹(ℚ) with primitive representatives. Two points joined by a nonzero entry c have determinant in (divisor of c)·(±p^ℤ). The p-exponents satisfy the linear conditions of Lemma 1.2 of 8e638fb around the cycles of the nonzero-entry graph. For example, the pattern of points ∞, 0, x with nonzero entries on all three pairs forces x ∈ δ·(±p^ℤ) for a divisor δ of the prescribed value. Three points x, y and ∞ pairwise joined force x − y ∈ δ′·(±p^ℤ). So completion over ℤ[1/p] expresses S-unit relations with linear bookkeeping of exponents. This is exactly the shape of the existential theory of BS(1, p) through its exponential-module description (the module ℤ[1/p] with the relation y = p^n x).

**Question 4.1.** Is COMPL_2(ℤ[1/p]) decidable? Is COMPL_2(O_K) decidable for O_K with infinite unit group?

**Question 4.2 (unit-rank dichotomy).** For rings R of S-integers of class number one: is COMPL_2(R) decidable iff R* is finite?

Evidence and limits:
- R* finite and R = ℤ: decidable (Corollary 2.3).
- R* finite and R = O_K, K imaginary quadratic of class number one: SL_2(O_K) is hyperbolic relative to its cusp stabilisers, which are virtually ℤ² (it is a non-uniform lattice in SL_2(ℂ)). Dahmani (arXiv math/0505345, Thm 0.1, Cor 0.2) decides the existential theory of *torsion-free* groups hyperbolic relative to virtually abelian subgroups. SL_2(O_K) has torsion, and the passage to a torsion-free subgroup of finite index does not preserve Diophantine problems with constants in general. So decidability of COMPL_2(O_K) holds **modulo the extension of Dahmani's theorem to groups with torsion**.
- R* infinite: Theorem 3.1 places the obvious route at the open BS(1, p²) / Sol frontier.
- Fraction fields: COMPL_2(K) ≡ POLY(K) for every field of characteristic ≠ 2 (8e638fb), so the dichotomy concerns rings, not fields.
