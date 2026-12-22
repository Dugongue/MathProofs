# Counting and permanent extraction on a fixed tangent cone

Work over the complex numbers. All tangent cones in the conclusions carry the **reduced** structure. This matters even for a reduced input. We use directions in a fixed linear space at a specified point of a fixed affine section, without varying the equations from query to query.

## The result

For each $m\ge2$ there is a rational affine section of the symmetric cubic border rank locus at threshold equal to its number of variables $n=O(m^2)$. At the Fermat form, in an explicit open subset of a linear space of directions, its tangent cone is an irreducible hypersurface. The section and direction map are constructible in deterministic polynomial time. The same section works for symmetric border cactus rank, and after polarization for ordinary tensor border rank and border cactus rank. All actual points of the intersection are changes of variables of Fermat.

* In visible coordinates on an integral subfamily of directions, membership is NP-complete and multiplicity (zero off the cone) is #P-complete under parsimonious reductions.
* Every polynomial vanishing on the cone and separating the specified exterior direction below has degree at least $D=(2m+1)2^m$. This is sharp for the closure of the open part. Formulas and algebraic branching programs with affine inputs require exponential size, even in the border model.
* From **any** such separator of degree less than $D+m$, a circuit for the $m$ by $m$ permanent can be obtained with polynomial overhead over the complex numbers. No symmetry, syntactic degree, monotonicity or restriction on reuse is needed. There is also a border version. This is a transfer for low excess degree, not an unrestricted superpolynomial circuit lower bound.

The construction applies equally to the determinant orbit closure at order $k=O(m)$ and to a general class of invariant form varieties. For the determinant we use the succinct moment presentation specified below.

## A norm equation

Use visible variables $t,b,z$, vectors $a,w$ of length $m$ and an $m$ by $m$ matrix $X$. Put
$$
 g(X,r)=\prod_j r_j\prod_i\left(\sum_j X_{ij}r_j\right),\qquad
 r_j^2=t a_j.
$$
Define
$$
 H=t^{-m2^m}\prod_{\epsilon\in\{\pm1\}^m}
 \left(t^{3m} b-t^{3m-1}\sum_j w_j\epsilon_j r_j
                 -z\,g(X,\epsilon r)\right).
$$
To check divisibility substitute $t=s^2$ and $r_j=s u_j$ with $u_j^2=a_j$. After cancelling $s^{2m}$ per factor, the factors are
$$
 s^{4m} b-s^{4m-1}\sum_j w_j\epsilon_j u_j-z\,g(X,\epsilon u).
$$
Their product is invariant under each sign change of the $u_j$ and under $s\mapsto-s$. Its value at $s=0$ is a nonzero polynomial. Thus $H$ is polynomial, homogeneous of degree $D$ in the visible variables and prime to $t$. Over the rational function field in the other variables the square classes $t a_j$ are independent by valuations at the $a_j$. All signs act, and all roots in $b$ are distinct by the independent $w_j$. Transitivity gives irreducibility over this field. The leading coefficient in $b$ is a power of $t$, so Gauss's lemma gives absolute irreducibility.

## Hiding the roots in higher orders

On the chart $t=1$ take the straight-line computation of
$$
 b=\sum_j w_j r_j+z\,g(X,r),\qquad r_j^2=a_j.
$$
Use $O(m^2)$ gates. Here is the precise quadratic system to be realized. Each visible quantity $v$ is stored also as $V=tv$, and $T=t^2$ stores one. Introduce a variable $R_j$ per root with $R_j^2=T A_j$, where $A_j=t a_j$. Use a fresh variable for each gate. Sums and scalar multiples are linear equations on stored values. A product gate with inputs $U,V$ and output $W$ imposes $TW=UV$. Equate the stored answer to $tb$. The origin solves these equations.

At any solution with $t\ne0$ division of every stored value by $T$ gives the original computation at visible inputs divided by $t$. Thus its visible coordinates satisfy $H=0$. Conversely each such visible point of $H=0$ lifts. Scaling visible coordinates by $\lambda$ and all stored and auxiliary variables by $\lambda^2$ gives a polynomial arc through zero. Every direction with $t\ne0$ in the tangent cone must have all stored coordinates zero. Indeed on rescaling ordinary secants by $1/\lambda$ with limiting $t$ nonzero, normalized visible inputs stay bounded, hence so do all normalized roots and gate values. Thus all stored coordinates before rescaling are $O(|\lambda|^2)$. The identity $H=0$ passes to the limiting visible direction by homogeneity. Here one may take complex Euclidean limits since the family of rescaled secants with nonzero scaling parameter is constructible and Euclidean dense in its algebraic closure. This closure at scale zero gives the support of the tangent cone by the deformation to the normal cone (equivalently homogenize the full ideal with the scale and saturate by it).

At $t=0$ additional components may occur. The polynomial $H$ itself might fail there. For the claims of sharp degree and small excess use the **closure of the part with $t\ne0$** as the cone in question. For the entire reduced cone the polynomial $tH$ always suffices and the lower bounds are unchanged.

## Geometric realization

Let $M=O(m^2)$ count all variables in the quadratic system. Impose the system linearly in first and second moments in one of the following graph constructions.

* [Cubic sections, Sections 2–3](../ObservationGeometry/Cubics.md) with $n=M+3$.
* [Explicit determinant sections](../ObservationGeometry/Determinant.md) with $k\ge5$ minimal such that $k^2-3\ge M$, setting unused first moments to zero.
* [Invariant forms](../ObservationGeometry/Powers.md) of degree $p\ge3$ in dimension $n$ for an irreducible reduced invariant variety of dimension $d$ with some nonsingular Hessian evaluation and $\binom{n-M-2}{3}>d+2n$.

The first moment records the system variables. The graph acquires only zero higher coordinates on tangent directions at zero. Its affine embedding induces an injection on directions admitting a linear left inverse. Thus multiplicities on the open set are intrinsic and equation degrees there transfer in both directions. The cubic matrices have polynomial bit cost. For determinant we specify the order, fixed moment rule and first moment direction with higher coordinates zero. Dense expansion need not be efficient. The general result is existential.

## Counting

Set $t=1$, $a_j=1$, $X=0$, $z=0$ and take positive integer weights $w_j$ and integer $b$. Local analytic factors from choices of square roots near one have derivative one in $b$. Thus the order and hence hypersurface multiplicity (by taking the initial form of a principal ideal) is
$$
 \#\{\epsilon:\sum_j\epsilon_j w_j=b\}.
$$
These factors count even at collisions since the global equation is reduced. For subset sum target $B$ use $b=2B-\sum_j w_j$. To see parsimony, encode any Boolean verifier by clauses of width at most three enforcing its gates and true output, with unique extension. Use one decimal digit per variable and clause. For each variable give two numbers with one in its digit and in each clause digit the number of literal occurrences made true by that choice. Give each clause two slack numbers of values one and two in its digit. Target one per variable and four per clause. There are no carries. Precisely the satisfied clauses admit slack and then uniquely. This proves both claims since guesses also suffice.

## Separators

Use the exterior point $t=b=a_j=1$, $w=X=z=0$. Restriction to the visible space gives a multiple $H Q$ by irreducibility and density. Its degree is at least $D$. The sharp bound is for the indicated component. Formula leaf count and longest path in an affine-label branching program bound degree even under coefficientwise limits.

For degree below $D+m$ we have $\deg Q<m$. Fix $t=b=a_j=1,w=0$ and substitute $v X$ for $X$. Extract $[z v^m]$. The result is
$$
 -Q(\text{exterior point})\sum_{\epsilon}g(X,\epsilon)
 =-Q(\text{exterior point})\,2^m\operatorname{per}(X).
$$
Indeed $H$ becomes a product of $1-zv^m g(X,\epsilon)$, and the sum keeps only terms choosing every column an odd number of times, hence exactly once. This is the sign filter of [Glynn](https://doi.org/10.1016/j.ejc.2010.01.010). The multiplier's value is nonzero and equals the separator value there. Truncating at $z^2,v^{m+1}$ gate by gate has polynomial cost even for high formal degree. For border circuits the same fixed linear extraction preserves coefficientwise limits and we divide by the final nonzero scalar. We count affine inputs after pullback on polynomially many visible variables. No algorithm for finding a separator is assumed.
