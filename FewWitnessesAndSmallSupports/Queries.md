# Smart Unique-SAT queries from small-support graph automorphisms

Write $K=\operatorname{Aut}(X)$ for the color-preserving automorphism group of a finite simple vertex-colored graph on $n\ge1$ ordered vertices. A smart query asks whether a Boolean formula has a satisfying assignment, with the guarantee of at most one on the actual path. Every bound below concerns a deterministic polynomial-time machine making adaptive decision queries. The machine sees no satisfying assignments. Structural promises are on the source $X$ alone. A hidden partition or orbit list is never given to the machine. All logarithms are base two.

## The small-support subgroup

Put $k=\max\{j\ge1:j^j\le n+2\}=\Theta(\log(n+2)/\log\log(n+4))$ and
$$
N_0=\langle g\in K:|\operatorname{supp}(g)|\le k\rangle .
$$
This is normal in $K$ by invariance of support size under conjugation.

**Lemma 1.** Generators for $N_0$ can be found deterministically in polynomial time.

**Proof.** We use the algorithm of [Arvind, Köbler, Kuhnert and Torán, Lemma 3.7, Theorem 3.9 and Corollary 6.1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol066-stacs2017/LIPIcs.STACS.2017.7/LIPIcs.STACS.2017.7.pdf#page=6) extending [Schweitzer](https://doi.org/10.1007/978-3-642-23719-5_32). The following accounting matters because the displayed general time bound in that theorem is looser. For ordinary graphs, Algorithm 2 has at most $(2k)^2$ children per node and depth at most $k$. By the proof of Lemma 3.7 each node's candidate-set test takes $O(2^{k+1}\operatorname{poly}(n))$ time. Even retaining all returned permutations and processing them at every ancestor takes $k^{O(k)}\operatorname{poly}(n)$ time, since each output traces back to a leaf. Algorithm 3 uses at most $n^2$ such searches. Hence the total time is polynomial for this $k$.

On the underlying uncolored graph the list contains all complexity-minimal automorphisms of support at most $k$. Complexity here is minimum transposition length. Keep only color-preserving entries of support at most $k$. To justify filtering, decompose a color-preserving automorphism $g$ of support at most $k$ into complexity-minimal nonidentity automorphisms with lengths summing to that of $g$, recursively splitting whenever possible. In a shortest transposition word for $g$ every transposition merges two cycles of the running product, since the length equals $n$ minus the number of final cycles, counting fixed points. Thus each transposition operates within one final cycle. Apply this to the concatenation of shortest words for the factors. Every factor preserves colors and is supported within the support of $g$. This proves generation. $\square$

Let $h=\max\{8,\lceil\log(n+1)\rceil\}$. Combine $N_0$ with the [single-exponential support construction](SmallSupports.md) at parameter $3h$ and cycle bound three. Call the subgroup they generate $N$. It is obtained deterministically in polynomial time, contains $N_0$, and contains every element of order two or three moving at most $3h$ points. Normality of $N$ is unnecessary.

## Two reductions

Let $\lambda_0=0$ and $\lambda_j=\lfloor(3j-1)/2\rfloor-b(j)$ for $j\ge1$, with $b(j)$ the binary digit sum. Use the polynomial-time finite-group score $\rho$ of [the subgroup score theorem](../GraphAndTensorIsomorphismRecovery/Recovery.md), based on [Cameron, Solomon and Turull](https://doi.org/10.1016/0021-8693(89)90256-1) and [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). It is additive across normal subgroups, strictly increasing on proper inclusions, and satisfies $\rho(H)\le\min\{\lambda_j,\log |H|\}$ for $H\le S_j$. Consequently the score of a subgroup of a direct product is at most the sum of the factor scores by successive projections.

**Lemma 2.** Set $d_X=\rho(K)-\rho(N)$. For any polynomial-time available polynomial upper bound $D\ge d_X$ on the promised sources, each of isomorphism and nonisomorphism from $X$ takes at most $D+1$ smart calls with at most one affirmative answer. Exact order takes $D+O(\sqrt{n/\log(n+2)})$ calls. Independently, isomorphism admits a polynomial-time verifier with exactly $[K:N]$ accepting paths on each positive instance and zero on negatives. In particular a polynomial index promise gives promise-FewP.

**Proof.** As in [the smart query theorem, Theorems 1 and 4](../IsomorphismOracleCertificates/Smart.md), guess a canonical table for $N\le H\le K$. For each point in turn and each attainable image, the table stores the lexicographically least element fixing earlier points and realizing that image, with blanks elsewhere. Entries generate the group by undoing one image at a time. Recompute the table from its entries and check inclusion in $K$ on generators and containment of $N$ by membership tests. For a target $Y$ require also a transporter $g:X\to Y$ least in $gH$. Minimization greedily fixes the next smallest attainable image and continues with a point stabilizer. These are polynomial-time [permutation group operations](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

Ask for such a record of score $\rho(H)-\rho(N)$ in descending order from $D$ to zero, stopping at the first affirmative answer. At the top occupied score the group is necessarily $K$ and all transporters lie in one right-multiplication class $gK$. This record is unique. Every query above it or on a negative input is empty. Use unique encodings and gate equivalences to turn deterministic tests of guesses into parsimonious Boolean formulas. Complement the decision for nonisomorphism. To obtain the order first use self-comparison, inferring zero if all positive score queries fail, then ask for bits of the short order description of the unique table at the known top score by the linked Theorem 1. For the separate ambiguity bound dispense with the table and test only transporters least in $gN$. Each class contributes precisely one. $\square$

## Large blocks with hidden actions

Suppose a $K$-invariant exceptional set of $r$ points has complement partitioned into $b$ blocks permuted by $K$, possibly of different sizes. For a block $B$ write $m_B=|B|$ and $P_B=K_{\{B\}}^B$ for its setwise stabilizer's action on $B$. Call a block large alternating if $m_B\ge7$ and $P_B\ge A_{m_B}$. All other blocks belong to $\mathcal R$.

**Theorem 3.** For every such partition,
$$
d_X\ \le\ \lambda_r+\lambda_b+b+
  \sum_{B\in\mathcal R}\rho(P_B)+2n/h .
\tag{1}
$$
In particular if every block has size at least $T\ge7$ and every $P_B$ is primitive then decisions and exact order take
$$
O\bigl(1+r+n/\sqrt T+n/h\bigr)
\tag{2}
$$
smart calls for available bounds on $r,T$. This is sublinear for $r=o(n)$ and $T\to\infty$. For $T\ge h^2$ the bound is $O(1+r+n/h)$. This includes actions with arbitrarily many vertex orbits and requires no arithmetic restriction on block size.

**Proof.** Fix the exceptional points and all blocks setwise, then fix all points of blocks in $\mathcal R$, then require even action on each remaining block. The resulting $L$ is normal in $K$ because the types of blocks are invariant and conjugation transports the sign tests. The successive quotient costs are at most $\lambda_r+\lambda_b$, $\sum_{B\in\mathcal R}\rho(P_B)$ and $b$, respectively. On each remaining block $L^B\triangleleft P_B$ lies in $A_{m_B}$ and thus equals either $1$ or $A_{m_B}$.

Discard trivial projections. The group $L$ is a product of independent diagonal alternating groups on disjoint clusters of blocks. Indeed, adjoin one surjective simple coordinate at a time. The kernel on the preceding coordinates is normal in the new simple coordinate, hence full or trivial. In the first case one adds an independent factor. In the second case the new coordinate is a surjective homomorphic image of the previous product, and precisely one factor maps onto it, since the factor images commute and are normal. The isomorphic alternating groups have the same degree $m$. By the classical automorphism theorem for $A_m$, $m\ge7$, one can relabel the points of each block to make the diagonal action identical.

On a cluster of $s$ blocks of size $m$, **every** synchronized permutation in $S_m$, fixing everything outside, is in $K$. For any ordered pair of vertices the images agree with those under some element of the corresponding diagonal $A_m$. At most two symbols in the cluster need prescribed images, leaving two others for parity correction. It follows that all colors and all adjacencies are preserved. In particular synchronized transpositions move just $2s$ vertices, so if $s\le h$ the entire diagonal alternating factor lies in $N$. This step uses the binary graph relations.

For the remaining clusters, $\sum sm\le n$ and $s>h$, so their combined score is at most $\sum 3m/2\le2n/h$. The product of the already included factors is a subgroup of $N$. Subtracting its score proves (1).

For (2) use [Maróti, Theorem 1.1](https://www.renyi.hu/~maroti/primitive.pdf#page=2). A primitive $P\le S_m$ with $m\ge7$ and $P\not\ge A_m$ has $\rho(P)\le100\sqrt m$. Indeed the small-order case costs at most $(1+\log m)\log m$, bounded by $100\sqrt m$, and the Mathieu exceptions have $m\le24$. In the remaining case $P$ embeds abstractly in $S_a\wr S_j$ with degree $m=\binom at^j$ in the given action, $1\le t\le a/2$. Its score is at most $j\lambda_a+\lambda_j$. For $j=1$ the case $t=1$ is excluded, so $\binom at\ge a(a-1)/2$. For $j\ge2$, $ja/\sqrt m\le j a^{1-j/2}\le3$ for $a\ge2$. This proves the stated estimate. Sum $\sqrt{m_B}\le m_B/\sqrt T$ over the blocks and use $b\le n/T$ and Lemma 2. $\square$

The constants permit explicit query schedules. For example one may round up $2r+3n/T+100n/\sqrt T+2n/h$ for decisions in the primitive case and use that value as $D$. Replacing $\sqrt T$ by its integer floor also suffices.

## Charging all the simple direct factors of product actions

The following refinement also handles primitive actions on tuples of subsets, where a 3-cycle on the underlying letters can move many vertices.

**Theorem 4.** Under the primitive block hypotheses of Theorem 3, decisions and exact order take
$$
O\left(1+r+\frac{n\log^2 T}{T}+\frac{n\log h}{h}\right)
\tag{3}
$$
smart calls. Thus at $T=h$ the bound is $O(1+r+n(\log\log n)^2/\log n)$ asymptotically.

**Proof.** For a primitive group $P$ of degree $m$ we use the following alternatives from Maróti's theorem.

* The group has $\log |P|=O(\log^2(m+1))$.
* There are $a\ge7$, $1\le t\le a/2$ and $j\ge1$ with $m=\binom at^j$, and $A_a^j\le P\le S_a\wr S_j$ in the action on tuples of subsets. This includes the natural alternating and symmetric actions. The cases with $a<7$ can be absorbed in the first alternative since $j\le\log m$ and $\log((a!)^j j!)=O(j\log(j+1))$.

In the second alternative $A_a^j$ is the unique minimal normal subgroup of $P$. Indeed the induced action on the $j$ factors is transitive, since otherwise equality on a nonempty proper union of coordinates gives a nontrivial block system. A normal subgroup inside $A_a^j$ is a product of simple direct factors, so a $P$-normal one is full or trivial. Every normal subgroup disjoint from $A_a^j$ centralizes it, and its centralizer in the wreath product is trivial. We use
$$
jt\le\log m,\qquad
\rho(P/A_a^j)\le j+\lambda_j
$$
by $\binom at\ge (a/t)^t$ and the sign and coordinate actions.

Fix the exceptional vertices pointwise and the blocks setwise, at cost at most $\lambda_r+\lambda_b$. For blocks of size $m>h^2$ other than natural alternating or symmetric actions, kill the entire action at cost $O(\sqrt m)=O(m/h)$ per block by the primitive estimate above. On smaller blocks in the first alternative kill their entire action. On the other blocks restrict to $A_a^j$, with $j=t=1$ in the large natural case. The total score cost so far is
$$
O\left(r+\frac nT+\frac nh+
 \sum_{B}\log^2(m_B+1)\right)
 = O\left(r+\frac{n\log^2 T}T+\frac nh\right).
$$
Here $\log^2(m+1)/m=O(\log^2 T/T)$ uniformly for $m\ge T\ge7$.

The resulting normal subgroup $L$ projects trivially or onto the whole indicated minimal normal subgroup on each retained block. As in Theorem 3 it is a product of diagonal simple groups, this time linking individual coordinates across blocks. No diagonal factor can occur twice in the same block because the projection there is full. In a diagonal factor $A_a$ consider one abstract 3-cycle. It acts by a 3-cycle on the underlying letters at every linked coordinate by $\operatorname{Aut}(A_a)=S_a$. In a block of size $m$ where it occurs it moves at most $3tm/a$ points. In fact a moved subset must meet the three letters and the fraction of subsets containing any given letter is $t/a$.

Thus this diagonal factor lies in $N$ if $\sum tm\le ah$, summing over its occurrences, since every generating 3-cycle then moves at most $3h$ points. Otherwise its score is at most $3a/2\le(3/(2h))\sum tm$. Summing over uncaptured factors costs at most
$$
\frac{3}{2h}\sum_{\text{retained blocks}}jtm
\ \le\ \frac{3n}{2h}\max\{1,2\log h\},
$$
using $jt=1$ on blocks larger than $h^2$. The factors proved to lie in $N$ generate their product there, so subtracting their scores is valid. Lemma 2 proves (3). $\square$

## Arbitrarily many primitive vertex orbits

**Theorem 5.** Suppose every vertex orbit of $K$ has primitive induced action or is a singleton. Then decisions and exact order take
$$
O\left(1+\frac{n\log^3 h}{h}\right)
 = O\left(\frac{n(\log\log n)^3}{\log n}\right)
$$
smart calls asymptotically. There is no lower bound on orbit sizes and no orbit information is supplied. In particular the theorem applies when every nonsingleton orbit has prime cardinality.

**Proof.** Form an auxiliary graph on the actual vertex orbits of $K$, joining two when their bipartite adjacency is neither empty nor complete. This is only an analysis device. For adjacent orbits $O,O'$, distinct points of $O$ have different neighborhoods in $O'$. Equality is an invariant equivalence on the primitive set $O$ and cannot be universal, since transitivity on $O'$ would make the adjacency uniform. Thus fixing $O'$ pointwise forces pointwise fixation of $O$.

Each connected component of this auxiliary graph supports an independent direct factor of $K$. Indeed restrict any automorphism to the component and use the identity elsewhere. Edges to other orbits are uniform between each pair of orbits and no orbit is permuted with another. Within the factor restriction to any one orbit is faithful by propagation along paths. We write $F$ for this factor, $M$ for the total number of its vertices and $m$ for the size of the smallest orbit.

* If $M\le k$ the whole factor lies in $N_0$.
* If $M>h^2$ and some orbit of degree $u\ge7$ has image not containing $A_u$, then $\rho(F)\le100\sqrt u\le100M/h$. A smaller degree below seven would give a bounded score, also sufficient. In the remaining case all actions are alternating or symmetric in degree at least seven. Equal orders force identical degrees and identical types since $u!<(u+1)!/2$. The diagonal action argument of Theorem 3 applies to its alternating subgroup. With $s$ orbits we capture the whole factor via synchronized transpositions when $s\le h$, and otherwise charge $\rho(F)\le3m/2\le 2M/h$.
* Suppose $k<M\le h^2$. If any orbit is in the small-order alternative of Theorem 4, its faithful image gives $\rho(F)=O(\log^2 h)$. Otherwise every orbit is in the product alternative. Each action identifies the unique minimal normal subgroup of $F$ with $A_a^j$ for the same $a,j$, by uniqueness of the simple direct factors. The quotient costs $O(j)=O(\log h)$. The coordinate argument of Theorem 4 applies on all these orbits, including those of small degree. Each abstract simple factor acts through one coordinate on every orbit, and the total score of uncaptured factors is at most $(3/(2h))\sum jtu=O(M\log h/h)$, where $u$ is the orbit size and $t$ may vary with the orbit.

The combined charge from components in the last case is $O((n/k)\log^2 h+n\log h/h)$. All captured groups have their direct product in $N$, so this gives the asserted bound by $k=\Theta(h/\log h)$ and Lemma 2. $\square$

The small-component argument also works without primitivity for its ambiguity conclusion. Whenever all auxiliary components have size at most $k$, the independent factors lie in $N_0$ so there is precisely one witness on positive instances. More generally if all but $u$ vertices are in such components, ambiguity is at most $u!$, yielding promise-FewP for $u=O(k)$. The query estimates alone give no polynomial bound on the index for arbitrary sources.

## Many small orbits with arbitrary coupling

**Theorem 6.** Let $a,c$ be positive integer constants. For any explicitly given vertex-colored graph or hypergraph whose source automorphism group has all vertex orbits of size at most $c\lceil\log(n+1)\rceil$, each of isomorphism and nonisomorphism takes at most
$$
1+\left\lfloor\frac{n-1}{a}\right\rfloor
$$
smart queries with at most one affirmative answer. The vertex orbit partition is hidden. This holds with unrestricted degrees, edge sizes and actions on the orbits. Each fixed $a$ gives a polynomial-time algorithm. Increasing $a$ reduces the linear coefficient at the expense of the polynomial exponent.

**Proof.** Guess a canonical subgroup table for $H\le K$ as in Lemma 2. No small-support subgroup is needed. Compute the partition into $H$-orbits and reject if its width, meaning its largest cell size, exceeds $w=c\lceil\log(n+1)\rceil$. Enumerate every coarsening obtained by at most $a-1$ merges of two current cells, including the empty sequence. Discard partitions of width above $w$. This costs at most $n^{O(a)}$ times polynomial overhead, and the enumeration is deterministic.

For every retained partition $\mathcal P$, compute the group of all automorphisms of $X$ fixing each cell of $\mathcal P$ setwise by refining the original colors with the cell labels. By [Arvind, Das, Köbler and Toda, Theorem 7](https://drops.dagstuhl.de/storage/00lipics/lipics-vol008-fsttcs2010/LIPIcs.FSTTCS.2010.327/LIPIcs.FSTTCS.2010.327.pdf#page=7) this takes $2^{O(w)}\operatorname{poly}(|X|)$ time per partition for explicitly represented colored hypergraphs. Require every such computed group to be contained in $H$.

The true group $K$ passes. Write $o(J)$ for the number of vertex orbits of $J$. Since $H\le K$, the partition into $K$-orbits is reachable by exactly $o(H)-o(K)$ merges of $H$-orbits. If this is at most $a-1$, the true partition is retained, and its computed group is $K$. Therefore each proper surviving $H$ satisfies $o(H)-o(K)\ge a$. The integer score
$$
\left\lfloor\frac{n-o(H)}a\right\rfloor
$$
strictly loses to the score of $K$ for all such $H$. Descend through this score with the coset-minimal transporter as in Lemma 2. This gives the claimed bound even when the permutation actions of different orbits are coupled. $\square$

For example, if a known bound on the number of nonfixed vertices is $v$, the same score has upper bound $\lfloor v/a\rfloor$, since fixed points of $K$ remain fixed under $H$. This is an independent refinement of the query count. The enumeration in Theorem 6 does not by itself give one polynomial-time algorithm with $o(n)$ calls on all sources satisfying the small-orbit promise.

For graphs one can even take $w=2^{\lfloor(\lfloor\log(n+1)\rfloor)^\delta\rfloor}$ for a sufficiently small fixed positive rational $\delta$. [Babai, Corollary 1.1.4](https://arxiv.org/pdf/1512.03547#page=5) gives polynomial dependence on $n$ and quasipolynomial dependence on color multiplicity. Successive pinnings recover stabilizer transversals without increasing multiplicity. Only the verification of each coarsening changes.

**Theorem 7.** Suppose the largest input color class has size at most $R$. Use either of the preceding available widths $w$, with the larger width restricted to graphs. Let $a\ge1$ now be a polynomial-time computable integer parameter such that
$$
a\le w,\qquad \max(2,R)^{2a}\le n^{O(1)}.
$$
If each true vertex orbit has size at most $\lfloor w/a\rfloor$, the same $1+\lfloor(n-1)/a\rfloor$ smart query bound holds. In particular for graphs with input color multiplicity $2^{O(\log n/\log\log n)}$ and actual vertex orbit sizes bounded by any fixed power of $\log n$, both decisions take $O(n/\log\log n)$ smart calls. The color partition may also be any polynomial-time available partition into $K$-invariant sets on the source alone.

**Proof.** In Theorem 6 reject any $H$-orbit of size exceeding $\lfloor w/a\rfloor$. Number the $H$-orbits within each input color separately from one upwards, reusing the same labels in different colors. These labels are at most $R$. Try every list of at most $a-1$ pairs of labels. Within **every** input color simultaneously, merge the two indicated original $H$-orbits whenever both labels occur there, taking the equivalence closure of these instructions. A resulting cell contains at most $a$ original orbits since a connected graph with at most $a-1$ edges has at most $a$ vertices. Thus every tested partition has width at most $w$.

The list count is at most $a\max(2,R)^{2a}$, polynomial by hypothesis. If $o(H)-o(K)<a$, select within each true orbit a spanning tree on its constituent $H$-orbits. The aggregate list of label pairs on these trees has fewer than $a$ entries, so it is tried. Additional merges caused by reusing labels in other colors are harmless. Every cell of this particular tested partition is a union of true $K$-orbits, so the computed group fixing each cell is all of $K$. The same strict score loss follows as in Theorem 6. For the stated example choose $a=\lfloor\log\log n\rfloor$ for sufficiently large $n$ and the graph width, taking smaller inputs separately. For a derived partition require $H$ to fix each cell setwise and use it only in label enumeration, retaining all original colors when computing the groups and testing transporters. $\square$

## Sparse connections instead of small colors

**Theorem 8.** Let $X$ be connected with maximum degree $\Delta$, with no restriction on input color sizes. Let $w$ be a graph width from above and $a\ge1$ a polynomial-time computable integer satisfying
$$
2a\le w,\qquad (2+\Delta w)^{a}\le n^{O(1)}.
$$
Assume that every vertex orbit has size at most $b=\lfloor w/(2a)\rfloor$. Then both decisions take at most $1+\lfloor(n-1)/a\rfloor$ smart calls. The connected graph used here can more generally be any polynomial-time available connected simple graph on the source vertices preserved by $K$. The actual input may then have arbitrary degree.

For example, for any fixed rational $0<\gamma<1$, on connected graphs of maximum degree at most $2^{O((\log n)^\gamma)}$ with actual orbit sizes bounded by any fixed power of $\log n$, the bound is $O(n/(\log n)^{1-\gamma})$. Use the larger graph width with $0<\delta<\gamma$, and $a$ of order $(\log n)^{1-\gamma}$.

**Proof.** For $n\le w$, compute $K$ itself by the bounded-multiplicity algorithm and use a single query. Otherwise test $H\le K$ as in Theorem 6, requiring orbit sizes at most $b$. Write $Z$ for the given connected graph, usually $X$ itself. On the $H$-orbits form a simple graph $\Gamma$ joining distinct orbits if some edge of $Z$ joins them. Its maximum degree is at most $b\Delta$. Let $J$ join distinct vertices at distance at most two in $\Gamma$. Its degree is at most $D=(b\Delta)^2$.

Suppose $o(H)-o(K)<a$. Let $S$ consist of the $H$-orbits in those $K$-orbits which are unions of at least two $H$-orbits. A union of $v\ge2$ pieces uses $v-1$ merges and $v\le2(v-1)$. Hence $|S|\le2(a-1)$. There is at least one unchanged $K$-orbit because these changed pieces contain at most $2(a-1)b\le w<n$ points.

The key fact is that all pieces of each changed $K$-orbit belong to one connected component of $J[S]$. Indeed, quotient $Z$ by the true $K$-orbits using the same adjacency rule. Its quotient is connected. Take a shortest path from the chosen orbit to any unchanged orbit, so every earlier orbit on this path is changed. Every vertex of a path orbit except the last has a neighbor in the next orbit, by transitivity on the former and invariance of the latter. Thus all pieces at the penultimate orbit are adjacent in $\Gamma$ to the single unchanged last piece, hence pairwise adjacent in $J$. Moving backward, every piece at the preceding orbit is adjacent to a piece at the next orbit, whose pieces are already connected in $J[S]$. This proves the fact.

Deterministically enumerate red vertex sets of $J$ with the guarantee that one contains $S$ and avoids all its external neighbors. Put $u=2a(1+D)$, an upper bound on the size of $S$ together with its external neighbors. Number the vertices of $J$ by distinct integers from one through $n$. Try residues modulo each of the first $1+u^2\lceil\log(n+1)\rceil$ primes. The product of all positive pairwise label differences on the indicated set has at most $u^2\lceil\log(n+1)\rceil$ distinct prime divisors, by its bit length. Thus at least one tried modulus is injective on this set. Each prime is polynomial in $u\log(n+1)$ by the prime number theorem, so the list is available by elementary trial division in polynomial time. For each modulus try every subset of at most $2a$ residues as red, pulling it back to vertices. For the injective map the residues of $S$ give the desired choice.

The enumeration costs $n^{O(1)}(u\log(n+1))^{O(a)}$. This is polynomial because $u$ is polynomial in $2+\Delta w$, $\log(n+1)=O(w)$ for either width, and $\Delta\ge1$ for the connected graph in the nontrivial case.

For each coloring merge the $H$-orbits belonging to each connected red component in $J$ of size at most $2a$, leaving all other pieces separate. The width is at most $2ab\le w$. Apply the full-group containment test of Theorem 6 to this partition. In the coloring separating $S$ from its external neighbors, all components of $J[S]$ occur intact as red components of the allowed size. By the key fact the resulting partition is a coarsening of the true orbit partition. Consequently the computed group is $K$ itself. This rules out every proper $H$ with $o(H)-o(K)<a$. The same score and descent prove the bound. $\square$

## Recovering large synchronized actions by majority

Here we strengthen the witness result. Put $w=h^2$ for the moment. Suppose that in some labeling $(i,j)$ of $s$ disjoint rows of $m$ vertices the graph admits the simultaneous action of every even permutation of the $m$ column labels, fixing everything outside the rows pointwise. The rows need not be given or even be full vertex orbits.

**Theorem 9.** There is a deterministic polynomial-time construction of a subgroup containing every such synchronized symmetric group whenever
$$
                    s\le w,\qquad m>10w.
$$
It works also for $w=2^{\lfloor(\lfloor\log(n+1)\rfloor)^\delta\rfloor}$ with a sufficiently small fixed positive rational $\delta$. One may combine these constructions for many widths. Thus a polynomial index over the group generated by these actions suffices for promise FewP, and index one gives promise UP.

**Proof.** Let $A$ be the adjacency matrix, with zero diagonal. Let $B(x)$ consist of vertices whose adjacency vectors have Hamming distance at most $2w$ from that of $x$, including $x$. Ignore colors when obtaining these vectors. On the same vertices form a new undirected graph. Only use pairs $x,y$ of distinct vertices with $|B(x)|,|B(y)|>2w$. Join them precisely if both of the following strict majorities disagree with $A(x,y)$,
$$
      \operatorname{maj}_{z\in B(x)} A(z,y),\qquad
      \operatorname{maj}_{z\in B(y)} A(z,x).
$$
An absent strict majority fails the test. For every pair of distinct connected components of the new graph of size at most $w$ each, compute the original colored graph automorphisms supported in their union. Use the induced graph refined by the full external neighborhoods as in [the support construction](SmallSupports.md). The quasipolynomial bound on at most $2w$ vertices gives polynomial cost for either choice of $w$. Take the generated subgroup.

To prove coverage fix one such array of vertices. Each row is monochromatic. Between two rows adjacency depends only on whether column labels agree, by two-transitivity, and each outside vertex is constant on each row. This also describes adjacency within one row with the convention for the diagonal. Thus any two vertices of a common row have adjacency vectors at distance at most $2s$. Every array vertex passes the size test.

Fix a row $Y$ and a vertex $y$ of that row. For every vertex $z$, its adjacency on $Y$ is a constant with at most one exception. Vertices at distance at most $2w$ in the adjacency metric have the same constant on $Y$, since different constants would force distance at least $m-2$. At most $s$ vertices in the entire graph have their exception at $y$, one per row. Hence for **any** $x$ with $|B(x)|>2w$, the first majority at column $y$ equals the generic value for $x$ on $Y$. This excludes all edges of the new graph from the array to its exterior. Inside the array the new graph keeps precisely the matched pairs between rows where equal and unequal labels have different adjacency.

On row indices join such differing pairs of rows. For each connected component of row indices and each column there is one whole connected component of the new graph, with at most $s$ vertices. Swapping two columns on those row indices alone preserves the original graph because relations to all other rows are constant and exterior vertices see each row uniformly. This swap is supported on two of the computed components. Multiplying over the row components gives every synchronized transposition. This proves coverage, and coset minimization gives the verifier. $\square$

**Theorem 10.** If each vertex orbit has primitive induced action or is a singleton, there is a polynomial-time GI verifier with at most
$$
        2^{O(n(\log\log n)^3/\log n)}=2^{o(n)}
$$
accepting paths on positives. It still rejects every negative. On arbitrary inputs the same verifier has at most $2^{O(n)}$ accepting paths.

**Proof.** Combine $N$ of Lemma 2 with the group of Theorem 9 for $w=h^2$ and minimize transporters modulo the resulting subgroup. The [unrestricted index bound](SmallSupports.md) still applies. For the stronger estimate use the independent factors of Theorem 5 with component size $M$. We charge log index instead of the subgroup score.

For $M\le k$ there is no cost. For $k<M\le h^2$ the small-order case in that proof costs $O(\log^2 h)$ per component. In the product case the quotient by the socle costs at most $j+\log(j!)=O(\log^2 h)$ using any of the faithful actions. Each uncaptured $A_a$ costs at most $a\log a=O(a\log h)$. The same estimate on the sum of their degrees as in Theorem 5 gives another $O(M\log^2 h/h)$ per component.

For $M>h^2$, if any faithful primitive orbit action is outside the natural alternating and symmetric cases in degrees at least seven, the cost is $O(\sqrt M\log(M+1))=O(M\log h/h)$ by Maróti, including bounded degrees. Otherwise we have $s$ equal natural actions of degree $m$, with $M=sm$. If $s\le h$ the synchronized transpositions are already captured. If $s>h^2$, charge $m\log m\le M/h$. For $h<s\le h^2$ and $m\le10h^2$, charge $O(M\log h/h)$. For $h<s\le h^2$ and $m>10h^2$, Theorem 9 captures the whole factor.

The captured subgroups on disjoint components multiply inside the computed group. Since the number of components with $M>k$ is at most $n/k$, the total log index is $O(n\log^3 h/h)$, as claimed. $\square$
