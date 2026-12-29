# A logarithmic distinguishing threshold for locally integrally equivalent cubic expanders

A graph here is finite, simple and undirected. Write $\operatorname{hom}(D,X)$ for the number of graph homomorphisms and $\operatorname{inj}(D,X)$ for the number of injective graph homomorphisms. For either count the distinguishing threshold of two graphs is the least order of a graph $D$ giving different counts. No colours or roots are supplied.

**Theorem.** For infinitely many $N$ there is a family of at least
$$
 \exp\left(\left(\frac{\log 2}{3}-o(1)\right)
                     \frac{\log N}{\log\log N}\right)
$$
pairwise nonisomorphic asymmetric connected cubic graphs on $N$ vertices. All the families have a common positive lower bound on edge expansion. Within each family the following hold.

1. Every pair has distinguishing threshold $\Theta(\log N)$ for each count, with uniform constants. Even the entire radius-$c\log N$ rooted ball distribution agrees for a fixed $c>0$.
2. The graphs cover one fixed graph. Every solvable subgroup of the common finite monodromy group acts by isomorphic permutation actions on the sheets. Every closed base walk has the same lifted cycle profile in all the covers.
3. For every prime $\ell$ the directed edge maps between sheet modules, including all individual base vertex projections, are simultaneously intertwined by a single invertible matrix over $\mathbf Z_\ell$. These operators are intrinsically specified by the uncoloured graphs. In particular every rectangular matrix of integral noncommutative polynomials in them has the same Smith form throughout a family. This includes all such polynomial matrices in adjacency and the Laplacian. It remains true after pullback along any common finite graph cover of the base, using the new base operators.

We use the local integral condition prime by prime. No simultaneous change of integral basis over $\mathbf Z$ is asserted. The difference between integral, locally integral and rational permutation relations is important here, as in Yifeng Li, *Uniform monic annihilators for integral permutation relations in the Grothendieck ring of varieties* (Hexagon 2612.10928v1, §1). The proof uses the permutation relations themselves. The cubic encoding preserves the whole collection of transport maps around walks, allowing joint fixed points of two walks to detect a difference invisible to all the individual cycle profiles.

## 1. Permutation actions

Use the first $m$ primes $p_i\equiv29\bmod 120$, put $M=\prod p_i$ and set
$$
 G_i=\operatorname{PSL}_2(\mathbf F_{p_i}),\qquad G=\prod G_i .
$$
By [Sutherland, Theorem 3.9 and Proposition 3.1](https://arxiv.org/pdf/2104.01956#page=12), there are two nonconjugate subgroups $H_i^0,H_i^1$ isomorphic to $A_5$ in each $G_i$, with equal fixed point counts on the two associated coset sets at every solvable subgroup. Their coset modules over $\mathbf Z_\ell$ are isomorphic for every $\ell$, since the $\ell$-hypoelementary subgroups are solvable. Passing between left and right actions uses inversion.

Each $H=H_i^b$ is self-normalizing. To see this, its centralizer in the projective group is trivial. The preimage in $\operatorname{SL}_2$ is absolutely irreducible since a triangular projective subgroup would be solvable. A lift of a projective centralizer element commutes with this preimage up to a character into $\{\pm1\}$ trivial on the centre, hence trivial by perfectness of $A_5$. Now apply Schur's lemma. Thus the normalizer embeds in $\operatorname{Aut}(A_5)=S_5$. The outer automorphisms interchange the two classes of elements of order five, represented by $x,x^2$. These are distinguished in the projective group by the eigenvalue ratio up to inversion, since a primitive fifth root is distinct from its square and inverse square. Hence all automorphisms from the normalizer are inner.

For $b\in\{0,1\}^m$ take
$$
 \Omega_b=G/\prod H_i^{b_i},\qquad
 q=|\Omega_b|=\prod_i \frac{p_i(p_i^2-1)}{120}.
$$
These transitive actions have trivial equivariant automorphism groups and are pairwise nonisomorphic by conjugacy of point stabilizers. For a solvable subgroup $K\le G$, the number of $K$-fixed points is the product of the fixed point counts for the projections of $K$, hence independent of $b$. The restrictions are isomorphic as $K$-sets, since the same applies to every subgroup of $K$. Indeed the marks recover transitive multiplicities in decreasing order of stabilizer size, with nonzero diagonal entries. Tensoring the individual local module isomorphisms gives the asserted module equivalence for the $G$-sets.

## 2. Two generators, expansion and word lengths

Act on the sheets by the reductions of
$$
 a=\begin{pmatrix}1&2\\0&1\end{pmatrix},
 \qquad b_*=\begin{pmatrix}1&0\\2&1\end{pmatrix}.
$$
These generate $G$ since powers give arbitrary elementary matrices separately in each factor by the Chinese remainder theorem. Use both directions of each generator. The resulting Cayley graphs of $G$ are uniform expanders. Here are the details for this choice of generators.

In $\operatorname{SL}_2(\mathbf Z)$ the matrices $a,b_*,-I$ generate the kernel $K_2$ of reduction modulo two. In a primitive first column with odd top and even bottom, subtracting the nearest even multiple of the smaller nonzero entry from the larger decreases its absolute value below that of the smaller, since equality would violate parity. Reduction to $(\pm1,0)^t$ proves generation. Apply [Selberg's congruence expansion theorem in Lubotzky, Corollary 2.13](https://arxiv.org/pdf/1105.2389#page=19) to the full group modulo $2M$. If unit mean-zero functions on $G$ became almost invariant under the pair along a sequence, pull them back to the image of $K_2$ modulo $2M$ with normalized counting measure. Reduction onto $G$ kills $-I$, so they are almost invariant under each fixed element of $K_2$. Extend by the same function in each left coset using fixed representatives $r$ modulo two. Left translation by a fixed generator of the full group permutes the copies and translates within them by elements of the finite list $r'^{-1}gr\in K_2$. This gives almost invariant mean-zero unit functions on the full congruence quotients, a contradiction. Here reduction of the full group is onto by elementary generation and the Chinese remainder theorem.

The same gap holds on the four-valent Schreier graphs on $\Omega_b$ by pullback of functions. In particular they have uniform edge expansion by testing centred indicators. Moreover every element of $G$ is a word of length $O(\log |G|)=O(\log q)$ since balls grow by a fixed factor up to half the order in the Cayley graphs.

Conversely any nonempty reduced word $w$ fixing any sheet has length at least $c_0\log q$ for a uniform $c_0>0$ and large $m$. The matrices freely generate projectively over $\mathbf R$. On the real projective line each nonzero power of $a$ takes $|x|<1$ into $|x|>1$ and each nonzero power of $b_*$ does the reverse, giving the usual ping-pong argument. Indeed an alternating word starting and ending in powers of the same generator moves one such domain into the other. Conjugating by a suitable power gives this case when the end generators differ. Thus $w^{30}$ is nonscalar over $\mathbf Z$ by torsion freeness. Yet it becomes scalar modulo every $p_i$, since a point stabilizer has exponent $30$. Some nonzero off-diagonal entry or diagonal difference is divisible by $M$ and bounded in absolute value by $2\cdot3^{30|w|}$ by the maximum row-sum norm. Since $q\le M^3$, the length bound follows.

Thus the four-valent Schreier graphs are simple for large $m$ and have girth $\gg\log q$. We retain their two directed generator labels until the next section.

## 3. A rigid block

Take the circular prism $C_{38}\square K_2$ with two rims, top and bottom. Subdivide four top rim edges once each, choosing their cyclic gaps in edge indices to be $8,9,10,11$. The resulting four vertices of degree two are called ports. Give them distinct roles as outgoing and incoming ports for each generator, fixed once for all. The block $B$ has $80$ vertices.

Every block edge lies in a cycle of length four or five, from a rectangular face of the prism. The distance between distinct ports is at least eight by projection to the rim indices. The block is rigid. Suppressing the degree-two vertices recovers the prism with four marked edges. The rungs are exactly the edges in two squares, since every square uses two adjacent rungs and the rim length exceeds four. The marks specify the top rim. Its dihedral action fixing the set of marks is trivial by the four distinct gaps, and fixing that rim pointwise fixes the other rim as well.

Replace each sheet by $B$ and join each outgoing port to the corresponding incoming port on the generator's image sheet. This gives a connected simple cubic graph $X_b$ of order $N=80q$ covering the single block with its port pairs joined. In either graph, edges between ports added in this step lie on no cycles of length at most five, since any cycle through one contains an internal path between distinct ports. Thus the connected components on the edges in short cycles recover the blocks.

Even a graph embedding of a single block into $X_b$ must send every edge into the internal edges of one block, by the short cycles. Equality of sizes and edge counts forces the whole block isomorphically, and this map is unique given the target block. Consequently the directed labels on the contracted graph are intrinsic. Isomorphisms between the cubic graphs correspond exactly to equivariant bijections of the actions, proving asymmetry and pairwise distinction.

For expansion, consider a set of at most $N/2$ vertices meeting $f$ blocks fully and $h$ partially. Its edge boundary has size at least $h$ by connectedness within each block. Since $f\le q/2$, it is also at least $\delta f-4h$, where $\delta>0$ is the Schreier edge expansion. Together these bounds give a fixed positive multiple of the size of the set.

Finally the prime number theorem in arithmetic progressions gives $\log N=(3+o(1))m\log m$. The $2^m$ choices give the claimed family size.

## 4. The two thresholds

The rooted balls of radius $c\log N$ for sufficiently small fixed $c$ depend only on the position within the root block, since the corresponding contracted balls are directed labelled tree balls by Section 2. Each position occurs $q$ times. The image of any connected test graph of at most this radius in vertices lies in the corresponding ball around the image of any chosen vertex. Therefore homomorphism counts agree for such connected tests and by multiplicativity also for disconnected tests. Equality for injective counts follows by grouping homomorphisms by their kernel partitions and subtracting counts for smaller quotient graphs, discarding loops and merging parallel edges in the loopless case.

For an upper bound take two family members differing at coordinate $i$. Choose two generators of $H_i^{b_i}\cong A_5$, for example a five-cycle and a three-cycle on three consecutive entries of it. Lift them to elements of $G$ trivial in the other coordinates and represent them by words of length $O(\log N)$ by Section 2. Their permutations have a common fixed point on $\Omega_b$ and none on the other set, since containment of this $A_5$ in a conjugate of the other stabilizer in factor $i$ would give equality by order.

Starting at the common fixed point, trace both words as closed labelled paths. In $X_b$ retain the full blocks of all visited sheets and the external edges traversed, with repetitions kept only once. This is an uncoloured graph of order $O(\log N)$ embedding in $X_b$. Any embedding in the other graph would respect the maps on whole blocks by Section 3 and hence the directions and roles of the traversed edges. It would give a common fixed point there, impossible. This proves the injective upper bound. The same partition identity supplies a homomorphism count discrepancy for some graph of at most this order.

## 5. All closed walks and integral matrix tests

Identify the vertices over each vertex of the fixed base graph with the sheets. Each directed edge map on the total vertex module is zero on the other summands and is the identity between sheet copies for an internal edge, or a generator permutation or its inverse for a joining edge. Their products along closed walks give the monodromy, the permutation action of $G$. It is faithful since the individual projective simple groups act nontrivially on their cosets.

Restriction to cyclic subgroups in Section 1 gives identical cycle counts $d_j$ of every length $j$ for each walk permutation $P$. Equivalently the formal orbit series is
$$
 \exp\left(\sum_{k\ge1}|\operatorname{Fix}(P^k)|\,t^k/k\right)
 =\prod_{j\ge1}(1-t^j)^{-d_j}.
$$
Indeed one orbit of length $j$ contributes $j$ fixed points exactly on multiples of $j$, giving the geometric factor upon exponentiation. This recovers the unit-weight single-orbit identity used in [GLn](https://math.mit.edu/~drew/gln/), revision `2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474`, file `AnabelianGeometry/Foundations/LFunctions/PermutationZeta/SingleOrbit.lean`, theorem `weightZeta_indicator_orbit`. Each orbit of length $j$ corresponds to a cycle of lifts on which $j$ traversals return to the starting sheet.

More generally, for any connected test graph mapped to the base, the number of lifts equals the number of sheets fixed by its closed-walk monodromy subgroup. Transport from a root along paths gives this correspondence, with path independence exactly the fixed point condition. Consequently homomorphism counts agree for all test graphs whose components have at most one cycle each, without a size restriction, by summing over the base maps. The same reasoning applies whenever each component of every base map has solvable monodromy image.

Finally, on every sheet copy use the same $\mathbf Z_\ell[G]$-module isomorphism from Section 1. Its direct sum intertwines all directed edge maps and vertex projections simultaneously. The adjacency matrix is the sum of the directed edge maps and the Laplacian is three times the identity minus adjacency. For a rectangular polynomial matrix, taking the appropriate numbers of copies on source and target gives equivalence over $\mathbf Z_\ell$ for each prime. Rank and the valuations of the determinantal divisors therefore agree at all primes, which determines the integral Smith form. Pulling back along any common finite cover merely repeats the sheet copies with the same edge operators between the appropriate copies. The proof is unchanged.
