# Inverse polynomial separation from the border-rank locus

The reduction in [Border.md](Border.md) has an explicit margin. Write $N=a+1$ and use the exact basis there, with one reference coordinate per part. Denote by $\|\cdot\|_\infty$ the maximum absolute entry of a tensor, matrix or vector.

**Proposition.** If $G$ is not 3-colorable, every complex tensor of border rank at most $r$ lies at max-entry distance at least
$$
 \delta=\frac{1}{10^5 N^6}
$$
from the integer tensor $T$ of the reduction. This also lower bounds the Frobenius distance. In the yes case the distance is zero.

## 1. Control of the slice space

Write $T\alpha$ for a linear combination of the third slices. For $L=\|T\alpha\|_\infty$, every edge coefficient is bounded in modulus by $L$, since it is read directly in an edge position. The other coefficients consist of the nonreference coordinates $q_i$ and half the sum of $q$ on the selector part. Each $|q_i|\le NL$ and that part has two coordinates. Hence $\|\alpha\|_\infty\le NL$.

Suppose $\|T'-T\|_\infty\le\delta$. For every $X=T'\alpha$ we have
$$
 \|X-T\alpha\|_\infty\le r\delta NL\le N^3\delta L,
 \qquad \|X\|_\infty\ge L/2,
$$
using $r\le N^2$. In particular $T'$ has independent slices. Every matrix $X$ in their span $W'$ lies within $2N^3\delta\|X\|_\infty$ of $W$. Put $\eta=1/(1000N^3)$. Every equality of two entries holding throughout $W$ holds on $X$ with error at most $\eta\|X\|_\infty$, by the triangle inequality. This holds for differences in $W'$ as well.

## 2. A unique Boolean point near each projective rank-one matrix

Start with a rank-one matrix $X=x y^{\mathsf t}\in W'$ with $\|x\|_\infty=\|y\|_\infty=1$, choosing a projective representative. Choose $i,j$ attaining the two maxima respectively. The identities equating the diagonal to row and column zero give
$$
 |y_i-y_0|\le\eta,\qquad |x_j-x_0|\le\eta.
$$
Approximate symmetry gives $|x_j y_i|\ge1-\eta$, so $|X_{00}|\ge1-3\eta$. Rescale $x,y$ to have $x_0=y_0=1$, continuing to write $X$ for their product. Then $\|X\|_\infty\le2$, and both factors have max norm at most two.

Now $|x_i-y_i|\le2\eta$ and $|x_i y_i-x_i|\le2\eta$ for every $i$. Consequently $|x_i(x_i-1)|\le6\eta$. One factor has modulus at least $1/2$, so there is a unique $b_i\in\{0,1\}$ such that
$$
 |x_i-b_i|\le12\eta,\qquad |y_i-b_i|\le14\eta.
$$
In particular $b_0=1$. The matrix $B=bb^{\mathsf t}$ satisfies $\|X-B\|_\infty\le38\eta$, hence is within $40\eta$ of $W$.

In fact $B\in W$. To check this, write the linear equations of Section 2 of [Border.md](Border.md) in the original entries, reading $v$ from the upper triangle and $u$ from row zero. Each has integer coefficients of absolute sum at most $4N^3$. Indeed each $q_i$ has coefficient sum in absolute value at most $N$, $e$ at most $N^2$, and $k+1\le N$. The equal-part-sum conditions use differences of sums over disjoint parts. Every residual on $B$ is an integer of modulus at most $4N^3\cdot40\eta<1$, so is zero.

## 3. Distinct points cannot round to the same point

Take two normalized rank-one matrices $X=xy^{\mathsf t},X'=x'(y')^{\mathsf t}$ in $W'$ rounding to the same $B$. Put $D=\|X-X'\|_\infty$ and write $\Delta$ for the first value minus the second. Since $X-X'\in W'$, for each $i$
$$
 |\Delta x_i-\Delta y_i|\le\eta D,\qquad
 |(y_i-1)\Delta x_i+x'_i\Delta y_i|\le\eta D.
$$
The second estimate equates the diagonal to column zero. Hence
$$
 |(y_i-1+x'_i)\Delta x_i|\le3\eta D.
$$
The coefficient differs from $2b_i-1$ by at most $26\eta$, giving $|\Delta x_i|\le6\eta D$ and $|\Delta y_i|\le7\eta D$. Bounding every entry of the difference of products now gives $D\le26\eta D$, forcing $D=0$.

Thus projective rank-one points of $W'$ inject into those of $W$. On a no instance there are at most $|E|<r$. A decomposition of $T'$ into at most $r$ terms would give a basis of $r$ rank-one matrices of $W'$ by slice independence. No such decomposition is possible within the stated radius. Taking the Euclidean closure gives the asserted lower bound for border rank.

## 4. Numerical consequence

Let $d_r(T)$ denote Frobenius distance to the complex border-rank-at-most-$r$ locus. It is also the infimum of errors in approximation by sums of at most $r$ rank-one tensors, since taking closure preserves infimal distance. The bound $\|T\|_F\le N^3$ follows from the format and entry bounds. Hence distinguishing the two promises
$$
 d_r(T)=0 \qquad\text{and}\qquad
 d_r(T)/\|T\|_F\ge 1/(10^5 N^9)
$$
is NP-hard. An algorithm for additive error $1/(4\cdot10^5N^9)$ in the normalized distance would distinguish them by comparison with $1/(2\cdot10^5N^9)$. The same holds for the real Euclidean locus by the rational yes decomposition and inclusion of the real locus in the complex one. This gives a gap for the *distance* to the locus. The guaranteed rank thresholds themselves still differ by just one.
