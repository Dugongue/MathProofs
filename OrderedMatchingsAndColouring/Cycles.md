# Directed triangle trees near the maximum minimum outdegree

The [Hoàng–Reed conjecture](https://www.openproblemgarden.org/op/hoand_reed_conjecture) asks whether minimum outdegree $k$ guarantees $k$ directed cycles that can be ordered so each after the first shares at most one vertex with the union of the preceding cycles. We use finite loopless digraphs without parallel arcs. An oriented graph also forbids opposite arcs on a vertex pair.

A **triangle tree** starts with a single vertex. Each step adds a directed triangle meeting the current vertex set in exactly one vertex. A triangle tree with $q$ triangles therefore covers $2q+1$ vertices. [Havet, Thomassé and Yeo](https://perso.ens-lyon.fr/stephan.thomasse/liste/hoang.pdf) proved that every tournament has a triangle tree with as many triangles as its minimum outdegree. For arbitrary digraphs the case $k=3$ was proved by [Welhan](https://doi.org/10.1016/j.disc.2010.03.001).

We give sufficient conditions allowing missing pairs, and a reduction for digraphs with opposite arcs. We do not settle the unrestricted conjecture.

## Theorem

Let $D$ be an oriented graph on $n\ge10^8$ vertices with minimum outdegree at least an integer $k$. Write

$$
s=n-1-2k,\qquad 0\le s\le n/10^6.
$$

Then $D$ has a triangle tree with $k$ triangles under **either** of the following conditions.

1. $s\le\sqrt n/2000$.
2. The minimum indegree is at least $10^6s$.

Even without either extra condition, $D$ has a triangle tree with at least

$$
k-\left\lceil 750000s^2/n\right\rceil
$$

triangles. The constants are chosen for convenience.

The main issue is that a high minimum outdegree allows a small set of vertices of very low indegree. We first reserve disjoint triangles for as many of these vertices as possible. We bound the number left over by charging missing pairs and excess outdegrees in the remaining graph. A small triangle tree through prescribed vertices then makes it possible to complete the construction by a matching.

## 1. Reserving triangles

Let $E$ be the vertices of indegree below $0.49n$, and let $R=V(D)\setminus E$. Each indegree is at most $n-1-k=k+s$ because opposite arcs are forbidden. The sum of the deficits from this upper bound is at most $ns$, since the sum of the indegrees is at least $nk$. For $n\ge10^8$ each vertex of $E$ has deficit greater than $n/101$. In fact the deficit is at least $n/100$ if $s\ge1$, since $k+s=(n-1+s)/2$. If $s=0$ all deficits vanish. Thus $|E|\le100s$.

Take an inclusion-maximal collection of vertex-disjoint directed triangles, each with one vertex of $E$ and two vertices of $R$. Call these the reserved triangles. Let $B$ be the uncovered vertices of $E$, put $b=|B|$, and let $U$ be the uncovered vertices of $R$. Put $f=n-|U|$. Then

$$
b\le100s,\qquad f\le300s.
$$

We prove that if $b>s$ then

$$
b-s\le 1500000s^2/n,\qquad \delta^-(D)<10^6s.
\tag{1}
$$

Suppose $b>s$, so $s\ge1$. Set $A=V(D)\setminus B$. Write $F$ for the number of arcs from $A$ into $B$, $M$ for the number of nonadjacent unordered pairs in $A$, and $e_x=d_D^+(x)-k$ for $x\in A$. Summing the outdegrees over $A$ gives the identity

$$
F=\frac{|A|(b-s)}{2}+M+\sum_{x\in A} e_x.
\tag{2}
$$

In particular $F\ge n(b-s)/3$, since $b\le100s$. For $x\in A$ let $m_x$ count its nonneighbours in $A$ other than itself. Then

$$
\sum_{x\in A}(m_x+e_x)\le2F.
\tag{3}
$$

For $y\in B$, put $X_y=N^-(y)\cap U$, $Y_y=N^+(y)\cap U$, and $r_y=|X_y|$. These two sets are disjoint and $|Y_y|\ge k-f$. No arc goes from $Y_y$ to $X_y$, since otherwise the reserved collection could be enlarged. For each $x\in X_y$, each vertex of $Y_y$ contributes either an outneighbour or a nonneighbour in $A$. Within $X_y$, each unordered pair contributes at least once to the sum of outdegrees and nonneighbour counts. Therefore

$$
kr_y+\sum_{x\in X_y}(m_x+e_x)
\ge r_y(k-f)+\binom{r_y}{2}.
$$

Put $Q=\sum_{y\in B} r_y$. As $Q\le F$ and each term in (3) is used at most $b$ times, we obtain

$$
\sum_{y\in B} r_y^2\le (2f+1)Q+4bF\le1001sF.
$$

By Cauchy–Schwarz and the bound on the arcs from $A\setminus U$ into $B$,

$$
F\le fb+Q\le30000s^2+\sqrt{100100s^2 F}.
$$

It follows that $F\le500000s^2$. Indeed, if $F$ exceeded this value, each term on the right would be below $F/2$. The lower bound following (2) proves the first part of (1). Some vertex in $B$ has indegree at most $F/b+b\le500100s$, proving the second part.

Under condition 1 we have $1500000s^2/n<1$, so (1) would contradict integrality. Condition 2 directly contradicts (1). Hence $b\le s$ in either case.

## 2. Pairs in the high-indegree set

Call a pair of distinct vertices of $R$ rich if at least $n/100$ other vertices of $R$ form a directed triangle with the pair. We show that every vertex of $R$ has more than $0.7n$ rich partners there.

Within $D[R]$ each indegree and each outdegree is at least $0.489n$, hence at most $0.511n$. Each vertex has at most $0.022n$ nonneighbours there. Fix $x\in R$ and write $O,I$ for its outneighbours and inneighbours within $R$. If $y\in O$ and the pair $x,y$ is not rich, then $y$ sends fewer than $0.01n$ arcs to $I$. Consequently it sends at least

$$
(0.489-0.01-0.022)n=0.457n
$$

arcs to $O$. If $z$ vertices of $O$ satisfy this bound, their combined outdegree within $O$ is at most

$$
z(|O|-z)+\binom z2\le z(0.511n-z/2).
$$

Thus $z\le0.108n$. Reversing the arcs gives the same bound on nonrich partners in $I$. At least $(2\cdot0.489-2\cdot0.108)n>0.7n$ rich partners remain.

## 3. Connecting the reserved triangles

In each reserved triangle designate one of its two $R$-vertices as the anchor and the other as the spare. Write $R'$ for $R$ with the spares removed. Each rich pair has at least $0.009n$ possible third vertices in $R'$, since at most $100s$ spares were excluded.

There exists a set $S\subseteq R'$ of size at most $\lceil n/1000\rceil$ meeting the set of possible third vertices of every rich pair. Indeed sample $\lceil n/1000\rceil$ times independently and uniformly from $R'$. The probability that any pair is missed is at most

$$
n^2\exp(-0.009n/1000)<1
$$

for $n\ge10^8$. Take the distinct sampled vertices.

Construct a triangle tree inside $R'$ containing $S$ and every anchor. Start with a fixed vertex $r\in R'$. For each required vertex $z$ not yet in the tree, choose a fresh vertex $y\in R'$ that is a rich partner of both $r$ and $z$. There are more than $0.4n$ common rich partners in $R$ before exclusions. Attach a triangle on $r,y$ and a fresh witness other than $z$, then a triangle on $y,z$ and a further fresh witness. There is room throughout, because the entire construction uses at most

$$
1+4\left(\lceil n/1000\rceil+100s\right)<0.005n
$$

vertices, and every rich pair has at least $0.009n$ witnesses in $R'$. Now attach each reserved triangle at its anchor. All the spares and all the reserved vertices of $E$ are still available, so each step adds exactly two vertices. The resulting tree has odd order below $0.006n$.

## 4. Completion by matching

Let $N$ be the largest odd integer at most $\min(2k+1,n-b)$. The current tree covers every vertex of $E\setminus B$ and avoids $B$. Choose enough unused vertices of $R$ to reach order $N$, and call the chosen set $Z$. This is possible because the tree together with all unused vertices of $R$ has order $n-b$. The set $Z$ has even size greater than $0.98n$.

Make an undirected graph on $Z$ by joining rich pairs. Each vertex has more than $0.7n-(n-|Z|)>|Z|/2$ neighbours, so by Dirac's theorem the graph has a Hamiltonian cycle and hence a perfect matching. For each matched pair attach a triangle using a witness in $S$. Reusing a witness causes no difficulty, since the two matched vertices are new each time.

This gives $(N-1)/2$ triangles, equal to $k$ when $b\le s$ and otherwise equal to $k-\lceil(b-s)/2\rceil$. The theorem follows from (1).

## Opposite arcs

There is a direct extension to digraphs. Form an undirected graph on the same vertices by joining pairs supporting both opposite arcs. Take any inclusion-minimal vertex cover $P$ of this graph, with $h=|P|$. The digraph $D-P$ is oriented and has minimum outdegree at least $k-h$. If $h<k$ and the exact part of the theorem applies to $D-P$ with parameters $n-h,k-h$, the original Hoàng–Reed conclusion holds in $D$. Indeed each $v\in P$ has a partner outside $P$ supporting both arcs, by minimality. After constructing the triangle tree, append one such two-cycle for each $v\in P$. Its vertex in $P$ is new, as required. If $h\ge k$, simply take $k$ of these two-cycles.
