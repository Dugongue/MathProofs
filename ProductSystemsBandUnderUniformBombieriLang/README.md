# ProductSystemsBandUnderUniformBombieriLang

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

A product system H_n asks for integer solutions of a linear system together with n constraints ℓ_i·m_i = p_i, where ℓ_i, m_i, p_i are affine forms. After the linear part is solved, an instance of shape k becomes n such constraints on Z^k. The repository's package ProductSystemsFixedShapeBand decides generic instances for k ≤ n + 1 and k ≥ 2n + 1 and leaves the band n + 2 ≤ k ≤ 2n open; there ω_{X̄}(D) ≅ O(2n − k).

This package adds the projective side: ω_{X̄} ≅ O(2n − k − 1), and generic instances have only canonical singularities. So the solution variety is **of general type exactly for n + 1 ≤ k ≤ 2n − 2**. It then reads off what the uniform Bombieri–Lang statement announced by L. Alpöge and a coauthor (December 2026, Lean statement without proof) says there: uniform counts, degeneracy, and the exact two shapes per n that it leaves untouched.

## Results

Write B(σ) = ack(23, σ + 1) and D = k − n for the dimension of the solution variety. "Generic" means outside a proper Zariski-closed set of instance data, tested by fixed equations, as in the band package.

| # | Statement | Status |
|---|---|---|
| 1 | For generic instances, X̄ ⊂ P^k is a normal, irreducible complete intersection of n quadrics. Its singularities lie at infinity, in dimension ≤ D − 3, and are locally binomial (Gorenstein toric), hence canonical. So X is of general type ⟺ n + 1 ≤ k ≤ 2n − 2; Calabi–Yau at k = 2n − 1; Fano for k ≥ 2n | PROVED (genericity of the local forms sketched) |
| 2 | Curve shape k = n + 1 (n ≥ 3): X is a smooth curve of genus 1 + 2^{n−1}(n − 2) (= 5 for n = 3). Every generic instance has ≤ ack(23, n + 2) rational solutions, uniformly in all coefficients, and the same bound holds over every number field of degree ≤ n + 1. (Integer solutions are decidable by Runge, as the band package shows. The repository package UniformCountsOnCurveStrataOfProductSystems gives ack(23, 3n + 1) for Mordellic curve instances in the unreduced coordinates; reducing to the k = n + 1 lattice coordinates lowers this to ack(23, n + 2)) | CONDITIONAL on UniformBombieriLang.lean (`Count`) |
| 3 | General-type shapes n + 2 ≤ k ≤ 2n − 2: the rational (hence the integer) solutions of a generic instance lie in a hypersurface of degree ≤ B(k) not containing X, and on ≤ B(k) irreducible subvarieties none of which dominates a variety of general type | CONDITIONAL on UniformBombieriLang.lean (`Uniform`, `Lang`) |
| 4 | Surface shape k = n + 2, n ≥ 4: the rational solutions lie on ≤ B(n + 2) points and curves of genus ≤ 1. Finite rational counts are ≤ M(n + 2) (as defined in the companion package). The integer solutions form a finite set plus the integral points of ≤ B(n + 2) rational curves with ≤ 2 places at infinity | CONDITIONAL (`Lang`; Siegel for the integral part) |
| 5 | Untouched by uniform Bombieri–Lang: exactly k ∈ {2n − 1, 2n} (projective Calabi–Yau and log Calabi–Yau), for every n, plus the non-generic instances. For n = 3 this is the whole band {5, 6}. The band splits into n − 3 general-type shapes and 2 untouched shapes | PROVED (from 1) |
| 6 | Combined with the logarithmic heights statement: generic instances at k = n + 2, n ≥ 3, are affine surfaces of log general type. Their boundary is 2^n lines whose dual graph is the n-cube, nodal, with K + D = O(n − 2). So generic H_n at k = n + 2 is decidable. For n = 3 (a K3 surface minus a cube of eight lines) this gives a route independent of the decidability of H_2; generic H_3 instances are also closed of exact rank 3, which the repository package ThreeProductSystemsStrata decides modulo its unaudited H_2 argument. For n ≥ 4 the closed-instance reduction lands in H_{n−1}, and the result is new | CONDITIONAL on BombieriLangHeights.lean (`LogarithmicHeights.Special`), through the repository package PointsOffSpecialSubvarietiesDecidable, Result 3 |
| 7 | Consistency: every H_n instance with Zariski-dense rational solutions has a solution variety that dominates no variety of general type. The undecidable H_n constructions (n ≥ 107, conditional) use non-generic instances. No conflict | CONDITIONAL / PROVED (comparison) |

## Known versus new

Known:
- adjunction for complete intersections;
- Gorenstein toric singularities are canonical;
- Runge's method (as used in the band package);
- Siegel's theorem;
- Lang's conjecture and its uniform versions (Caporaso–Harris–Mazur, Hassett, Abramovich).

New here: the general-type range n + 1 ≤ k ≤ 2n − 2 of the generic solution variety, the singularity analysis at infinity, the uniform counts and degeneracy for H_n read from the announced statement, the exact untouched shapes {2n − 1, 2n}, and the observation (6) that the bottom shape of the band is log general type with snc boundary and so falls under the announced logarithmic heights statement.

## Weakest step

The genericity claims in Result 1: that at every point of the singular locus at infinity, the forms involved are independent local coordinates. This is argued by dimension count, not written out for all strata. Result 6 inherits the weakest step of PointsOffSpecialSubvarietiesDecidable, namely the fidelity of the Lean `LogGeneral` predicate.

## Open questions

1. k = 2n − 1 (Calabi–Yau, log general type with non-snc-type boundary combinatorics in dimension ≥ 3) and k = 2n (log Calabi–Yau): nothing announced applies.
2. For n + 3 ≤ k ≤ 2n − 2 (dimension ≥ 3), are generic instances such that every surface inside them is of log general type? If so, Result 6 extends to the whole general-type range.
3. Are finite integer counts at k = n + 2 uniformly bounded? This needs uniform bounds for integral points on genus-one curves of bounded degree, which fail for non-minimal models; it is open whether such curves occur in generic instances.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (UniformBombieriLang.lean, BombieriLangHeights.lean). C. Runge; C. L. Siegel; S. Lang; E. Bombieri; L. Caporaso, J. Harris and B. Mazur; B. Hassett; D. Abramovich; A. Levin. Builds on the repository packages ProductSystemsFixedShapeBand, ThreeProductSystemsStrata, SpecialStrataOfThreeProductAndBilinearSystems, PointsOffSpecialSubvarietiesDecidable, UniformCountsOnCurveStrataOfProductSystems and UniformBombieriLangCountSpectraBeyondCurves.

Proofs: [Proof.md](Proof.md).
