# Integral zeros of random plane curves have probability of order 1/H

**Research proof for independent review.** The argument is unconditional and uses the classical quantitative Subspace Theorem. No priority claim is made. The proof has not been formally verified.

## Theorem

Fix an integer $d\ge3$. Choose all $N=\binom{d+2}2$ coefficients of

$$
 f(X,Y)=\sum_{i+j\le d} a_{ij}X^iY^j
$$

independently and uniformly from the integers in $[-H,H]$, where $H\ge2$ is an integer. Then there is a constant $C_d$ such that

$$
 \frac{1}{2H+1}\ \le
 \Pr\big(\exists(x,y)\in\mathbb Z^2:\ f(x,y)=0\big)
 \ \le\ \frac{C_d}{H}.
$$

There is no restriction on the size of $x$ or $y$. This gives the order of magnitude. Determining a leading constant is a separate problem.

## Proof and reading order

For the lower bound take $a_{00}=0$. For the upper bound put $b(x,y)=\max(1,|x|,|y|)$.

1. The [tail theorem](Tail.md) gives an integer $K_d$ such that the probability of a zero with $b\ge H^{K_d}$ is $O_d(1/H)$.
2. The [polynomial-range proposition](PolynomialRange.md) gives an $O_{d,K}(1/H)$ bound for a zero with $b\le H^K$ for **every fixed** positive $K$. Apply it once with $K=K_d$.

The union bound proves the theorem. Each part is proved independently of the other. All constants may depend on fixed degrees. In particular the argument needs neither a height bound for all points on a given curve nor an estimate uniform in an unbounded exponent $K$. $\square$

## How the tail is removed

Fix several leading homogeneous parts, leaving at least the constant term free. Extremely large integer zeros of any of the retained equations in this family have the same asymptotic expansion to the required order. Six quadratic monomials put all those points on boundedly many rational conics via [Evertse's formulation of the quantitative Subspace Theorem, Theorem B](https://arxiv.org/pdf/1008.2268#page=6). The number of conics is bounded independently of $H$. Their coefficients need no such bound.

An irreducible conic containing five points has height controlled by the fifth point in order of size. A resultant then bounds all later heights by a fixed power of that fifth height. This leaves only boundedly many intervals of the form $[B,B^{1+\epsilon}]$. Within such an interval determinant estimates bound the number of points. For cubics we keep the varying constant term as a bounded integer in an enlarged evaluation matrix. On lines the spacing of the integer points controls even near tangencies. Each large point determines its equation in the retained family.

The [second conic argument](Invariant.md) gives an alternative to the enlarged matrix after one further exclusion of probability $O_d(1/H)$. It reconstructs the square of a coefficient of the asymptote from a rational configuration of five points and derives a contradiction using algebraic heights.

## How the polynomial range is counted

Near the origin we count equations in the lattice perpendicular to the vector of monomials at each point. Moving a line in the projective plane bounds the dimension and the successive minima of the system of short equations through that point. Farther out, two leading pieces locate possible points in curved strips. On sufficiently short segments the lattice points are collinear. A divisor count applies to each resulting line. In degree three the one-quarter threshold for divisors in a residue class removes a loss in the exponent.

For context on Veronese lattices in arithmetic statistics, see [Le Boudec](https://arxiv.org/abs/2006.02288) and [Browning, Le Boudec and Sawin](https://annals.math.princeton.edu/2023/197-3/p03). Those works concern rational points on Fano hypersurfaces. For the divisor lemma see [Lenstra, Proposition 3.1](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1983g/art.pdf#page=18).

## Consequence and checks

[Conditioning on local solubility](Local.md) shows that the probability remains of order $1/H$ even among equations soluble over the reals and all rings of $p$-adic integers.

Run `python Checks.py` with Python 3.10 or later, with assertions enabled. The script checks finite examples of the determinant and congruence identities and the exponent arithmetic. These are consistency tests, and the general results rely on the arguments above.
