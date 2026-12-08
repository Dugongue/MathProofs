# Finitely differentiable solutions in one complex variable: proofs

Written proof, not independently audited.

## 0. Setting

As in `SmoothSectionsHolomorphicGermCriterion` (cited as [HG]): a system P₁,…,P_s ∈ K[z, u₁,…,u_m], K = Q̄ ∩ C; V = {P(z, u) = 0} ⊂ C × C^m; f(z, u) = z. C^k(C) is the ring of C^k maps R² → C, with the constant z. A solution is a section z ↦ (z, u(z)). Fix, as in [HG] §0, the finite atypical set B, base point x₀, arcs α_b ending in rays ρ_b = {b + r e_b : 0 < r ≤ r_b}, transports τ_b, and the classes [x] ∈ π₀(V|ρ_b). Ψ_b is the set of classes reached by holomorphic section germs at b, and (HG) says: some c ∈ π₀(V_{x₀}) has τ_b(c) ∈ Ψ_b for all b ∈ B. For 0 ≤ k ≤ ∞ let Ψ_b^k be the set of classes [s|ρ_b] for C^k section germs s at b. Clearly Ψ_b = Ψ_b^∞ ⊂ Ψ_b^k ⊂ Ψ_b^{k′} for k′ ≤ k ([HG] Thm 2.1 gives Ψ_b^∞ = Ψ_b).

Cited inputs:
- **Strong approximation** (Artin 1969; Pfister–Popescu 1975; as stated in Rond's survey): for a field F, a system g over F[[t₁,…,t_n]][Y] has β: N → N such that every ŷ with g(ŷ) ∈ m^{β(c)} is congruent mod m^c to a true solution.
- **Artin 1968**: a formal solution of analytic equations over C{t₁,…,t_n} is congruent mod m^c, for every c, to a convergent one.
- [HG] Lemma 1.1 and Corollary 1.2 (Łojasiewicz separation along ρ_b with exponent L_b): if two sections h, g along ρ_b, bounded, satisfy |h − g| = O(r^N) with N > L_b, they lie in the same class.
- **Fact 0.1.** A polynomial g in the real coordinates of R² (complex coefficients) with g = o(|x|^k) at 0 lies in m^{k+1}. Proof: apply the real statement (lowest homogeneous part) to Re g and Im g.
- **Fact 0.2.** A function continuous at 0, C^k off 0, whose partial derivatives of order ≤ k have limits at 0, is C^k (`HomogeneousGermProblemsInThePlane`, Lemma 0.3).

## 1. Local threshold

Write ζ = z − b, ω = z̄ − b̄. The substitution between real coordinates (x − Re b, y − Im b) and (ζ, ω) is a linear isomorphism, so it identifies C[x, y] with C[ζ, ω], m^{k+1} with (ζ, ω)^{k+1}, and the real power series ring C[[x − Re b, y − Im b]] with C[[ζ, ω]].

**Theorem A.** Fix b. Let N := L_b + 1, let β be the strong approximation function of the system Q(ζ, ω; Y) := P(b + ζ, Y) over C[[ζ, ω]], and put k_b := max(N, β(N) − 1). Then Ψ_b^k = Ψ_b for every k ≥ k_b. More precisely, every C^k germ s at b (k ≥ k_b) is in the class of a holomorphic germ h with h(b) = s(b).

*Proof.* Let s be a C^k section germ, u its fibre component, and T(ζ, ω) the Taylor polynomial of order k of u (in the variables (ζ, ω)), so that u(z) = T(ζ, ζ̄) + o(|ζ|^k).

*Approximate solution.* P is locally Lipschitz in u, so P(b + ζ, T(ζ, ζ̄)) = P(b + ζ, T(ζ, ζ̄)) − P(b + ζ, u) = o(|ζ|^k). The left side is a polynomial in the real coordinates, so by Fact 0.1, Q(ζ, ω; T(ζ, ω)) ∈ (ζ, ω)^{k+1} ⊂ (ζ, ω)^{β(N)}.

*True solution.* Strong approximation gives a formal solution U ∈ C[[ζ, ω]]^m with U ≡ T mod (ζ, ω)^N, and Artin 1968 a convergent Ũ ≡ U mod (ζ, ω)^N with Q(ζ, ω; Ũ) = 0. Note that Q does not involve ω, so this is an identity P(b + ζ, Ũ(ζ, ω)) = 0 of convergent series on a polydisc |ζ|, |ω| < ε.

*Same class.* s̃(z) := (z, Ũ(ζ, ζ̄)) is a real-analytic section near b. Along ρ_b, |u − Ũ(ζ, ζ̄)| ≤ |u − T(ζ, ζ̄)| + |T − Ũ|(ζ, ζ̄) = o(r^k) + O(r^N) = O(r^N), since k ≥ N. As N > L_b, [s̃] = [s] by [HG] Corollary 1.2.

*Slide to holomorphic.* For t ∈ [0, 1], s_t(z) := (z, Ũ(ζ, tζ̄)) is a section near b (substitute ω = tζ̄ into the identity). For each z = b + re_b, t ↦ s_t(z) is a path in the fibre V_z, so [s_0] = [s_1] = [s]. h := s_0, h(z) = Ũ(ζ, 0), is holomorphic, and h(b) = Ũ(0, 0) = T(0, 0) = u(b). ∎

*Remark.* For points b ∉ B the same proof shows that a C^{k_b} germ forces a holomorphic germ through the same point (the class statement is empty there). For b ∉ B holomorphic germs exist through every point anyway, by local triviality and the covering curves of `SmoothSolutionsAllFibreDimensions`, Cor. 1.2.

## 2. Global threshold

**Theorem B.** Put K_P := max_{b ∈ B} k_b. For every k ≥ K_P (including k = ∞), the following are equivalent: P is C^k(C)-solvable; (HG); P is C^∞(C)-solvable.

*Proof.* C^∞ ⇒ C^k is trivial. (HG) ⇒ C^∞ is `SmoothSolutionsAllFibreDimensions` Theorem 2. C^k ⇒ (HG): let s be a C^k solution and c the class of s(x₀). Along α_b, s is a continuous path of sections, so the class of s on ρ_b is τ_b(c). It is reached by the C^k germ of s at b, so τ_b(c) ∈ Ψ_b^k = Ψ_b by Theorem A. ∎

**Corollary C.** Sol(C^∞(C)) = ⋂_{k<∞} Sol(C^k(C)). The order ord(P) := sup{k : P ∈ Sol(C^k(C))} is ∞ or less than K_P, and ord(P) = ∞ is decidable ([HG] Thm 4.1 with `SmoothSolutionsAllFibreDimensions` Thm 2).

## 3. Separation of C^k from C^∞

**Proposition D.** Let m, n ≥ 2 be coprime and g := mn − m − n (the Frobenius number: g ∉ mN + nN, Sylvester). Put α := g/(m + n) and, in polar coordinates z = ρe^{iθ},

  a := ρ^α e^{i(n−1)θ},  b := ρ^α e^{−iθ}  (a(0) = b(0) = 0).

1. a^m b^n = z^g on C.
2. a, b are C^k on C for every integer k < α.
3. a^m b^n = z^g has no C^∞(C) solution, and no C^g(C) solution.
4. For m = 2k + 2, n = 2k + 3 one has g = 4k² + 6k + 1 and α > k. Hence a^{2k+2} b^{2k+3} = z^{4k²+6k+1} is C^k(C)-solvable but not C^∞(C)-solvable.

*Proof.*
1. a^m b^n = ρ^{(m+n)α} e^{i(m(n−1) − n)θ} = ρ^g e^{igθ} = z^g.
2. a = ρ^{α−(n−1)} z^{n−1} and b = ρ^{α−1} z̄ are real-analytic off 0 and positively homogeneous of degree α. Their partial derivatives of order j are homogeneous of degree α − j, hence tend to 0 at 0 for j < α. Fact 0.2 gives C^k for k < α.
3. Suppose (a′, b′) is a C^g germ solution at 0. Let T_a, T_b be the Taylor polynomials of order g in (ζ, ω) = (z, z̄). As in Theorem A, T_a^m T_b^n ≡ ζ^g mod (ζ, ω)^{g+1}. Set ω = 0: A(ζ)^m B(ζ)^n ≡ ζ^g mod ζ^{g+1} with A = T_a(ζ, 0), B = T_b(ζ, 0). The left side is 0 mod ζ^{g+1} if A or B is 0 mod ζ^{g+1}. Otherwise it has order m·ord A + n·ord B, which is ≠ g because g is not in mN + nN. Either way we get a contradiction. C^∞ ⊂ C^g gives the first claim. (Equivalently: there is no holomorphic germ at 0, so by [HG] Theorem 2.1 no C^∞ germ.)
4. g = (2k+2)(2k+3) − (4k+5) = 4k² + 6k + 1, and g − k(m + n) = 4k² + 6k + 1 − k(4k + 5) = k + 1 > 0, so α > k. Apply 2 and 3. ∎

So Sol(C^∞(C)) ⊊ Sol(C^k(C)) for every finite k, and the threshold K_P of Theorem B is unbounded on this family (K_P > k for the k-th member).

**Proposition E.** For m, n ≥ 2 coprime, a^m b^n = z is continuously solvable on C, but has no C¹ germ solution at 0.

*Proof.* Continuous solution: choose integers p, q with mp + nq = 1 and positive reals α, β with mα + nβ = 1, and take a = ρ^α e^{ipθ}, b = ρ^β e^{iqθ}. For C¹: with Taylor polynomials of order 1 as in Proposition D.3, A^m B^n ≡ ζ mod ζ². If A(0) = 0 and B(0) = 0 the left side is 0 mod ζ². Otherwise one of them, say A, is a unit; then the equation at ζ = 0 forces B(0) = 0, so B^n ≡ 0 mod ζ² (n ≥ 2), a contradiction. The case B a unit is symmetric. ∎

## 4. What is open

For fixed finite k the classes Ψ_b^k can be strictly larger than Ψ_b (Proposition D at b = 0, where Ψ_0 = ∅). Two things are missing for a decision procedure:
- *Local:* computability of Ψ_b^k. The k-jet condition on T is first-order. But whether a C^k germ with given jet exists in a given class is a two-variable C^k germ problem (the equations see only ζ, the solution sees ζ and ζ̄). For the separating family it is solved by homogeneous functions, and in general it is as hard as the plane C^k germ problem for this special shape of system.
- *Global:* the stratified smoothing lemma of `SmoothSolutionsAllFibreDimensions` takes holomorphic data on the annuli around the holes. With only C^k data one needs either a C^k version of that lemma, or a replacement of a C^k germ by one that is holomorphic on an outer annulus without changing its class. The latter holds when the fibres are smooth near the germ (fibrewise tubular retraction), but not in general.

## 5. Weakest steps

1. Strong approximation over C[[ζ, ω]] is used exactly as stated in Rond's survey (existence of β for every system over a power series ring over a field). Not reread at the source.
2. [HG] Corollary 1.2 is applied to a C^k section and a real-analytic section along the ray. It only needs continuity and boundedness along ρ_b, which hold.
