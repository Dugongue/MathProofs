# Joint prefix complexity of binary straight-line grammars

For $r$ infinite binary strings and nonempty $S\subseteq[r]$, let $g_S(n)$ be the fewest binary concatenation gates in an acyclic circuit outputting the length-$n$ prefixes indexed by $S$. Bits are free and intermediate strings reusable. Put $x_S(n)=g_S(n)\log_2(n)/n$.

**Theorem.** On a comeagre set of tuples in the product topology the simultaneous cluster set contains every profile

$$c_S=\sum_{A\cap S\ne\varnothing}w_A,\qquad w_A\ge0,\qquad \sum_{A\ni i}w_A\le1,$$

with weights indexed by nonempty subsets of $[r]$. For pairs the cluster set is exactly

$$0\le a,b\le1,\qquad \max(a,b)\le c\le a+b$$

in singleton, singleton, joint order. For independent fair strings the profile converges almost surely to $x_S=|S|$.

## Two gate estimates

All logs have base two. For $m\ge2$ each gate introduces at most $m-1$ new length-$m$ factors across its join. Thus the number of distinct such factors across all outputs is at most $(m-1)g_S(n)$.

Conversely for large $n$ precompute every nonempty word of length at most $L=\lfloor\log n-2\log\log n\rfloor$ by appending bits. This costs $O(2^L)=o(n/\log n)$ gates. Any fixed number of words of total length $M$ cost at most $M/L+O(1)$ more gates by joining pieces. In particular $\limsup x_S\le |S|$.

## Category

Fix feasible rational weights, a positive tolerance and a threshold $N$. Simultaneous approximation within tolerance at some $n\ge N$ defines an open set. To prove density prescribe arbitrary prefixes of common length $d$. For large $n$ take disjoint consecutive blocks $B_A$ of lengths $\lfloor(n-d)w_A\rfloor$ from a cyclic binary de Bruijn word of order $m=\lceil\log(rn)\rceil$. Their total length is at most $rn\le2^m$. Such a word comes from an Euler tour on length-$(m-1)$ words with each length-$m$ word an edge from prefix to suffix. Degrees balance and appending a target gives connectivity.

Append to row $i$ the blocks with $i\in A$ in fixed order and pad with zeros. Every block meeting $S$ occurs in its outputs. Taking one copy per block, all internal length-$m$ windows are distinct. Hence

$$(m-1)g_S(n)\ge\sum_{A\cap S\ne\varnothing}\max(0,|B_A|-m+1)\ge nc_S-O_{r,d}(\log n).$$

The dictionary builds each meeting block once, with prefixes, joins and zero padding by doubling costing $O_r(d+\log n)$ extra gates. Empty pieces are omitted. Thus $x_S(n)=c_S+o(1)$ simultaneously for these extensions.

Baire's theorem on the complete binary product gives a comeagre intersection over rational weights, positive rational tolerances and integer thresholds. Round real weights down and choose increasing witnessing lengths. For pairs, dropping outputs and combining circuits force the stated inequalities. Conversely $w_1=c-b$, $w_2=c-a$, $w_{12}=a+b-c$ realize every allowed triple.

## Probability

At $N=2^k$ take $m=k+\lceil4\log k\rceil$. Among the $r$ length-$N$ rows the expected number of pairs of equal windows is at most $(rN)^2 2^{-m}\le r^2N/k^4$. Even for overlapping windows at distance $j<m$, equality leaves just $j$ free bits among $m+j$. By Markov's inequality the probabilities of exceeding $N/k$ collisions are summable. Almost surely, eventually for every $N/2\le n\le N$ and every $S$ there are at least $|S|(n-m+1)-N/k$ distinct windows. The two gate estimates now squeeze $x_S(n)$ to $|S|$.
