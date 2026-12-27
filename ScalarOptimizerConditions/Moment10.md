# A sharp scalar Hermite game through five eighths

Let $\Pi_j$ be orthogonal projection to total Hermite degree $j$ in standard Gaussian space. Set $A=\sqrt{2/\pi}$. We prove
$$
 \boxed{\displaystyle\sup_{f,g}\langle f,(\Pi_1-a\Pi_3)g\rangle
     =A^2(1-a/6)\qquad(0\le a\le5/8).}
$$
Here $f,g$ are arbitrary real measurable tests bounded by one in any number of Gaussian coordinates, including countably many. The value at $5/8$ is $43/(24\pi)$. A common sign of one linear coordinate attains equality.

This extends the range in *A sharp negative cubic game through three fifths*. As there, [Galatan's Theorem 1.1](https://hexagonmath.org/pdf/2612.04540) handles large disagreement. The new step for small disagreement assigns each pair of absolute coordinate values a fractional split of its contribution to a quadratic form. A bilinear interpolation and [an integer certificate](moment10.py) verify the required bound simultaneously over all pairs.

For the [Gaussian dual problem of Heilman, Jones and Malavolta](https://arxiv.org/pdf/2610.10477), this excludes any game in the displayed family from minimizing the scalar value. Indeed $43/(24\pi)>1000/1773$, the latter an upper bound on the reciprocal Grothendieck constant from that paper. The exact infimum over all profiles remains open.

## 1. Reduction

One may restrict to finitely many coordinates by conditional expectation and $L^2$ convergence. A common sign of a standard normal $X$ has first and third normalized moments $A$ and $-A/\sqrt6$. This gives the lower bound. At $a=0$ each first projection has norm at most $A$ by testing along its own direction. By interpolation we need only prove the upper bound for $a=5/8$.

Use odd signs by successively optimizing each side. Put $u=(f+g)/2$, $v=(f-g)/2$ and choose a first coordinate $X$ such that $\Pi_1u=A(1-z)X$, $0\le z\le1$. Write $Y$ for the remaining coordinates. Then
$$
 M:=\mathbb E |X||v|\le Az,
 \qquad \|\Pi_3u\|_2^2\ge A^2(1-3z)_+^2/6 .
$$
Indeed $|u|+|v|=1$ and $\mathbb E X^3u\le 2A$. For the second inequality use the test $(3X-X^3)/\sqrt6$. The score equals $\|\Pi_1u\|_2^2-a\|\Pi_3u\|_2^2+aW$ with
$$
 W=\|\Pi_3v\|_2^2-a^{-1}\|\Pi_1v\|_2^2.
$$
Consequently our goal follows from
$$
 W/A^2\le L(z)=\tfrac85(2z-z^2)-\tfrac16+(1-3z)_+^2/6.
$$
Galatan's inequality $\mathbb E|\Pi_3v|\le A\|\Pi_3v\|_2$, paired with $|v|\le1$, gives $W\le A^2$. Set $C=2.085$. We have $L(1/C)>1$ and $L$ is increasing up to one. On $0<z\le1/C$ the ratio $L(z)/z$ is decreasing, by differentiation on either side of $1/3$. It therefore suffices to prove
$$
 W\le C A M. \tag{1}
$$

## 2. Adjusting both parities

For each fixed $Y$ put $m_j=\mathbb E_X[X^jv]$ and $h_j=\mathbb E_X[\mathrm{He}_j(X)v]/\sqrt{j!}$ for the probabilists' Hermite polynomials. With $P_j$ denoting degree projection in $Y$ we have
$$
 W=\sum_{j=0}^3\|P_{3-j}h_j\|_2^2-a^{-1}(\|P_1m_0\|_2^2+\|P_0m_1\|_2^2).
$$
Estimate $\|P_3m_0\|_2^2\le\|m_0\|_2^2-\|P_1m_0\|_2^2$ and $\|P_2m_1\|_2^2\le\|m_1\|_2^2-\|P_0m_1\|_2^2$. Completing squares using $h_2=(m_2-m_0)/\sqrt2$, $h_3=(m_3-3m_1)/\sqrt6$ gives
$$
 W\le\mathbb E_Y\left[m_0^2+c(m_2-\theta m_0)^2+m_1^2+k(m_3-\eta m_1)^2\right],\tag{2}
$$
where
$$
 \theta=0.26,\quad c=0.56,\quad \eta=2.1,\quad k=0.176 .
$$
In detail $\|B-rD\|^2/j-(1+a^{-1})\|D\|^2\le \|B\|^2/(j-5r^2/13)$ for positive denominator. Use $(j,r)=(2,1-\theta),(6,3-\eta)$ with $D=P_1m_0,P_0m_1$ respectively and $B$ the same projection of the corresponding adjusted moment. The reciprocal denominators are less than $c,k$ respectively.

## 3. Splitting the kernel

For $x,y\ge0$ define
$$
 E(x,y)=1+c(x^2-\theta)(y^2-\theta),\qquad
 O(x,y)=xy[1+k(x^2-\eta)(y^2-\eta)],\qquad
 K(x,y)=\max(|E(x,y)|,|O(x,y)|).
$$
The bracket of (2) integrates $v(X,Y)v(X',Y)$ against the kernel $E(x,y)+\operatorname{sgn}(XX')O(x,y)$ for independent normals $X,X'$ with magnitudes $x,y$. For fixed sign of $X$ the mean absolute kernel over the two signs of $X'$ is $K(x,y)$.

We construct a nonnegative function $B(x,y)$ satisfying almost everywhere
$$
 B(x,y)+B(y,x)\ge2K(x,y),\qquad
 \int_0^\infty B(x,y)e^{-y^2/2}\,dy\le Cx .\tag{3}
$$
To see sufficiency, split the absolute kernel into shares proportional to $B(x,y)$ and $B(y,x)$, using equal shares if both vanish. For the first share drop the factor $|v(X',Y)|$, bounded by one, and for the other drop $|v(X,Y)|$. By exchange symmetry the costs are equal. Averaging over the dropped coordinate's sign and using the first part of (3), their sum is at most
$$
 \mathbb E_X\left[|v(X,Y)| A\int_0^\infty B(|X|,y)e^{-y^2/2}\,dy\right].
$$
Now (3) and averaging over $Y$ give (1).

### Small arguments and tails

Use the intervals $(0,1/4)$, $(1/4,8)$ and $(8,\infty)$, called small, middle and tail respectively. Boundaries have zero mass. Assigning a pair entirely to $x$ means taking $B(x,y)=2K(x,y)$ and $B(y,x)=0$. For two small arguments assign to the larger one. There $K\le1+c\theta^2$ directly, so the cost is at most $2(1+c\theta^2)x<2.0849x$.

For a pair with larger argument $y>8$, assign to the smaller $x$ if $x\ge y^{-4}$, otherwise to $y$. We use $2K(x,y)\le4(1+x)^3(1+y)^3$, by expansion. For $x\le8$ the resulting cost is less than $0.0001x$. Indeed for $x<1/4$ use $1\le xy^4$ on the assigned region and $(1+x)^3<2$, to bound it by
$$
 64x\int_8^\infty y^7 e^{-y^2/2}dy.
$$
For $1/4\le x\le8$ use instead $32\cdot9^3\int_8^\infty y^3 e^{-y^2/2}dy$. These bounds follow using $1+y\le2y$. The two integrals are $(8^6+6\cdot8^4+24\cdot8^2+48)e^{-32}$ and $66e^{-32}$, with $e^{-32}<2\cdot10^{-14}$. For $x>8$ the cost from smaller arguments is at most $64/x$ by their length $x^{-4}$. The cost from larger ones is at most $32(1+x)^3(x^2+2)e^{-x^2/2}<1$ by monotonicity. Together these fit within $Cx$.

### Middle arguments

It remains to give a budget of $2.0849x$ for middle $x$ against all $y\le8$, assigning nothing to a small argument in a mixed pair. Put $n=48$ and use vertices $x_i=i/n$, $0\le i\le8n$. Write $z_i=x_i+1/n$ and
$$
 D_{ij}=n^{-2}\max\left\{\tfrac c4(z_j^2+\theta),\tfrac{3k}4 z_i z_j(z_j^2+\eta)\right\},
 \qquad K_{ij}=K(x_i,x_j)+D_{ij}+D_{ji}.
$$
The bilinear interpolant of $K_{ij}$ majorizes $K$. Indeed the error of linear interpolation is bounded by the supremum of the absolute second derivative times $1/(8n^2)$. On any cell each of its corners supplies via $D_{ij}$ this error bound in the first variable for both polynomials and their negatives. Use $D_{ji}$ for the other variable and compose the two interpolations. Taking the maximum preserves the majorization.

On the middle square use vertex values
$$
 B_{ij}=2 K_{ij}\frac{f_i}{f_i+f_j}
$$
for positive integer weights $f_i$ supplied by the checker. On the rectangle with middle first coordinate and small second coordinate use $2K_{ij}$, and on the transpose use zero. Interpolate bilinearly on each rectangle, allowing different limits at their shared boundary. This gives the first inequality in (3).

To bound the integral, majorize $e^{-y^2/2}$ by a linear interpolant. Take upper values $d_j$ of the density at each vertex, then augment each by at least
$$
 \frac{1+z_j^2}{8n^2}d_{\max(j-1,0)}.
$$
This covers the second derivative error on either adjacent cell. Denote the augmented values by $b_j$. The integral of the linear basis function of vertex $j$ times this density majorant is the sum of $(2b_j+b_l)/(6n)$ over neighboring vertices $l$ in the rectangle. Thus the cost bound with this density reduces to a linear inequality at each middle vertex, since both the bound and the integrated interpolant are linear between successive vertices.

The [checker](moment10.py) evaluates $K_{ij}$ exactly in units $1/(10^7 n^6)$. It upper bounds the density by raising the degree 20 Taylor upper bound of $e^{-x_j^2/32}$ to the sixteenth power and rounding up in units $10^{-20}$. It proposes integer weights using floating point balancing and verifies positivity and all 373 cost inequalities with integers, rounding the rational contributions upward. Only the verified inequalities enter the proof. This completes (3).

The gap from $5/8$ to the known local instability at $2/3$ remains unresolved here. The argument concerns a specified two-level multiplier, leaving the full scalar minimization open.
