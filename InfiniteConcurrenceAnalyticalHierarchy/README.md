# Infinite concurrence and the analytical hierarchy

**Status: informal, not independently audited.** Full proofs in [Proof.md](Proof.md); cited
inputs used as black boxes are listed there (§7).

The concurrence-degree dichotomy (RealisabilityRecognitionDichotomy `f85aaa9`,
ConcurrenceDegreeMasterTheorem `aa09927`) locates the undecidability of *finite* point–line
realisability at the first concurrence: point-degree `Δ ≤ 2` decidable, `Δ ≥ 3` equivalent to
Hilbert's tenth problem over the field. This package asks the same question for *infinite*
configurations, either computable or finitely presented as periodic chains of a finite gadget,
and determines the level in the analytical hierarchy on both sides of the wall.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Transfer theorem.** For every field `k`, realisability of periodic chains over `k` is many-one equivalent, by reductions independent of `k`, to `H10(k^ℕ, σ)` (polynomial difference equations solved in sequences). Uses weak-realisation von Staudt gadgets, shown total (valid for all coordinate values, over every field, finite fields included), and perspectivity transport between layers. | proved |
| 2 | **Below the wall.** For `Δ ≤ 2` and any infinite field, realisability of a countable system is a combinatorial criterion (resolution of double pairs), independent of the field, of finite character (`Π⁰₁` for computable systems) and decidable for periodic chains. | proved |
| 3 | **At the wall.** For `Δ ≥ 3`: periodic chains over `ℝ`, `ℚ`, `ℝ_alg` are `Σ¹₁`-complete (complement `Π¹₁`-complete, not hyperarithmetical); over every subfield of `ℝ` `Σ¹₁`-hard; over finite and algebraically closed fields decidable; over `ℚ_p` between `Π⁰₁` and `Σ¹₁`. Computable systems: `Σ¹₁`-complete over `ℝ`, `ℚ`; `Π⁰₁` with finite character over finite fields and uncountable algebraically closed fields. Full table in Proof.md §4. | proved (levels imported from the sequence-ring results `94e617f`, OPS for algebraically closed fields) |
| 4 | **Over ℝ the jump needs both moves.** Finite configurations over `ℝ` are decidable (`∃ℝ`-complete), periodic `Δ ≤ 2` chains are decidable, periodic `Δ ≥ 3` chains are `Σ¹₁`-complete. | proved |
| 5 | **Over ℚ: finite and periodic.** Finite degree-3 realisability over `ℚ` is `≡ H10(ℚ)`, hence undecidable and `Σ⁰₁`-complete, since `ℤ` is Diophantine in `ℚ` (Bhargava–Burungale, arXiv:2611.16130); periodic degree-3 realisability over `ℚ` is `Σ¹₁`-complete, and this does not need Bhargava–Burungale. | proved |
| 6 | **Compactness trichotomy, configuration side.** Finite character (finite fields, saturation for uncountable algebraically closed fields) caps computable systems at `Π⁰₁`; its failure over subfields of `ℝ` gives `Σ¹₁`. | proved |

**On the base packages.** They call degree-3 realisability over `ℚ` undecidable
"unconditionally". For finite configurations with `Δ ≥ 3` it is equivalent to `H10(ℚ)`
(Sturmfels 1987), and over `ℚ` the `H10` side is unconditional by Bhargava–Burungale, so the
claim holds. The only remaining gap is bounded point-degree universality at exactly 3; point-degree
4 is proved in BoundedDegreeConcurrenceUniversality `60aced4`. Result 5 adds the periodic
statement over `ℚ`, which does not need Bhargava–Burungale.

## Open questions

1. Level of periodic degree-3 realisability over `ℚ_p` (equivalently of `H10(ℚ_p^ℕ, σ)`).
2. Does `Δ = 3` exactly (every point on at most three lines) already give `Σ¹₁`-completeness over `ℝ`?
3. Level of computable-system realisability over countable algebraically closed fields such as `ℚ̄`, where finite character fails.
4. `Σ¹₁`-hardness of periodic realisability over `F_p(t)`.

## Credits

von Staudt; Sturmfels (1987); Mnëv (1988); Shor (1991); Kim–de Mesmay–Miltzow
(arXiv:2301.03221); Harel (recurring domino, 1986); Kleene; Ovchinnikov–Pogudin–Scanlon
(arXiv:1712.01412); Pogudin–Scanlon–Wibmer; Bhargava–Burungale (arXiv:2611.16130: `ℤ` is
Diophantine in `ℚ`, so `H10(ℚ)` is undecidable). Prior packages: RealisabilityRecognitionDichotomy `f85aaa9`,
ConcurrenceDegreeMasterTheorem `aa09927`, ShiftCoupledSequenceRingsExactLevels `94e617f`,
CoupledProductPrincipleForAnalyticCompleteness `ec9e764`.

Co-Authored-By: Claude Opus 5.5 &lt;noreply@anthropic.com&gt;
