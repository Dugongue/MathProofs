# Proofs: Schanuel's Conjecture inside the analytic compiler ring

Notation. For a connected open U ⊆ ℂ^m, O(U) is the ring of holomorphic functions on U. The compiler ring is

  𝒪₂ = (O(ℂ²); +, ·, 0, 1, z₁, z₂, e₁, e₂),  e_j = e^{2πi z_j},

whose existential (Diophantine) theory is Σ¹₁-complete (D. Ganz, Hexagon 2612.00734; package AnalyticCompletenessOfDiophantineProblemsInTwoVariables). For z ∈ ℂ^n, the Schanuel defect is δ(z) = n − trdeg_ℚ ℚ(z, e^z). SC says δ(z) ≤ 0 whenever z is ℚ-linearly independent. For n and a variety V ⊆ ℂ^{2n} defined over ℚ with dim V < n, SC_{n,V} says: every z with (z, e^z) ∈ V is ℚ-linearly dependent. SC is the conjunction of all SC_{n,V}, because trdeg_ℚ ℚ(z, e^z) < n holds exactly when (z, e^z) lies on some ℚ-variety of dimension < n (take the ℚ-Zariski closure of the point).

---

## Theorem 1 (evaluation transfer)

Let L_exp = {+, ·, 0, 1, exp}. For every m ≥ 1 and every connected open U ⊆ ℂ^m,

  ∃Th(O(U), +, ·, 0, 1, f ↦ e^f) = ∃Th(ℂ, +, ·, 0, 1, exp),

where ∃Th means the set of existential L_exp-sentences without parameters that are true.

*Proof.* Every existential sentence is equivalent to a finite disjunction of sentences ∃x̄ (⋀_i t_i(x̄) = 0 ∧ ⋀_j s_j(x̄) ≠ 0) with L_exp-terms t_i, s_j. It suffices to treat one disjunct.

(⊇) If c̄ ∈ ℂ^k witnesses the sentence in ℂ_exp, the constant functions c̄ witness it in O(U), because e^{(constant c)} is the constant e^c and term evaluation commutes with the inclusion ℂ ⊂ O(U).

(⊆) Let f̄ ∈ O(U)^k be witnesses. For p ∈ U the evaluation ev_p : O(U) → ℂ is a ring homomorphism with ev_p(e^f) = e^{f(p)}. By induction on terms, ev_p(t(f̄)) = t(f̄(p)) for every L_exp-term t. The functions s_j(f̄) are nonzero holomorphic functions on the connected set U, so each zero set Z_j is closed and nowhere dense, and Z_1 ∪ … ∪ Z_r ≠ U. For p outside this union, f̄(p) satisfies t_i = 0 and s_j ≠ 0 in ℂ_exp. ∎

**Corollary 1.1.** ∃Th(O(ℂ^m), exp) is Σ⁰₁-hard and lies in Σ⁰₂.

*Proof.* Theorem 1 and the corresponding bounds for ∃Th(ℂ_exp): Σ⁰₁-hardness from Laczkovich's existential definition of ℤ (Proc. AMS 131, 2003), membership in Σ⁰₂ from package ExistentialTheoriesOfComplexAndPseudoExponentiation, Theorem 1. ∎

**Remark 1.2 (where the Σ¹₁ comes from).** The language of 𝒪₂ has no exponential operation. It has four named non-constant elements. Corollary 1.1 shows that an exponential operation on all of O(ℂ²), with no named elements, gives an existential theory inside Σ⁰₂. So the jump to Σ¹₁ in 𝒪₂ comes from the named elements z₁, z₂ (and the lines on which the e_j vanish), not from exponentiation.

---

## Theorem 2 (splitting: the exact Ax / Schanuel boundary for holomorphic tuples)

Let U ⊆ ℂ^m be connected open and f = (f_1, …, f_n) ∈ O(U)^n be ℚ-linearly independent. Let W = span_ℚ(f_1, …, f_n) and r = dim_ℚ (W ∩ ℂ), where ℂ is the set of constant functions. Choose a ℚ-basis (c_1, …, c_r, g_1, …, g_{n−r}) of W with c_i ∈ ℂ. Then

  trdeg_ℚ ℚ(f, e^f) ≥ trdeg_ℚ ℚ(c, e^c) + (n − r) + rk J(g),

where rk J(g) is the generic rank of the Jacobian matrix (∂g_i/∂t_k). Equivalently δ(f) ≤ δ(c) − rk J(g).

*Proof.* Step 1 (basis change). Write f = A·(c, g) with A ∈ GL_n(ℚ). Then each f_i is a ℚ-combination of the c's and g's, and conversely, so ℚ(f) = ℚ(c, g). Each e^{f_i} is a product of rational powers of the e^{c_j}, e^{g_k}, and conversely. Rational powers are algebraic, so ℚ(f, e^f) and ℚ(c, g, e^c, e^g) have a common finite algebraic extension and equal transcendence degree over ℚ.

Step 2 (tower). Put k = ℚ(c, e^c) ⊂ ℂ. Then

  trdeg_ℚ ℚ(c, g, e^c, e^g) = trdeg_ℚ k + trdeg_k k(g, e^g) ≥ trdeg_ℚ k + trdeg_ℂ ℂ(g, e^g),

because elements algebraically independent over ℂ are algebraically independent over the subfield k. (All fields here are subfields of the field of meromorphic functions on U.)

Step 3 (Ax). The g_i are ℚ-linearly independent modulo ℂ: a relation Σ q_i g_i = constant would put a nonzero element of span(g) in W ∩ ℂ = span(c), contradicting that (c, g) is a basis. Expand at a point a ∈ U: the Taylor series g_i(a + t) ∈ ℂ[[t_1, …, t_m]] are ℚ-linearly independent modulo ℂ, and by the identity theorem a polynomial relation over ℂ holds among the functions g, e^g on U if and only if it holds among their Taylor series at a. Ax's theorem (J. Ax, *On Schanuel's conjectures*, Ann. of Math. 93 (1971)) gives trdeg_ℂ ℂ(g, e^g) ≥ (n − r) + rk J(g). Since e^{g_i(a+t)} = e^{g_i(a)} · e^{g_i(a+t) − g_i(a)} and e^{g_i(a)} ∈ ℂ^×, it does not matter whether Ax's theorem is stated for series with or without constant term. ∎

**Corollary 2.1 (Schanuel over a function ring is Schanuel).** For any connected open U ⊆ ℂ^m the following are equivalent:
(a) SC;
(b) every ℚ-linearly independent tuple f ∈ O(U)^n satisfies trdeg_ℚ ℚ(f, e^f) ≥ n.
Moreover, in (b) every tuple with W ∩ ℂ = 0 satisfies the inequality unconditionally (with surplus rk J(g) ≥ 1 when n ≥ 1), and the tuples with r = n are exactly the constant tuples.

*Proof.* (b) ⇒ (a): take constant tuples. (a) ⇒ (b): by Theorem 2 and SC for the constant tuple c (which is ℚ-linearly independent), trdeg ≥ r + (n − r) + rk J(g) ≥ n. If W ∩ ℂ = 0 then r = 0 and Theorem 2 gives trdeg ≥ n + rk J(g) using only Ax, and rk J(g) ≥ 1 since a nonconstant holomorphic function has a nonzero derivative. ∎

So on the compiler's ground ring the boundary between "Ax proves it" and "this is Schanuel" is exact: it is the condition W ∩ ℂ ≠ 0, and the hard part is precisely the constant sub-tuple.

---

## Theorem 3 (natural compilation of Schanuel into 𝒪₂)

### 3.1 Definable pieces

All formulas below are positive-existential in the language of 𝒪₂.

(a) *Constants avoiding two values.* For distinct a, b ∈ ℚ let κ_{a,b}(c) be ∃u, v ((c − a)u = 1 ∧ (c − b)v = 1). In O(ℂ²) it defines exactly the constants different from a and b. Proof: a constant c ∉ {a, b} satisfies it with constant u, v. Conversely if c − a and c − b are units, the restriction of c to every complex line in ℂ² is an entire function omitting a and b, hence constant by Picard's little theorem. Any two points of ℂ² lie on a common complex line, so c is constant. Hence κ(c) :≡ ∃d (κ_{1/2,1/3}(d) ∧ κ_{1/2,1/3}(c − d)) defines exactly ℂ, positive-existentially and without disjunction: every constant is a sum of two constants different from 1/2 and 1/3, and a sum of two constants is constant.

(b) *The constant 2πi.* τ = 2πi is the unique constant with ∃H (e₁ − 1 − τ z₁ = z₁² H). Proof: divisibility by z₁² in O(ℂ²) holds iff the function and its z₁-derivative vanish on {z₁ = 0}. The function e^{2πiz₁} − 1 − τz₁ vanishes there, and its z₁-derivative there is 2πi − τ.

(c) *The exponential on constants.* For constants a, w: w = e^{2πia} iff ∃H (e₁ − w = (z₁ − a) H). Proof: divisibility by z₁ − a in O(ℂ²) holds iff the function vanishes on {z₁ = a}. Hence for constants x, y: y = e^x iff ∃a (τ a = x ∧ y = e^{2πia}), with τ as in (b).

(d) *Integer constants on the lines z₂ ∈ ℤ.* Write A ≡ 0 for ∃H (A = (e₂ − 1)H). Since e₂ − 1 has simple zeros exactly on ℂ × ℤ, A ≡ 0 iff A vanishes on every line z₂ = k, k ∈ ℤ. Let ι(Q) be

  ∃U, V, H ( (2Q − 1)U − 1 ≡ 0 ∧ (3Q − 1)V − 1 ≡ 0 ∧ e₁ − 1 − (z₁ − Q)H ≡ 0 ).

Claim: ι(Q) holds iff for every k ∈ ℤ the restriction Q(·, k) is an integer constant. Proof (⇒): on the line z₂ = k, Q(·,k) omits 1/2 and 1/3, so it is a constant c_k by Picard; then e^{2πiz₁} − 1 vanishes at z₁ = c_k, so c_k ∈ ℤ. (⇐): if Q(·,k) = c_k ∈ ℤ for all k, the required U, V, H are prescribed on the closed analytic subvariety Y = ℂ × ℤ of ℂ² by U(·,k) = 1/(2c_k − 1), V(·,k) = 1/(3c_k − 1), H(·,k) = (e^{2πiz₁} − 1)/(z₁ − c_k) (entire because c_k ∈ ℤ). Every holomorphic function on Y extends to an entire function on ℂ² (Cartan's Theorem B for the Stein manifold ℂ², or the explicit extension lemma (R2) of the package cited above).

### 3.2 The sentences Ψ_{n,V}

Fix a computable surjection ψ : ℕ → ℤ^n ∖ {0} that lists vectors in order of nondecreasing sup-norm, so that every q is listed at an index ≤ (2‖q‖_∞ + 1)^n. Put φ(k) = ψ(|k|) for k ∈ ℤ. By the DPRM theorem (and Lagrange's four-square theorem to pass from ℕ to ℤ) there is a polynomial P_φ with integer coefficients and m auxiliary variables such that for integers k, q: q = φ(k) iff ∃w ∈ ℤ^m P_φ(k, q, w) = 0.

Let V ⊆ ℂ^{2n} be a ℚ-variety, V = Z(R_1, …, R_s) with R_l ∈ ℤ[X, Y]. Define Ψ_{n,V} as the existential sentence asserting the existence of

* constants x_1, …, x_n, y_1, …, y_n (by κ of (a)) with y_i = e^{x_i} (by (b), (c)) and R_l(x, y) = 0 for all l;
* Q_1, …, Q_n, W_1, …, W_m with ι(Q_i), ι(W_j) and P_φ(z₂, Q, W) ≡ 0;
* G with (Σ_i Q_i x_i) G − 1 ≡ 0.

**Theorem 3.** 𝒪₂ ⊨ Ψ_{n,V} if and only if SC_{n,V} fails. Consequently

  SC ⟺ for all (n, V): 𝒪₂ ⊭ Ψ_{n,V},

an explicit, uniform family of existential sentences with O(n + m) unknowns and O(n + m + s) equations, where m depends only on n.

*Proof.* (⇒) Suppose Ψ_{n,V} holds. Then (x, e^x) ∈ V. On the line z₂ = k, by 3.1(d) Q(·,k) = q_k ∈ ℤ^n and W(·,k) = w_k ∈ ℤ^m are integer constants and P_φ(k, q_k, w_k) = 0, so q_k = φ(k). The last equation gives (q_k · x) G(·, k) = 1, so q_k · x ≠ 0. As k runs over ℤ, q_k runs over all of ℤ^n ∖ {0}. Hence x is ℚ-linearly independent and SC_{n,V} fails at x.

(⇐) Let x be ℚ-linearly independent with (x, e^x) ∈ V and put y = e^x. Prescribe on Y = ℂ × ℤ the constants Q(·,k) = φ(k), W(·,k) = a DPRM witness w_k, and G(·,k) = 1/(φ(k)·x), which is defined because φ(k) ≠ 0 and x is independent. Extend to ℂ² by Cartan's Theorem B and supply the auxiliary witnesses of 3.1(d) in the same way. All congruences ≡ 0 hold because the relevant functions vanish on Y. ∎

**Remark 3.1 (normalisation is pinned).** Replace e_j by e^{c z_j} for any c ≠ 0. Then 3.1(b) defines τ = c instead of 2πi, 3.1(c) defines w = e^{ca}, and y = e^x is again defined by x = τa, y = e^{ca} = e^x. So the same sentences Ψ_{n,V} express SC for exp, for every c. The twist barrier of package BarriersToSchanuelsConjecture (SC fails for exp(cz) when e^c is algebraic) does not apply to the compiler ring: naming the coordinate z₁ fixes the normalisation exp′(0) = 1 through the divisibility by z₁². This is consistent with the Σ¹₁-completeness of 𝒪₂, which already makes every arithmetical sentence, SC included, equivalent to one of its existential sentences. What Theorem 3 adds is that the compilation is direct (no Kleene normal form, no Gödel coding of SC) and of linear size.

---

## Theorem 4 (what growth sees in the compiled system)

**Theorem 4.** Suppose Ψ_{n,V} has a solution in which G has finite order ≤ ρ. Let x be the constant part. Then for every ε > 0 there is C with

  |q · x| ≥ exp(−C ‖q‖_∞^{n(ρ+ε)})  for all q ∈ ℤ^n ∖ {0}.

*Proof.* On the line z₂ = k we have G(·, k) = 1/(φ(k)·x), a constant, so |G(0, k)| = 1/|φ(k)·x|. Order ≤ ρ gives |G(0, w)| ≤ exp(C_ε |w|^{ρ+ε}) for |w| ≥ 1. Every q equals φ(k) for some k with |k| ≤ (2‖q‖_∞ + 1)^n. Substitute. ∎

**Proposition 4.1 (generic points satisfy the growth constraint).** For Lebesgue-almost every x ∈ ℂ^n and every σ > n/2 − 1 there is c(x) > 0 with |q·x| ≥ c(x) ‖q‖_∞^{−σ} for all q ≠ 0.

*Proof.* Fix a ball B ⊂ ℂ^n. For q ≠ 0 the set {x ∈ B : |q·x| < ‖q‖^{−σ}} lies in a neighbourhood of a complex hyperplane of width ≲ ‖q‖^{−σ}/‖q‖ in a real codimension-two direction, so its measure is ≲ ‖q‖^{−2σ−2}. The number of q with ‖q‖_∞ = R is ≲ R^{n−1}, so the sum of measures is ≲ Σ_R R^{n−1−2σ−2}, finite for 2σ + 2 > n. By Borel–Cantelli, a.e. x violates the inequality for only finitely many q, and shrinking c(x) handles those. ∎

**Corollary 4.2 (barrier for the geometric step).** The solution set of Ψ_{n,V} fibres over its constant part (x, y), and the fibre over (x, y) is nonempty exactly when (x, y) ∈ V, y = e^x and x is ℚ-independent (Theorem 3). The only constraint that the growth of the witnesses imposes is the Diophantine lower bound of Theorem 4 on the hypothetical counterexample x, a bound that almost every point satisfies with polynomial room (Proposition 4.1). So a Nevanlinna-type argument that bounds the growth of solutions of Ψ_{n,V} can exclude counterexamples to SC only if it also proves that points with (x, e^x) ∈ V are abnormally well approximable by ℚ-linear forms. That is again a transcendence statement about specific points, which is where SC was. We do not claim the converse of Theorem 4 (finite-order witnesses from a linear-form measure); it needs an interpolation estimate that we did not write out.

---

## Theorem 5 (uniform Ax is a true Π⁰₂ statement with a computable bound)

*Ax's theorem, one derivation* (Ax 1971). Let (K, D) be a differential field of characteristic 0 with constant field C. Let x, y ∈ K^n with y_i ≠ 0 and D y_i = y_i D x_i. If x_1, …, x_n are ℚ-linearly independent modulo C, then trdeg_C C(x, y) ≥ n + 1.

For n, d and a finite Q ⊂ ℤ^n ∖ {0}, let σ_{n,d,Q} be the sentence of differential rings: "for all constants ā (coefficients of polynomials of degree ≤ d in 2n variables) such that the zero set Z(ā) has dimension ≤ n, and all x, y with y_i ≠ 0, D y_i = y_i D x_i, (x, y) ∈ Z(ā), some q ∈ Q has D(q·x) = 0". (Dimension of the zero set is definable in the coefficients, by definability of dimension in algebraically closed fields; inside a model of DCF₀ the constants form an algebraically closed field.)

**Theorem 5.** For all n, d there is a finite Q with DCF₀ ⊢ σ_{n,d,Q}; σ_{n,d,Q} then holds in every differential field of characteristic 0; and the map (n, d) ↦ Q is computable. Hence the uniform form of Ax's theorem is a true Π⁰₂ sentence with a computable Skolem function.

*Proof.* Suppose no finite Q works. Then for each finite Q, DCF₀ ∪ {¬σ_{n,d,Q}} is consistent. So the set of formulas in new constants ā, x, y,

  {ā constant, dim Z(ā) ≤ n, (x, y) ∈ Z(ā), y_i ≠ 0, D y_i = y_i D x_i} ∪ {D(q·x) ≠ 0 : q ∈ ℤ^n ∖ {0}},

is finitely satisfiable in models of DCF₀, hence satisfied in some model K. There x is ℚ-independent modulo constants, while trdeg_C C(x, y) ≤ dim Z(ā) ≤ n because (x, y) lies on a variety of dimension ≤ n defined over C. This contradicts Ax's theorem. Every differential field of characteristic 0 embeds in a model of DCF₀; the hypotheses and the conclusion D(q·x) = 0 are preserved, and dimensions of varieties over the constants do not change. DCF₀ is complete and recursively axiomatised, hence decidable, so searching for Q halts. ∎

Prior art: the uniform version is due in substance to Zilber (uniform Ax–Schanuel, J. London Math. Soc. 2002) and Kirby (2009); the argument above is the standard compactness proof. The point here is the comparison of logical forms. "Functional Schanuel" is a theorem whose uniform version is a true Π⁰₂ sentence with computable witnesses and whose every instance is decided by DCF₀. Schanuel's Conjecture is a Π⁰₃ sentence (package LogicalFormOfSchanuelsConjecture). The extra quantifier is the Π⁰₁ test "(z, e^z) ∈ V" at a computable point z, which has no differential-algebraic counterpart.

---

## Logical form of the items on the pasted list

* "Functional Schanuel" is Ax's theorem (1971): proved. Its natural formalisation quantifies over all power series, but by Theorem 5 it is equivalent to a Π⁰₂ scheme whose instances are decided by DCF₀. It has no Σ¹₁ or Π¹₁ content.
* SC is Π⁰₃ (earlier package). It is not Σ¹₁-hard or Π¹₁-hard in any meaningful sense, because a single sentence has no degree. The natural family (SC_{n,V}) is, under SC, the full index set, which is decidable. So the family is Π⁰₃-hard only if SC is false.
* What the compiler adds is Theorem 3: a direct, linear-size encoding of ¬SC_{n,V} as existential sentences over 𝒪₂, invariant under twisting. What the geometric step can extract from it is Theorem 4: growth equals Diophantine approximation of the hypothetical counterexample.
