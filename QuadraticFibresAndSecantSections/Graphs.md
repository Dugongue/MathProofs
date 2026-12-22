# Simultaneous subgraph demands of linear total order

All graphs are simple, undirected and labelled. Copies may have extra edges. A correct deterministic adjacency tree is charged one query per distinct pair examined. Write $L$ for the smaller of the numbers of accepting and rejecting graphs forcing **every** pair to be examined. Thus $L\ge1$ implies evasiveness. All cutoffs below are absolute and independent of the choice of patterns. All logarithms with subscript two are binary.

## 1. A common host for simultaneous demands

**Theorem 1.** For every sufficiently large $n$, let $\mathcal F$ be **any** nonempty family of graphs with no isolates, each a nonempty union of disjoint paths and even cycles, each of total order at most $T\le n/1000$. Detecting any member of $\mathcal F$ is evasive. Let $h$ be the minimum over members of their largest component order, $d=\lceil\log_2 h\rceil$, $D=\lceil\log_2(2T)\rceil$ and $b=2^D$. If every demand contains a cycle, let $e$ be the ceiling of the binary logarithm of the minimum, over demands, of their largest cycle order. Otherwise put $e=d$. Every tree satisfies

$$
 L\ \ge\ \left(2^{\binom e2}\right)^{\lfloor n/(2b)\rfloor}.
$$

When $e=d$ the base can be multiplied by the number of binary $(d-1)$-subspaces in dimension $D-1$. In particular one may ask for disjoint cycles of many distinct prescribed even lengths, with arbitrary multiplicities and prescribed paths alongside them. The list itself may vary with the order. The conclusion includes $2^{\Omega((n/T)e^2)}$ full inputs of each answer for $e\ge2$.

For comparison, [Chakrabarti, Khot and Shi](https://doi.org/10.1137/S0097539700382005) treat eventual evasiveness for fixed bipartite patterns, and [Shi, Theorem 1.2](https://hexagonmath.org/pdf/2612.02780v1) treats fixed finite families of general patterns. The point here is uniformity up to linear total order for these component types, including a quantitative count. A disjoint packing demand cannot be inferred just by testing its components separately.

### The orbit estimate

Let $P$ be a finite 2-group acting on the vertices and $g$ a commuting permutation. For an increasing predicate invariant under both, form the orbits of $\langle P,g\rangle$ on pairs. Then

$$
 L\ge\left|\sum_J(-1)^{|J|}\right|,
$$

where $J$ ranges over subsets of these orbits whose union is rejected. No symmetry of the tree is assumed.

Here are details to specify the integer normalization. Use augmented simplicial chains of the complex $K$ of rejected edge sets, grading faces by cardinality and counting the empty face in degree zero if present. Write $\beta$ for total homology dimension. The number of full-query rejections dominates $\beta(K)$ over any field, by the evasive-face argument of [Jonsson](https://doi.org/10.37236/1900). Indeed at a first query the chains of the absent branch are a subcomplex with quotient the shifted chains of the present branch, so the homology exact sequence gives the induction. Constant trees with remaining variables have zero homology, and with no variables the bound follows by inspection. Prune constant nodes and remove repeated queries. Every last-query rejection has a distinct accepting sibling in the pruned tree, giving the same lower bound for both answers in the original tree.

For a group $H$ use $K^H$ for the complex on orbits whose unions are faces. The Smith inequality gives $\beta(K;\mathbb F_2)\ge\beta(K^P;\mathbb F_2)$. For completeness, for an involution $\tau$ use chains $C$ of barycentric subdivision, preserving augmented homology. Stable flags are pointwise fixed, and form the subdivision of the orbit complex. With $W=(1-\tau)C$, the kernel of $1-\tau$ is the direct sum of $W$ and the fixed-flag chains, by pairing the nonfixed flags. The exact sequence onto $W$ therefore gives the bound by cancelling $\beta(W)$ from both sides. Iterate using central subgroups of order two and the quotient action. Boundary ranks over the rationals are at least their ranks modulo two, so $\beta(K^P;\mathbb Q)$ is also bounded by the original total. On the rational chains of $K^P$ take alternating trace of $g$. Stable faces contribute one minus sign per included cycle, by multiplying the orientation sign by the degree sign. Thus the trace equals the displayed sum. The boundary traces cancel between adjacent degrees, and eigenvalues on homology have absolute value one. This proves the estimate. See also [Miller's survey](https://arxiv.org/abs/1306.0110) for the topological framework.

### A uniform partition

For any power of two $b\le n/100$, take $m=\lfloor n/(2b)\rfloor$ blocks of size $b$. The remaining $N=n-mb\ge n/2$ vertices can be partitioned into four or five blocks of **distinct odd prime** sizes each exceeding $n/14$, including one prime congruent to three modulo four, for all large $n$.

We use [Matomäki, Maynard and Shao, Theorem 1.1 and the proof of Theorem 2.1 in §3](https://arxiv.org/abs/1610.02017). Every large odd $u$ is a sum of three primes $u/3+o(u)$, which may be taken distinct. For the last detail their proof with $x=u/3$ chooses any three unit classes modulo the product $W$ of primes through $0.1\log\log x$ whose sum is $u$ modulo $W$, and produces a prime in each prescribed class. At seven take the three residues $1,2,4$ for sum zero and a common nonzero multiple of $1,2,3$ for any other sum. At two use three ones and at every other odd prime take two ones and the remaining residue, switching one of the ones to two if the remaining residue was zero. Combine by the Chinese remainder theorem. By the prime number theorem for the fixed progression three modulo four choose a prime in $(0.15N,0.16N)$, and if $N$ is odd another in $(0.17N,0.18N)$. The odd remainder is larger than $0.66N$. Split it as above. Its three primes are each greater than $0.21N$, so all primes are distinct and satisfy the stated lower bound.

Act by independent binary translations of $\mathbb F_2^D$ on the equal blocks, and simultaneous unit rotations on the prime blocks. The rotations generate all independent rotations by coprimality. Thus every rectangle between blocks is one orbit. Internal orbits correspond to nonzero differences up to sign.

### Two differences pack long cycles

**Packing lemma.** A graph on $\mathbb Z/q$ for an odd prime $q$ containing two distinct nonzero undirected difference classes contains every union of paths and even cycles of total order at most $q/64$ without isolates, for sufficiently large $q$.

Scale one difference to one and use signs to write the other as $a$ between two and $(q-1)/2$. Interchanging the differences if necessary gives $a\ge\sqrt{q-1}$, since the product of the two least absolute ratio representatives is congruent to $\pm1$ and exceeds one. Consecutive intervals of $a$ vertices give grid rows. Pair consecutive full rows into $s=\lfloor q/(2a)\rfloor$ slabs, each a ladder of $a$ columns. Between neighboring slabs corresponding vertices of the adjacent rows are joined vertically. The capacity in columns is $sa\ge q/4$.

Enlarge each path of order $v$ to a cycle of the least even order at least $\max(v,4)$, at most $2v$. Each resulting cycle of order $2w$ needs $w\ge2$ columns. Total demand $W$ in columns is at most $q/64$. For $w>a$ use $\lceil w/a\rceil$ consecutive dedicated slabs, assigning each between two and $a$ columns starting on the left. This is possible for $a\ge4$, since $2\lceil w/a\rceil\le w$. Take the perimeter cycle of each assigned ladder. At each interface delete the first horizontal edge in both facing rows and join their corresponding endpoints vertically. This splices the cycles into one of the prescribed order. Internal slabs use different rows at the two interfaces. Dedicated slabs consume less than $2w$ columns of capacity.

Pack all smaller demands side by side in fresh slabs, closing a slab only when the next demand would overflow it. Each consecutive pair of these slabs has load greater than $a$, so their number is at most $\lceil 2W_{\rm small}/a\rceil$. Together at most $\lceil 2W/a\rceil\le s$ slabs suffice. Delete surplus vertices and edges to recover the paths. This proves the lemma.

### Proof of Theorem 1

Every selected rectangle supplies every demand by bipartition since both sides have at least $T$ vertices. Thus rejection forces every rectangle absent.

In a binary block let $i$ be the dimension spanned by the chosen differences. Each component has $2^i$ vertices. If $i\ge d$, choose $d$ independent differences, giving disjoint copies of a binary $d$-cube. A member attaining $h$ fits inside this block. Allocate each component of order $v$ a subcube of size $2^{\lceil\log_2 v\rceil}$. The sizes sum to at most $2T\le b$. Ordering by decreasing size gives aligned consecutive binary intervals, each a subcube, in coordinates with the chosen directions least significant. A cube has a spanning path by reflected binary order and every even cycle length from four to its order. For the latter start with the square. In dimension $j\ge3$ reuse one half for lengths up to $2^{j-1}$. For length $2^{j-1}+2$ replace one edge of a spanning cycle by a detour through its two translates. For larger even lengths join a spanning cycle in one half to the required residual cycle in the other along corresponding edges, available by edge transitivity.

In each prime block two selected differences suffice by the packing lemma. A single difference supplies a spanning prime cycle. This succeeds if any demand consists solely of paths. Otherwise such a block contains no required even cycle, but it could supply a long path while an even cycle is supplied elsewhere. We must account for that possibility explicitly.


Write $G(D,i)$ for the number of $i$-subspaces in binary dimension $D$. The signed weight of internal choices with span dimension less than $j$, $1\le j\le D$, is

$$
 S(j)=\sum_{i<j}G(D,i)(-1)^i2^{\binom i2}
     =(-1)^{j-1}2^{\binom j2}G(D-1,j-1).
$$

Indeed projection along a line gives $G(D,i)=2^iG(D-1,i)+G(D-1,i-1)$ by counting graphs of linear maps and subspaces containing the line, with out-of-range counts zero. Substitution telescopes to the last expression, including zero when $j=D+1$. This proves the asserted weight per individual span by induction on dimension, since summing over all spans in a fixed nonzero subspace gives zero by toggling one difference. The same recursion modulo two shows that every in-range $G(D,i)$ is odd.

When every prime block is empty, rejection requires and suffices that all binary dimensions be below $d$, since a component of order at least $h$ must fit somewhere. The sum is $S(d)^m$. If there is a pure path demand this finishes the proof. Otherwise suppose at least one prime block selects one difference and none selects more. The prime cycle can supply all paths of any demand simultaneously and supplies no even cycles. The same cube packing argument for the cycles alone gives rejection exactly when all binary dimensions are below $e$. Therefore the total is

$$
 S(d)^m+(Q-1)S(e)^m,\qquad
 Q=\prod_q (1-(q-1)/2).
$$

Here $|Q|>1$. When $e=d$ this yields the stronger bound. When $e<d$, division by $2^{m\binom e2}$ yields an integer. To see it is nonzero we use the parity of $Q$.

Indeed the prime congruent to three modulo four has an even factor in $Q$. After division the first term is even and the second odd, by the binary subspace formula. This proves Theorem 1.

## 2. A uniform quantitative bound for mixed cycle lists

**Theorem 2.** Let $\mathcal L\subseteq\{3,\ldots,n\}$ have minimum $h\le n/1000$ and contain an even length $\ell\le 2^d$ with $d=\lceil\log_2 h\rceil$. There is no restriction on any larger lengths. For all sufficiently large $n$, detection of a cycle with length in $\mathcal L$ satisfies

$$
 L\ge 2^{\binom d2\lfloor n/2^{d+1}\rfloor}.
$$

In particular there is an exponential bound at every fixed even minimum, uniform over all higher lengths. The property need not be preserved by graph homomorphisms.

**Proof.** Use the partition with $b=2^d$. Every rectangle contains the $\ell$-cycle. In a binary block, a proper generated subspace gives components of size at most $2^{d-1}<h$ while full span supplies the $\ell$-cycle by the cube argument. Thus the signed rejection weight is $S(d)$ with $D=d$. On a prime block two differences supply $\ell$ by the packing lemma applied with order $\ell\le 2h$, provided $\ell\le q/64$. For the whole indicated range, where that last inequality might fail, use instead the even pancyclicity theorem of [Alspach, Bendit and Maitland](https://doi.org/10.1002/jgt.21708). The two differences generate a connected abelian Cayley graph of valency four and $q>2h$. A single difference gives only a cycle of order $q$. Hence the prime factor is one if $q\in\mathcal L$ and $1-(q-1)/2$ otherwise. All these factors are nonzero. Since a cycle is connected, rejection with rectangles absent factors over blocks. Multiplication proves the claim.

## 3. An interval of graph predicates controlled by degree and forest packing

**Theorem 3.** Fix integers $k\ge2$, $r\ge1$, possibly depending on $n$, and put

$$
 u=\max\{2(k+1),(r-1)(k+1)^2+1\},\qquad b=2^{\lceil\log_2 u\rceil}.
$$

Assume $b\le n/100$. Let an increasing isomorphism-invariant predicate reject every graph of maximum degree less than $k$ and accept the disjoint union of $r$ specified trees of orders at most $k+1$, padded by isolates. For all sufficiently large $n$,

$$
 L\ge \binom{b-2}{k-1}^{\lfloor n/(2b)\rfloor}.
$$

The predicate may be chosen arbitrarily between these restrictions. In particular this handles the existence of $r$ disjoint $k$-stars and every monotone property implied by this packing and implying one $k$-star. At $r=1$ the bound is exponential in $n$ uniformly over the permitted $k$, since $b<4(k+1)$ and $\binom{b-2}{k-1}\ge 2^{k-1}$.

**Proof.** Use the uniform partition. Each rectangle contains all the trees disjointly by bipartition, since $r(k+1)\le b$. An internal graph of degree at least $k$ admits each individual tree by greedy embedding from its root. The internal graphs are regular and vertex transitive. To avoid a set of $a$ previously used vertices, translate one copy of a tree of order $v$ uniformly at random. Its expected overlap with the used set is $av$ divided by the block order. At each step $av\le(r-1)(k+1)^2<b$, so a disjoint translate exists. Thus a single block of degree at least $k$ suffices. Conversely with rectangles absent and all degrees below $k$ the graph is rejected by hypothesis.

Every binary difference increases degree by one. The signed weight of choices below degree $k$ is $(-1)^{k-1}\binom{b-2}{k-1}$ by the alternating partial binomial identity. Each prime difference pair increases degree by two, giving weight $(-1)^a\binom{(q-3)/2}{a}$ with $a=\lfloor(k-1)/2\rfloor$, nonzero since $q>b$. Multiply the absolute values and apply the orbit estimate.
