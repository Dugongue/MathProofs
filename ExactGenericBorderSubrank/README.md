# Exact formulas for generic tensor border subrank

[Main proof](Proof.md) · [Exact solver](Exact.py) · [Examples and families](Families.md) · [Asymptotic estimates](Limits.md)

These are research proofs for independent review. They address [Questions 14 and 15 of Oneto and Ventura](https://link.springer.com/article/10.1007/s40574-025-00472-9). No priority, peer review or formal verification is claimed.

## What the formulas determine

For every tensor format with at least two modes over an algebraically closed field, the argument gives an **exact finite integer formula** for generic border subrank and for the dimension of each border-subrank threshold locus. It also gives the same generic value when the allowed degeneration is a basis change followed by just one diagonal scaling. The generic conclusion comes from equality of closures of threshold loci. A particular tensor can satisfy the necessary zero equations with all diagonal entries zero.

The field convention affects the question. Over an arbitrary infinite field, with only rational degenerations defined over that field, the dimension formula still applies and the value formula holds whenever a Zariski-generic value exists. Already for real two-by-two-by-two tensors there is no such single rational value. The proof explains this distinction in Section 7.

The computation uses a list of negative weight patterns depending only on the desired rank and order. For each pattern, multiply a Vandermonde in each mode by one sum of variables per negative entry. Test whether any monomial with nonzero integer coefficient survives the exponent bounds set by the format. The proof derives this calculation from a refinement of two initial forms, followed by a calculation on products of flags. It also derives the dimension formula by keeping the lower homogeneous terms.

## Selected consequences

* For order three and equal side $r$, tensors of maximal border subrank have codimension $2\binom r3$. Section 6 gives a closed formula for all orders.
* $Q(3,3,4)=3$, $Q(4,4,6)=4$ and $Q(4,5,5)=3$. The last pair shows why the total number of equations is insufficient. The main proof classifies the thresholds at three and four in order three and at two in order four.
* [Three-factor computations and long formats](Families.md) give exact equal-side values for 56 of the first 63 side lengths by short certificates, and a sharp leading threshold when one mode grows relative to the others. The general coefficient formula applies to the seven other sizes as well. Their complete expansions were not run.
* For three equal sides tending to infinity the limiting ratio of generic border subrank to the square root of the side length satisfies $2.897090124173<C_3\le\sqrt{2925/347}<2.90335$. Its exact numerical value remains open in this work. The proof of the finite formulas does not require the asymptotic estimates.

## How to reproduce the calculations

Use Python 3.10 or later, with assertions enabled. No external libraries are required. For example, the following commands compute two generic values and a codimension.

```text
python Exact.py 3 3 4 --coefficients
python Exact.py 4 5 5
python Exact.py 3 3 3 --codimension 3
```

The expected outputs are 3, 3 and 2. Exhaustive computation can grow very rapidly in memory and time. A failed search for a quick positive witness never by itself gives an upper bound.

| Program | Purpose |
|---|---|
| [Checks.py](Checks.py) | Independent small chamber enumeration by vertices, coefficient checks by permutations, dimension and value tests |
| [Boundary.py](Boundary.py) | Interpolation across every relevant pattern in the four-by-five-by-five exclusion and two positive rank certificates |
| [CubeChecks.py](CubeChecks.py) | Nineteen binary full-rank certificates for the three-factor computations |
| [ClippingChecks.py](ClippingChecks.py) | Grid tests of the first clipping inequality |
| [WeightChecks.py](WeightChecks.py) | Mixed triples with ties, the sharpened estimate and rational isolation of the separated construction constant |

For the limiting argument read [the transfer](Limits.md), [optimality within the separated class](Separated.md), [the clipping inequality](Clipping.md), then [the sharper reciprocal-pair estimate](Reciprocal.md). The grid tests check finite examples. The inequalities for general distributions rely on the proofs.
