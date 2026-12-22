# Root locations and stability for forests in biregular graphs

A rooted spanning forest has one distinguished vertex in each tree, including each isolated vertex. The question here is what happens when we prescribe the numbers of roots on the two sides of a bipartite graph separately. We obtain a monotonicity theorem and an exponential lower bound for the excess over the minimum. The exponent detects the number of vertices outside complete bipartite components.

Sidhartha Mani and Pranjal Mittal, *Beyond the Square-Root Barrier: Sharp Coefficient Inequalities and Extremal Rooted Forests* (2026), give a fixed-edge comparison for triangle-free regular graphs. The comparison below treats bipartite graphs, allows unequal degrees and retains both root counts. The proof uses just a determinant expansion, singular values and elementary symmetric functions.

## Statement

Let $G$ be a simple bipartite graph with $m=br$ left vertices of degree $a$ and $n=ar$ right vertices of degree $b$, where $r$ is a positive integer and $a\ge b\ge2$ after interchanging sides if necessary. Let $H=rK_{b,a}$ with the same convention. Write $F_G(u,v)$ for the number of rooted spanning forests having exactly $u$ left and $v$ right **nonroots**. Thus the edge count is $u+v$. Put $S=m-r$. Write $(x)_j$ for the falling factorial of length $j$.

For left vertices $i,j$ let $c_{ij}$ be their number of common neighbors, and put

$$
D=\frac{\sum_{i,j} c_{ij}(a-c_{ij})}{a^2 b^2}.
$$

The numerator counts induced four-vertex paths. Each choice of a common neighbor and a neighbor of $i$ missed by $j$ gives one such path, and its unique internal left vertex determines $i$.

**Theorem.** On the rectangle $0\le u\le m$, $0\le v\le n$ restricted by $u+v\le m+n-r$, the ratio $F_G(u,v)/F_H(u,v)$ is nondecreasing in each coordinate. Throughout this region,

$$
\frac{F_G(u,v)}{F_H(u,v)}
\ge \exp\left(
\frac{2D(S)_2}{5S^2}\,
\frac{(u)_2(v)_2}{(m)_2(n)_2}
\right).
$$

The ratio is one if $\min(u,v)\le1$ or $G\cong H$, and strictly greater than one otherwise. Outside the region $F_H=0$.

If $M$ is the number of left vertices outside components isomorphic to $K_{b,a}$, then

$$
D\ge \frac{2(a-1)M}{a^2 b^2}.
$$

Consequently for fixed degrees and positive limiting nonroot densities, a subexponential ratio forces all but a vanishing fraction of vertices into complete bipartite components as $r\to\infty$. The right side has the same exceptional fraction by counting edges in components.

## A paired sampling formula

Let $B$ be the left-by-right incidence matrix between the parts, and $p_i$ the $m$ eigenvalues of $BB^\top/(ab)$. They lie in $[0,1]$ by positive semidefiniteness and unit row sums. Their sum is $r$ by the diagonal. Set $w_i=1-p_i$, so $\sum w_i=S$ and

$$
\sum_i w_i(1-w_i)=\operatorname{tr}\left(\frac{BB^\top}{ab}-\frac{(BB^\top)^2}{a^2b^2}\right)=D,
$$

using $\sum_j c_{ij}=ab$.

The polynomial with coefficient $F_G(u,v)$ at $x^{m-u}y^{n-v}$ is

$$
\det\begin{pmatrix}(a+x)I_m&-B\\-B^\top&(b+y)I_n\end{pmatrix}
=(b+y)^{n-m}\prod_{i=1}^m ((a+x)(b+y)-abp_i).
$$

For the first identity, add a new vertex joined to each old vertex by an edge of weight $x$ or $y$ according to its part. Deleting the new vertex from a spanning tree leaves a forest whose roots are its neighbors. The weighted matrix-tree theorem gives the determinant, and singular value decomposition gives the product.

Pair the $m$ left slots with distinct right slots. Choose independently uniform subsets of $u$ left and $v$ right slots. Let $T$ count pairs with both slots chosen. In the product each double choice contributes $ab w_i$ in place of $ab$. Conditional on $T=t$ the double choices form a uniform $t$-set of pair indices. Hence, writing $e_t$ for an elementary symmetric function,

$$
\frac{F_G(u,v)}{a^u b^v\binom mu\binom nv}
=\mathbb E\frac{e_T(w)}{\binom mT},
\qquad
\Pr(T=t)=\frac{\binom ut\binom{n-u}{v-t}}{\binom nv}.
$$

For $H$, exactly $r$ of the $w_i$ vanish and the other $S$ equal one. Its normalized count is the probability of the event $A$ that no double choice hits any of the $r$ forbidden pairs. The minimum possible $T$ is $\max(0,u+v-n)$, proving the stated support condition.

## Monotonicity

Write $h_t=e_t(w)/\binom mt$ and $g_t=\binom St/\binom mt$, with impossible binomial coefficients interpreted as zero. For $0\le t<S$ sample a $t$-set $I$ with probability proportional to $\prod_{i\in I}w_i$. This is possible since at least $S$ entries are positive. Counting extensions by one index gives

$$
\frac{h_{t+1}/g_{t+1}}{h_t/g_t}
=\frac{(t+1)e_{t+1}(w)}{(S-t)e_t(w)}
=1+\frac{\mathbb E\sum_{i\in I}(1-w_i)}{S-t}.
$$

Thus $h_j g_i\ge h_i g_j$ for $j>i$, including indices beyond $S$.

For fixed $v$ let $q_t$ and $q'_t$ denote the laws of $T$ at $u$ and $u+1$. On their common support

$$
\frac{q'_t}{q_t}=\frac{u+1}{u+1-t}\frac{n-u-v+t}{n-u}
$$

is increasing, and both support endpoints move weakly right. Hence $q'_j q_i\ge q'_i q_j$ for $j>i$. The same holds for increasing $v$ by symmetry of the intersection distribution on an $n$-set. Cross multiplication of the two forest ratios gives a difference

$$
\sum_{i<j}(q'_j q_i-q'_i q_j)(h_j g_i-h_i g_j)\ge0.
$$

This proves monotonicity even when some terms in the numerator have no counterpart in the denominator.

## Quantitative growth

For $1\le t<S$, counting extensions while omitting index $i$ gives $t e_t(w_{-i})\le S e_{t-1}(w_{-i})$. Therefore

$$
\Pr(i\in I)\ge \frac{t w_i}{S+t w_i}\ge \frac{t w_i}{S+t}.
$$

The successive ratio above is at least $1+tD/(S^2-t^2)$. Since $D\le S$ and $\log(1+x)\ge x/(1+x)$ for $x\ge0$, its logarithm is at least $4tD/(5S^2)$ because $S^2-t^2+tD\le 5S^2/4$. Multiplying from index zero yields

$$
h_t/g_t\ge \exp\left(2D(t)_2/(5S^2)\right)\qquad(0\le t\le S).
$$

Discarding nonnegative numerator terms beyond $S$ and applying Jensen's inequality under the conditional law given $A$ gives

$$
F_G/F_H\ge \exp\left(\frac{2D}{5S^2}\mathbb E[(T)_2\mid A]\right).
$$

Fix two distinct allowed pairs. Given the right subset and $A$, the left subset is uniform among $u$-sets avoiding certain forbidden slots. Both designated left slots remain available, so their joint inclusion probability is at least $(u)_2/(m)_2$. Given the left subset and $A$, the analogous right probability is at least $(v)_2/(n)_2$. Thus under $A$ the probability of both right slots being selected is at least this latter bound. Conditioning next on the right subset gives the product lower bound for all four slots. Summing over ordered allowed pairs proves the exponential estimate.

Finally, if row $i$ has only codegrees zero and $a$, its $a$ neighbors are shared by precisely the same $b$ left vertices, which form a complete component with them. In any other row at least two codegrees are strictly between zero and $a$, since the row sum is divisible by $a$. Each contributes at least $a-1$. This proves the bound on $M$. If $G$ differs from $H$ then $r\ge2$ and $S\ge2$, giving strictness when both nonroot counts are at least two. For smaller counts $T\le1$ and $h_t=g_t$ on the support, completing the proof.
