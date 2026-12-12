# Sol-lattice equations with one variable outside the fibre are decidable over every number field: proofs

Status: written proof, not independently audited. PARTIAL: decides a fragment of the Diophantine problem of Sol lattices and of every O ⋊ U with U of rank ≤ 1. The full Diophantine problem of Sol lattices remains open.

## 0. Setting

F is a number field, O = O_{F,S}, and U ≤ O^× a subgroup of rank ≤ 1, so U = μ_U × ⟨ε⟩ with ε of infinite order, or U = μ_U finite. G_U := O ⋊ U with (x, u)(y, w) = (x + uy, uw). Every Sol lattice ℤ² ⋊_A ℤ (A hyperbolic) is commensurable with G_U for F real quadratic, O an order and U = ⟨ε⟩; the argument below works verbatim for orders, since it uses only that O is a finitely generated torsion-free ℤ-module and a domain with fraction field F (localisation statements are taken for the integral closure where needed; see Remark 3.4).

From SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations ([SB]) Theorem 1.1: DP(G_U) ≡_m ELM(O, U), where an ELM instance is a finite system of module equations Σ_j P_ij(t̄) x_j = c_i (P_ij Laurent polynomials over ℤ[U] in unit unknowns t̄, x_j ∈ O, c_i ∈ O) and unit equations t̄^a = η.

**Definitions.** ELM₁(O, U) is the restriction of ELM to instances with one unit unknown t. DP₁(G_U) is the restriction of DP(G_U) to systems in which all variables except one are constrained to the fibre O × {1} (the constraint is the equation g(1, 1) = (1, 1)g, see [SB] Theorem 1.1).

**Lemma 0.1.** DP₁(G_U) ≤_m ELM₁(O, U).

*Proof.* In the (≤) direction of [SB] Theorem 1.1, a variable g_k = (x_k, t_k) constrained to the fibre has t_k = 1, so only the unit unknown of the one free variable survives. ∎

## 1. Main theorem

**Theorem 1.1.** For every number field F, every finite S, every order or ring of S-integers O ⊂ F and every U ≤ O^× of rank ≤ 1, ELM₁(O, U) is decidable. Hence DP₁(G_U) is decidable; in particular, systems of equations with constants over a Sol lattice in which at most one variable lies outside the fibre ℤ² are decidable.

Only classical inputs are used: Baker–Wüstholz (archimedean) and Yu (p-adic) lower bounds for linear forms in logarithms, the p-adic logarithm, and Smith normal form over the principal ideal domain F[t, t^{-1}].

## 2. Reduction to one exponent

If U is finite, t ranges over a finite set and each instance is a finite disjunction of linear systems over O, decidable (Hermite normal form over ℤ after choosing a ℤ-basis of O). Assume U = μ_U × ⟨ε⟩. Split into the finitely many cases t = ζε^n with ζ ∈ μ_U fixed; substituting ζ, an instance becomes

  (Σ)  A(ε^n) x = c,  plus unit conditions on n,

where A(T) ∈ Mat_{s×r}(O[T, T^{-1}]), c ∈ O^s, x ∈ O^r. A unit equation (ζε^n)^a = η has solution set in n that is empty, a single integer, or all of ℤ (a = 0), and this is computable. So it suffices to decide whether

  𝒩 := { n ∈ ℤ : A(ε^n)x = c has a solution x ∈ O^r }

meets a given arithmetic progression (or a given point). For a single n the question is a linear system over O, decidable.

## 3. Structure of 𝒩

**Localisation.** For a submodule N ⊆ O^s and c ∈ O^s, c ∈ N iff c ∈ N_𝔭 for every maximal ideal 𝔭. For b ∈ O \ {0} write O_b = O[1/b]. Then

  n ∈ 𝒩 ⟺ n ∈ 𝒩_b and n ∈ 𝒩_𝔭 for each of the finitely many 𝔭 | b,

where 𝒩_b and 𝒩_𝔭 are defined like 𝒩 with O replaced by O_b and by the completion Ô_𝔭 (completion is faithfully flat over the local ring).

### 3.1 The global part

Smith normal form over the PID F[T, T^{-1}]: there are P ∈ GL_s(F[T^{±1}]), Q ∈ GL_r(F[T^{±1}]) with P A Q = diag(d_1, …, d_ρ, 0, …), d_i ≠ 0. Choose b ∈ O \ {0} such that all entries of P, Q, P^{-1}, Q^{-1} lie in O_b[T^{±1}] and the leading constants of det P, det Q (units of F[T^{±1}], of the form γT^k) are units of O_b. For every unit u of O, P(u), Q(u) are invertible over O_b, and with e(T) := P(T)c:

  A(u)x = c solvable over O_b ⟺ e_i(u) = 0 for i > ρ, and d_i(u) | e_i(u) in O_b for i ≤ ρ.

Normalise each d_i (multiply by a power of T, a unit) to a polynomial with nonzero constant term.
- If e_i ≢ 0 for some i > ρ, then e_i(ε^n) = 0 holds only for n with ε^n a root of e_i: a finite computable set (if ε^n = ξ then |n|h(ε) = h(ξ)).
- If d_i | e_i in F[T^{±1}], enlarge b so that the quotient has coefficients in O_b; then d_i(ε^n) | e_i(ε^n) in O_b for all n.
- Otherwise write g = gcd(d_i, e_i) in F[T], d_i = g d′, e_i = g e′ with deg d′ ≥ 1 and d′, e′ coprime. For n with g(ε^n) ≠ 0 (all but finitely many, computable), d_i(ε^n) | e_i(ε^n) ⟺ d′(ε^n) | e′(ε^n). Take a, a′ ∈ F[T] with a d′ + a′ e′ = R, R ∈ F^× (resultant), and enlarge b so that a, a′ ∈ O_b[T] and R ∈ O_b. Then the divisibility forces d′(ε^n) | R in O_b.

**Lemma 3.1.** Let d′ ∈ O_b[T] have degree ≥ 1 and d′(0) ≠ 0, and R ∈ O_b \ {0}. Then { n : d′(ε^n) ≠ 0, d′(ε^n) | R in O_b } is finite, with an effectively computable bound.

*Proof.* Let α_n = d′(ε^n) ∈ O_b (clearing a fixed denominator, assume α_n ∈ O). Divisibility in O_b gives v_𝔮(α_n) ≤ v_𝔮(R) for 𝔮 ∤ b, so

  |N_{F/ℚ}(α_n)| ≤ |N(R)| · ∏_{𝔭 | b} N𝔭^{v_𝔭(α_n)}.

*Upper bound for the b-part.* By Lemma 3.2 below, v_𝔭(d′(ε^n)) ≤ C₁ + C₂ log(|n| + 2) for n with d′(ε^n) ≠ 0, with computable C₁, C₂. So the right side is ≤ C₃(|n| + 2)^{C₄}.

*Lower bound for |N(α_n)|.* ε is a unit of infinite order, so by Kronecker some conjugate satisfies |σε| > 1, and since |N(ε)| = 1, some conjugate satisfies |σε| < 1. For each embedding σ:
- if |σε| > 1: |σα_n| ≥ c|σε|^{n deg d′} for n ≥ n₀ (leading term dominates), and |σα_n| → |σd′(0)| ≠ 0 as n → −∞;
- if |σε| < 1: |σα_n| ≥ c|σε|^{−|n| deg d′} for n ≤ −n₀ (leading term dominates), and |σα_n| → |σd′(0)| as n → +∞;
- if |σε| = 1: |σα_n| = |lead|·∏_j |σε^n − ξ_j| over the roots ξ_j of σd′. Factors with |ξ_j| ≠ 1 are bounded below by ||ξ_j| − 1|. For |ξ_j| = 1, Baker's theorem (Baker–Wüstholz) gives |σε^n − ξ_j| ≥ (|n| + 2)^{−C₅} unless σε^n = ξ_j, which excludes finitely many computable n.

All other factors are bounded below by positive computable constants for |n| ≥ n₀ (finitely many n below n₀ are checked directly). Hence |N(α_n)| ≥ c₆ exp(λ|n|)(|n| + 2)^{−C₇} with λ > 0. Comparing with the upper bound bounds |n| effectively. ∎

**Lemma 3.2 (p-adic structure).** Let 𝔭 be a maximal ideal of O over the prime p, m(T) ∈ O[T^{±1}] nonzero, ζ ∈ μ_U. Let F′ ⊇ F be the splitting field of m (computable), 𝔓 | 𝔭 a prime of F′, and v = v_𝔓. There are a computable N₀ ≥ 1 and, for each residue r mod N₀, a computable constant μ_r ∈ ℚ ∪ {+∞} and finitely many α_{r,j} ∈ F′_𝔓 (computable to any precision, pairwise equality decidable) with

  v(m(ζε^{r+N₀k})) = μ_r + Σ_j v(k − α_{r,j})  for all k ∈ ℤ with m(ζε^{r+N₀k}) ≠ 0.

Moreover v(m(ζε^n)) ≤ C₁ + C₂ log(|n| + 2) for all n with m(ζε^n) ≠ 0, with computable C₁, C₂.

*Proof.* ε is a 𝔓-adic unit (ε ∈ O^× and 𝔭 is a maximal ideal of O). Factor m(T) = γ T^a ∏_ξ (T − ξ) over F′ (roots with multiplicity). Then v(m(ζε^n)) = v(γ) + Σ_ξ v(ζε^n − ξ). If ξ is not a 𝔓-unit, v(ζε^n − ξ) = min(0, v(ξ)) is constant. If ξ is a unit, v(ζε^n − ξ) = v(ξ) + v(γ_ξ ε^n − 1) with γ_ξ = ζξ^{-1}.

Choose e₀ > v(p)/(p − 1) and N₀ with ε^{N₀} ∈ 1 + 𝔓^{e₀}. On the class n = r + N₀k put γ₁ = γ_ξ ε^r and ε₁ = ε^{N₀}. If v(γ₁ − 1) < e₀, then v(γ₁ε₁^k − 1) = v(γ₁ − 1) for all k, since v(γ₁(ε₁^k − 1)) ≥ e₀. Otherwise γ₁ε₁^k ∈ 1 + 𝔓^{e₀}, where the p-adic logarithm is an isometry, so

  v(γ₁ε₁^k − 1) = v(log γ₁ + k log ε₁) = v(log ε₁) + v(k − α_ξ),  α_ξ := −log γ₁ / log ε₁.

Here log ε₁ ≠ 0 because ε has infinite order. α_ξ is computable to any precision. α_ξ = α_{ξ′} iff γ₁/γ₁′ is a root of unity (the kernel of log on 1 + 𝔓^{e₀} is torsion), which is decidable. This gives the formula. The upper bound is Yu's theorem on linear forms in p-adic logarithms: v(γ_ξ ε^n − 1) ≤ C log(|n| + 2) whenever γ_ξ ε^n ≠ 1. ∎

### 3.2 The local part

Fix 𝔭 | b and a residue r mod N₀; write n = r + N₀k. Over the discrete valuation ring Ô_𝔭 (a PID), A(u)x = c is solvable iff A(u) and [A(u) | c] have the same determinantal divisors (for each j, the minimum valuation of j×j minors agrees; Smith form). Valuations may be computed in F′_𝔓 ⊇ F_𝔭 for a common splitting field F′ of all minors, since this only rescales them. Let g_1, …, g_M be all minors of A(T) and of [A(T) | c] that are not identically zero; by Lemma 3.2,

  v(g_i(ζε^{r+N₀k})) = μ_i + Σ_{α ∈ 𝒜} m_{i,α} v(k − α),  m_{i,α} ≥ 0,

for a finite computable set 𝒜 ⊂ F′_𝔓 of pairwise distinct points. Identically zero minors contribute +∞ for all k. Let Z_r = { k ∈ ℤ : some g_i(ζε^{r+N₀k}) = 0 }, finite and computable (§3.1).

**Lemma 3.3.** The set 𝒩_{𝔭,r} = { k ∈ ℤ \ Z_r : solvable over Ô_𝔭 } is a finite union of residue classes modulo p^{T₁}, intersected with ℤ \ Z_r, with T₁ and the classes computable.

*Proof.* The points of 𝒜 are pairwise distinct with decidable equality, so approximating them to increasing precision yields a computable T with v(α − β) < T for all distinct α, β ∈ 𝒜. For k ∈ ℤ, either v(k − α) < T for all α, and then every v(k − α) is determined by k mod p^{T′′} (T′′ chosen so that p^{T′′} ℤ_p ⊆ 𝔓^{T}); or v(k − α*) ≥ T for exactly one α*. In the second case v(k − β) = v(α* − β) is constant for β ≠ α*, and every v(g_i) equals a_i + m_{i,α*}·s with s = v(k − α*) ≥ T. The solvability condition is a conjunction, over j, of equalities between minima of finitely many affine functions of s. Such a condition holds for all s beyond a computable T′ or for none (compare slopes, then intercepts). For each s in the finite range [T, T′), the set { k ∈ ℤ : v(k − α*) = s } is a Boolean combination of residue classes of bounded modulus, computable from α* to finite precision. The set { k ∈ ℤ : v(k − α*) ≥ T′ } is either empty or a single residue class of bounded modulus, and which one is decided from α* to finite precision. No decision about whether α* ∈ ℤ_p is needed. Taking T₁ large enough for all these finitely many moduli gives the claim. ∎

### 3.3 Decision procedure

Compute b, the Smith data, the global finite exceptional sets, and for each 𝔭 | b and each residue r the local data of Lemma 3.3.
- If the global part is of the finite type (some e_i ≢ 0 with i > ρ, or some d′ of degree ≥ 1 in §3.1), 𝒩 is contained in an explicit finite set; check each n directly.
- Otherwise 𝒩_b ⊇ ℤ minus a finite computable set E, and 𝒩 = (⋂_{𝔭|b} 𝒩_𝔭) ∩ 𝒩_b is, outside the finite set E ∪ ⋃ Z_r (checked directly), a finite union of residue classes modulo a computable modulus. Intersecting with the arithmetic progression from the unit equations and testing for nonemptiness is a congruence computation.

This proves Theorem 1.1. ∎

**Remark 3.4 (orders).** If O is a non-maximal order, run the argument for the maximal order O_F (or O_{F,S}) after replacing the system by an equivalent system over O_F: O ⊇ f·O_F for a conductor f, and x ∈ O ⟺ x ∈ O_F and x mod fO_F lies in the finite subgroup O/fO_F, so one adds finitely many congruence conditions on x, which are module equations x = f y + o_j over O_F (a finite disjunction). Lemma 0.1 and the reduction of [SB] Theorem 1.1 hold for orders verbatim.

## 4. Two or more unit unknowns: the barrier

With two unknowns t₁ = ε^{n₁}, t₂ = ε^{n₂}, the same Smith-form reduction over F[T₁^{±1}, T₂^{±1}] fails (not a PID), and the divisibility conditions become d(ε^{n₁}, ε^{n₂}) | e(ε^{n₁}, ε^{n₂}) in O_b. Cancellation along directions (n₁, n₂) with d(ε^{n₁}, ε^{n₂}) small kills the growth argument of Lemma 3.1; this is the multivariable greatest-common-divisor problem for exponential sequences (Corvaja–Zannier). For example the Lucas-type relations of [SB] (L_k² | L_n ⟺ k·m_k | n) are definable with two unknowns. They give divisibility relations among exponents, and existential Presburger arithmetic with divisibility (Lipshitz) is decidable. No multiplication of exponents or of module elements was found, so the full problem stays open.

## References

[SB] SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations. A. Baker, G. Wüstholz, Logarithmic forms and group varieties, J. reine angew. Math. 442 (1993). K. Yu, p-adic logarithmic forms and group varieties I–III (J. reine angew. Math. 1998; Forum Math. 2007). P. Corvaja, U. Zannier, Finiteness of integral values for the ratio of two linear recurrences, Invent. Math. 149 (2002). L. Lipshitz, The Diophantine problem for addition and divisibility, Trans. AMS 235 (1978). M. Newman, *Integral Matrices* (determinantal divisors).
