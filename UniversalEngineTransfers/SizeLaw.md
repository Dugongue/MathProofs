# A sharp size law for finite spectral witnesses

For a fixed finite system of priced forbidden tuples, use the admissible hypergraphs, threshold $\Gamma$ and quotient $R_\Gamma(H,z)$ of [Hypergraphs.md](Hypergraphs.md). An edge of type $e$ uses one vertex per participating site, and the required letters on the edges at each vertex must be distinct. The masses $z_v$ are nonnegative with positive sum. We measure size by vertex count. Bounded vertex degree bounds the number of edges by a fixed multiple of this count.

**Theorem.** For every fixed system and every $0<\varepsilon<1/2$ there is a finite admissible hypergraph with

$$
R_\Gamma(H,z)\ge1-\varepsilon,\qquad
|V(H)|\le \exp(C/\sqrt{\varepsilon}),
$$

where $C$ depends only on the system. There is a fixed two-site system with three letters per site and unit prices for which every such witness requires $\exp(\Omega(1/\sqrt{\varepsilon}))$ vertices. The upper estimate does not impose a girth requirement. The matching example admits trees.

## Lower bound from one incoming letter

Fix $d\ge2$. At each of two sites use one incoming letter and $d$ outgoing letters. The tests pair each outgoing letter with the incoming letter at the opposite site, in both directions. All prices are one.

Give the incoming letter probability $1/2$ and each outgoing letter probability $1/(2d)$. This gives threshold at least $1/(4d)$. Uniform mass on the $2d$ tests in [the entropy formula](EntropyRounding.md) gives equality, since at either site its conditional requested-letter law is exactly this distribution.

Orient every edge of an admissible graph toward the endpoint using its incoming letter. Then indegree is at most one and outdegree at most $d$. With $x_v=\sqrt{z_v}$ normalized to $\|x\|_2=1$ define

$$
(Sx)_v=\frac{1}{\sqrt d}\sum_{v\to u}x_u.
$$

The quotient is $R_\Gamma=\langle Sx,x\rangle$. The operator is a contraction by Cauchy–Schwarz and the indegree bound. Moreover each vertex has at most one backwards walk of any fixed length. Thus on a graph of $N$ vertices the matrix of $S^l$ has at most one nonzero entry per column, of size $d^{-l/2}$. Consequently $\|S^l\|\le\sqrt{N/d^l}$ by the sum of squared entries. This holds even in the presence of directed cycles.

If $R_\Gamma\ge1-\varepsilon$ then $\|Sx-x\|_2\le\sqrt{2\varepsilon}$. Telescoping and contractivity give

$$
1-\sqrt{N/d^l}\le\|S^l x-x\|_2\le l\sqrt{2\varepsilon}.
$$

Taking $l=\lceil\log_d(4N)\rceil$ proves the claimed exponential lower bound, already with $d=2$.

For comparison take a full rooted $d$-ary tree through depth $h$, alternating site types, using distinct outgoing letters for the children. On depth $j$ put $x_v=d^{-j/2}\sin((j+1)\pi/(h+2))$, then normalize. Each level contributes its squared sine to the norm before normalization. The quotient is the sum of consecutive sine products divided by the sum of squares, namely $\cos(\pi/(h+2))$. This gives the matching size order in trees.

## A smooth profile for the general construction

The finite construction in [Hypergraphs.md](Hypergraphs.md) used constant total mass per level. Losing entire boundary levels then incurs a first-order error in the ratio of the largest shift to the number of levels. We taper the total mass to obtain a quadratic error.

Use the optimal distributions $\pi_e,p_i$ and incidence masses $m_i$ there, keeping only positive-weight tests and active sites. Put

$$
M=\sum_i m_i=\sum_e k_e\pi_e,\qquad
h_{ia}=\left\lceil\log_b(1/p_i(a))\right\rceil,
\qquad h=\max(1,\max_{i,a} h_{ia}),
$$

using positive probabilities only, with $b>1$. Then $1\le b^{h_{ia}}p_i(a)<b$. For integers $N>2h$ use

$$
f_l=\sin\left(\frac{\pi(l+1)}{N+1}\right),\quad
0\le l<N,\qquad A_N=\sum_{l=0}^{N-1}f_l^2=(N+1)/2.
$$

At level $l$ and site $i$ create $\lceil Lm_i b^{-l}\rceil$ vertices, each of mass $b^l f_l^2$. At level $0\le j<N-h$ create $\lfloor L\pi_e b^{-j}/b\rfloor$ edges of type $e$, requesting their vertices at levels $j+h_{i,a_{ei}}$. The injection argument in [Hypergraphs.md](Hypergraphs.md) applies without alteration because the counts, rather than the masses, control availability.

An edge at level $j$ contributes at least

$$
k_e b^j\left(\prod_{i\in I_e} f_{j+h_{i,a_{ei}}}^{\,2}\right)^{1/k_e}
$$

by $\Gamma/w_e=\prod_i p_i(a_{ei})$. We need a bound on the sum over $j$ of this geometric mean, uniform over all shifts between zero and $h$.

## The profile estimate

For any nonnegative $u_1,\ldots,u_k$ with range $D$,

$$
\frac1k\sum_i u_i^2-\left(\prod_i u_i^2\right)^{1/k}\le 5D^2.
$$

Indeed, if the maximum $B$ is zero the result is immediate. If the minimum is at most $B/2$ the left side is at most $B^2\le4D^2$. Otherwise expand $\log u$ at the arithmetic mean $\bar u$. Its second derivative has absolute value at most $4/B^2$ on the interval. Averaging cancels the linear terms, so the geometric mean of the squares is at least $\bar u^2\exp(-4D^2/B^2)\ge\bar u^2-4D^2$. The variance is at most $D^2$, proving the estimate.

At each $j$ the range of the shifted sines is at most $\pi h/(N+1)$. For any one shift $a\in[0,h]$ the sum of $f_{j+a}^2$ over the allowed $j$ misses at most $h$ terms, all in the two boundary intervals of length $h$. Each missed term is at most $(\pi h/(N+1))^2$. Thus for an absolute constant $C_0$ and any allowed shifts,

$$
\sum_{j=0}^{N-h-1}\left(\prod_i f_{j+h_i}^{\,2}\right)^{1/k}
\ge A_N\big(1-C_0 h^2/N^2\big).
$$

## Integer counts and the final size

Rounding the vertex counts up adds at most $C_1 N b^N$ to the denominator compared with $LM A_N$. In the numerator lower bound, rounding the edge counts down costs at most $C_2 N b^N$, since the displayed lower contribution per edge is at most $k_e b^N$. The constants depend only on the fixed input. Therefore

$$
R_\Gamma\ge
\frac{LM A_N(1-C_0h^2/N^2)/b-C_2 N b^N}
{LM A_N+C_1 N b^N}.
$$

Choose $b=1+\varepsilon/4$, then $N=\lceil C_3 h/\sqrt\varepsilon\rceil$ and $L=\lceil C_4 b^N/\varepsilon\rceil$, with sufficiently large fixed constants. The quotient is at least $1-\varepsilon$. Since the positive letter probabilities are fixed, $h=O(1/\varepsilon)$ and $N\log b=O(1/\sqrt\varepsilon)$. The vertex count is at most $N(LM+C_1)$ after enlarging $C_1$ if necessary. This proves the upper bound and, with the preceding two-site example, its sharp order.
