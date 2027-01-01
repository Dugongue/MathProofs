# Degree 75 is the threshold for a Hadamard critical exponent above one at large girth

For a finite simple graph $G$, let $P(G)$ consist of the real symmetric positive semidefinite matrices indexed by its vertices with nonnegative entries and zeros at all distinct nonadjacent pairs. Write $A^{\circ p}$ for the entrywise power with $0^p=0$ for $p>0$. The critical exponent $\mathrm{CE}(G)$ is the infimum of the $a\ge 0$ for which every $p>a$ preserves $P(G)$. The odd girth is the length of a shortest odd cycle, or infinity when there is none.

Let $F_o(D)$ and $F_g(D)$ be the limits as $h\to\infty$ of the suprema of $\mathrm{CE}(G)$ over graphs of maximum degree at most $D$ and respectively odd girth or ordinary girth at least $h$.

**Theorem.** For every integer $D\ge 2$,

$$
F_o(D)=F_g(D)=1\quad(2\le D\le 74),\qquad
F_o(D)\ge F_g(D)>1\quad(D\ge 75).
$$

In fact there is an absolute integer $g_0$ such that every real power $p\ge 1$ preserves $P(G)$ when the maximum degree is at most $74$ and the odd girth is at least $g_0$. Conversely, there is a fixed $p>1$ that fails on some $75$-regular graph of arbitrarily large prescribed girth.

The two limiting suprema in the second question of Yiheng Fang, [*Hadamard critical exponents of bounded-degree graphs at large odd girth*, Section 7](https://hexagonmath.org/pdf/2701.00076v1), thus leave the value one at exactly the same degree. This does not settle their equality above the transition. The proof uses the tree construction of Fang's Lemma 2.1 with a vertex-dependent change of the diagonal, a scalar bound on the derivative at a singular input, and a weighted lift on four vertex types.

All logarithms are natural. All terminating decimals used as bounds or parameters below denote exact rationals. For clarity, the following inequalities suffice for the logarithmic estimates.

$$
\begin{aligned}
\log(0.0255)&>-3.66908,& \log(0.34)&>-1.079,\\
-1.0499<\log(0.35)&<-1.0498,&
\log(2.1085)&>0.7458,\\
\log(2.2)&>0.75,&\log(1.625)&<0.5,\\
\log(277/43)&<1.864,&\log(4432/49)&>4.504 .
\end{aligned}
$$

For instance, each follows by writing the argument as $2^m r$ with integer $m$ and $1\le r<2$, then using $\log r+m\log 2$. For $1\le u\le 2$ and $v=(u-1)/(u+1)$ the needed rational bounds are

$$
0\le \log u-2\sum_{j=0}^{6}\frac{v^{2j+1}}{2j+1}
\le\frac{2v^{15}}{15(1-v^2)}.
$$

These follow by integrating the geometric series. The same bounds give $\log 10<2.4$.

## A scalar estimate for 74 incidences

Set

$$
C=2.4542,\qquad \mu=4.2,\qquad a=0.02826,\qquad
f(x)=\sqrt{x(1+x)},\qquad
L(x)=f(x)|C+\log f(x)|,\qquad
J(x)=(1+x)(C+\log(1+x)),
$$

with $L(0)=0$. For a nonempty list of at most $74$ nonnegative numbers $x_j$, put

$$
X=\sum_j x_j,\qquad S=1+X,\qquad M=\max_j x_j,\qquad Y=X-M,\qquad \Delta=1+Y.
$$

We will prove that for some absolute $c>0$,

$$
J(X)-\sum_j L(x_j)
\ge c\Delta\left(1+\log\frac{S}{\Delta}\right). \tag{1}
$$

The main scalar bound is

$$
L(x)\le \mu x+a\qquad (0\le x\le 6/5). \tag{2}
$$

Write $v=f(x)$, so $x=x(v)=(\sqrt{1+4v^2}-1)/2$. If $C+\log v<0$ then $v<0.1$. The tangent to $-v(C+\log v)$ at $v_0=0.0255$ gives the upper bound $0.0255+0.21488v$. Also $x(v)\ge v^2/(1+v^2)$, since $x(v)\le v^2$. For $v\le 0.034$ this gives

$$
L(x)-\mu x\le 0.0255+0.21488v-4.195v^2
\le 0.0255+\frac{0.21488^2}{16.78}<a.
$$

For $0.034\le v\le 0.1$, replace $4.195$ by $4.15$. The resulting quadratic decreases there and at $0.034$ is less than $a$.

For the other sign put $P(v)=v(C+\log v)-\mu x(v)$. We have

$$
P'(v)=1+C+\log v-\frac{2\mu v}{\sqrt{1+4v^2}},\qquad
P''(v)=\frac1v-\frac{2\mu}{(1+4v^2)^{3/2}}.
$$

The function $(1+4v^2)^{3/2}/v$ first decreases and then increases, with minimum at $1/\sqrt 8$. Thus $P$ has at most one interior local maximum, in the interval of strict concavity. In fact $P''<0$ throughout $[0.34,0.35]$, and

$$
P'(0.34)>0,\qquad -0.005<P'(0.35)<0,\qquad P(0.35)<0.02818.
$$

These inequalities follow from the logarithm bounds above and $1.22065<\sqrt{1.49}<1.22066$, $\sqrt{1.4624}>1.209$. The tangent at $0.35$ bounds the local maximum by $0.02818+0.005\cdot 0.01<a$. The endpoint values at zero and $f(6/5)$ are nonpositive, since $f(6/5)<1.625$ and $1.625(C+0.5)<6\mu/5$. This proves (2).

If $M\le 6/5$, (2) and the tangent to $J$ of slope $\mu$ give

$$
J(X)-\sum_j L(x_j)\ge \mu-\exp(\mu-C-1)-74a
>4.2-2.1085-74a>0 .
$$

This implies (1) in this range since $X$ is bounded.

For $x\ge 6/5$ we have $L'(x)<J'(x)$. Indeed, $f'(x)=(1+2x)/(2f(x))$, and

$$
\log\frac{1+x}{f(x)}=\tfrac12\log(1+1/x)>\frac1{1+2x},\qquad
1-\frac1{f'(x)}=\frac1{(1+2x)(1+2x+2f(x))}.
$$

Since $J'(x)=1+C+\log(1+x)<1+4x<1+2x+2f(x)$ there, we obtain $J'(x)-L'(x)>0$. Consequently $L(x)-xJ'(x)$ decreases there and is negative already at $6/5$ by the endpoint estimate for $P$ and $J'(6/5)>\mu$.

Now suppose $M\ge 6/5$. Every coordinate other than one maximum satisfies $L(x_j)\le a+x_jJ'(M)$ by (2) or the last paragraph. We obtain

$$
J(X)-\sum_j L(x_j)
\ge J(M)-L(M)-73a+\int_0^Y\log\left(1+\frac{t}{1+M}\right)\,dt .
$$

The first three terms together are bounded below by a positive constant since $J(6/5)-L(6/5)\ge 2.2(C+0.75)-1.625(C+0.5)>73a$. They grow as $\tfrac12\log M+O(1)$.

To obtain the full remainder in (1), use the steeper slope available at large $M$. There is an absolute $K$ such that

$$
L(x)\le a+Kx+x\log(1+x)\quad(x\ge 0).
$$

This follows from (2) for small $x$ and $f(x)=x+\tfrac12+O(x^{-1})$ at infinity. Hence the contribution to the gap beyond $J(M)-L(M)-73a$ is also bounded below by

$$
Y\left(1+C-K+\log\frac{1+M}{1+Y}\right).
$$

When $(1+M)/(1+Y)$ is sufficiently large this controls $Y(1+\log(S/\Delta))$ by a positive constant factor. If that ratio is bounded above, then $\log(S/\Delta)$ is bounded above. For $Y\ge 1$ the integral in the previous bound controls $Y$ by restricting to $Y/2\le t\le Y$, while for $Y<1$ the constant gap suffices. Finally $M\ge X/74$ so the gap at the maximum controls $1+\log S$. These bounds prove (1).

## A representation from finite trees

Let $W$ be a symmetric matrix with diagonal zero and entries in $[0,1)$ such that $I+W$ is positive semidefinite. Use its positive edges as the graph and discard isolated vertices. Suppose that the odd girth exceeds $2n+1$ for an integer $n\ge 3$. We will construct numbers $0<\delta_i\le 1$, $d_i=1+\kappa\delta_i$ with $\kappa=4/n$, positive $y_i$, and positive edge parameters $x_{ij}=x_{ji}$ such that

$$
w_{ij}=\sqrt{y_i y_j}\,f(x_{ij}),\qquad
y_i\left(1+\sum_{j\sim i}x_{ij}\right)=d_i,\qquad
y_i\ge\kappa\delta_i,\qquad
d_i-y_i\max_{j\sim i}x_{ij}\ge\delta_i. \tag{3}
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
w_{ij}^2\le r_{ji}(d_i-s_i+r_{ij}). \tag{4}
$$

If $r_{ij}=m_i$, average the denominators for $r_{ji}^{(h+1)}$ over $0\le h<n$. Their mean equals

$$
1-s_i+r_{ij}+\frac1n\sum_{k\sim i,\,k\ne j}r_{ik}^{(n)}
\le 1-s_i+r_{ij}+\delta_i/n,
$$

using $r_{ij}^{(n)}\ge m_i$. Cauchy–Schwarz applied to the products of the square roots of the denominators and their corresponding recursion values proves (4). Otherwise put $v=1-s_i+r_{ij}\le\delta_i$. Use only $1\le h<n$. The denominators sum to at most $nv$, and the corresponding values sum to at most $nr_{ji}$. Thus

$$
w_{ij}^2\le \left(\frac{n}{n-1}\right)^2 r_{ji}v
\le r_{ji}(v+\kappa\delta_i),
$$

since $(n/(n-1))^2\le 1+4/n$ for $n\ge 3$.

Iterate the recursion anew from zero with $d_j$ replacing $1$ in its denominator. Inequality (4) bounds the iterates from above by $r_{ij}$, and the denominators stay at least $d_j-s_j>0$. The monotone limit $b_{ij}\le r_{ij}$ satisfies

$$
y_i=d_i-\sum_j b_{ij},\qquad w_{ij}^2=b_{ji}(y_i+b_{ij})=b_{ij}(y_j+b_{ji}).
$$

It follows that $x_{ij}=b_{ij}/y_i=b_{ji}/y_j$. These choices give (3), since $\sum_j b_{ij}\le 1$ and $\max_j b_{ij}\le m_i$.

## The derivative on the kernel

Assume also that the maximum degree is at most $74$. Define $K_{ij}=w_{ij}\log w_{ij}$ on the positive edges, and set all other entries to zero. For every nonzero $z$ in the kernel of $I+W$ we will show $z^\top Kz>0$ once $n$ is sufficiently large, uniformly in the graph and the weights.

Set $\theta_i=C-\log y_i$. By (3),

$$
\log w_{ij}=C+\log f(x_{ij})-\frac{\theta_i+\theta_j}{2}.
$$

Using $Wz=-z$ for the last term and $2\sqrt{y_i y_j}|z_i z_j|\le y_i z_i^2+y_j z_j^2$ for the rest gives

$$
z^\top Kz\ge \sum_i z_i^2\left(\theta_i-y_i\sum_{j\sim i}L(x_{ij})\right).
$$

Apply (1) in each row, suppressing the vertex index. Here $S=d/y$ and $y\Delta=d-yM\ge\delta$. The row coefficient is at least

$$
c\,y\Delta\left(1+\log\frac{d}{y\Delta}\right)
-(d-1)(C+\log S)-\log d.
$$

The function $v\mapsto v(1+\log(d/v))$ is increasing on $(0,d]$. The first term is therefore at least $c\delta(1+\log(1/\delta))$. For $\kappa\le 1$ the absolute size of the two subtracted terms together is at most

$$
\kappa\delta\left(C+1+\log(2/\kappa)+\log(1/\delta)\right),
$$

because $y\ge\kappa\delta$ and $d\le 2$. Choosing $n$ so large that $\kappa(C+1+\log(2/\kappa))<c$ makes every coefficient strictly positive.

## From the derivative to all powers

Discard zero diagonal entries of a matrix in $P(G)$, whose rows and columns vanish by the two-by-two principal minors. Positive diagonal congruence normalizes the remaining diagonal to one and commutes with entrywise powers after raising the diagonal factors to the same power. The resulting matrix is $I+W$ with $0\le w_{ij}\le 1$. A weight equal to one forces identical unit Gram vectors at the endpoints. Since the support is triangle-free, the two vertices are an isolated pair and their block stays positive semidefinite for all positive powers. Isolated vertices can also be removed.

Fix $n$ as above and take $g_0=2n+2$. On the remaining graph consider $A(p)=I+W^{\circ p}$ for $p\ge 1$. At every $p$ for which $A(p)$ is positive semidefinite and singular, its derivative is strictly positive on the nonzero kernel vectors. Indeed, apply the kernel estimate to $W^{\circ p}$ and divide the resulting logarithmic derivative matrix by $p$. Consequently $A(p+h)$ is positive definite for all sufficiently small $h>0$. In the splitting into kernel and orthogonal complement, the complement block remains positive definite, the off-diagonal block is $O(h)$, and the Schur complement on the kernel is $h$ times a positive definite matrix plus $O(h^2)$. At positive definite points continuity gives the same rightward conclusion.

If a power failed, the infimum of the failing powers in $[1,\infty)$ would be a positive semidefinite point by continuity and the initial condition. The rightward conclusion contradicts the definition of this infimum. This proves preservation.

The three-vertex path attains exponent one. Take its two edge weights equal to $1/\sqrt 2$ and its diagonal equal to one. The center Schur complement is zero and becomes $1-2^{1-p}<0$ for $0<p<1$. This path meets every girth restriction. For maximum degree one all components have at most two vertices, so all positive powers preserve positivity by the two-by-two determinant condition.

## A fixed failing power at degree 75

Take four vertices in two groups of size two. Join the two vertices within each group by $64$ parallel edges of weight $v=49/2000$. Between groups put edges of weight $u=43/125$ with multiplicity matrix

$$
\begin{pmatrix}6&5\\5&6\end{pmatrix}.
$$

Each vertex has degree $75$. Set $T=11u-64v=277/125$. On the subspace of vectors constant within groups the weighted adjacency has eigenvalues $64v\pm11u$. On the subspace of vectors summing to zero in each group it has eigenvalues $-64v\pm u$. The least eigenvalue is $-T$.

On the universal covering tree, the adjacency norm is at most

$$
1+11x(u)+64x(v)<T,\qquad
x(w)=\frac{\sqrt{1+4w^2}-1}{2}.
$$

Indeed, root the tree. On a parent-child edge of weight $w$ charge $x(w)$ times the squared coordinate to the parent and $1+x(w)$ times the squared coordinate to the child. The two charges dominate the absolute value of the cross term since $x(w)(1+x(w))=w^2$. Summing over edges proves the bound on all finitely supported vectors. The strict inequality follows from $x(u)<0.10691$ by squaring, and $x(v)\le v^2$.

For every prescribed girth $h\ge 3$ there exists a finite lift with that girth or higher on which the new adjacency eigenvalues have absolute value less than $T$. We give details of the two facts needed here.

* Give each undirected edge an orientation and an independent uniform permutation of $N$ sheets, using the inverse permutation in the reverse direction. By [Bordenave and Collins, Theorem 2](https://arxiv.org/pdf/1801.00876#page=5), the adjacency norm on the orthogonal complement of the fiber constants is below $T$ with probability tending to one. The coefficient of each permutation is its weighted matrix unit and that of its inverse is the adjoint. In the free group model the operator decomposes over copies of the universal covering tree, since a walk without immediate reversals reads a reduced word in the distinct edge generators.
* For fixed $h$, the probability of no cycles shorter than $h$ stays bounded away from zero. Count unoriented simple cycles, including pairs of parallel edges as cycles of length two. There are finitely many projected walk patterns of length below $h$, with directed edge labels, no cyclically consecutive reversals, and considered up to rotation and reversal. For a pattern of length $\ell$, choosing sheet labels distinct over each repeated base vertex gives asymptotically $N^\ell$ assignments before dividing by the order of the pattern's symmetry group. The edge constraints are consistent since there is no immediate reversal and the lifted vertices are distinct. Their probability is $\prod_e (N)_{m_e}^{-1}\sim N^{-\ell}$, with falling factorials and undirected edge multiplicities $m_e$. Thus the expected count has a finite limit $\lambda$. In each fixed factorial moment the vertex-disjoint tuples similarly contribute the corresponding power of $\lambda$. A connected union of overlapping distinct cycles has more edges than vertices, so every overlapping pattern contributes $O(N^{-1})$ by the same count, with inconsistent assignments contributing zero. The factorial moments give convergence to a Poisson law, hence the probability of zero tends to $e^{-\lambda}>0$.

The two events therefore occur together for some lift. Its underlying graph is simple. Write $W$ for the weighted adjacency of the lift divided by $T$. The old spectrum and the bound on the new spectrum imply $I+W\succeq 0$. Simplicity ensures that entrywise powering raises individual edge weights to the indicated power. On the vector taking opposite constant signs on the two groups of fibers, $I+W^{\circ p}$ has eigenvalue $1-Q(p)$, where

$$
Q(p)=11(u/T)^p-64(v/T)^p.
$$

We have $Q(1)=1$, and

$$
TQ'(1)
=64v\log(4432/49)-11u\log(277/43)
>1.568\cdot 4.504-3.784\cdot 1.864>0.
$$

Hence $Q(p)>1$ for a fixed $p>1$ independent of $h$. This proves $F_g(75)>1$. Monotonicity in the degree bound and the inclusion of the ordinary girth class in the odd girth class complete the proof.
