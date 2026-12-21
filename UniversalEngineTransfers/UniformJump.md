# The uniform case at the jumps

This completes the positive-gap transition law of [A staircase and its Gaussian transition law](Staircase.md) when both information variances are zero. We can work with any two uniform lists of lengths $a<b$ and let $r=b/a$ tend to infinity. The ratio need not be integral. Let $B(N,r)$ be the greatest unsquared overlap after adjoining the same auxiliary probability vector on at most $N$ entries to both lists and sorting, as in the linked note.

Fix $m\ge1$, suppose $\log N/\log r\to m$, and assume $N/r^m\to\lambda$ in $[0,\infty]$. Put $\theta=\min(1,\lambda)$. Take a root with two paths extending from it, of lengths $m$ and $m-1$ edges. Assign the first edges the weights $\sqrt{\theta},\sqrt{1-\theta}$ respectively and subsequent edges weight one. A zero-length branch contributes nothing. Delete branches of weight zero.

**Theorem.** The limit of $B(N,r)$ is half the largest eigenvalue of this weighted adjacency matrix. In particular the end values are $\cos(\pi/(m+1))$ and $\cos(\pi/(m+2))$. For $m=1$ the value is $\sqrt\theta/2$.

Thus at the critical exponential rate for two unequal uniform laws, a constant factor in the catalyst rank can change the limiting value. The parameter is the rank ratio itself rather than its logarithm divided by $\sqrt n$.

## An exact dilation formula

For sorted auxiliary probabilities $z_j$, let $f$ be the step function with value $\sqrt{z_j}$ on $(j-1,j]$, extended by zero above $N$. Then $\|f\|_2=1$ and the overlap equals

$$
               \int_0^\infty f(x) f(x/r)\,\frac{dx}{\sqrt r}.        \tag{1}
$$

Indeed the two product lists repeat each entry $a$ and $b$ times and divide their square roots by $\sqrt a$ and $\sqrt b$. Integration over rank and rescaling by $a$ gives (1).

Suppose first $0<\lambda<1$. For large $r$ put $\lambda_r=N/r^m\in(1/r,1)$. On $1/r<u\le1$ write $f_j(u)=r^{j/2} f(r^ju)$ for $0\le j\le m$. The first function is constant, say $c$, and $f_m$ vanishes for $u>\lambda_r$. Splitting the integral at $1,r,\ldots,r^m$ gives

$$
 1=c^2+\sum_{j=1}^m\int_{1/r}^1 f_j^2,\qquad
 B_z=\frac{c^2}{\sqrt r}+\sum_{j=1}^m\int_{1/r}^1 f_j f_{j-1}.
$$

Split each integral into the long interval $(1/r,\lambda_r]$ and short interval $(\lambda_r,1]$. Cauchy–Schwarz on each part bounds the second term by the sum of weighted consecutive products on the two branches. Use root coordinate $c$, branch coordinates the successive $L^2$ norms on that interval, and first weights $\sqrt{\lambda_r-1/r},\sqrt{1-\lambda_r}$. The coordinates together have unit norm. Taking the limit gives the asserted upper bound. The full path retained when the second weight tends to zero is longer than the detached path, so deleting the detached part cannot reduce the limiting largest eigenvalue.

## Reaching the upper bound with sorted discrete lists

Take a positive unit top eigenvector for the two branches with the **limiting** weights, with root coordinate $c$. Write $a_j$ for the coordinates on the long branch divided by $\sqrt\lambda$ and $b_j$ for those on the short branch divided by $\sqrt{1-\lambda}$, with $a_0=b_0=c$ and $b_m=0$. We have $a_j>b_j$ for $1\le j\le m$. To see this write $\rho$ for the top eigenvalue. The two recurrences read

$$
 \rho a_j=a_{j-1}+a_{j+1},\qquad \rho b_j=b_{j-1}+b_{j+1}
$$

at positive indices on the respective branches, setting $a_{m+1}=0$. The ratios of successive positive terms are obtained backwards from the end by $t\mapsto1/(\rho-t)$ starting at zero. They increase strictly with the number of iterations used, since each denominator in the actual recurrences is positive. The longer branch uses one more iteration at each common index. This proves the comparison, also immediate when the short branch is empty.

Set $f=c$ on $(0,1]$. On $(r^{j-1},r^j]$ give $f$ the value $r^{-j/2}a_j$ up to $\lambda_r r^j$ and $r^{-j/2}b_j$ thereafter. This vanishes above $N$ and is decreasing within each layer. At the seams it is nonincreasing for large $r$ since all the preceding final amplitudes are positive and the next layer has an extra factor $r^{-1/2}$. Its norm tends to one, and the integral in (1) tends to the desired weighted sum by the two interval formulas.

Replace $f$ by its average on each unit interval. This preserves order and costs $o(1)$ in $L^2$, since only boundedly many intervals cross jumps and all jumps other than the one at the integer one have size $O(r^{-1/2})$. Normalize. Dilation $f(x)\mapsto f(x/r)/\sqrt r$ is an isometry, so (1) has the same limit. The squared step values now give an actual probability vector of the required length.

## Endpoint ratios

As $\lambda$ decreases to zero the two branches separate into paths with $m$ vertices each, both with half-spectral radius $\cos(\pi/(m+1))$. As it increases to one the longer path through the root gives $\cos(\pi/(m+2))$ and dominates any disconnected part. These conclusions follow also for $m=1$. Eigenvalues are continuous in the edge weights.

When $N/r^m\to0$, monotonicity in $N$ bounds the upper limit by the first endpoint, and the lower step follows by taking a smaller rank $\lfloor r^{m-1/2}\rfloor$. For $\lambda\ge1$ monotonicity gives at least the second endpoint. The upper bound follows from the layer argument for the linear rate in [Staircase.md](Staircase.md), scaling information by $\log r$ and centering by $\log a$. The two base laws are then point masses at zero and one, and the auxiliary limit is supported on $[0,m]$ by the rank tail bound. This also justifies use of the lower step in the first endpoint case for arbitrary uniform lengths, using the smooth layer construction there with these centers and scale.
