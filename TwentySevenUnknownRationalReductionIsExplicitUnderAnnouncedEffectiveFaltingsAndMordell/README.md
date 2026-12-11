# The 27-unknown reduction for Hilbert's tenth problem over ℚ is explicit under the announced effective Faltings and effective Mordell theorems

**Status: written proof, not independently audited.** Theorems A–D use two of Alpöge et al.'s announced theorems (named inputs: `EffectiveFaltings`, `EffectiveMordell`; statements published without proofs). They belong in the separate column "using Alpöge et al.'s announced theorems". Theorem E is unconditional.

## Summary

Z.-W. Sun proved that HTP₂₇(ℚ) is undecidable (arXiv:2610.20691v5). Our package HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns made this a many-one reduction, but one that only *exists*: its cutoff contains a constant of unknown value. That package left "an explicit reduction" open. For the same reason, the least *explicit* equation over ℚ equivalent to ¬Con(T) had 87 unknowns (ExplicitFourUnknownEquationsIndependentOfPAZFAndNF).

We locate exactly which constants are not explicit. In Sun's soundness proof there are two:
- the additive constant M_{r,0} of his aggregate trace-height Lemma 3.1, from Von Buhren's semi-effective Mordell–Lang height theorem;
- the constant of his five-contact height bound, Lemma 4.1.

Both become explicit under the announced theorems:

- **Theorem A** (using announced EffectiveFaltings). Sun's Lemma 3.1 holds with explicit M_r, M_{r,0}. The fibre of Sun's trace function is a *linear section* of E₀^{2r} in Segre coordinates, so its coefficient height is linear in h(Tr). Sun's pole argument excludes the coset alternative.
- **Theorem B** (using announced EffectiveMordell). For any five rational contacts D, h(a) ≤ C(1 + log M_{D,S}(a)) with explicit C. This is stronger than Sun's M^{24}. The proof replaces Sun's Shimura curve by the (ℤ/2)⁴ multiquadratic cover of P¹ branched at D. That cover has genus 5, and its fibre fields have discriminant at most a fixed power of M.
- **Theorem C.** An explicit many-one reduction K ≤_m HTP₂₇(ℚ).
- **Corollary D.** For every consistent r.e. T interpreting Q, an explicit G_T ∈ ℤ[x₁, …, x₂₇] with: G_T has a rational zero ⇔ T is inconsistent; T does not prove G_T unsolvable; and if T is Σ⁰₁-sound, T does not prove it solvable. In the announced-theorems column this takes the explicit count from 87 to 27.
- **Theorem E** (unconditional; answers the ternary Goldbach question). All prime-number inputs of Sun's construction enter only completeness: the 21-term polynomial prime pattern (Tao–Ziegler and others), and Faltings' theorem in Lemma 5.2. By a search lemma, such inputs never affect explicitness. So a fully explicit Vinogradov theorem has no effective or explicit consequence for the 27-unknown counts. This includes E. Glazer's Lean proof of ternary Goldbach with only the three standard axioms, which rests on compiled RH and GRH for Dirichlet L-functions. The same holds for any effective prime-pattern theorem. The unconditional obstruction is purely height-theoretic.

## Comparison

| Regime | Previous best | Ours | Status |
|:--|:--|:--|:--|
| Explicit many-one reduction to HTP_n(ℚ), unconditional | not known at n = 27 | unchanged | open |
| Same, using Alpöge et al.'s announced theorems | 27, existence only | **27, explicit** | written proof |
| Explicit ℚ-equation ⇔ ¬Con(T), unconditional | 87 (27 only eventually explicit) | unchanged | — |
| Same, using Alpöge et al.'s announced theorems | 87 | **27** | written proof |
| Sun's five-contact height bound | h ≪ M^{24}, effectivity unstated | h ≪ 1 + log M, explicit, using EffectiveMordell | written proof |
| Explicit ternary Goldbach / GRH → explicit counts | question | no effect | unconditional |

The uniform-degree rows of the ℤℚ Diophantine Project's undecidability table are a different regime. Their best is 47–50; ours is 27–30 under their retained premises. Theorem C does not change them, because its degree grows with the input.

## Open questions

1. An unconditional explicit version of Sun's Lemma 3.1, that is, an effective height bound on the finite-rank trace family. An elementary route through primitive divisors of elliptic denominators breaks on cancellation in the trace to ℚ.
2. Is Sun's own Lemma 4.1 constant effective unconditionally? His proof goes through von Känel–Kret's Faltings-height bound and a Shimura-curve cover; this needs explicit models of the cover.
3. A primitive recursive cutoff in Theorem C. Ours is Ackermann-type, because the announced constants are.
4. An explicit uniform-degree family at 27 unknowns.

## Score

4/10 against the Top-40 bar. It closes the explicitness question left open for the 27-unknown reduction in the announced-theorems column, and gives a log-strength five-contact bound. It is conditional and does not move a variable count.

## Credits

- Z.-W. Sun (arXiv:2610.20691v5) for the entire 27-unknown construction.
- Z.-W. Sun and J. Xie (Hexagon 2612.00568) for the effective source.
- L. Alpöge et al. for the announced statements.
- E. Glazer for the `ternary-goldbach` repository (Lean proof, three axioms), building on H. Helfgott's proof and C. Reams's formalization.
- J. Von Buhren; R. von Känel and A. Kret; T. Tao and T. Ziegler; H. Lange and W. Ruppert; J. H. Silverman; M. Davis.
- The ℤℚ Diophantine Project contributors and J. Brox's improvements repository, for the record tables used in the comparison.
- The bbchallenge wiki, for the consistency-strength context of Corollary D.
