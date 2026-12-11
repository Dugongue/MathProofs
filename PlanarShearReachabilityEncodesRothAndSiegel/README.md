# Planar shear reachability encodes effective Roth and Siegel

Status: informal, not independently audited. All theorems are proved in full in `Proof.md`. The barrier statements (Corollaries 1.1 and 2.2) are reductions. Their force rests on the cited state of the art for effective Roth and for integral points on curves, cited by name, not opened.

## The question

Goel (Hexagon 2612.00955, Question 8.1(4)) asks whether MR_m, m ≥ 2, is decidable for a non-diagonalizable M ∈ ℚ^{2×2} with arbitrary semialgebraic targets. Karimov, Kelmendi, Ouaknine and Worrell (arXiv 2403.06515) remark that decidability in dimension d would solve Diophantine equations in d − 1 variables, "very difficult already for d = 3".

The companion package UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets (this release) locates the planar shear exactly. For J = [[1, 1], [0, 1]] with the fixed target {X = 0} ∪ {X = 1} and a varying semialgebraic source, MR_2 is many-one equivalent to SA-INT(2): does a given semialgebraic subset of ℝ² contain an integer point? This package gives the dual statement, with the source fixed and the target varying. It then names the arithmetic problems that sit inside: effective Roth at every exponent, and integral points on plane curves (Siegel). Each is reached with a single fixed source ray, and for curves with algebraic targets only.

  J^n(a, b) = (a + nb, b),  S_0 := {(0, t) : t > 0} (a fixed open ray).

## Main results

**Theorem 0 (fixed source, varying targets).** For every semialgebraic T_1, T_2 ⊆ ℝ², OMR_2(J, S_0; T_1, T_2) holds if and only if the computable semialgebraic set

  E(T_1, T_2) := {(n_1, n_2) ∈ ℝ² : 0 ≤ n_1 < n_2, ∃ t > 0 : (n_1 t, t) ∈ T_1, (n_2 t, t) ∈ T_2}

contains an integer point. Conversely, for every semialgebraic R ⊆ ℝ², one can compute T_1 (a line) and T_2 such that R ∩ ℤ² ≠ ∅ ⟺ OMR_2(J, S_0; T_1, T_2). So OMR_2 for one fixed matrix and one fixed source ray is many-one equivalent to SA-INT(2).

**Theorem 1 (effective Roth inside MR_m).** Let θ be an irrational real algebraic number, μ > 0 rational and m ≥ 2. There are an explicit K_0(θ, μ) and, for K ≥ K_0, an explicit semialgebraic T = T^{(m)}_{θ,μ,K} (m − 1 horizontal segments and one thin horn) such that

  MR_m(J, S_0, T) holds ⟺ there are integers k > K and l with |θk − l| < k^{−μ}.

**Corollary 1.1 (barrier).** If MR_m(J, S_0, ·) is decidable for one m ≥ 2, then for every real algebraic θ and every rational μ > 1 the finite set R(θ, μ) = {(k, l) : k ≥ 1, |θk − l| < k^{−μ}} (finite by Roth's theorem) is computable. That is effective Roth for every exponent 1 + μ > 2. For algebraic θ of degree ≥ 3 this is open. Known effective irrationality measures (Liouville; Baker; Feldman; Bennett's exponent 2.5 for 2^{1/3}) cover only exponents above some κ_eff(θ) > 2. For example, deciding MR_2(J, S_0, T^{(2)}_{2^{1/3}, 6/5, K}) for all K is beyond current technology. The effective Subspace theorem announced by Alpöge, in the form of Goel's Theorem 2.1, fixes the exponent 1/(r + t + 1) in its hypothesis, so it does not obviously reach exponents arbitrarily close to 2.

**Theorem 2 (semialgebraic curves; MR with one target).** For every semialgebraic Γ ⊂ {x ∈ ℝ^r : x_1 < … < x_r} of dimension ≤ 1, one can compute a semialgebraic T_Γ^{(m)} (m ≥ r) with

  MR_m(J, S_0, T_Γ^{(m)}) holds ⟺ Γ ∩ ℕ^r ≠ ∅.

**Theorem 2′ (algebraic targets).** For every F ∈ ℤ[X, Y], the real algebraic targets T_1 = {s = 0}, T_2 = {s = 1}, T_3 = {G_F(s, t) = 0, t ≠ 0} (G_F explicit) satisfy: OMR_3(J, S_0; T_1, T_2, T_3) holds ⟺ F has a zero (k, l) ∈ ℕ² with 1 ≤ k < l.

**Corollary 2.2 (barrier).** Decidability of MR_2(J, S_0, ·), or of OMR_3(J, S_0, ·) with algebraic targets, would decide whether an arbitrary F ∈ ℤ[X, Y] has a zero in ℤ² (Hilbert's tenth problem for plane curves). The MR_2 version would also compute the set of integral points of every plane curve over ℚ when that set is finite (algorithmic Siegel). Known algorithms cover genus 0 and genus 1 (Baker, Baker–Coates; cited by name, not opened) and special classes. For genus ≥ 2 no algorithm is known, short of an effective Mordell theorem (announced by Alpöge et al., as used in Hexagon 2612.01144; a named hypothesis here).

## Picture in the plane

| M ∈ ℚ^{2×2} | MR_1 | MR_m, 2 ≤ m < ∞ | MR_∞ |
|---|---|---|---|
| diagonalizable | decidable (AOW) | decidable (Goel 1.2, under announced effective Subspace) | decidable (Goel 1.3) |
| ±J | decidable (AOW) | ≡ SA-INT(2) (companion package; Theorem 0 here with fixed source); contains effective Roth and H10 for plane curves (Thms 1, 2, 2′) | decidable (companion package InfiniteReachabilityForRealSpectrumAndVisitCountTiers; Proof §4 here for J) |
| λJ, λ ∉ {0, ±1} | decidable (AOW) | open | decidable (same companion) |

So in the plane, the only open cell of Goel's Question 8.1(4) whose difficulty is not yet located is λJ with |λ| ≠ 1. There the visit conditions mix n with λ^n.

## Prior art and credits

- T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell, arXiv 2403.06515 (problem; d = 10 undecidability; planar halfplanes and rotations; reading time off a Jordan block).
- D. Goel, Hexagon 2612.00955, Question 8.1(4), Theorem 2.1.
- S. Almagor, J. Ouaknine, J. Worrell, STACS 2019.
- Companion packages (this release): UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets (MR_2(J) ≡ SA-INT(2) with fixed target; it also mentions Roth- and Hall-type thin regions), InfiniteReachabilityForRealSpectrumAndVisitCountTiers (MR_∞ for all planar maps), ComplexMultipleReachabilityIgnoresModulusRank.
- K. F. Roth (1955); J. Liouville; A. Baker (1964); N. I. Feldman (1971); M. A. Bennett (1997); A. Baker, J. Coates (1970); C. L. Siegel (1929). All cited by name, not opened.

## Open questions

1. λJ with |λ| ≠ 1: the step in the ratio coordinate is the fixed 1/λ and the scale grows like λ^n. Is MR_m decidable, perhaps via Baker's theory, or does it contain S-integral points on curves?
2. Can effective Roth be encoded with algebraic (Zariski-closed) targets, or is an open horn necessary? Theorem 2′ shows algebraic targets suffice for curves.
3. Is MR_2(J, S_0, ·) with a single target, not ordered, equivalent to all of SA-INT(2)? Theorem 0 needs ordered targets; Theorems 1 and 2 cover thin regions and curves.
