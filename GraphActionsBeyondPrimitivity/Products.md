# Recovering the kernel on large primitive blocks

Write $G=\operatorname{Aut}(X)$ for a finite simple graph on $n$ vertices. A block system is an invariant partition. The kernel of its action is the subgroup fixing every block setwise. All logs are binary. The source hypotheses in this chapter are promises. Neither generators nor a partition need be supplied to the isomorphism verifier.

**Theorem 1.** Fix a positive integer $c$. Suppose $G$ is transitive and admits a system of $b\le(\log n)^c$ blocks such that the setwise stabilizer of a block induces a primitive group on that block. Graph isomorphism on this promise has a polynomial-time verifier with at most
$$
                   2^{O(b\log^3(n+2))}
$$
accepting paths on isomorphic pairs, and none on nonisomorphic pairs. The trivial system with just one block is allowed. The proof below also gives bounds for arbitrarily many blocks.

The order of the kernel need not be quasipolynomial, and its individual actions need not be primitive. The block stabilizer can permute coordinate positions even when the kernel cannot. One must handle diagonal actions linking just **some** of the positions of two blocks.

## 1. A deterministic recovery theorem

**Theorem 2.** Given a partition $\mathcal B$ there is a polynomial-time algorithm returning generators of a subgroup of the kernel of the setwise action on $\mathcal B$, with every output permutation directly checked. It returns the full kernel $K$ under the following conditions.

* The partition is $G$-invariant and $G$ acts transitively on vertices.
* The action $P$ of the setwise stabilizer on a block is primitive and has, in some coordinates, the form
$$
 \Omega^j,\qquad \Omega=\binom{[a]}t,\qquad
 A_a^j\le P\le S_a\wr S_j,\qquad a\ge128(t^2+jt),\qquad t,j\ge1.
$$
Here $A_a$ and $S_a$ are the alternating and symmetric groups. The product is the usual product action on tuples, and $j$ is the number of coordinate positions.

The parameters, coordinates and how the actions are linked are unknown. There is no bound on the number of blocks.

Let $B=|\Omega|$. Try all possible $a,t,j\le n$ satisfying the displayed bounds and $B^j$ equal to the block size. A trial uses only lists and group operations of polynomial size as specified below. Discard inconsistent trials, check all output permutations as graph automorphisms preserving every named block, and generate a group from the remaining outputs. The case $K=1$ is automatic. For the proof suppose $K\ne1$ and take the true parameters, transporting coordinates from one block to the others by elements of $G$ for analysis only.

**The common simple factors.** On each block the permutation group on the $j$ positions induced by $P$ is transitive. Otherwise equality of the coordinates in a nonempty proper invariant set of positions would give a nontrivial invariant equivalence on the block. The base $A_a^j$ is the unique minimal normal subgroup of $P$, since its factors are permuted transitively and their product has trivial centralizer within the wreath product. Each projection of $K$ is nontrivial by transitivity on blocks, and normal in $P$. Thus it contains this base.

Let $N$ be the intersection of $K$ with the product of the alternating bases over all blocks. This is normal in $G$. Its projection on each block is the full alternating base. Indeed a trivial projection would make the corresponding image of $K$ a quotient of $K/N$, a subgroup of a product of groups of orders at most $2^j j!<|A_a|$. No such subgroup can have $A_a$ as a composition factor, by filtering the subgroup by successive coordinate kernels. A nontrivial projection must contain the base by normality.

By Scott's subdirect product lemma, $N$ is a direct product of diagonal copies of $A_a$ on disjoint sets of coordinate occurrences. For completeness, project away the last occurrence and apply induction. The kernel in the last simple group is normal there by surjectivity, hence trivial or full. In the full case the last occurrence is independent. In the trivial case the last coordinate is a surjective homomorphism of the previous product onto the simple group. The images of its factors commute and are normal, so exactly one maps onto the group, by an automorphism.

No diagonal copy occurs twice in one block, by the full projection just proved. All twists can be absorbed into choices of letter labels, since automorphisms of $A_a$ for $a\ge7$ are induced by $S_a$ (Dixon and Mortimer, [Permutation Groups, Chapter 8](https://doi.org/10.1007/978-1-4612-0731-3)). Call the simple factors labels and denote by $I_U$ the set of labels occurring on block $U$. Conjugation by $G$ permutes the labels and carries their occurrences to the corresponding occurrences. The pairs $(U,i)$ with $i\in I_U$ form a single orbit. These labels are still hidden from the algorithm.

For any two blocks $U,V$, including $U=V$, the adjacency rectangle has the form
$$
 R_{UV}(x,y)=f_{UV}\big((|x_i\cap y_i|)_{i\in I_U\cap I_V}\big).
$$
Indeed unmatched factors act transitively on their own coordinates, and $A_a$ has the same ordered-pair orbits on $\Omega$ as $S_a$, by a parity correction on a cell cut out by two subsets. Consequently simultaneous symmetric letter permutations for each label preserve all rectangles. Say a rectangle uses a label if the corresponding variable is essential to $f_{UV}$. All intersection sizes in the displayed range are independently attainable. If some occurrence is used in no incident rectangle, all occurrences are unused by transitivity, and all permutations inside each block preserve the graph. In every trial one may directly include the full symmetric groups on blocks if their generators pass. In the rest of the proof assume every occurrence is used.

## 2. What the adjacency rows reveal

For each $U$, use the entire adjacency row on the graph, and on $U$ form the graph $Q_U$ of distinct points at minimum Hamming distance between these rows. We use the [Johnson displacement lemma, Sections 1–4 and 6](../GraphPinsAndAmbiguity/Local.md). Recall its application. A step changes one coordinate by replacing one letter. All steps in $U$ give the same row distance by transitivity on positions and the alternating bases.

For any other move on a set $S$ of positions, average the squared differences over ordered pairs of the given distances and sum over columns. The average equals the distance for the original pair, by the transitivity of $N$ on such pairs. For each column and each choice of the row coordinates outside $S$, the lemma bounds this contribution below by the mean for the single steps in $S$. The column center has size $t$ in shared positions and may be taken empty at positions absent from the column block. Equality holds exactly under the following condition on $S$.

For every incident rectangle, with outside intersection sizes fixed, the function is constant on the values on $S$ other than the all-$t$ vector. Here we extend the function to ignore variables absent on the column side. Thus if even one variable of $S$ is missing, equality requires constancy in the whole set $S$. The same applies to a present but unused variable.

Call a nonempty set with this property admissible. Nonempty subsets of such sets are admissible. Intersecting admissible sets have admissible union. Indeed from any mismatch on the union put a mismatch in their intersection using the set with the initial mismatch, and then reset all other positions in both sets without losing this mismatch. These operations preserve the value. The maximal admissible sets are therefore disjoint, and by transitivity on positions, if present they partition the positions into parts of equal size $h$.

If $t>1$ there cannot be any admissible set. Otherwise each singleton would be admissible in every block. Every simultaneous permutation of the $B$ possible subset values at a given label would then preserve all rectangles, while on one position an arbitrary such permutation need not preserve Johnson adjacency. This contradicts the local upper group. Hence $Q_U=J(a,t)^{\square j}$ in this case.

When $t=1$ all singletons are admissible. Then $Q_U$ is the Cartesian power of the complete graph on $a^h$ symbols, with $j/h$ positions. Indeed a pair minimizes precisely when it changes entries in only one part. The degree $(j/h)(a^h-1)$ determines $h$ since $(a^h-1)/h$ is strictly increasing for positive integer $h$.

Use the polynomial reconstruction in [Section 4 of the same proof](../GraphPinsAndAmbiguity/Local.md) on each $Q_U$. Every recovered Johnson factor for $t>1$ has the correct coordinates up to permuting the letters. In the complete case we initially know only the parts, with completely arbitrary bijections of their $a^h$ symbols. We next remove this ambiguity.

## 3. Separating coordinates inside the parts when $t=1$

Let $S$ be a recovered part at $U$. We have a map from $U$ to its alphabet, described in hidden notation by $x\mapsto x_S$. If any letter in $S$ is used by $R_{UV}$, then every letter in $S$ occurs on $V$ and is used by this rectangle. Furthermore the map
$$
                  \rho_{V,U,S}: V\longrightarrow [a]^S,\qquad y\longmapsto y_S
$$
is available in the recovered alphabet at $U$. For fixed $y$ and fixed other row parts, varying the symbol on $S$ gives either a constant list or a single exceptional value of the symbol where all the letters match. Some list is nonconstant for each $y$, by essential dependence and transitivity on columns. It identifies the unique exception because $a^h>2$. These tests detect usage as well. Include the projection on $U$ itself without any usage test.

For $D\subset I_U$ let $E_{U,D}$ denote equality on $D$ as an equivalence relation on $U$. Initially record equality on each recovered part and on all coordinates, and the universal equivalence. Close these lists under the following operations, testing actual equivalence relations as finite tables. No hidden label is needed.

1. Intersect equivalences on a block, or take the equivalence generated by their union. These yield the relations for the union or intersection, respectively, of the coordinate sets. For the latter, tuples agreeing on the common coordinates admit an intermediate tuple agreeing with the first on one set and the second on the other.

2. Whenever $E_{U,D}$ is known and $D\subseteq S$ for a part $S$, it descends to the alphabet on $S$. The test is containment of the equality-on-$S$ relation in the known relation. Pull the descended equivalence back along every available $\rho_{V,U,S}$, obtaining $E_{V,D}$.

There are at most $2^j\le n$ different such relations on any one block, so the closure takes polynomial time with that cap. The families of coordinate sets it describes are invariant under the action of $G$ on occurrences. Indeed the initial parts are defined by the rectangles and the distance test, and the closure is intrinsic under relabeling of parts and their alphabets.

For each $i\in I_U$ define $D(U,i)$ to be the intersection of the recorded sets containing $i$, which is itself recorded. Its size is constant over all occurrences by transitivity. If $k\in D(U,i)$ then $D(U,k)\subseteq D(U,i)$ and so they are equal. Therefore these minimal sets partition the positions into finer parts. If a rectangle uses $i$, the transfer in both directions gives
$$
                        D(U,i)=D(V,i),
$$
since each minimal set lies inside the original part of its occurrence.

Suppose one of these minimal sets $D$ has size greater than one. Start at its block and follow links between blocks using any of its positions. Every reached block contains this same minimal set, and any such link uses all of $D$. Simultaneously permute the $a^{|D|}$ possible subtuples on $D$ by the same arbitrary permutation in all reached blocks. Any rectangle seeing these positions sees them only through joint equality on the larger original part. This equality is preserved. Rectangles leaving the reached set do not see them at all. Hence these permutations are automorphisms. Some fail to preserve single-coordinate adjacency in the original product, contradicting the upper wreath bound on $P$.

Thus all one-coordinate equalities are recovered. Concretely, take the inclusion-maximal nonuniversal relations in the list. Their classes give a full Cartesian labeling up to independent permutations of the letters at each occurrence. Verify this labeling as a bijection.


## 4. Aligning labels and generating the full kernel

Now each block has a recovered product of $j$ copies of $\binom{[a]}t$ in both cases. For a used occurrence $i$ on the row side of a rectangle, and a fixed column $y$, vary $x_i$ with all other row coordinates fixed. Some such slice is nonconstant for each $y$. Each slice depends on $x_i$ only through intersection size with the subset representing $y_i$ in the row labeling. Testing the $B$ possible centers gives that subset uniquely.

Indeed a nonconstant slice could not use two different centers. It would be invariant under the setwise stabilizers of both centers in $S_a$. The transpositions within the two parts cut out by the first center together with those from the second connect the whole letter set since $a>2t$ and the centers are different. These generate $S_a$. This would force constancy.

The recovered map on the column block depends bijectively on just one column coordinate and so identifies it by direct comparison of the equality relations. Recover the bijection on letters by comparing the families of $t$-sets containing each given letter under this subset map. These families are distinct, and the true map is induced by a letter bijection. Link the two occurrences, checking the bijection. Transport letter labels along spanning trees of the links and check consistency. In the true model the links match identical labels and all identifications agree.

The connected classes of linked occurrences are exactly the diagonal factors. In fact each class is contained in one factor, and the same arbitrary permutation of letters on the class, acting trivially elsewhere, preserves every rectangle by the list of used links. If two classes belonged to the same factor, a nonidentity even permutation on one alone would belong to $K$ and lie in the product of the alternating bases, contradicting the diagonal description of $N$.

Include the simultaneous $S_a$ on each class. Any element of $K$ must normalize $N$, hence permutes the classes. In aligned labels the element acts on each class by the same letter permutation at all its occurrences, with coordinate positions transported to those of the image class. This follows by conjugating the diagonal $A_a$ action, since the centralizer of $A_a$ on letters is trivial. Removing the included letter permutations leaves just position permutations within the blocks.

To find the subgroup of the position permutations, start with the direct product of $S_j$ over the blocks. Impose each rectangle of $X$ separately, including diagonal rectangles, by keeping exactly the position permutations preserving its table. For each step project the current group onto the one or two involved factors. The image has size at most $(j!)^2\le a^{2j}\le n^2$ and can be listed by traversing generators. Keep its elements preserving the rectangle and take the full preimage inside the current group. One can retain a lifting word for each image during traversal, and the kernel is a pointwise stabilizer on the involved positions. These operations and reduction of generators are polynomial by [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). The final subgroup consists exactly of the position permutations preserving $X$. This proves Theorem 2.

## 5. Finding the relevant system inside a certificate

Suppose the source of Theorem 1 is large enough that the promised number of blocks is below $\sqrt n$. Use a fixed computable bound $r$ on that number with $r=(\log n)^{O(1)}$, increasing the exponent to an integer if needed. The remaining finitely many sizes can be treated directly.

Consider a proposed partition $\mathcal R$ of the ordered vertex pairs into orbits of a transitive subgroup $J\le G$. We give checks below ensuring this condition. Every invariant equivalence of $J$ is a union of parts, and conversely. For each off-diagonal part take the equivalence relation it generates. These are invariant. Keep those minimal under inclusion among the nonsingleton equivalences. The list includes every minimal system since any pair in a common block generates an equivalence refining the system.

Require some minimal system $\mathcal C$ with at most $r$ blocks, choosing the first by input order. The action of a block stabilizer of $J$ on its block in $\mathcal C$ is primitive, since any internal invariant partition transports by transitivity to a refinement. Intersection with the true system $\mathcal B$ gives such an internal partition since $J\le G$. A block of $\mathcal C$ has more than $r$ points, so its intersections cannot all be singletons. Thus $\mathcal C$ refines $\mathcal B$. For $J=G$ the given $\mathcal B$ is minimal, so the required test succeeds.

Enumerate the invariant coarsenings of $\mathcal C$ under $J$. On the at most $r$ blocks of $\mathcal C$, the pair orbits are obtained by projecting the parts of $\mathcal R$. Each invariant system on this smaller transitive set is generated as an equivalence by at most $\lfloor\log r\rfloor$ pair orbits. Indeed, start from equality and add an orbit of a pair identified in the desired system but not yet identified, closing under equivalence. At each step the common class size at least doubles by transitivity. Enumeration costs $r^{O(1+\log r)}$ times a polynomial, still polynomial. This step also works up to $r=2^{O(\sqrt{\log n})}$.

For each such coarsening use the deterministic procedure of Theorem 2. Write $D(\mathcal R)$ for the subgroup generated by the outputs. In the large product case the true kernel $K$ is contained in $D(\mathcal R)$ on every successful branch, even if $J$ initially had a finer system.


## 6. Counting the pair partitions instead of all subgroup tables

Here is the general certificate argument. Suppose a deterministic polynomial-time rule on proposed pair partitions discards some proposals and for the rest returns $D(\mathcal R)\le G$. Suppose it does not discard the actual pair orbits of $G$. Assume on every surviving pair partition realized by some $J\le G$ with $D(\mathcal R)\le J$ that $D(\mathcal R)$ contains a common subgroup $L$. Put $Q=[G:L]$. Neither $L$ nor $Q$ is required as input.

Then positive comparison has a verifier with at most $Q^{2k+1}$ accepting paths for $k=\lceil\log(n^2+1)\rceil$. It rejects every negative. Here and throughout we use deterministic polynomial-time permutation group operations and least representatives as in the [pinning proof](../GraphPinsAndAmbiguity/History.md).

On any domain of at most $n^2$ points a group $J$ has $k$ elements generating a subgroup with the same orbits. Indeed if the current partition into subgroup orbits has $s$ cells, a uniform element of $J$ preserves at most $o(J)$ of these cells setwise in expectation, with $o(J)$ the number of $J$-orbits. On each cell $C$ in a $J$-orbit $U$ the probability is at most $|C|/|U|$ by tracking one point. Thus some element, when adjoined, at least halves $s-o(J)$ because every nonpreserved cell joins at least one other. Pad with identities. This is the orbit argument of [Coupled, Section 3](../GraphPinsAndAmbiguity/Coupled.md) on a different domain.

Guess $\mathcal R$ in unique encoding, run the rule, and guess $k$ automorphisms $g_i$ and an isomorphism $f$. Require each to be least in $g_iD(\mathcal R)$ or $fD(\mathcal R)$ respectively. Require that
$$
            J=\langle D(\mathcal R),g_1,\ldots,g_k\rangle
$$
have exactly the proposed pair orbits. Use fixed unique encodings.

For completeness take the true partition, using the observation for the action of $G$ on ordered pairs. Passing to least representatives preserves the generated group together with $D$. For the count, there are at most $Q^{k+1}$ lists per partition. There are at most $Q^k$ possible accepting partitions. For each such $J$, apply the observation again to its pair action. Replace these auxiliary elements by least representatives modulo **$L$**. Together with $L$ they generate a subgroup of $J$ with the very same pair orbits, so this auxiliary list encodes the partition. The fixed common subgroup matters here, since $D$ itself can depend on the guess.

Apply this construction to Section 5, discarding partitions with more than one diagonal orbit or failing its checks. Cap all loops by the displayed polynomial bounds, rejecting malformed data. In Theorem 2's case take $L=K$, so $Q\le b!$. Otherwise [Maróti's primitive order theorem](https://doi.org/10.1016/S0021-8693%2802%2900646-4) and the parameter estimate in [Local, Section 5](../GraphPinsAndAmbiguity/Local.md) give $\log |P|=O(\log^2(n+2))$. Take $L=1$. Here $|G|\le b!\, |P|^b$ by restriction of the kernel. Thus in both cases $\log Q=O(b\log^2(n+2))$, proving Theorem 1.

**Many blocks.** Suppose instead the smallest size of a nonsingleton block of the transitive group $G$ is a specified $m$ (allow the whole vertex set). Require the smallest size in the proposed transitive action to be $m$, testing this from the pair-generated equivalences. Every true block system of that width is minimal under $J$ as well, and thus on the list. Use the outputs of Theorem 2 on all listed systems of width $m$, with no enumeration of coarsenings. For $L$ one may take the group generated by the true kernels of all such systems with large product action as in Theorem 2. The same $Q^{2k+1}$ bound follows. In particular a single such system with quasipolynomial induced group on the blocks suffices.

