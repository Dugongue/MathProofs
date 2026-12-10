# Proofs

Throughout, ℂ^n is identified with ℝ^{2n}. For q ∈ ℤ^n ∖ {0}, H_q = {z : q·z = 0}. In ℂ^n this is a real-linear subspace of real codimension 2, and in ℝ^n a hyperplane. A tuple z is ℚ-linearly independent iff z ∉ ⋃_q H_q.

**Reformulation.** Let z ∈ ℂ^n. Then trdeg_ℚ ℚ(z, e^z) ≤ n − 1 iff (z, e^z) lies on some variety V ⊂ ℂ^{2n} defined over ℚ with dim V ≤ n − 1. For the forward direction take V to be the ℚ-Zariski closure of the point, whose dimension is the transcendence degree. For the converse note that a point of a ℚ-variety of dimension d has transcendence degree ≤ d. So

  ¬SC ⇔ ∃ n ∃ V (over ℚ, dim V < n) ∃ z ∈ X_V ∖ ⋃_q H_q,  where X_V = {z ∈ ℂ^n : (z, e^z) ∈ V}.

V is a finite object (finitely many polynomials with integer coefficients), and dim V is computable from it, for example by Gröbner bases. X_V is the common zero set of the entire functions z ↦ P_j(z, e^z), so it is a complex-analytic, hence real-analytic, subset of ℝ^{2n}. Its complement is effectively open: z ∉ X_V is witnessed by a finite approximation showing some |P_j(z, e^z)| > 0. For real SC replace X_V by X_V^ℝ = X_V ∩ ℝ^n, which is real-analytic.

## Lemma A (finite subcover)

*Let X be a real-analytic subset of an open set Ω ⊂ ℝ^N, B̄ ⊂ Ω a closed ball, and (H_q) countably many real-linear subspaces. If X ∩ B̄ ⊂ ⋃_q H_q, then X ∩ B̄ ⊂ H_{q_1} ∪ … ∪ H_{q_r} for finitely many q_i.*

*Proof.* By Łojasiewicz there is a finite stratification of X ∩ B̄ into connected real-analytic submanifolds S_1, …, S_k, which we may take compatible with ∂B and satisfying the frontier condition. Fix i. S_i is locally closed in ℝ^N, hence locally compact, hence a Baire space. The sets S_i ∩ H_q are closed in S_i and cover it, so one of them, say S_i ∩ H_{q_i}, has nonempty interior in S_i. The coordinates of the linear map defining H_{q_i} restrict to real-analytic functions on the connected analytic manifold S_i that vanish on a nonempty open subset, so they vanish identically. Thus S_i ⊂ H_{q_i}, and X ∩ B̄ ⊂ ⋃_i H_{q_i}. ∎

## Theorem 1 (computable counterexamples)

*If z ∈ X_V is ℚ-linearly independent, then X_V also contains a computable ℚ-linearly independent point. The same holds for X_V^ℝ.*

*Proof.* Let B be an open rational ball containing z with B̄ inside the domain, and stratify X ∩ B̄ as in Lemma A, compatibly with ∂B. The strata lying in B cover X ∩ B ∋ z.

Step 1: some stratum S ⊂ B satisfies S ⊄ ⋃_q H_q. If not, each stratum in B lies in a single H_q, by the Baire argument of Lemma A. Then z, which lies in one of these strata, lies in some H_q. That is a contradiction.

Step 2: choose such an S maximal for the order "S ⊂ closure(T)". This order is strict on distinct strata, since dimension strictly increases, so a maximal element exists. Suppose T ≠ S is a stratum with S ∩ closure(T) ≠ ∅. By the frontier condition S ⊂ closure(T). T cannot lie in ∂B, because then S ⊂ ∂B. If T ⊂ ⋃_q H_q, then T ⊂ H_{q'} for one q' (Step 1 argument), so closure(T) ⊂ H_{q'} and S ⊂ H_{q'}, a contradiction. Otherwise T contradicts the maximality of S. Hence S meets the closure of no other stratum, and every p ∈ S has a neighbourhood U_p with X ∩ U_p = S ∩ U_p.

Step 3: local computable parametrisation. Let m = dim S and pick p ∈ S. Some coordinate projection π: ℝ^N → ℝ^m restricts to a local diffeomorphism S → ℝ^m at p. So there are rational closed boxes Ū ⊂ ℝ^m and W̄ ⊂ ℝ^{N−m} with X ∩ (Ū × W̄) = graph(φ) for a real-analytic φ: Ū → interior(W̄), the coordinates being ordered as (π-coordinates, rest). For each u ∈ Ū the set {y ∈ W̄ : (u, y) ∈ X} is a Π⁰₁ class uniformly in a name of u, because the complement of X is effectively open, and it is the singleton {φ(u)}. A singleton Π⁰₁ subset of a compact computable box has a computable member, uniformly. So φ is a computable function on Ū, with a computable modulus of uniform continuity.

Step 4: effective Baire. For q ∈ ℤ^n ∖ {0} put g_q(u) = q·(u, φ(u)) (coordinates restored). g_q is computable and real-analytic on the connected box Ū. It does not vanish identically on any open subset, since otherwise S ∩ H_q would have interior in S and S ⊂ H_q by the identity theorem, contrary to the choice of S. Enumerate q_0, q_1, …. Put U_0 = Ū. Given a rational closed ball U_k, search for a rational closed ball U_{k+1} ⊂ interior(U_k) of radius < 2^{−k} with min_{U_{k+1}} |g_{q_k}| > 0. The condition "min_{U'} |g| > r" for a rational r > 0 is Σ⁰₁ for computable g with computable modulus, and a suitable ball exists, so the search terminates. The centres converge effectively to a computable u*, and g_q(u*) ≠ 0 for all q. Then z* = (u*, φ(u*)) is computable, lies in X, and is ℚ-linearly independent. ∎

## Theorem 2 (Π⁰₃)

By the reformulation and Theorem 1,

  ¬SC ⇔ ∃ n ∃ V [dim V < n] ∃ e [ T(e) ∧ M_V(e) ∧ I(e) ],

where e ranges over indices of programs producing rational approximations with error ≤ 2^{−k}:
- T(e): the program is total. This is Π⁰₂.
- M_V(e): P_j(z_e, e^{z_e}) = 0 for all j. Given totality this is an equality of computable complex numbers to 0, which is Π⁰₁: for all k the k-th approximation has modulus ≤ 2^{−k+c}, for a constant c computed from V.
- I(e): for all q there is a k at which the approximation shows |q·z_e| > 0. This is Π⁰₂.

The bracket is Π⁰₂, the condition on V is decidable, and the outer quantifiers are existential, so ¬SC is Σ⁰₃ and SC is Π⁰₃. Each step is a ZFC theorem: Łojasiewicz stratification, computable analysis and elimination theory are all formalisable in ZFC. For real SC use X_V^ℝ and real computable points. ∎

## Theorem 3 (real SC as a first-order scheme)

Let φ_{V,Q} be the sentence ∀x ∈ ℝ^n (⋀_j P_j(x, e^x) = 0 → ⋁_{q∈Q} q·x = 0), which is first-order in the language of ℝ_exp.

(⇒) Assume real SC and fix V with dim V < n. Then X_V^ℝ ⊂ ⋃_q H_q. X_V^ℝ is definable in ℝ_exp, so by Wilkie's o-minimality and the analytic cell decomposition theorem for ℝ_an,exp (van den Dries–Miller) it is a finite union of cells C_1, …, C_k, each a connected real-analytic submanifold. The Baire argument of Lemma A gives C_i ⊂ H_{q_i}, so ℝ_exp ⊨ φ_{V,{q_1,…,q_k}}.

(⇐) If every such V admits a Q with ℝ_exp ⊨ φ_{V,Q}, then every point of every X_V^ℝ is ℚ-linearly dependent, which is real SC by the reformulation.

Transfer. Let K ⊨ Th(ℝ_exp) with exponential E. A counterexample in K is a tuple z ∈ K^n, ℚ-linearly independent, with trdeg_ℚ ℚ(z, E(z)) < n. The reformulation is pure field theory, so such z lies on a ℚ-variety V with dim V < n. But K ⊨ φ_{V,Q}, so z is ℚ-linearly dependent, a contradiction. Conversely ℝ_exp ≺ K, so a counterexample in ℝ is one in K.

Conditional clause. If Th(ℝ_exp) is decidable by an algorithm A, then real SC ⇔ ∀ (n, V) [dim V < n → ∃ Q finite: A accepts φ_{V,Q}], which is Π⁰₂. By Macintyre–Wilkie, real SC itself implies that Th(ℝ_exp) is decidable, so under real SC this Π⁰₂ form is available. ∎

## Corollary 4 (absoluteness)

An arithmetic sentence is evaluated in the structure (ω, +, ×), which is the same in two models M ⊂ N of ZFC with ω^M = ω^N. This covers V and L, and V and V[G]. The equivalence SC ⇔ σ (σ Π⁰₃) is a ZFC theorem, so it holds in both models, and SC^M ⇔ σ ⇔ SC^N. Hence forcing or passing to an inner model cannot change the truth value of SC, and the standard independence techniques for set-theoretic statements (CH-type) cannot apply. Consistency of ZFC + ¬SC, if SC is true, could only come from models with non-standard ω. ∎

(Remark: if SC were known to be Π⁰₁, then "SC is independent of ZFC" would imply that SC is true, because a false Π⁰₁ sentence has a finite counterexample provable in PA. At level Π⁰₃ no such inference is available.)

## Remark 5

"e, π algebraically independent" says: for all P ∈ ℤ[x, y] ∖ {0}, P(e, π) ≠ 0. Each inequality between computable reals is Σ⁰₁, so the statement is Π⁰₂. "e + π ∉ ℚ" says: for all p, q, e + π ≠ p/q, also Π⁰₂. A measure of the form |e + π − p/q| > c q^{−μ} for all q ≥ q_0, with explicit c, μ and q_0, is Π⁰₁ and implies irrationality. The same holds for algebraic independence measures (cf. Nesterenko-type measures for π and e^π). SC implies the first statement by applying it to (1, iπ): trdeg ℚ(1, iπ, e, −1) ≥ 2.
