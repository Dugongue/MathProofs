# Realization rank of polynomial frames — proofs

Informal, not independently audited.

## 0. Setting

The ghost hierarchy (frames, ghosts, obstruction rank ρ, realization rank r; see the README) defines the realization rank by restricting ghosts to the bottom level A₀. We use a slightly more general and better-posed version.

**Frame with finite-dimensional levels.** W is a set of candidates, C ⊆ W the witnesses, A a real vector space with unit 1, w ↦ ev_w ∈ A* with ev_w(1) = 1. Levels A_α (α = 0, 1, 2, …) are finite-dimensional subspaces containing 1, increasing in α, and K_α ⊆ A_α are convex cones, increasing in α, sound: ev_w(k) ≥ 0 for w ∈ C, k ∈ K_α. Ghosts: G_α = {E ∈ A_α* : E(1) = 1, E ≥ 0 on K_α}.

**Base.** A base is a subspace B ⊆ A_{α₀} containing 1 (the hierarchy takes B = A₀; we allow B to sit inside some level, which is needed for the convex-hull problems of §4). Let P_α = {E|_B : E ∈ G_α} for α ≥ α₀. Since K_α ⊆ K_β and A_α ⊆ A_β, restriction maps G_β into G_α, so P_β ⊆ P_α: the sets P_α decrease.

**Two hulls.** Let v(w) = ev_w|_B ∈ B*.
- Q^conv = conv{v(w) : w ∈ C} (finite mixtures);
- Q^cl = closure of Q^conv in the finite-dimensional space B*.
- Q^meas = {∫ v dμ : μ a probability measure on C (on a σ-algebra making every w ↦ ev_w(b) measurable) such that every b ∈ B is μ-integrable}.

**Ranks.** r^cl = least α ≥ α₀ with P_α ⊆ Q^cl; r^conv = least α with P_α ⊆ Q^conv; ∞ if none. Because P_α decreases, the set of admissible α is upward closed, so both ranks are well defined, and r^cl ≤ r^conv. Every witness gives a ghost, so Q^conv ⊆ P_α always; hence r^cl ≤ α iff cl P_α = Q^cl, and r^conv ≤ α iff P_α = Q^conv. If C = ∅ both hulls are empty and r^cl = r^conv = ρ (first level without ghosts).

## 1. Two general lemmas

**Lemma 1 (measures = finite mixtures; Richter–Tchakaloff).** Q^meas = Q^conv.

*Proof.* Q^conv ⊆ Q^meas via finitely supported μ. Conversely let m = ∫ v dμ. Induct on the dimension k of the affine hull of S = conv v(C) (taken over the support: replace C by any measurable set of full measure; the argument below only shrinks C to full-measure subsets). If k = 0, v is constant μ-a.e. and m equals that value, which lies in v(C). Let k > 0 and suppose m ∉ S. Then m ∉ relint S. If m lies outside the affine hull of S, a linear φ is constant on aff S and differs at m, contradicting φ(m) = ∫ φ∘v dμ. Otherwise, by finite-dimensional separation of the point m from the relatively open convex set relint S inside aff S, there is a linear φ, non-constant on S, with φ(s) ≤ φ(m) for all s ∈ S. Then ∫ (φ(m) − φ(v)) dμ = 0 with a non-negative integrand, so φ(v(w)) = φ(m) for μ-almost every w. Let C′ = {w ∈ C : φ(v(w)) = φ(m)}; μ(C′) = 1, m = ∫_{C′} v dμ, and conv v(C′) lies in the hyperplane {φ = φ(m)}, which does not contain S, so its affine dimension is < k. By induction m ∈ conv v(C′) ⊆ S, a contradiction. ∎

So the outside suggestion to realize ghosts by Radon probability measures rather than finite mixtures changes nothing whenever the base observables are integrable: **the only real choice is between conv and closed conv**, and §3 shows the two ranks differ.

**Lemma 2 (duality: realization rank is a derivation rank).** Let α ≥ α₀ with G_α ≠ ∅. Then P_α ⊆ Q^cl iff every b ∈ B with b(w) := ev_w(b) ≥ 0 for all w ∈ C lies in cl K_α (closure in A_α).

*Proof.* Let K* = {E ∈ A_α* : E ≥ 0 on K_α}. By the bipolar theorem in finite dimension, cl K_α = {a : E(a) ≥ 0 ∀E ∈ K*}. Claim: for a ∈ A_α, [E(a) ≥ 0 for all E ∈ G_α] iff a ∈ cl K_α. "If" is clear. For "only if", take E ∈ K*. If E(1) > 0 then E/E(1) ∈ G_α. If E(1) = 0, pick E₀ ∈ G_α; then E₀ + tE ∈ G_α for all t ≥ 0, so E₀(a) + tE(a) ≥ 0 for all t and E(a) ≥ 0. (We assume, as in every frame below, 1 ∈ K_α, so E(1) ≥ 0 for E ∈ K*.) So E(a) ≥ 0 for all E ∈ K*.

(⇐) Suppose E ∈ G_α and q = E|_B ∉ Q^cl. If Q^cl = ∅ take b = −1: it is vacuously ≥ 0 on C = ∅, so −1 ∈ cl K_α and E(−1) ≥ 0, contradicting E(1) = 1. Otherwise separate q from the closed convex set Q^cl: there is b ∈ B with q(b) < m := inf_{Q^cl} b. All points of Q^cl and q take the value 1 on 1, so b′ = b − m·1 satisfies b′ ≥ 0 on Q^cl ⊇ v(C) and E(b′) < 0; but b′ ∈ cl K_α by hypothesis, so E(b′) ≥ 0. Contradiction.

(⇒) If b ≥ 0 on C then b ≥ 0 on Q^cl (linearity, continuity), hence E(b) ≥ 0 for every E ∈ G_α because E|_B ∈ Q^cl; by the claim b ∈ cl K_α. ∎

Thus r^cl is the least level at which the level-α calculus derives (up to closure) every base inequality valid on the witnesses. The same identity (realization rank = supremum over cut instances of the obstruction rank) is proved in general in the companion foundational package of the ghost hierarchy; in the cutting-plane case it is the Chvátal–Cook–Hartmann identity between the rank of a polytope and the ranks of its valid inequalities. The consequence matters for the hierarchy's self-assessment: the realization rank is **not** a half without a proof-complexity counterpart; it is the derivational completeness rank of the dual calculus on the base.

## 2. Polynomial lemmas

Notation: R[x]_{≤m} polynomials in x = (x₁,…,x_n) of degree ≤ m; Σ_{2m} = sums of squares of polynomials of degree ≤ m.

**Lemma 3 (closedness).** (a) Σ_{2m} is closed in R[x]_{≤2m}. (b) Let g₁,…,g_s ∈ R[x], S = {x : g_j(x) ≥ 0 ∀j} with non-empty interior, and N ≥ 0. The truncated quadratic module QM_N = {σ₀ + Σ_j σ_j g_j : σ_j SOS, deg σ₀ ≤ N, deg σ_j g_j ≤ N} and the truncated preordering T_N (same with all products g_J = Π_{j∈J} g_j, J ⊆ {1..s}) are closed in R[x]_{≤N}.

*Proof.* (a) Let u(x) be the vector of monomials of degree ≤ m. Σ_{2m} is the image of the PSD cone under G ↦ u^T G u. If u^T G u ≡ 0 with G ⪰ 0 then G u(x) = 0 for all x (since u^T G u = |G^{1/2}u|²), and the vectors u(x) span, so G = 0. A linear image of a closed cone whose kernel meets the cone only in 0 is closed (normalize a convergent sequence of images; preimages stay bounded, else a limit of normalized preimages is a non-zero kernel element of the cone).
(b) Drop any g_J ≡ 0. Each non-zero g_J is non-zero on a dense open subset of int S, so there is a closed ball D ⊆ int S on which every g_J ≥ c > 0. Suppose p_k = Σ_J σ_J^{(k)} g_J → p with degrees bounded by N. Integrating over D: ∫_D σ_J^{(k)} ≤ c^{-1} ∫_D p_k, which is bounded. For an SOS σ = u^T G u of bounded degree, ∫_D σ = tr(G M_D) with M_D = ∫_D u u^T positive definite; so the Gram matrices are bounded and a subsequence converges; the limit gives a certificate for p with the same degree bounds. ∎

**Lemma 4 (no cancellation of top degree).** If p = Σ q_i² with max deg q_i = m, then deg p = 2m. Hence Σ_{2M} ∩ R[x]_{≤2d} = Σ_{2d} for M ≥ d.

*Proof.* The degree-2m part of p is Σ_{deg q_i = m} (top q_i)², a sum of squares of non-zero forms, positive at a point where one of them is non-zero. ∎

**Lemma 5 (Newton polytopes).** If p = Σ q_i² then every exponent of every q_i lies in ½ Newt(p).

*Proof.* For a linear functional λ let M = max of λ over the exponents of all q_i. The terms of λ-weight 2M in Σ q_i² are Σ_i (λ-top part of q_i)², a non-zero sum of squares (Lemma 4 applied after the substitution x ↦ (t^{λ₁}x₁, …) and comparing top t-degree), so 2M ≤ max_{Newt p} λ. As λ is arbitrary, the exponents of the q_i lie in ½ Newt(p). ∎

**Lemma 6 (four explicit non-SOS polynomials).** The following are ≥ 0 on their spaces and are not sums of squares:
- m(x,y) = x⁴y² + x²y⁴ − 3x²y² + 1 (Motzkin, degree 6, n = 2);
- s(x,y,z) = x²y² + y²z² + z²x² + 1 − 4xyz (dehomogenized Choi–Lam, degree 4, n = 3);
- M(u,v,w) = u⁴v² + u²v⁴ + w⁶ − 3u²v²w² (Motzkin form, ternary sextic);
- S(x,y,z,t) = x²y² + y²z² + z²x² + t⁴ − 4xyzt (Choi–Lam form, quaternary quartic).
Moreover none of them is a sum of squares of polynomials in any larger set of variables.

*Proof.* Non-negativity: arithmetic–geometric mean on the three (resp. four) positive terms. Non-SOS: ½Newt(m) = conv{(0,0),(2,1),(1,2)}, whose lattice points are (0,0),(1,1),(2,1),(1,2). So q_i = a_i + b_i xy + c_i x²y + d_i xy², and the coefficient of x²y² in Σ q_i² is Σ b_i² ≥ 0 (no other product of these monomials gives x²y²), while m has −3. For s: ½Newt(s) = conv{0,(1,1,0),(0,1,1),(1,0,1)} whose only lattice points are the vertices (a point a(1,1,0) + b(0,1,1) + c(1,0,1), a + b + c ≤ 1, has coordinate sum 2(a + b + c); a lattice point with sum 1 would need one coordinate, say a + c, equal to 1 > a + b + c; with sum 2, two coordinates equal 1 and the third 0, which forces a vertex), so q_i = a_i + b_i xy + c_i yz + d_i zx, and no product of two of these monomials is xyz; the coefficient −4 is impossible. M and S: the same computation with the homogenizing variable (exponents (2,1,0),(1,2,0),(0,0,3),(1,1,1) for M, middle coefficient of u²v²w² is Σ b_i² ≥ 0 vs −3; for S the monomials xy, yz, zx, t², coefficient of xyzt is 0 vs −4). Larger variable sets: setting the extra variables to 0 in a representation gives a representation in the original variables. ∎

**Lemma 7 (local lowest form at an interior zero).** Let z be a point with g_J(z) > 0 for all J, and p = Σ_J g_J σ_J with σ_J SOS (any degrees). If p(z) = 0 and p − p(z) has lowest homogeneous part (in x − z) equal to a form F, then F is a sum of squares of forms.

*Proof.* Write σ_J = Σ_i q_{J,i}². Evaluating at z, 0 = Σ g_J(z) Σ_i q_{J,i}(z)², so all q_{J,i}(z) = 0. Let m ≥ 1 be the least order of vanishing at z among the non-zero q_{J,i}, and ℓ_{J,i} the degree-m part of q_{J,i} in x − z (zero if the order is > m). The part of p of order 2m is Σ_J g_J(z) Σ_i ℓ_{J,i}², a non-zero (Lemma 4) sum of squares of forms; every other contribution has order > 2m. Hence F is this form. ∎

**Lemma 8 (tightness lifting).** Let E be a functional on R[x]_{≤2d+2} (n variables) whose values lie in the closure of the convex hull of point evaluations on R^n (i.e. in Q^cl for base R[x]_{≤2d+2}). Then E|_{R[x]_{≤2d}} ∈ Q^conv for base R[x]_{≤2d}.

*Proof.* Choose finitely atomic probability measures μ_k whose moments of degree ≤ 2d+2 converge to those of E. Then ∫ Σ x_i^{2d+2} dμ_k ≤ L for some L, and |x|^{2d+2} = (Σ x_i²)^{d+1} ≤ n^d Σ x_i^{2d+2}, so ∫ |x|^{2d+2} dμ_k ≤ n^d L. By Markov's inequality the μ_k are tight; by Prokhorov a subsequence converges weakly to a probability measure μ. For |β| ≤ 2d, |x^β| ≤ 1 + |x|^{2d} and ∫_{|x|>R} |x|^{2d} dμ_k ≤ R^{-2} n^d L, so x^β is uniformly integrable and ∫ x^β dμ_k → ∫ x^β dμ. So E|_{≤2d} = ∫ v dμ ∈ Q^meas = Q^conv (Lemma 1). ∎

## 3. Theorem A — the global frame: realization rank only takes the values 0 and ∞

Frame 𝔊(n,d): W = C = R^n, A = R[x], A_α = R[x]_{≤2(d+α)}, K_α = Σ_{2(d+α)}, base B = A₀ = R[x]_{≤2d}. (Ghosts are the pseudo-moment functionals of the Lasserre hierarchy without constraints.)

**Theorem A.** (i) r^cl(𝔊(n,d)) ∈ {0, ∞}. (ii) r^cl = ∞ when n = 2 and 2d ≥ 6, and when n ≥ 3 and 2d ≥ 4. (iii) r^cl = 0 when n = 1 or 2d = 2; and when (n, 2d) = (2, 4), modulo Hilbert's 1888 theorem that non-negative ternary quartic forms are sums of three squares of quadratic forms (classical; not re-proved here).

*Proof.* G_α ≠ ∅ (point evaluations). By Lemma 3(a), cl K_α = Σ_{2(d+α)}. By Lemma 2, r^cl ≤ α iff every polynomial of degree ≤ 2d that is non-negative on R^n lies in Σ_{2(d+α)}, i.e. (Lemma 4) in Σ_{2d}. The last condition does not depend on α. Hence r^cl = 0 if P_{n,2d} = Σ_{n,2d} (P = non-negative polynomials of degree ≤ 2d) and r^cl = ∞ otherwise. This proves (i).
(ii) For n = 2, 2d ≥ 6, the Motzkin polynomial m is a non-negative non-SOS element of R[x]_{≤2d} (Lemma 6). For n ≥ 3, 2d ≥ 4, so is s(x₁,x₂,x₃).
(iii) n = 1: a non-negative univariate p factors over C as c·Π(x − a_j)(x − ā_j)·Π(x − t_k)^{2e_k} with c > 0 (real roots have even multiplicity), so p = c|h(x)|² = c(Re h)² + c(Im h)² with h = Π(x − a_j)Π(x − t_k)^{e_k}, and deg h ≤ d. 2d = 2: a non-negative quadratic p(x) = x^T Ax + 2b^T x + c has (homogenized) Gram matrix [[c, b^T],[b, A]] ⪰ 0 (else a direction (t, y) with negative value; t = 0 is handled by limits), hence is SOS. (2,4): the dehomogenized statement of Hilbert's theorem. ∎

So in the most natural polynomial frame the realization rank never takes a finite non-zero value: it is a 0/∞ invariant whose zero set is Hilbert's list. The ghost hierarchy's picture of a "rank" climbing with α does not occur here.

**Theorem B (the measure hull differs).** In 𝔊(n,d):
(i) For n = 1 and d ≥ 2: r^conv = 1 while r^cl = 0.
(ii) For 2d = 2 (any n): r^conv = 0.
(iii) For every n ≥ 1 and d ≥ 2: r^conv ≥ 1. For (n,2d) = (2,4) the exact value of r^conv is open.
(iv) Where r^cl = ∞, also r^conv = ∞.

*Proof.* (iv) r^conv ≥ r^cl. (iii) Let E(1) = 1, E(x₁^{2d}) = 1, E(x^β) = 0 for all other monomials of degree ≤ 2d. For q of degree ≤ d with coefficients q_β, E(q²) = q₀² + q_{d e₁}² ≥ 0 (only the products 1·1 and x₁^d·x₁^d contribute), so E ∈ G₀. If E = ∫ v dμ for a probability measure μ, then ∫ x₁² dμ = 0 forces x₁ = 0 μ-a.e., so ∫ x₁^{2d} dμ = 0 ≠ 1. Hence E|_B ∉ Q^conv (Lemma 1) and r^conv ≥ 1.
(i) Let E ∈ G₁, a functional on R[x]_{≤2d+2}, n = 1. It is non-negative on Σ_{2d+2}, which by (the n = 1 case of) Theorem A equals the cone of non-negative polynomials of degree ≤ 2d+2; by Lemma 2 applied to the base R[x]_{≤2d+2}, E lies in the closed hull there. Lemma 8 gives E|_{≤2d} ∈ Q^conv. So r^conv ≤ 1, and (iii) gives equality.
(ii) A level-0 ghost on R[x]_{≤2} is given by (1, m, S) with [[1, m^T],[m, S]] ⪰ 0, i.e. Σ := S − m m^T ⪰ 0. Write Σ = Σ_{i=1}^n λ_i u_i u_i^T (λ_i ≥ 0, u_i orthonormal). The measure putting mass 1/(2n) on each of m ± (nλ_i)^{1/2} u_i has mean m and second moment m m^T + Σ_i λ_i u_i u_i^T = S. ∎

Remark. (i) is the realization-rank form of the one-step-extension principle for the truncated Hamburger moment problem in the work of Curto and Fialkow (credited; their theorem was not opened, the proof above is self-contained). The general lesson: **r^conv and r^cl can differ by exactly one level**, and Lemma 8 shows r^conv(base 2d) ≤ 1 + (the closed-hull rank of the base 2d+2) in every global frame.

## 4. Theorem C — compact sets with interior: r = ∞ for every presentation

Frame 𝔓(g, d) (Putinar) and 𝔖(g, d) (Schmüdgen): W = R^n, C = S = {g_j ≥ 0} compact with non-empty interior, A_α = R[x]_{≤2(d+α)}, K_α = QM_{2(d+α)} resp. T_{2(d+α)}, base B = R[x]_{≤2d}. These are the Lasserre hierarchies for S. Since S is compact, v(S) is compact, so Q^conv = Q^cl and r^conv = r^cl =: r.

**Theorem C.** If n ≥ 3 and 2d ≥ 6, or n ≥ 4 and 2d ≥ 4, then r = ∞ in 𝔓(g,d) and in 𝔖(g,d), for every finite set g of polynomials describing a compact S with non-empty interior.

*Proof.* As in Lemma 3(b) pick an interior point z with g_J(z) > 0 for every J. Let p(x) = M(x₁ − z₁, x₂ − z₂, x₃ − z₃) in the first case and p(x) = S(x₁ − z₁, …, x₄ − z₄) in the second. Then p ∈ B, p ≥ 0 on R^n ⊇ S, p(z) = 0, and the lowest homogeneous part of p at z is the Motzkin form, resp. the Choi–Lam form, in n variables (independent of the remaining coordinates). Suppose r ≤ α. By Lemma 2 and Lemma 3(b), p ∈ cl T_{2(d+α)} = T_{2(d+α)} (resp. QM). Lemma 7 says the lowest form is a sum of squares of forms, contradicting Lemma 6. ∎

Remarks. (1) The obstruction is entirely local and survives any choice of generators, any Archimedean assumption, and the closed-hull convention. (2) Lasserre's hierarchy for **one** objective often converges finitely (Nie's finite-convergence theorem under standard optimality conditions; credited, not used). Theorem C shows the uniform rank r = sup over objectives in the base is still ∞: the per-objective ranks r_b (least α with sup_{G_α} E(b) = sup_S b) are finite for generic b but unbounded on B. So r is strictly coarser information than the family of per-objective exactness levels. (3) Finiteness of r in 𝔓 is exactly the existence of a uniform degree bound for representations of all degree-2d polynomials that are non-negative on S (Lemma 2 with closedness): the stability notion of real algebraic geometry (Powers–Scheiderer; Scheiderer's non-existence of degree bounds for weighted SOS representations, dimension ≥ 2 — credited, not opened). Theorem C is the elementary interior-zero instance of that theory. The cells n = 2 (all 2d ≥ 4) and (n, 2d) = (3, 4) are not settled here: the local obstruction disappears there (binary forms, ternary quartics are SOS), and r = ∞ is expected from non-stability.

## 5. Theorem D — linear base: finite and zero ranks

Now take the base B = R[x]_{≤1}: the realization question is then whether the relaxation's shadow equals the closed convex hull of S (the theta-body / Lasserre convex-hull problem).

**Theorem D.** (i) S = unit ball, g = 1 − |x|², frame 𝔓 with A_α = R[x]_{≤2+2α}: r = 0.
(ii) S = V finite, frame A_k = R[x]_{≤2k} (k ≥ 1), K_k = Σ_{2k} + {p ∈ A_k : p|_V = 0}: r ≤ max_F (number of values of ℓ_F on V) − 1, the maximum over facet inequalities ℓ_F ≥ 0 of conv V. In particular r ≤ |V| − 1 always, and r = 1 (the least possible level) when conv V is 2-level (every facet functional takes two values on V), e.g. V = {0,1}^n.

*Proof.* (i) A linear b ≥ 0 on the ball has the form c − ⟨β, x⟩ with c ≥ |β|. If β = 0 it is a constant. Else, with e = β/|β|, c − ⟨β,x⟩ = (c − |β|) + (|β|/2)|x − e|² + (|β|/2)(1 − |x|²), which is in QM₂. Lemma 2 (⇐ direction) gives r = 0.
(ii) Every linear b ≥ 0 on V is a non-negative combination of a non-negative constant, facet functionals ℓ_F, and affine functions vanishing on V (Farkas/Minkowski for the polytope conv V inside its affine hull). The last are in K₁. Let ℓ = ℓ_F take the values 0 = c₀ < c₁ < … < c_m on V. Let h be the univariate polynomial of degree ≤ m with h(c_j) = c_j^{1/2} (Lagrange interpolation). Then ℓ − h(ℓ)² vanishes on V and has degree ≤ 2m, so ℓ ∈ K_m. So every valid b lies in K_m with m = max_F (values − 1), and Lemma 2 (⇐) gives r ≤ m. ∎

(ii) is the sufficiency half of the k-level criterion of Gouveia, Parrilo and Thomas for theta bodies (credited; their paper was not opened, the proof above is self-contained). The contrast with §4 is the content: for the same compact full-dimensional sets, **the realization rank is 0 on a linear base and ∞ on a base of degree 6** (n ≥ 3). The base is not a cosmetic parameter.

## 6. Theorem E — the rank depends on the presentation, not on the problem

S = [−1, 1] ⊂ R, d = 1, B = R[x]_{≤2}, A_α = R[x]_{≤2+2α}.

**Theorem E.** With g = {1 − x²}: r = 0. With g = {1 + x, 1 − x}: r = 1.

*Proof.* Let p = ax² + bx + c ≥ 0 on [−1,1].
Case 1: p ≥ 0 on R. Then p is SOS of degree ≤ 2 (Theorem A, n = 1).
Case 2: a > 0 or (a = 0, b ≠ 0), not globally non-negative. Then p has a real root and is non-negative on [−1,1], so all real roots are ≤ −1 or all are ≥ 1 (a > 0: both roots on one side of the interval; a = 0: a linear function with root outside (−1,1)). If roots r₁ ≤ r₂ ≤ −1 and a > 0: with y = 1 + x, p = a(y + s₁)(y + s₂), s_i = −1 − r_i ≥ 0, so p = a y² + a(s₁ + s₂)(1 + x) + a s₁s₂. Symmetric if roots ≥ 1 (use 1 − x). Linear: p = λ(1 + x) + μ(1 − x), λ, μ ≥ 0.
Case 3: a < 0. Then p = A(x − r₁)(r₂ − x), A = −a > 0, r₁ ≤ −1, 1 ≤ r₂. Put u = −r₁ ≥ 1, v = r₂ ≥ 1, R = uv ≥ 1. If R = 1 then p = A(1 − x²). Otherwise for λ = A(1 + R)/2, p − λ(1 − x²) = (λ − A)x² + A(v − u)x + (AR − λ) has positive leading coefficient and discriminant A²(v − u)² − 4(λ − A)(AR − λ) = A²[(v − u)² − (R − 1)²] ≤ 0, because (uv − 1)² − (v − u)² = (u − 1)(v + 1)(v − 1)(u + 1) ≥ 0. So p = σ + λ(1 − x²) with σ SOS of degree 2.

Presentation {1 − x²}: Cases 1 and 3 are already in QM₂. In Case 2 use 1 + x = ½(1 + x)² + ½(1 − x²) and 1 − x = ½(1 − x)² + ½(1 − x²). So every valid p is in QM₂ = K₀ and r = 0 by Lemma 2.

Presentation {1 + x, 1 − x}: Cases 1 and 2 are in QM₂. In Case 3 use 1 − x² = ½(1 − x)²(1 + x) + ½(1 + x)²(1 − x), with terms of degree 3 ≤ 4, so p ∈ QM₄ = K₁ and r ≤ 1. Lower bound: suppose 1 − x² = σ₀ + c₁(1 + x) + c₂(1 − x) in QM₂ (the multipliers of 1 ± x have degree ≤ 1 and are SOS, hence non-negative constants). At x = 1: 0 = σ₀(1) + 2c₁, so c₁ = 0; at x = −1, c₂ = 0. Then σ₀ = 1 − x² is SOS, impossible (negative leading coefficient). QM₂ is closed (Lemma 3(b)), so 1 − x² ∉ cl K₀ and Lemma 2 gives r ≥ 1. ∎

The existence problem (W = R, C = [−1,1]) and the observables are identical in both frames; only the generating inequalities differ. **r is an invariant of a presented calculus, not of a problem**, exactly as proof length is.
