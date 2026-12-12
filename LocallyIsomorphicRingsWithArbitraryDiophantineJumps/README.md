# Isomorphic at every prime, trivial units, and arbitrary Diophantine jumps

Write $A$ for the integral multiple zeta algebra with $1$ and $M$ for its fraction field. Assume [OpenAI's numerical Hoffman basis theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156), [Hirose's confluence theorem](https://arxiv.org/pdf/2610.23719#page=2) and the integer definition of [Burungale and Bhargava for the rationals](https://arxiv.org/abs/2612.08971).

**Conditional written theorem.** There are rings $A\subseteq R_S\subseteq M$, indexed by arbitrary subsets $S$ of the natural numbers, with the following properties.

1. All have the same rationalization and fraction field, and each has unit group $\{1,-1\}$.
2. For every rational prime $p$, all $R_S\otimes\mathbb Z_{(p)}$ are isomorphic as $\mathbb Z_{(p)}$-algebras. The isomorphisms can be chosen to induce compatible isomorphisms of all congruence quotients.
3. The integer-coefficient Hilbert tenth problem of $R_S$ is many-one complete for the sets computably enumerable relative to $S$. A single integer quartic with one input represents $S'$ as $S$ varies. Distinct oracles give nonisomorphic rings.

This combines the [trivial unit condition](../OracleJumpsWithoutNewUnitsInZetaAlgebras/) with a stronger form of [agreement on congruence quotients](../CongruenceEquivalentPeriodRingsWithDifferentDiophantineDegrees/). Local isomorphisms at different primes need not induce a common map of the rationalizations.

## A curve with only two self-maps of positive degree

Over the rationals let $U$ be the projective line minus the zeros of $2X^4+3Y^4$. Use the affine coordinates
$$
z_j=\frac{X^jY^{4-j}}{2X^4+3Y^4},\qquad 0\le j\le4.
$$
Their equations are $2z_4+3z_0=1$ and the two-by-two minors of the matrix with rows $(z_0,\ldots,z_3),(z_1,\ldots,z_4)$. Indeed for $z_0\ne0$ the ratios form the powers of $X/Y=z_1/z_0$, and for $z_0=0$ the minors successively force $z_1=z_2=z_3=0$. These are the degree-four Veronese coordinates on the chart cut out by the given linear form. They generate the coordinate algebra since every degree-$4n$ monomial is a product of $n$ degree-four monomials.

There is no solution in rational integers. For coprime integers $X,Y$ the five numerator monomials have gcd one while the denominator is at least two. The units in $\mathbb Q[U]$ are rational constants, since the removed divisor is a single closed point by Eisenstein at three, and the divisor of a unit has degree zero.

Every nonconstant morphism $U\to U$ extends to a rational map of projective lines everywhere defined. For degree $d$ the four missing points have all their preimages among themselves, forcing ramification at least $4d-4$. By Riemann–Hurwitz this is at most $2d-2$. Thus $d=1$. The four complex roots in the coordinate $t=X/Y$ are the vertices of a square on a circle. A fractional linear permutation preserves the circle, hence preserves or reverses cyclic order. The eight possibilities are rotations $t\mapsto i^j t$ and inversions $t\mapsto i^j\alpha^2/t$ where $\alpha^4=-3/2$ and $0\le j<4$. Exactly $t\mapsto\pm t$ are rational. On affine coordinates the nonidentity map negates the odd coordinates.

## Embedding while retaining every integral multiple zeta value

Use the [integral basis theorem](../IntegralMultipleZetaAlgebra/) and choose two independent divided power generators $V,W$. Write $D_0$ for the algebra on all remaining factors. In $M$ put
$$
t=W/V,\qquad H=V(2t^4+3),\qquad D=D_0[H^n/n!\mid n\ge1].
$$
The change is birational in these two variables, with $V=Hz_0$ and $W=Hz_1$. In particular $D$ is a free divided power extension of $D_0$, and $t$ is independent of its fraction field. The ring $R_*=D[z_0,\ldots,z_4]$ contains $A$, since $V^n/n!$ and $W^n/n!$ are obtained by multiplying $H^n/n!$ by $z_0^n$ and $z_1^n$. Its rationalization is a polynomial ring over $\mathbb Q[U]$ in the independent variables of $D_{\mathbb Q}$.

Write $b=5z_1$. Pair the primes above eleven in increasing order as $p_{j,0},p_{j,1}$. Set $\epsilon_{11}=1$. At the selected prime $p_{j,\mathbf1_S(j)}$ set $\epsilon_p=1$ and at the other prime set $\epsilon_p=-1$. Define
$$
R_S=R_*[(b-\epsilon_p)/p\mid p\ge11].
$$

## Local comparison and constants

After localization at $p$ only the generator with that denominator matters. If two signs disagree, the involution $t\mapsto-t$ fixing $D$ sends $b$ to $-b$ and carries that generator to the negative of the other one. Otherwise take the identity. This proves the local claim, including at small primes where there is no added generator. Reducing at each prime power and applying the Chinese remainder theorem gives the compatibility assertion.

No prime is a unit. At $p\ge11$ augment $D$ to $\mathbb Z$, then evaluate $t=\epsilon_p$ in the rational coefficient field of the curve, so $b=\epsilon_p$ and the extra generator at $p$ evaluates to zero. All values are $p$-integral. At smaller primes use $t=0$ if $p\ne3$ and $t=\infty$ if $p=3$, with the same augmentation. The other denominators are units at the tested prime. Hence $R_S\cap\mathbb Q=\mathbb Z$ by Bézout. Since the rationalization is polynomial over $\mathbb Q[U]$, its units are rational constants. The unit assertion follows.

## Recovering the coordinate without any named element

Any solution of the five-coordinate equations in $R_S$ gives a morphism $U\times\mathbb A^n\to U$ over the rationals for some finite $n$, by passing to the rationalization and retaining the finitely many variables used. It factors through $U$. Indeed on each geometric affine line parallel to a coordinate direction it is constant, since a nonconstant map from the affine line would extend to a surjective map of projective lines with all four missing values having preimages only at infinity. Thus the coordinate polynomials are independent of the affine variables.

A constant solution would be rational and therefore integral, already excluded. The only remaining solutions are the two tuples arising from $t$ and $-t$. Requiring $5z_1-1$ divisible by eleven distinguishes them because $b$ reduces to one and the quotient modulo eleven is nonzero. This gives a uniform existential definition of $b$. At every paired prime, divisibility of $b-1$ identifies exactly the selected primes. The rings are consequently pairwise nonisomorphic.

## Arbitrary jumps

Use the [parameter-free integer definition and transcript argument](../OracleJumpsInTheMultipleZetaField/). The ordinary computably enumerable relation on input and a positive integer $h$ asserts that some accepting computation with guessed oracle answers has product $h$ of the **distinct** primes $p_{j,a}$ recording queries $j$ and replies $a$. Empty product is one. Define this relation inside $R_S$ and impose $b-1=hy$ with the preceding definition of $b$. Pairwise comaximality makes this equivalent to correctness of every guess. A universal machine gives the fixed formula for $S'$, reducible to one quartic by introducing variables at arithmetic gates and summing squares of quadratic differences. Conversely the generators are enumerable relative to $S$ and equality is decidable in the rational presentation. This proves the upper bound.

The construction on the curve alone, starting with $D=\mathbb Z$ and an indeterminate $t$, gives the same local and computational conclusions in $\mathbb Q(t)$ without the multiple zeta assumptions. The integer definition there uses the same rational specialization argument.
