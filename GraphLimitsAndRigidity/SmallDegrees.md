# Hadamard powers at large odd girth through degree 40

For a finite simple graph $G$, let $P(G)$ consist of the real symmetric positive semidefinite matrices indexed by its vertices with nonnegative entries and zeros at all distinct nonadjacent pairs. Write $A^{\circ p}$ for the entrywise power with $0^p=0$ for $p>0$. The critical exponent $\mathrm{CE}(G)$ is the infimum of the $a\ge 0$ for which every $p>a$ preserves $P(G)$. The odd girth is the length of a shortest odd cycle, or infinity when there is none.

**Theorem.** There is an absolute integer $g_0$ such that if $G$ has maximum degree at most $40$ and odd girth at least $g_0$, every real power $p\ge 1$ preserves $P(G)$. In particular, for every integer $2\le D\le 40$, the suprema of $\mathrm{CE}(G)$ over graphs of maximum degree at most $D$ with either girth or odd girth at least $g$ are both $1$ for every $g\ge g_0$. For $D=1$ both suprema are $0$.

This gives an affirmative answer in these degrees to the second question in Section 7 of Yiheng Fang, [*Hadamard critical exponents of bounded-degree graphs at large odd girth*](https://hexagonmath.org/pdf/2701.00076v1). We use the tree construction of Fang's Lemma 2.1 with a vertex-dependent change of the diagonal. The key estimate controls the derivative of the entrywise power on the kernel, including vertices incident to an edge of weight arbitrarily close to one. All logarithms are natural.

## A scalar inequality with a remainder

For $x\ge 0$ put

$$
f(x)=\sqrt{x(1+x)},\qquad
L(x)=f(x)|2+\log f(x)|,\qquad
H(x)=(1+x)(2+\log(1+x))-2,
$$

with $L(0)=0$. There is an absolute $a<1/20$ such that $L(x)\le H(x)+a$ for all $x\ge 0$.

Indeed, when $2+\log f(x)<0$, the maximum of $-v(2+\log v)$ over $v>0$ is $e^{-3}<1/20$, and $H(x)\ge 0$. The strict inequality follows, for example, by summing the exponential series for $e^3$ through degree eight. Otherwise take $t=\sqrt{x/(1+x)}$. For $x>0$ we have

$$
L(x)-H(x)
=\frac{2t}{1+t}+\frac{t\log t}{1-t^2}
+\frac{\log(1-t^2)}{1+t}
\le \frac{2t^2(1-t-t^2)}{(1+t)^2(2-t^2)}.
$$

Here $\log r\le -2(1-r)/(1+r)$ for $0<r\le 1$, by differentiation. The rational expression is strictly less than $1/20$ throughout the closed interval $[0,1]$. After clearing denominators this amounts to positivity of

$$
2+4t-39t^2+38t^3+39t^4.
$$

Use $t^4\ge 0.8t^3-0.16t^2$, which follows from $t^2(t-0.4)^2\ge 0$. With $u=t-0.4$, the resulting lower bound is

$$
0.7904+1.024u+(37.8+69.2u)u^2
\ge 0.7904+1.024u+10u^2>0.
$$

Compactness now gives the common constant $a$.

For a nonempty list of at most $40$ nonnegative numbers $x_j$, write

$$
X=\sum_j x_j,\qquad S=1+X,\qquad M=\max_j x_j,\qquad Y=X-M,\qquad \Delta=1+Y.
$$

We claim that for an absolute $c>0$,

$$
S(2+\log S)-\sum_j L(x_j)
\ge c\Delta\left(1+\log\frac{S}{\Delta}\right). \tag{1}
$$

The convex function $H$ vanishes at zero and is superadditive on the nonnegative axis. Keeping the error at one largest coordinate, the left side of (1) is at least

$$
2-40a+\big[H(M)+a-L(M)\big]+H(X)-H(M)-H(Y).
$$

The bracket is nonnegative and equals $\tfrac12\log M+O(1)$ as $M\to\infty$, since $f(M)=M+\tfrac12+O(M^{-1})$. The last three terms outside the bracket give

$$
H(X)-H(M)-H(Y)
=\int_0^Y\log\left(1+\frac{M}{1+v}\right)\,dv
\ge Y\log(S/\Delta).
$$

For $X\ge 1$, we have $M\ge X/40$ and $M/S\ge 1/80$. Thus $\log(S/\Delta)$ is bounded below by a positive constant. The term $2-40a$ together with the bracket controls $1+\log S$ up to a positive constant, and the integral controls $Y(1+\log(S/\Delta))$. For $X\le 1$ the strictly positive term $2-40a$ suffices. This proves (1).

## A representation from finite trees

Let $W$ be a symmetric matrix with diagonal zero and entries in $[0,1)$ such that $I+W$ is positive semidefinite. Use its positive edges as the graph and discard isolated vertices. Suppose that the odd girth exceeds $2n+1$ for an integer $n\ge 3$. We will construct numbers $0<\delta_i\le 1$, $d_i=1+\kappa\delta_i$ with $\kappa=4/n$, positive $y_i$, and positive edge parameters $x_{ij}=x_{ji}$ such that

$$
w_{ij}=\sqrt{y_i y_j}\,f(x_{ij}),\qquad
y_i\left(1+\sum_{j\sim i}x_{ij}\right)=d_i,\qquad
y_i\ge\kappa\delta_i,\qquad
d_i-y_i\max_{j\sim i}x_{ij}\ge\delta_i. \tag{2}
$$

Start with the directed recursion

$$
r_{ij}^{(0)}=0,\qquad
r_{ij}^{(h+1)}
=\frac{w_{ij}^2}{1-\sum_{k\sim j,\,k\ne i}r_{jk}^{(h)}}
\quad (0\le h<n).
$$

The terms increase weakly with $h$ and have row sums at most $1$. To see the row bound, first shrink $W$ by a common factor in $(0,1)$ so that the input is positive definite. Each induced ball of radius $n$ is bipartite by distance parity, since a same-parity edge yields an odd closed walk of length at most $2n+1$. A diagonal sign change makes $I-W$ positive definite on the ball. Root the tree of walks of length at most $h\le n$ without immediate reversals at a vertex of the graph. Give each tree edge the weight of its image. Above any base edge the tree edges form a matching between the two endpoint fibers. Replacing a vector on the tree by the vector of its Euclidean norms on fibers preserves its norm and can only increase the adjacency quadratic form by Cauchy–Schwarz. Thus $I-W_{\rm tree}$ is positive definite. Eliminating leaves by Schur complements subtracts the squared edge weight divided by the leaf pivot from the parent pivot. The final root pivot is $1-\sum_j r_{ij}^{(h)}$, proving the strict row bound for the shrunk matrix. In passing to the original matrix, the denominator for $h\ge 1$ is bounded below by $r_{ji}^{(h)}$, which is at least the squared shrunk edge weight by induction. Hence the recursion passes to the limit with positive denominators. Monotonicity follows by induction in the recursion.

Put $r_{ij}=n^{-1}\sum_{h=1}^n r_{ij}^{(h)}$, $s_i=\sum_j r_{ij}$, $m_i=\max_j r_{ij}$, $\delta_i=1-m_i$. We have $\delta_i>0$ since $r_{ij}^{(1)}=w_{ij}^2<1$. We claim

$$
w_{ij}^2\le r_{ji}(d_i-s_i+r_{ij}). \tag{3}
$$

If $r_{ij}=m_i$, average the denominators for $r_{ji}^{(h+1)}$ over $0\le h<n$. Their mean equals

$$
1-s_i+r_{ij}+\frac1n\sum_{k\sim i,\,k\ne j}r_{ik}^{(n)}
\le 1-s_i+r_{ij}+\delta_i/n,
$$

using $r_{ij}^{(n)}\ge m_i$. Cauchy–Schwarz applied to the products of the square roots of the denominators and their corresponding recursion values proves (3). Otherwise put $v=1-s_i+r_{ij}\le\delta_i$. Use only $1\le h<n$. The denominators sum to at most $nv$, and the corresponding values sum to at most $nr_{ji}$. Thus

$$
w_{ij}^2\le \left(\frac{n}{n-1}\right)^2 r_{ji}v
\le r_{ji}(v+\kappa\delta_i),
$$

since $(n/(n-1))^2\le 1+4/n$ for $n\ge 3$.

Iterate the recursion anew from zero with $d_j$ replacing $1$ in its denominator. Inequality (3) bounds the iterates from above by $r_{ij}$, and the denominators stay at least $d_j-s_j>0$. The monotone limit $b_{ij}\le r_{ij}$ satisfies

$$
y_i=d_i-\sum_j b_{ij},\qquad w_{ij}^2=b_{ji}(y_i+b_{ij})=b_{ij}(y_j+b_{ji}).
$$

It follows that $x_{ij}=b_{ij}/y_i=b_{ji}/y_j$. These choices give (2), since $\sum_j b_{ij}\le 1$ and $\max_j b_{ij}\le m_i$.

## The derivative on the kernel

Assume also that the maximum degree is at most $40$. Define $K_{ij}=w_{ij}\log w_{ij}$ on the positive edges, and set all other entries to zero. For every nonzero $z$ in the kernel of $I+W$ we will show $z^\top Kz>0$ once $n$ is sufficiently large, uniformly in the graph and the weights.

Set $\theta_i=2-\log y_i$. By (2),

$$
\log w_{ij}=2+\log f(x_{ij})-\frac{\theta_i+\theta_j}{2}.
$$

Using $Wz=-z$ for the last term and $2\sqrt{y_i y_j}|z_i z_j|\le y_i z_i^2+y_j z_j^2$ for the rest gives

$$
z^\top Kz\ge \sum_i z_i^2\left(\theta_i-y_i\sum_{j\sim i}L(x_{ij})\right).
$$

Apply (1) in each row, suppressing the vertex index. Here $S=d/y$ and $y\Delta=d-yM\ge\delta$. The row coefficient is at least

$$
c\,y\Delta\left(1+\log\frac{d}{y\Delta}\right)
-(d-1)(2+\log S)-\log d.
$$

The function $v\mapsto v(1+\log(d/v))$ is increasing on $(0,d]$. The first term is therefore at least $c\delta(1+\log(1/\delta))$. For $\kappa\le 1$ the absolute size of the two subtracted terms together is at most

$$
\kappa\delta\left(3+\log(2/\kappa)+\log(1/\delta)\right),
$$

because $y\ge\kappa\delta$ and $d\le 2$. Choosing $n$ so large that $\kappa(3+\log(2/\kappa))<c$ makes every coefficient strictly positive.

## From the derivative to all powers

Discard zero diagonal entries of a matrix in $P(G)$, whose rows and columns vanish by the two-by-two principal minors. Positive diagonal congruence normalizes the remaining diagonal to one and commutes with entrywise powers after raising the diagonal factors to the same power. The resulting matrix is $I+W$ with $0\le w_{ij}\le 1$. A weight equal to one forces identical unit Gram vectors at the endpoints. Since the support is triangle-free, the two vertices are an isolated pair and their block stays positive semidefinite for all positive powers. Isolated vertices can also be removed.

Fix $n$ as above and take $g_0=2n+2$. On the remaining graph consider $A(p)=I+W^{\circ p}$ for $p\ge 1$. At every $p$ for which $A(p)$ is positive semidefinite and singular, its derivative is strictly positive on the nonzero kernel vectors. Indeed, apply the kernel estimate to $W^{\circ p}$ and divide the resulting logarithmic derivative matrix by $p$. Consequently $A(p+h)$ is positive definite for all sufficiently small $h>0$. In the splitting into kernel and orthogonal complement, the complement block remains positive definite, the off-diagonal block is $O(h)$, and the Schur complement on the kernel is $h$ times a positive definite matrix plus $O(h^2)$. At positive definite points continuity gives the same rightward conclusion.

If a power failed, the infimum of the failing powers in $[1,\infty)$ would be a positive semidefinite point by continuity and the initial condition. The rightward conclusion contradicts the definition of this infimum. This proves preservation.

The three-vertex path attains exponent one. Take its two edge weights equal to $1/\sqrt 2$ and its diagonal equal to one. The center Schur complement is zero and becomes $1-2^{1-p}<0$ for $0<p<1$. This path meets every girth restriction. For maximum degree one all components have at most two vertices, so all positive powers preserve positivity by the two-by-two determinant condition.
