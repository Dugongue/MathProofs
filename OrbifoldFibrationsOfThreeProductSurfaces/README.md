# OrbifoldFibrationsOfThreeProductSurfaces

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

## Background

H_3 asks whether a linear system over Z together with three product constraints l·l' = l'' has an integer solution. After the normal form, every instance not yet decided has exact rank 2:
- two quadratic equations in at most six unknowns;
- their quadratic parts lie in the span of three products.

When there are four unknowns, the solution set is a surface V ⊂ A⁴ cut out by two quadrics (an "H_3 surface instance").

On 7 December 2026, L. Alpöge and a coauthor announced, without proofs, an explicit abc inequality over number fields. Conditionally on it, the package EffectiveOrbifoldMordellAndNonSpecialSurfaces decides integral points on every surface that has a fibration over a curve whose Campana orbifold base, built from inf-multiplicities, is of general type (a *GT-orbifold fibration*). The package SpecialStrataOfThreeProductAndBilinearSystems observed that the generic residual H_3 strata are log Calabi–Yau, hence special. It left two gaps:
- the degenerate members were not traced;
- it was not settled whether multiplicities coming from product equations could ever make an H_3 stratum non-special.

This package settles the question for every H_3 surface instance. It also shows that abc adds nothing on H_3 surfaces.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Orbifold Riemann–Hurwitz lemma.** If U has a GT-orbifold fibration f, every curve in U whose normalisation is A¹ or G_m lies in a fibre of f. So U has no GT-orbifold fibration if it is chain-connected by such curves | PROVED (elementary) |
| 2 | **Product × Pell stratum** pq = ar + bt + c, r² − dt² = up + vq + w (d not a square): for **every** choice of the parameters, the surface has no GT-orbifold fibration. The fibres p = const and q = const are G_m's (over Q̄), and the map (p, q) is dominant | PROVED, unconditional; no use of "κ̄ = 0 ⇒ special" |
| 3 | **Multiplicity theorem.** Let V be any H_3 surface instance whose closure is a normal quartic del Pezzo surface. Then: (a) every GT-orbifold fibration of the resolved surface is a conic bundle; (b) every fibre multiplicity is 1 or 2; (c) a fibre with inf-multiplicity 2 has *all* its components in U of multiplicity exactly 2, so inf = gcd; (d) there are at most two such fibres, because they use up four (−2)-curves at infinity; (e) GT therefore forces at least two boundary fibres | PROVED (Cartan-matrix computation on ADE configurations; the structure of weak del Pezzo surfaces is cited) |
| 3′ | Generic full pencils (smooth genus-one boundary): no GT-orbifold fibration at all | PROVED, unconditional |
| 4 | Cones, non-normal and reducible H_3 surfaces: every GT-orbifold fibration is a line ruling with reduced fibres. Its orbifold base is a punctured curve of genus ≤ 1 with no multiple points | PROVED, given the cited classification of degenerate intersections of two quadrics in P⁴ |
| 5 | **Darmon fibrations over P¹ with multiplicities 2 and ≥ 2 boundary points**: the image of the integral points is finite and effectively computable by Baker's method (unit equations on P¹ minus 3 or 4 points). This uses **no abc** | PROVED from KNOWN effective results (Baker; Győry; Baker–Coates) |
| 6 | **Main corollary.** Every H_3 surface instance whose solution surface has a GT-orbifold fibration is decidable **unconditionally**. No H_3 surface is of log general type (κ̄ ≤ 0). So the exact list of H_3 surface strata that the announced abc decides but unconditional methods do not is **empty**. Under the full announcement, H_3 surfaces split into two kinds: non-special ones, decided unconditionally; special ones, untouched | PROVED (unconditional), given 3–5 |
| 7 | Reverse direction: no announced statement is contradicted; the Zariski density of integral points on product × Pell (an earlier project theorem) agrees with Result 2 | consistency PROVED |

## Known versus new

Known and cited:
- Campana's orbifold bases;
- the Campana versus Darmon distinction (Darmon–Granville; Mitankin–Streeter);
- Baker's effective method for unit equations and hyperelliptic equations;
- the classification of weak del Pezzo surfaces and of intersections of two quadrics in P⁴;
- the ADE Cartan matrices.

New, as far as we found:
- the orbifold Riemann–Hurwitz lemma in the form used here (it is likely folklore);
- the unconditional proof that product × Pell has no GT-orbifold fibration for all parameters;
- the multiplicity theorem for conic bundles on weak del Pezzo quartics with boundary at infinity;
- the conclusion that abc contributes nothing to H_3 surfaces.

## Weakest step

1. The classification of degenerate (cone, non-normal, reducible) complete intersections of two quadrics in P⁴ is cited, not re-proved (Result 4).
2. Result 3 uses the standard structure of weak del Pezzo surfaces: blow-ups of P² at five points in almost general position, whose only negative curves are (−1)- and (−2)-curves.

## Open questions

1. The 3- and 4-dimensional strata of H_3 (five or six unknowns). Can they carry GT-orbifold fibrations with non-divisible multiple fibres? Lemma 1 applies to them, but the line-chain argument was not completed.
2. What is the least number of products for which a genuinely abc-dependent instance exists? The companion package PowerfulPellCoordinatesInProductSystems realises one with 5 products (the Pell coordinate t is powerful). The value 4 is OPEN.
3. Special H_3 surfaces (generic product × Pell, generic full pencils) remain undecided. No announced statement applies to them.

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityFields.lean, AbcInequalityRationals.lean).
- F. Campana; H. Darmon and A. Granville; V. Mitankin and S. Streeter.
- A. Baker; A. Baker and J. Coates; K. Győry.
- M. Demazure; I. Dolgachev (weak del Pezzo surfaces); D. Coray and M. Tsfasman (singular del Pezzo surfaces).
- Companion packages: EffectiveOrbifoldMordellAndNonSpecialSurfaces, SpecialStrataOfThreeProductAndBilinearSystems, ThreeProductSystemsStrata, ThreeProductGenusOneCurves, FreeThreeProductSystemsDecidable, PowerfulPellCoordinatesInProductSystems.

See [Proof.md](Proof.md).
