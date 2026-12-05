# Additive shattering by convex translates is eventually binary

Let $D(n)$ be the supremum of all integers $m$ such that some convex set $C\subseteq\mathbb R^{n+1}$ additively shatters an $n$-factor grid of side length $m$. Thus there are maps $x_k:[m]\to\mathbb R^{n+1}$ for $1\le k\le n$ and translations $y(S)$ for every $S\subseteq[m]^n$ such that, with $p_i=\sum_{k=1}^n x_k(i_k)$,
$$
y(S)+p_i\in C\quad\Longleftrightarrow\quad i\in S.
$$
The convex set need not be closed, bounded, or full dimensional.

**Theorem.** $D(n)=2$ for every $n\ge32$. Consequently $D(n)$ is bounded by an absolute constant for all $n\ge1$.

Sai Smaran S B proved $D(2)=2$, gave the universal estimate $D(n)\le65536^n$, and asked in §8 whether $D(n)$ is bounded. The present theorem answers the boundedness question and determines the exact value in every sufficiently large arity. Together with the known exponential estimate in the finitely many smaller arities it already gives a uniform constant. The separate numerical conjecture $D(n)\le3$ is reduced to arities $3\le n\le31$, since $D(1)=3$. [Sai Smaran, Theorems 1.2–1.3 and §8](https://hexagonmath.org/pdf/2612.00229v1) · [Naszódi–Taschuk, planar translates](https://arxiv.org/abs/0907.5223)

## Missing strict maxima of projections

Suppose toward a contradiction that a ternary grid is shattered. Put $I=[3]^n$. Each $p_i$ lies outside the convex hull of the other $p_j$, since a translate witnesses the subset $I\setminus\{i\}$. Let $K_i$ be the nonempty open cone
$$
K_i=\{u\in\mathbb R^{n+1}:
\langle u,p_i-p_j\rangle>0\text{ for every Hamming-distance-one neighbor } j\}.
$$
Nonemptiness follows by strict separation from that finite convex hull. A vector in $K_i$ strictly maximizes the $i_k$-th point in each factor, since changing just coordinate $k$ subtracts another point of that factor.

For $v\ne0$, let
$$
I^\pm(v)=\{i\mid\exists u\in K_i,\ \pm\langle u,v\rangle>0\},
\qquad F(v)=I\setminus(I^-(v)\cap I^+(v)).
$$
The set $I^-(v)\cap I^+(v)$ consists exactly of the tuples having a strict maximizing functional after projecting the factors onto $v^\perp\cong\mathbb R^n$. In one direction take a positive linear combination of the two witnesses for opposite signs to get a member of $K_i\cap v^\perp$. In the other direction perturb a member of $K_i\cap v^\perp$ to each side, using the openness of $K_i$. The strict inequalities treat tied projected points as distinct alternatives that cannot maximize strictly together.

We use the bias-free maximal-region formula of Montúfar, Ren and Zhang. For $n$ factors of three points in $\mathbb R^n$, a strict tuple gives an open region of simultaneous unique activation of the $n$ units $\max_{a\in[3]}\langle u,Q_k(a)\rangle$. Its sum is a vertex of the Minkowski sum of the factor polytopes, and distinct strict tuples have distinct sums: using a strict maximizing functional for one tuple gives a strictly smaller value on the other sum. This also applies to repeated or lower-dimensional input lists, because strict tuples persist under a small generic perturbation of the individual points.

For completeness, the required critical case of the formula follows directly from Proposition 2.8 and Theorem 6.3 of the same paper. Choose $n$ triangles in $\mathbb R^n$ maximizing the number of vertices of their sum. Perturb the triangle vertices into a simple central arrangement while preserving all strict tuples by their finitely many strict witness inequalities. The perturbation can be chosen so every set of at most $n$ difference vectors, one from each of distinct triangles, is independent. This is a finite list of nonvanishing determinant conditions, each realizable by prescribing the selected differences separately. It ensures the simple-arrangement condition of Definition 6.1. The perturbed sum still attains the maximum. By Proposition 2.8 its proper subsums of $j$ triangles have $3^j$ vertices. The regions of each simple central arrangement and its subsums count their vertices, by Proposition 2.7. Apply Theorem 6.3 in its ambient dimension $n$, using $n-1$ as the paper's dimension parameter and $n$ summands. It yields the maximum
$$
1+\sum_{j=0}^{n-1}(-1)^{n-1-j}\binom nj\,3^j
=3^n-2^n+1 .
$$
Equivalently this is Theorem 3.6's bias-free formula at the same parameter values. We conclude that
$$
|F(v)|\ge 2^n-1.
\tag{1}
$$
[Montúfar–Ren–Zhang, Propositions 2.7–2.8, Theorem 3.6 and Theorem 6.3](https://arxiv.org/pdf/2104.08135)

## A finite list of sign types

Let $W$ contain at most one orientation of each nonzero pairwise difference of points within a factor, and all $n+1$ coordinate vectors. In particular $|W|\le 3n+n+1=4n+1$. Let $\mathcal R$ contain one nonzero representative from every line orthogonal to $n$ linearly independent members of $W$. Then
$$
|\mathcal R|\le\binom{4n+1}{n}\le\big(e(4+1/n)\big)^n<12^n
$$
for $n\ge4$.

The signs of $v$ on $\mathcal R$ determine both $I^-(v)$ and $I^+(v)$, including when some signs vanish. To see this, the closure of $K_i$ is given by the corresponding weak inequalities, because $K_i\ne\varnothing$ and adding a small positive multiple of a strict witness makes every inequality strict. Intersect the weak cone with any closed coordinate orthant and take the slice $\sum_\ell |u_\ell|=1$ in that orthant. If nonempty, this is a bounded polytope. At each vertex the active homogeneous constraints have at least $n$ independent normals, because they and the slice equation together span dimension $n+1$. Their directions belong to $W$ up to sign. Thus each slice vertex lies on a line in $\mathcal R$, with a fixed orientation determined by the vertex. The slice vertices generate the weak cone in that orthant by positive combinations. A strict positive or negative value of $\langle u,v\rangle$ somewhere in the weak cone therefore occurs precisely when one of these fixed generating rays has that strict sign. Perturbing a generating ray by a small positive multiple of a fixed member of $K_i$ preserves its strict sign and yields a member of $K_i$. This gives the claimed determination.

An arrangement of $R$ linear functionals in dimension $d$ has at most $(2R+1)^d$ sign vectors, counting zero signs as well. Indeed, the bound $\sum_{j=0}^d 2^j\binom Rj$ follows by induction: when adding a hyperplane, an old open sign cell that it crosses may contribute two additional sign cells, and the number crossed is bounded by the number of sign cells of the restricted arrangement in dimension $d-1$. Therefore the number $P$ of sign types of nonzero $v$ satisfies
$$
\ln P\le(n+1)(\ln3+n\ln12)<4n^2\qquad(n\ge4).
\tag{2}
$$

## An independent set with incompatible labels in every type

Give $I$ the ternary Hamming graph, with adjacent tuples differing in exactly one coordinate. Independently select each tuple with probability $p=1/(2n+1)$. Retain the selected tuples having no selected neighbor, forming an independent set $A$. In addition, give every tuple an independent uniform bit, and let $B\subseteq A$ consist of those retained tuples whose bit is negative. We show that it is possible to do this so that every nonzero direction $v$ fails at least one of the inclusions
$$
B\subseteq I^-(v),\qquad A\setminus B\subseteq I^+(v).
\tag{3}
$$

Fix a sign type and its set $F=F(v)$. For each $i\in F$, at least one of the two prescribed signs is unavailable in this type. If $i$ is retained and its bit requests an unavailable sign, then (3) fails. The probability of this event is at least
$$
\frac12 p(1-p)^{2n}\ \ge\ \frac{1}{14n}
\qquad(n\ge3),
$$
because $(1-p)^{2n}=(1+1/(2n))^{-2n}>e^{-1}>1/3$. Each event depends only on the selection variables in the closed radius-one Hamming ball about $i$ and on its own bit.

Greedily choose points of $F$ at pairwise Hamming distance at least three, at each step removing the closed ball of radius two around the chosen point. Such a ball contains $1+2n+4\binom n2=1+2n^2$ points. By (1) the procedure selects at least
$$
\frac{2^n-1}{1+2n^2}\ \ge\ \frac{5\cdot2^n}{11 n^2}
\qquad(n\ge4)
$$
points. Their closed radius-one balls are pairwise disjoint, so the incompatibility events are independent. The probability that this type satisfies (3) is at most
$$
\left(1-\frac1{14n}\right)^{(2^n-1)/(1+2n^2)}
\ \le\ \exp\!\left(-\frac{2^n}{31 n^3}\right).
$$
By (2), the probability that *any* type satisfies (3) is at most $\exp(4n^2-2^n/(31n^3))<1$ for $n\ge32$. The required elementary inequality is $2^n>124 n^5$. At $n=32$ it reduces to $128>124$, and $2^n/n^5$ is strictly increasing afterwards, since $2(1-1/(n+1))^5\ge2(1-5/(n+1))>1$. Thus fix an independent set $A$ and labels $B$ for which every nonzero direction fails (3). In particular $A\ne\varnothing$, as no direction could fail both vacuous inclusions for $A=\varnothing$.

## The two shattering translations give a contradiction

Use the two subsets $S=I\setminus B$ and $T=I\setminus(A\setminus B)$, and put $v=y(T)-y(S)\ne0$, since the labels differ at each $i\in A$. For any $i\in B$, the point $y(S)+p_i$ lies outside $C$ whereas $y(T)+p_i\in C$. Furthermore, every Hamming-distance-one neighbor $j$ of $i$ is outside $A$ by independence, hence belongs to both $S$ and $T$. Separate $y(S)+p_i$ strictly from the finite convex hull of $y(T)+p_i$ and the neighbors $y(S)+p_j$, all contained in $C$. The separating functional lies in $K_i$ and has $\langle u,v\rangle<0$. It follows that $B\subseteq I^-(v)$. For $i\in A\setminus B$, interchange the two translations to conclude $A\setminus B\subseteq I^+(v)$. This is (3), the desired contradiction. The two-translate separation is the one used by Sai Smaran. The independent set and its opposite-sign labels are chosen using the uniform supply of missing projected maxima. [Sai Smaran, proof of Theorem 1.3, Step 7](https://hexagonmath.org/pdf/2612.00229v1#page=16)

A shattered grid of larger side length would restrict to a shattered ternary grid. Therefore $D(n)\le2$ for $n\ge32$.

## Binary grid construction in every arity

In $\mathbb R^{n+1}$, use $x_k(0)=-e_k$ and $x_k(1)=e_k$, so the grid points are the vertices of an $n$-cube in the first $n$ coordinates. Put $w=(e_1+\cdots+e_n)/\sqrt n$, $z=e_{n+1}$, and let $V$ be their span. Write $p_+=\sqrt n\,w$ and $p_-=-\sqrt n\,w$. Choose $0<\varepsilon<1/\sqrt{2n}$. For each label set $S$, viewed as a subset of cube vertices, choose a distinct $y(S)$ on the circle of radius $\varepsilon$ in $V$ with
$$
\langle w+z,y(S)\rangle<0\ \Longleftrightarrow\ p_+\in S,\qquad
\langle -w+z,y(S)\rangle<0\ \Longleftrightarrow\ p_-\in S.
$$
Avoid the endpoints of the four open arcs. All four sign pairs are possible and each arc is infinite. Let $C$ be the convex hull of the included points $y(S)+p$ with $p\in S$.

An excluded $y(S)+p_+$ has score above $\sqrt n$ for the functional $w+z$. Each included point with base $p_+$ has score below $\sqrt n$ by its chosen sign. Every point with a different base vertex has score at most $\sqrt n-2/\sqrt n+\sqrt2\,\varepsilon<\sqrt n$. Thus the excluded point lies outside $C$. Use $-w+z$ at $p_-$.

For any other cube vertex $p$, choose $u\in V^\perp$ in the first $n$ coordinates whose coordinate signs agree with $p$. To do so, set the positive entries equal to the number of negative coordinates of $p$, and the negative entries equal to minus the number of positive coordinates. The functional $u$ strictly exposes $p$ among cube vertices and vanishes on every translation. The functional $y(S)/\varepsilon$ strictly exposes $y(S)$ among the distinct translation vectors. A sufficiently large positive multiple of $u$ plus $y(S)/\varepsilon$ strictly exposes $y(S)+p$ among all translated grid points. Therefore every excluded point lies outside $C$, giving the binary shattering. Kitamura previously proved the two-factor lower bound. [Kitamura, formalized two-factor construction](https://github.com/KitaKen1/vcdim-convex-counterexample/tree/ad7ffff1514843c886633f5408c6456dfb2e2a49)
