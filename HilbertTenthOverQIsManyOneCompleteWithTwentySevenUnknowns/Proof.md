# Hilbert's tenth problem over ℚ with 27 unknowns is Σ⁰₁-complete

This note makes one observation about Z.-W. Sun's paper *27 unknowns for Hilbert's tenth problem over the rationals* (arXiv:2610.20691v5, 7 December 2026), cited below as [S]. Sun proves that HTP₂₇(ℚ) is undecidable, by a Turing reduction. We point out that the soundness bound in [S] depends on the input only through an explicit function of the input. That is enough to turn the Turing reduction into a many-one reduction, so HTP₂₇(ℚ) is Σ⁰₁-complete.

Everything arithmetic is Sun's. We use the statements of [S] exactly as written and do not re-prove them. Section 2 lists each statement we use and where it is in [S].

## 0. Conventions

HTP_n(ℚ) is the set of polynomials G ∈ ℤ[x₁, …, x_n] with a zero in ℚⁿ. It is computably enumerable (c.e.).

A many-one reduction A ≤_m S is a computable function f with a ∈ A ⇔ f(a) ∈ S for every a. A c.e. set S is Σ⁰₁-complete if every c.e. set many-one reduces to it. For c.e. sets this is equivalent to being creative. By Myhill's isomorphism theorem it is also equivalent to being computably isomorphic to the halting set K.

The definition of ≤_m asks only that a computable f exists. It does not ask that we can name one. This matters below, because our f contains a constant whose value is not known.

Heights are absolute logarithmic Weil heights, as in [S].

## 1. The cutoff lemma

**Lemma 1.1.** Let S be a set of instances, A ⊆ ℕ, and let q(a, T) be a computable map from ℕ × ℕ_{≥1} to instances. Suppose

1. if a ∈ A, then q(a, T) ∈ S for every T ≥ 1;
2. if a ∉ A, then q(a, T) ∉ S for every T ≥ τ(a),

for some function τ on the complement of A. No computability is assumed of τ. If there is a computable g : ℕ → ℕ_{≥1} with g(a) ≥ τ(a) for every a ∉ A, then A ≤_m S via a ↦ q(a, g(a)).

*Proof.* The map a ↦ q(a, g(a)) is computable. If a ∈ A, it lands in S by (1). If a ∉ A, then g(a) ≥ τ(a), so it lands outside S by (2). ∎

**Corollary 1.2.** In the setting of Lemma 1.1, suppose τ(a) ≤ c · L(a) for a computable L : ℕ → ℕ_{≥1} and a real constant c. Then A ≤_m S.

*Proof.* Let C be any integer with C ≥ c. Then g(a) = C · L(a) is computable and dominates τ. ∎

The integer C exists. Its value need not be known.

## 2. What we use from [S]

Sun fixes a c.e. set A ⊆ ℕ. The construction does not use any property of A beyond its Sun–Xie representation, which exists for every c.e. set. All section, equation and statement numbers below refer to [S], version 5.

**(S1) Source polynomial.** [S, Lemma 2.1]. There is a fixed Q ∈ ℤ[a, Z₁, …, Z₅] with a ∈ A ⇔ ∃ n ∈ ℤ⁵, Q(a, n) = 0. It comes from Sun–Xie (Hexagon 2612.00568). Put d = max(1, deg_Z Q) and k = 24d [S, (2.2)].

**(S2) Fixed data.** Sun states twice that everything else is chosen before the input is specialised. After (2.2): the polynomial, the precision and all subsequent fixed arithmetic data are chosen before specialising a. At the end of the paragraph before Proposition 5.1: the set S_core is independent of the input a, the scalars r and ξ are fixed positive integers independent of the input and of all source witnesses, and the order of choices is Q, d, k, then S_core, S_ht, then the scalar data. The carrier curve, the point P and the integer m of §3 are fixed as well.

**(S3) Queries.** [S, §17, §19, §20]. For each a ∈ ℕ and each integer T ≥ 1 there is a polynomial q(a, T) ∈ ℤ[x₁, …, x₂₇], computable from (a, T), which has a rational zero if and only if the guarded certificate with cutoff T has a rational realization. The certificate carries five root points P_i = [n_i]P with integer indices n_i, not all zero. It contains, for every b ∈ F_T = [−T, T]⁵ ∩ ℤ⁵, the exclusion (P₁, …, P₅) ≠ ([b₁]P, …, [b₅]P) [S, (17.2)]. In the proof of Theorem 1.1 Sun notes that the ineffective height bound is not part of the algorithm that builds the queries.

**(S4) Completeness.** [S, Proposition 18.1]. If a ∈ A, then q(a, T) has a rational zero for every T ≥ 1.

**(S5) Soundness chain.** Let a certificate have index tuple n, discrepancy δ = Q(a, n) ≠ 0 and B₀ = max(1, |n₁|, …, |n₅|). The proof of [S, Proposition 17.1] is the single displayed chain

B₀² ≪ 1 + h(R_I) ≪ 1 + h(A) ≪ 1 + |δ|^{24/k} ≪_a 1 + B₀.

Only the last step carries the subscript a. The first three steps are:

- (3.6): B₀² ≪ 1 + h(R_I). This comes from Lemma 3.1, whose constants depend only on the fixed point and on r = 5, maximised over the finitely many supports.
- (5.7): 4h(R_I) ≤ h(A) + 14h(ξ) + O(1) on every branch, with ξ fixed.
- (17.1): h(t_j) ≪ |δ|^{24/k} for j = 0, 1. This comes from (16.1), which says M(t_j)^k divides |δ|, and Lemma 4.1, which says h(t) ≤ C · M(t)^{24} with C independent of t, for the fixed contact set and the fixed prime set S_ht. Then h(A) ≤ h(t₀) + h(t₁), because A = t₁/t₀.

By (S2), the implied constants in these three steps depend only on Q and the fixed arithmetic data. They do not depend on a, on T, or on the certificate. Sun says so at the end of the proof: the bound is independent of the cutoff and of all certificate choices. Lemma 3.1 states that an effective value of its additive constant is not asserted, so the constants are fixed real numbers of unknown size.

**(S6) Where a enters.** The last step of the chain uses only the remark after (2.2): for each fixed a, |Q(a, n)| ≪_a B₀^d. With k = 24d this is |δ|^{24/k} ≪_a B₀.

**(S7) Sun's conclusion.** [S, Proposition 18.2 and §20]. If a ∉ A, the bound on B₀ puts every index tuple in a fixed box, and a large enough cutoff excludes that box, so some query is insoluble. Sun then runs the queries T = 1, 2, 3, … in parallel with an enumeration of the zeros of Q(a, ·). This is a Turing reduction with no computable bound on the number of queries. It proves undecidability. It does not by itself give a many-one reduction.

## 3. The bound is an unknown constant times an explicit function of a

Write Q = Σ_μ q_μ a^{e_μ} Z^{α_μ} over its monomials, and define

L_Q(a) = Σ_μ |q_μ| · (1 + a)^{e_μ}.

This is a polynomial in a with non-negative integer coefficients. It is computable from a, and L_Q(a) ≥ 1.

**Lemma 3.1.** For every a ∈ ℕ and every n ∈ ℤ⁵, |Q(a, n)| ≤ L_Q(a) · B₀^d, where B₀ = max(1, |n₁|, …, |n₅|).

*Proof.* Each monomial satisfies |a^{e_μ} n^{α_μ}| ≤ (1 + a)^{e_μ} B₀^{|α_μ|} ≤ (1 + a)^{e_μ} B₀^d, since |n_i| ≤ B₀, B₀ ≥ 1 and |α_μ| ≤ d. Sum over μ. ∎

**Proposition 3.2.** There is a real constant c ≥ 1, depending only on Q and the fixed arithmetic data of [S], such that for every a ∈ ℕ, every T ≥ 1 and every rational realization of the certificate of q(a, T) with δ ≠ 0,

B₀ ≤ c · L_Q(a).

*Proof.* By (S5) there are constants c₁, c₂, c₃ ≥ 1, depending only on Q and the fixed data, with

- B₀² ≤ c₁ (1 + h(R_I)),
- 4h(R_I) ≤ h(A) + c₂,
- h(t_j) ≤ c₃ |δ|^{1/d} for j = 0, 1.

Here 14h(ξ) has been absorbed into c₂, and 24/k = 1/d. Since h(A) ≤ h(t₀) + h(t₁),

B₀² ≤ c₁ (1 + c₂/4 + (c₃/2) |δ|^{1/d}) ≤ c₄ (1 + |δ|^{1/d}), where c₄ = c₁ · max(1 + c₂/4, c₃/2).

By Lemma 3.1, |δ|^{1/d} ≤ L_Q(a)^{1/d} · B₀ ≤ L_Q(a) · B₀. Since L_Q(a) ≥ 1 and B₀ ≥ 1, we have 1 ≤ L_Q(a) · B₀, so

B₀² ≤ 2c₄ · L_Q(a) · B₀.

Divide by B₀ and take c = 2c₄. ∎

This is Sun's chain with the last step written out. The ineffective inputs of [S] enter only through c. The input a enters only through L_Q(a).

## 4. Main theorem

**Theorem 4.1.** For every c.e. set A ⊆ ℕ, A ≤_m HTP₂₇(ℚ). Hence, for every n ≥ 27, HTP_n(ℚ) is Σ⁰₁-complete, creative, and computably isomorphic to the halting set.

*Proof.* Fix A and run Sun's construction for A. This gives Q, the fixed data, and the computable query map q of (S3). We check the hypotheses of Corollary 1.2 with S = HTP₂₇(ℚ), L = L_Q, and c from Proposition 3.2.

Hypothesis (1) is (S4).

For hypothesis (2), let a ∉ A and let T ≥ c · L_Q(a) be an integer. Suppose q(a, T) had a rational zero. By (S3) the certificate with cutoff T has a rational realization, with some index tuple n ∈ ℤ⁵. Since a ∉ A, (S1) gives δ = Q(a, n) ≠ 0. Proposition 3.2 gives B₀ ≤ c · L_Q(a) ≤ T, so n ∈ F_T. But P_i = [n_i]P for each i, so the exclusion (17.2) for b = n fails. This is a contradiction. Hence q(a, T) ∉ HTP₂₇(ℚ) for every T ≥ c · L_Q(a).

Corollary 1.2 gives A ≤_m HTP₂₇(ℚ). Explicitly, for any integer C ≥ c, the map a ↦ q(a, C · L_Q(a)) is a many-one reduction.

Take A = K. Since HTP₂₇(ℚ) is c.e., it is Σ⁰₁-complete. For n ≥ 27, G ↦ G, read as a polynomial in n variables, reduces HTP₂₇(ℚ) to HTP_n(ℚ). The remaining properties follow from Myhill's theorem. ∎

**Remark 4.2 (what is not effective).** The maps f_C(a) = q(a, C · L_Q(a)), C = 1, 2, 3, …, form a computable sequence of computable maps, and f_C is a many-one reduction for every C ≥ c. No value of C is known to work, because c contains the constant of [S, Lemma 3.1] and of the height theorem behind it. So the theorem is an existence statement. An explicit reduction would need effective versions of those inputs.

**Remark 4.3 (comparison with Sun's reduction).** Sun's Turing reduction searches over the cutoff separately for each input. The observation here is that a single unknown constant serves all inputs at once, and the definition of many-one reducibility allows that.

**Remark 4.4 (the same argument applies elsewhere).** Suppose an undecidability proof has a computable query family, completeness at every cutoff, and a soundness bound of the form "unknown constant times a computable function of the input". Then it gives Σ⁰₁-completeness at the same number of unknowns.

## 5. A consequence for bilinear systems

This section is independent of [S] except for the corollary.

For a field K and r ≥ 1, let BLIN_r(K) be the following problem. The input is matrices A₁, …, A_r ∈ ℤ^{m×N} and a vector c ∈ ℤ^m. The question is whether there are x ∈ K^r and y ∈ K^N with (x₁A₁ + ⋯ + x_rA_r) y = c. These are systems of equations that are bilinear in two groups of unknowns, with r unknowns in the first group and any number in the second.

**Lemma 5.1.** For every field K, HTP_n(K) ≤_m BLIN_{n+1}(K).

*Proof.* Let G ∈ ℤ[x₁, …, x_n] have degree D and write G = Σ_μ g_μ μ over the monomials μ of degree at most D. The first group of unknowns is x₀, x₁, …, x_n. The second group has one unknown y_μ for each monomial μ of degree at most D. For each μ ≠ 1 fix a factorisation μ = x_{i(μ)} · μ′. The equations are

1. x₀ y₁ = 1;
2. x₀ y_μ − x_{i(μ)} y_{μ′} = 0 for every μ ≠ 1;
3. Σ_μ g_μ x₀ y_μ = 0.

Every coefficient of a y is a ℤ-linear form in x₀, …, x_n, so this is a BLIN_{n+1} instance. Equation 1 forces x₀ ≠ 0 and y₁ = 1/x₀. Induction on degree in equations 2 forces y_μ = μ(x)/x₀^{deg μ + 1}, and these values satisfy equations 1 and 2 for every x with x₀ ≠ 0. Equation 3 then reads G(x₁/x₀, …, x_n/x₀) = 0. So the instance is solvable if and only if G has a zero in Kⁿ. ∎

**Corollary 5.2.** BLIN_r(ℚ) is Σ⁰₁-complete for every r ≥ 28.

*Proof.* BLIN_r(ℚ) is c.e. Apply Theorem 4.1 and Lemma 5.1 with n = 27, and pad with zero matrices for r > 28. ∎

**Proposition 5.3.** For every r ≥ 1, BLIN_r(ℚ) ≤_m HTP_r(ℚ).

*Proof.* Let (A₁, …, A_r, c) be an instance and M(x) = Σ x_i A_i. If c = 0, the instance is solvable by x = 0, y = 0; map it to a fixed solvable polynomial. Let c ≠ 0. For fixed x, a solution y exists if and only if rank M(x) = rank [M(x) | c]. The point x = 0 is not a solution, and the set of good x is closed under scaling by ℚ^×, since M(λx) y = c if and only if M(x)(λy) = c. So the instance is solvable if and only if, for some index j and some ρ ≥ 1, there is x with x_j = 1, rank M(x) ≥ ρ and rank [M(x) | c] ≤ ρ.

The condition rank M(x) ≥ ρ holds if and only if some ρ × ρ minor m(x) is nonzero, that is, t · m(x) = 1 for some t ∈ ℚ. The condition rank [M(x) | c] ≤ ρ says that all (ρ + 1) × (ρ + 1) minors of [M(x) | c] vanish. So each choice of (j, ρ, m) gives a finite system of polynomial equations in r unknowns: the r − 1 free coordinates of x, and t. Over ℚ a finite system E₁ = ⋯ = E_s = 0 is equivalent to Σ E_i² = 0. A finite disjunction of equations in the same r unknowns is equivalent to their product being zero. The resulting polynomial is computable from the instance. ∎

So HTP_{r−1}(ℚ) ≤_m BLIN_r(ℚ) ≤_m HTP_r(ℚ) for every r ≥ 2. Deciding a bilinear system with r unknowns in the first group is as hard as HTP over ℚ with between r − 1 and r unknowns.

## 6. What this note does not do

- It does not lower 27. HTP_n(ℚ) for n ≤ 26 is open here.
- It does not give an explicit reduction. See Remark 4.2.
- It does not bound the degree. The degree of q(a, T) may depend on a and T [S, §19], so the result concerns 27 unknowns at arbitrary degree, not a family of fixed degree.
- It does not re-verify [S] or its inputs: the Sun–Xie representation, the trace-height lemma, the five-contact height bound, the prime-pattern and Selmer arguments, and the Bhargava–Burungale input. If a statement listed in Section 2 changes in a later version of [S], Proposition 3.2 has to be rechecked against it.
- Sun's certificate does not define ℤ⁵ inside ℚ⁵ by an existential formula. Soundness only confines false index tuples to a box, and the cutoff exclusions remove the box. Lemma 1.1 shows that this weaker property is enough for many-one completeness.

## References

- [S] Z.-W. Sun, *27 unknowns for Hilbert's tenth problem over the rationals*, arXiv:2610.20691v5 (7 December 2026).
- Z.-W. Sun and J. Xie, *On Hilbert's tenth problem with 4 or 5 unknowns*, Hexagon 2612.00568.
- M. Bhargava and A. Burungale, arXiv:2611.16130.
- J. Myhill, *Creative sets*, Z. Math. Logik Grundlagen Math. 1 (1955), 97–108.
