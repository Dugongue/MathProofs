# ProductSystemsExactRankReduction

**Status: written proof, not independently audited.**

H_n asks whether a linear system over Z together with n constraints l·l′ = l″ (l, l′, l″ integer affine forms) has an integer solution. This package re-proves and strengthens "two products are decidable", classifies three-product systems by exact rank, and closes the first open case of the fixed-shape band.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | Every H_n instance is a finite disjunction of instances on lattice cosets with injective argument map and e ≤ n exact relations among the products | PROVED |
| Lemma 2.1 | If all n products are individually affine in the unknowns (exact rank n, injective argument map), the instance reduces to finitely many H_{n−1} instances. No independence ("fullness") of the arguments is needed | PROVED |
| Thm 3.1 | H_1 is decidable, elementarily | PROVED |
| Thm 3.2 | **H_2 is decidable.** The only deep input is the decidability of one quadratic equation (Siegel 1972; Grunewald–Segal 1981); Baker–Coates is no longer used | PROVED (given the classical theorem) |
| Audit | The earlier package TwoProductSystemsDecidable is correct in its main theorem; its use of Baker–Coates and a sketched two-quadrics classification are now unnecessary; its curve classification sentence (Thm 5) is only sketched | verdict |
| Thm 4.1 | H_3 disjuncts of exact rank 0, 1, 3, and of rank 2 with a free direction of support 1, are decidable | PROVED |
| Prop 4.2 | H_3 is decidable iff the residual class R_3 (rank 2, free direction of support ≥ 2: pairs of quadrics in ≤ 6 unknowns) is. R_3 contains integral points on all Weierstrass cubics and quartics y² = x⁴ + … (decidable) and the "product × Pell" systems (open) | PROVED (reduction); R_3 OPEN |
| Thm 5.1 | At fixed shape with k ≤ 2n (k = unknowns minus linear equations), every instance outside a proper Zariski-closed set has exact rank n and so reduces to H_{n−1} | PROVED |
| Cor 5.2 | **n = 3: the band k ∈ {5, 6} is closed; H_3 is generically decidable at every shape** (k ≥ 7 from ProductSystemsFixedShapeBand, Thm 2.4) | PROVED (k ≥ 7 part quoted from that package) |
| Cor 5.3 | If H_{n−1} is decidable then H_n is generically decidable at every shape; at the least undecidable level m*, undecidability lives on a proper Zariski-closed set at every shape | PROVED (same proviso) |
| Rem 5.5 | n = 4: the band reduces to H_3 instances; only the zero-factor branches can leave the determined class | reduction PROVED; band OPEN |

Bounds now: **3 ≤ m* ≤ 99** (upper bound conditional on a preprint universal system; see package UniversalProductCountReconciled).

## Known versus new

Known and cited: decidability of one quadratic equation (Siegel; Grunewald–Segal); Baker–Coates for genus 1 (examples only). The size argument behind Lemma 2.1 is elementary and familiar from olympiad systems such as ab = c + d, cd = a + b; we found no statement of Lemma 2.1, of the exact-rank decomposition, or of the band closure in the literature we searched, but claim no priority for the size step.

## Weakest step

Corollaries 5.2–5.3 for k ≥ 2n + 1 rely on Theorem 2.4 of ProductSystemsFixedShapeBand (integral Hasse principle by fibration and Ekedahl's sieve), itself a written, internally checked but unaudited proof. Theorem 3.2 relies on the quoted decidability of one quadratic equation.

## Open questions

1. Decide R_3, starting with the product × Pell systems pq = λ(r, t), r² − 2t² = λ′(p, q).
2. For n = 4, decide the zero-factor branches of Remark 5.5 (H_3 instances with one free direction).
3. Is there a recognised open problem (sums of three cubes, congruent numbers) inside H_3?

## Credits

C. L. Siegel; F. Grunewald and D. Segal; A. Baker and J. Coates. The exact-rank framework refines Lemma 1.6 of the package BilinearUsesAndIsotopes; the band and Theorem 2.4 are from ProductSystemsFixedShapeBand; the two-product theorem was first stated in TwoProductSystemsDecidable.
