# Edit balls, packings and coverings of recursively doubled Hadamard graphs

For graphs on $N$ vertices let $d(G,F)$ be the number of edge insertions and deletions needed to turn $G$ into $F$, minimized over all vertex permutations and divided by $N^2$. We work with isomorphism types, so $d$ is a metric. All balls are closed.

For integers $k\ge1$ put $n=2^k$, $N=4n$, and let $\mathcal G_N$ consist of the Hadamard graphs obtained by the matching recursion below. All logarithms are to base two. Define

$$
D_n=\frac14 n(\log n)^2=\left(\frac1{16}+o(1)\right)N(\log N)^2.
$$

**Theorem.** Fix $0\le r\le1/8$. As $k\to\infty$ the following estimates hold.

1. Every ball of radius $r$ centered in $\mathcal G_N$ contains $2^{(8r+o(1))D_n}$ members, uniformly in its center. The upper bound holds even for centers that are arbitrary simple graphs of order $N$.
2. The largest subset of $\mathcal G_N$ with all mutual distances strictly greater than $r$ has size $2^{(1-8r+o(1))D_n}$.
3. The least number of closed balls of radius $r$ that cover $\mathcal G_N$ is $2^{(1-8r+o(1))D_n}$, whether or not centers outside the family are allowed.

The diameter is at most $1/8$ and tends to $1/8$. All graphs in the family are cospectral, bipartite and distance-regular of diameter four. The exponential rates above describe this specific recursive family.

## The recursion and the graph metric

Use [the matching-indexed doubling of George Stepaniants](https://clopen.solutions/submissions/openproblemsinnla-fr-12-solution/v1/). Start with both one-entry sign matrices. At order $m>1$ choose a perfect matching of the $m$ labeled row positions. Orient each pair in increasing order and sort the pairs by their first entries. Take two independent recursively constructed matrices $A,B$ of order $m/2$. In pair number $i$ place the rows

$$
(A_i,B_i),\qquad (A_i,-B_i).
$$

The two rows in a pair are orthogonal and orthogonality across pairs follows from that in the children. The equal left halves identify the pairs uniquely since distinct rows of $A$ are orthogonal. Thus the choices are recovered exactly. Denote the resulting family by $\mathcal H_m$. There are $(m-1)!!$ possible matchings. Since $m=2^j$,

$$
\log((m-1)!!)=\frac m2\log m+O(m)
$$

by the factorial formula for the double factorial. At each depth the orders of all nodes sum to $n$. Summing this estimate over the binary tree, including one sign bit per leaf, gives

$$
\log|\mathcal H_n|=D_n+O(n\log n).
$$

See also [Benedek Blackthorn, Section 6](https://hexagonmath.org/pdf/2612.00850v1#page=33) for the leading coefficient in the ordinary counting lower bound. The issue for edit balls is how much of this freedom survives a prescribed correlation with an arbitrary array.

For $H\in\mathcal H_n$ the graph $G_H$ has two vertices per row and per column labeled by signs. Join signed row $(i,s)$ to signed column $(j,t)$ exactly when $st=H_{ij}$. This is the classical [Hadamard graph](https://arxiv.org/abs/2008.04925). Each vertex has degree $n$. Two vertices on one side with distinct indices have $n/2$ common neighbors and opposite signs at one index have none. Around a root, its neighbors, other indices on its side, remaining opposite-side vertices and its opposite sign give the successive layers. Their numbers of neighbors in the preceding layer are $1,n/2,n-1,n$, and all remaining neighbors go forward. This proves distance regularity. On vectors symmetric in the two signs the bipartite incidence matrix acts as the all-ones matrix of order $n$, and on antisymmetric vectors as $H$. Thus its singular values, and consequently the adjacency spectrum, are common to the family.

The labeled graph determines $H$. Passing to isomorphism types costs a factor at most $N!$, whose logarithm is $o(D_n)$. For fixed labels,

$$
d(G_H,G_{H'})\le \frac{4\,\mathrm{Ham}(H,H')}{N^2},
$$

because a differing entry changes four edges. Interchanging both signs at every row of the second graph replaces its matrix by $-H'$, so one comparison has at most $n^2/2$ differing entries. This gives the diameter upper bound.

## A correlation estimate for any target

For real arrays use $\langle T,H\rangle=\sum_{ij}T_{ij}H_{ij}$. We claim that for any $T\in[-1,1]^{n\times n}$ and $0\le\rho\le1$,

$$
\big|\{H\in\mathcal H_n \mid \langle T,H\rangle\ge\rho n^2\}\big|
\le 2^{(1-\rho+o(1))D_n}.
\tag{1}
$$

The error is uniform in $T$ and $\rho$.

**Transport to the children.** Fix one qualifying $H$. At a node with target $T$ of order $m$, let $J$ preserve the left half of a row vector and negate the right half. For each oriented matched pair $(u,v)$ take the vector

$$
W=\frac{T_u+JT_v}{2}.
$$

Its left and right halves give the corresponding rows of the child targets $T^0,T^1$. Targets stay in $[-1,1]$. Write

$$
c(T,H)=m^{-2}\langle T,H\rangle,\qquad E(T)=m^{-2}\|T\|_F^2.
$$

The recursion gives

$$
c(T,H)=\tfrac12(c(T^0,A)+c(T^1,B)),
$$

and the parallelogram identity gives

$$
\Delta(T)=E(T)-\tfrac12(E(T^0)+E(T^1))
=\frac{1}{2m^2}\sum_{(u,v)}\|T_u-JT_v\|_2^2.
$$

Thus average normalized correlation is preserved at every depth. The sum over depths of the average losses $\Delta$ is at most one by telescoping.

**Which partners cost few bits?** Fix $0<\eta<1$. At a node call row $i$ good if $\langle T_i,H_i\rangle/m\ge\eta$. A matched pair is bad if $\|T_u-JT_v\|_2>(\eta/2)\sqrt m$. Call a pair marked if it is not bad and has a good endpoint. Orient marked pairs for the description by naming a good endpoint first, breaking ties by label. This does not change the orientation in the recursion.

For any potential second endpoint $v$, at most $4/\eta^2$ good indices $u$ can satisfy $\|T_u-JT_v\|_2\le(\eta/2)\sqrt m$. Indeed each such $u$ has

$$
\langle H_u,JT_v\rangle\ge\eta m/2,
$$

and $H_u/\sqrt m$ form an orthonormal basis while $\|JT_v\|_2^2\le m$. The bound follows by summing the squared projections.

A description of the matching first gives three subsets of the $m$ positions, namely the good rows and the two sets of endpoints of marked pairs in their description orientation. Visit marked second endpoints in increasing order. For each, record the position of its partner in the sorted list of good rows satisfying the distance bound. The list is known from the target and the recorded subset alone. For the unmatched remainder repeatedly take its least position and specify the partner by its label. With $u_*$ marked pairs this costs at most

$$
(m/2-u_*)\log m+O(m(1+\log(1/\eta)))
$$

bits. In particular no row of the unknown $H$ is needed to interpret the lists. Having read the matching, the reader can form the next targets.

**Sum over the tree.** At each depth there are $n$ row positions across the nodes. Their mean row correlation is at least $\rho$, and each correlation is at most one, so there are at least $(\rho-\eta)n$ good positions. Write $b_\ell$ for the total number of bad pairs at depth $\ell$. The loss formula bounds the bad count at one node by $8m\Delta(T)/\eta^2$, whence

$$
\sum_{\ell=0}^{k-1} b_\ell\le 8n/\eta^2.
$$

There are at least $(\rho-\eta)n/2-b_\ell$ marked pairs at depth $\ell$, since two good positions at most are lost per bad pair and a marked pair covers at most two. Read the descriptions from the root down, then the leaf signs. The total length is at most

$$
\frac{(1-\rho+\eta)n}{2}\sum_{\ell=0}^{k-1}(k-\ell)
+\frac{8nk}{\eta^2}
+O(nk(1+\log(1/\eta))).
$$

Take $\eta=k^{-1/3}$ for large $k$. All terms beyond $(1-\rho)D_n$ are $o(D_n)$. Subsets have fixed-length indicators, and list indices may use the ceiling of the logarithm of the list size. The description can be read unambiguously and padded to the common upper bound. This proves (1).

## Balls in the graph space

Fix any graph $F$ on the signed positions, and let $P_{is,jt}$ be the indicator for its edge between signed row $(i,s)$ and signed column $(j,t)$. Let $f$ count its edges within the two sides. Set

$$
T_{ij}=\tfrac12\sum_{s,t\in\{1,-1\}}stP_{is,jt}.
$$

Then $|T_{ij}|\le1$. The number of differing edges between the two labeled graphs $G_H,F$ is exactly

$$
2n^2+f-2\langle T,H\rangle,
$$

by expanding the adjacency indicator $(1+stH_{ij})/2$ of $G_H$. If this count is at most $rN^2$, then $\langle T,H\rangle\ge(1-8r)n^2$. Apply (1) to each of the at most $N!$ labelings of $F$. This proves the ball upper bound even when relabeling mixes the two sides.

For the matching lower bound take $F=G_{H_0}$ and choose a fixed dyadic fraction $\theta=p/2^h\le 8r$. In the construction of $H_0$ retain all choices above depth $h$, and all except $p$ of the subtrees rooted at depth $h$. Vary those $p$ subtrees freely. Each subtree supplies a separate block of consecutive columns of the original matrix, with rows repeated up to sign according to the fixed ancestors. Consequently only $\theta n^2$ entries can change. The number of choices is

$$
|\mathcal H_{n/2^h}|^p=2^{(\theta+o(1))D_n}
$$

for this fixed depth. Negating each variable subtree simultaneously permutes the choices since one can negate all its leaves. The two resulting Hamming distances to $H_0$ sum to $\theta n^2$. At least half the choices therefore give graph distance at most $\theta/8\le r$. Divide by at most $N!$ for isomorphisms and let $\theta$ approach $8r$ from below. For $r=0$ keep just the center. This gives the uniform lower estimate.

## Packing and covering

Choose a maximal subset with all distances strictly greater than $r$. Its radius-$r$ balls cover the family, so the ball upper bound together with $|\mathcal G_N|=2^{(1+o(1))D_n}$ gives the desired lower estimate for both packing and covering, even with external covering centers.

For the packing upper bound suppose $r>0$ and choose a fixed dyadic $0<\theta=p/2^h<8r$. Represent each member of a packing by one matrix. Group the representatives by all choices except the $p$ selected subtrees at depth $h$, using the same node positions throughout. There are at most

$$
|\mathcal H_n|/|\mathcal H_{n/2^h}|^p=2^{(1-\theta+o(1))D_n}
$$

groups, by the unique decomposition. Within a group of size $s$, draw two representatives independently and uniformly. Their expected Hamming distance is at most $\theta n^2/2$, since only $\theta n^2$ binary entries vary and each differs with probability at most one half. This is the averaging argument in [the bound of Plotkin](https://ieeexplore.ieee.org/abstract/document/1057584). On the other hand, two distinct representatives must differ in more than $4rn^2$ entries. Therefore

$$
(1-1/s)4r\le\theta/2.
$$

The group size is bounded independently of $n$. Letting $\theta$ increase to $8r$ gives the packing upper bound. It also bounds the covering number by maximality. For $r=0$ both numbers equal the family size. Finally the positive packing exponent for each $r<1/8$ gives the diameter limit. $\square$
