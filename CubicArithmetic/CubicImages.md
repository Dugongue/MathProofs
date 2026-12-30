# Rational images of a single cubic

Let $S$ be the rational solutions of one equation of total degree at most three in any number of affine variables, subject to finitely many polynomial nonvanishings. Rational maps here are tuples of fractions with all denominators required nonzero. Write $R(S)$ for the reduced Zariski closure in geometric affine space.

**Theorem.** There are at most 16 irreducible components of $R(S)$. Each is defined over $\mathbb Q$ and has dense rational witnesses. Every finite rational image of $S$ has at most 16 elements. Both bounds are attained. An infinite scalar rational image has infinitely many values outside $\mathbb Z[1/N]$ for every positive integer $N$.

Determining $R(S)$ and rational image closures is Turing equivalent to deciding rational zeros of single affine polynomials of degree at most three. The structural bounds require no decision hypothesis.

## Decomposition

First ignore nonvanishings. Zero and constant equations are immediate. Homogenize to the actual degree and factor over $\mathbb Q$, discarding multiplicities. Work on vector cones and take the affine chart last. A linear factor gives a linear space. An irreducible quadratic or cubic that splits geometrically is a product of conjugate linear forms, since the degree is prime and the characteristic is zero. Its rational points are precisely the rational points in the common kernel, which descends to $\mathbb Q$.

For a geometrically integral factor $F$ of degree two or three, quotient by the kernel of $v\mapsto\partial_v F$. In characteristic zero these are exactly the translation directions. Choosing a rational complement expresses the vector zero set as the product of that kernel with the smaller vector cone. The origin in the latter factor always counts, even if the projective base has no rational point.

A soluble nonsingular projective quadric has dense rational points by projection. A geometrically integral cubic of dimension at least two with no vertex and with a rational point is unirational by [Kollár](https://arxiv.org/abs/math/0005146), also treated in Lemma D.2 of the source below. An integral singular plane cubic has a unique singularity, necessarily rational, and projection from it parametrizes the curve. Thus in all these cases the smaller closure is the whole cone or just its origin.

The remaining base is a smooth plane cubic $C$. With a rational point it becomes an elliptic curve. Infinitely many rational points are dense. In the finite case Mazur's torsion theorem gives at most 16. The vector closure then consists of the corresponding lines, or just the origin if there are no points. These descriptions follow by allowing arbitrary rational scaling and arbitrary kernel coordinates.

Hence more than three components require a single geometrically integral cubic whose quotient is a smooth plane cubic with finitely many rational points. Taking the chart and removing forbidden zero sets simply drops components contained in the excluded set. Indeed the nonzero chart on a cone is a product of the normalized slice with the multiplicative group, and a dense set stays dense on restriction to an open. This proves the bound. A finite image on an irreducible component is constant on its domain by continuity and density.

## Effective form

Use a cubic decision oracle on finitely many affine charts. For a soluble smooth plane cubic choose an origin by enumeration. One can dispense with a separate rank oracle.

Determine the finite 3-Selmer group and represent its elements by ternary cubic coverings, as in [Cremona, Fisher, O'Neil, Simon and Stoll, Explicit n-descent III](https://www.mathe2.uni-bayreuth.de/stoll/papers/Explicit-Descent-III.pdf). Local solubility kills the obstruction to the plane model by Brauer reciprocity. Testing these models for rational points selects exactly the image of $E(\mathbb Q)/3E(\mathbb Q)$ by the Kummer sequence. Its dimension minus the dimension of $E(\mathbb Q)[3]$ is the rank by Mordell–Weil. In rank zero, division polynomials through order 16 list all points. Alternatively use the descending Selmer images in Proposition D.3 of the source under its finiteness input.

The other steps use factorization, linear algebra and elimination. On each surviving component take the graph with denominators inverted and eliminate the source variables. This gives the image closure, deciding identities, dimension and finiteness, and listing all attained values in the finite case. Nonempty rational instances yield witnesses by enumeration. Closure alone makes no claim that every rational point of a positive-dimensional image closure is attained. The reverse reduction tests emptiness.

The decision input is Theorem III of GPT-6.3 Astra, [*Rational points on cubic surfaces and the decidability of cubic equations*, tagged version 1.0.0](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf), especially Appendix D. We take that assertion as an external hypothesis. The reduction does not verify the manuscript or its dependencies.

## Denominators

On a unirational component with nonconstant output, pull back and restrict to a rational line joining two permissible rational parameters with different values. For a reduced fraction of integral polynomials with nonconstant denominator, infinitely many primes divide its nonzero denominator values by Schur's theorem. Outside primes dividing the resultant these primes cannot cancel. Finitely many excluded parameters cost only finitely many primes. For a nonconstant polynomial use arguments $1/p$ at sufficiently large primes $p$.

The other potentially infinite case is birational to a positive-rank elliptic curve times affine space. Indeed choose a local representative of each projective point and solve the chart equation in the scaling and kernel coordinates. If the function varies along the affine factor, specialize to a rational base point and apply the line argument. Otherwise it descends to a nonconstant function on the curve. All but finitely many rational base points admit permissible rational fibre coordinates since the open has nonempty generic fibre. Siegel's theorem gives only finitely many base points where the function is integral outside a fixed finite set of places. Indeed the curve minus its poles is finite over the affine line, so its algebra generators satisfy monic equations over the function coordinate after enlarging the set of places. Integral function values give integral points there.

## Sharpness by descent

Take $E$ given by $y^2=x(x+81)(x+256)$. Recall elementary 2-isogeny descent for $y^2=x^3+a x^2+b x$, with companion coefficients $-2a,a^2-4b$. On each curve $\alpha$ is the square class of $x$, taking values $1,b$ at the group origin and $(0,0)$ respectively, with the appropriate coefficient on each curve. The two isogeny cokernels have orders $|\alpha(E)|,|\alpha(E')|$ (Silverman and Tate, *Rational Points on Elliptic Curves*, Chapter III). Here both curves have full rational 2-torsion, so the product is $2^{2+\operatorname{rank} E}$ by composition to doubling. A class has a squarefree representative $d$ dividing $b$ and requires

$$
w^2=d u^4+a u^2v^2+(b/d)v^4
$$

for coprime integers $u,v$, by writing $x=d(u/v)^2$.

On $E$ the group is contained in the eight classes generated by $-1,2,3$. Class 2 is impossible since $2u^4+2u^2v^2+3v^4$ is 2 or 3 modulo 5 for a primitive pair. Hence the order is at most four. The companion is $y^2=x(x-49)(x-625)$. Positivity leaves $1,5,7,35$. For 5 and 35 the right side reduces to $-u^4+u^2v^2-v^4$, always 2 modulo 3. For 7 it is $7u^4-674u^2v^2+4375v^4$, congruent to 7 modulo 8 for opposite parity and 12 modulo 16 for both odd. Thus the rank is zero.

The point $(-96,480)$ doubles to abscissa 144 and doubles again to $(0,0)$ by $x(2P)=(x^2-b)^2/(4y^2)$. It has order eight, and $(-256,0)$ supplies independent 2-torsion. Mazur's bound now gives exactly 16 points. Choose an affine chart missing none of them and a linear functional separating them, possible by avoiding finitely many proper linear subspaces. This attains both bounds.

For the corresponding result for three equations see [Three biaffine equations](ThreeEquations.md).
