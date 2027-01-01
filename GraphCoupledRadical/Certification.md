# Certifying an unnamed orbit partition

Let $X$ be a finite simple graph on $n$ vertices, $G=\operatorname{Aut}X$, and
$S_P=\{g\in G:gP=P\}$ for a partition $P$. Write $\operatorname{Rad}G$ for the largest solvable normal subgroup and $O_p(G)$ for the largest normal $p$-subgroup. A nontrivial partition is neither equality nor the one-cell partition. A group preserving a partition may permute its cells.

The first result excludes false partitions on **every** input satisfying its tests. The second gives a separate promise theorem, allowing arbitrary vertex counts and using a normal $p$-subgroup whose orbits may be smaller than the radical orbits.

## 1. A normalizer argument

Suppose $J\le G$, $W=O_p(J)$ and $N_G(W)\le J$. Then
$$
                       O_p(G)\le W.
$$
Indeed, set $V=O_p(G)$. If $W<VW$, the proper subgroup $W$ of the finite $p$-group $VW$ has a larger normalizer there. This follows by counting fixed cosets in its action on $(VW)/W$ by left multiplication. The number is positive and divisible by $p$. Removing a factor in $W$ from a normalizing element outside $W$ gives $v\in V\setminus W$ normalizing $W$. But $V\cap J$ is a normal $p$-subgroup of $J$, a contradiction.

In particular, this applies to $J=S_P$ whenever $P$ is the partition into $W$-orbits. Still taking $P$ to be the orbit partition of $W$, it also applies if $J$ contains all graph automorphisms preserving $P$ and carrying each local permutation group $W^B$ to its counterpart on the image cell, where $B\in P$. Every normalizer of $W$ has these properties.

## 2. Excluding primitive overgroups

**Lemma.** Suppose $n=p^d>27$ for a prime $p$, and $X$ is neither complete nor empty. Let $P$ be a nontrivial partition. Assume the following conditions on the **full** group $S=S_P$.

1. $S$ is transitive and $P$ is its only nontrivial invariant partition.
2. $H=\operatorname{Rad}S$ has orbits $P$ and acts primitively on every cell.

Then $S=G$. In particular $P$ is the actual radical partition and is unique.

**Proof.** A minimal nonidentity $S$-normal subgroup contained in $H$ is elementary abelian, by solvability and minimality. Its orbits have equal size by transitivity, and their common size is a nontrivial prime power dividing $n$. Hence the prime is $p$. Thus $W=O_p(S)$ is nontrivial. Its orbits refine $P$ since $W\le H$, so they equal $P$ by uniqueness.

If $G>S$, every nontrivial $G$-invariant partition would have to equal $P$, which would give $G=S_P$. Thus $G$ is primitive. The affine case is impossible since the transitive normal translation group would lie in $W$ by Section 1.

Use the classification in [Jones and Sezer, Theorems 1.1 and 6.1 and Section 10](https://arxiv.org/pdf/2402.13672). The vertices can be identified with $\Gamma^a$, with $m=|\Gamma|\ge5$ a power of $p$. The group $G$ permutes the positions and acts by letter bijections in the positions. Its socle contains the independent simple coordinate groups $T_i$ acting transitively on the corresponding alphabets. Their actions are doubly transitive except for the degree $27$ action of $\operatorname{PSp}_4(3)$ of rank three. This description includes almost simple groups with $a=1$. That case is impossible here, since $n>27$ and a doubly transitive graph group forces a complete or empty graph.

The group $S$ is transitive on the positions. Otherwise equality on a nonempty proper orbit of positions and equality on its complement give two different nontrivial invariant partitions. Write $K$ for the kernel of this position action of $S$.

**The intersection with the position kernel.** We claim $D=W\cap K\ne1$. If the intersection is trivial, the normal subgroups $W,K$ of $S$ centralize each other. The position orbits of $W$ have a common size $k\ge p$ since $W$ is normal in $S$ and acts faithfully on the positions in this case. In each such orbit choose a representative position and a letter there. Choose an element of $W$ carrying that position to each other position in the orbit and use its letter map to transport the chosen letter there. This specifies one tuple $x$. For each $u\in K$, the tuple $ux$ is determined by its letters at the representative positions, because $u$ commutes with all the chosen transports. Thus $|Kx|\le m^{a/k}$.

All $K$-orbits have the same size, and the number of them is a power of $p$ dividing $|S/K|$, since $S/K$ is transitive on them. Consequently
$$
 m^{a(1-1/k)}\le |\operatorname{Orb}(K)|\le p^{v_p(a!)}\le p^{a/(p-1)}.
$$
This is impossible. For $p=2$ one has $m\ge8$ and $k\ge2$. For $p\ge3$ already $1-1/p>1/(p-1)$. This proves the claim.

The orbits of $D$ equal $P$ by normality in $S$ and uniqueness. Also $D$ is elementary abelian. Indeed on any cell $B$, its image $D^B$ is a transitive normal $p$-subgroup of the primitive group $H^B$. Its nontrivial center is normal there and hence transitive. A faithful transitive abelian permutation group is regular and is its own centralizer, by evaluation at a point. Thus $D^B$ equals its center. Its subgroup killed by $p$ is again nontrivial, characteristic and transitive, hence the whole regular group. Finally $D$ embeds in the product of these images.

**The letter actions.** Let $D_i$ be the projection of $D$ on position $i$. The image of the position stabilizer $S_i$ on its letters is transitive. Otherwise transport a nonempty proper invariant alphabet subset to all positions by elements of $S$. These subsets are well defined by invariance under $S_i$, and their Cartesian product contradicts transitivity on vertices. The group $D_i$ is normal in this letter action. Its orbits have equal size $t$, common to all positions since $S$ permutes the $D_i$. We have $t>1$ since $D\ne1$.

If $t<m$, the product of the letter orbit partitions is a nontrivial $S$-invariant partition and must equal $P$. Any element fixing all product cells setwise fixes all positions, since the label of each position can vary independently between at least two letter orbits. In particular $H$ fixes the positions. Equality of the first letter within any product cell is then $H$-invariant and nontrivial, since $a>1$ and $t>1$. This contradicts local primitivity.

If $t=m$, put $A=\prod_i D_i$ acting independently. Each $D_i$ preserves every orbit of $T_i$ on ordered pairs of letters. This is immediate in the doubly transitive case. At degree $27$ the local ambient group normalizes $T_i$ and thus permutes its orbitals. The two off-diagonal valencies are distinct, since otherwise both would be $13$, which does not divide the point stabilizer order $25920/27=960$. So both orbitals are preserved. It follows that $A$ preserves every orbital of $\prod_i T_i$ on ordered pairs of vertices, and hence the graph. As $D_i$ is abelian, $A$ centralizes $D$, preserving its orbit partition $P$. Therefore $A\le S$. Conjugation by $S$ transports the coordinate groups $D_i$ among themselves, so $A$ is abelian normal in $S$. Its transitivity contradicts the intransitivity of $H$. This completes the proof. $\square$

For a transitive group given by generators, the unique-partition test is polynomial. For every distinct pair of vertices close the pair under the generators and equivalence. Every nontrivial invariant partition contains one of the resulting nonidentity equivalences. In checking uniqueness of a proposed $P$, also test primitivity on the **set of cells**. Indeed if every proper pair closure equals $P$, any nontrivial invariant partition contains $P$ and induces a partition on the cell set. This last test excludes strict proper coarsenings. Primitivity itself uses just the pair closures.

## 3. A normal $p$-subgroup in arbitrary degree

Fix a prime $p$, positive integer constants $b,c$, and a deterministic polynomial-time rule $E$ producing a simple graph on the cells of a partition. Require equivariance under all isomorphisms of partitioned graphs. For example join cells whose adjacency rectangle is nonconstant. The rule is fixed before the input is given.

Use the exact class $\mathcal E_b$ of [GraphPrimePowerActions](../GraphPrimePowerActions/README.md). Its graphs have prime-power order greater than one and primitive full automorphism group. In the affine case every direct sum decomposition of the translation space permuted by the point stabilizer has at most $b$ summands. There is no such restriction in the non-affine case. We use the stated unambiguous exact-domain procedures for full group recovery and comparison, including an empty answer. In particular an input outside this class has no successful recovery word.

**Promise theorem.** Let $X$ be vertex-transitive with nontrivial intransitive solvable radical. Suppose the following hold with $V=O_p(G)$ and $\Theta=\operatorname{Orb}(V)$.

1. $V\ne1$. Each setwise stabilizer $G_B$ induces a primitive group on its cell $B\in\Theta$.
2. The common cell size $p^r$ satisfies $p^{r^2}\le n^c$.
3. $E(X,\Theta)\in\mathcal E_b$. For the actual induced group $\overline G$ on $\Theta$,
   $$
       [\operatorname{Aut}E(X,\Theta):\overline G]\le n^c .
   $$

Then one successful polynomial-time transcript recovers $G$, its radical and both orbit partitions. On two promised inputs the entire comparison coset, including emptiness, has one successful transcript. Thus comparison on that promise belongs to $\mathsf{UP}\cap\mathsf{coUP}$. With only the source promised, positive comparison with an arbitrary target belongs to promise $\mathsf{UP}$. No generators, coordinates, or partitions are supplied.

Here $n$ itself need not be a prime power. The partition $\Theta$ refines the radical partition, and equality is unnecessary.

### Candidates and local translations

Use polynomial-time permutation group algorithms of [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282) for stabilizer chains, membership, orders and generator reduction. Compute normal $p$-subgroups and radicals by [Kantor and Luks, P16(i) and Section 9](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf), allowing respectively the simple group of order $p$ or all cyclic simple groups of prime order at most $n$.

Guess a transitive subgroup $J\le G$ with a single encoding per subgroup. For each vertex in input order and each possible image, record the lexicographically least element realizing that image while fixing earlier vertices, or a blank when none exists. Check the permutations preserve the graph and recompute this table in the group they generate. Orbits and successive image constraints give the minima. Successive cancellation down the stabilizer chain shows the table generates the group. Use fixed lengths, a fixed blank, and unique padding throughout.

Compute $W=O_p(J)$ and $P=\operatorname{Orb}(W)$. Require $P$ nontrivial, $\operatorname{Rad}J$ intransitive and $J_B$ primitive on each cell. Check the size bound of condition 2. The local group $W^B$ is a transitive normal $p$-subgroup of $J_B^B$. The center argument in Section 2 makes it regular elementary abelian. Denote it by $U_B$. An origin and an ordered basis identify $B$ with $\mathbb F_p^r$, with $U_B$ acting by translations. Choose these deterministically, for example by taking the first origin and greedily taking independent translations in input order. A cell map conjugates its translation group onto the target translation group precisely when it is affine in these coordinates. This follows by subtracting the image of the origin and using conjugation to obtain an additive map.

Let $L$ be the group of graph automorphisms preserving $P$ as a system and carrying every $U_B$ to the corresponding group on the image cell. We have $J\le L$. The verifier will establish $L=J$ exactly.

### Lifts of a fixed cell bijection

Use the same construction for a pair of graphs with the proposed local translations, or for self-comparison. Check sizes and start with one prescribed affine bijection per matched cell times the product of the independent local affine groups on the source. These groups have order at most $p^{r^2+r}\le n^{c+1}$ each.

Impose adjacency on one ordered pair of source cells at a time, including repeated cells. The current solutions, if any, are $fM$ with $M$ fixing each source cell setwise. For the current rectangle restrict $M$ to the union of its endpoint cells. Its image has order at most $n^{2c+2}$. Enumerate that image by generator traversal with lifts in the current $M$, and test each resulting rectangle map. Include the kernel fixing the endpoint cells pointwise when taking preimages. The surviving maps form a coset if nonempty, since the rectangle domain is $M$-invariant. Choose one surviving map and generate the source subgroup by the kernel and the differences from this map to all other surviving representatives. Reduce generators after every step.

This computes exactly the affine lifts that preserve the graph. Taking preimages in the current subgroup retains every dependence already imposed between different cells.

### Testing the whole proposed group

Recover $F=\operatorname{Aut}E(X,P)$ using the exact-domain procedure. Write $I$ for the image of $J$ on $P$. Equivariance gives $I\le F$. Enumerate the cosets $sI$ by breadth-first traversal starting at $I$, multiplying on the left by generators of $F$ and their inverses. Compare cosets by membership in $I$ and reject upon exceeding $n^c$ cosets. This tests the index bound without assuming every quotient automorphism lifts.

For the identity cell map compute the full group of affine lifts by the preceding procedure and require that its generators lie in $J$. For one representative of every other coset require that there be no affine lift. These tests are equivalent to $L=J$ once the index bound passes. Indeed any map in $sI$ lifts if and only if $s$ lifts, by composition with elements of $J$. Lifts of maps in $I$ differ from the known ones by a lift of the identity.

On a promised graph $J=G$ passes. Conversely, on any graph with $V=O_p(G)\ne1$, a passing candidate has $N_G(W)\le L=J$. Section 1 gives $V\le W$. The group $V$ is normal in $J$, and its orbits all have the same nontrivial size by transitivity. On each $B$ its image is a nontrivial normal subgroup of the primitive $J_B^B$, hence transitive. Since $U_B$ is regular and $V^B\le U_B$, we get $V^B=U_B$. Therefore $P=\Theta$, and every element of $G$ transports these local translations by normality of $V$. Thus $G=L=J$. Computing $\operatorname{Rad}J$ now gives the true radical and its possibly coarser orbits.

### Comparisons and counts

For two promised inputs recover both groups and use the exact quotient comparison procedure. For unequal graph orders or unequal cell sizes declare the empty answer. Otherwise, if the quotient comparison is nonempty, write it as $fF$ using the source quotient group. For each of the at most $n^c$ representatives $s$ above test the fixed map $fs$ by rectangle lifting. Every genuine comparison transports $O_p$ and its local translations and therefore occurs over some $fsI$. Composing on the right by source automorphisms reduces its cell map to $fs$. Consequently, if one lift $g$ succeeds the full answer is $gG$ for the recovered source $G$, and if none succeeds the answer is empty.

Only the canonical subgroup tables and the prescribed exact-domain transcripts are guessed. Fix their order and use a deterministic choice whenever a representative is needed. The index bound and the rectangle image bounds count deterministic trials. On a promised input there is exactly one successful word for recovery. On a promised pair there is exactly one successful joint word, retained for isomorphism on a nonempty answer and for nonisomorphism on an empty answer. On the other side each verifier has zero accepting words.

With just the source promised, append a proposed isomorphism and require it to be lexicographically least in its right coset of the recovered source group. The same stabilizer-chain test as for the table leaves one word on isomorphic pairs and none otherwise. These are promise bounds. In particular the proof excluding false guesses uses $O_p(G)\ne1$, and the test of the candidate's own $p$-core alone does not certify that hypothesis.
