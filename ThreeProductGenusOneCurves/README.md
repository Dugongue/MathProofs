# ThreeProductGenusOneCurves

**Status: written proof, not independently audited.** Informal proofs, self-checked, no computation. Outside inputs:
the normal form of folder BilinearUsesAndIsotopes, decidability of H_2 (folder TwoProductSystemsDecidable), standard
facts on intersections of two quadrics and on congruent-number curves, and the Lind–Reichardt curve (all QUOTED).

## Question

H_3 asks whether a linear system over Z plus three product constraints l·l' = l'' has an integer solution. Folder
ThreeProductSystemsStrata reduced all possible hardness to the exact-rank-2 strata, where the instance is two
quadratic equations whose quadratic parts lie in the span of three products. Which of these strata are decidable, and
can the congruent-number problem be placed in H_3?

## Results

| # | statement | status |
|---|---|---|
| Thm 1 | If the pencil of an exact-rank-2 instance contains two independent members whose quadratic parts are products of rational linear forms, the instance is an H_2 instance | PROVED-informal |
| Cor 2 | Closes the rank-1 degenerate strata, the "ρ = 2, rank 1" stratum and the split stratum for every ρ (earlier proof needed ρ = 2); a pencil member with zero quadratic part also gives H_2 | PROVED-informal |
| Thm 3 | If a smooth intersection of two quadrics C ⊂ P³ has its pencil inside the span of three rational products ℓ_iℓ'_i, then every point of C on each of the six planes ℓ = 0 is rational. In particular C(Q) ≠ ∅ | PROVED-informal |
| Cor 4 | The four "Y = 0" solutions of the three-product congruent-number system are exactly the points Theorem 3 forces | PROVED-informal |
| Cor 5 | A 2-covering of the congruent-number curve E_n whose class is not a torsion class can be a three-product curve only if n is congruent. The 2-covering route to "congruent numbers ∈ H_3" (replace Y ≠ 0 by a parity condition on a primitive point) cannot be made uniform | PROVED-informal; route KILLED |
| Cor 6 | The Lind–Reichardt curve u_0u_2 = u_1², 2u_3² = u_2² − 17u_0² is not a three-product curve in any rational coordinates | PROVED-informal |
| Cor 7 | Homogeneous three-product systems in ≥ 4 unknowns always have primitive integer solutions (all products vanish on a rational subspace), so nonvanishing conditions must exclude that subspace. (Corrected: an earlier claim that they can only be inequations, never congruences, was too strong; 2-descent congruences can exclude it, see CongruentNumbersInsideThreeProductSystems Rem 6.2) | PROVED-informal; corrected |
| §3 | Product × Pell stratum with conic free of p, q ≡ "does a shifted Pell-type recurrence have a term with a divisor in given residue classes" | reformulation; OPEN |
| — | H_3 itself; product × Pell; Q̄ of rank 3 or 4 (e.g. pq = ψ_1, rt − uv = ψ_2); full pencils with no definite member and < 2 rational-product members; congruent numbers or three cubes in H_3; m*(H) ≥ 4 | OPEN |

## Method

A quadratic equation whose quadratic part factors over Q costs exactly one product, so pencils are measured by how
many rational products their members need. For curves: on a plane ℓ_1 = 0 the first product dies, the remaining two
products are forced to vanish (the coefficient minor is invertible, else the curve lies in a plane pair), and three
rational planes meet in a rational point unless they share a line, which the curve cannot contain.

## Open questions

1. Is the rank-4 stratum pq = ψ_1, rt − uv = ψ_2 decidable (e.g. via strong approximation for the split quaternary form)?
2. Is the product × Pell stratum decidable? Its simplest sub-case is the recurrence divisor question of §3.
3. Do congruent numbers lie in H_3 by a route other than homogeneous models of 2-coverings?
4. Which smooth genus-one quartic curves with rational points are three-product curves? (Theorem 3 gives the necessary
   condition: six rational planes each cutting the curve in rational points only.)

## Credits

Normal form: folder BilinearUsesAndIsotopes. H_2 decidability: folder TwoProductSystemsDecidable. Strata map and the
congruent-number system: folder ThreeProductSystemsStrata. Classical inputs: Lind and Reichardt (the curve
2y² = x⁴ − 17); standard 2-descent for y² = x³ − n²x. Background on pencils of quadrics: O. Wittenberg (LNM 1901);
T. Browning, L. Matthiesen, A. Skorobogatov (Ann. of Math. 2014). Theorem 3 is elementary and may be known; no
priority is claimed beyond the statements as given.
