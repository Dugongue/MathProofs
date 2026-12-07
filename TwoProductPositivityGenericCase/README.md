# Two product constraints cannot define N when the genuine equation has independent factors

Status: written proof, not independently audited. See [Proof.md](Proof.md).

Question: how many product constraints l·l' = l'' (on top of linear equations over Z) are needed for a system whose
projection to one unknown is exactly N? The answer τ_+ is known to be 2 or 3 (three via u = a² + b² + c² + c).
Two-product systems split by the number e ∈ {0,1,2} of genuine equations on the two product values; e = 0 and
e = 2 were already excluded. This package treats e = 1.

## Results

| Statement | Status |
|---|---|
| e = 1, the four factors of the genuine equation linearly independent: the projection contains a negative integer or has density 0, so it is not N | proved |
| Free auxiliary variables entering the equation and the output reduce to the straight-line case or give negatives | proved |
| Core argument: through every integer point of α aa' + β bb' = c there are four integral lines on the quadric along which the output is affine; vanishing of all slopes forces finitely many values or a constant | proved |
| Remaining case for τ_+ = 2: genuine equations whose four factors have rank ≤ 3 (squares, shared factors: a² − db² = ψ, a² + βbb' = ψ, …) | open |

## Open questions

- Rank ≤ 3 genuine equations (definite or Pell-type): either an exotic two-product definition of N, or a proof
 that τ_+ = 3.
- Whether the same line-sweeping argument bounds the cost of other one-sided sets (e.g. {u ≥ 0} ∩ arithmetic
 progressions) with two products.

## Credits

- The three-square representation u = a² + b² + c² + c rests on the Gauss–Legendre three-square theorem.
- P. Bernays (1912) and E. Landau (1908) on the density of integers represented by binary quadratic forms (quoted).
- Builds on the packages MultiplicativeComplexityThresholds, ProductThresholdSignSavings (Proposition B) and
 CubicFormsNeedFourProducts (§4) in this repository.
