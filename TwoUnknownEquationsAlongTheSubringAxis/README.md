# Two-unknown equations along the subring axis ℤ ⊂ ℤ[S⁻¹] ⊂ ℚ

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used: 16 (`EffectiveMordellSharp.lean`, conjuncts `AllDegrees.Mordell` and `AllDegrees.Siegel`, with K = ℚ), combined with the subring-axis results of ScaleSetsAndTheMasterFlipLaw and PhaseDiagramOfSubringsOfQ, which no earlier crossover with the announcement used. Theorem 2(a) and Theorem 3 are unconditional. The derivations are proved.

## Question

Earlier packages showed that, given statement 16, two-unknown equations are decidable over ℤ (TwoUnknownEquationsAndMordellWeilRanks), while over ℚ they are Turing-equivalent to computing Mordell–Weil ranks (FieldUniformTwoUnknownEquationsAndRankDegrees). Where on the axis of subrings R_S = ℤ[S⁻¹] of ℚ does the change happen? The flip packages of this collection located the boundary of two other mechanisms on this axis: boxes switch at ∅ ↦ {p}, and units somewhere between finite and cofinite sets. This package places the two-unknown problem on the same axis.

Notation: D_2(R) is the set of f ∈ ℤ[x, y] with a zero in R². ℤ_(T) = {a/b : p ∤ b for p ∈ T} for a finite set T of primes. RANK is the function E ↦ rank E(ℚ).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | D_2(ℤ[S⁻¹]) is decidable for every finite S, uniformly in S | proved given 16 (genus ≥ 2 by `Mordell`; genus 1 and genus 0 with ≥ 3 places at infinity by `Siegel` or classically by Baker's method; genus 0 with ≤ 2 places classical) |
| 2(a) | RANK ≤_T D_2(ℤ_(T)) for every finite T, uniformly, with at most 2^{\|T\|}·#Sel²(E) queries | **proved, unconditional** |
| 2(b) | D_2(ℤ_(T)) ≤_T RANK. Hence D_2(ℤ_(T)) ≡_T RANK ≡_T D_2(ℚ) | proved given 16 |
| 3 | For every S ⊆ primes: S ≤_m D_1(ℤ[S⁻¹]) ≤_m D_2(ℤ[S⁻¹]) ≤_1 S′ | proved, unconditional |
| 4 | RANK computable ⇔ D_2(ℚ) decidable ⇔ D_2(ℤ_(T)) decidable for some (all) finite T. If RANK is not computable, the decidable region of D_2 contains every finite S and no cofinite S | proved given 16 |

Two lemmas are of independent use. Both are unconditional.
- **Closure lemma.** For a finitely generated Γ ⊆ E(ℚ) and finitely many primes T, the closure of Γ in ∏_{p∈T} E(ℚ_p) is a computable finite union of cosets of a product ∏_p E_{m_p}(ℚ_p). So "some γ ∈ Γ satisfies given open p-adic conditions at the primes of T" is decidable.
- **Chart lemma.** For finitely many primes T, 2^{|T|} matrices in SL₂(ℤ) make every rational point of a quartic y² = q(x) T-integral in one of the transformed models.

## The two-unknown boundary on the subring axis

| ring | D_2 | mechanism |
|---|---|---|
| ℤ, ℤ[1/m] (S finite) | decidable | effective Mordell and Siegel: finitely many S-integral points, of bounded height |
| ℤ_(T) (S cofinite) | ≡_T RANK | every rational point becomes T-integral in one of finitely many charts (2(a)) |
| ℚ | ≡_T RANK | earlier packages |
| S infinite, co-infinite | between S and S′; open | — |

**Comparison with the flip laws.** In ScaleSetsAndTheMasterFlipLaw the box scale set (M2) switches at the first inverted prime, and the unit scale set (M1) is decidable for every finite U and undecidable for cofinite U with large non-inverted primes. The two-unknown problem behaves like M1, with RANK in place of "undecidable". Inverting finitely many primes keeps it decidable. Removing finitely many primes from ℚ does not make it any easier. If ranks are computable (for instance if Tate–Shafarevich groups are finite, which is not assumed here), there is no two-unknown contrast between ℤ and ℚ at all.

## Why each input is needed

- Statement 16 enters only for components of geometric genus ≥ 2, and in Theorem 1 also as a uniform substitute for Baker's method. Without it, the genus ≥ 2 part of D_2(ℤ) is not known to be decidable, so neither Theorem 1 nor 2(b) is known.
- The subring-axis framework (sandwich S ≤ P(R_S) ≤ K_S, the M1/M2 boundaries) is what Theorem 3 and Corollary 4 refine. The lower bound 2(a) is new and uses no announced statement.
- None of the 41 statements says anything about ranks or Tate–Shafarevich groups. So none of them, alone or jointly, moves the cofinite cells below RANK.

## Prior art

Siegel; Baker and Coates (effective Siegel in genus 1); Faltings; classical 2-descent (Birch–Swinnerton-Dyer, Cassels; Cremona's algorithms); Ax–Kochen and Ershov (decidability of ℚ_p); weak approximation; formal groups of elliptic curves. Earlier packages: TwoUnknownEquationsAndMordellWeilRanks, FieldUniformTwoUnknownEquationsAndRankDegrees, IntegralPointsThueMahlerAndTwoUnknownComplexity; ScaleSetsAndTheMasterFlipLaw, PhaseDiagramOfSubringsOfQ, DiophantineSetsOverSubringsOfQ.

## Open questions

1. Infinite co-infinite S: is RANK ≤_T D_2(ℤ[S⁻¹]) ⊕ S? Is D_2(ℤ[S⁻¹]) ≤_T S ⊕ RANK? The chart lemma fails, because a fixed divisor reduces to rational points modulo a positive density of primes (Chebotarev). Genus-one points with infinitely many allowed primes in the denominator are not controlled.
2. The same axis for three unknowns.
3. Number fields: the proofs extend to O_{K,S} and to semilocal rings of O_K (the chart lemma works prime by prime with the Chinese remainder theorem in O_K), giving D_2 ≡_T RANK_K there. Written here only for ℚ.

## Credits

L. Alpöge and coauthor (announced statements, December 2026). C. L. Siegel; A. Baker and J. Coates; G. Faltings; B. Birch and H. P. F. Swinnerton-Dyer; J. W. S. Cassels; J. Cremona; J. Ax, S. Kochen and Yu. Ershov. The subring-axis framework is from the packages named above.

Proofs: [Proof.md](Proof.md).
