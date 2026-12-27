# The eleventh asymptotic subrank and finite tensor powers

The least asymptotic subrank of a three-tensor strictly above $1+3/2^{2/3}$ in characteristic zero lies between **2.89789 and 2.89790**. The same holds for asymptotic slice rank over every field. The example has three local dimensions equal to three.

## Written proofs

1. [The eleventh value](gap.md) uses the first ten values and reduction of [Dev Pratap Singh](https://hexagonmath.org/pdf/2612.06525v1). It evaluates a non-tight example and excludes the intervening interval.
2. [Extraction with vector coefficients](vectors.md) computes both asymptotic rates from labelled linear dependencies and marginal laws under stated hypotheses.
3. [Delayed separation in equal dimensions](balanced.md) gives concise cubic formats with matching extraction ranks through any prescribed initial segment and polynomial separation at the next power.
4. [Uniform convergence on trees](delay.md) bounds the loss at finite powers by the number of edges minus one, up to polynomial factors, for direct sums on one tree.
5. [Matrix spaces and extremal isometries](iso.md) gives a finite-product formula for weighted noncommutative rank. It transfers the tree estimate to rank-one generated spaces and computes the entire subrank sequence for the square extremizers of a support-preservation problem.

The last three papers give field-independent extraction results. The optional asymptotic rank comparison for equal formats cites the rectangular multiplication bound. The finite-field isometry theorem assumes a nonbinary field. The first two papers require characteristic zero for their subrank conclusions. Their slice rank results hold over every field.

## Reproducible checks

Run these files with Python 3.10 or newer and assertions enabled. Only the matrix-space check requires NumPy. These are finite checks accompanying written proofs, without formal verification.

* [Rational entropy intervals and nine marginal inequalities](gap_check.py)
* [Equal-format examples](balanced_check.py)
* [Tree estimates](delay_check.py)
* [Binary matrix spaces and ternary extremizers](iso_check.py)
