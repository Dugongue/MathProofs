# Analytic completeness from a sum of three linear exponentials

**Theorem.** For every $d\ge2$, use the single computable entire coefficient

$$
F(z_1,\ldots,z_d)=e^{2\pi i z_1}+e^{2\pi i z_2}+2^{z_1+z_2}.
$$

Solvability of finite polynomial systems over $\mathbb Z[F]$ in $\mathcal O(\mathbb C^d)$ is $\Sigma^1_1$-complete under computable many-one reductions. The reduction uses one fixed system template with a varying integer parameter. The function $F$ has exponential type. No coordinate or noninteger scalar is named independently.

With any fixed finite list of complex **constant** coefficients alone the problem is decidable. Indeed evaluation at one point and constant solutions reduce solvability exactly to solvability over $\mathbb C$. Quantifier elimination for algebraically closed fields reduces this to polynomial identities of the fixed tuple. Their ideal over $\mathbb Q$ has a finite basis, which can be fixed in the algorithm. For a single named scalar this means using its minimal polynomial if algebraic and formal polynomial equality if transcendental. This statement is nonuniform in the tuple and does not assume that algebraicity can be detected from a computable name.

The construction adapts the interpolation method of [*Polynomial equations at the top of the analytical hierarchy*, Section 4](https://hexagonmath.org/pdf/2612.00734v1). We give the argument in dimension two. Higher dimensions follow by restriction to the coordinate plane and pullback. All ideal memberships below mean finite polynomial equations with fresh multipliers, and being a unit is expressed by adjoining an inverse.

## 1. Separating the three summands

Write $q_j=e^{2\pi i z_j}$ and $r=2^{z_1+z_2}$. Require three unknown units $U,V,W$ to satisfy

$$
U+V+W=F .
$$

These must be a permutation of $q_1,q_2,r$. By [Borel's theorem on exponential independence](https://doi.org/10.4153/CJM-1976-094-9), pairwise nonproportional entire units are linearly independent over the complex constants. The several-variable version follows by restriction to a generic line. For each nonconstant ratio its differential is nonzero on a dense open set, so one can find a common point of nonvanishing and a direction avoiding the finitely many kernels. Group all six terms by proportionality in the displayed identity. The three known units have distinct classes, so each needs a distinct matching term, necessarily with coefficient one.

Add unknowns $A,B$ satisfying

$$
A^2=U,\qquad B^2=V,\qquad A-B\in(U-1,V-1,W-1).
$$

At $(n,-n)$ for $n\in\mathbb Z$, a square root of $r$ is constant up to one global sign. A square root of either $q_j$ alternates as $\pm(-1)^n$. The signs are global because the quotient of two roots takes values in $\{1,-1\}$ on a connected domain. Hence neither $U$ nor $V$ can be $r$. Conversely if $U,V$ are the two coordinate exponentials, the roots $e^{\pi i z_j}$ agree at all these points, which suffices for ideal membership by Section 2. Thus $W=r$ and the remaining interchange simply swaps the coordinates.

## 2. Ideals of the grid

Restriction identifies the quotient by $(q_2-1)$ with the product of the entire-function rings of the horizontal lines $z_2=n$, $n\in\mathbb Z$. Arbitrary families extend by the extension theorem for closed analytic subsets of Stein space, and the kernel is given by division at the simple zeros of $q_2-1$. The vertical statement is identical. See [Lemmas 4.2–4.4 of the interpolation reference](https://hexagonmath.org/pdf/2612.00734v1#page=33).

Similarly the quotient by $(q_1-1,q_2-1)$ is the ring of all complex-valued functions on $\mathbb Z^2$. To check the kernel, restrict an entire function vanishing on the grid to each horizontal line, divide there by $q_1-1$, extend the resulting family and subtract its multiple of $q_1-1$. The remainder is divisible by $q_2-1$. Surjectivity follows by the same extension theorem.

It follows by pointwise division on the grid that

$$
I_0=(q_1-1,q_2-1,r-1),\qquad
I_1=(q_1-1,q_2-1,2r-1)
$$

are exactly the ideals of functions vanishing on the grid points $(m,n)$ satisfying respectively $m+n=0$ and $m+n=-1$.

## 3. Integer constants on a line

On the horizontal line $z_2=n$ write $z=z_1$, $q=e^{2\pi i z}$, $r=2^{z+n}$, and let $z_0=-n$. The ideal $J=(q-1,r-1)$ on the line tests vanishing at $z_0$. Indeed modulo $q-1$ we have all functions on the integers by entire interpolation and simple-zero division, and $r-1$ vanishes there only at $z_0$.

For a constant $m$, impose

$$
U\text{ a unit},\qquad U-1\in J,\qquad
q-1=(U-1)W,\qquad W-m\in J,
$$

using fresh variables. The constant condition on $m$ itself is existential. Require a unit $b$ with $b-1$ also a unit to express a constant avoiding zero and one, by Picard. Any complex constant is a sum of two such constants, so two copies and a sum express all constants.

We claim the displayed system defines exactly the nonzero integers. Since $U(z_0)=1$ and $q-1$ is not identically zero, $U$ is nonconstant. Its one-points are simple and are among the integers. We now prove that $U$ is an exponential of an affine function.

Write $U=e^g$ with $g(z)=\sum_{j\ge0}a_j z^j$ entire. The characteristic $T(R,U)$ is the circular mean of $(\operatorname{Re}g)^+$ on radius $R$. Taking Fourier coefficients and using the mean-value property gives, for $j\ge1$,

$$
|a_j|R^j/2\le\operatorname{mean}_{|z|=R}|\operatorname{Re}g|
=2T(R,U)-\operatorname{Re}g(0).
$$

If some $a_j$ with $j\ge2$ were nonzero, then $T(R,U)$ would grow at least quadratically. The integrated counting function of the one-points is $O(R+\log R)$ because they are simple and lie in $\mathbb Z$. Thus the deficiency of one would be one. Zero and infinity are omitted and also have deficiency one, contrary to [Nevanlinna's defect relation](https://people.math.harvard.edu/~siu/math213a/second_main_theorem_of_nevanlinna.pdf#page=2).

It follows that $U=e^{a(z-z_0)}$ for some nonzero $a$. The point $z_0+2\pi i/a$ is an integer, so $2\pi i/a$ is a nonzero integer. Comparing first derivatives at $z_0$ in the equation for $W$ gives

$$
m=W(z_0)=2\pi i/a .
$$

Conversely, for a nonzero integer $m$ use $U=e^{2\pi i(z-z_0)/m}$. Its one-points are simple integers, so the quotient $W$ is entire and has the required value.

Include zero by a disjunction, implemented over the domain on a line with an idempotent selector. Four squares of integers added together now define the natural numbers by Lagrange's theorem. Everything works identically on a vertical line. Imposing these equations modulo $q_2-1$ produces arbitrary horizontal sequences of natural numbers, with all auxiliary witnesses extended independently by Section 2. The equations modulo $q_1-1$ similarly give arbitrary vertical sequences.

## 4. A bi-infinite computation without a distinguished origin

Use the standard $\Sigma^1_1$-complete set of indices of ill-founded primitive recursive trees on $\mathbb N$, with the empty node included. A state is a node together with one of two signs. The allowed transitions are

- from a negative child to its negative parent,
- from the negative root to the positive root,
- from a positive parent to one of its positive children.

A bi-infinite legal run exists exactly when the tree has an infinite branch. Indeed a negative state must reach the root and switch to positive in finitely many forward steps, and every positive forward tail is a branch from some node. Conversely use an infinite branch backwards on the negative side and forwards on the positive side, with the switch between the two root states.

Code states by naturals. The transition relation is computably enumerable uniformly in the tree index $e$, so by the Davis–Putnam–Robinson–Matiyasevich theorem a fixed polynomial $P(e,x,y,\mathbf w)$ expresses it by existential natural witnesses. This is the same source problem and Diophantine encoding used in [the interpolation reference, Theorem 4.10](https://hexagonmath.org/pdf/2612.00734v1).

Take horizontal natural sequences $H,\mathbf W$ and a vertical natural sequence $V$. Impose just

$$
H-V\in I_0,\qquad P(e,H,V,\mathbf W)\in I_1 .
$$

The first says $V_{-n}=H_n$. The second, on $(-n-1,n)$, is therefore exactly the transition from $H_n$ to $H_{n+1}$. All witnesses can be chosen independently by line. This proves the equivalence with a bi-infinite run, and hence hardness. Each part of the system is finite and fixed except for the integer $e$.

Finally $F$ has computable Taylor coefficients. Existentially quantify fast Cauchy names for arrays of Taylor coefficients of the unknowns. Entire convergence is arithmetical in these arrays. On each integral polydisc require bounded finite partial sums of the absolute majorant. Coefficients of products are finite convolutions and equality of complex numbers given by names is arithmetical. This is the required $\Sigma^1_1$ upper bound. $\square$
