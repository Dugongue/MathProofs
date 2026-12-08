# PowerfulPellCoordinatesInProductSystems

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

## Background

In product systems (a linear system over Z plus n constraints l·l' = l''), multiplicities enter through monomials. A Pell conic together with "a coordinate equals a monomial" is the simplest shape where they act on a base with infinitely many integral points.

The companion package OrbifoldFibrationsOfThreeProductSurfaces shows that three products produce only *divisible* (Darmon) multiplicities on surfaces. Those are decided by Baker's method, without abc. This package finds where the announced abc first becomes essential in this family: at five products, when the Pell coordinate t is required to be **powerful**.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Let d ≥ 2 be a non-square. Every solution of r² − dt² = ±1 with t ≠ 0 and \|t\| powerful satisfies **\|t\| < 32·d⁷·T⁸**, where T = tower(3, 126) = 2^2^2^126. Every solution with \|r\| ≥ 2 powerful satisfies \|r\| < 32·d⁵·T⁸. The bound is polynomial in d, uniformly | CONDITIONAL on AbcInequalityRationals.lean (n = 3). The qualitative finiteness is KNOWN-IMPLICATION (Ribenboim–Walsh 1999: abc ⇒ finitely many powerful terms in a Lucas sequence) |
| 2 | "Does r² − dt² = ±1 have a solution with t ≠ 0 powerful?" is decidable, uniformly in d. Equivalently, the 5-product system (xy)·(xy) = W, W·y = t, r·r − d·t·t = ±1, t ≠ 0 is decidable as a family | CONDITIONAL on AbcInequalityRationals.lean |
| 3 | More generally, x²y³ = L(r, t) on a Pell conic r² − dt² = N, with L a rational linear form with two distinct zeros on the conic. The fibration has inf-orbifold base (P¹; ∞₊, ∞₋, ½, ½), which is of general type, and gcd-orbifold base (P¹; ∞₊, ∞₋), which is not. Integral points lie over finitely many computable values of (r, t) | CONDITIONAL on AbcInequalityFields.lean, via the companion effective Orbifold Mordell |
| 4 | The divisible shapes in the same family need no abc. "t a square" is a 3-product system: r² − dx⁴ = 1 has genus 1. "t a cube" is a 4-product system: r² − dx⁶ = 1 is hyperelliptic of genus 2. "t = x²y" is trivial. All are decided by Baker's method | KNOWN (Baker; Ljunggren for squares) |
| 5 | In the family "Pell conic + a coordinate equal to a monomial", abc is essential exactly when the monomial has all exponents ≥ 2 and gcd 1. The cheapest such monomial needs 3 products ((xy)²·y = x²y³), and the Pell conic needs 2. So the threshold in this family is **5 products** | PROVED (counting; the lower bound holds within this family only) |
| 6 | Whether some 4-product instance needs abc in an essential way | OPEN |

## Known versus new

**Known:**
- abc implies that Lucas sequences have finitely many powerful terms (Ribenboim–Walsh; Yabuta for negative discriminant);
- Baker's effective theorems for hyperelliptic and quartic equations;
- the Campana versus Darmon distinction.

**New here:**
- the explicit bound polynomial in d, with the announced tower constant;
- the orbifold computation for general linear L;
- the placement in the product hierarchy (Theorem 1 of the companion package gives the lower bound for surfaces with three products);
- the exact criterion "all exponents ≥ 2 and gcd 1" for abc-essentiality in the monomial-on-Pell family.

## Weakest step

The lower-bound half of Result 5 is proved only inside the stated family. A different 4-product encoding could still hide a non-divisible multiple fibre; that is Result 6. In Result 3, the case of an L tangent to the conic was excluded.

## Open questions

1. Is there a 4-product system (in any shape) with a fibration whose inf-orbifold base is of general type while the gcd-orbifold base is not?
2. Higher-dimensional H_3 strata: can they carry non-divisible multiple fibres?
3. Unconditionally: is the set of d for which some Pell t-coordinate is powerful computable? Result 2 decides it only conditionally.

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRationals.lean, AbcInequalityFields.lean).
- P. Ribenboim and G. Walsh, J. Number Theory 74 (1999); I. Yabuta, Fibonacci Quart. 45 (2007).
- A. Baker; W. Ljunggren; H. Darmon and A. Granville; F. Campana.
- Companion packages: OrbifoldFibrationsOfThreeProductSurfaces, EffectiveOrbifoldMordellAndNonSpecialSurfaces, PowerfulPolynomialValuesDecidabilityBoundary, ThreeProductSystemsStrata.

See [Proof.md](Proof.md).
