# Gödelian configurations at concurrence three

**Status: informal, not independently audited.** Proofs in [Proof.md](Proof.md).

The concurrence-degree master theorem (`aa09927`) and the realisability dichotomy (`f85aaa9`)
put the undecidability of point–line realisability at the first concurrence (point-degree
`Δ = 3`). This package asks the logical version: for which configurations is realisability
*independent* of strong theories, can forcing change it, and how complex must realisations be?
The answer has the same wall.

## Results (`T` a consistent computably axiomatised extension of ZFC)

| # | Statement | Status |
|---|---|---|
| 1 | Over `ℝ`, `ℂ`, `ℚ_p`, `F_q`, ZFC decides the realisability of every **finite** configuration (complete decidable theories). Over every infinite field ZFC decides every **periodic** chain with `Δ ≤ 2`; over `ℂ` and `F_q` it decides every periodic chain. | proved |
| 2 | **Finite Gödel configurations over `ℚ(t)`**: an explicit finite system `C_T` with `Δ ≥ 3` that is non-realisable iff `Con(T)`; so it is non-realisable and `T` cannot prove it. Same over `ℚ`, unconditionally, since `ℤ` is Diophantine in `ℚ` (Bhargava–Burungale, arXiv:2611.16130); over `F_p(t)` non-explicit instances exist. | proved (unconditional for `ℚ(t)` and for `ℚ`) |
| 3 | **Periodic Gödel configurations over `ℝ`, unconditional, both polarities**: gadgets `G_T^±` with `Real_ℝ(G_T^+) ⟺ Con(T)` and `Real_ℝ(G_T^-) ⟺ ¬Con(T)`. `G_T^+` is realisable but `T` cannot prove it; `G_T^-` is not realisable but `T` cannot prove it. Same over `ℚ`. | proved |
| 4 | **Provability wall over ℝ**: ZFC decides all finite configurations and all periodic `Δ ≤ 2` chains, but not all periodic `Δ ≥ 3` chains. | proved |
| 5 | **No forcing independence**: realisability of computable or periodic systems over `ℝ`, `ℚ` and computable fields is `Σ¹₁`, hence absolute (Mostowski) between `V`, `L` and forcing extensions. | proved |
| 6 | **Witness complexity**: a periodic `Δ ≥ 3` chain realisable over `ℚ` with no hyperarithmetical realisation; every realisable chain has a realisation computable from `O` and one with `ω₁^x = ω₁^CK`; the realisation degrees of the compiled chains are exactly the degrees computing a path of the coded tree; below the wall (no double pairs) computable rational realisations exist. | proved |

## Open questions

1. A natural (non-Gödel) independent periodic real configuration, e.g. through well-ordering statements on the `Π¹₁` side.
2. Supremum of ranks of `T`-provably non-realisable periodic chains versus the proof-theoretic ordinal of `T`.
3. Explicit `Con(T)`-configurations over `F_p(t)`; periodic level over `ℚ(t)` and `ℚ_p`.

## Credits

Gödel; DPRM; Denef (1978); Pheidas (1991); Videla (1994); Tarski; Ax–Kochen; Ershov;
Ovchinnikov–Pogudin–Scanlon (arXiv:1712.01412); Mostowski; Kleene; Gandy; von Staudt;
Bhargava–Burungale (arXiv:2611.16130: `ℤ` is Diophantine in `ℚ`, so `H10(ℚ)` is undecidable). Prior packages:
InfiniteConcurrenceAnalyticalHierarchy `fd386c0`, ShiftCoupledSequenceRingsExactLevels
`94e617f`, ConcurrenceDegreeMasterTheorem `aa09927`, RealisabilityRecognitionDichotomy
`f85aaa9`, InstanceProfilesOfUndecidableProblems `c925d8f`, LogicalFormOfDecidabilityQuestions
`22a2e12`.

Co-Authored-By: Claude Opus 5.5 &lt;noreply@anthropic.com&gt;
