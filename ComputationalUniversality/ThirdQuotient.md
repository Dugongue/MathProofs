# The sharp dimension at the third bidual quotient

Let $R X=X^{**}/J_X X$ for a real Banach space $X$ and set
$$
 f(k)=\max\{n: \ \ell_1^n\text{ is finitely representable in every }X
 \text{ with } R^k X\ne0\}.
$$

**Theorem.** $f(3)=8$. The upper bound already holds with a separable counterexample at dimension nine.

[Liu and Shen, Corollary on p. 5](https://arxiv.org/pdf/2612.21526#page=5) give the upper bound for $k=3$. To prove the matching lower bound, use the [permutation criterion](BidualPrefixes.md). It suffices to exhibit three orders on eight points whose prefixes, one from each order, generate every subset by symmetric difference up to taking a complement.

## Three orders

Label the eight points by triples $(x,y,z)\in\mathbb F_2^3$. Take ordinary lexicographic order in each of the variable lists
$$
 (x,y,z),\qquad (y,z,x),\qquad (z,x,y).
$$
We work with Boolean polynomials modulo $x^2=x$, $y^2=y$, $z^2=z$. Every function on the cube is uniquely a multilinear polynomial, by interpolation at zero and one in each variable. Ignore its constant coefficient since complements are allowed. Write $r_x,r_y,r_z$ for the linear coefficients, $d_x,d_y,d_z$ for those of $xy,yz,zx$, and $h$ for that of $xyz$.

For the order beginning with $x$ use a prefix of length $4a_x+2b_x+c_x$, where $a_x,b_x,c_x$ are bits. Its indicator is
$$
a_x(1+x)+b_x(1+x+a_x)(1+y)+
c_x(1+x+a_x)(1+y+b_x)(1+z).
\tag{1}
$$
Indeed the prefix is the disjoint union of a possible half, a possible pair in the next half, and a possible final point. The other two indicators are cyclic rotations. We solve for the bits so the sum realizes any prescribed coefficients. All coefficient equations are over $\mathbb F_2$.

**Odd case, $h=1$.** Two of the three quadratic coefficients agree. Rotate the names cyclically to arrange $d_z=d_x$. Take $(c_x,c_y,c_z)=(1,0,0)$. Expanding (1) and its rotations gives
$$
d_x=1+b_x,\qquad d_y=b_y+1+a_x,\qquad d_z=b_z+1+b_x .
$$
Thus $b_x=1+d_x$ and $b_z=0$. The linear equations become
$$
r_x=a_x+1,\qquad r_y=a_y+d_y,\qquad
r_z=a_z+(1+a_y)b_y+(1+a_x)(1+b_x).
$$
Determine $a_x,a_y$ from the first two, $b_y$ from $d_y$, and finally $a_z$ from $r_z$.

**Even case, $h=0$, with some $d_i=0$.** Set all three $c_i$ to zero. Then $b_i=d_i$ and
$$
r_x=a_x+b_x+(1+a_z)b_z
$$
with its two cyclic rotations. Rotate to put $b_z=0$. The three equations determine $a_x,a_y,a_z$ in order.

**Even case, $h=0$, with all $d_i=1$.** Put $(c_x,c_y,c_z)=(1,1,0)$. The quadratic coefficients are $b_x+b_y$, $b_y+a_x$, $b_z+b_x+a_y$. Hence set
$$
b_x=a_x=1+b_y,\qquad a_y=b_z+b_y.
$$
After this substitution the three linear equations from (1) reduce to
$$
r_y=1+b_z,\qquad r_z=1+a_z,\qquad
r_x=1+b_z+b_z(r_z+b_y).
$$
If there is a zero linear coefficient, rotate names first so $r_y=0$. Then $b_z=1$ and the last equation determines $b_y$. If all linear coefficients are one, $b_z=0$ and the last equation holds automatically. In either case $a_z$ is fixed by $r_z$.

This exhausts the coefficient patterns. The three orders therefore give eight almost isometric $\ell_1$ coordinates by the permutation criterion, proving the theorem.

## Further levels

These orders also give $f(3j+s)\ge7j+1+s$ for $j\ge1$ and $0\le s\le2$. For clarity, the eight-point construction has a version with one fixed point omitted. Each order ends at $(1,1,1)$, and each prefix used above omits this point. Therefore the three orders on the other seven points realize all subsets exactly, since one can prescribe value zero at the omitted point.

To combine several such sets, a prefix chosen within a given set must not disturb the choices in the other sets. Use $j$ disjoint seven-point sets and one distinguished point. For the three orders assigned to a set, put its seven points first in the indicated local orders and append every other point arbitrarily. Prefixes of length at most seven now affect only that set. Use each of the $s$ further orders to control one additional point by putting it first. The distinguished point is untouched, which suffices modulo a common complement.
