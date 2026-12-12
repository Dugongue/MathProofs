# Rational Shannon capacities and a reduction to regular graphs of diameter two

**Abstract.** The Petersen graph and its complement, taken in disjoint union, have Shannon capacity $13/2$. More generally, for $G=KG(n,q)$ with $n\ge 2q+1$ and $q\ge2$,

$$
\Theta(G\sqcup\overline G)=\binom{n-1}{q-1}+\frac nq.
$$

This gives every positive denominator and answers the rational noninteger existence question posed by Lavi and Sason in [§8, item 1](https://www.aimspress.com/aimspress-data/math/2026/1/PDF/math-11-01-111.pdf#page=40). The proof gives an exponentially small relative error for the independent-set count in each strong power. We also show that any noncomplete graph on $N$ vertices can be replaced by a connected regular graph of diameter two on at most $2N^3$ vertices preserving every such count. Thus even this restricted class captures the uniform computability question. Finally, we prove a separate upper certificate using matrices over different finite semirings.

## 1. Zero-error codes

All graphs are finite, simple, and undirected. Two letters are **distinguishable** if they are distinct and nonadjacent. In a product of graphs, two words are distinguishable if at least one coordinate is distinguishable. This defines the strong product $\boxtimes$. A code is a pairwise distinguishable set, so its largest possible size in $X^{\boxtimes m}$ is

$$
A_m(X)=\alpha(X^{\boxtimes m}).
$$

We use the multiplicative capacity $\Theta(X)=\sup_{m\ge1}A_m(X)^{1/m}$. A single vertex gives capacity one, and the empty graph on zero vertices gives zero. A map preserving distinguishability in each coordinate takes codes injectively to codes. Whenever two graphs have such maps in both directions their entire sequences $A_m$ agree.

A useful upper certificate of **price** $a$ consists of real unit vectors $u_x$ indexed by vertices and a real unit vector $c$ with

$$
u_x\perp u_y\quad\text{for distinguishable }x,y,
\qquad
|\langle c,u_x\rangle|^2\ge 1/a.
$$

This is the orthogonal representation method of [Lovász](https://ieeexplore.ieee.org/abstract/document/1055985/). Prices multiply as upper bounds under strong product, because the tensor products of the vectors representing codewords are orthonormal. Their squared overlaps with the tensor product of the handles sum to at most one by Bessel's inequality, and each overlap squared is at least the reciprocal of the product of the prices.

## 2. Pairing a component with a complement

Let $G,H$ have upper certificates of positive prices $a,b$. Assume there is a size-$a$ code in $G$ and a size-$ab$ code in $G\boxtimes H$. In particular $a$ and $ab$ are integers, but $b$ need not be. Write $X$ for the disjoint union of $u$ copies of $G$ and $v$ copies of $H$, with $u,v$ positive integers. Put $A=ua$, $B=vb$, and $S=A+B$.

**Theorem 1.** If $A\ge B$, then $\Theta(X)=S$. For every $m\ge1$,

$$
\sum_{j=\lceil m/2\rceil}^{m}\binom mj A^j B^{m-j}
\ \le\ A_m(X)\ \le\ S^m.
$$

If $A>B$, this implies

$$
0\le 1-\frac{A_m(X)}{S^m}\le
\left(\frac{2\sqrt{AB}}{A+B}\right)^m.
$$

**Proof.** Specify at each position the copy from which its letter comes. Words with different specifications are automatically distinguishable. Hence the maximum code sizes for the specifications add exactly. For $j$ positions of kind $G$ there are $\binom mj u^j v^{m-j}$ specifications. In each one the product upper bound is $a^j b^{m-j}$. Summing gives $S^m$.

Whenever $j\ge m-j$, pair each $H$ position with its own $G$ position. Use the size-$ab$ code on each pair and the size-$a$ code on each of the $2j-m$ remaining positions. The product code has size

$$
(ab)^{m-j} a^{2j-m}=a^j b^{m-j}.
$$

Thus **each** of these specifications attains its exact upper bound. Summing them gives the lower bound. For $j<m/2$ we have $A^jB^{m-j}\le(AB)^{m/2}$, so the omitted terms total at most $(2\sqrt{AB})^m$. For $A>B$ this has strictly smaller exponential rate than $S^m$. For $A=B$ symmetry gives a lower bound of $S^m/2$. Taking roots proves the result. $\square$

When $H=\overline G$, the diagonal $\{(x,x):x\in V(G)\}$ is a code of size $|V(G)|$ in $G\boxtimes H$. Indeed, any two distinct first coordinates are either nonadjacent in $G$ or nonadjacent in $H$. [Alon's Theorem 2.1](https://web.math.princeton.edu/~nalon/PDFS/shann3.pdf#page=2) uses the diagonal for words with exactly as many positions of one kind as of the other. Keeping all specifications on the more abundant side, and coding surplus positions independently, is what allows the unequal prices in Theorem 1. The argument does not assume additivity of Shannon capacity.

## 3. Explicit rational values

Let $n\ge2q+1$, $q\ge2$. The vertices of $G=KG(n,q)$ are the $q$-subsets of $[n]=\{1,\ldots,n\}$, with disjointness as adjacency. Write

$$
N=\binom nq,\qquad a=\binom{n-1}{q-1},\qquad b=n/q,\qquad ab=N.
$$

The $q$-sets containing $1$ form a code of size $a$ in $G$. For $H=\overline G$ take the normalized indicator vector of each $q$-set and handle $\mathbf 1/\sqrt n$. Distinguishable pairs are disjoint and the squared overlaps are $q/n$. This gives price $b$.

Here is a direct proof of the matching price $a$ for $G$. Let $D$ be the adjacency matrix of $G$ and let $d_j=\binom{n-q-j}{q-j}$ for $0\le j\le q$. For $|T|=j$, set $f_T(X)=\mathbf 1_{\{T\subseteq X\}}$ on the vertex set. Let $U_j$ denote the real span of these functions for fixed $j$, with $U_{-1}=0$. These spaces are nested, since for $|T|=j-1$ the sum over its one-element extensions of $f_{T'}$ equals $(q-j+1)f_T$. Also $U_q=\mathbb R^N$. Counting neighbors and using inclusion-exclusion gives

$$
(D f_T)(X)=d_j\mathbf 1_{\{T\cap X=\varnothing\}}
=d_j\sum_{R\subseteq T}(-1)^{|R|} f_R(X).
$$

Thus $D$ preserves $U_j$ and acts modulo $U_{j-1}$ by $(-1)^j d_j$. Since $D$ is symmetric, it acts by that same scalar on $U_j\cap U_{j-1}^\perp$. These spaces give an orthogonal decomposition. The numbers $d_j$ are nonincreasing, by $d_{j+1}/d_j=(q-j)/(n-q-j)$. Hence

$$
M=I+D/d_1
$$

is positive semidefinite. It has diagonal one and vanishes on distinct intersecting sets. Its row sum is $1+d_0/d_1=n/q=b$. Realize $M$ as the Gram matrix of real unit vectors $u_X$. The vector $\sum_X u_X$ has squared norm $Nb$ and inner product $b$ with every $u_X$. Normalizing this sum therefore gives squared overlaps $b/N=1/a$, as required.

For all the stated parameters $a>b$. Indeed $a\ge n-1$ by symmetry and unimodality of the binomial coefficients of order $n-1$, while $b\le n/2$. The diagonal code has size $ab$, so Theorem 1 proves the formula in the abstract.

**The 20-vertex example.** At $(n,q)=(5,2)$ the prices are $4$ and $5/2$. The graph is the disjoint union of the Petersen graph and its complement. For every $m\ge1$,

$$
(13/2)^m-(2\sqrt{10})^m\le A_m(X)\le(13/2)^m.
$$

Consequently its capacity is exactly $13/2$. No finite block attains that capacity, since $(13/2)^m$ is never an integer. The proof does not need to know the capacity of the complement alone.

**All denominators.** At $n=2q+1$ the capacity is $a+2+1/q$, in lowest terms with denominator $q$. In fact every sufficiently large rational number with a given denominator occurs. For $1\le r<q$ take one copy of $G$ and $r$ copies of $H$. Here $a\ge rb$, since $a\ge 2q$ and $(q-1)(2+1/q)<2q$. Theorem 1 gives $a+2r+r/q$. Adding $t$ isolated vertices increases capacity by $t$. To see this, the specification argument gives the upper bound $(S+t)^m$, with $S=a+rb$. For the lower bound use the previous codes on the positions in the old graph. For each length $\ell$ they give at least $S^\ell/2$ by pairing the terms of the binomial sum at $j$ and $\ell-j$. The length-zero code has size one. Summing over the locations and choices of isolated vertices gives at least $(S+t)^m/2$. Thus all values $k+r/q$ with integers $k\ge a+2r$ occur. Integer values follow from edgeless graphs.

## 4. Exact reduction to dense regular graphs

**Theorem 2.** Let $X$ be a noncomplete graph on $N$ vertices. Let $e\ge1$ and $\Delta$ be the edge count and maximum degree of $\overline X$. There is an explicit connected regular graph $Y$ of diameter two on $4e\Delta\le 2N^3$ vertices, of degree $4e\Delta-1-\Delta$, such that

$$
A_m(Y)=A_m(X)\qquad(m\ge1).
$$

**Proof.** In the complement, preserving distinguishability becomes preserving edges. Delete isolated vertices of $\overline X$ to form $J$. Inclusion and the map sending deleted vertices to any fixed remaining vertex are edge-preserving maps in opposite directions. We construct a $\Delta$-regular graph $R$ with edge-preserving maps $J\to R\to J$ whose composite is the identity.

For each edge $f=uv$ of $J$, make a private complete bipartite graph with $\Delta$ vertices on each side. Its vertices are $(u,f,i)$ and $(v,f,i)$ for $0\le i<\Delta$. Start with all these bipartite graphs disjoint. The projection to the first coordinate preserves edges.

For each $u$, choose one incident edge $b(u)$ and designate $s_u=(u,b(u),0)$. Assign the other incident edges $f$ distinct indices $j(u,f)$ in $\{1,\ldots,\Delta-1\}$. There are enough indices even at a maximum-degree vertex. Perform the following edits simultaneously.

1. For each edge $f=uv$, replace the edge between $(u,f,0)$ and $(v,f,0)$ by $s_us_v$. If this is the same edge, keep it.
2. For each incidence $(u,f)$ with $f\ne b(u)$, write $b(u)=uw$ and $z=(w,b(u),j(u,f))$. Replace the edge $s_uz$ by the edge from $(u,f,0)$ to $z$.

The first edits only involve edges with two zero indices. The second edits involve exactly one zero index. In the second edits, the positive-index endpoint $z$ determines $u$ from its edge $b(u)$ and then determines $f$ from the assigned index. Thus no two edits of the second kind use the same positive-index endpoint. Every genuinely new edge joins different private bipartite graphs, so there is no collision with a retained edge. The added edges of the first kind are distinct because they project to distinct edges of $J$. This verifies simplicity, including when $\Delta=1$.

In the first edits the endpoint $(u,f,0)$ is transferred to $s_u$ once for every $f\ne b(u)$. The corresponding second edit transfers one endpoint back. Every degree remains $\Delta$. Every edge still projects to an edge of $J$, and $u\mapsto s_u$ now preserves edges by the first edits. This proves the assertion about $R$.

Take $Y=\overline{R\sqcup R}$. The inclusion of a copy of $R$ and the map identifying the two copies preserve edges in the disjoint union construction. Composing the maps above gives edge-preserving maps in both directions between $\overline X$ and $\overline Y$. Therefore $X$ and $Y$ have identical code sizes at every length. Each of the $e$ private graphs has $2\Delta$ vertices. Taking two copies and complementing gives the stated order and degree. All cross-copy edges occur in $Y$, and an edge of $R$ supplies a nonadjacent pair in $Y$. Hence the diameter is exactly two. $\square$

In particular the noninteger rational values of Section 3 occur on connected regular graphs of diameter two. Uniform approximation of Shannon capacity on this class is equivalent to uniform approximation on all finite graphs. The construction is polynomial in the size of an explicit input graph. Complete graphs and the empty graph are handled directly. No accuracy is lost and the reduction also preserves finite attainment.

## 5. Upper certificates from two coefficient systems

The following independent method gives finite upper tests and can be combined with any lower code. It is a vertex-weighted version of the fractional Haemers method of Blasiak and [Bukh and Cox](https://arxiv.org/abs/1802.00476). The separate coefficient systems need not have a common characteristic.

Fix a finite commutative semiring $K$ with $0\ne1$. Choose positive integers $r$ and $u_x$ for vertices $x$ of $X$. For each vertex supply left and right vectors $L_{xi},R_{xi}$ of length $r$ over $K$, indexed by $1\le i\le u_x$. With the ordinary bilinear dot product require

$$
L_{xi}\cdot R_{xj}=\delta_{ij},
\qquad
L_{xi}\cdot R_{yj}=0\quad\text{if }x,y\text{ are distinguishable}.
$$

**Lemma 3.** For every length-$m$ code $C$,

$$
\sum_{x\in C}\prod_{t=1}^m u_{x_t}\le r^m.
$$

**Proof.** Decorate each word by independently choosing one index at each position. For a decorated word $z$ take tensor products of its left vectors and of its right vectors, giving vectors $L_z,R_z$ of length $r^m$. Their dot products factor by distributivity. Different words yield zero by distinguishability. Different decorations of one word yield zero by a local Kronecker delta. The same decoration paired with itself yields one.

If there are $D$ decorations in total, the map from $K^D$ to $K^{r^m}$ sending $(c_z)$ to $\sum_z c_zL_z$ is injective, since pairing its output with $R_z$ recovers $c_z$. Counting elements and using $|K|\ge2$ gives $D\le r^m$. $\square$

**Theorem 4.** Suppose there is a second such table over any finite nontrivial commutative semiring, with dimension $s$ and multiplicities $v_x$. Let $d>0$ be an integer with $u_xv_x\ge d$ for every vertex. Then

$$
A_m(X)^2 d^m\le (rs)^m,\qquad \Theta(X)\le\sqrt{rs/d}.
$$

Indeed, put $U_x=\prod_t u_{x_t}$ and $V_x=\prod_t v_{x_t}$ for words in a code $C$. Cauchy–Schwarz gives

$$
|C|^2 d^m \le \left(\sum_{x\in C}\sqrt{U_x V_x}\right)^2
\le\left(\sum_{x\in C} U_x\right)\left(\sum_{x\in C}V_x\right)
\le r^m s^m.
$$

If a code of size $M$ at length $k>0$ satisfies $M^2d^k=(rs)^k$, its lower bound matches the upper bound. For any integers $a\ge0$, $b>0$ we then have

$$
a/b<\Theta(X)\quad\Longleftrightarrow\quad a^2d<rsb^2.
$$

**Disjoint union optimization.** Suppose $G,H$ have tables with one index per vertex, of dimensions $a,b$ over the first semiring and $c,d$ over the second. For positive integers $u,v$, use $u$ separate copies of the first $G$ table and $v$ copies of the first $H$ table in disjoint coordinate blocks, one block per local index. Over the second semiring take $v$ copies for $G$ and $u$ for $H$. All required cross-component dot products vanish by disjoint support. The multiplicity product is $uv$ at every vertex. Hence

$$
\Theta(G\sqcup H)^2
\le\frac{(au+bv)(cv+du)}{uv}
=ac+bd+ad\,\frac uv+bc\,\frac vu.
$$

Taking positive rational ratios $u/v$ tending to $\sqrt{bc/(ad)}$ yields

$$
\Theta(G\sqcup H)\le\sqrt{ac}+\sqrt{bd}.
$$

The unequal multiplicities are chosen before taking the weakest vertex. For opposite dimension profiles $(a,b)$ and $(b,a)$ with $a\ne b$, the resulting $2\sqrt{ab}$ is strictly below either raw direct-sum price $a+b$.

## 6. Scope of the computation

The paired table tests involve only finite arithmetic. Exhausting finite operation tables, vector tables and codes therefore gives a search for certified intervals. The explicit family in Section 3 illustrates a different way to close an interval, by using mixed products and summing over many component specifications even when no power can attain the answer.

These arguments leave open whether **every** input graph has arbitrarily accurate, effectively enumerable upper certificates. Lower bounds alone are available by enumerating finite codes. The diameter-two reduction identifies a sufficient input class for a general algorithm without supplying that algorithm. For broader context see [Boche and Deppe on computability](https://arxiv.org/abs/2010.06873), [Zuiddam on the asymptotic spectrum](https://arxiv.org/abs/1807.00169) and [Vrana on probabilistic refinements](https://arxiv.org/abs/1903.01857). The results above use direct finite constructions and inequalities.
