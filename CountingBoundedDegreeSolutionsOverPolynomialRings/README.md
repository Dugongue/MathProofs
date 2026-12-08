# Counting bounded-degree solutions over polynomial rings

**Status: written proof, not independently audited.**

Hilbert's tenth problem over A[z] with a degree bound D (in unary) on the witnesses is equivalent to systems over A (earlier package DegreeBoundedHilbertTenthOverPolynomialRings). This package observes that the equivalence is a bijection of solution sets, and over a field an isomorphism of solution varieties, and draws the counting consequences.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Over F_q[z] (q fixed), the number of solutions of degree ≤ D is #P-complete under parsimonious reductions, for every fixed D as well; mod p it is Mod_pP-complete | PROVED |
| 2 | Forced divisibility: v_q(#solutions of degree ≤ D) ≥ ⌈((m − Σ d_i²)D + m − Σ d_i(e_i+1))/d⌉ (m unknowns, x-degrees d_i, z-degrees e_i, d = max d_i). Linear growth in D with slope (m − Σd_i²)/d when m > Σ d_i² | PROVED from Katz's theorem |
| 2.1 | Explicit Tsen–Lang: forms with m > Σ d_i² have a non-zero solution of degree ≤ max(0, ⌊(Σd_i(e_i+1) − m)/(m − Σ d_i²)⌋ + 1) | KNOWN in substance (Lang's C₂ argument) |
| 2.2 | The slope is attained for linear forms | PROVED |
| 3.1 | Over C[z]: counting connected components of the space of solutions of degree ≤ D is FPSPACE-complete; connectedness PSPACE-complete | PROVED from KNOWN (Bürgisser–Scheiblechner, Scheiblechner) |
| 3.2 | Counting irreducible components: in FPSPACE, #P-hard (parsimonious) | PROVED from KNOWN |
| 3.3 | Dimension ≥ k: NP-hard, PSPACE, AM from announced ERH | PROVED from KNOWN (Koiran) and announced ExtendedRiemannHypothesis.Statement |
| 3.4 | Component counts of a fixed system can grow like D^r (products of Pell tori) or like 2^D (Pell torus with a factorisation) | PROVED |

Known versus new: the transfer is elementary; items 3.1–3.3 are the known results for integer systems over C, transported. Item 2 is an immediate application of Katz's theorem to the coefficient system; not found stated in this form. Item 3.4 is used in the companion package HonestDefinitionsOfTheIntegersNeedExponentiallyManyComponents.

## Weakest step

The citations behind 3.1–3.3 (in particular, that the irreducible-component count of Bürgisser–Scheiblechner is in FPSPACE in the bit model, and that Koiran's AM argument uses GRH only for Dedekind zeta functions).

## Open questions

1. Is the slope in item 2 sharp for some forms of degree d ≥ 2 (e.g. diagonal forms in d² + 1 variables)?
2. Exact class of counting irreducible components (FP^CH via Chow forms?).
3. For a fixed system over F_q[z], the growth of the counts in D is the function-field analogue of counting integral points of bounded height; not studied here.

## Credits

N. Katz (divisibility of point counts, 1971); J. Ax; C. Chevalley, E. Warning; C. Tsen, S. Lang (C_i fields); P. Bürgisser, P. Scheiblechner (counting components); P. Scheiblechner (PSPACE-hardness of connectedness); P. Koiran (dimension in AM under GRH); A. Ehrenfeucht, M. Karpinski (counting zeros of cubics over F₂); R. Andrews, A. Garg, R. Oliveira, É. Schost (counting hierarchy via Chow forms); J. Denef (Pell equations over polynomial rings).
