# Globally unambiguous games with hidden blocks and coupled orbits

All logarithms are binary. Graphs are explicit and may be vertex-colored. Only the source $X$ is subject to the structural promises. No generators, block systems or orbit partition are given. A smart query is a Unique-SAT instance with zero or one satisfying assignment on the actual path. In a globally unambiguous alternating game every accepting existential position and every rejecting universal position must have exactly one successor of the same value, including after earlier false moves.

## 1. Results

**Theorem 1.** On every vertex-transitive graph source of degree $n=pq$, with $p\le q$ arbitrary primes, either isomorphism decision admits a globally unambiguous alternating game starting existentially with $O(\log^2(n+2))$ blocks. There is a deterministic smart reduction with the same query bound and at most one affirmative answer. The exact order also takes $O(\log^2(n+2))$ smart queries, allowing multiple affirmative answers. These bounds include $p=q$ and arbitrarily unbalanced products. They use the binary nature of the edge relation.

For explicitly encoded vertex-colored hypergraphs on the same degrees the decision bounds are

$$
O\left(\frac{n(\log\log(n+4))^2}{\log(n+2)}\right).
$$

For $p\le\lfloor\log n\rfloor$ the hypergraph bounds improve to $O(\log^3(n+2))$, and to $O(\log^2(n+2))$ for bounded $p$.

**Theorem 2.** Fix positive integers $r,c$. Suppose $K=\operatorname{Aut}(X)$ has at most $r$ orbits. Write $n_i$ for their sizes. Let $2\le B\le \log n$ be an integer computable in polynomial time from the input. Assume

$$
d\mid n_i,\quad d\le B \quad\Longrightarrow\quad \Omega(d)\le c
\tag{1}
$$

for every $i$, where $\Omega$ counts prime factors with multiplicity and $\Omega(1)=0$. For either decision, the game and smart query bounds are

$$
O_r\left(\frac{n\log(2B)}{B^{1/2^{r+1}}}\right).
\tag{2}
$$

The smart computation again has at most one affirmative answer. In particular the bounds are sublinear whenever $B$ tends to infinity. For transitive sources one may replace (2) by

$$
O\left(n\,\frac{\log^{3/2}(2B)}{\sqrt B}\right).
\tag{3}
$$

For each of these decision bounds $L$, the exact order of $K$ can be returned with $L+O(\sqrt{n/\log(n+2)})$ smart queries, allowing multiple affirmative answers. After score discovery a polynomial number of additional targets can be compared to $X$ at one query apiece.

Theorem 2 also holds for explicit vertex-colored hypergraphs in polynomial time in the encoding length. Condition (1) holds for every transitive degree with a bounded number of prime factors counted with multiplicity. It also allows arbitrarily many large prime factors. For instance, it suffices that, apart from a bounded number of factors per orbit, all prime factors of $n_i$ are at least $(\log n)^\epsilon$ for a fixed $\epsilon>0$, with $B=\lfloor\log n\rfloor$ and a suitable fixed $c$. No independence of the actions on different orbits is required.

For **every** fixed $r$ and $\eta>0$ there are uniform polynomial-time constructions on all sources with at most $r$ orbits with at most $\eta n+O_{r,\eta}(1)$ blocks or queries. Choose $B$ a sufficiently large fixed integer in (2) and $c=\lfloor\log B\rfloor$, treating bounded $n$ directly. The polynomial exponent can depend on $\eta$. This gives no single $o(n)$ construction for all transitive degrees. Without (1), taking $B=\lfloor\log n\rfloor$ gives the same sublinear block and query estimates with time and formula lengths bounded by $n^{O_r(\log\log(n+4))}$ times a polynomial in the encoding length.

The proof combines the [primitive group estimates](../IsomorphismWitnessBounds/Queries.md) with the [hidden partition method](../IsomorphismOracleCertificates/Smart.md). Two issues arise when the size of an advantageous partition is unknown. A proper candidate subgroup can have additional invariant partitions, and the action after removing their kernels can still have many alternating factors. We first compare the largest permissible block sizes in powers of two. We then show that the contributions of large natural alternating actions are close to a short union of intervals around reciprocals of integers.

## 2. From one score to both models

Use the subgroup invariant $\rho$ from [the subgroup score theorem](../GraphAndTensorIsomorphismRecovery/Recovery.md). It is additive across normal subgroups, strictly increasing on proper inclusions and polynomial-time computable on permutation generators. We use

$$
0\le\rho(H)\le\min\{\log|H|,\lambda_m\}\quad(H\le S_m),
\qquad
\lambda_m=\rho(S_m)=\lfloor(3m-1)/2\rfloor-b(m),
$$

where $b(m)$ counts binary ones. In particular $\rho(A_m)=\lambda_m-1$ for $m\ge2$. The ingredients include [Cameron, Solomon and Turull](https://doi.org/10.1016/0021-8693(89)90256-1) and [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf).

Represent a subgroup $H\le K$ by its canonical table, listing at point $j$ the lexicographically least permutation for each image possible while fixing earlier points. Given a table, check its generators on $X$ and recompute the table on the generated group. Coset minima are found greedily by fixing successive images. These are polynomial operations by [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). The table is unique and its entries generate by undoing one image at a time.

Suppose a verified family of such tables contains $K$ and has scores from $1$ to $l$ with unique maximum $K$. For smart decision attach a transporter $g:X\to Y$ least in $gH$. At the full group all transporters form one coset, so there is a unique top word on positives and none anywhere on negatives. Ask exact levels from the top downward and stop at the first affirmative answer. Every reached level thus has at most one word. Use deterministic verification circuits with gate equivalences and fixed padding to preserve the counts in CNF. Complement the output for nonisomorphism.

Alternatively scan just the tables, inferring the last level if necessary. The actual top score then specifies a unique table inside any further bit query. Guess that table jointly with the least transporter to compare a new target. For the order use the code of [the short order theorem](../IsomorphismOracleCertificates/Smart.md), computable on permutation generators and decoded from the degree and $O(\sqrt{n/\log(n+2)})$ bits. Query those bits in parallel.

For both games, give each table an extra bit $f$, attaching a least transporter relative to $H$ if $f=1$ and nothing if $f=0$. Add $f$ to the score. The unique optimum has the full table and true answer bit. The existential player must play a valid record with the desired bit. Thereafter either player on turn must play a valid record of strictly greater score, without a bit restriction. An invalid move loses, and reaching the upper bound wins immediately. Whenever any improvement is possible the unique winning move is the optimum, since every other improvement permits the opponent to play it. This holds after all false moves. The same argument applies to the initial predicate, and unique winning whole words imply unique winning next bits along any prefix. The height is at most $l+1$ including a possible last invalid move. This is the [ascent game](../IsomorphismWitnessBounds/Games.md).

## 3. Choosing the block scale without guessing a partition

Test a candidate table of $H\le K$. Reject if there are more than $r$ orbits, or if their sizes fail (1). This is a deterministic test by trial division through $B$. On each orbit enumerate **all** invariant partitions with block size at most $B$, including singletons. To do so, fix a point $x$ of the orbit. Generate invariant equivalences by adjoining up to $c$ pairs $(x,y)$ to equality, closing under equivalence and the group generators. Remove duplicates. For a desired partition, if the current block at $x$ is too small, adjoin a point from the desired block outside the current one. Each step increases the common block size by an integer factor of at least two, while the size continues to divide the desired size. Thus $c$ steps suffice. The common block containing $x$ determines the full partition by transitivity. The construction uses time $n^{O(c+1)}$ times a polynomial in the input length.

Let $d_i^*(H)$ be the largest enumerated size on orbit $i$, ordered by least vertex, and put $j_i(H)=\lfloor\log d_i^*(H)\rfloor$. Keep every partition there with size at least $2^{j_i(H)}$. Form all tuples of retained partitions, one per orbit, regarded as single partitions $\mathcal P$ of all vertices. There are polynomially many for fixed $c,r$.

For **every** such $\mathcal P$, compute

$$
K_{(\mathcal P)}=\{g\in K:gC=C\text{ for every cell }C\in\mathcal P\}
$$

by giving each cell a distinct color together with the original colors. This costs $2^{O(B)}$ times a polynomial in input size by [Arvind, Das, Köbler and Toda, Theorem 7](https://drops.dagstuhl.de/storage/00lipics/lipics-vol008-fsttcs2010/LIPIcs.FSTTCS.2010.327/LIPIcs.FSTTCS.2010.327.pdf#page=7). Require $K_{(\mathcal P)}\le H$. This test retains all constraints between orbits and cells. The group $K$ passes.

Rank surviving tables first by **fewer orbits**, then by **smaller** $\sum_i j_i(H)$, preferring each. If $H$ ties $K$ on the first criterion, their orbit partitions coincide by refinement. Every invariant partition of $K$ on an orbit is then also invariant under $H$, so $j_i(H)\ge j_i(K)$ for all $i$. A tie on the second criterion forces equality throughout. Consequently every retained tuple for $K$ is retained for $H$ in a tie.

For a retained tuple of $K$, no orbit partition in the tuple has a strictly coarser invariant partition of size at most $B$ on that orbit. Indeed a proper coarsening at least doubles its block size and would exceed its maximum allowed dyadic range. Here and below size in this comparison means points per block.

Write $H^{\mathcal P}$ for the induced permutation group on the cells. Suppose that from the orbit sizes we can form a polynomial-time list $L$ containing $\rho(K^{\mathcal P})$ for every retained tuple of $K$. The third ranking criterion, preferring larger values, is

$$
\min_{\mathcal P\text{ retained for }H}
\#\{a\in L:a\le \rho(H^{\mathcal P})\}.
\tag{4}
$$

Select a minimizing tuple for $K$ in the proof only. At a tie in the first two criteria this same tuple is available for $H$. On it the kernel for $K$ lies in $H$. Thus if $H<K$ its image is strictly smaller. The exact value of the full image is listed and the lists coincide, so (4) strictly drops. The minimizing tuple does not enter the witness. This avoids any uniqueness requirement on the partition.

If the list size is uniformly bounded by $W$, lexicographic combination by mixed radices uses at most

$$
r(1+r\lfloor\log B\rfloor)(W+1)
\tag{5}
$$

levels. A bound independent of the unknown orbits is needed, since candidates with fewer than $r$ orbits must also fit. Below the bounds use absolute effective constants, which may be increased for bounded sizes. Use integer upper estimates for all ranges, rounding interval endpoints outwards. For the slower construction without (1), take $c=\lfloor\log B\rfloor$. The enumeration cost is then $n^{O_r(\log B)}$ times a polynomial in the input length.

## 4. A list for normal subgroups of transitive images

**Lemma 3.** Let a transitive action of degree $u$ preserve a partition with cell size $d\le B$ admitting no strictly coarser invariant partition of cell size at most $B$. Let $A$ be the induced action on the $D=u/d$ cells. For **every** $F\triangleleft A$, either

$$
0\le \rho(F)\le C u/\sqrt B,
\tag{6}
$$

or for some integer $1\le z\le u$,

$$
\left|\rho(F)-\frac{3u}{2z}\right|
\le C\,u\frac{\log(2B)}{B}.
\tag{7}
$$

Here $C$ is absolute. Neither the cell size nor any other divisor of $u$ needs to be specified in forming this covering list.

**Proof.** The case $D=1$ is immediate. On the $D$ cells choose an invariant partition into $b$ blocks of least size $m>1$, permitting a single block. The local action $P$ of a block stabilizer on its block is primitive. Otherwise a nontrivial local refinement transports consistently to every block by transitivity, contradicting minimality. Lifting the partition to the original action gives $dm>B$. In particular

$$
D=bm,\qquad u=dbm,\qquad b<u/B .
$$

Identify the blocks by fixed group elements. Then $A$ acts inside the wreath product with base $P^b$ and top group in $S_b$. The image of $F$ on blocks contributes at most $\lambda_b$ to $\rho(F)$. The kernel $U=F\cap P^b$ is normal in $A$ and has $\rho(U)\le b\rho(P)$, by inclusion monotonicity and additivity.

By [Maróti, Theorem 1.1](https://www.renyi.hu/~maroti/primitive.pdf), unless $P$ contains $A_m$ in its natural action, $\rho(P)=O(\sqrt m)$. Here is the verification. The small-order case has $\log |P|=O(1+\log^2 m)=O(\sqrt m)$, including the finite exceptions. In the product-action case $P$ embeds abstractly in $S_a\wr S_s$ with $m=\binom ak^s$, $1\le k\le a/2$, $a\ge5$. Hence $\rho(P)\le s\lambda_a+\lambda_s=O(sa)$. If $s\ge2$, $sa/\sqrt m\le s5^{1-s/2}$ is bounded. If $s=1$ and $k\ge2$, then $m\ge\binom a2$. The remaining natural action case contains $A_m$. Therefore except in the natural case, $\rho(F)=O(b\sqrt m)=O(u/\sqrt B)$, since $d\sqrt m\ge\sqrt{dm}$. Bounded $m$ can always be treated this way.

Assume now $A_m\le P\le S_m$ and $m\ge5$. Put $V=U\cap A_m^b$, normal in $A$. Each projection of $V$ is normal in $P$ since the setwise stabilizer of its block induces $P$ there. Thus every projection is trivial or $A_m$, and by transitivity they have the same type. If $V=1$, $\rho(U)\le b$ by the sign maps, giving (6).

Otherwise $V$ is a subdirect product. It is a product of $e$ diagonal copies of $A_m$ on disjoint coordinate classes. Indeed when adding a coordinate, the kernel of projection onto the preceding ones is normal in that simple coordinate, hence either the whole coordinate or trivial. In the latter case the new coordinate is a surjective homomorphism from the preceding product. It is an isomorphism on one factor and trivial on the others, since the factor images are commuting normal subgroups. Two coordinates are in the same class exactly when the pair projection is a graph of an isomorphism. This description is preserved by $A$, so all classes have equal size and $e\mid b$.

Now $U/V$ embeds in $C_2^b$. By additivity and the formula for $\lambda_m$,

$$
\rho(F)=e(\lambda_m-1)+O(b)
       =\tfrac{3}{2} em+O(b\log(2m)).
$$

Take $z=db/e$. Then $em=u/z$ and $b\log(2m)\le u\log(2dm)/(dm)\le u\log(2B)/B$ by monotonicity for $dm>B\ge2$. This proves (7). $\square$

## 5. Couplings across orbits

Fix a retained tuple for $K$. The induced group $J=K^{\mathcal P}$ lies in the product of its transitive projections $A_i$ on the cells over the separate orbits. It need not be the whole product. In $J$ take the kernels of the actions on successive prefixes of the orbits, starting with $J$ and ending with $1$. The image $F_i$ on orbit $i$ of the kernel fixing earlier orbits is normal in $A_i$ by surjectivity of that projection. Its own kernel is the next prefix kernel. Hence

$$
\rho(J)=\sum_i \rho(F_i).
\tag{8}
$$

Lemma 3 applies to each $F_i$ using $u=n_i$. In particular the score in (8) lies within $C' n/\sqrt B$ of a sum of at most $r$ terms, where term $i$ is either zero or $3 n_i/(2 z_i)$ with $1\le z_i\le n_i$. We have used the boundedness of $\log(2B)/\sqrt B$. Only the orbit sizes enter this list.

For clarity we give a uniform bound on the number of integers covered. Divide by $n$, and put $\delta=B^{-1/2}$. A set $\{0\}\cup\{a/z:z\ge1\}$ with $0\le a\le 3/2$ meets at most $O(1/\sqrt\delta)$ intervals of a regular mesh of spacing $\delta$. Indeed take the first $\lceil1/\sqrt\delta\rceil$ terms and cover the rest by $[0,2\sqrt\delta]$. The following refinement avoids multiplying $r$ such estimates.

For a sum of $s$ sets of this form we can cover by $O_s(\delta^{-1+2^{-s}})$ intervals of length $\delta$, uniformly in the coefficients for $0<\delta\le1$. The empty sum is one point. Set $T=\lceil\delta^{-2^{-s}}\rceil$. If all nonzero terms have denominators above $T$, the entire sum lies in $[0,2s/T]$, costing $O_s(1+1/(T\delta))$ intervals. Otherwise select one term whose denominator is at most $T$. There are at most $sT$ choices and the remaining $s-1$ terms admit the inductive cover. The resulting cost

$$
O_s\left(1+\frac{1}{T\delta}
             +T\delta^{-1+2^{1-s}}\right)
=O_s(\delta^{-1+2^{-s}})
$$

proves the assertion. After thickening by $C'\delta$ and multiplying by $n$, each interval covers $O(n\delta+1)$ integers. Since $n\delta\ge1$, we obtain $W=O_r(n B^{-1/2^{r+1}})$ in (5), proving (2). To generate the list one may simply enumerate all at most $(n+1)^r$ sums, include integers within the indicated radius and remove duplicates. No computation of a minimal cover is needed.

For a single orbit retain (6) as its own interval. For (7) use spacing $\delta=\log(2B)/B$ and the one-term bound above. This costs $O(n\sqrt{\log(2B)/B})$ integers in total, since (6) contributes only $O(n/\sqrt B+1)$. Substitution in (5) gives (3).

All radius constants can be chosen uniformly. For example, $\log^2(2m)\le 32\sqrt m$ for $m\ge2$ by elementary differentiation, the sporadic exceptions in the primitive order estimate have order at most $24!$, and $\lambda_b\le 3b/2$. Thus $C=1000$ is more than sufficient in Lemma 3. Replacing square roots and logs by bounding powers of two and integer bit lengths within constant factors gives polynomial-time endpoints. The cover proof is uniform in the coefficients. For instance, starting the interval-count constant at one and multiplying it by $10(s+1)$ at step $s$ suffices by the displayed cutoff argument. Thus a common radix in (5) is available in advance even though the actual list for a candidate uses its own orbit sizes.

## 6. Two prime factors, with no balance assumption

We prove Theorem 1. Bounded orders are harmless. Take $B=\lfloor\log n\rfloor$, so for sufficiently large $n$ we have $q>B$. We give shorter lists for the transitive case of Section 3.

First, a primitive group of degree $n=pq$ has a score list of size $O(\log^2(n+2))$. The small-order alternative in Maróti's theorem gives an initial interval of this length. In the product alternative $n=\binom ak^s$, take $k\le a/2$. Here $s\le2$ since $\Omega(n)=2$. For fixed $s,k$ at most one $a$ works, and $k\le\log n$ since $\binom ak\ge2^k$. The group contains $A_a^s$ and has index over it at most $2^s s!$, so its score is $s(\lambda_a-1)$ plus a bounded nonnegative integer. All parameters and intervals are found by integer arithmetic.

At prime degree $t$ the primitive alternatives simplify to

$$
\rho(P)=O(\log^2(2t))\quad\text{or}\quad A_t\le P\le S_t .
$$

Indeed in the product alternative $s=1$ and $k=1$. If $2\le k\le a/2$, the binomial coefficient is greater than $a$ but has no prime divisor greater than $a$, so cannot be prime.

### The graph case

There is a stronger conclusion when the only relation between distinct vertices is adjacency. Let a transitive full graph automorphism group $K$ preserve $b$ blocks of size $m$ where both $b$ and $m$ are prime. Let $N$ be the kernel of the induced action on blocks. Then at least one of the following holds.

* The kernel is trivial.
* It is isomorphic to a transitive group of prime degree $m$ acting on one block.
* It is the full direct product of the isomorphic internal automorphism groups on the $b$ blocks, with uniform adjacency between each pair of blocks.

Indeed the projections $T_i$ of $N$ on individual blocks are conjugate by transitivity, and normal in the respective primitive local actions. If $N\ne1$ each $T_i$ is therefore transitive of prime degree. For any two blocks the pair projection is a subdirect subgroup of $T_i\times T_j$. It is the graph of an isomorphism exactly when the two coordinate kernels in $N$ coincide. Equality of kernels is an invariant equivalence on the $b$ blocks, hence universal or discrete. In the universal case projection onto one block is faithful.

In the discrete case each pair projection has a nontrivial kernel on either coordinate. Indeed if one projection from the pair group were injective, the other would be an isomorphism as well by equality of the two orders. The kernel fixing one block acts on the other through a nontrivial normal subgroup of a transitive prime-degree group, hence transitively. Consequently the pair group is transitive on point pairs across the two blocks. Between any two blocks there are all edges or none. Each internal automorphism extends by the identity, proving the last alternative.

We separate out **all** graphs having a proper nonsingleton module, a vertex set to which every outside vertex is uniformly adjacent or nonadjacent. Complete and empty graphs are immediate. For a disconnected graph use its components, and similarly for a disconnected complement. Otherwise take the maximal proper modules including singletons. They partition the vertices. Indeed overlapping incomparable modules have modular union, since an outside vertex has consistent adjacency on their intersection. If their union is the whole graph, all edges between their intersection and the two differences, and between those differences, have the same status by modularity, contradicting connectedness of the graph or complement. To test which pairs share a maximal proper module, start with the pair and repeatedly adjoin all vertices distinguishing two current members. Such vertices are forced in every containing module. At termination one has the smallest containing module, so it suffices to check that it is proper. This gives a canonical partition in polynomial time.

In the nontrivial partition case, transitivity forces equal cell sizes $m$, mutually isomorphic cell graphs, and transitive actions on the quotient and inside a cell. Thus $m$ and the number $b$ of cells are prime. To recover the full table implicitly use two records, for the uncolored quotient and one cell, with the prime-degree scores compressed to ranks in the lists above. Restrict to listed scores. Attach to the internal record one least isomorphism from that cell to each other cell, minimizing modulo the guessed internal subgroup. At the two true scores these choices are unique. The sum of the ranks has $O(\log^2 n)$ levels and a unique optimum. The records produce a subgroup of $K$ by copying the internal group to each cell using the chosen identifications and lifting the quotient group by those same identifications. These permutations preserve adjacency because cross-cell adjacency is uniform. At the optimum the subgroup equals $K$, since all independent internal actions and all quotient lifts are then present. Recompute its canonical table for the transporter tests of Section 2. Only the source is decomposed.

Without a proper nonsingleton module, the direct product alternative with uniform adjacency is excluded. In an imprimitive action the score of the full group is now a sum of two prime-degree scores, allowing zero for the kernel. Each list consists of an initial interval of length $O(\log^2 n)$ and at most two exceptional values. Their sum has size $O(\log^2 n)$ by adding intervals. Take the union for both orientations and the primitive list, and rank candidate tables by score in this list, discarding unlisted scores. Strict inclusion monotonicity proves unique maximality.

Finally the exact order in prime degree is either of $O(\log^2 n)$ bits or is a factorial or half factorial. In the modular case use the quotient order times the internal order to the power $b$. In the remaining imprimitive case use the quotient times one prime-degree order or one. A nontrivial invariant partition, if one exists, is found from the full table by closing single pairs, since its block size is prime. In the primitive case the order either has $O(\log^2 n)$ bits or is $(a!/2)^s$ times an index at most $2^s s!$ for parameters as above. Thus a polynomial-time code from the full table uses $O(\log^2 n)$ bits in every case, with a tag for the case and any parameters needed. Try formulas in fixed order and check equality, using literal order bits if no short formula applies. Section 2 proves the graph claims.

### The hypergraph case

Consider an imprimitive group of degree $n$ with $b$ blocks of size $m$ where $(b,m)=(p,q)$ or $(q,p)$. The quotient on the blocks has prime degree and thus a list of $O(\log^2(2b))$ scores. If the primitive local group is in the small-order case, the score of the kernel on blocks is at most $C b\log^2(2m)$. If it contains $A_m$ with $m\ge5$, the diagonal argument of Lemma 3 shows that the kernel score lies in

$$
e(\lambda_m-1)+[0,b],\qquad e\in\{0,1,b\}
$$

because $b$ is prime. Small $m$ can use the first estimate. In the quotient list there is one initial interval and at most two exceptional singleton values. Adding the quotient and kernel bounds therefore uses only

$$
O\big(b\log^2(2m)+\log^2(2b)\big)
\tag{9}
$$

integers. In particular the two interval lengths add, even if some actual kernel and quotient choices cannot occur together.

If $p>B$, no nonsingleton small partition is possible. Use the primitive list and both orientations of (9). Since $m>B$ and $\log^2(2x)/x$ is eventually decreasing, this costs $O(n\log^2(2B)/B+\log^2(2n))$ levels.

If $p\le B$, there are only two possible largest eligible sizes, $p$ and $1$. Use two consecutive ranges, preferring the latter in Section 3. For size $p$, the retained tuples are exactly the systems of $q$ blocks of size $p$. The induced action has prime degree $q$ and we use its $O(\log^2(2q))$ list. For size one there is no such invariant partition. The full group is primitive or has $p$ blocks of size $q$. Only the orientation $(b,m)=(p,q)$ of (9) is needed. The total is $O((p+1)\log^2(2n))$, giving all the asserted bounds. The range preference is essential. A candidate subgroup can have $p$-point blocks even when the full group has none. Placing those candidates in the **lower** range ensures that an extra partition cannot create a tie with the true group. $\square$

As a concrete case, degree $2q$ costs $O(\log^2(2q))$ blocks or smart decision queries. No dimension bound on an invariant binary code in a two-point block kernel is needed. If the pair partition exists, the colored automorphism computation obtains the entire coupled kernel. If it does not, the other range covers the true group. This distinction is made within the scored verifier, without an initial oracle question about the block system.
