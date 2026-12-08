# Random-shape Manin systems: generic decidability outside a window

Status: written proof, not independently audited.

This package treats Manin's bilinear problem when the shape of the system (numbers of left unknowns, right unknowns and rows) is part of the random input. The shape law is arbitrary. The coefficients are i.i.d. from a fixed balanced law on Z with ν(0), ν(1) > 0, and the right sides are independent of the coefficients.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | If B has a unimodular slice (for example B = uv or multiplication in an order), then Pr[solvable] ≥ 1 − (1 − c_ν)^{r_L⌊r_R/(s+1)⌋} for every right side, where c_ν > 0 is a universal surjectivity constant. A solution is found in polynomial time. | PROVED from KNOWN (Nguyen–Wood) |
| 1.2 | Any primitive B with bounded coefficients: the same conclusion with probability ≥ 1 − 2P_0^{ps}(1 − ε)^{r_R}. | PROVED |
| 2.1 | Pr[solvable mod Q] ≤ Q^{m r_L + n r_R} β_Q^{ps}, with an exhaustive mod-Q certificate of unsolvability. | PROVED |
| 3.1 | QBLIN(B) is generically decidable in every such model, provided the shape law gives vanishing mass to a window. For B = uv with uniform coefficients of large height, the window is max(r_L, r_R) ≲ s ≲ r_L + r_R, the same middle band as at fixed shape. | PROVED from KNOWN |
| §4 | Inside the window: generic decidability or Rybalov-type generic undecidability. | OPEN |

## Which encodings

**Covered:** any shape law, possibly depending on the size, with i.i.d. coefficients from a fixed balanced law.

**Not covered:**
- fixed-length uniform strings with self-delimiting integers, where coefficients are dependent;
- sparse laws whose density of nonzero coefficients tends to 0;
- the fixed-shape height-box model, which has its own package.

## Known versus new

Known:
- the surjectivity universality theorem of Nguyen and Wood;
- first-moment bounds of the kind used in the bounded threshold package.

Not found in the literature: the application to Manin systems and the identification of the window with the fixed-shape middle band.

## Weakest step

The uniform positivity c_ν > 0 rests on the Nguyen–Wood limit theorem, restated and not re-derived.

## Open questions

1. Is QBLIN(uv) generically decidable for shape laws concentrated in the window?
2. Can a Rybalov-type amplification be built for a natural encoding? With i.i.d. coefficients, neutral rows are exponentially rare.
3. Is there an average-polynomial-time algorithm (Levin) on the overdetermined side? The certificate given here is exponential in r_L + r_R.

## Credits

H. H. Nguyen and M. M. Wood. Generic-case complexity: Kapovich, Myasnikov, Schupp, Shpilrain; A. N. Rybalov. Repository packages: RandomBoundedBilinearSystemsSharpThreshold, GenericDecidabilityOfManinSystemsAtFixedShape, BandsOfRandomRankOneBilinearSystems.
