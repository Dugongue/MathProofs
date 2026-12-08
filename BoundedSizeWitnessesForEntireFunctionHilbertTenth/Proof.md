# Bounded-size witnesses for Hilbert's tenth problem over entire and smooth functions

Written proof, not independently audited.

## 0. Setting

E denotes the ring of exponential polynomials in one variable: finite sums Σ_t p_t(z) e^{λ_t z} with p_t ∈ C[z], λ_t ∈ C. It is a subring of O(C), closed under + and ×, and it contains C[z]. E₂ denotes the analogous ring in two variables: Σ_t p_t(z₁, z₂) e^{λ_t · z}, λ_t ∈ C², p_t ∈ C[z₁, z₂].

A witness x ∈ E has **size (T, D)** if it can be written with at most T exponential terms and coefficient polynomials of degree ≤ D.

**ExpBd-H10.** Input: a system of polynomial equations of degree ≤ 2 in unknowns x_1, …, x_m with coefficients in Z[z] (exponents of z in unary), and size bounds (T_j, D_j) in unary. Question: is there a solution with x_j ∈ E of size (T_j, D_j)?

Restricting to degree ≤ 2 is what makes the size measure robust: a monomial of degree d in exponential polynomials with T terms each has up to T^d terms. Everything below holds verbatim for degree ≤ d with d a fixed constant. (Every system is equivalent over E to a quadratic one, but quadratisation changes the sizes, so the problem is stated for quadratic systems.)

HN is Hilbert's Nullstellensatz problem: does a finite system over Z have a zero in C?

## 1. Independence of exponentials

**Lemma 1.1 (KNOWN, classical).** Let f_1, …, f_N be functions on a connected open set U ⊂ C, each a polynomial in t and 1/t (or in z), with f_k − f_l non-constant for k ≠ l. If r_1, …, r_N ∈ C(t) and Σ r_k e^{f_k} = 0 on U, then all r_k = 0.

*Proof.* Take a counterexample with N minimal, all r_k ≠ 0; N ≥ 2. Divide by r_N e^{f_N} and differentiate: Σ_{k<N} [(r_k/r_N)′ + (r_k/r_N)(f_k − f_N)′] e^{f_k − f_N} = 0. By minimality every bracket vanishes, so r_k/r_N = c·e^{−(f_k − f_N)} for a constant c ≠ 0. A non-constant Laurent polynomial g has e^{g} with an essential singularity at 0 or ∞, so e^{g} is not rational: contradiction. ∎

In particular, for distinct λ_1, …, λ_N ∈ C the functions e^{λ_k z} are linearly independent over C[z]; the same holds in two variables (restrict to a generic line).

## 2. The bounded-size rung is the Nullstellensatz

**Theorem 2.1 (PROVED).** ExpBd-H10 is polynomial-time many-one equivalent to HN. Consequently it is NP-hard, in PSPACE, in the counting hierarchy (Andrews–Garg–Schost, arXiv 2602.17904), and in AM from the announced ExtendedRiemannHypothesis.Statement (announced December 2026, full proof not yet public), via Koiran's theorem (HN ∈ AM under GRH for Dedekind zeta functions; see the package `DegreeBoundedHilbertTenthOverPolynomialRings` for the match with the announced statement).

*Proof.* (HN ≤ ExpBd) Given G over Z without z, ask for solutions of size (1, 0). A solution x_j = c_j e^{λ_j z} gives G(c) = 0 by evaluating at z = 0; conversely constants are solutions of size (1, 0).

(ExpBd ≤ HN) Unknowns over C: the frequencies λ_{j,t} (t ≤ T_j) and the coefficients of p_{j,t} (degree ≤ D_j). Substituting x_j = Σ_t p_{j,t} e^{λ_{j,t} z} into an equation gives

 Σ_ρ q_ρ(z) e^{μ_ρ z} = 0,

where ρ runs over a polynomial-size index set: ρ = ∅ (μ = 0, the terms without x), ρ = (j, t) (μ = λ_{j,t}), ρ = (j, t, j′, t′) (μ = λ_{j,t} + λ_{j′,t′}); each q_ρ is a polynomial in z whose coefficients are polynomials of degree ≤ 2 in the unknown coefficients, with integer coefficients. By Lemma 1.1 the identity holds iff, for every ρ, Σ_{σ : μ_σ = μ_ρ} q_σ = 0 in C[z]. Encode this with new unknowns e_{ρσ}, y_{ρσ}:

- e_{ρσ}(e_{ρσ} − 1) = 0;
- e_{ρσ}(μ_ρ − μ_σ) = 0;
- (1 − e_{ρσ})((μ_ρ − μ_σ) y_{ρσ} − 1) = 0;
- for each ρ and each power z^k: the coefficient of z^k in Σ_σ e_{ρσ} q_σ(z) is 0.

The first three force e_{ρσ} = 1 if μ_ρ = μ_σ and e_{ρσ} = 0 otherwise. Then the last line is exactly the grouped condition. All equations have integer coefficients; their number and degrees are polynomial in the input (sizes and z-exponents are unary). Conversely any solution of the original problem gives a solution of this system by setting e, y as forced. ∎

*Adversarial check.* (i) Different equations of the system may group their terms differently; the construction is done separately for each equation with shared frequency unknowns, which is correct. (ii) The frequencies are unknowns, so coincidences μ_ρ = μ_σ are decided by the solution, not fixed in advance; the selectors handle all patterns at once instead of guessing a pattern, which keeps the reduction many-one and deterministic. (iii) Lemma 1.1 is used only for finitely many distinct frequencies with polynomial coefficients.

**Theorem 2.2 (PROVED).** The same holds for: bounded-size witnesses in E₂ for systems over Z[z₁, z₂] (frequencies in C²; ≡ HN); and bounded-degree witnesses in C[z, z̄] for the rings C^ω(C), C^∞(C), C(C, C) (≡ HN). For real-valued function rings on R^n, bounded-degree polynomial witnesses give an ∃R-complete problem.

*Proof.* E₂: identical, with λ ∈ C², Lemma 1.1 on a generic line, coefficient extraction in two variables (O(D²) coefficients per polynomial). C[z, z̄]: z and z̄ are algebraically independent as functions on C = R², so an identity F(z, x(z, z̄)) = 0 of functions is a formal identity in C[z, w] with w = z̄; apply the coefficient extraction of `DegreeBoundedHilbertTenthOverPolynomialRings` (Theorem 1) to the free module C[z, w]; hardness from constant systems. Real case: the same extraction gives a real polynomial system; hardness from constants (Schaefer). ∎

**Proposition 2.3 (with the constants e^{2πi z_k}).** In the language {z₁, z₂, e^{2πi z₁}, e^{2πi z₂}} of the repository's Σ¹₁-completeness theorem, bounded-size witnesses in E₂ give a problem that is NP-hard and lies in AM from the announced ExtendedRiemannHypothesis.Statement, and in PSPACE.

*Proof.* Running the reduction of Theorem 2.1, the given constants contribute terms with frequencies 2πi e_k, so the resulting system has coefficients in Z[ϖ] with ϖ = 2πi. Let S(ϖ, y) be that system. The set of ϖ ∈ C for which S is solvable is constructible over Q; since 2πi is transcendental, it contains 2πi iff it is cofinite iff S is solvable over the algebraic closure of Q(ϖ). That is the parametric Nullstellensatz problem with one parameter, which is in AM assuming GRH (Ait El Manssour, Balaji, Nosan, Shirmohammadi, Worrell, arXiv 2408.13027, Theorem 1; the GRH there enters through Koiran's algorithm, so the announced statement suffices — this inheritance was read from the abstract and introduction only) and in PSPACE: if the solvable set of ϖ is finite, it has at most B elements with B = d^{O(N)} (N unknowns, degree d; Bezout bound on the components of the solution variety), so S is solvable over the closure of Q(ϖ) iff S(r, y) is solvable over C for more than B integers r ∈ [0, 2B]; this is a count over exponentially many HN instances of polynomial size, each decided in PSPACE. Hardness: constants. ∎

So for one fixed language the witness restrictions now give:

| Witnesses (entire functions on C², constants z_k, e^{2πi z_k}) | Complexity |
|---|---|
| bounded-size exponential polynomials | NP-hard; in AM (from announced ERH) and PSPACE |
| exponential type | Σ⁰₂-complete (`GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo`) |
| computable | Σ⁰₃-complete (`WitnessEffectivityLadderForAnalyticHilbertTenth`) |
| all | Σ¹₁-complete (`HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete`) |

The jump from the bounded rung to the unbounded ones is total: every bounded rung, in every ring considered here (C[z], E, E₂, C[z, z̄] inside C^ω, C^∞, C(C, C)), sits at the level of HN, regardless of whether the full problem is decidable (C(C, C), C^∞(C), C^ω(C)), open (O(C)), Σ⁰₁-complete (C[z], E) or Σ¹₁-complete (O(C²) with these constants).

## 3. Unbounded exponential polynomials: Pell solutions

**Proposition 3.1 (PROVED; undecidability KNOWN).** Over E, the solutions of a² − (z² − 1) b² = 1 are exactly Denef's: a + b√(z² − 1) = ±(z + √(z² − 1))ⁿ, n ∈ Z. Hence Denef's encoding (b(1) = n) works in E, and H10 over E with coefficients in Z[z] is undecidable, already for products of 11 Pell tori linked at z = 1 (Sun's 11 unknowns). The undecidability of H10 over E is a theorem of Chompitaki, Garcia-Fritz, Pasten, Pheidas and Vidaux (arXiv 2004.00612, Ann. Sc. Norm. Super. Pisa 2022), proved with Ax–Schanuel; the argument below for the Pell step is elementary, and whether it coincides with theirs was not checked.

*Proof.* Parametrise the curve w² = z² − 1 by t ∈ C*: z = (t + 1/t)/2, w = (t − 1/t)/2, so t = z + w and t ↦ 1/t is w ↦ −w. Let a, b ∈ E solve the equation and u(t) = a(z(t)) + b(z(t)) w(t), holomorphic on C*. Then u(t) u(1/t) = 1, so u has no zeros and u = tⁿ e^{g(t)} with n ∈ Z and g holomorphic on C*.

Growth: |a(z)|, |b(z)| ≤ C e^{K|z|}, and |z(t)|, |w(t)| ≤ |t| + 1/|t|, so Re g(t) ≤ K′(|t| + 1/|t|) + |n|·|log|t|| + C′. Write g = Σ_k g_k t^k. For k ≥ 1 the e^{ikθ}-Fourier coefficient of Re g(re^{iθ}) is ½(g_k r^k + conj(g_{−k}) r^{−k}), and it is bounded in absolute value by (1/2π)∫|Re g| ≤ 2 max(0, max_θ Re g) + |Re g_0|. Letting r → ∞ gives g_k = 0 for k ≥ 2; r → 0 gives g_{−k} = 0 for k ≥ 2. So g = α t + γ + β/t. Then u(t)u(1/t) = e^{2γ + (α + β)(t + 1/t)} = 1 forces β = −α and e^{γ} = ±1: u = ±tⁿ e^{α(t − 1/t)}.

Now a(z(t)) = (u(t) + u(1/t))/2 = ±½ (tⁿ e^{αt − α/t} + t^{−n} e^{−αt + α/t}), while a ∈ E gives a(z(t)) = Σ_j p_j(z(t)) e^{(λ_j/2) t + (λ_j/2)/t}, with p_j(z(t)) ∈ C(t). If α ≠ 0, the exponent αt − α/t differs by a non-constant Laurent polynomial from −αt + α/t and from every (λ_j/2)(t + 1/t) (equality of the t and 1/t coefficients would force α = −α). Lemma 1.1 then makes the coefficient ±½tⁿ vanish: contradiction. So α = 0, u = ±tⁿ = ±(z + w)ⁿ, which is Denef's description. The rest is the encoding of `ProductsOfPellToriOverPolynomialRings` (Theorem 1 there): the system a_i² − (z² − 1) b_i² = 1, (z − 1) h = P(b) has a solution in E iff P has an integer zero, because b_i(1) = n_i and P(b) is then a polynomial vanishing at 1, so h is a polynomial. ∎

The same Pell argument fails in the ring of all entire functions of finite order: there u = ±tⁿ e^{g(t)} with g(1/t) = −g(t) (any odd Laurent polynomial g), and a = ±½(tⁿe^{g(t)} + t^{−n}e^{−g(t)}) is entire in z (for example cosh of a multiple of √(z² − 1)). This is the extra freedom studied in the repository package `WindingNumbersOfEntirePellSolutions`.

## 4. What is not settled

1. The complexity of the full decision procedures for C(C, C), C^∞(C), C^ω(C): HN-hard (`DegreeBoundedHilbertTenthOverPolynomialRings`, Prop. 4.1), elementary-recursive is plausible but no bound was derived. In generic fibre dimension 0 all three are in EXPSPACE (`WitnessDegreeGrowthOverComplexPolynomialRings`).
2. Does Proposition 2.3 improve to HN-equivalence (a deterministic reduction from one-parameter HN to HN)?
3. Bounded-size witnesses in finite-order entire functions beyond E (for example with e^{z²}): the same method works for any finite set of allowed exponent shapes; with arbitrary polynomial exponents of bounded degree the frequency coincidences become polynomial equalities and the reduction still goes through — not written out here.
