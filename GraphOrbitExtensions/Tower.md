# String transport beyond nilpotent kernels

Write $\widehat\Gamma_t$ for finite groups all of whose composition factors embed in $S_t$, including the cyclic factors. Take $t\ge5$. We consider an explicit permutation group $U$ with additional explicit actions allowed, a source and target string on the same action, and a coset of allowable maps. Pulling the target back through a representative reduces the question to transport in $U$. A complete answer gives emptiness or one solution and generators of the full source stabilizer, with kernels on the original domain retained. Write
$$
                  F(t,L)=2^{O(\log^2(t+2))} L^{O(1)}
$$
for explicit input length $L$. We use the preprint string transporter of [Ye, Chu and Zhang, Section 3](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf), ultimately using [Ye, Corollary 24.12](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf), in $\widehat\Gamma_t$.

**Theorem 1.** Suppose $K\trianglelefteq U$ is solvable and $U/K\in\widehat\Gamma_t$. List all primes greater than $t$ dividing $|K|$ in an order $p_1,\dots,p_s$ such that $K$ has normal Hall subgroups $K_j$ for the first $j$ primes, with $K_0=1$. Complete string transport takes time $F(t,L)$. This includes every supersolvable $K$. There is no bound on the number or size of its prime factors.

In the supersolvable case use descending prime order. Indeed a largest prime $p$ has normal Sylow subgroup. Induct on order using a normal subgroup of prime order $q$. If $q=p$, take the preimage of the normal Sylow subgroup in the quotient. If $q<p$, that preimage has a unique Sylow $p$-subgroup since its number divides $q$ and is $1$ modulo $p$. Continue in the quotient. In the general case the normal Hall subgroups in the hypothesis are characteristic by uniqueness. They can be found successively by Sylow computations in permutation quotients. If the order is not supplied, choose any eligible normal next Sylow subgroup, which is characteristic and can be moved to the beginning of a valid tower by multiplying it into all earlier terms and removing the repeated term. Only primes greater than $t$ are stripped. See [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for polynomial-time permutation group operations.

## 1. A common bound across all primes

Fix a transitive $U$-orbit $\Lambda$ in the string domain. There exist integers $m_p$ such that every orbit of every $p$-subgroup of $K$ on this domain has size at most $m_p$ and
$$
                          \prod_p m_p\le |\Lambda|^c
$$
for an absolute constant $c$.

Choose one $K$-orbit $\Delta$ there and a chain of $K$-invariant equivalences on $\Delta$ from universal to equality without intermediate steps. Each parent stabilizer acts primitively on its children, since otherwise an intermediate partition could be transported to all parents by transitivity. At level $i$ denote the number of children by $b_i$ and the induced primitive group by $J_i$. The parent actions are conjugate at one level, and $\prod_i b_i=|\Delta|$. Since the groups are solvable, the [Babai–Cameron–Pálfy bound](https://doi.org/10.1016/0021-8693(82)90323-4) gives $|J_i|\le b_i^c$.

For any $p$-subgroup $P\le K$, its orbit size at a point of $\Delta$ is the product of the indices of successive stabilizers in $P$ along that point's branch. Each such index divides $|J_i|_p$, the $p$-part of $|J_i|$. By normality all $K$-orbits on $\Lambda$ are carried to one another by $U$, so the *same list* of orders works on every one of them. Thus take $m_p=\prod_i|J_i|_p$. Multiplication gives the assertion. Only the bound is used, so the choices of chains play no role in transport.

## 2. Removing successive primes

Process one original $U$-orbit $\Lambda$ at a time, preserving the full solution coset for earlier orbits. At a node after $j$ removals the current subgroup $B\le U$ has order prime to $p_1,\ldots,p_j$. For $p=p_{j+1}$, the subgroup
$$
                          R=B\cap K_{j+1}
$$
is a normal Sylow $p$-subgroup of $B$. Indeed it injects into $K_{j+1}/K_j$ and $U/K_{j+1}$ has order prime to $p$. It may be computed by any Sylow algorithm in $B$. If it is trivial skip to the next prime. At the end $B$ embeds in $U/K_s\in\widehat\Gamma_t$.

Use the [one-prime reduction and the simultaneous color encoding](../GraphOrbitLifting/Coprime.md) at the current prime. We recall the exact recursion cost since it is essential for this extension. Encode colors by distinct unit vectors, using the same palette on both strings. On the resulting sum of copies of the permutation module over $\mathbb F_p$ use the filtration by successive differences under $R$. This filtration splits over the copies and their individual $R$-orbits. On any nonzero term it drops strictly, since the dual has a nonzero invariant vector by orbit counting modulo $p$. The number of nonzero levels is at most the largest $R$-orbit size, hence at most $m_p$.

At each level the surviving subgroup acts affinely on the fiber over the current source, and its intersection with $R$ acts by translations. Quotient by these translations. A complement to the intersection has order prime to $p$. It has a fixed affine origin and an equivariant linear section into the original module, both obtained by linear equations. The complement is found by the elementary abelian splitting procedure of the cited reduction. Make **one** recursive complete string call on this complement for the two section images, grouping all vector coordinates at each point into a single color. Lift its representative and generators with the translation corrections, adding the translation kernel. This recovers the full transporter at that level. The complementary subgroup is a subgroup of $B$ avoiding $p$, which proves the induction hypothesis at its child. The reduction uses only coprimality at this step, without requiring the child to be in $\widehat\Gamma_t$ yet.

Keep $\Lambda$ unchanged throughout this recursion, even when the new subgroup is intransitive. Recode the colors jointly at each call, so there are at most $2|\Lambda|$ names. Use strong generators on the original faithful domain. The size per call stays polynomial in the original input length. Every depth has at most $\prod_p m_p\le|\Lambda|^c$ nodes. The depth, the number of original orbits and the nonrecursive cost at each node are polynomial. Only the leaves require the cited preprint bound. This proves Theorem 1. $\square$
