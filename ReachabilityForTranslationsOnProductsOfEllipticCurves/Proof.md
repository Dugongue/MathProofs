# Proofs

Notation. For E over K ⊂ ℝ, E(ℝ)° is a circle. Let ω > 0 be the real period, the generator of the period lattice ∩ ℝ for the invariant differential dx/(2y + a_1x + a_3). Write u : E(ℝ)° → ℝ/ωℤ for the real elliptic logarithm, an isomorphism of Lie groups, and θ = u/ω : E(ℝ)° → ℝ/ℤ. For A = ∏ E_i, θ = (θ_i) : A(ℝ)° → 𝕋^g is an isomorphism of real Lie groups. A(ℝ)/A(ℝ)° is a finite 2-group.

Reduction to the identity component. Let k = 2 (or 1) be such that kR ∈ A(ℝ)°. Split n = j + kn' with j < k. Each subsystem x_{j+kn'} = (S + jR) + n'(kR) is a translation system with step in A(ℝ)°, and it stays in the component of S + jR. So we may assume R ∈ A(ℝ)°, and the orbit lives in the coset S + A(ℝ)°.

**Kronecker–Weyl.** For ϑ ∈ 𝕋^g, the closure of {nϑ : n ≥ 0} is the closed subgroup Ann(L) = {x : a·x ∈ ℤ ∀a ∈ L}, with L = {a ∈ ℤ^g : a·ϑ ∈ ℤ}. In a compact group, the forward orbit closure of a rotation is a group. If Ann(L) has c components (cosets of its identity component T'), then the subsequence n ≡ j (mod c) is dense in jϑ + T'.

## Theorem A

**(1) One real isogeny class.** Fix E = E_1. For each i choose a nonzero isogeny ψ_i : E_i → E defined over K (hence over ℝ), and put d_i ∈ ℤ ∖ {0} with θ_E(ψ_i(Q)) = d_iθ_i(Q) mod 1 for Q ∈ E_i(ℝ)°. Here d_i exists because ψ_i restricts to a nonconstant continuous homomorphism of circles ℝ/ℤ → ℝ/ℤ, which is multiplication by a nonzero integer.

Let a ∈ ℤ^g and D = ∏ d_i. Then

  Σ_i a_i(D/d_i)θ_E(ψ_i R_i) = D·(a·θ(R)) + (integer),

because θ_E(ψ_iR_i) = d_iθ_i(R_i) + m_i with m_i ∈ ℤ. Since θ_E is injective on E(ℝ)°, Σ_i a_i(D/d_i)θ_E(ψ_i R_i) ∈ ℤ iff Σ_i a_i(D/d_i)ψ_i(R_i) = O. Put L_1 = {b : Σ b_i(D/d_i)ψ_i(R_i) = O}. Then a·θ(R) ∈ ℤ implies a ∈ L_1, and a ∈ L_1 implies a·θ(R) ∈ (1/D)ℤ. Hence

  L(R) = {a ∈ L_1 : a·θ(R) ∈ ℤ}.

L_1 is the relation lattice of explicit points of E(K), computable as in Lemma 0 of EllipticSkolemProblemMeetsEllipticSchanuel (search for relations, certify ranks with the Néron–Tate Gram matrix, saturate). For a in a basis of L_1, the number a·θ lies in (1/D)ℤ, so it is determined exactly by a numerical approximation to precision < 1/(2D). The map L_1 → (1/D)ℤ/ℤ, a ↦ a·θ, is a computable homomorphism, and L(R) is its kernel. So L(R) is computable, and every real relation is a sublattice of the algebraic relations, which is what "induced by an algebraic relation" means.

**(2) One CM class over ℂ.** Let every E_i be ℂ-isogenous to E_0 with CM by an order in the imaginary quadratic field F. Fix a period ϖ of E_0. Every period of every E_i lies in Q̄·ϖ (isogenies scale invariant differentials by algebraic numbers, and the lattice of E_0 is contained in Fϖ). So ω_i = ϖ/β_i with β_i ∈ Q̄^×. Choose ℂ-isogenies ψ_i : E_i → E_0 over Q̄, scaling logarithms by κ_i ∈ Q̄^×. Then w_i = κ_iu_i is a logarithm of Q_i = ψ_i(R_i) ∈ E_0(Q̄), and

  a·θ(R) = c ⟺ Σ_i a_i(β_i/κ_i)w_i − cϖ = 0.

Masser's theorem for CM curves (cited by name, not opened; also a case of Wüstholz's analytic subgroup theorem): elliptic logarithms of algebraic points of E_0 together with ϖ are linearly independent over Q̄ as soon as they are linearly independent over F. Hence the Q̄-linear relations among (w_1, …, w_g, ϖ) are the Q̄-span of the F-linear relations.

F-relations are computable. Σ c_iw_i + c_0ϖ = 0 with c_i in the order forces Σ c_iQ_i to be torsion. The O-module of relations among the Q_i modulo torsion is computable (Néron–Tate pairing, Hermitian over O). For each such relation, mΣc_iw_i lies in the lattice for the torsion order m, and the lattice element is identified exactly by numerical approximation, since the lattice is discrete. So the coefficient c_0 is computable.

Then L(R) consists of the a ∈ ℤ^g for which some c ∈ ℤ makes (a_iβ_i/κ_i, −c) lie in a computable Q̄-subspace. This is linear algebra over a number field, and L(R) is computable.

**(3) General case.** Group the factors into real isogeny classes 𝒞_1, …, 𝒞_s and apply (1) inside each. A relation a·θ ∈ ℤ, after multiplying by the D's of each class, reads Σ_c b_c θ_{E_c}(Q_c) ∈ (1/D')ℤ with Q_c ∈ E_c(K) built by (1). If every relation between points on distinct non-isogenous classes is trivial (EFH and its s-term version), only relations with all but one b_c zero survive, and these are the algebraic ones. Conversely, a nontrivial cross-class relation is a real relation not induced by any algebraic homomorphism, because Hom_ℝ(E_c, E_{c'}) = 0. ∎

(The s-term version EFH_s, namely 1, θ(Q_1), …, θ(Q_s) linearly independent over ℚ for non-torsion points on pairwise non-ℝ-isogenous curves, also follows from the period conjecture by the same count.)

## Theorem B

Assume L(R) is computable. Then Ann(L(R)) and its identity component T' are computable, and so are the c component cosets. For each j < c, the coset S + jR + θ^{-1}(T') is the set of real points, in the right connected component, of an algebraic coset of an abelian subvariety B ⊆ A.

This needs justification. In case A(1), T' = θ(B(ℝ)°), where B is the identity component of the Zariski closure of ℤR. If a real character χ of 𝕋^g vanishes on the orbit closure but not on θ(B(ℝ)°), it gives, by A(1), an algebraic homomorphism A → E that kills a multiple of R but not B. This is impossible, since ℤ·(multiple of R) is Zariski dense in B. In case A(2) the same holds by the same argument with Hom over ℂ.

So C_j = S + jR + B(ℝ)° is a semialgebraic set, computable by cylindrical decomposition: the connected component of B(ℝ) translated to the algebraic point S + jR.

- If T ∩ C_j has nonempty interior relative to C_j for some j, then by density the subsequence n ≡ j (mod c) visits T infinitely often. Answer yes.
- Otherwise each T ∩ C_j has dimension < dim B. Its Zariski closure V_j is a proper subvariety of the coset S + jR + B. Visits of the class-j subsequence lie in V_j. By Theorem 1 of EllipticSkolemProblemMeetsEllipticSchanuel, the set {n' : S + (j + cn')R ∈ V_j} is a union of progressions whose cosets have identity component B, so they cannot lie in V_j, together with a finite set. So there are finitely many visits. Answer no.

Both tests are Tarski–Seidenberg decisions, so MR_∞ is decidable. ∎

## Theorem C

Reduction of OMR_m to ESk-Loc. For each target T_k and class j, decide as in Theorem B whether T_k is visited infinitely often in class j. For the finitely visited parts, compute the finite set of visits by calling ESk-Loc on (R', V) = (cR, V_{k,j} − S − jR). The answer to OMR_m is then a finite combinatorial check: an infinitely visited target can be served at arbitrarily large times. MR_m is the special case T_1 = ⋯ = T_m with distinctness, and MR_1 = OMR_1.

Reduction of ESk to MR_1. Given a real subvariety V and R, take S = O and T = V(ℝ), which is semialgebraic. Then nR ∈ V iff x_n ∈ T. The full set Z(R, V) is recovered by the Turing-equivalence ESk ≡ ESk-Loc (Theorem 1 there).

Decidable cases are inherited from Theorems 2 and 4 of that package. Targets with nonempty relative interior in every relevant C_j give "yes" without any Skolem call. ∎

## Theorem D

Let E_1, E_2 be as stated, and θ_c = θ(Q_c), which is irrational since Q_c is non-torsion.

- (⇐) If EFH holds, then L = 0: a relation with a = 0 or b = 0 would make Q_1 or Q_2 torsion. So the orbit is dense in 𝕋², and every nonempty open target in A(ℝ)° is visited infinitely often.
- (⇒) If aθ_1 + bθ_2 = c with ab ≠ 0, the orbit closure is the closed 1-dimensional subgroup {aθ_1 + bθ_2 ∈ ℤ} together with its translates. This is a finite union of closed curves in 𝕋². Pick a point of A(ℝ)° off these curves and a semialgebraic box around it, with algebraic corners and small enough to miss them (they are closed). That MR_∞ instance is negative.
- Multiplying aθ_1 + bθ_2 = c by ω_1ω_2 gives the displayed equation.

*Period-conjecture check.* Let E_1, E_2 be non-CM and non-isogenous over ℂ, with Q_1, Q_2 non-torsion. The motivic Galois group of the 1-motive [ℤ² → E_1 × E_2], with Q_c in the respective factors, has reductive part {(g_1, g_2) ∈ GL_2 × GL_2 : det g_1 = det g_2}, of dimension 7. Its unipotent radical has dimension 4: two 2-dimensional pieces, one for each independent point (Bertolin; cited by name, not opened). So it has dimension 11.

Its periods are ω_c, ω'_c, η_c, η'_c, u_c and ζ_c(u_c) − u_c·(quasi-period term) for c = 1, 2. That is 12 numbers, subject to the two Legendre relations, which share the single value 2πi, so they impose one relation among the 12. The period conjecture therefore gives transcendence degree 11, so no further algebraic relation holds; in particular ω_1, ω_2, u_1, u_2 are algebraically independent, and EFH follows.

If E_2 is the real twist of E_1 (ℂ-isogenous, non-CM), then ω_2 ∈ Q̄^×ω'_1, and the same argument with the 1-motive [ℤ² → E_1] (dimension 4 + 4 = 8, periods ω, ω', η, η', u_1, ζ_1, u_2, ζ_2 and 2πi with one relation) gives the algebraic independence of ω_1, ω'_1, u_1, u_2. A relation Q'_2 = kQ_1 + torsion only produces relations that force a = b = 0 after comparing coefficients. ∎

## Theorem E

The map [2] restricts to an endomorphism of the circle E(ℝ)°, and θ([2]Q) = 2θ(Q) mod 1, since θ is a group isomorphism. Hence θ([2]ⁿP) = frac(2ⁿθ).

The points with θ = j/2^k are 2^k-torsion points of E(ℝ)°. Their coordinates are algebraic and computable (real roots of division polynomials, identified by their θ-values numerically). The arc I_{j,k} between consecutive ones is semialgebraic: it is a connected component of E(ℝ)° minus two algebraic points. So [2]ⁿP ∈ I_{j,k} iff frac(2ⁿθ) ∈ (j/2^k, (j+1)/2^k), iff the digits n+1, …, n+k of θ spell j in binary. The endpoint case is excluded because θ is irrational.

Consequences:
- MR_1 is "block j occurs".
- MR_m is "occurs at least m times".
- MR_∞ is "occurs infinitely often".
- MR_1 is semi-decidable: compute θ to increasing precision.

If θ is disjunctive in base 2, every nonempty open arc is visited infinitely often, because frac(2ⁿθ) is then dense. Point targets Q are decided by heights: ĥ([2]ⁿP) = 4ⁿĥ(P) = ĥ(Q) gives at most one n. Every semialgebraic subset of E(ℝ) is a finite union of points and arcs, and only n = 0 can lie outside E(ℝ)°. So all these problems are decidable for such P.

The same holds for [m] with base-m digits, and on E(ℂ) ≅ 𝕋² for the toral map multiplication by m. ∎
