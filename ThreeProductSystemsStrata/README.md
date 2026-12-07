# ThreeProductSystemsStrata

**Status: written proof, not independently audited.** Informal proofs, self-checked. Outside inputs: the normal form of folder BilinearUsesAndIsotopes (Lemma 1.6), decidability of H_2 (folder TwoProductSystemsDecidable), and Siegel / Grunewald–Segal for a single quadratic equation (QUOTED, not re-read). Corollary 4(a) is conditional on the preprint universal system used in folder MultiplicativeComplexityThresholds.

## Question

H_n asks whether a linear system over Z plus n constraints l·l' = l'' (integer affine forms) has an integer solution. H_1 and H_2 are decidable; H_n is undecidable for n ≥ 107 (conditional). Is H_3 decidable, and where would hardness sit?

## Results

| # | statement | status |
|---|---|---|
| Thm 1 | A **closed** instance (every product value an affine function of the arguments, exact rank e = n) reduces to finitely many H_{n−1} instances, for every n, with no fullness hypothesis | PROVED-informal |
| Cor 2 | Every exact-rank-3 instance of H_3 is decidable (any number of unknowns). H_2 is decidable using only Grunewald–Segal as outside input (Baker–Coates no longer needed) | PROVED-informal |
| Thm 3 | Closing gadget: (l'' − 1)(g − 1) = 0 pins a product value at the cost of one product. Every H_n instance of deficiency d is equivalent to a closed H_{n+d} instance (≤ H_{2n}) | PROVED-informal |
| Cor 4 | Closed H_m is undecidable for m ≥ 214. "Closed" is not a decidable class | CONDITIONAL on the preprint system |
| Ex 5 | "Closed solution sets are finite unions of lattice cosets" is false: a closed 3-product system carries the Pell orbit x² − 2y² = 1 | KILLED |
| Thm 6 | Map of H_3: e ≤ 1 and e = 3 decidable; e = 2 with a product absent from the constraints is H_2; e = 2 "product + quadric" strata decidable when the quadric is zero, definite or split binary; e = 2 "full pencil" decidable when some pencil member is definite | PROVED-informal |
| Prop 7 | The product × Pell stratum has instances (pq = r, r² − 2t² = p) with Zariski-dense integral points, infinitely many on every fibre: the size method cannot settle it | KILLED (method) |
| Prop 8, Lemma 9 | Congruent numbers: three products of exact rank 2 plus "Y ≠ 0"; for odd n every solution has 4 \| Y, so parity conditions cannot replace Y ≠ 0 | PROVED-informal |
| — | H_3 itself; product × Pell; rank-4 split quadric strata; full pencils with no definite member; congruent numbers or three cubes in H_3 | OPEN |
| — | Lowering 107 / 54 | not achieved; Thm 3 shows pinned/unpinned bookkeeping cannot help |

New frontier: **every possible source of hardness in H_3 is an exact-rank-2 instance in one of three listed strata.**

## Method

If every product equals an affine function of the arguments, the partner of the largest argument is bounded (|w| ≤ c_0/ε + 2nc_1), so one product can be fixed and linearised. The step does not iterate, because fixing a factor can free a value; the closing gadget turns that failure into an exact equivalence between deficiency and extra products.

## Open questions

1. Is the product × Pell family pq = L(r, t), r² − dt² = up + vq + w decidable? Each fibre q = κ is a single conic; the issue is the unbounded κ.
2. Are the strata with a rank-4 split quadric (pq = ψ_1, rt − uv = ψ_2) decidable, e.g. by strong approximation for isotropic quadrics?
3. Do the congruent number problem or sums of three cubes lie in H_3?
4. Is m*(H) = 3?

## Credits

Normal form and the bilinear size argument: folder BilinearUsesAndIsotopes (Lemma 1.6, Theorem 1.8(b)). Shift-and-bound for full instances and the product × Pell shape: folder TwoProductSystemsDecidable. The bounding step is a Runge-type argument and may well be known; no priority is claimed beyond the statements as given. Single quadratic equations: Siegel, Grunewald–Segal. Universal system: Z.-W. Sun (preprint).
