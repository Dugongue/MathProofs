# Evasiveness from three or four prime cycles

Consider a nonconstant increasing isomorphism-invariant property of graphs on $n$ labelled vertices. The queries are the $\binom n2$ edge bits. The negative graphs form a downward closed family $\mathcal K$ containing the empty graph. We ask whether every deterministic decision procedure has some input forcing every edge query.

**Theorem.** Write $n$ as a sum of at most four odd primes, allowing repetitions, and optionally one additional singleton. Suppose the property accepts the following graphs with all other vertices isolated.

* A cycle of order $p$ for each prime part $p$.
* A complete bipartite graph $K_{p,q}$ for each two unequal prime parts.
* A cycle of order $2p$ whenever the part $p$ repeats.
* A star $K_{1,p}$ for each prime part if the singleton is present.

Then the property is evasive. No test on a matching between equal parts is needed.

## A lower certificate for every decision tree

Let $\sigma$ be a permutation cycling each part and fixing the optional singleton. Put

$$
Z=\sum_{\substack{F\in\mathcal K\\\sigma F=F}}(-1)^{o(F)}
$$

where $o(F)$ counts edge orbits included in $F$. Every reduced decision tree has at least $|Z|$ full negative inputs and at least as many full positive inputs. A full input requires all bits. A reduced tree neither repeats questions nor asks past determination.

Take augmented oriented simplicial chains over the rationals on the negative family, graded by face cardinality. The empty face has degree zero. In each degree only invariant faces contribute to the trace of $\sigma$. Their orientation sign is $(-1)^{|F|-o(F)}$, giving $Z$ as the alternating chain trace. This equals the alternating homology trace, since traces add on invariant subspaces and the boundary terms cancel between successive degrees. A finite-order operator has eigenvalues of modulus one. Thus $|Z|$ is at most the sum of homology dimensions.

That sum is bounded above by the number of full negative leaves. Indeed at a query the chains omitting the queried edge form the negative chain complex of the zero branch. The quotient is the one branch shifted by one degree, by removing the queried edge from each remaining face. Exactness bounds the sum of dimensions by the sum of the two branch bounds. Induction finishes because a constant branch with unqueried bits has a simplex or a void family, both acyclic in this convention. With all bits queried only a negative leaf contributes one. A final necessary query pairs each full negative input with a distinct full positive sibling.

In the Universal Engine a nonzero $Z$ therefore rules out every price below the sum of **all** edge prices, even for unequal nonnegative prices. Reduction cannot increase price. A fixed scan attains that sum.

## Handling repeated primes

Within a prime part each edge orbit is a spanning cycle. Between distinct prime sizes the orbit is the entire complete bipartite graph by coprimality. Between the singleton and a prime part it is a star. Consequently an invariant negative graph can use only perfect matchings between equal parts. Between two parts of size $p$ these matchings are the $p$ cyclic shifts. Any two distinct shifts together form a cycle of length $2p$, because their nonzero difference generates the cyclic group of prime order. At most one shift per pair can occur.

If no size repeats, $Z=1$. If only one prime size $p$ repeats, independently rotate the parts of that size. These rotations commute with $\sigma$, preserving each summand's sign and negativity. They form a finite group of order a power of $p$. No nonempty invariant negative graph is fixed by all rotations, since rotating just one end changes a selected matching. Every nonempty orbit of such graphs therefore has size divisible by $p$. Hence $Z\equiv1\pmod p$.

The remaining possibility is $p,p,q,q$ with $p\ne q$. Let $a,b$ indicate rejection of a single matching on the first and second pairs respectively, and $c$ rejection of their disjoint union. Isomorphism invariance gives

$$
Z=1-ap-bq+cpq .
$$

If $c=1$ then $a=b=1$ and $Z=(p-1)(q-1)$. Otherwise $Z$ is one or strictly negative. This proves the theorem.

## Consequences without divisibility hypotheses

Write $P_t$ for a path on $t$ vertices. For any fixed $0<\epsilon<1/4$ and all sufficiently large orders the following are sufficient.

* At odd order, accept $P_{\lfloor(1/3-\epsilon)n\rfloor}$.
* At even order, accept $P_{\lfloor(1/4-\epsilon)n\rfloor}$.
* At even order the fraction can be raised to $1/3-\epsilon$ if a star on the same number of vertices is also accepted.

Indeed [Matomäki, Maynard and Shao](https://arxiv.org/abs/1610.02017) give three primes within $N^{3/5}$ of $N/3$ for every sufficiently large odd $N$. Use $N=n$ or $n-1$ for the first and third claims. For the second, apply the same theorem to an odd integer within two of $3n/4$ and keep one resulting prime $p=n/4+O(n^{3/5})$. Apply it again to $n-p$ to obtain three more primes of this same scale. Every required cycle and complete bipartite graph contains the specified path, and the star condition covers the singleton. The property may vary with $n$.

In particular the property of having a component of order at least $t$ is evasive throughout $2\le t\le(1/3-\epsilon)n$ at all sufficiently large orders. This application uses the star as well as the path. The earlier path-deletion method required specified negative forests and positive mergers. Here the only negative test is the empty graph. The price is that the acceptance tests still exclude many increasing properties, so the full evasiveness conjecture remains unresolved by this argument.
