# Parallel queries for the recursive chromatic number

[Beigel and Gasarch, Theorem 26 and the question immediately following it](https://www.cs.umd.edu/~gasarch/papers/findchromnumber1.pdf#page=14) give bounds for computing $h(G)=\min(c,\chi^r(G))$ using rounds of parallel questions to the third jump $0'''$. Here $c\ge1$ is fixed, infinite values are capped, and the input is a promised graph index in their model. Empty and finite graphs are permitted. Recursive graphs have computable vertex and edge tests. Highly recursive graphs also have computable finite neighbor lists. The minimum number of colors for a computable coloring is $\chi^r$.

We give an exact finite test for **any prescribed schedule** of positive widths $p_1,\ldots,p_q$. Local computation is unbounded and computable, with no free oracle. Each batch can depend on the preceding answers. The special case $p_i=p$ gives their model by padding.

## The test

Order the transcripts, tuples of bit blocks of the indicated widths, by the following partial order. At the first block where they differ the set of ones must strictly increase by inclusion. Later blocks are unrestricted. A labeling assigns a single output in $\{0,\ldots,c\}$ to every transcript.

* For recursive graphs require the singleton labels 0 and 1 and, if $c\ge2$, one increasing chain labeled $c,c-1,\ldots,2$.
* For highly recursive graphs require 0 and 1 and for every $2\le k\le c$ one increasing chain with labels
$$
 \min(2k-1,c),\ \min(2k-1,c)-1,\ \ldots,\ k.
$$

One common labeling must meet all requirements. The schedule works if and only if such a labeling exists. Exhaustive finite search thus determines the optimum, with a terminating upper bound from ordinary binary search.

In particular for recursive graphs the exact minimum number of rounds of width $p$ is
$$
 \max\left\{\left\lceil\frac{\log_2(c+1)}p\right\rceil,
 \left\lceil\log_{p+1}(\max(1,c-1))\right\rceil\right\}.
$$
Indeed the number of transcripts is $2^{\sum p_i}$ and the longest chain has size $\prod_i(p_i+1)$ by nesting longest chains block by block. Two unused transcripts suffice for 0 and 1. The proof below explains why counts for different graphs must fit **one** labeling even though a machine can inspect the index itself.

## Sufficiency

The predicate $\chi^r(G)\le j$ is uniformly $\Sigma^0_3$ by existentially guessing a program and requiring totality and validity on the vertices. Ordinary $k=\min(c,\chi(G))$ is computable with $0''$ on the promise, by finite obstructions to ordinary colorability and the empty-graph test. Highly recursive graphs with finite positive $\chi$ obey $\chi^r\le2\chi-1$ by the bound recalled on [page 9 of the paper](https://www.cs.umd.edu/~gasarch/papers/findchromnumber1.pdf#page=6). Thus $k$ selects one of the indicated chains, taking the long chain for all ordinary $k\ge2$. At $k=c$ we may use the position labeled $c$. The singleton case $c=1$ is immediate.

For each possible true answer on the selected chain choose its indicated transcript. At a fixed prefix the next bits are nondecreasing as the answer descends through the positions sharing that prefix. Each bit is therefore implementable by a threshold $h\le j$ or a constant on the relevant positions. An impossible prefix may use arbitrary bits. The choice of chain and threshold is computed **inside** each query: an oracle program with access to $0''$ computes $k$ and then semidecides the threshold using $0''$. Asking about its halting is a single $0'''$ query. This uses no preliminary oracle calls by the outer procedure. Induction gives the desired leaf and its fixed label.

## Necessity via a common index

Use the uniform graph gadgets of [Lemma 6](https://www.cs.umd.edu/~gasarch/papers/findchromnumber1.pdf#page=6) and [Lemma 10](https://www.cs.umd.edu/~gasarch/papers/findchromnumber1.pdf#page=9) of Beigel and Gasarch. For any $\Sigma^0_3$ bit, via many-one completeness of the cofinite-index set, the first produces a highly recursive graph of ordinary chromatic number $k$ with recursive chromatic number $k$ if true and $j$ otherwise, for $2\le k<j\le2k-1$. The second provides the same switch for ordinary recursive graphs with $k=2$ and arbitrary $j>2$. The constructions are uniform in the stated parameters (or fix the finitely many reductions for the cap).

Suppose a machine solves the problem. Pad to the full schedule with dummy queries after early stopping. For a fixed index $e$ run it on every possible answer transcript as a purely computable simulation, ignoring oracle correctness. Record every transcript on which it halts with a legal output. This is a partially filled finite labeling, filled monotonically by dovetailing. Observing any specified descending chain is a computably enumerable event.

By the recursion theorem build one graph knowing its own input index $e$. Its phases first require label 0, then label 1, then the prescribed chains in increasing order of lower endpoint $k$. A phase exits as soon as its chain has been observed in the simulation just described. The first phase contributes no vertices and the second a single vertex. A phase with interval $[k,u]$ contributes a clique of size $k$ and one switch graph for each $j=k+1,\ldots,u$. The bit turning that graph down to $k$ is true if the phase exits or if the following auxiliary process passes $j$.

Use a separate $0''$-computable enumeration of $0'''$ for the phase. At successive stages simulate the proposed machine on $e$ for the stage bound with that finite approximation as oracle. Start with desired output $u$. Whenever the current simulation halts with the desired value, record its answer transcript, pass that level and seek the next lower value. Stop after witnessing $k$. Passing a level is c.e. in $0''$, hence a legitimate $\Sigma^0_3$ switch bit. The graph itself never runs this oracle process. Its program constructs the ordinary computable graph indices from the descriptions of the bits.

For explicit effectiveness, place components on disjoint tagged copies with the phase entry stage in the tag. To recognize a tag simulate the computable phase procedure only through that stated stage, using a unique entry event for each phase. Use the component's own decision and, when required, neighbor routines within a valid tag. The switch-index transformations are total and always produce promised graphs, independently of which bits hold. This yields a valid graph even if a phase waits forever. The recursion theorem is applied to the descriptions of these programs, with bounded simulations for entry events. There are only finitely many phases and components. The recursive chromatic number of their union is their maximum, since finitely many colorers can be combined by tags.

If either initial phase stuck, the correct run would exhibit the missing label. Suppose a later phase sticks. Earlier switches have collapsed to their lower values. If the auxiliary process sticks seeking $j$, every higher level has collapsed and the current union has capped recursive chromatic number $j$ (at the bottom use the clique). The true computation on the promised index halts with $j$. Its finite oracle path eventually stabilizes in the approximations, so the process passes that level, a contradiction.

The recorded transcripts for successive distinct values are strictly increasing in the stated order. Their common prefix determines identical queries at the first different block. The finite oracle sets only increase, so that block changes by strict inclusion. The transcripts give the required chain in the computable simulation, forcing phase exit. Thus every phase exits. All the chains coexist on the same index and the same partial labeling, which can be completed arbitrarily. This proves necessity.

## Exact one-round bound for highly recursive graphs

One batch of $p$ questions works exactly for
$$
 c\le\min(2^p-1,2p).
$$
Cardinality gives the first bound. More generally let $L=\prod_i(p_i+1)\ge3$. A cap at least $2L-1$ would force a chain of length $L$ from $2L-1$ to $L$, using the poset's unique bottom and top. The required chain from $2L-3$ to $L-1$ can use neither endpoint: the first label is absent from that interval and the top cannot carry its final value. Its length $L-1$ exceeds the height of the interior. Thus $c\le2L-2$.

For $p\ge4$ take $p$ Boolean chains with disjoint interiors given by the cyclic intervals of lengths $1,\ldots,p-1$ starting at each of the $p$ coordinates, plus the common endpoints. At cap $2p$ assign distinct chains to $k=2,\ldots,p+1$. For $k=p+1$ use the bottom and interior, for $k=p$ use the interior and top, and for smaller $k$ use only interior positions. Larger $k$ require prefixes of the chain for $p+1$. There are at least two unused positions since at most $p(p-1)+2$ have been used. For $p=3$ label one full chain $6,5,4,3$, another disjoint interior $3,2$, leaving two positions for 0 and 1. At $p=2$ use a two-position chain $3,2$ and the two unused positions. At $p=1$ assign 0 and 1. Decreasing the cap simply truncates outputs and removes repetitions.

The result concerns the precise oracle and graph conventions of Theorem 26. No claim of bibliographic priority is needed for the argument.
