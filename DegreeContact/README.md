# The degree threshold for rational nearest points

Consider the following problem over the rationals. Given one affine hypersurface and a rational centre, does a rational point of the hypersurface minimize real Euclidean distance from the centre? An empty real locus gives a negative answer. Minimization here is over the entire real locus.

* Through degree two the problem is decidable, without a smoothness assumption. Positive instances have a rational minimizer of **polynomial bit length** in a dense binary presentation. The conclusions hold for any rational positive definite metric.
* At degree three, assuming a [Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130), the problem is computably enumerable complete even for one fixed smooth rational affine hypersurface and centres on one fixed unit circle. The minimum is always one. Rational points are dense in the real hypersurface, and strict approximation has the optimal height exponent two at each rational centre.
* The same threshold holds for existence of a rational tangency to a given positive-radius sphere, meaning a common point with dependent gradients. One may require smoothness of the hypersurface. In the hard family the sphere only touches from outside and every real intersection point is a tangency.

This concerns a metric constraint added to one equation. No conclusion about the decision problem for a single unconstrained cubic is required.

## 1. A finite multiplier list in degree two

Translate the centre to zero and write
$$
 q(y)=y^{\mathsf T}A y+2b^{\mathsf T}y+c,\qquad
 d(y)^2=y^{\mathsf T}M y
$$
with rational symmetric matrices and $M$ positive definite. If $c=0$ then zero is already a rational nearest point. Otherwise the minimum on a nonempty real zero set is attained by closedness and coercivity. Its squared value $D$ is a real algebraic number determined by real closed field elimination, which also decides emptiness.

Reject irrational $D$ since a rational point has rational squared distance. For the tangency problem use the given positive rational squared radius as $D$, without testing for a minimum or excluding $c=0$.

At a nonzero rational minimizer or tangency point we have
$$
 (\lambda M-A)y=b,\qquad \lambda\in\mathbb Q .
 \tag{1}
$$
Indeed at a smooth minimizer this is the multiplier equation with the proportionality reversed, permissible since $My\ne0$. At a singular point take $\lambda=0$. Rationality follows by reading a nonzero component of $My$.

Write $B=\lambda M-A$. List the rational roots of $\det B$ and of
$$
 (\operatorname{adj}(B)b)^{\mathsf T}M(\operatorname{adj}(B)b)-D(\det B)^2 .
$$
The second polynomial is nonzero by its leading coefficient $-D(\det M)^2$. The list contains every possible multiplier by (1). At each candidate use rational linear algebra to find the affine solution space of (1), discarding inconsistent systems. On the sphere equation within this space,
$$
 q(y)=\lambda D+b^{\mathsf T}y+c .
$$
The right side is constant since $b$ belongs to the image of the symmetric matrix $B$. If that constant is zero, the only remaining test is whether an affine rational space meets the given sphere rationally. This description proves both necessity and sufficiency.


## 2. Heights and a finite search

We first bound the bit length of $D$ for a positive nearest-point instance without appealing to complexity bounds for real elimination. If $B$ is invertible at the minimizing multiplier, obtain a polynomial in $\lambda$ by clearing $(\det B)^2$ in $q(B^{-1}b)=0$. This polynomial is nonzero since $q(B^{-1}b)$ tends to $c\ne0$ at infinity. Otherwise use $\det B=0$. Rational roots in both cases have polynomial bit length by the rational root theorem. Indeed translation and clearing all input denominators give entries of polynomial bit length, and all determinant coefficients have polynomial bit length by the determinant expansion, even after summing up to $2^n n!$ products in $n$ variables. The adjugate expressions have the same bound.

For an invertible $B$ we now obtain $D$ by substitution. For singular $B$ take a rational particular solution $y_0$ by minors. If $\lambda\ne0$ use $D=-(b^{\mathsf T}y_0+c)/\lambda$. If $\lambda=0$ the whole affine solution space consists of zeros of $q$, since the gradient vanishes throughout and one point is a zero. The minimizer must then be the unique metric projection of zero onto that space, obtainable by rational linear equations. These operations preserve polynomial bit length by the same minors bound. This proves the assertion for $D$ and also bounds the candidate data of §1 when $D$ is supplied in the input.

Write any retained affine solution space as $y_0+Vz$, now using $V$ for a full-column-rank rational matrix. The zero-column case is immediate. Otherwise homogenize the last equation to
$$
 Q(z,t)=(t y_0+Vz)^{\mathsf T}M(t y_0+Vz)-Dt^2=0 .
$$
At $t=0$ positive definiteness forces $z=0$. Thus any nonzero rational zero works after division by $t$. Clear denominators to obtain an integral symmetric matrix of polynomial bit length.


Here is a short small-zero argument for completeness. For an integral symmetric matrix in $m$ variables with entries bounded by $H\ge1$ write $Q$ for the form and $B_Q$ for its bilinear form. If isotropic over the rationals choose a nonzero integral zero $x$ of minimal sup norm $X$, necessarily primitive. Set $J=2mH+2$. If $X>J^{m-1}$ consider the fractional parts of $j x/X$ for $0\le j\le J^{m-1}$, omitting a coordinate attaining $X$. Two fall in the same box of side $1/J$. Taking differences gives
$$
 y=s x+e\in\mathbb Z^m,\quad 0<s<1,\quad
 \|e\|_\infty<1/J
$$
with zero error in the omitted coordinate and $sX$ a positive integer below $X$. Thus $0<\|y\|_\infty<X$. The integral vector
$$
 Q(y)x-2B_Q(x,y)y=Q(e)x-2B_Q(x,e)e
$$
is isotropic by expansion and has sup norm at most $3m^2HX/J^2<X$. It cannot vanish, since $Q(y)\ne0$ by minimality and $x,y$ are independent by primitivity of $x$ and the strict norm bounds. This contradiction proves $X\le J^{m-1}$. Hence finite search suffices and the witness has polynomial bit length. Dehomogenization, substitution and translation preserve that bound.

## 3. The cubic side

Take [the sharp contact construction](../PellContact/README.md) with a complete computably enumerable set of rational centres. Its ordered-field description and approximation estimates give the stated hardness and density. The sphere gradient never vanishes there and every real contact is a constrained extremum, so the same witnesses solve the tangency problem. Membership of either problem is computably enumerable by enumerating rational points and testing the polynomial conditions, using real elimination for the global minimum condition. Only the hardness step uses the integer-definition hypothesis.
