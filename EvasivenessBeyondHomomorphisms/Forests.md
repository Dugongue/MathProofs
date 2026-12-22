# A linear-size witness for all-edge query complexity

There is an absolute $c>0$ with the following property. For every sufficiently large $n$, let $P$ be any increasing isomorphism-invariant property of simple graphs on $n$ vertices, false on the empty graph. Suppose it accepts even **one** linear forest on at most
$$
 n/2 - n^{1-c}
$$
nonisolated vertices, with each path on at most $n^c$ vertices. Then it has deterministic adjacency-query complexity $\binom n2$. There are no conditions on its other minimal witnesses.

In particular one may take a matching of $\lfloor n/4-n^{1-c}\rfloor$ edges, or a disjoint union of paths of many different lengths. The proof arranges that every edge orbit individually contains the same prescribed linear forest.

## Finding two sizes

We give the elementary lower sieve detail to keep the uniformity in $n$ visible. The principle is the [fundamental lemma of sieve theory](https://pub.math.leidenuniv.nl/~evertsejh/Fundamental%20Lemma.pdf). On an interval of $M$ consecutive integers, forbid at most two residue classes for each odd prime $p\le z$, and at most one for $p=2$. For some absolute integer $A$, if $z$ is large and $M\ge z^A$, at least a constant times $M/(\log z)^2$ integers survive.

Indeed group the primes in bands $(z^{2^{-i-1}},z^{2^{-i}}]$, $i\ge0$. If $g_p$ is the forbidden fraction then $\sum g_p$ on each band is bounded by an absolute constant $C$ by Mertens' theorem. Also $g_p\le2/3$. Let $r_i$ count the violations of one integer in band $i$, and put $k_i=2K+2i$ for a sufficiently large fixed $K$. The polynomial
$$
 U_i=\sum_{j=0}^{k_i}(-1)^j\binom{r_i}j
$$
majorizes the indicator $I_i$ of no violation and $0\le U_i-I_i\le E_i=\binom{r_i}{k_i+1}$. Thus
$$
 \prod I_i\ge\prod U_i-\sum_i E_i\prod_{j\ne i} U_j.
$$
Under independent residues the expectation of $U_i$ is at least $\prod(1-g_p)\ge e^{-3C}$ on that band, and that of $E_i$ at most $C^{k_i+1}/(k_i+1)!$. Choose $K$ so that the sum of their error-to-upper ratios is below $1/2$. The expected right side is at least half the product of all allowed fractions, hence $\gg1/(\log z)^2$ by Mertens and convergence of the sum of reciprocal prime squares.

On expansion every squarefree modulus used is at most $z^B$, where $B=\sum_{i\ge0}(k_i+1)2^{-i}$. Each prime subset appears at most once, since an error term specifies exactly one band above cutoff. The Chinese remainder theorem makes the actual sum of each product of violation indicators differ from $M$ times its independent expectation by at most $2^{\omega(d)}\le d$ for modulus $d$. Total error is $O(z^{2B})$, proving the claim for $A>2B+1$.

Put $z=n^{3c}$, with $c>0$ so small that $3cA<1-5c$. If $n$ is even put $B_0=1$. Otherwise take $B_0$ to be the least power of two at least $z$. Choose $t$ with
$$
 |B_0t-n/2|\le n^{1-2c},\qquad m=n-B_0t
$$
so that $t,m$ are coprime and both have no prime divisor at most $z$. Indeed the interval for $t$ has length $M\gg n^{1-5c}$. For each odd prime exclude the at most two roots of $t(n-B_0t)$ and at two require odd $t$, which also makes $m$ odd. Of the survivors, those divisible by a prime $p>z$ dividing $n$ number at most $O((M/z+1)\log n)$, negligible by the sieve bound. Every common divisor would have a prime factor dividing $n$.

## The action

Use one cyclic block of size $m$ and a second side of $t$ cells of size $B_0$. If $B_0>1$, act independently by additive field translations in each cell. Take a single permutation rotating the cyclic block by one and rotating the cells by one, multiplying the field coordinate by a primitive element upon wrapping around the cell list. For $B_0=1$ omit the field actions. The normal translations are a 2-group and the quotient is cyclic. By the [Smith and Lefschetz fixed-point test](../GraphEvasivenessTheorems/CombHamilton.md), it suffices that every edge orbit contains the witness. Then the only rejected invariant graph is empty and its signed sum is one.

* Across the two sides there is a single complete bipartite orbit by coprimality and the independent translations. Alternating between sides gives a path on at least $2\min(m,B_0t)$ vertices up to truncation at $n$.
* Inside the cyclic block any difference orbit is a union of cycles of length greater than $z$, by the factor restriction on $m$.
* Within cells, if present, there is one orbit consisting of disjoint cliques of size $B_0$, since the $t$th power of the rotation acts transitively on nonzero differences.
* Between cells each cyclic distance gives a union of cycles of cells of length greater than $z$, with all edges between successive cells. Each component has a spanning path. Traverse the cell cycle repeatedly, using one fresh vertex in each cell per lap.

Thus each internal orbit supplies paths covering its entire side in pieces of size at least $z$. Pack the requested paths consecutively, passing to a fresh piece whenever necessary. This wastes at most $n^c$ positions per piece, at most $O(n^{1-2c})$ in total including the rounding of the side sizes. The reserved $n^{1-c}$ absorbs this loss. This proves the theorem.
