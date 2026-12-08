# The truncated Vojta inequality on log Calabi–Yau and log Fano strata of product systems

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz).

Status labels: PROVED / KNOWN / CONDITIONAL (on what) / OPEN.

## 0. Setting and inputs

**H_n.** A linear system over Z together with n constraints l·l' = l'' (integer affine forms), asking for an integer solution. In normal form an instance is an exact-rank-e system of e quadratic equations in s unknowns, with s ≤ 2n and e ≤ n (ThreeProductSystemsStrata, §0). The residual strata of H_3 all have e = 2 and s ∈ {4, 5, 6}.

**Announced statement.** VojtaConjecture.lean, `vojtaExplicit`. It is quoted exactly in the companion package CampanaPointsOnPlaneOrbifoldsInSixProductSystems, §0. For a smooth proper V, a canonical K, a normal-crossings D and a big A, it states that outside an explicit proper closed set:

 h_K + h_D ≤ N^{(1)}_{D,S} + ε h_A + (explicit constant),

with N^{(1)} the counting function truncated at level 1. We also use two results from the companion package: Lemma 1.1 (truncation is vacuous on integral points) and Theorem 1.2 (effective Campana degeneracy).

**Product × Pell stratum** (ThreeProductSystemsStrata, normal form): V : pq = ar + bt + c, r² − dt² = up + vq + w, with d > 0 not a square. Its closure V̄ ⊂ P⁴ is a quartic del Pezzo surface with boundary D = {pq = 0, r² = dt²}. D is a 4-cycle of lines L_{p,±}, L_{q,±}, with vertices:
- v_q := (0:1:0:0) = L_{p,+} ∩ L_{p,−};
- v_p := (1:0:0:0) = L_{q,+} ∩ L_{q,−};
- (0:0:±√d:1).

K + D = 0 (SpecialStrataOfThreeProductAndBilinearSystems, Prop. 2.1). Throughout, V̄ is assumed smooth (the generic case).

## 1. Which generic strata the Vojta family can decide at all

**Theorem 1.1. PROVED, modulo the cited canonical bundle formula.**

Let U ⊂ A^s be cut out by e quadrics, with normal closure X ⊂ P^s, complete-intersection closure, and reduced boundary D = (X ∩ H_∞)_red.
- (a) κ̄(U) ≤ κ(X, K_X + D) and K_X + D ≤ (2e − s)H. Hence κ̄(U) ≤ 0 when 2e ≤ s, and κ̄(U) = −∞ when 2e < s.
- (b) Suppose 2e ≤ s and the pair (X, D) is log canonical (true for smooth X meeting H_∞ in a smooth or normal-crossings divisor). Then U admits no fibration, onto a base of any dimension, whose Campana orbifold base is of general type.
- (c) Consequently, under the same hypotheses, nothing in the announced Vojta family gives a height bound on a Zariski-open subset of U, used either directly or through a fibration. This covers abc via orbifold Mordell, the truncated inequality via Theorem 1.2 of the companion, and log Lang–Vojta.

*Proof.*

(a) On a log resolution μ : Y → X, with D_Y = μ^{-1}(D)_red:
- K_Y + D_Y = μ^*(K_X + D) + Σ a_E E − Σ b_E E with a_E, b_E ≥ 0, the b_E coming only from non-log-canonical centres;
- adding effective μ-exceptional divisors does not change the number of sections of a pullback, and subtracting can only lower it.

So κ̄(U) = κ(Y, K_Y + D_Y) ≤ κ(X, K_X + D). Adjunction for a complete intersection of e quadrics in P^s gives K_X = (2e − s − 1)H, and D_red ≤ H.

(b) Suppose f : U ⇢ B is a fibration whose orbifold base (B', Δ_f), on a neat model, is of general type.
- Choose Γ ∈ |−k(K_X + D)| general when 2e < s (H is ample, so Bertini gives (X, D + Γ/k) log canonical); take Γ = 0 when 2e = s. Then K_X + D + Γ/k ∼_Q 0.
- Pull back to a model where f is a morphism f' : X' → B'. This gives an lc-trivial (sub-)fibration. The canonical bundle formula (Ambro 2004; Fujino–Gongyo 2014 for the lc case) reads K_{X'} + Θ ∼_Q f'^*(K_{B'} + B_Θ + M), with M pseudo-effective (b-nef) and B_Θ the discriminant.
- Compare coefficients. At a prime divisor P ⊂ B', every non-boundary component G of f'^*P that is not μ-exceptional has multiplicity ≥ m_P (Campana's inf-multiplicity) and coefficient ≥ 0 in Θ. So lct ≤ 1/m_P and the coefficient of B_Θ at P is ≥ 1 − 1/m_P. A P all of whose components lie in the boundary has B_Θ-coefficient 1. Hence Δ_f ≤ B_Θ.
- Then K_{B'} + Δ_f ≤ K_{B'} + B_Θ ≡ −M. Bigness of K_{B'} + Δ_f would make −M big, which is impossible for M pseudo-effective.

(c) Applied to (X, D) itself, the inequality h_{K+D} ≤ ε h_A + O(1) holds trivially for every point, since K + D is not big. Applied through a fibration, it needs a general-type base, excluded by (b). Applied to (X, D + E) for an auxiliary divisor E, it constrains only the points whose E-values have small radical (§2); it bounds nothing on an open set unless such a constraint is imposed. □

**Corollary 1.2 (exact generic boundary).** Among generic strata (smooth closure, normal crossings at infinity), the announced Vojta family decides integral points only on strata with **2e > s** (log general type, as in the package IntegralPointsInManyUnknownsUnderAnnouncedLangVojta), together with the recursion through their explicit exceptional sets. For H_3:
- the residual strata have (e, s) = (2, 4), (2, 5), (2, 6), i.e. log Calabi–Yau surfaces, log Fano threefolds and log Fano fourfolds;
- none is decided.

This answers, for the generic 3- and 4-dimensional strata, open question 1 of OrbifoldFibrationsOfThreeProductSurfaces. No general-type orbifold fibration exists, with divisible or non-divisible multiplicities, over a base of any dimension. The degenerate (non-lc) members are not covered. CONDITIONAL only through the cited canonical bundle formula.

**Corollary 1.3.** 3 ≤ m*(H) ≤ 99 is unchanged by the whole announced Vojta / Bombieri–Lang family. Conditionally on all announced statements, a decided H_n class must contain either a stratum with 2e > s or a Campana gadget: an extra fibration with non-divisible multiple fibres, as in the companion package (six products).

## 2. The log Calabi–Yau residue: a radical inequality

On the log Calabi–Yau stratum the truncated inequality gives no decision but does give a constraint. This is its exact content there.

**Construction.** Let E_p, E_q be the closures in V̄ of {p = 0} ∩ V and {q = 0} ∩ V.
- E_p is a conic (the fibre p = 0 of the conic bundle p = const), with E_p ≡ −K − L_{p,+} − L_{p,−} and E_p² = 0. Its only point at infinity is the vertex v_q, where it meets L_{p,+} and L_{p,−} transversally.
- Symmetrically for E_q at v_p.
- E_p + E_q ≡ −2K − D ≡ −K.

D + E_p + E_q is not normal crossings at v_p and v_q (three branches each). Blow both up: π : X' → V̄.
- D' := π^{-1}(D)_red is a 6-cycle (the two exceptional curves E_1, E_2 join it). Blowing up nodes of the boundary keeps K' + D' = π^*(K + D) = 0.
- The strict transforms Ẽ_p = π^*E_p − E_1 and Ẽ_q = π^*E_q − E_2 meet D' transversally at one point each, away from the nodes. So D' + Ẽ_p + Ẽ_q has normal crossings.
- Ẽ_p + Ẽ_q ≡ −K', with (−K')² = 2 > 0 and −K' effective, hence big.

**Theorem 2.1. CONDITIONAL on VojtaConjecture.lean (`vojtaExplicit`).** For every ε > 0 there are an explicit curve Z_ε ⊂ V and an explicit C_ε such that every integral point (p, q, r, t) ∈ V(Z) ∖ Z_ε satisfies

 log max(|r|, |t|, min(|p|, |q|)) ≤ log rad(pq) + ε log max(|p|, |q|, |r|, |t|) + C_ε.

*Proof.* Apply the inequality to (X', K', D' + Ẽ_p + Ẽ_q, A) with A ample, S = ∅.
- **Left side.** h_{K'+D'} = O(1) (linear equivalence to 0, X' rational). So the left side is h_{−K'}(P) + O(1). Also h_{−K'} = h_{O(1)} − h_{E_1} − h_{E_2} + O(1). For integral P, h_{E_i}(P) is the archimedean proximity to the vertex. That proximity is log⁺(|q|/max(|p|, |r|, |t|, 1)) at v_q and symmetrically at v_p. This turns h_{−K'}(P) into log max(|r|, |t|, min(|p|, |q|)) + O(1).
- **Right side.** At a finite prime ℓ, integrality gives l_{D'}(P, ℓ) = 0. For ℓ not dividing the modulus, l_{Ẽ_p}(P, ℓ) = v_ℓ(p) log ℓ, and similarly for q. So N^{(1)} ≤ log rad(pq) + log N.
- **Conclusion.** Use h_A ≤ c·log max + O(1) and rescale ε. □

**Consistency check 2.2. PROVED.**
- The family (p, q, r, t) = (1, x_j, x_j, y_j) with x_j² − 2y_j² = 1 lies on V for pq = r, r² − 2t² = p (ThreeProductSystemsStrata, Prop. 7). It lies on the curve p = 1, which has small coefficients and is therefore in the Lean exceptional set. Even off Z_ε the inequality would read x_j ≪ rad(x_j)^{1+ε}. That already follows from abc: rad(x_j² · 2y_j²) ≥ x_j^{2−ε} and rad(y_j) ≤ y_j < x_j give rad(x_j) ≫ x_j^{1−ε}. No conflict.
- The Zariski density of V(Z) (Prop. 7 there) is compatible: Theorem 2.1 imposes a radical condition, not finiteness.

What Theorem 2.1 adds beyond abc. On a single fibre q = κ, abc over Q(√d), applied to the unit relation behind the Pell orbit, gives the inequality with a constant depending on κ, growing like log|κ| rather than log rad κ. Theorem 2.1 is uniform over all fibres, at the cost of the exceptional curve Z_ε. We did not find a derivation of the uniform version from abc alone.

**Corollary 2.3 (Campana conditions on both product factors). CONDITIONAL on VojtaConjecture.lean (`vojtaExplicit`).** Fix m ≥ 2. The integral points of V with p and q both nonzero and m-full lie in an explicit curve Z or have explicitly bounded height. The orbifold (X', D' + (1 − 1/m)(Ẽ_p + Ẽ_q)) has K' + D' + (1 − 1/m)(Ẽ_p + Ẽ_q) ≡ (1 − 1/m)(−K'), which is big; apply Theorem 1.2 of the companion package.
- **Realisation.** p = (c_1d_1)²d_1 and q = (c_2d_2)²d_2 cost 3 products each, so the class is inside H_9.
- **Not reached by orbifold Mordell.**
  - Ẽ_p is a fibre of the p-conic bundle, which has its boundary fibre at λ = ∞ (weight 1) and Ẽ_p at λ = 0 (weight 1/2). It has no multiple fibres, because the quadratic part r² − dt² of every member is non-degenerate. Total 3/2 < 2.
  - The same holds for the q-bundle.
  - For any other conic bundle, Ẽ_p and Ẽ_q are horizontal and the base is that of OrbifoldFibrationsOfThreeProductSurfaces, Result 2, which is not of general type.
  - So the decision uses the two-dimensional truncated inequality essentially.

**Remark 2.4 (one factor only: untouched).** With a Campana condition on p alone the divisor is K' + D' + (1 − 1/m)Ẽ_p. Here Ẽ_p² = −1 and π^*E_p is a fibre class, so the divisor is not big. Indeed the curve p = 1 carries infinitely many solutions, and so do further fibres p = κ for which the Pell congruence conditions can be met. No conclusion is possible.

**Remark 2.5 (perfect squares: log Lang–Vojta suffices).** p = s², q = u² (two products, inside H_5) gives integral points on the (Z/2)²-cover of V branched along Ẽ_p + Ẽ_q (and boundary). This cover has K + D = pullback of ½(−K'), which is big, so it is of log general type. It is therefore decided by BombieriLangHeights `LogarithmicHeights.Special` (as in PointsOffSpecialSubvarietiesDecidable), without truncation. Truncation is needed exactly for the Campana (non-divisible) version 2.3.

## 3. Self-check

- **Theorem 1.1(b):**
  - The inequality Δ_f ≤ B_Θ uses only non-exceptional components. Campana's inf over all non-boundary components can only be smaller, so the inequality goes the right way.
  - Divisors P ⊂ B' whose preimage consists only of μ-exceptional components are avoided by taking a neat model (Campana), where every such P is the image of a non-exceptional divisor. Standard, not re-proved: **weakest step 1**.
- **Smoothness of V̄ and the transversality at the vertices** are assumed (generic). Degenerate quartic del Pezzo members are not treated here (see OrbifoldFibrationsOfThreeProductSurfaces, Result 4, for surfaces).
- **Theorem 2.1.** Effectivity of Z_ε and C_ε is as in the companion: computing the Weil-function modulus N from the atlas is standard but not written out (**weakest step 2**). Z_ε is enormous (a union of all curves of tower-exponential height), so the statement is meaningful only for very large points.
- **Integral versus rational.** All points are integral along D'. The archimedean place enters only through the proximity terms computed in the proof.

## References

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (VojtaConjecture.lean; BombieriLangHeights.lean).
- F. Ambro, Shokurov's boundary property, J. Differential Geom. 67 (2004).
- O. Fujino, Y. Gongyo, On the moduli b-divisors of lc-trivial fibrations, Ann. Inst. Fourier 64 (2014).
- F. Campana, orbifolds and special varieties (Ann. Inst. Fourier 2004).
- D. Abramovich, A. Várilly-Alvarado, arXiv:1608.05651.
- S. Iitaka.
- Companion packages: CampanaPointsOnPlaneOrbifoldsInSixProductSystems, OrbifoldFibrationsOfThreeProductSurfaces, SpecialStrataOfThreeProductAndBilinearSystems, ThreeProductSystemsStrata, IntegralPointsInManyUnknownsUnderAnnouncedLangVojta, PointsOffSpecialSubvarietiesDecidable, PowerfulPellCoordinatesInProductSystems.
