# When an excess of partial maps proves exclusion

This section sharpens the stopping rule of [Theorem 2](Verifier.md). For this purpose use exact counts of orbits at fixed ordered prefixes. Elapsed time is never a certificate.

## 1. A necessary equality at every prefix

Fix an ordered list $s=(v_1,\ldots,v_t)$ of distinct vertices of $A$. Suppose a deterministic polynomial test for a proposed image list $w$ in $B$ has the following properties.

* Every actual isomorphism passes, and passing implies that all prefixes pass.
* Relabeling either graph with its marked list has no effect.
* At full length test the actual isomorphism.

Equality of invariants of pointed graphs at every prefix works. Another choice is feasibility of a global intertwiner as in Theorem 2 prescribing the indicated unit columns on diagonal tuples. One can require a **nonnegative doubly stochastic** intertwiner as well. This is a rational linear feasibility test. Include the analogous checks for all shorter prefixes if needed. See [Arvind, Köbler, Rattan and Verbitsky](https://arxiv.org/abs/1502.01255) for the background on fractional automorphisms.

Let $b(A,B,s)$ be the number of $\operatorname{Aut} B$-orbits of passing image lists. If $A\cong B$ then for every fixed $s$
$$
                       b(A,B,s)=b(A,A,s).
$$
Indeed any isomorphism carries the passing lists bijectively to the other set and conjugates the two target groups. This does not require knowing that isomorphism. Counts can be made by the stabilizer branching rule of Theorem 2 as long as the quotient trees stay small.

Thus once the self-count $b$ is certified, finding even $b+1$ distinct passing target orbits proves nonisomorphism. An exhausted smaller list also proves it. The target groups must be known exactly for this comparison. For the phase test they are the **same** kernel on the same labeled vertex set. If both intertwiners and their transposes are feasible in the doubly stochastic test, the composition of two intertwiners through the other graph carries one passing image list to the other. This uses that a prescribed unit column of a doubly stochastic matrix also prescribes the corresponding row. It does not imply that the composition is a permutation.

For local blocks the same equality holds with the images of the groups on the corresponding cell. In the doubly stochastic version keep precisely the local permutations admitting a global doubly stochastic lift. The triple product with the middle lift transposed preserves nonnegativity and both sums, so the coset argument of Theorem 2 remains valid. The final membership test at a block must include feasibility of the lift with **all** its columns prescribed.

## 2. One ordered sequence of self-comparisons suffices

**Theorem 6.** Fix an order $1,\ldots,n$ and a test as above. Write $s_t=(1,\ldots,t)$ and let
$$
           W(A)=\max_{0\le t\le n} b(A,A,s_t).
$$
There is a deterministic algorithm finding the entire automorphism group in time polynomial in $n$ and $W(A)$. For two graphs GI can be decided in time polynomial in their orders and $W(A)+W(B)$. The orders on the two inputs need not correspond. No maximum over arbitrary individualizations in the definition of $W$ is needed.

**Proof.** Let $G=\operatorname{Aut} A$ and $G_i=G_{1,\ldots,i}$. Start with $G_n=1$. Given $G_i$, search for self-maps fixing $1,\ldots,i-1$. Start the list at this fixed prefix. Extend in the original vertex order, keeping one representative per $G_i$-orbit via successive point stabilizers. At depth $t\ge i-1$ every surviving list starts with the same fixed entries. Two such lists equivalent under $G$ are equivalent under $G_{i-1}$, since the witnessing permutation must fix all those entries. Hence there are at most $W(A)$ orbits under $G_{i-1}$ in this restricted search. Each splits into at most
$$
                      [G_{i-1}:G_i]\le n
$$
orbits under the known group. Each visited representative has at most $n$ children. At full length the passing lists represent all cosets $G_i g$ in $G_{i-1}$. Together with $G_i$ they generate $G_{i-1}$. The unknown index appears only in the time analysis. Induct to obtain $G$.

Compute both groups this way and enumerate the self-counts for $A$ with its exact group. Extend lists into $B$ using its exact group and stop with a negative answer immediately on any established count discrepancy. Otherwise the cross tree has width at most $W(A)$ and a full surviving list decides the question. This proves the bound. In particular a fixed polynomial bound on this ordered width suffices for deterministic prime exclusion, including when the prime and phase information are absent and the order is to be computed first.

## 3. A limitation of linear evaluation and a repair on subset actions

The width bound needs proof on any proposed domain. Here is an explicit obstruction to proving it from linear feasibility alone. It also explains the importance of keeping the underlying point action available. For related work on symmetric groups on subsets see [Gill and Lodá](https://arxiv.org/abs/2101.08644).

Fix any $b\ge2$, put $h=b+1$ and $\ell=2^{h-2}+1$. Take the colored incidence graph of $m$ points and all their $\ell$-subsets with the two sides distinguished. The group is exactly $S_m$ in the two simultaneous actions. Use $\Theta(m)$ disjoint blocks of ground points, each with $2^{h-1}+h$ points, leaving at least one unused point outside. In each block take either all even or all odd binary strings of length $h$ as labels on the first $2^{h-1}$ points. Form $h$ designated subsets. Subset $j$ consists of the string points having bit $j$ equal to one, together with its own private point. All have size $\ell$.

Start the source order with all designated subset vertices using the even pattern in every block. As images take either pattern independently per block. On fewer than $h$ coordinates, the counts of all bit patterns are identical in the two parities, since one omitted bit may be used to impose parity. Private points match as well. Thus every sublist of length at most $b$ is realizable by a genuine automorphism. Yet the intersection of all $h$ subsets in a block has size zero or one according to the parity choice. The image lists give $2^{\Omega(m)}$ distinct orbits.

All these images extend **linearly** even if the intertwining equations use any tuple length and any operators commuting with the full group, provided the image conditions prescribe just the diagonal columns of the listed vertices. To see this, write $R$ for one designated source subset and take a transposition $\tau$ exchanging its private point with the unused point. On the tuple space the difference $\rho(\tau)-I$ kills every other designated diagonal column and sends the column of $R$ to the difference of two diagonal columns indexed by adjacent $\ell$-subsets, meaning subsets differing by one exchange. Left multiplying by $\rho(g)$ for $g\in S_m$ gives every such ordered difference. The exchange graph is connected, so sums produce any desired difference between two subset columns while still killing the other designated columns. Add these corrections to the identity for each source column. The result belongs to the rational span of group actions and hence intertwines every chosen operator. This also shows that greedy linear evaluation in the displayed order cannot skip any of those columns. The width is superpolynomial in the input order for fixed $b$.

This obstruction has two specific repairs. With the incidence adjacency and side colors, a doubly stochastic intertwiner mapping selected subset columns to unit columns maps each corresponding point incidence vector to its required image. Nonnegative averaging of Boolean values forces each positive entry in the point block to join identical membership patterns across the entire list. Row and column sums force equal pattern counts, so a genuine point permutation realizes the list. Alternatively, order the points first. Each point prefix has one orbit, and the incidence relation then forces all subset images. In fact the doubly stochastic test on this incidence graph works for mixed lists as well, since prescribed points match inside their pattern classes and the remaining counts agree.

The example is a limitation of a specified test and ordering. It supplies no lower bound on the best ordering or on unrestricted unambiguous certificates. The missing step is a uniform polynomial bound or some other complete way to exclude a shift when these searches remain large.
