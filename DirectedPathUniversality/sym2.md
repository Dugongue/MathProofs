# Shattered sets in symmetric directed graphs

A set $S$ is externally shattered if every subset of $S$ occurs as the outneighbors in $S$ of some vertex outside $S$. We give two constructions. The first optimizes the order of a regular tournament around an arbitrary prescribed tournament. The second simultaneously enforces translation symmetry, many copies of an arbitrary oriented graph, and abundant witnesses for every small subset of each copy.

## A. The exact regular completion cost

Let $H$ be any tournament on $k\ge 1$ labeled points. Put
$$
b=\max_{v\in H}|2d_H^+(v)-(k-1)|.
$$
The least order of a regular tournament containing $H$ as an externally shattered set is
$$
k+2^k+b.
$$
In particular a regular core needs exactly one witness per pattern. For a transitive core the extra cost is $k-1$.

**Proof.** Write $n=k+2^k+h$ for the order of a completion. Reserve one external vertex for each of the $2^k$ patterns. Each core vertex beats exactly half of the reserved vertices. To attain degree $(n-1)/2$ it must beat exactly
$$
r_v=(k-1+h)/2-d_H^+(v)
$$
of the remaining $h$ vertices. The inequalities $0\le r_v\le h$ force $h\ge b$.

Take $h=b$. Its parity is that of $k-1$, so each $r_v$ is integral. Fill these incidences independently for each core vertex. It remains to orient the pairs inside the set $W$ of $m=2^k+b$ external vertices. Each $w\in W$ requires internal outdegree
$$
a_w=(m+k-1)/2-|N^+(w)\cap H|.
$$
These demands sum to $\binom m2$, since every core vertex already has its required degree and every pair contributes one win. Both $a_w$ and $m-1-a_w$ are at least $(m-k-1)/2$.

For $X\subseteq W$ with $|X|\le m-k$ this lower bound gives
$\sum_{w\in X}a_w\ge\binom{|X|}2$. For a larger $X$, its complement has size at most $m-k$ since $m\ge 2k$. Apply the same calculation to the complementary demands $m-1-a_w$ on that complement and subtract from the total to obtain the same inequality for $X$.
Match each unordered pair of $W$ to one of its endpoints, with $a_w$ slots at $w$. Any family of pairs supported on $X$ has at most $\binom{|X|}2$ members, so Hall's theorem applies. Orient each pair away from its matched endpoint. All slots are filled and the tournament is regular.

The bound remains sharp if the completion must support a Hamilton path and, for every prescribed cyclic order of the core when $k\ge2$, at least $\lfloor(2^k-2)/k\rfloor$ alternating cycles disjoint off the core in that order. The Hamilton path follows from [Brukhman's theorem](https://arxiv.org/abs/2612.09406v2) at degree $(n-1)/2$. For the cycles, distribute one unit from each nonconstant pattern equally among its cyclic zero-to-one transitions. By rotation each position receives $(2^k-2)/k$ units. Thus Hall's theorem assigns the stated number of distinct witnesses to each position, without reuse across positions. A transition supplies the two directed edges of the required bridge.

## B. A Cayley host with many witnesses and disjoint rainbow paths

The induced-embedding question is studied by [Fokam Souop and Bitjoka](https://arxiv.org/abs/2609.01486). [Rodgers and Sahay](https://arxiv.org/abs/2506.14219) study VC dimension for translates of random subsets of finite groups. Here the host is oriented and part of its connection set is prescribed. The probability estimate below concerns every small subset of a designated copy, with multiple external witnesses per pattern.

Let $q$ be an odd prime power. Let $H$ be **any** oriented graph on $q$ vertices of minimum outdegree $d$. For $2\le k\le q$ put
$$
p=2^{-k},\qquad \mu=q^2p,\qquad D=k(k-1).
$$
Assume
$$
Dp\le 1/16,\qquad \mu\ge 12\log\bigl(2^{k+1}\tbinom qk\bigr),
$$
where $\log$ is natural. On the additive group $G=\mathbb F_q^2\times\mathbb Z/3$ there exists an oriented Cayley graph with all the following properties.

* The $3q^2$ indexed translates of one induced copy of $H$ are pairwise arc-disjoint. They split into $q$ classes, each partitioning the vertices.
* In each copy there are pairwise arc-disjoint paths of lengths $2d,2d-2,\ldots,2$ when $d>0$. Colored by directed group difference, even the union of the paths in one copy is rainbow. Globally these paths use $3q^2d(d+1)$ different arcs.
* Within any copy, for every $k$-set and every pattern on it there are at least $r=\lceil\mu/2\rceil$ witnesses outside that copy. Every pair across the copy and the witness layer is oriented. Thus any prescribed cyclic order of those $k$ points admits at least $\lfloor r(2^k-2)/k\rfloor$ alternating cycles disjoint off those points, using only bridges outside the copy.

For large $q$ one may take $k=\lfloor 2\log_2 q-2\log_2\log_2 q-8\rfloor$. Indeed $\mu\ge256(\log_2 q)^2$ and $\log(2^{k+1}\binom qk)\le (k+1)\log 2+k\log q$. The counting ceiling for shattering is $\log_2(3q^2)$.

**Proof of the embedding and packing.** Label the vertices of $H$ by $x\in\mathbb F_q$ and place them at $a_x=(x,x^2,0)$. Every ordered difference between distinct points is unique. Its first coordinate gives the difference of the labels, and dividing the second coordinate by the first gives their sum. Odd characteristic recovers both labels. Include in the connection set exactly the within-layer differences $a_y-a_x$ for arcs $x\to y$ of $H$. A connection $s$ means that $g\to g+s$ for every $g$. Uniqueness gives an induced copy and excludes reverse arcs. A translated arc determines its original ordered pair by subtraction and then determines its translation, proving arc-disjointness. For fixed first translation coordinate, varying the other two coordinates partitions $G$ into copies.

Repeatedly apply Brukhman's theorem within the original copy, deleting each path's arcs. Each deletion decreases outdegree by at most one at every vertex. All the used differences are distinct by the same uniqueness property. Translate this packing to every copy. These claims are unaffected by the next step.

**Proof of simultaneous shattering.** Independently for each $s\in\mathbb F_q^2\times\{1\}$ include exactly one of $s,-s$ by a fair coin. Fix a $k$-set $S$ on the original parabola and a desired pattern. For each $z$ in layer $1$ the event $E_z$ that $z$ realizes this pattern reads the $k$ coins indexed by $z-S$, hence has probability $p$. Two distinct such sets of coins intersect in at most one index by uniqueness of ordered differences. Each set overlaps at most $D$ others. Consequently two distinct events occur jointly with probability at most $2p^2$.

Here is a direct lower-tail estimate accounting for the overlaps. Independently retain each successful witness with probability $1/2$, and call its retained success event $A_z$. Put $u=p/2$. These events have probability $u$, pairwise intersections at most $2u^2$, and the same overlap bound. Write $B_I$ for avoidance of every $A_i$ indexed by $I$. Each $B_I$ has positive probability since all retention coins can fail. We claim that whenever $z\notin I$,
$$
u(1-4Du)\le \Pr(A_z\mid B_I)\le 2u.
$$
For the upper bound use induction on $|I|$. Split $I$ into the at most $D$ neighbors $J$ of $z$ in the overlap graph and the remaining indices $L$. If $J$ is empty, independence gives the claim. Otherwise the induction hypothesis and a union bound give $\Pr(B_J\mid B_L)\ge 1-2Du\ge1/2$. The numerator $\Pr(A_z\cap B_J\mid B_L)$ is at most $u$.

For the lower bound the same numerator is at least $u-\sum_{j\in J}\Pr(A_z\cap A_j\mid B_L)$. Delete the neighbors of $j$ from $L$. Avoidance on what remains is independent of the pair of events. Restoring the at most $D$ deleted restrictions increases the upper bound on their joint probability by at most $1/(1-2Du)\le 2$, by the upper bound already proved. Each summand is thus at most $4u^2$. Dividing the numerator by a probability at most one proves the claim.

Let $M$ count successful witnesses before retention. Multiplying conditional avoidance probabilities gives
$$
\mathbb E[2^{-M}]=\Pr(B_{\text{all}})\le
\exp(-q^2u(1-4Du))\le \exp(-7\mu/16).
$$
Therefore $\Pr(M<\mu/2)\le\exp((\log 2)\mu/2-7\mu/16)\le\exp(-\mu/12)$.
A union bound over $2^k\binom qk$ tests gives failure probability at most $1/2$. Translation carries every successful test to the other copies without further probability loss. Using $r$ witnesses per pattern in the transition argument of A proves the cycle bound. Witnesses may be reused for different choices of order or subset.

**Construction cost.** For given $k$ satisfying the hypotheses one may resample only the cross-layer coins until all tests pass. Scanning the $q^2$ potential witnesses for each $k$-set and tabulating its patterns costs $O(\binom qk(kq^2+2^k))$ elementary field and table operations per trial. The expected number of trials is at most two. This is a randomized construction with explicit verification, quasipolynomial in $q$ for the displayed choice of $k$.
