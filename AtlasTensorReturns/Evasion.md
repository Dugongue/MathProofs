# Evasiveness from signed products of graph orbits

[ProofAtlas v36](https://www.proofatlas.ai/) ranks the graph evasiveness conjecture at 362. It asks if every nonconstant monotone graph property requires all edge queries in the deterministic worst case. Reverse the output if necessary to make the property increasing. Assume invariance under relabelling throughout.

We prove sufficient conditions allowing arbitrarily many prime parts, rejected cycles, and interactions between blocks. Some of these conditions force exponentially many inputs of each sign to require every query. The unrestricted conjecture remains open. These are written proofs.

## A product test

Partition the vertices into blocks of odd prime sizes $p_1,\ldots,p_r$, optionally with one extra vertex $w$. Initially assume the sizes are distinct. Label each block by the residues modulo its prime. Suppose every $K_{p_i,p_j}$ between two blocks is accepted. All graph tests include isolated vertices to reach the prescribed order.

Set $m_i=(p_i-1)/2$. In block $i$ choose a subset of the $m_i$ undirected differences $1,\ldots,m_i$ and put in every edge of each chosen difference, calculated up to sign modulo $p_i$. Denote the number chosen by $k_i$. If $w$ is present, choose a set $J$ of blocks and join $w$ to all vertices in them. Otherwise use only $J=\varnothing$. Put in no other edges.

Suppose rejection on these graphs depends only on $(k,J)$, with rejected pairs forming $B$. Define

$$
Z_B=\sum_{(k,J)\in B}(-1)^{|J|}\prod_{i=1}^r(-1)^{k_i}\binom{m_i}{k_i}.
$$

**Theorem.** Every deterministic tree deciding the property has at least $|Z_B|$ distinct inputs of each sign requiring all edge queries. In particular, if $Z_B\ne0$, its optimal worst-case price with arbitrary nonnegative edge costs is the sum of all costs.

If exactly one size $p$ occurs more than once, retain the biclique hypothesis including $K_{p,p}$. The same theorem holds with $|Z_B|$ replaced by $\min_{a\in\mathbb Z}|Z_B-ap|$.

The formula contracts the rejection table against one signed binomial vector per block and one copy of $(1,-1)$ per optional star. Unlike independent acceptance tests, it allows a joint constraint on the counts. The count hypothesis can be checked on the maximal elements of the proposed downset and the minimal elements of its complement, testing every choice of differences at these boundary points. Indeed differences can always be added or removed to reach the corresponding counts.

## Proof of the lower bound

We give the trace argument from [Three or four prime cycles](../FourEngineReturns/Evasion.md) in full. For background on the fixed point method see [Miller](https://arxiv.org/abs/1306.0110).

Let $\mathcal K$ be the downward closed family of rejected edge sets. Let $\sigma$ rotate each block by one and fix $w$ when present. Define

$$
Z=\sum_{F\in\mathcal K,\ \sigma F=F}(-1)^{o(F)},
$$

where $o(F)$ is the number of edge orbits included. Use the augmented simplicial chain complex over the rationals, graded by face cardinality, with the empty face in degree zero. Each face has an orientation obtained by ordering its edges. The boundary deletes one edge at a time with alternating signs. On a fixed face the orientation sign of $\sigma$ is $(-1)^{|F|-o(F)}$, while moved faces contribute nothing to the trace. Thus $Z$ is the alternating chain trace. In each degree, additivity of traces on cycles and their quotient, then on boundaries inside cycles, cancels successive boundary traces. This gives the alternating homology trace. All eigenvalues there have modulus one since $\sigma$ has finite order. Hence $|Z|$ is at most the total dimension of homology.

Prune repeated questions and redundant subtrees, which cannot increase the required queries on any input. At each node use the negative family on the remaining edge bits with the previous replies fixed. The subcomplex omitting the next edge is the zero branch complex. The quotient is the one branch complex shifted up one degree, seen by ordering the queried edge first and deleting it. The long exact homology sequence bounds the total dimension by the sum of those for the two children. Constant leaves with unused bits give a void family or a simplex, both acyclic for these chains. With no bits left only a negative leaf contributes one. Thus at least $|Z|$ negative inputs require every query. Each has a distinct positive sibling, since otherwise the last query was redundant. Equivalently, the two worlds differing on that final edge collide until the last split. A fixed scan attains the claimed upper price.

For distinct sizes the interblock edge orbits are complete bicliques by coprimality, hence forbidden in rejected graphs. Every other orbit is precisely one difference class or one star to a block. The signed count is therefore $Z_B$.

For a repeated size $p$, independently rotate all blocks of that size. This group of order a power of $p$ commutes with $\sigma$, preserving rejection and the signs in $Z$. Nonfixed summands group into orbits of size divisible by $p$. For a fixed graph, any edge between two size-$p$ blocks forces their entire biclique by independent rotations. This is excluded. All remaining allowed difference classes and stars are fixed under the rotations. Consequently $Z\equiv Z_B\pmod p$, proving the second claim.

## Three families

**Local degree cutoffs.** Without $w$, take $0\le d_i<m_i$. Suppose every simultaneous choice of exactly $d_i$ differences in each block is rejected, while every single block with $d_i+1$ differences is accepted. Keep the biclique tests. The rejected region is the box $k_i\le d_i$. Pascal's identity gives

$$
|Z_B|=\prod_i\binom{m_i-1}{d_i}.
$$

For example, on $n=rp$ vertices with $p$ an odd prime and $r\ge1$, the property $\Delta(G)\ge s$ is evasive for every $1\le s\le p-1$. Use $d_i=\lfloor(s-1)/2\rfloor$ since internal degrees are $2k_i$. The biclique test holds and no binomial factor is divisible by $p$. For distinct sizes 11 and 13 and threshold 5 the exact product gives at least $6\cdot10=60$ full inputs of each sign even though all cycles are rejected. More generally use sizes $p,q$ with $p<q<2p$ and $s=2\lfloor(m_p-1)/2\rfloor+1$, where $m_p=(p-1)/2$. The first factor alone is at least $2^{m_p-1}/m_p$ by the central binomial bound, exponential in $p+q$. Such pairs exist for arbitrarily large primes $p$ by Bertrand's postulate.

**A joint cutoff.** Without $w$ let $M=\sum_i m_i$. If rejection in the test family means $\sum_i k_i\le d<M$ for $d\ge0$, then

$$
|Z_B|=\binom{M-1}{d}.
$$

Indeed the signed generating polynomial is $\prod_i(1-x)^{m_i}=(1-x)^M$. Sum coefficients through degree $d$ by dividing by $1-x$. For a concrete coupled example take sizes 11 and 13 and accept graphs with at least 66 edges. Five differences contribute at most 65 edges and six at least 66. The biclique contributes 143. The bound gives 252 inputs of each sign.

**Stars with a shared center.** With $w$ present, suppose each individual difference cycle is accepted, along with the bicliques. Let $d$ be the largest number of leaves of a rejected star, counting the empty graph as zero. Then

$$
Z_B=[x^d]\frac{\prod_i(1-x^{p_i})}{1-x}.
$$

Indeed only star unions survive, with total leaves $\sum_{i\in J}p_i$. For three distinct sizes $p<q<r$ and $r\le d<p+r$, every individual star is rejected. At most the pair $p,q$ is rejected among pairs, and no triple is rejected. Thus $Z_B$ is $-2$ or $-1$. For example, sizes 5, 7, 11 and a singleton work for the property of containing a cycle or a star with 13 leaves. The triple of individual star acceptance tests in the earlier criterion fails here.