# A single cubic coefficient recovers two coordinates

**Theorem.** Let $s\ge2$ and let $R$ be any ring with

$$
\mathbb Z[x,y]\subseteq R\subseteq\mathcal O(\mathbb C^s),
$$

where $x,y$ are the first two coordinates. For the single coefficient

$$
g=xy(x+y)
$$

solvability over $R$ of finite polynomial systems with coefficients in $\mathbb Z[g]$ is $\Sigma^0_1$-hard. The same conclusion holds with $g=F(x,y)$ for every fixed homogeneous binary form over $\mathbb Z$ of degree $d\ge3$ with no repeated linear factor over $\mathbb C$.

The same reduction works for every ring in this interval. A positive instance has integral polynomial witnesses, while a negative instance has no entire witnesses. This gives a class of single polynomial coefficients for the first part of [*The decidability frontier of Diophantine problems*, Question 7.28](https://hexagonmath.org/pdf/2612.00860v1#page=108). It does not establish the assertion there for every nonconstant function.

## The rigidity lemma

Let $U,V$ be entire on $\mathbb C^s$ with

$$
F(U,V)=F(x,y).
$$

We show that $(U,V)$ is an invertible complex linear transformation of $(x,y)$ preserving $F$.

Write $F=c\prod_{j=1}^d\ell_j$ with pairwise nonproportional linear forms, and set $A_j=\ell_j(U,V)$. On any affine complex line where $F(x,y)$ is not identically zero all the $A_j$ have only finitely many zeros. In particular, outside a sufficiently large disc in the line parameter, the ratio $A_1/A_2$ omits zero, infinity and the value corresponding to $A_3=0$. The third value is finite and nonzero since $A_3$ is a linear combination of $A_1,A_2$ with both coefficients nonzero.
 By the great Picard theorem the ratio is meromorphic at infinity, hence rational on the line. Every $A_j/A_2$ is rational as well, and therefore

$$
A_2^d=\frac{F(x,y)}{c\prod_j(A_j/A_2)}
$$

is rational. An entire function whose $d$th power is rational is a polynomial, by the polynomial growth bound. It follows that every $A_j$, and thus both $U,V$, are polynomials on the line.

If the largest degree among the $A_j$ on that line is $e$, at most one of them can have degree smaller than $e$. Otherwise two independent forms of smaller degree would express every other one as their linear combination. Thus $(d-1)e\le d$, so $e\le1$. At every point with $F(x,y)\ne0$, every line through the point is eligible. All second directional derivatives of $U,V$ vanish on this open set, hence everywhere. Both are affine linear.

Returning to the global polynomial identity, all $d$ factors $A_j$ must have degree one since their product has degree $d$. By unique factorization they are scalar multiples of the distinct homogeneous factors of $F(x,y)$ in some order. Inverting the first two forms now proves the claimed linearity and invertibility.

For $xy(x+y)$ the only equation needed for this step is $UV(U+V)=g$. The possible changes of coordinates form a finite group, since their projectivizations permute at least three distinct points of the projective line and the scalar kernel consists of $d$th roots of unity.

## Reduction and scope

Use the systems over $\mathbb Z[x,y]$ from *An integral sandwich theorem for Hilbert's tenth problem*. Replace the two coordinate symbols by unknowns $U,V$ and append $F(U,V)=g$. A positive instance works with $U=x,V=y$ and the original integral polynomial witnesses. Conversely, any solution in $R$ gives entire witnesses. The lemma permits an inverse linear change of the first two variables, followed by restriction to the coordinate plane. This gives a solution of the original system by continuous complex-valued functions on $\mathbb C^2$, which suffices for the reduction.

Over the full entire-function ring one can also precompose $F$ by any holomorphic automorphism of the domain, since pullback gives a ring isomorphism preserving the named coefficient in the two presentations.

For comparison, over the full entire-function ring any nonconstant polynomial coefficient of degree at most two reduces exactly to a one-variable problem. If the quadratic part has rank at least two, diagonalize it over $\mathbb C$ and complete squares. On the first two coordinates the resulting form $u^2+v^2$ becomes a product of two independent linear coordinates. Setting one to one and all other coordinates to zero gives an affine section of the polynomial, allowing for the constant shift. The same section argument applies if the linear part is nonzero on the radical of the quadratic part. Pullback by the polynomial and restriction along the section then give equivalence to solvability over $\mathcal O(\mathbb C)$ with its coordinate named. In the remaining rank-one case the coefficient is a polynomial of one affine coordinate, and projection and restriction give the one-variable problem with that polynomial named. No decidability assertion for these one-variable cases is used.
