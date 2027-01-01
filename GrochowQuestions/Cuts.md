# An exponential lower bound for projections of the full cut polytope

**Theorem.** If the cut polytope on $m$ vertices maps affinely onto the traveling salesman polytope on $n$ vertices, then $m\ge 2^{\Omega(n)}$. This answers [Grochow, Open Question 5.4](https://arxiv.org/pdf/1510.08417#page=10) negatively. It holds with directed or undirected cuts and directed or undirected tours, in any combination. It also holds for the cycle cover polytope and for the perfect matching polytope on even $n$ as targets.

The source here is the **whole** polytope, as in the definition of extension in §2 of the cited paper. The proof needs bounds at every cut. A projection from a face is a different matter.

The idea is to view all edge coordinates of the image as quadratic forms. At a vertex of the target graph, the edge coordinates compete for a bounded total. This puts a common probability measure on the input coordinates controlling the effect of deletions on every incident form. Having control from both endpoints lets us replace the different measures by **one** measure for a dense set of edges. In the resulting Euclidean coordinates a linear number of independent binary choices forces exponential dimension.

## 1. A simultaneous estimate for a family of forms

For a finite coordinate set $D$, write $U=[-1,1]^D$. Suppose a finite family of real bilinear forms $B_j$ satisfies

$$
\sum_j |B_j(x,y)|\le C\qquad(x,y\in U).
\tag{1}
$$

For $S\subseteq D$ put

$$
a(S)=\max_{j,\ x,y\in U,\ \operatorname{supp} x\subseteq S}|B_j(x,y)|.
$$

**Lemma.** There is a probability measure $p$ on the nonempty set $D$ such that

$$
a(S)^2\le 24 C^2 p(S)
\tag{2}
$$

for every $S$.

First take vectors $x_r\in U$ with pairwise disjoint supports and any indices $j_r$, with repetitions allowed. Regard $v_r=B_{j_r}(x_r,\cdot)$ as a vector in $\ell_1(D)$. For any signs $\epsilon_r$, use independent unbiased signs $\eta_j$ to write

$$
\sum_r\epsilon_r v_r
=\mathbb E_\eta\sum_j\eta_j B_j\left(\sum_r\epsilon_r\eta_{j_r}x_r,\cdot\right).
$$

The first input belongs to $U$ by disjointness. The right side has norm at most $C$ by (1) and duality. Randomizing the $\epsilon_r$ now gives

$$
C\ \ge\ \frac1{\sqrt3}\sum_{k\in D}\left(\sum_r |v_r(k)|^2\right)^{1/2}
\ \ge\ \frac1{\sqrt3}\left(\sum_r\|v_r\|_1^2\right)^{1/2}.
\tag{3}
$$

For the first inequality a scalar sign sum $Z$ satisfies $\mathbb E Z^4\le 3(\mathbb E Z^2)^2$ by expansion, so Hölder gives $\mathbb E|Z|\ge(\mathbb E Z^2/3)^{1/2}$. The second inequality is the Euclidean triangle inequality.

Now take any fractional packing of nonempty subsets, with $\lambda_S\ge0$ and $\sum_{S\ni k}\lambda_S\le1$ for each $k$. For each $S$ fix a maximizing $j_S,x_S$ so $\|B_{j_S}(x_S,\cdot)\|_1=a(S)$. Activate the sets independently with probabilities $\lambda_S/2$. Give each coordinate covered by exactly one active set to that set. Conditional on activation of $S$, each $k\in S$ is received with probability $b_{S,k}\ge1/2$ by the union bound. On a received coordinate put

$$
x'_S(k)=x_S(k)/(2b_{S,k})
$$

and put zero elsewhere. The resulting vectors are in $U$ with disjoint supports. Conditional on activation the mean is $x_S/2$. By convexity of squared norm and (3),

$$
\sum_S\frac{\lambda_S}{8}a(S)^2
\le\mathbb E\sum_S\|B_{j_S}(x'_S,\cdot)\|_1^2\le 3C^2.
$$

Finite linear programming duality supplies nonnegative weights of sum at most $24C^2$ covering every demand $a(S)^2$, since the displayed packing bound is precisely the dual bound. Increase their sum to $24C^2$ and normalize, with the case $C=0$ trivial. This proves (2).

## 2. From cuts to a single Euclidean metric

We first treat undirected tours. Write a cut by signs $z_1,\ldots,z_m$. Its undirected coordinates are $(1-z_k z_l)/2$, and directed coordinates can be written as $(1+z_k)(1-z_l)/4$. Compose with the given affine map. For each target edge $e$ the resulting coordinate is a multilinear polynomial of degree at most two. Introduce one extra sign and replace each linear term $z_k$ by $z_0z_k$. The new forms take exactly the same joint values on the sign cube, since one may use $z_0z_k$ as the original signs.

Thus with $D=\{0,\ldots,m\}$ we have

$$
f_e(z)=c_e+B_e(z,z)
$$

with $B_e$ symmetric and zero on the diagonal of its matrix. On the sign cube all $f_e$ are nonnegative and $\sum_{e\ni i} f_e=2$ at each vertex $i$. This remains true throughout $U$ by multilinear interpolation. Therefore for each $i$,

$$
\sum_{e\ni i}|B_e(z,z)|\le4\qquad(z\in U)
$$

by subtracting the values at zero. Polarizing with $(x+y)/2$ and $(x-y)/2$ gives (1) for the incident forms with $C=8$.

Let $p_i$ be the measure from the lemma at $i$ and let $p=n^{-1}\sum_i p_i$. Fix $\varepsilon=1/32$, and set $\delta=\varepsilon^2/(24C^2)$. An input supported on a set of $p_i$-mass at most $\delta$ in either slot of an incident form gives absolute value at most $\varepsilon$ when both inputs are in $U$.

Choose an absolute constant $K\ge 32/\delta$. Write

$$
H_i=\{k:p_i(k)>Kp(k)\}.
$$

Then $p(H_i)\le 1/K$. Among all ordered pairs $(i,j)$ at most $n^2/(K\delta)$ have $p_j(H_i)>\delta$, by averaging over $j$. Call an edge $ij$ good if $p_j(H_i)\le\delta$ and $p_i(H_j)\le\delta$. There are at least $n^2/4$ good edges for sufficiently large $n$.

For a good edge $e=ij$, every set $S$ with $p(S)\le\delta/K$ satisfies

$$
|B_e(x_S,y)|\le 2\varepsilon\qquad(x,y\in U),
\tag{4}
$$

where $x_S$ denotes restriction with zeros outside $S$. Indeed $S\cap H_i$ has small $p_j$-mass, and $S\setminus H_i$ has $p_i$-mass at most $Kp(S)$. Split the input into those two pieces. By symmetry (4) also holds in the second slot.

## 3. Bounded matrices on the same space

Use the real [Grothendieck factorization theorem, Theorem 5.2 in Tropp](https://tropp.caltech.edu/conf/Tro09-Column-Subset.pdf#page=7). For each good edge the $\ell_\infty$ to $\ell_1$ norm of the matrix of $B_e$ is at most $C$ by (1). Hence there are probability weights $u_e,v_e$ on $D$ with

$$
|B_e(x,y)|\le K_G C
\left(\sum_k u_e(k)x_k^2\right)^{1/2}
\left(\sum_k v_e(k)y_k^2\right)^{1/2}
$$

for all real vectors, where $K_G$ is an absolute constant.

Let $L=2K/\delta$. Remove from this form the set $S_e$ where either $u_e(k)>Lp(k)$ or $v_e(k)>Lp(k)$. Its $p$-mass is at most $2/L=\delta/K$. Restricting both arguments to the remaining coordinates changes $B_e(z,z)$ by at most $4\varepsilon=1/8$ on $U$ by two applications of (4). Call the restricted form $\widetilde B_e$. Factorization gives

$$
|\widetilde B_e(x,y)|\le R\|D_p x\|_2\|D_p y\|_2,\qquad
D_p=\operatorname{diag}(\sqrt{p(k)}),\qquad R=K_G C L .
$$

Consequently there is a real symmetric matrix $A_e$ of order $m+1$ with operator norm at most $R$ and $\widetilde B_e(x,y)=(D_p x)^t A_e(D_p y)$. Indeed divide the surviving entries by the two square roots on positive coordinates and use zero rows and columns on the null space. Each sign vector $z$ now gives a **single** Euclidean unit vector $w=D_p z$ satisfying

$$
|f_e(z)-c_e-w^t A_e w|\le1/8
\tag{5}
$$

for every good edge simultaneously.

## 4. Independent tour choices

There is a matching of at least $n/8$ good edges by greedy selection, since one choice removes at most $2n$ edges. Select $t=\lfloor n/8\rfloor$ such disjoint pairs $a_r,b_r$ and a further distinct vertex $d_r$ for each. Every subset of the chosen edges occurs as the exact intersection of a Hamiltonian cycle with the chosen edges. Use consecutive blocks

$$
(a_r,b_r,d_r)\quad\text{or}\quad(a_r,d_r,b_r)
$$

according to whether the edge is desired or absent, then insert unused vertices after all blocks and close the cycle. There are at least two blocks for large $n$.

Every target vertex is attained at a source vertex, because the target is the convex hull of the images of the finitely many cuts. Thus for every sign pattern $\sigma\in\{-1,1\}^t$ there exists a unit vector $w$ for which the matrices $M_r=A_{a_rb_r}+(c_{a_rb_r}-1/2)I$ satisfy

$$
\sigma_r w^t M_r w\ge3/8
$$

by (5). The norms of these matrices are bounded by $R+1$, since the constants are averages of edge coordinates. In particular $\|\sum_r\sigma_r M_r\|\ge3t/8$ for every pattern.

For completeness, write $Y=\sum_r\sigma_r M_r$ with independent unbiased signs. For an integer $h\ge1$,

$$
(3t/8)^{2h}\le\mathbb E\operatorname{tr}(Y^{2h})
\le (m+1)(R+1)^{2h}(2h)^h t^h .
$$

Only words with every index occurring evenly contribute. They admit a pairing of the $2h$ positions with equal labels, giving at most $(2h)^h t^h$ words. Bound each absolute trace by dimension times the product of the norms. No commutativity is needed. Taking $h=\lceil\log_2(m+1)\rceil$ and $2h$-th roots gives $3t/8\le 2(R+1)\sqrt{ht}$. Thus $\log(m+1)=\Omega(n)$, as claimed.

## 5. Other targets and robustness

For directed tours, forgetting directions by adding opposite arcs projects onto the undirected tour polytope. For the perfect matching polytope the incident sum is one. Use blocks of four vertices, a chosen edge and two fresh vertices. Match the chosen pair together and the fresh pair together, or match them crosswise. The remaining even set can be matched arbitrarily.

For cycle covers take a bipartite graph with rows and columns as its two parts and treat matrix positions as edges. Each incident sum is one. Apply the same measures on the $2n$ vertices, averaging over all of them. At most $(2n)^2/(K\delta)$ positions fail the two tests, leaving a quadratic number of good positions. Choose a linear number of disjoint good positions, at most $n/4$, and use one fresh row and column per position to switch independently between the two permutations of each two-by-two block. Complete arbitrarily on the remaining rows and columns. This proves the same bound.

The proof only needs nonnegative quadratic outputs of uniformly bounded incident sums and, for every target choice, a sign input approximating its chosen coordinates within $1/8$. Indeed the constants in the estimates may depend on the incident bound and the final margin then drops from $3/8$ to $1/4$. Thus the lower bound persists under this relaxation, even if the other constraints defining the target polytope are dropped.
