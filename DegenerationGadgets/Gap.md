# Symmetric matrix slices at additive cost one

Write $\underline R$ for ordinary complex tensor border rank and $\underline R_{1,2}$ for border rank using terms $a\otimes b^2$, with $b^2=b\otimes b$. All limits below are complex. The lower bound uses David Ganz, [Constant-factor hardness of complex tensor border rank](https://hexagonmath.org/pdf/2612.02657v1), specifically the graph formula and the robust graph gap (Theorems 3.1, 10.3 and 14.6).

**Transfer theorem.** Suppose a tensor with a distinguished last row is

$$
T=\sum_{i=1}^m (p_i\otimes f_i+q_i\otimes z)\otimes c_i
$$

where $f_1,\ldots,f_m,z$ and $c_1,\ldots,c_m$ are bases. Define

$$
S=\sum_i p_i\otimes f_i^2+
\sum_i q_i\otimes(z\otimes f_i+f_i\otimes z).
$$

For any scalars $d_i$, let $t$ be the dimension of the span of the $q_i-d_i p_i$. Then

$$
\underline R(T)\le\underline R(S)\le
\underline R_{1,2}(S)\le m+t+1.
$$

Indeed projecting the last factor by $f_i\mapsto c_i$, $z\mapsto0$ recovers $T$. Subtract the $m$ squares $p_i\otimes(f_i+d_i z)^2$. For a basis $a_j$ of the residual coefficient span the remainder is

$$
a_0\otimes z^2+\sum_{j=1}^t a_j\otimes(z\otimes b_j+b_j\otimes z),
\qquad a_0=-\sum_i d_i^2 p_i,
$$

by expanding the residual coefficients in that basis. Replace each mixed term by

$$
\epsilon^{-1}a_j\otimes((z+\epsilon b_j)^2-z^2).
$$

All copies of $z^2$ combine into one term. This proves the bound with a single common extra square even when the number of columns grows.

## A graph invariant recovered by rounding

Orient a simple graph with $m$ edges arbitrarily. For edge $i=(a,b)$ take $p_i=e_a+e_b$ and $q_i=e_b$ in vertex coordinates. Let $\tau$ be its minimum vertex-cover size. The cited graph formula gives $\underline R(T)=m+\tau$. Choose a covering endpoint of each edge from a minimum cover. Use $d_i=0$ for endpoint $b$ and $d_i=1$ for endpoint $a$. The residual vector is $e_b$ or $-e_a$, so

$$
m+\tau\le\underline R(S)\le\underline R_{1,2}(S)\le m+\tau+1.
$$

In particular take $b$ disjoint copies of the graph **before** forming $S$, with one common $z$ across all copies. The ordinary graph theorem applies to the union and cover numbers add. Either rank $\rho$ of this one tensor satisfies

$$
b(m+\tau)\le\rho\le b(m+\tau)+1.
$$

Already $b=2$ recovers $\tau$ as $\lfloor\rho/2\rfloor-m$. A cover threshold $k$ gives a yes upper bound $b(m+k)+1$ and a no lower bound $b(m+k)+b$. This supplies any polynomial additive separation with linear growth in the number of copies. No general direct-sum assertion about border rank is required.

## Relative gap under perturbation

For every fixed rational $1<\gamma<250/249$ there exists $\eta>0$ for which it is NP-hard on binary symmetric-slice tensors to distinguish

* $\underline R_{1,2}(S)\le s$,
* $\underline R(X)>\gamma s$ for every tensor $X$ with $\|X-S\|_F\le\eta\|S\|_F$.

Choose a fixed rational $\gamma'$ strictly between $\gamma$ and $250/249$. Use the cited hard graph family at factor $\gamma'$ with threshold $r$ and relative radius $\theta$. Set $s=r+1$. On positive instances the upper bound applies. On negative instances projection is a contraction in Frobenius norm, and $\|S\|_F^2=4m$, $\|T\|_F^2=3m$ in the indicated bases. Thus $\eta=\theta\sqrt{3/4}$ suffices, giving the lower bound $\gamma'r>\gamma(r+1)$ for sufficiently large $r$. The finitely many smaller graph sizes in the cited family can be decided directly and replaced by fixed instances of the corresponding answer. Equivalently restrict the hardness reduction to sufficiently large sizes. The perturbation need not respect symmetry.

## A cubic application

Let $x$ denote vertex variables and $y$ the variables indexed by the symmetric factors. Prescribe the entire bidegree $(1,2)$ part of a homogeneous cubic as

$$
F_{1,2}(x,y)=\sum_{i=(a,b)}\big((x_a+x_b)y_i^2+2x_b y_z y_i\big)
$$

where both terms are summed over the edges. Measure error in the symmetric coefficient array, so a cross coefficient is split equally between its two ordered entries. The minimum number of cubes whose prescribed part can approach this array arbitrarily closely is exactly $\underline R_{1,2}(S)$. Indeed the indicated part of $(\ell(x)+u(y))^3$ is $3\ell(x)u(y)^2$, and every term of this kind occurs by dividing the first linear form by three. Taking closures of the projected sums gives equality.

Thus the same additive and robust relative gaps hold for this cubic approximation problem, or equivalently for simultaneously approximating the vertex derivatives at $x=0$ by linear combinations of a common list of squares. The other bidegrees are free along the approximating sequence and can diverge. The assertion does not impose a fixed full cubic or even convergence of the other coefficients.