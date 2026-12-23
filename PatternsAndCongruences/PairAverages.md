# Avoiding complete systems of pairwise averages in dense hosts

Fix an integer $s\ge 5$ and a real number $0<\delta\le 1$. Write

$$
m=\binom{s}{2},\qquad q=\frac{s-1}{m-1}.
$$

**Theorem.** For every sufficiently large $n$, every $U\subseteq\{1,\ldots,n\}$ of size at least $\delta n$ contains a set $B$ of size

$$
|B|\gg_{s,\delta} n^{1-q}(\log n)^{1/(m-1)}
$$

such that no $s$ distinct integers $x_1,\ldots,x_s$ satisfy $(x_i+x_j)/2\in B$ for every $i<j$. The integers may have either sign and the averages may repeat.

**Consequence for [Erdős problem 866](https://www.erdosproblems.com/866).** Let $g_k(N)$ be the least excess over $N$ forcing all pairwise sums of $k$ distinct integers in a subset of $\{1,\ldots,2N\}$. With $k=s+2$ we have

$$
g_k(N)\gg_k N^{1-(k-3)/(\binom{k-2}{2}-1)}
(\log N)^{1/(\binom{k-2}{2}-1)}.
$$

Indeed, set $n=\lceil N/2\rceil$ and take all the odd numbers in the interval together with $\{4b-2:b\in B\}$. Three even summands would include two in the same class modulo four, whose sum would be divisible by four. Thus at least $s$ summands would be odd. Writing these as $2x_i-1$ gives the forbidden averages. The same bound works with positive summands. The host $U$ allows any prescribed positive proportion of the candidate even elements in the class $2\bmod 4$ to be available.

The conclusion is an existence bound with a logarithmic gain over elementary random deletion. The sharp growth order remains open. For $7\le k\le 12$, Koch [1] gives stronger exponents for the unrestricted host.

## Proof

Take the hypergraph on $U$ whose edges are sets of all pairwise averages of $s$ distinct integers, provided all the averages belong to $U$. Record each edge just once. The summands are $O(n)$ in absolute value since each is the sum of two averages minus a third, using any three distinct indices including its own. An edge of size $m$ will be called full.

### Edges with repeated averages

Fix a realizable equality pattern among the $m$ indexed averages with $t<m$ distinct values. Its prescribed equalities define a linear subspace of $\mathbb Q^s$ of dimension $d+1$. At most $O_s(n^{d+1})$ tuples realize the pattern, by choosing free coordinate variables.

The restrictions of the $s$ coordinate functionals to this space form a set $P$ of $s$ distinct points in its dual, since the pattern is realized by distinct integers. They span the dual linearly and evaluate to one on the all-ones solution, so their affine dimension is $d$. The restricted sumset of $P$ has exactly $t$ elements. The prescribed equalities hold identically and any additional identity would hold at the realizing tuple. The ordinary sumset adds at most $s$ diagonal terms. Applying Freiman's dimension lemma [2] in real affine coordinates gives

$$
t\ge |P+P|-s\ge ds-\binom{d+1}{2}.
$$

Here $1\le d\le s-2$, since at least one nontrivial equality holds. Consequently

$$
\frac{t-1}{d}\ge s-\frac{d+1}{2}-\frac1d
>\frac{s}{2}-\frac1{s-1}=\frac1q.
$$

The strict inequality follows by concavity in $d$ and checking $d=1,s-2$ for $s\ge 5$. In particular $d-q(t-1)<0$.

### Overlapping full edges

Consider two distinct full edges sharing exactly $t\ge 2$ values, so $t<m$. Fix the matching of shared index pairs and let $h$ be the rational rank of the corresponding $t$ forms $x_i+x_j$ on the second tuple. There are $O_s(n^{2s-h})$ such pairs of tuples, since the first tuple fixes the right hand sides and then $s-h$ free coordinates suffice for the second. We claim

$$
h-1>q(t-1).
$$

View the $t$ index pairs in the second tuple as a graph, discarding isolated vertices. Each connected component on $v$ vertices contributes rank $v-1$ if bipartite and $v$ otherwise. Indeed a kernel vector has opposite values along every edge. A component of rank $a$ therefore has at most

$$
f(a)=\max\left\{\binom a2,\left\lfloor\frac{(a+1)^2}{4}\right\rfloor\right\}
$$

edges. Its values at $a=1,2,3$ are $1,2,4$ and for $a\ge4$ it equals $\binom a2$. Taking $f(0)=0$, the successive differences are nondecreasing, so $f$ is superadditive and $t\le f(h)$. For $h=2,3$ the bounds $t\le2,4$ respectively imply the claim since $q\le4/9$. For $4\le h<s$ we have

$$
\frac{t-1}{h-1}\le\frac h2-\frac1{h-1}
<\frac s2-\frac1{s-1}.
$$

For $h=s$ use $t<m$. This proves the claim.

### Sampling and independence

Retain each vertex independently with probability $p=n^{-q+\epsilon}$, where $0<\epsilon<q$ will be fixed. Dividing by $np$, the expected number of edges of a fixed repeated-average pattern is at most

$$
O_s(n^{d-q(t-1)+\epsilon(t-1)}).
$$

Likewise, after dividing by $np$, the expected number of pairs of full edges of a fixed overlap pattern with $t\ge2$ is bounded by

$$
O_s(n^{2s-h-1}p^{2m-t-1})
=O_s(n^{1-h+q(t-1)+\epsilon(2m-t-1)}).
$$

The two strict inequalities already proved and finiteness of the patterns allow one choice of $\epsilon$ making every exponent negative. The expected total number of full edges is $O_s(n^sp^m)$. Concentration of the sample size and Markov's inequality therefore give a sample with at least $\delta np/2$ vertices, $o(np)$ repeated-average edges and bad pairs combined, and $O_s(n^sp^m)$ full edges.

Delete a vertex from each repeated-average edge and a vertex from the intersection of each bad pair, skipping configurations already destroyed. The resulting hypergraph is linear, meaning two distinct edges meet in at most one vertex. It is $m$-uniform with $\gg_\delta np$ vertices and average degree

$$
D\ll_{s,\delta} n^{s-1}p^{m-1}=n^{\epsilon(m-1)}.
$$

The Duke–Lefmann–Rödl theorem [3] gives an independent set of size at least $c_m V(\log D/D)^{1/(m-1)}$ in a linear $m$-uniform hypergraph on $V$ vertices when $D$ is sufficiently large. For bounded $D$, retaining vertices with a sufficiently small constant probability and deleting one vertex per surviving edge gives size $\gg_m V$ at the fixed degree cutoff. By monotonicity of $(\log D)/D$ for $D>e$, we obtain an independent set of size

$$
\gg_{s,\delta} np\,n^{-\epsilon}(\log n)^{1/(m-1)}
=n^{1-q}(\log n)^{1/(m-1)}.
$$

The remaining hypergraph is induced on its surviving vertices. Thus this independent set also avoids all the original patterns, as required.

## References

1. B. L. Koch, [The Eventual Five-Summand Threshold and Growth Bounds in Erdős Problem 866](https://doi.org/10.5281/zenodo.24543678), preprint, 2026.
2. M. Matolcsi and I. Z. Ruzsa, [Sumsets and the convex hull](https://math.bme.hu/~matolcsi/hullarxiv.pdf), Theorem 1.1, citing Freiman.
3. R. A. Duke, H. Lefmann and V. Rödl, [On uncrowded hypergraphs](https://doi.org/10.1002/rsa.3240060208), Random Structures & Algorithms 6 (1995).
