# The spectral gap of a frustration-free spin chain is a computable real

**Status: written proof, not independently audited.**

## Summary

Bausch, Cubitt, Lucia and Pérez-García (arXiv:1810.01858) showed that the gapped/gapless question is undecidable for one-dimensional translation-invariant nearest-neighbour spin chains, even under the promise "gap ≥ 1 or gapless". Their chains are frustrated. This package shows the frustration is forced, at least with open boundary conditions.

Take any frustration-free open chain, in any local dimension, with an algebraic bond operator h. Its thermodynamic gap Δ(h) = inf_m gap(H_m) is a computable real with explicit modulus ‖h‖/(n−2). Every gap promise problem for such chains is therefore decidable. The gapped side is c.e. (Σ⁰₁), whereas in BCLP it is Π⁰₁-hard. Frustration-freeness at all lengths is itself decidable for each fixed d (the 1D analogue of Shiraishi 2026).

The crossover with the Palomar entry is a translation-free, open-boundary version of Hughes's optimal four-site criterion. It needs only the two end pairs to have gap above the same threshold, and the threshold 1 − 1/√2 stays sharp. These are the "frustration wall" analogue of the decidability walls in our programme (concurrence wall at Δ = 3, sharp-threshold laws): undecidable across the wall, computable with an explicit modulus on the frustration-free side.

## Main theorems

1. **(Zero-padded Knabe bound.)** Let h₁..h_N ≥ 0 with h_k² ≤ κh_k, commuting at distance ≥ 2, and H = Σh_k. If every window of n−1 consecutive bonds, truncated at the ends, has smallest nonzero eigenvalue ≥ ε, then H² ≥ ((n−1)ε − κ)/(n−2) · H. No translation invariance or boundary terms are needed.
2. **(Computability.)** For translation-invariant h with algebraic entries, e_n − ‖h‖/(n−2) ≤ Δ(h) ≤ e_n, where e_n = min_{k≤n} gap(H_k). So Δ is computable uniformly in (d, h). Δ > 0 iff ∃n: (n−1)e_n > ‖h‖, which is c.e. Every promise problem "Δ ≤ a or Δ ≥ b" (a < b rational) is decidable.
3. **(FF at all lengths.)** For each d there is L(d) with: FF at all lengths ⇔ FF at length L(d). Decidable for fixed d, non-uniformly.
4. **(Sharp open-chain four-site criterion.)** Let h_k be projections commuting at distance ≥ 2. Suppose every interior triple has gap ≥ ε₄ and the two end pairs have gap ≥ ε₃, with ε = min(ε₃, ε₄, 1) > 1 − 1/√2. Then H² ≥ 3c*(ε)H with c*(ε) = (3 − √(16(1−ε)²+1))/8. The threshold is sharp: the Heisenberg chain has ε₄ = 1 − 1/√2, ε₃ = ½ and is gapless.

## Relation to the Palomar entry and the literature

- **Palomar entry PALOMAR-2026-12-04-000078 (v2)**, T. B. Hughes, "Optimal Four-Site Spectral Gap Threshold for Frustration-Free Spin Rings and Non-Regular Lattice Bounds", source repository mathdiscoveries/optimal-frustration-free-gap-thresholds, commit 9f57b00. We use the Lean-verified local inequality `FrustrationFreeGaps.optimal_four_site_local_sharp_bound` and `heisenbergOpenFour_hasExactSpectralGap`. We checked the Lean statements: `IsOrthoProj` is Hermitian idempotent, and `HasOperatorGap H γ` is H² − γH ⪰ 0. The entry carries no RH-type or other unproved hypothesis. Its ring theorems need m ≥ 5. Our Theorem 4 is the open-chain, end-pair analogue, which is not in the entry. Lemma 4 generalises the entry's `two_projector_weighted_posSemidef`, and we give a self-contained proof.
- Knabe, J. Stat. Phys. 52 (1988): the threshold 1/(n−1). Gosset–Mozgunov, J. Math. Phys. 57 (2016): threshold 6/(n(n+1)) for rings, and the Heisenberg lower bound 1 − cos(π/n).
- Bausch–Cubitt–Lucia–Pérez-García, PRX 10 (2020): 1D undecidability (frustrated). Cubitt–Pérez-García–Wolf: 2D.
- Bravyi–Gosset, J. Math. Phys. 56 (2015): complete classification for frustration-free qubit chains (d = 2).
- Shiraishi, arXiv:2611.07337: frustration-freeness is decidable for fixed d in 2D (open boundary), with uncomputable cutoff. Theorem 3 is the 1D analogue by the same Hilbert-basis argument.
- That a finite-size criterion makes the frustration-free gapped side semi-decidable is plausibly known to specialists. We found no statement of the computable-real form with explicit modulus, nor of the promise-decidability contrast with BCLP.

## Results

| Statement | Status |
|---|---|
| Zero-padded Knabe bound for open chains, general κ, no TI (Thm 1) | PROVED |
| Δ(h) computable with modulus ‖h‖/(n−2), uniformly in d (Thm 2) | PROVED |
| Gapped side Σ⁰₁, gapless side Π⁰₁; all promise gap problems decidable (Cor 2.1–2.2) | PROVED |
| FF at all lengths decidable for each fixed d, non-uniformly (Thm 3) | PROVED |
| Open-chain four-site criterion with end-pair condition, threshold 1 − 1/√2 sharp (Thm 4, Prop 5) | PROVED (uses Palomar entry 000078 as named input) |
| Is Δ(h) > 0 decidable (not merely c.e.) for FF open chains, d ≥ 3? | OPEN |
| Is the periodic-ring gap computable? Here open-chain certificates are not complete, because of edge modes. | OPEN |
| Optimal n-site threshold equals 1 − cos(π/n) for n ≥ 5 (true for n = 3, 4) | OPEN |

## Open questions

1. Decidability of Δ > 0 for frustration-free open chains with d ≥ 3. This means either an algorithm, or a frustration-free history-state construction where halting gives a uniform gap. A natural candidate is a clock that stops after the halt.
2. Ring gap: is inf over large m of the ring gap computable for frustration-free TI chains? It is Σ⁰₂ a priori.
3. Is the sharp n-site local threshold 1 − cos(π/n) for every n? The Heisenberg chain shows it is at least that. Knabe (n = 3) and Hughes (n = 4) attain it.
4. Two dimensions: do Lemm–Mozgunov-type finite-size criteria make the 2D frustration-free open-boundary gap computable? That would contrast with Cubitt–Pérez-García–Wolf.
5. Can the end-pair condition in Theorem 4 be dropped for translation-invariant chains?

## Score

5.5/10. It is a clean, citable contrast with BCLP (frustration is necessary for 1D gap undecidability on open chains), and it gives a computable gap with explicit modulus. The core mechanism, though, is Knabe's 1988 argument. Proposed Top-40 rank about 37.

## Credits

Palomar entry PALOMAR-2026-12-04-000078 by T. B. Hughes (Lean). Knabe; Gosset–Mozgunov; Bausch–Cubitt–Lucia–Pérez-García; Bravyi–Gosset; Shiraishi; Halmos.
