# Proofs

## 1. Lemma T (coefficients versus constants)

Work in the Q-DIFF shape of Manin's Lemma 7.4 over a ring S. It has unknowns x_0, y_0 with x_0y_0 = 1 and x_iy_0 − x_0y_i = 0, so z_i := x_iy_0 = x_0y_i.

**Naming a constant.** For s ∈ S, add a pair (x_s, y_s) with rows x_sy_0 = s and x_sy_0 − x_0y_s = 0. Then z_s = s, and the rows have integer coefficients and right side s ∈ S.

**Trading a coefficient.** A monomial s·z_iz_j becomes z_s·w, where w is a new variable with the row x_wy_0 − x_iy_j = 0, and z_s·w is the product term x_sy_w.

So a system with S-coefficients becomes a raw Q-DIFF system with integer coefficients and S-constants. Since Q-DIFF = Q-BLIN(xy), the same holds for any B for which Q-DIFF embeds, in particular for p = 1 by Theorem 7.9 run over S.

## 2. Proposition 2 (S-integers)

R = Z[1/N] is an infinite finitely generated ring. B ⊗ R ≠ 0 because R is torsion-free, so the R-span I of the image is infinite. By the finite-image dichotomy (PortfolioTop30/ManinExtensions.md, Theorem of §1, which rests on Koymans–Pagano Theorem 1.1), Q-BLIN with R-coefficients and R-constants is undecidable.

*Coefficient 1/N^k.* Multiply the row by N^k.
*Constant c/N^k.* Multiply the row by N^k, which turns the constant into c ∈ Z^p.

Multiplying by a unit preserves the solution set. So all three readings (R-coefficients, integer coefficients with R-constants, and the literal reading) are equivalent. ∎

## 3. Proposition 3 (rationals and number fields)

**(a) p = 1.** Run Manin's proof of Theorem 7.9 over the field Q. The Smith form is taken over Z. In ZᵀB′W = B′ the matrices Z and W have nonzero determinant, hence are invertible over Q. The vanishing rows give d_ℓũ_ℓ = 0 with d_ℓ ≠ 0, and d_1 cancels. So Q-DIFF over Q reduces to Q-BLIN_Q(B). By Lemma 7.4 and Lemma T, H10(Q) reduces to Q-DIFF over Q. For a rank-one output slice, Manin's Proposition 7.7 runs verbatim over Q. Conversely Q-BLIN_Q(B) is a Diophantine problem over Q. H10(Q) is undecidable because Z is Diophantine in Q (Bhargava–Burungale, cited by name).

**(b) B = B_{O_K}.** Identify Q^d with K via a Z-basis of O_K. Then Q-BLIN_Q(B_{O_K}) is exactly Q-DIFF over K with integer coefficients and K-constants. By Lemma 7.4 and Lemma T, H10(K) with K-coefficients reduces to it. Conversely it is a Diophantine problem over K. So the two are equivalent. For K totally real, H10(K) is undecidable (Bhargava–Burungale, totally real fields, cited by name).

**(c) Sketch for general B.** Pass to the nondegenerate quotient of B ⊗ Q; the radicals carry no information, since the rows only see B. Over the field Q the frame lemma of PortfolioTop30/ManinExtensions.md holds by a dimension count. Frame rows B(a_i, b_j) = B(e_i, f_j), with bases e, f, force a and b to be bases.

The centre C of the adjoint algebra is a finite-dimensional commutative Q-algebra. Its elements are compiled as in that file by storing the images of the frame vectors; the tests are raw rows with right sides in Q^p.

Let 𝔪 be a maximal ideal of C with residue field L. The local Artinian factor C_𝔪 has nonzero socle. A minimal ideal Cs inside that socle has annihilator 𝔪. For a polynomial P over L, lift its coefficients to C. Then P has a root in L iff some T ∈ C satisfies P(T)s = 0, because C → L is onto. That condition is a compiled raw row.

So H10(L) ≤ Q-BLIN_Q(B). Every residue field L is a number field. Hence if H10(L) is undecidable for all number fields L, so is Q-BLIN_Q(B) for every B. The converse is (b).

This is a sketch: the transfer of the compiler from finitely generated rings to fields was checked step by step only at the level above.

## 4. Proposition 4 (F_p[t])

R = F_p[t] is infinite and finitely generated, and I = ⟨Im B ⊗ R⟩ = (span of Im(B ⊗ F_p)) ⊗ R.
- If B ⊗ F_p ≠ 0, then I is infinite, and Theorem Z of RingCoefficientsAndOutputSize.md (coefficients ±1, constants in W) gives undecidability with integer coefficients and F_p[t]-constants.
- If B ⊗ F_p = 0, every row reads 0 = c, which is decidable.

*Literal reading.* The map t ↦ 0 is a retraction F_p[t] → F_p. A system with F_p data is solvable over F_p[t] iff it is solvable over F_p, which is a finite search. ∎

## 5. Proposition 5 (local, real and closed fields)

Every instance is an existential sentence in the language of rings, with constants that are rational or algebraic and given explicitly.

- Q_p: the existential theory, indeed the full theory, of Q_p is decidable (Ax–Kochen, Ershov; cited by name). Z_p is existentially definable in Q_p. For p odd, x ∈ Z_p iff 1 + px² is a square: if v(x) ≥ 0 this follows by Hensel's lemma, and if v(x) < 0 the valuation 1 + 2v(x) is odd. For p = 2, use "1 + 2x³ is a cube": if v(x) ≥ 0 it is ≡ 1 (mod 2) and Hensel applies since 3y² is a 2-adic unit; if v(x) < 0 its valuation 1 + 3v(x) is not divisible by 3.
- R and real closed fields: Tarski.
- Algebraically closed fields and Q̄: quantifier elimination. Equivalently, decide by the Nullstellensatz whether 1 lies in the ideal.
- Z̄: Rumely (cited by name, not opened).
- Finite rings: exhaustive search. ∎

## 6. Proposition 6 (real and complex data, integer unknowns)

Write B = Σ_l γ_l B_l with γ_1..γ_L ∈ C linearly independent over Q and B_l rational, after scaling integral. Put B′ = (B_1, …, B_L): Z^m × Z^n → Z^{pL}; B′ ≠ 0 iff B ≠ 0.

*Hardness.* An integral Q-BLIN(B′) row Σ a_{ij}B′(u_i,v_j) = (c^1, …, c^L) is equivalent to the single row Σ a_{ij}B(u_i,v_j) = Σ_l γ_l c^l: compare coefficients of the independent γ_l, all brackets being rational. So Q-BLIN(B′), undecidable by Conjecture 7.2, reduces to the problem with complex data.

*Upper bound.* A row with coefficients a_{ij} = Σ_k α_k a^k_{ij} (α_k independent, a^k rational) and constant c reads Σ_{k,l} α_kγ_l Σ a^k_{ij}B_l(u_i,v_j) = c. Expand the products α_kγ_l and c in an effectively given Q-basis of the span of {α_kγ_l} ∪ {c}. The row becomes finitely many rational rows of Q-BLIN(B′), or is unsolvable if c leaves that span, which is decided by linear algebra. ∎
