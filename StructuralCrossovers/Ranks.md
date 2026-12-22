# Analytic rank from sparse supports and arithmetic twists

These informal proofs build on the graph coordinates and quadratic twist of [Geometric rank, §§1–3 and 6](../GeometricRankIsNPHard/README.md) and the counting problems of [Analytic rank and partition rank](../AnalyticRankOverFTwoIsSharpPHardAndPartitionRankIsNPHard/README.md). The constructions below use independent private variables in every missing mode. For a multilinear form over $\mathbb F_q$ use the bias $\beta=\mathbb E\chi(T)$ with a nontrivial additive character. Averaging over one mode gives the probability that its coefficient vector vanishes. The analytic rank is $-\log_q\beta$.

## 1. Linear additive hardness in every fixed order

**Theorem.** For every fixed order $k\ge3$ there is $\epsilon_k>0$ such that approximating analytic rank within $\epsilon_k N$, where $N$ is the sum of the mode dimensions, is NP-hard over every fixed finite field. The same reduction works simultaneously for every field size. The tensors are binary with bounded occurrence of each coordinate, with bounds depending only on $k$ and the fixed hardness gap.

**Proof.** Use the cubic vertex-cover gap of Alimonti and Kann as in the proof of Theorem 3 of the geometric rank reference. On $n$ vertices one has a hard distinction $\tau\le t$ versus $\tau>t+\delta n$ for an absolute $\delta>0$. Indeed the multiplicative gap gives this when $t\ge n/2$, and smaller thresholds are trivial by counting edges. Replace each edge by a length-three path, obtaining a properly three-coloured graph $H$ with $s=4n$ vertices. Its cover number is $\tau+3n/2$. Every path costs one internal vertex and costs two when neither endpoint is chosen, so repairing uncovered original edges proves the lower bound and extending a cover proves equality.

Place each vertex in its colour mode and give it $c$ coordinates. For each edge and each of its $c^2$ coordinate pairs, include $r$ monomials consisting of that pair times one fresh coordinate in each of the $k-2$ missing modes. All fresh coordinates are private to a single monomial.

Condition on the vertex variables. An active pair with both coordinates nonzero contributes the factor

$$
\rho_q=1-(1-1/q)^{k-3}
$$

per monomial, by averaging one private coordinate first. An inactive pair contributes one. Choose a constant $r$ with $\rho_q^r\le q^{-c}$ for all $q\ge2$. This works since $\rho_q\le(k-3)/q$ gives $\rho_q\le q^{-1/2}$ for sufficiently large $q$, and the remaining set is finite. For $k=3$ take $r=1$.

If the set of all-zero vertex blocks is $S$, its probability is at most $q^{-c|S|}$. Each edge missed by $S$ has at least one active pair. Writing $u(S)$ for the number missed, repair by adding one endpoint per missed edge to get $|S|+u(S)\ge\tau(H)$. Summing over all $S$ and, for the opposite bound, requiring the blocks of a minimum cover to vanish gives

$$
q^{-c\tau(H)}\le\beta\le 2^s q^{-c\tau(H)}.
$$

Thus the analytic rank is between $c\tau(H)-4n$ and $c\tau(H)$. Fix $c$ with $c\delta>5$. The two intervals are separated by more than $n$. Since $N=cs+(k-2)rc^2|E(H)|$ is a fixed multiple of $n$, this proves the claim. Each old coordinate occurs at most $3cr$ times and each private coordinate once.

## 2. One bias value recovers an independence polynomial despite supplied ranks

**Theorem.** For each fixed $q$ and $k\ge3$, one exact bias query on a binary order-$k$ tensor suffices to recover every coefficient of the independence polynomial of an arbitrary bipartite graph in polynomial time. The instance comes with exact geometric, partition, slice, ordinary and border ranks and a maximum diagonal restriction. In particular the problem is counting-hard even with these data.

**Proof.** Let $G$ have $n\ge1$ vertices. Attach one leaf to each vertex to form a bipartite graph $H$. Replace each vertex of $H$ by $c=3n+3$ twins and each edge by a complete bipartite block, obtaining $J$. Use its two sides in modes one and two, and for each edge include $r$ monomials with the endpoint pair and private coordinates in all other modes as above. Choose $r=O_q(1+nc)$ for fixed $k$ large enough that $\rho_q^r<q^{-2nc}/2$.

Assignments to the $2nc$ endpoint coordinates with independent support contribute one to conditional bias. All others contribute at most $\rho_q^r$. Hence rounding $q^{2nc}\beta$ gives precisely the number of independent assignments, allowing $q-1$ values per occupied vertex. Put $B=q^c$. For each independent set $S$ of original vertices the occupied original blocks have $(B-1)^{|S|}$ choices, the leaves opposite them are zero and all other leaf blocks are free. The rounded integer is

$$
B^n I_G(1-1/B),\qquad I_G(z)=\sum_{S\text{ independent}} z^{|S|}.
$$

The coefficients of $I_G(1-z)$ have absolute value at most $3^n<B/2$ by the binomial expansion. Recover them from this integer by successive balanced remainders modulo $B$ and exact division, then substitute back. All numbers have polynomial bit length.

For the rank data, $J$ has a perfect matching of size $nc$ along the leaf blocks. Keeping one private tuple for each matching edge restricts to the diagonal of size $nc$. Slice rank is at most $nc$ by the first mode. The diagonal has geometric rank $nc$ since each disjoint coordinate product must vanish. Geometric rank cannot increase under restriction here. Indeed truncating the output removes equations and intersecting the remaining homogeneous zero set with a linear subspace through the origin cannot increase relative codimension by the dimension theorem. Partition rank bounds geometric rank above since setting the factor away from the output to zero in each partition term suffices, by the height theorem. This proves equality throughout, and the first mode bounds diagonal size. Flattening the first two modes against all private modes gives rank $|E(J)|$, with disjoint nonempty row supports. Grouping repeated monomials only gives a simple tensor per edge for $k=3$. For $k>3$, flatten instead one private mode against the rest. All $r|E(J)|$ rows have distinct singleton supports by the second private mode. Thus ordinary and border ranks both equal $|E(J)|$ for $k=3$ and $r|E(J)|$ otherwise, by the matching upper bounds from the displayed construction.

For completeness, exact counting of independent sets in arbitrary graphs reduces to the bipartite calculation directly. Keep the old vertices as one independent side and introduce $n+1$ identical neighbours per old edge on the other side, each joined to its two endpoints. Given a chosen subset of old vertices, the number of extensions is $2^{(n+1)u}$ with $u$ the number of missed edges. Reducing the total modulo $2^{n+1}$ counts covers exactly, hence independent sets by complementation. This uses the classical counting completeness of vertex cover (Valiant, 1979).

## 3. The distribution of prime limits encodes every graph cut

**Theorem.** Given a loopless multigraph with $m$ edges, a polynomial-size integer trilinear tensor of geometric rank $3m$ has analytic-rank accumulation points over primes exactly

$$
3m+j,\qquad j\text{ a cut size}.
$$

For each such value the primes on which the rank rounds to that value have relative natural density equal to the fraction of labelled vertex subsets giving that cut size. Thus finding the largest limit is NP-hard, and computing its exact density is #P-hard even when the largest limit is supplied.

**Proof.** Assign distinct odd primes $\ell_v$ to vertices. For edge $uv$ put $d=\ell_u\ell_v$ and work in the rank-two integer algebra with basis $1,w$, $w^2=d$, with conjugation $w\mapsto-w$. Use the bilinear map

$$
((\lambda,\gamma),(u',v'))\longmapsto
(\lambda v',\lambda u'+\gamma\overline{v'}).
$$

This gives a trilinear tensor by pairing with output dual coordinates. Each mode has dimension four. Take the direct sum over edges. The first required primes can be obtained by a polynomial-size sieve.

Outside the finitely many ramified primes, the nonsplit algebra is a field. If $\lambda\ne0$ the kernel is zero, if only $\gamma$ is nonzero it has dimension two, and at the origin it has dimension four. The zero-pair count is $3p^4-2p^2$. In the split algebra conjugation swaps coordinates. When both components of $\lambda$ are nonzero the kernel is zero. When exactly one is nonzero the kernel has dimension two, contributing $2(p-1)p^4$ pairs. When both vanish the matrix rank is the number of nonzero components of $\gamma$, contributing $O(p^4)$ pairs. Thus the two analytic ranks tend to four and three respectively. Over the algebraic closure the same split strata have maximum dimension five, giving geometric rank three. Direct sums multiply biases and add geometric ranks because their zero sets are products.

By quadratic reciprocity, among primes in either fixed odd residue class modulo four, all sign patterns of $(\ell_v/p)$ occur equally often in relative natural density. Indeed each sign chooses half the invertible residues modulo its own prime, independently by the Chinese remainder theorem and the prime number theorem in arithmetic progressions. Exactly the edges across the resulting sign cut are nonsplit. There are finitely many patterns, so the errors tend uniformly to zero for the fixed graph. This proves both distribution assertions and gives the maximum-cut reduction.

Finally add a new anchor to an arbitrary graph and replace every edge by a triangle with the anchor, retaining multiplicities. Every triangle contributes at most two and all attain two when all old vertices oppose the anchor. Equality holds precisely when the vertices opposite the anchor form a cover. The maximum is known and its density is the number of covers divided by $2^n$ for $n$ old vertices. This proves the counting claim.
