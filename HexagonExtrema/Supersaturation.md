# Sharp collinear tuple counts above the row threshold

For $S\subseteq[n]^d$, let $t_k(S)$ count its collinear $k$-element subsets. Write $T_{d,k}(n,m)$ for the minimum of $t_k(S)$ over all sets of size $m$.

**Theorem.** Fix integers $k\ge3$ and $2\le d\le\binom{k}{2}$, and $\varepsilon>0$. For integers $m$ with $k-1+\varepsilon\le c=m/n^{d-1}\le n$, one has uniformly

$$
T_{d,k}(n,m)\asymp_{d,k,\varepsilon} n^{d-1}
\begin{cases}
c^{d+1} & k\le d,\\
c^{d+1}\log(2c) & k=d+1,\\
c^k & k\ge d+2.
\end{cases}
$$

Thus for every fixed $c_0>k-1$ the minimum at $m=\lfloor c_0 n^{d-1}\rfloor$ has order $n^{d-1}$. In particular, for each fixed $\delta>0$, a planar grid set of $\lfloor(2+\delta)n\rfloor$ points can have only $O_\delta(n)$ collinear triples, and $\Omega_\delta(n)$ are unavoidable.

This resolves [Problem 15.14 of *Geometric domination in lattice grids*, Hexagon 2612.07591v1, p. 48](https://hexagonmath.org/pdf/2612.07591v1#page=48) in the indicated range of $k$, including the planar question for a fixed positive excess fraction. The theorem leaves open larger dimensions for fixed $k\ge3$, as well as excess of order $o(n^{d-1})$ above $(k-1)n^{d-1}$. For $k=2$ the exact count is always $\binom m2$.

We combine the direction count of Theorem G in the cited paper with a periodic construction extending [Roche-Newton's three-dimensional example, Theorem 4](https://arxiv.org/abs/2607.25742). A sum of finite-field norms supplies a graph with a uniform bound on every line intersection. Repeated residues then force short primitive directions, and the number of chosen points on each such line decreases with its direction height.

## Direction counts

Represent a lattice direction up to sign by a primitive integer vector $v$, meaning that its coordinates have greatest common divisor one. Its height is $h=\lVert v\rVert_\infty$. By Bézout's identity the lattice points on any line of this direction through a lattice point are spaced by $v$. In the grid they form a consecutive progression of length at most $1+(n-1)/h$. The number of lines in this direction meeting the grid is at most

$$
\sum_{i=1}^d |v_i|n^{d-1}\le dh n^{d-1}.
\tag{1}
$$

Indeed each has exactly one first grid point $x$ for which $x-v$ leaves the grid. Counting the possibilities for each coordinate where it leaves gives (1). The number of directions of height $h$ is $O_d(h^{d-1})$ by counting the boundary points of an integer cube.

## Construction

First assume $n/c\ge2$. Bertrand's postulate gives a prime $p$ with $n/(2c)<p\le n/c$ by taking the largest prime at most $\lfloor n/c\rfloor$.

We construct a graph of a function $f\colon\mathbb F_p^{d-1}\to\mathbb F_p$ meeting every affine line in at most $k-1$ points. Since

$$
d-1\le\sum_{j=2}^{k-1}j,
$$

choose a direct sum decomposition $\mathbb F_p^{d-1}=\bigoplus_{j=2}^{k-1} V_j$ with $\dim V_j\le j$, allowing zero blocks. Identify each $V_j$ linearly with a subspace of $E_j=\mathbb F_{p^j}$. For $x=(x_j)$ set

$$
f(x)=\sum_{j=2}^{k-1}\prod_{i=0}^{j-1}x_j^{p^i}.
$$

Each product is fixed by the Frobenius automorphism and therefore belongs to $\mathbb F_p$. Vertical lines meet the graph once. On a nonvertical line $(x+tu,y+tv)$ with $t\in\mathbb F_p$ and $u\ne0$, membership in the graph requires

$$
\sum_{j=2}^{k-1}\prod_{i=0}^{j-1}
\left(x_j^{p^i}+t u_j^{p^i}\right)-y-tv=0.
$$

Each product is a polynomial in $t$ with coefficients in $\mathbb F_p$ since Frobenius permutes its factors when applied to the coefficients. Take the largest index $j$ with $u_j\ne0$. Higher blocks contribute only constants, lower blocks have degree less than $j$, and this block has nonzero leading coefficient. Thus the equation has degree $j$ and at most $j\le k-1$ roots. Using different degrees prevents cancellation even when $d>k$.

Take all grid points whose reduction modulo $p$ belongs to a vertical translate of this graph. Averaged over the $p$ translates the size is $n^d/p\ge m$, as each point belongs to exactly one translate. Choose one of size at least $m$ and retain any $m$ of its points.

For every primitive integer direction $v$, its reduction modulo $p$ is nonzero. Thus every block of $p$ consecutive lattice points on a line of this direction reduces to distinct points of a single affine line. At most $k-1$ can be selected. A line with $k$ selected points must span at least $p$ steps, so $h\le(n-1)/p<2c$. On such a line, splitting into blocks of $p$ steps in the parameter, with a final possibly incomplete block, bounds the number of selected points by

$$
(k-1)\left\lceil\frac{1+(n-1)/h}{p}\right\rceil\ll_k c/h.
$$

For $n/c<2$ take any $m$ points. The same height and occupancy estimates hold directly, since $n<2c$ and a line has at most $1+(n-1)/h$ grid points.

Combining these bounds with (1) gives

$$
t_k(S)\ll_{d,k} n^{d-1}c^k\sum_{1\le h\le 2c} h^{d-k}.
$$

The sum has order $c^{d+1-k}$, $\log(2c)$ or $1$ in the three stated cases.

## Lower bound

The $n^{d-1}$ lines parallel to the first axis alone give at least $(c-k+1)n^{d-1}$ collinear $k$-sets, by $\binom uk\ge u-k+1$ for nonnegative integer $u$. This proves the required lower bound for $c<2kd$ under the assumed margin $\varepsilon$.

For $c\ge2kd$ use scales $q=1,4,16,\ldots$ with $q\le c/(2kd)$. At each scale take vectors in $[q]^d$ whose first two coordinates are coprime and whose larger first or second coordinate exceeds $q/4$. There are $\gg_d q^d$ such vectors. Indeed at most

$$
q^2\sum_{j=2}^\infty j^{-2}\le \tfrac34 q^2
$$

pairs have a common divisor exceeding one, by separating $j=2$ and bounding the tail by an integral. At most $q^2/16$ pairs have both coordinates at most $q/4$. The remaining coordinates are unrestricted in $[q]$. These primitive vectors represent distinct directions even across scales.

Fix such a direction. By (1) the $m$ points split among at most $N=dq n^{d-1}$ lines. Pad with empty classes to make exactly $N$ classes. The sum of $\binom uk$ over the class sizes $u$ is minimized when their sizes differ by at most one, since the consecutive increments $\binom{u}{k-1}$ are nondecreasing. As $m/N=c/(dq)\ge2k$, this gives at least

$$
N\binom{\lfloor m/N\rfloor}{k}
\gg_{d,k} n^{d-1}c^k q^{1-k}
$$

collinear $k$-sets per direction. Each set has a unique direction. Summing therefore gives

$$
t_k(S)\gg_{d,k} n^{d-1}c^k
\sum_{\substack{q=4^j,\ j\ge0\\ q\le c/(2kd)}}q^{d+1-k}.
$$

For $k\le d$ the last scale alone gives a factor comparable to $c^{d+1-k}$. For $k=d+1$ the number of scales is comparable to $\log(2c)$. For $k\ge d+2$ the first scale suffices. This proves the theorem.
