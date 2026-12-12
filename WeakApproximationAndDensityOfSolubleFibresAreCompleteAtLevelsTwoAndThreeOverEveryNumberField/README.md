# Weak approximation and density of soluble fibres are complete at levels two and three over every number field

Status: written proof, not independently audited.

## Summary

Take a nice fibration X → ℙ^1 over a number field K, and consider the set of base points whose fibre has a K-point. When every fibre is everywhere locally soluble, these are exactly the fibres that satisfy the Hasse principle. For this set we determine the exact arithmetical level of every natural size and approximation property:
- Zariski density and weak approximation: Π⁰₂;
- weak weak approximation: Σ⁰₃;
- positive density: Σ⁰₃;
- prescribed Loughran–Smeets-type asymptotics: Π⁰₃.

Each level is attained, so each problem is many-one complete there, over every number field. These are the same upper bounds that hold for density and approximation of X(K) itself, so the relative problems attain them exactly. The hypotheses that the fibration method needs as input ("the Hasse-principle fibres are a Hilbert set" or "are weak-approximation dense") are therefore Π⁰₂-complete as decision problems.

## Main theorem (Theorem 3.1)

For pairs (X nice, ρ: X → ℙ^1) over any number field K, with the hard instances having all fibres over 𝔸^1(K) everywhere locally soluble:

| Property of the set of soluble fibres | Level |
|---|---|
| infinite / Zariski dense | Π⁰₂-complete |
| not thin (Hilbert set) | Π⁰₂-complete |
| dense in K_v (one fixed place) | Π⁰₂-complete |
| weak approximation | Π⁰₂-complete |
| weak weak approximation | Σ⁰₃-complete |
| positive upper density among 1, …, B | Σ⁰₃-complete |
| density d (computable d ∈ [0, 1)) | Π⁰₃-complete |
| N(B) ~ c B (log B)^{−Δ} | Π⁰₃-complete |

The proof feeds explicit c.e. sets into the realisation theorem of EveryEnumerableSetIsTheSetOfSolubleFibresOfAnEverywhereLocallySolubleFibrationOverEveryNumberField. The weak (weak) approximation case uses S_e = {s : every place where s is non-integral has index in W_e}, together with strong approximation for 𝔸^1. The density case uses 2-adic residue blocks filled on demand.

**Transfer (§4.2).** Every NO-instance is a NO-instance of the corresponding absolute problem for X(K). The YES-instances do not transfer, because of the witness coordinates.

## What changed

- The atlas row "weak approximation: ≤ Π2, hardness OPEN" (H10EveryNumberFieldDecidabilityAtlas, V9) now has a relative completion. Weak approximation and weak weak approximation of the soluble-fibre set are Π⁰₂- and Σ⁰₃-complete. The absolute row stays open.
- FixedFamiliesOfVarietiesAndMovingInvariants recorded index sets for finitely or cofinitely many soluble fibres over ℚ. Here the density, thinness, approximation and counting properties are added, over every K and with locally soluble fibres.

## Open questions

1. Hardness of Zariski density, weak approximation and weak weak approximation for X(K) itself.
2. The same table for fibrations with rationally connected generic fibre. These are expected to be decidable under Colliot-Thélène's conjecture.
3. Counting by height on ℙ^1(K).

## Credits

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale (arXiv 2612.08971). B. Poonen. J.-P. Serre (thin sets). D. Harari, J.-L. Colliot-Thélène, A. Skorobogatov, Y. Harpaz, O. Wittenberg (fibration method). D. Loughran, A. Smeets.
