# Free three-product systems are decidable

Status: **written proof, not independently audited.** Informal mathematics; no computation is used in any proof.

H_n is the problem of deciding whether a linear system over Z together with n product constraints l_i·l'_i = l''_i
(integer affine forms) has an integer solution. H_2 is decidable; H_n is undecidable for large n. This package treats
three products in the case where the six argument forms are independent coordinates on the solution lattice
("free" instances).

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Every free H_3 instance is decidable. For exact rank 2 the instance is solvable iff one of finitely many explicit H_2 instances is solvable or an explicit existential condition over Q_ℓ holds for each of finitely many primes ℓ (an integral local–global principle away from explicit fibres). | PROVED-informal, quoting strong approximation for affine quadrics in ≥ 4 variables, decidability of Q_ℓ, Dirichlet |
| Cor | pq = ψ_1, rt − uv = ψ_2 with six independent arguments (ψ_j affine in all six) is decidable | PROVED-informal |
| Cor | every free instance of the stratum with all three products in both equations is decidable, with or without a definite pencil member | PROVED-informal |
| Lemma B | fibration lemma: fibre over one argument, eliminate its partner, and choose the fibre value of the form g·P with P a Dirichlet prime; rank-4 fibres then satisfy strong approximation | PROVED-informal |
| Lemmas E, E' | the two fully degenerate sub-cases (rt = uv, pq = λt; a_1b_1 = c_1a_3b_3, a_2b_2 = c_2a_3b_3) satisfy an elementary local–global principle, proved by the Chinese remainder theorem alone | PROVED-informal |

Consequence: a hard H_3 instance, if one exists, has a linear relation among its six arguments.

## Open questions

- H_3 instances with a linear relation among the six arguments (s ≤ 5). The fibres become affine quadrics in three
  variables, where Brauer–Manin obstructions to integral points are real (spinor exceptions). This includes every case
  whose quadratic part has rank 3.
- s = 4 with a rank-4 quadratic part (integral points on a quartic surface given by two quadrics in A⁴).
- The product × Pell stratum, and whether congruent numbers or sums of three cubes are expressible in H_3.
- The least undecidable number of products m*(H) ∈ [3, 107] (upper bound conditional on a preprint universal system).

## Credits

- J.-L. Colliot-Thélène and F. Xu (Compositio Math. 2009, arXiv:0712.1957): Brauer–Manin obstruction and strong
  approximation for integral points of homogeneous spaces, including quadrics; with the classical results of M. Eichler
  and M. Kneser on indefinite forms in at least four variables.
- J. Ax and S. Kochen; Yu. Ershov: decidability of the p-adic fields.
- F. Grunewald and D. Segal; C. L. Siegel: single quadratic equations (through the decidability of H_2).
- Builds on the packages BilinearUsesAndIsotopes and MultiplicativeComplexityThresholds and on the companion write-ups
  TwoProductSystemsDecidable (decidability of H_2), ThreeProductSystemsStrata and ThreeProductGenusOneCurves (strata of
  H_3).

See [Proof.md](Proof.md).
