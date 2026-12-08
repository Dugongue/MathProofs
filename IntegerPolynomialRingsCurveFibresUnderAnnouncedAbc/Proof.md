# Proofs

Written proof, not independently audited; conditional results depend on statements announced without proof.

## 0. Setting

K is a number field, S a finite set of finite primes, R = O_{K,S} (R = Z for K = Q, S = ∅). A system is a finite set of polynomials in K[z][x_1, …, x_m] (coefficients may be taken in R[z] after scaling; the scaling does not matter below). PR_1(R) asks, for systems whose generic fibre V_η over K(z) has dimension ≤ 1, whether there is a solution in R[z]^m.

For a prime 𝔭 of K not in S, the Gauss valuation w_𝔭 on K(z) is w_𝔭(Σ a_i z^i) = min_i v_𝔭(a_i), extended multiplicatively. Its valuation ring O_w ⊃ O_{K,𝔭}[z], its residue field is k_𝔭(z) with k_𝔭 = O_K/𝔭, and

  K[z] ∩ O_w = O_{K,(𝔭)}[z].   (0.1)

So a polynomial in K[z] lies in R[z] iff w_𝔭 ≥ 0 for every 𝔭 ∉ S. For a finite set of polynomials of bounded shape only the finitely many 𝔭 dividing denominators matter. Over a finite extension M of K(z), w_𝔭 extends to finitely many valuations w′ with residue fields finite extensions of k_𝔭(z): global function fields over finite fields. For x ∈ K(z), w′(x) = e(w′/w)·w_𝔭(x), so integrality may be tested at any single extension.

Facts about a global function field F over F_q used below:
- (F1) F^* modulo constants embeds in the divisor group; so for a finitely generated subgroup Γ̄ ⊂ F^* and β ∈ F^*, {n ∈ Z^r : ∏ γ̄_i^{n_i} = β} is empty or a coset of a computable subgroup (linear algebra on divisors, then a finite computation in F_q^*).
- (F2) A one-variable polynomial P ∈ F[u], P ≠ 0, has finitely many roots in F, computable.

## 1. Lemma 1 (integrality of Pell powers)

**Lemma 1.** Let D ∈ O_K[z] be non-square in K(z), and ε = A + B√D with A, B ∈ K[z], A² − DB² = 1. Then Λ := {n ∈ Z : A_n, B_n ∈ R[z]}, where ε^n = A_n + B_n√D, is a subgroup NZ of Z (N = 0 allowed), and N is computable.

*Proof.* Let O = R[z] + R[z]√D. Subgroup: if ε^n ∈ O then ε^{−n} = ε̄^n ∈ O (conjugation preserves O) and O is a ring. It suffices to compute, for each of the finitely many 𝔭 dividing the denominators of A, B, the subgroup Λ_𝔭 = {n : ε^n ∈ O_𝔭 := O_{K,(𝔭)}[z] + O_{K,(𝔭)}[z]√D}; Λ = ∩ Λ_𝔭 (for 𝔭 not dividing the denominators ε ∈ O_𝔭).

Let L = K(z)(√D) and w′ an extension of w_𝔭 to L. By (0.1), O_𝔭 = (O_w + O_w√D) ∩ (K[z] + K[z]√D), so ε^n ∈ O_𝔭 iff ε^n ∈ O′ := O_w + O_w√D (an order in the integral closure Õ of O_w in L).

Case (i): w′(ε) ≠ 0 for some extension w′. Then w′(ε^n) = n·w′(ε) and the conjugate extension gives −n·w′(ε); one of them is negative for n ≠ 0, so ε^n ∉ Õ ⊃ O′. Λ_𝔭 = 0.

Case (ii): ε is a unit at every extension, i.e. ε ∈ Õ^*. The conductor 𝔣 of O′ in Õ contains 𝔭^k Õ for a computable k (it contains 4D·Õ-type elements; concretely Õ ⊂ (1/(2D))O′ locally and one bounds the 𝔭-part). Consider the group G = Õ^*/O′^*. Since x ∈ O′ ∩ Õ^* with norm 1 has x^{−1} = x̄ ∈ O′, Λ_𝔭 is the set of n with ε^n ∈ O′^*·(norm-1 part), i.e. the annihilator of the image of ε in G intersected with Z: a subgroup. G sits in an exact sequence

  1 → (1 + 𝔭Õ)/(1 + 𝔭Õ ∩ O′) → G → (Õ/𝔭Õ)^* / (image of O′)^* → 1,

and the kernel has exponent dividing a power p^s of the residue characteristic p, with s computable from k (raising 1 + x, x ∈ 𝔭Õ, to the p-th power increases the 𝔭-adic order, and 𝔭^kÕ ⊂ O′). The quotient is a quotient of the unit group of the finite algebra Õ/𝔭Õ over the global function field residue ring, by the unit group of the image of O′. Let ε̄ be the image of ε in Õ/𝔭Õ, a product of at most two global function fields F (or a local artinian algebra over F if ramified, whose units modulo 1 + nilradical are F^*). The order of ε̄ modulo the image of O′^* is decided as follows: the image of O′ in Õ/𝔭Õ contains the residue field k_𝔭(z) of K(z); ε̄^n lies in the image subring iff it lies in a computable subfield or subalgebra F_0 of F; by (F1), comparing divisors in F, ε̄^n ∈ F_0^* forces n·div(ε̄) to be the conorm of a divisor of F_0; this is a linear condition on n, solved, with a finite check on the constant part. So the top-level order t (possibly 0, meaning infinite order, hence Λ_𝔭 = 0) is computable. If t ≠ 0 then ε^t ∈ O′^*·(1 + 𝔭Õ), and ε^{t p^s} ∈ O′. Hence Λ_𝔭 ⊇ t p^s Z, and Λ_𝔭 = N_𝔭 Z where N_𝔭 is the least positive divisor d of t p^s with ε^d ∈ O′, found by testing the finitely many divisors (each test is a coefficient check). N = lcm of the N_𝔭 (or 0 if some N_𝔭 = 0). ∎

*Examples.* D = 4(z² − 1), ε = z + ½√D: ε ∉ Z[z] + Z[z]√D, ε² = 2z² − 1 + z√D ∈ O, so N = 2. D = z² + 4, ε = ((z² + 2) + z√D)/2: A_n = T_n/2 with T_n monic of degree 2n in z (T_{n+2} = (z² + 2)T_{n+1} − T_n, T_0 = 2, T_1 = z² + 2), so A_n ∉ Z[z] for n ≥ 1 and N = 0.

## 2. Proposition 2 (integrality on non-hyperbolic components)

Recall from PolynomialRingsOverNumberFieldsCurveFibres (Theorem 2, cases (b2)–(b4)) that the K[z]-points of a geometrically irreducible curve component of the generic fibre of type line, split torus or twisted torus are described as follows.

(b2) Line type: generic fibre A¹_{K(z)} with coordinate x, coordinates of the system x_i = F_i(z, x) ∈ K(z)[x]; the K[z]-points are the x in a finite union of sets x_c + q·K[z] (q ∈ K(z) fixed, x_c ∈ K(z)), by the ball description and CRT used there (a ball condition at b is v_b(x − c_b) ≥ μ_b; the Galois-stable choices combine to x ∈ x_c + ∏(z − b)^{μ_b}·K[z]).

(b3)/(b4) Torus types: the K[z]-points correspond to u = u_0·γ_1^{n_1}⋯γ_r^{n_r}, n in a coset of a computable subgroup of Z^r, with γ_i, u_0 in a finite extension M of K(z), and x_i = L_i(u) Laurent polynomials in u with coefficients in M (for split tori, r includes the exponents e_b and the constant c ranges over a coset in T_0(K), also of this form after choosing generators of the relevant S′-units; see the remark at the end).

**Proposition 2.** For each such component the set of its K[z]-points with all x_i ∈ R[z] is computable as a Presburger-definable set of parameters; in particular non-emptiness is decidable.

*Proof, line type.* Substitute x = x_c + q·y, y ∈ K[z]. Each G_i(y) := F_i(z, x_c + qy) is a polynomial in y with K(z) coefficients that maps K[z] into K[z]; by Lagrange interpolation at the constants y = 0, 1, …, deg G_i, its coefficients are K-linear combinations of values, hence lie in K[z]. We need y ∈ K[z] with G_i(y) ∈ R[z] for all i. If all G_i are constant in y the condition is a finite check. Otherwise some G_i has degree e ≥ 1 with leading coefficient g; if w_𝔭(y) = −k < 0 then for k large the leading term dominates and w_𝔭(G_i(y)) < 0. So w_𝔭(y) ≥ −k_0 for computable k_0, for all 𝔭 (only the finitely many 𝔭 dividing denominators or leading coefficients allow k_0 > 0): y ∈ (1/M)R[z] for a computable M. Write y = y′/M with y′ ∈ R[z]; the condition becomes H_i(y′) ≡ 0 mod 𝔭^{k_𝔭}R[z] for finitely many primes 𝔭 and exponents, H_i ∈ R[z][y′]. By CRT in R[z] the primes are independent. For one prime: the set {y′ : w_𝔭(H_i(y′)) ≥ k} depends only on y′ mod 𝔭^{k′}R[z] for some computable k′ ≥ k, and we decide existence in (O_K/𝔭^{k′})[z] by induction on the level. At level 1, reduce mod 𝔭: H̄_i ∈ k_𝔭[z][y′]; if some H̄_i ≠ 0 its roots in k_𝔭(z) are finitely many (F2) and we keep those in k_𝔭[z]; if all H̄_i = 0 every residue class survives and we pass to H_i/π. Each surviving class y′ = ρ + πy″ gives a new instance with smaller k. The recursion has depth ≤ k′ and finite branching except at levels where every residue survives, where it continues uniformly in y″. It terminates and decides existence. ∎

*Proof, torus types.* Fix one prime 𝔭 and one extension w′ of w_𝔭 to M. The valuation λ(n) := w′(u) = w′(u_0) + Σ n_i w′(γ_i) is affine-linear in n. For the term a_j u^j of L_i, w′(a_j u^j) = w′(a_j) + j λ(n). The piecewise-linear function λ ↦ min_j (w′(a_j) + jλ) of the single real variable λ has finitely many breakpoints. On each open interval between breakpoints a unique term attains the minimum, so w′(L_i(u)) is that term's valuation and integrality is a linear inequality in λ. At each of the finitely many breakpoint values λ = ℓ (an affine sublattice coset of n), write u = π^ℓ u′ with u′ a w′-unit (π a uniformiser, passing to a ramified extension if ℓ is fractional) and reduce: integrality of L_i(u) is decided by a residue-level and higher-level analysis as in the line case, now with u′ in place of y′. At the residue level the condition is P(ū′) = 0 for a one-variable polynomial P over the residue field F (a global function field), or vacuous. If P ≠ 0, ū′ lies in a finite set of roots (F2), and for each root ρ, ū′(n) = ρ is a discrete-logarithm condition in the finitely generated group generated by the γ̄_i in F^*, i.e. a coset of a computable subgroup (F1). On such a coset C = n_0 + Λ_ρ, the map n ↦ u′(n)/u′(n_0) is a homomorphism from Λ_ρ to (1 + 𝔪)/(1 + 𝔪^{k′}), a group of exponent p^s with s computable, so u′(n) mod 𝔪^{k′} depends only on n mod p^s Λ_ρ: finitely many classes, each tested at a representative. The integrality of L_i(u) depends only on u′ mod 𝔪^{k′} for computable k′ (the coefficients a_j have valuation bounded below). If P = 0 identically, pass to the next level as in the line case.

So for each 𝔭, i the admissible n form a finite union of sets {n : affine inequalities on λ(n)} ∩ (cosets of lattices). Intersect over 𝔭 and i and with the coset describing K[z]-points: a Presburger formula in n; its satisfiability is decidable. ∎

*Remark (split tori and constants).* In case (b3) the constant c ranges over T_0(K), a torus over K whose K-points are not finitely generated. The x_i are Laurent polynomials in u = c·∏(z − b)^{e_b}; for integrality at 𝔭 only v_𝔭(c) and the residue c̄ ∈ k_𝔭^* (or its analogue in T_0) and c mod 𝔭^{k′} matter. Replace c by the finitely many choices of (v_𝔭(c), c mod 𝔭^{k′}) for the finitely many relevant 𝔭, each realisable in T_0(K) by weak approximation (tori over number fields satisfy weak approximation at finitely many places up to a finite obstruction computable from the splitting field; for G_m and for norm-one tori of quadratic extensions it is plain weak approximation); intersect with the multiplicative condition c∏γ^e = κ_0 when present, which determines c from e. This reduces to the finitely generated case above. This step is the least carefully written part of Proposition 2.

## 3. Theorem 3

**Theorem 3.** Conditional on AbcInequalityRationals alone, PR_1(Z[z]) is decidable. Conditional on AbcInequalityFields (SharpInequalityAllDegrees) alone, PR_1(O_{K,S}[z]) is decidable uniformly in (K, S). Both modulo the cited unconditional function-field inputs.

*Proof.* Follow the proof of Theorem 2 of PolynomialRingsOverNumberFieldsCurveFibres, which reduces PR_1(K) to components.
- Zero-dimensional components and components of the generic fibre that are not geometrically irreducible: finitely many K̄(z)-points, computed; test that the coordinates are polynomials in R[z].
- Line, split-torus and twisted-torus components: Proposition 2 (Lemma 1 is its rank-one case for the plain Pell model).
- Hyperbolic components: by Theorem 1 of PolynomialSectionsOfHyperbolicCurveFamilies (unconditional modulo cited effective function-field Mordell, effective Riemann existence), every K̄[z]-point has coordinates of degree ≤ N, computable. The tuples of coefficients of sections of degree ≤ N form an affine variety Y_N ⊂ A^{m(N+1)} over K, of dimension ≤ 1 (Manin–Grauert, de Franchis, as there). The R[z]-points of the component are exactly Y_N(R): integral points (coefficients in R) of an affine variety of dimension ≤ 1 over K.

It remains to decide Y(R) ≠ ∅ for an affine curve Y over K, and to list Y(R) when it is finite. Decompose Y over K; zero-dimensional pieces and pieces that are not geometrically irreducible have finitely many points, computed. For a geometrically irreducible curve Y with smooth completion of genus g and n places at infinity (places where some coordinate has a pole):
- g ≥ 2: Y(R) ⊂ Y(K), finite and computable conditional on the announced abc (Elkies' argument with the Lean constants: AnnouncedAbcCrossoverIndexAndDependencyWeb, Theorem 1(a) over Q, 1(b) over K).
- g = 1, n ≥ 1: Y(R) finite with effective height bound, unconditionally (Baker–Coates; Coates for S-integers). No rank is needed.
- g = 0, n ≥ 3: S-unit equations, effective unconditionally (Baker; Győry).
- g = 0, n ≤ 2: integral points are given by finitely many polynomial (n = 1) or Pell-type (n = 2, places conjugate over a real quadratic extension) parametrisations, or are finite (Poulakis–Voskos; Alvanos–Bilu–Poulakis for the plane case). For Y in A^M, choose a coordinate projection π: Y → G ⊂ A² birational onto a plane curve G (all but finitely many generic integral linear projections are); Y(R) maps into G(R), and on the parametrised families of G(R) the remaining coordinates of Y are rational functions of the parameter whose integrality is a periodic condition (Lemma B of PellToriFibreDimensionTwoDecidable for the Pell case; bounded denominators for the polynomial case), while the finitely many points where π^{-1} is undefined are tested directly.

Every case is decidable; the only conditional input is the genus ≥ 2 case. ∎

**Corollary 4.** Conditional on AbcInequalityRationals: PR_1(Q[z]) ≡_T RANK(Q) (PolynomialRingsOverNumberFieldsCurveFibres, Cor. 3–4, with the curve input replaced by abc as in the index package), while PR_1(Z[z]) is decidable. The difference is entirely in genus-one coefficient curves: Y_N(Q) needs ranks, Y_N(Z) needs only Baker–Coates.

**Corollary 5.** By evaluation at z = 0 (Theorem 1 of PolynomialRingsOverNumberFieldsCurveFibres), H10 over Z in d unknowns reduces to PR_d(Z[z]); so μ(Z[z]) ≤ ν(Z) ≤ 11 (Sun), and PR_2(Z[z]) contains the integral points on every affine surface over Q, in particular x³ + y³ + w³ = k. Theorem 3 gives μ(Z[z]) ≥ 2. So 2 ≤ μ(Z[z]) ≤ 11 conditional on AbcInequalityRationals.

**Unconditional form.** Removing abc, the argument shows PR_1(R) ≤_T "compute K-points on curves of genus ≥ 2 over K" (modulo the cited function-field inputs). Conversely D_2(R) restricted to genus ≥ 2 plane curves reduces to PR_1(R[z]) by evaluation, so the genus ≥ 2 integral-point problem is the exact unconditional residue.

## 4. Self-check

- Quantifiers: the degree bound N is uniform over all K̄[z]-points of a component, hence over R[z]-points; Y_N depends only on the system. Uniform in (K, S): the abc input over K is SharpInequalityAllDegrees, whose constant depends only on (d, n); all other steps are algorithms in the data.
- Number field vs Q: over Z only AbcInequalityRationals is used, through Elkies' argument for curves defined over Q; a component of Y_N not defined over Q has finitely many rational points, on the intersection with a conjugate.
- Integral vs rational: Y_N(R) is the right object because R[z]-points of the component are exactly the sections of degree ≤ N with coefficients in R.
- Effectivity actually available from the Lean statements: the announced abc gives an explicit inequality for every ε = 1/(n+1); Elkies' argument needs one such ε, chosen from the Belyi degree. The genus 0 and 1 steps use no announced statement.
- Weakest steps: Proposition 2 for higher-rank twisted tori and the split-torus constant (outlined); the cited function-field degree bound; the cited genus-0 algorithms.

## Sources

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. N. Elkies, ABC implies Mordell, IMRN 1991. A. Surroca, Siegel's theorem and the abc conjecture, Riv. Mat. Univ. Parma 2004. A. Baker, J. Coates, Integer points on curves of genus 1, 1970. K. Győry (S-unit equations). D. Poulakis, E. Voskos, J. Symbolic Comput. 2000, 2002; P. Alvanos, Yu. Bilu, D. Poulakis, Characterizing algebraic curves with infinitely many integral points, 2009. R. C. Mason; W. W. Stothers. J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 1978. D. Masser; G. Ge. Z.-W. Sun, Further results on Hilbert's tenth problem, 2021.
