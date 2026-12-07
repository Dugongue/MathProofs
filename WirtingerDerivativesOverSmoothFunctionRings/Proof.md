# Proofs

## 0. Setting

R is C^∞(C) (smooth complex-valued functions on the plane C = R²) or C^ω(C) (real-analytic complex-valued functions on the plane). Both contain z. The Wirtinger operators are ∂ = ∂/∂z = ½(∂_x − i∂_y) and ∂̄ = ∂/∂z̄ = ½(∂_x + i∂_y); both map R to R. Base language L = {0, 1, +, ·, z}, integer coefficients. Hilbert's tenth problem over (R, L) is decidable for both rings by earlier work (see the README). Existential formulas may contain disjunctions; since a disjunction of systems is solvable iff one of the systems is, undecidability of existential sentences is the same as undecidability of solvability of systems.

Units of R are the nowhere-vanishing functions (the inverse is again smooth, resp. real-analytic).

## 1. The holomorphic derivative

**Lemma 1.1 (constants).** In (R, L ∪ {∂}) the set of constant functions is

 K = {0, 1} ∪ {c : ∂c = 0 ∧ ∃u, v (cu = 1 ∧ (c − 1)v = 1)}.

*Proof.* ∂c = 0 on C means c is antiholomorphic, i.e. c̄ is entire. If c and c − 1 are units, c̄ omits 0 and 1, so c̄ is constant by Picard's little theorem. Constants other than 0, 1 satisfy the conditions. ∎

**Lemma 1.2 (no fractional eigenfunctions).** Let n ∈ C ∖ N and f ∈ C^∞(C) with z ∂f = n f on C. Then f = 0.

*Proof.* Step 1: f is flat at 0. The Taylor series of f at 0 is a formal series Σ a_{jk} z^j z̄^k, and taking Taylor series commutes with ∂ and with multiplication by z. Since z∂(z^j z̄^k) = j z^j z̄^k, the equation gives (j − n)a_{jk} = 0, and j − n ≠ 0 for j ∈ N. So all a_{jk} = 0: for every N there is C_N with |f(z)| ≤ C_N |z|^N for |z| ≤ 1.

Step 2: f = 0 on C*. On C* put ρ = |z|^{−2n} := exp(−n log(z z̄)), a smooth nowhere-zero function with ∂ρ = −n ρ/z. Let g = ρf. Then z∂g = ρ(z∂f) − nρf = 0, so ∂g = 0 on C*, i.e. h := ḡ is holomorphic on C*. Write h = Σ_{m ∈ Z} b_m z^m. For 0 < r ≤ 1,

 |b_m| ≤ max_{|z| = r} |h| · r^{−m} = max_{|z| = r} |f| · r^{−2 Re n − m} ≤ C_N r^{N − 2 Re n − m}.

Choosing N > 2 Re n + m and letting r → 0 gives b_m = 0. So h = 0, f = 0 on C*, and f = 0 on C by continuity. ∎

**Theorem 1.3.** (R, L ∪ {∂}) has undecidable existential theory, for R = C^∞(C) and R = C^ω(C). Explicitly,

 N = {n ∈ K : ∃f, q (z∂f = n f ∧ f = 1 + (z − 1)q)}.

*Proof.* If n ∈ N, f = z^n and q = (z^n − 1)/(z − 1) (a polynomial) work, and they lie in C^ω. Conversely f(1) = 1, so f ≠ 0, and n ∈ K is a constant; Lemma 1.2 (C^ω ⊂ C^∞) gives n ∈ N. A polynomial P ∈ Z[t₁, …, t_m] has a zero in N^m iff ∃n (∧ n_i ∈ N ∧ P(n) = 0) holds, and DPRM finishes. ∎

**Corollary 1.4.** (R, {0, 1, +, ·, z̄, ∂̄}) is undecidable: the ring automorphism f ↦ f̄ maps z to z̄ and conjugates ∂ into ∂̄.

**Corollary 1.5.** (R, L ∪ {∂, ∂̄}) is undecidable. In it, O(C) = ker ∂̄ is a Diophantine subring on which ∂ restricts to d/dz, so the undecidable structure (O(C), z, d/dz) is existentially interpretable.

## 2. The antiholomorphic derivative alone

**Proposition 2.1.** In (R, L ∪ {∂̄}) the ring O(C) = {f : ∂̄f = 0} is a Diophantine subring containing z. Hence an existential L-sentence holds in O(C) iff its relativisation to ker ∂̄ holds in (R, L ∪ {∂̄}). In particular, if the existential theory of (R, L ∪ {∂̄}) is decidable, then Hilbert's tenth problem over O(C) (language L) is decidable.

*Proof.* A C^1 function with ∂̄f = 0 is holomorphic (Cauchy–Riemann). Relativisation replaces each quantifier ∃y by ∃y (∂̄y = 0 ∧ …). ∎

Since H10 over O(C) is open, Proposition 2.1 gives no verdict. The asymmetry with Theorem 1.3 is that ∂ is paired with the named generator z (z is an eigenfunction of z∂), while ∂̄ is not.

**Remark 2.2 (a killed route).** The natural attempt with ∂̄ alone replaces z̄ by any w with ∂̄w = 1 (so w = z̄ + h(z), h entire) and uses the eigenvalue equation w ∂̄f = λ f. This fails: for w = z̄ − z + 1 = 1 − 2i·Im z, which never vanishes, every λ ∈ C has a nonzero smooth solution f = e^u, where u ∈ C^∞(C) solves ∂̄u = λ/w (the ∂̄-equation is solvable in C^∞(C)). The argument of Lemma 1.2 needs a zero of w, and the existential language with ∂̄ alone gives no evident way to force one or to pin down z̄. Whether z̄ is existentially definable in (R, L ∪ {∂̄}) is open.

## 3. Continuous functions

On C(C, C) the Wirtinger operators are not defined. The analogue of Proposition 2.1 holds for a unary predicate Hol (f is holomorphic): O(C) becomes a Diophantine subring, so decidability of (C(C, C), L ∪ {Hol}) would imply decidability of H10 over O(C). Adding a predicate for the C^∞ functions together with ∂ on them (as a partial operation with Diophantine graph) gives undecidability by Theorem 1.3.
