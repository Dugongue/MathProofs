# Analytic completeness from a single marked grid point

Let $p=e^{2\pi i x}$ and $q=e^{2\pi i y}$ on $\mathbb C^2$. Suppose $h$ is any entire function vanishing at exactly one point of $\mathbb Z^2$. Its other zeros and its order of vanishing are unrestricted.

**Theorem.** Solvability of finite polynomial systems in the ring of entire functions with coefficients in $\mathbb Z[p,q,h]$ is $\Sigma^1_1$-hard. A single fixed system template with one varying integer suffices. For computable coefficients the problem is $\Sigma^1_1$-complete.

**Corollary.** Let $\ell_1,\ell_2,\ell_3$ be complex linear forms on $\mathbb C^2$, any two independent, such that $e^{\ell_i}=1$ for all three simultaneously only at the origin. The same hardness conclusion holds with the sole named coefficient
$$
 F=e^{\ell_1}+e^{\ell_2}+e^{\ell_3}.
$$
For example one can take $F=e^x+e^y+e^{\sqrt2 x+\sqrt3 y}$. In this example all Taylor coefficients are algebraic in one fixed number field and the problem is $\Sigma^1_1$-complete.

This uses the interpolation framework of [*Polynomial equations at the top of the analytical hierarchy*, §4](https://hexagonmath.org/pdf/2612.00734v1). One grid point suffices to pick two axes by factorization. An additive equation on a third family of parallel lines then recovers the indexing up to an unknown scale. Doubling is invariant under that scale. The proof never has to designate a successor of the marked point.

## Restriction and the two axes

Translating by an integer vector preserves $p,q$. For the proof take the unique marked point to be $(0,0)$. The reduction needs no knowledge of this point. All ideal memberships below are polynomial equations with new unknown multipliers.

Restriction modulo $p-1$ identifies the quotient with the product of the entire-function rings of the vertical lines $x=m$, $m\in\mathbb Z$. Indeed every family extends from this closed analytic subset by the extension theorem on Stein space, and the kernel follows by division at simple zeros. The same holds for $q-1$ on the horizontal lines $y=n$, and for $pq-1$ on the diagonals $x+y=k$. See [the interpolation lemmas in §4](https://hexagonmath.org/pdf/2612.00734v1#page=33). Taking the quotient first by $p-1$ and then by $q-1$, using ordinary entire interpolation on each line, gives all functions on the grid. In particular, with
$$
 I=(p-1,q-1),\qquad J=I+(h)
$$
membership in $J$ tests vanishing at the origin by pointwise division away from it.

Require
$$
 p-1=ab,\qquad q-1=cd,\qquad a,c\in J,\qquad h\in(a,c).
$$
On each vertical line $a$ and $b$ have product zero, so one vanishes identically. They cannot both vanish at any point of the line because $p-1$ has a simple zero there. Thus $a$ vanishes along the entire vertical line through the origin. Likewise $c$ vanishes on the horizontal line through the origin. Any additional line in either zero set would give a second common grid zero and hence a second zero of $h$ on the grid. Thus $a$ is $x$ times a unit and $c$ is $y$ times a unit. Conversely $a=x,c=y$ work since $h(x,y)-h(0,y)$ is divisible by $x$ and $h(0,y)$ by $y$.

## Integer sequences

On each horizontal line write $z=x$, $\eta=p$, $z_0=0$ and $L=(a)$. Thus $L$ tests vanishing at $z_0$. On each vertical line take $z=y$, $\eta=q$, $z_0=0$ and $L=(c)$ instead.

For a constant $m$, impose

$$
U\text{ a unit},\qquad U-1\in L,\qquad
\eta-1=(U-1)W,\qquad W-m\in L,
$$

using fresh variables. The constant condition on $m$ itself is existential. Require a unit $b_0$ with $b_0-1$ also a unit to express a constant avoiding zero and one, by Picard. Any complex constant is a sum of two such constants, so two copies and a sum express all constants.

We claim the displayed system defines exactly the nonzero integers. Since $U(z_0)=1$ and $\eta-1$ is not identically zero, $U$ is nonconstant. Its one-points are simple and are among the integers. We now prove that $U$ is an exponential of an affine function.

Write $U=e^g$ with $g(z)=\sum_{j\ge0}a_j z^j$ entire. The characteristic $T(R,U)$ is the circular mean of $(\operatorname{Re}g)^+$ on radius $R$. Taking Fourier coefficients and using the mean-value property gives, for $j\ge1$,

$$
|a_j|R^j/2\le\operatorname{mean}_{|z|=R}|\operatorname{Re}g|
=2T(R,U)-\operatorname{Re}g(0).
$$

If some $a_j$ with $j\ge2$ were nonzero, then $T(R,U)$ would grow at least quadratically. The integrated counting function of the one-points is $O(R+\log R)$ because they are simple and lie in $\mathbb Z$. Thus the deficiency of one would be one. Zero and infinity are omitted and also have deficiency one, contrary to [Nevanlinna's defect relation](https://people.math.harvard.edu/~siu/math213a/second_main_theorem_of_nevanlinna.pdf#page=2).

It follows that $U=e^{\lambda(z-z_0)}$ for some nonzero $\lambda$. The point $z_0+2\pi i/\lambda$ is an integer, so $2\pi i/\lambda$ is a nonzero integer. Comparing first derivatives at $z_0$ in the equation for $W$ gives

$$
m=W(z_0)=2\pi i/\lambda .
$$

Conversely, for a nonzero integer $m$ use $U=e^{2\pi i(z-z_0)/m}$. Its one-points are simple integers, so the quotient $W$ is entire and has the required value.


Include zero by a disjunction using an idempotent selector on the line, and take sums of four squares to obtain exactly the natural numbers. Imposing all these equations modulo $q-1$ gives arbitrary natural-number sequences on the horizontal lines. The product description extends all witnesses independently. The vertical version uses the equations modulo $p-1$.

## The doubling map

Take entire unknowns $A,B,D$ constant on each vertical, horizontal and diagonal line, respectively, in the three families above. Their values will be denoted by $A_m,B_n,D_k$. Require
$$
 A,B\in J,\qquad A+B-D\in I,\qquad h\in I+(A,B).
$$
The middle condition is $A_m+B_n=D_{m+n}$. Putting either index equal to zero and then using additivity gives $A_m=B_m=D_m=\delta m$ for some complex $\delta$. The last condition forces $\delta\ne0$. Conversely these sequences work for any nonzero scale by pointwise division on the grid. For $j=1,2$, membership in
$$
 K_j=I+(A-jB)
$$
now tests vanishing precisely at the grid points $(jn,n)$.

Use a uniformly computable family of rooted trees on the natural numbers whose ill-founded indices are $\Sigma^1_1$-complete, for example primitive recursive prefix tests as in [the proof of Theorem 4.10 of the interpolation reference](https://hexagonmath.org/pdf/2612.00734v1). By the Davis–Putnam–Robinson–Matiyasevich theorem a fixed polynomial $P(e,u,v,\mathbf w)$ with existential natural witnesses expresses that $v$ codes an immediate child of $u$ in tree $e$.

Take horizontal natural sequences $H,\mathbf W$ and a vertical natural sequence $V$. Impose
$$
 H-V\in K_1,\qquad B P(e,H,V,\mathbf W)\in K_2.
$$
Thus $V_n=H_n$ and $H_{2n}$ is a child of $H_n$ for every nonzero integer $n$. Reading indices $1,2,4,8,\ldots$ gives an infinite branch after prepending the ancestors of the first node. Conversely, from a branch put the node of depth $v_2(|n|)$ at each $n\ne0$, where $v_2$ is the exponent of two. Choose the witnesses independently at those indices and arbitrary natural values at zero. This proves hardness.

The upper bound for computable coefficients follows by existentially quantifying arrays of fast Cauchy names of Taylor coefficients. Boundedness of the partial sums of the absolute majorants on all integral polydiscs is arithmetical in the arrays, as are equality and the coefficient identities given by finite convolution.

## One coefficient

For the corollary, require three unknown units summing to $F$. They are a permutation of the three given exponentials by [Borel's independence theorem](https://doi.org/10.4153/CJM-1976-094-9). Indeed pairwise nonproportional units are linearly independent over the constants. Restrict to a line on which the finitely many nonconstant ratios stay nonconstant by choosing a common point and direction of nonzero directional derivative. Thus each of the three distinct proportionality classes on the known side requires one matching summand, necessarily equal to it.

Use the first two recovered units as $p,q$ after a complex linear coordinate change, and the third minus one as $h$. Every permutation works by the hypotheses. In the displayed example the common-period condition follows from rational independence of $1,\sqrt2,\sqrt3$. All results extend to extra unused variables by restriction and projection.

*Status.* Written proof. The argument requires a grid marker or a way to recover one. It leaves open both the case of the two independent exponentials alone and the case of the coordinate polynomials alone.

