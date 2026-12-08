# "Infinitely many solutions" over number fields reduces to the integers: proofs

**Status: written proof, not independently audited.**

Notation. For a computable ring R and a system P with integer coefficients, V_P(R) is its solution set in R. Inf_R = {P : V_P(R) infinite}, Fin_R is its complement, and Ex_{k,R} = {P : #V_P(R) = k}. Always Inf_R ∈ Π₂. If H10(R) is undecidable, Inf_R is Σ₁-hard (P ↦ P ∧ 0·t). K is a number field of degree d, and ω₁, …, ω_d is an integral basis of O_K. FF is the statement that every c.e. subset of ℕ has a finite-fold Diophantine representation over ℕ (Matiyasevich's problem). A Diophantine definition is **finite-fold** if every element of the defined set has finitely many witness tuples.

## 1. Rings of integers: exact counts transfer to ℤ

**Theorem 1.1 (unconditional).** There is a computable map P ↦ P^♭ from systems over O_K to systems over ℤ with #V_{P^♭}(ℤ) = #V_P(O_K), counted in ℕ ∪ {∞}. Hence Inf_{O_K} ≤_m Inf_ℤ, Fin_{O_K} ≤_m Fin_ℤ and Ex_{k,O_K} ≤_m Ex_{k,ℤ} for every k.

*Proof.* The map (a_1, …, a_d) ↦ Σ a_j ω_j is a bijection ℤ^d → O_K. Write ω_iω_j = Σ_k c_{ijk} ω_k with c_{ijk} ∈ ℤ. Substitute x = Σ_j a_j ω_j for each unknown. Every coefficient of P is a rational integer, so it equals itself times ω-coordinates computable from 1 = Σ e_j ω_j. Expanding with the structure constants gives P(Σ a ω) = Σ_k Q_k(a) ω_k with Q_k ∈ ℤ[a]. Put P^♭ = {Q_k = 0}_k. Solutions correspond bijectively. ∎

## 2. Fields: Inf and Fin transfer to ℤ

**Theorem 2.1 (unconditional).** Inf_ℚ ≤_m Inf_ℤ and Fin_ℚ ≤_m Fin_ℤ. More precisely, there is a computable P ↦ P^♯ such that each rational solution of P has at least one and only finitely many integer solutions of P^♯ above it, and every integer solution of P^♯ lies above one rational solution.

*Proof.* Write each rational unknown as a/b with b ≥ 1 and gcd(a, b) = 1; this representation is unique. Encode the conditions with integer unknowns:

- b − 1 = s₁² + s₂² + s₃² + s₄²;
- a u + b v = 1;
- u = r₁² + … + r₄²;
- b − 1 − u = r₅² + … + r₈².

Given (a, b), u is the unique inverse of a mod b in [0, b − 1] (u = 0 when b = 1), and v = (1 − au)/b is then determined. Each of the three numbers b − 1, u and b − 1 − u is nonnegative and has finitely many representations as a sum of four squares, and at least one by Lagrange. So the witnesses above a given pair (a, b) form a finite nonempty set. For P of total degree D in unknowns q_i = a_i/b_i, the condition P(a/b) = 0 becomes ∏ b_i^{D} · P(a/b) = 0, a polynomial equation over ℤ, because every b_i ≠ 0. Then P^♯ is the conjunction, made into one equation by a sum of squares. A rational solution of P determines (a_i, b_i) uniquely, and finitely many witness tuples lie above it. Hence V_{P^♯}(ℤ) is infinite if and only if V_P(ℚ) is. ∎

**Corollary 2.2.** For every number field K: Inf_K ≤_m Inf_ℤ and Fin_K ≤_m Fin_ℤ.

*Proof.* Write K-unknowns in ℚ-coordinates with respect to 1, θ, …, θ^{d−1}. This is a bijection, and the structure constants are rational, so clear denominators. Apply Theorem 2.1. ∎

Exact counts do not transfer this way. The number of four-square representations varies with b, u and b − 1 − u. A single-fold Diophantine definition of ℕ in ℤ would repair this, and none is known.

## 3. Consequences for the exact level

**Corollary 3.1.** The degrees satisfy Inf_{O_K} ≤_m Inf_ℤ, Inf_ℚ ≤_m Inf_ℤ and Inf_K ≤_m Inf_ℤ. In particular:

1. If Inf_R is Π₂-complete for any R ∈ {ℚ, K, O_K}, then Inf_ℤ is Π₂-complete. Settling the exact level over ℚ (under Bhargava–Burungale) or over O_K would therefore settle the classical question over ℤ: is "infinitely many integer solutions" Π₂-complete without assuming FF?
2. Under FF, Inf_ℤ is Π₂-complete; this is the known implication, cited in the background packages. If moreover ℤ has a finite-fold Diophantine definition (or ℕ a finite-fold model) in R, then Inf_R ≡_m Inf_ℤ ≡_m the Π₂-complete set {e : W_e infinite}. The definition transfers the lower bound, and Theorems 1.1 and 2.1 give the upper bound.
3. Without a finite-fold definition, no lower bound above Σ₁ is known over ℚ, K or O_K. A Π₁-hardness result for Inf_R (equivalently, Inf_R not c.e.) would transfer to ℤ by 1.

**Proposition 3.2 (unconditional, projection version).** The problem "the set of first coordinates of the solutions in O_K of P is infinite" is Π₂-complete.

*Proof.* Upper bound: it is Π₂. Lower bound: let W ⊆ ℕ be c.e. By DPRM, W = {n : ∃y ∈ ℤ^m, F(n, y) = 0}. Using a Diophantine definition of ℤ in O_K (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman), constrain every unknown to ℤ. The first coordinates of the O_K-solutions are exactly W. Since {e : W_e infinite} is Π₂-complete, so is this problem. ∎

The same argument over ℚ needs Bhargava–Burungale (ℤ Diophantine in ℚ). Over K ≠ ℚ it needs a Diophantine definition of ℤ in K, which is open from Bhargava–Burungale alone. So the gap between the projection version and plain Inf is exactly the fold multiplicity of the definition.

## 4. Status

| Ring | Inf: upper | Inf: lower | Projection version |
|---|---|---|---|
| ℤ | Π₂ | Σ₁-hard; Π₂-complete under FF | Π₂-complete (DPRM) |
| O_K | ≤_m Inf_ℤ (exact counts) | Σ₁-hard (Koymans–Pagano) | Π₂-complete, unconditional |
| ℚ | ≤_m Inf_ℤ | Σ₁-hard assuming BB | Π₂-complete assuming BB |
| K ≠ ℚ | ≤_m Inf_ℤ | decidability of H10(K) open | open |

Main question, the exact level over O_K, ℚ and 𝔽_q[t]: **OPEN**. It is at least as hard as the ℤ question without FF, by Corollary 3.1(1). For 𝔽_q[t] nothing beyond the background package is added.

## References

- M. Davis, On the number of solutions of Diophantine equations, Proc. Amer. Math. Soc. 35 (1972).
- Yu. Matiyasevich, Hilbert's Tenth Problem, MIT Press (1993): finite-fold and single-fold problems.
- P. Koymans, C. Pagano, J. Amer. Math. Soc. 40 (2027); L. Alpöge, M. Bhargava, W. Ho, A. Shnidman, Invent. Math. 243 (2026).
- M. Bhargava, A. Burungale, A Diophantine definition of ℤ in ℚ, arXiv 2611.16130.
- J. L. Lagrange (four squares).
