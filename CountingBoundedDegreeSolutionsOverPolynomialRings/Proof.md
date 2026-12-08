# Counting bounded-degree solutions over polynomial rings

Written proof, not independently audited.

## 0. Setting

A an integral domain or field, z an indeterminate. An instance is a system F₁, …, F_s ∈ Z[z, x₁, …, x_m] (sparse, integer coefficients in binary, exponents in unary) and D in unary. Put

 Sol_D(F; A) = { x ∈ A[z]^m : deg x_j ≤ D for all j, F_i(z, x) = 0 for all i }.

Identify x with its coefficient vector a = (a_{j,k})_{j ≤ m, k ≤ D} ∈ A^{m(D+1)}. For each i write F_i = Σ c z^e x^α; let d_i be the total degree of F_i in x and e_i its degree in z. Substituting x_j = Σ_k a_{j,k} z^k gives

 F_i(z, x) = Σ_{t=0}^{e_i + d_i D} G_{i,t}(a) z^t,

with G_{i,t} ∈ Z[a] of degree ≤ d_i. Let W_D(F) ⊆ 𝔸^{m(D+1)}_Z be the scheme defined by all G_{i,t}. By coefficient comparison (valid over any commutative ring):

**Lemma 0.1.** For every commutative ring A, a ↦ x is a bijection W_D(F)(A) → Sol_D(F; A). Over a field it is the identity on the underlying sets of points and W_D(F) is an affine scheme of finite type over Z; its size (number of variables m(D+1), number of equations Σ_i (e_i + d_i D + 1), degrees ≤ d_i) is polynomial in the input once D and the exponents are unary, provided the G_{i,t} are written as circuits or the x-degree is bounded. With the quadratisation step of the package DegreeBoundedHilbertTenthOverPolynomialRings (Theorem 1) the G's become a quadratic system of polynomial size whose solution scheme is isomorphic to W_D(F) (the auxiliary unknowns are polynomial functions of a, so the projection is an isomorphism with inverse a ↦ (a, products)).

**Lemma 0.2.** Conversely, a system G over Z in unknowns y is W_0 of itself (read in Z[z, y] with D = 0), and Sol_0(G; A) = G's solution set in A.

So for every A, the bounded-degree problem over A[z] and the system problem over A are inter-reducible by maps that preserve the solution sets *bijectively*, and over a field preserve the solution varieties *up to isomorphism*. Everything below is a consequence of this, plus the cited counting results.

## 1. Finite fields: parsimonious #P-completeness

**Theorem 1 (PROVED).** Fix a prime power q. The function (F, D) ↦ |Sol_D(F; F_q)| is #P-complete under parsimonious reductions. It remains parsimoniously #P-complete for every fixed D ≥ 0, and (q = 2) #P-complete for single cubic equations. For a prime p, deciding |Sol_D(F; F_q)| mod p is Mod_pP-complete.

*Proof.* Membership: a solution is a vector in F_q^{m(D+1)} (polynomial size) checked by evaluating the G_{i,t} (Lemma 0.1). Hardness at D = 0: for a 3-CNF φ in v₁, …, v_n take the equations v_i(v_i − 1) = 0 and, for each clause, ∏_{ℓ ∈ C}(1 − ℓ) = 0 with ℓ = v_i or 1 − v_i. Over F_q (any q) the solutions are exactly the satisfying 0/1 assignments, so the reduction is parsimonious from #3SAT. For fixed D ≥ 1, add the equations v_i^q − v_i = 0: in F_q[z] they force v_i ∈ F_q (since v^q − v = ∏_{c ∈ F_q}(v − c) and F_q[z] is a domain), so Sol_D = Sol_0 for every D. Single cubic equations, q = 2, D = 0: counting the zeros of a cubic over F₂ is #P-complete (A. Ehrenfeucht and M. Karpinski, 1990; that reduction is not claimed parsimonious here). Mod_pP-completeness follows from parsimony, since #3SAT mod p is Mod_pP-complete. ∎

## 2. Forced divisibility grows linearly in D (a quantitative Tsen–Lang count)

**Theorem 2 (PROVED from Ax–Katz).** Let F₁, …, F_s ∈ F_q[z][x₁, …, x_m] with x-degrees d_i ≥ 1, z-degrees e_i, and d = max d_i. Then for every D ≥ 0

 v_q( |Sol_D(F; F_q)| ) ≥ ⌈ ( (m − Σ_i d_i²)·D + m − Σ_i d_i(e_i + 1) ) / d ⌉

whenever the right-hand side is positive. In particular, if m > Σ_i d_i², the q-adic valuation of the number of solutions of degree ≤ D grows at least linearly in D, with slope (m − Σ d_i²)/d.

*Proof.* By Lemma 0.1, |Sol_D| is the number of F_q-points of the system G_{i,t} = 0 (0 ≤ t ≤ e_i + d_i D) in n = m(D+1) unknowns, where G_{i,t} has degree ≤ d_i. Drop the G_{i,t} that are identically zero. Katz's theorem (N. Katz, *On a theorem of Ax*, Amer. J. Math. 93 (1971)): the number of common zeros in F_q^n of polynomials of degrees δ₁, …, δ_r is divisible by q^μ, μ = ⌈(n − Σ δ_j)/max δ_j⌉. Replacing each δ_j by its upper bound d_i only decreases the numerator and can only increase the denominator to d, so when the resulting quantity is positive it is still a valid lower bound. Here n − Σ δ ≥ m(D+1) − Σ_i d_i(e_i + d_i D + 1) = (m − Σ d_i²) D + m − Σ d_i(e_i + 1). ∎

**Corollary 2.1 (Tsen–Lang with an explicit degree, KNOWN in substance).** If each F_i is a form in x (no constant term in x) and m > Σ d_i², then the system has a non-zero solution in F_q[z] of degree ≤ D₀ := max(0, ⌊(Σ d_i(e_i + 1) − m)/(m − Σ d_i²)⌋ + 1). Indeed the zero solution is counted, so q | |Sol_{D₀}| forces a second one. This is Lang's proof that F_q(z) is C₂ (with Chevalley–Warning replaced by Katz); the divisibility statement of Theorem 2 is the extra information. Not found stated in this form; it is an immediate consequence of Katz's theorem.

**Sharpness of the slope for d = 1.** For one linear form Σ_j c_j x_j with c_j ∈ F_q^× constants, Sol_D is a subspace of codimension D + 1 in F_q^{m(D+1)}, so v_q = (m − 1)(D + 1), which equals the bound of Theorem 2 (m − 1)·D + m − 1. For d ≥ 2 sharpness of the slope (m − Σ d_i²)/d is OPEN here.

**Complexity of the first undetermined digit.** For q = 2, D = 0 and a single cubic in 3k unknowns, the digit |Sol|/2^{k−1} mod 2 is ⊕P-complete (package FirstDigitBeyondAxKatzIsParityPComplete). By Lemma 0.2 this is an instance with D = 0, so the first digit beyond the bound of Theorem 2 is ⊕P-hard in general. Whether it stays ⊕P-hard for *fixed* F with only D varying is not a meaningful question for many-one hardness (the inputs are then tally), and is not addressed.

## 3. Complex polynomial rings: counting components of the bounded-degree solution space

Over C the set Sol_D(F; C) is infinite in general; the natural counts are topological and algebraic invariants of the variety W_D(F)_C. By Lemma 0.1 and Lemma 0.2 every such invariant (number of connected or irreducible components, dimension, Betti numbers, being invariants of the variety up to isomorphism) has the same complexity for the bounded-degree problem over C[z] as for integer polynomial systems over C.

**Theorem 3 (PROVED from KNOWN).** For input (F, D) with D in unary:
1. Counting the connected components of the space of solutions of degree ≤ D in C[z] is FPSPACE-complete; deciding whether that space is connected is PSPACE-complete.
2. Counting its irreducible components is in FPSPACE and #P-hard under parsimonious reductions.
3. Deciding whether it has dimension ≥ k (k in the input) is NP-hard, in PSPACE, and in AM from the announced ExtendedRiemannHypothesis.Statement (announced December 2026, full proof not yet public).
4. Counting its points when it is finite is #P-hard under parsimonious reductions, and in FPSPACE.

*Proof.* 1. Upper bound: P. Bürgisser and P. Scheiblechner, *On the complexity of counting components of algebraic varieties*, J. Symbolic Comput. 44 (2009), Thm 3.1 (counting connected components of a complex affine variety given by integer polynomials is in FPSPACE), applied to the polynomial-size quadratic system of Lemma 0.1, whose variety is isomorphic to W_D(F)_C. Hardness: P. Scheiblechner, *On the complexity of deciding connectedness and computing Betti numbers of a complex algebraic variety*, J. Complexity 23 (2007): deciding connectedness of a complex affine variety given by integer polynomials is PSPACE-hard; by Lemma 0.2 these instances are instances with D = 0. Counting is then FPSPACE-hard (the count equals 1 iff connected, and FPSPACE-hardness of the counting version is stated in the literature cited above; at least PSPACE-hardness under Turing reductions is immediate). Connectedness is in PSPACE by the counting upper bound.
2. Upper bound: P. Bürgisser and P. Scheiblechner, *Counting irreducible components of complex algebraic varieties*, Comput. Complexity 19 (2010) (in FPSPACE in the Turing model, as stated by later surveys). Hardness: the 3-CNF system of Theorem 1 at D = 0 has exactly #φ solutions, all isolated points; each is an irreducible component.
3. The dimension problem for integer systems over C: NP-hard (the dimension is ≥ 0 iff the system is solvable, which is HN), in PSPACE, and in AM under GRH for Dedekind zeta functions (P. Koiran, *Randomized and deterministic algorithms for the dimension of algebraic varieties*, FOCS 1997). The package DegreeBoundedHilbertTenthOverPolynomialRings, Section 2, checks that the announced ExtendedRiemannHypothesis.Statement is exactly GRH for all Dedekind zeta functions, which is the hypothesis Koiran's argument uses (the same caveat applies: the proof was not re-read line by line).
4. Hardness as in 2. Upper bound: when W_D(F)_C is finite its points are its irreducible components, so 2 applies. ∎

**Remark 3.1 (what the count measures).** For the Pell system a² − (z² − 1)b² = 1, W_D is a finite set of 4D + 2 points (the pairs ±(X_n, ±Y_n), 0 ≤ n ≤ D, with the coincidences at n = 0). For a product of r Pell tori it has Θ(D^r) points. For the system a² − (z² − 1)b² = 1, a = u·v, W_D has at least 2^D irreducible components: for a = X_D, b = Y_D (degrees D, D − 1) and each subset S of the D distinct roots of X_D, the set {u = λ ∏_{r∈S}(z − r), v = λ^{−1} 2^{D−1} ∏_{r∉S}(z − r) : λ ∈ C^×} is a closed irreducible curve in W_D, and distinct S give disjoint curves. So the component count of a fixed system can grow polynomially or exponentially in D; the companion package HonestDefinitionsOfTheIntegersNeedExponentiallyManyComponents uses this.

## 4. Self-check

- Lemma 0.1 needs exponents in unary; with binary exponents W_D would have exponentially many equations. This is the same encoding as in the companion packages.
- Theorem 1, fixed D ≥ 1: v^q − v = 0 in F_q[z] forces v ∈ F_q because F_q[z] is a domain and v^q − v factors over F_q into linear factors in v. Correct.
- Theorem 2 applies Katz to the coefficient system; the only point is that the degree of each G_{i,t} is ≤ d_i (each monomial c z^e x^α contributes products of |α| ≤ d_i coefficient unknowns). Correct.
- Theorem 3.1: the FPSPACE-hardness of *counting* connected components is quoted from the literature (Bürgisser–Lotz and later surveys state FPSPACE-completeness); what is proved here is only the transfer.
- Weakest step: the citations in Theorem 3 (2 and 3), in particular that Bürgisser–Scheiblechner's irreducible-component count is in FPSPACE in the bit model with integer coefficients, and Koiran's use of GRH only for Dedekind zeta functions.

## 5. Open

1. Sharpness of the slope (m − Σ d_i²)/d in Theorem 2 for d ≥ 2.
2. Exact class of counting irreducible components (between #P-hard and FPSPACE; the recent counting-hierarchy results for equidimensional decomposition by Andrews, Garg, Oliveira and Schost, arXiv 2611.05289, suggest FP^CH; not checked).
3. Fixed F, D varying: asymptotics of |Sol_D(F; F_q)| as D → ∞ are the function-field analogue of counting integral points of bounded height; the complexity of computing them for fixed F is a different (tally) question and was not studied.
