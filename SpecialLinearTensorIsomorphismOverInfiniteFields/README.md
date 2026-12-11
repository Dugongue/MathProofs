# Special-linear tensor isomorphism over infinite fields: decidability, the analytic part of the charge, and the compact residue

Status: informal, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135, "Is TI_SL contained in TI? Are they equal?") remains open over every field.** This package records what can be said over infinite fields: what is trivial, what is structural, and exactly what is left.

## Problem and literature status

TI_K: given 3-tensors T, T′ ∈ K^n ⊗ K^n ⊗ K^n, is there g ∈ GL_n(K)³ with gT = T′? TI_SL,K: the same with g ∈ SL_n(K)³ (or SL_a × SL_b × SL_c for other formats; everything below works format by format). CGQTZ (arXiv 2306.03135, §1, Open Question 1.9) ask whether TI_SL ⊆ TI and whether the two are equal. A search of 2025–2026 work (Grochow–Qiao IV, STOC'25; Grochow–Qiao–Stange–Sun V, arXiv 2611.00735; Zhang–Wang–Zhou arXiv 2611.18084; Li–Li–Qiao–Tao–Wang arXiv 2604.00591; Chizewer–Everett–Mithal–Qiao arXiv 2603.27128; the Qiao–Zhang manuscript of November 2026) found no resolution and no special case beyond those in this repository. Chizewer–Everett–Mithal–Qiao name SL orbit-closure problems for tensors as the next target after orthogonal and unitary isomorphism, and recall that Kempf–Ness theory links GL/SL problems to unitary and orthogonal ones. Results 4–5 below use exactly that link.

For T′ = g₀T write d_i = det g₀,i and χ(g₀) = d₁d₂d₃. On a pair the set of transporters is g₀·Aut(T), and TI_SL(T,T′) holds iff (d₁,d₂,d₃) ∈ det Aut(T).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Padding.** Over every field, TI ≤ TI_SL by a many-one map n ↦ n+1 per mode (append a zero coordinate). So "TI_SL = TI" ⟺ "TI_SL ≤ TI", and with CGQTZ Thm 1.4 the chain TI_Sp, TI_O ≤ TI ≤ TI_SL holds; in particular GI ≤ TI_SL. | proved; elementary, presumably folklore (not found stated in CGQTZ, who list "TI_Sp ⊆ TI_SL" as a suspicion) |
| 2 | **Charge sequence over any field.** The charge group Q_K = (K^*)³/{(a^n,b^n,c^n) : abc = 1} sits in 1 → (K^*/K^{*n})² → Q_K → K^* → 1, the right map being χ. The left term is the Kummer part, K^* the geometric part. | proved |
| 3 | **Algebraically closed fields (any characteristic).** The Kummer part vanishes: TI_SL(T,T′) ⟺ TI(T,T′) ∧ χ(g₀) ∈ χ(Aut T). The group χ(Aut T) is either K^* (then TI_SL = TI on every pair with first entry T) or a finite μ_m(K). If T is SL³-semistable, χ(Aut T) ⊆ μ_d and χ(g₀)^d = f(T′)/f(T) for every invariant f of degree dn with f(T) ≠ 0 (invariant degrees are multiples of n in every characteristic). | proved |
| 4 | **Archimedean capacity.** For K ⊆ ℂ let cap(T) = inf over SL_n(ℂ)³ of ‖sT‖². Then cap(gT) = |χ(g)|^{2/n}·cap(T) for all g ∈ GL_n(ℂ)³, and cap(T) > 0 iff T is semistable. So on semistable T, \|χ(g₀)\| = (cap T′ / cap T)^{n/2} is a function of the coordinates of T′ alone. It is semialgebraic, not polynomial, and is not an isomorphism query: it lies outside model S of TensorStructureQueriesSeeOnlyDeterminants and outside the algebraic covariants of its Theorem M5. | proved (uses Hilbert–Mumford/Kempf–Ness, cited) |
| 5 | **Kempf–Ness transfer to compact forms.** Let T be polystable (closed SL³-orbit) with minimal vector m, and m′ a minimal vector of SL³·T′. Over ℂ: TI_SL(T,T′) ⟺ m′ ∈ SU_n³·m, and TI(T,T′) ⟺ m′/‖m′‖ ∈ U_n³·m/‖m‖. Over ℝ: TI_SL(T,T′) ⟺ m′ ∈ SO_n(ℝ)³·m, and TI(T,T′) ⟺ m′/‖m′‖ ∈ O_n(ℝ)³·m/‖m‖. Relative to an exact minimal-vector oracle, OQ 1.9 on polystable tensors is therefore TI_SU ≤ TI_U over ℂ (continuous phase charge in S¹, adjacent to CGQTZ OQ 1.10) and TI_SO ≤ TI_O over ℝ, where the residual charge is a quotient of (ℤ/2)³ (CGQTZ Thm 1.4 already gives TI_O ≤ TI over ℝ). | proved relative to the oracle; **not** a polynomial-time reduction (minimal vectors are real-algebraic of uncontrolled degree) |
| 6 | **p-adic capacities over ℚ.** With cap_p(T) = inf over SL_n(ℂ_p)³ of the max-norm ‖sT‖_p: cap_p(gT) = \|χ(g)\|_p^{1/n} cap_p(T), and cap_p(T) > 0 for semistable T. Hence for semistable T over ℚ the geometric charge χ(g₀) ∈ ℚ^* is determined up to sign by the archimedean and p-adic capacities of T and T′ (v_p(χ) = n·log_p(cap_p T / cap_p T′)). Over F_q every absolute value is trivial and no such covariant exists: this is a structural reason the finite-field case is the hard one. | proved (structural; computing cap_p is an optimisation on a Bruhat–Tits building, complexity not addressed) |
| 7 | **Decidability over ℚ.** TI_SL,ℚ is decidable and TI_ℚ-search is computable (Sarkisyan's orbit algorithm for arbitrary ℚ-groups, Thm 4.1 of his 1982 paper, as quoted in arXiv 2512.21182, Thm 4.3; G = SL³ and G = GL³). So at the level of computability TI_SL ≤ TI over ℚ holds trivially, with no oracle. No elementary complexity bound is known for either problem. | prior art (Sarkisyan), consequence noted here |
| 8 | **Rigid core over ℚ.** For strongly rigid T (Aut T = {(a,b,c) : abc = 1}): TI_SL,ℚ(T,T′) ⟺ TI_ℚ(T,T′) ∧ χ(g₀) = 1 ∧ d₁, d₂ ∈ ℚ^{*n}. The three conditions are: \|χ\| (capacity, Result 4), sign χ (a ±1 orientation), and two Kummer classes in ℚ^*/ℚ^{*n}. Given one transporter, all three are polynomial-time (n-th root test on integers); without one, the problem is TI_ℚ search, as in HeightBarrierForTensorSearchOverQ. | proved (the transporter form is from the earlier package) |

## What this does and does not settle

- **Settled.** Decidability-level OQ 1.9 over ℚ (trivially yes). Algebraically closed fields: no Kummer obstruction; the problem is one character value χ(g₀) in a finite group μ_m whenever T is semistable. The modulus of the geometric charge over ℝ, ℂ and every ℚ_p is a coordinate covariant of T′ (capacity), which no query barrier in this repository covers.
- **Not settled.** No polynomial-time reduction on any new class. Capacities are not known to be exactly computable in polynomial time (scaling algorithms approximate them; exact comparison needs a height bound on χ that is not available). The sign/orientation part over ℝ and ℚ, the phase over ℂ, and the Kummer classes over ℚ remain; none of them has an analytic covariant.

## Prior art

Kempf–Ness (1979) and Richardson–Slodowy (1990, real reductive groups) for minimal vectors; Hilbert–Mumford criterion; operator and tensor scaling (Garg–Gurvits–Oliveira–Wigderson; Bürgisser–Garg–Oliveira–Walter–Wigderson) for approximate capacities; Sarkisyan (1982) for orbit decidability over ℚ; CGQTZ (2306.03135) Thm 1.4 for TI_O ≤ TI. Theorem numbers of Kempf–Ness and Richardson–Slodowy were not opened; only their main statements are used.

## Open questions

1. Is the sign of χ(g₀) over ℝ (n odd) computable with a TI_ℝ oracle on polystable tensors? Equivalently, does TI_SO,ℝ reduce to TI_O,ℝ on moment-map-zero tensors?
2. Exact comparison of capacities in polynomial time for rational inputs, or a polynomial height bound on χ(g₀) in terms of the heights of T, T′.
3. Computability and complexity of p-adic capacities of 3-tensors (building optimisation), and whether finitely many explicit primes carry all of v_p(χ).
4. The Kummer classes d₁, d₂ mod ℚ^{*n}: no covariant is known.

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9, OQ 1.10, Thm 1.4). G. Kempf, L. Ness; R. W. Richardson, P. Slodowy; D. Mumford; R. A. Sarkisyan; F. Grunewald, D. Segal; A. Garg, L. Gurvits, R. Oliveira, A. Wigderson; P. Bürgisser, M. Walter. Earlier packages in this repository: TensorStructureQueriesSeeOnlyDeterminants, RigidChargeSplittingAndKummerConservation, HeightBarrierForTensorSearchOverQ, NormChainReductionForSpecialLinearTI.

Proofs: [Proof.md](Proof.md).
