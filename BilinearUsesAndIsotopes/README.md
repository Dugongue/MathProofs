# The homogeneous bilinear problem for anisotropic maps, and bounded uses of a bilinear map

**Status.** Informal written proofs, checked once by hand, not independently audited. Grunewald–Segal (1981) is quoted without having been re-read. No claim that projective solvability over Q is equivalent to Hilbert's tenth problem over Q is made here as new; that is Poonen (arXiv 0712.1782).

## Results

B : Zᵃ × Zᵇ → Zᶜ is a fixed nonzero integral bilinear map. HB(B) is the problem of solving homogeneous systems in B with designated unknowns nonzero, as in [ManinThresholdCompanions/HomogeneousBilinear.md](../ManinThresholdCompanions/HomogeneousBilinear.md). B is isotropic over Q if B(u,v) = 0 for some nonzero rational u, v.

| Statement | Status |
|---|---|
| Deciding whether B is isotropic over Q is equivalent to Hilbert's tenth problem over Q. | Proved (informal), one step on top of prior art |
| Isotropy is not decided by the completions: multiplication of Q(√13, √17) is isotropic at every place and anisotropic over Q. | Proved (informal); classical in type |
| **Square anisotropic B.** HB(B) is equivalent to Hilbert's tenth problem, with integer coefficients, over the unital division algebra that B induces (its principal isotope). | Proved (informal) |
| **Prime dimension.** Either B is isotopic to multiplication of a number field K and HB(B) is equivalent to the problem over K, or HB(B) is equivalent to Hilbert's tenth problem over Q. Both occur in dimension 3: xy − 2xˢyˢ² on the cubic field Q(ζ₇)⁺ is of the second kind. | Proved (informal) |
| min(a,b) = 1 and B anisotropic: HB(B) is equivalent to Hilbert's tenth problem over Q. | Proved (informal) |
| For square B or min(a,b) = 1: HB(B) is decidable exactly when B is isotropic. | Conditional on Hilbert's tenth problem being undecidable over every number field |
| B used k times with affine arguments: the problem lies between k·S(B) and k·R(B) integer products, S the subrank and R the rank over Q. One use is decidable for scalar-valued forms and for c = 2 real-anisotropic maps. | Proved (informal); the scalar case quotes Grunewald–Segal |
| Non-square anisotropic B with min(a,b) ≥ 2; systems with two products; a finitely generated infinite ring with decidable bilinear systems. | Open |

## Note on weight

The bounded-use problem allows linear links between left and right arguments, so it is ordinary Diophantine systems with k multiplications. Its undecidability for large k is not a strengthening of the fixed-map theorem in [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability). The substantive part is the homogeneous classification.

## Credits

Poonen (JEMS 2009) for projective solvability over Q; Siegel and Grunewald–Segal for single quadratic equations; Koymans–Pagano for the conditional centraliser obstruction; Strassen and Winograd / Hopcroft–Kerr for quoted rank values.

## Files

- [Proof.md](Proof.md)
