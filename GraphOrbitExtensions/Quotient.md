# Removing quasiregular normal subgroups by pair labels

A permutation group $A$ is **quasiregular** if its image on each orbit acts regularly. Equivalently the point stabilizers are normal in $A$. All abelian permutation groups are quasiregular. The group is **2-closed** if the permutations preserving each of its ordered-pair orbits individually are exactly $A$.

We work with graphs, possibly with named vertex colors. The full automorphism group is $K$. Given $A\trianglelefteq K$ by generators, we seek a graph whose full group is $K/A$. In comparisons we restrict to isomorphisms conjugating the two given normal subgroups. For a subgroup defined intrinsically on the two inputs, such as the Fitting subgroup or the full group, this includes every isomorphism. The Fitting subgroup is always 2-closed by [Rank, Section 1](../GraphOrbitLifting/Rank.md).

**Theorem 1.** Suppose $A$ is 2-closed and quasiregular, and its point stabilizers generate a distributive sublattice of the normal subgroup lattice of $A$. There is a deterministic polynomial-time quotient construction as above. The comparisons of the quotient graphs correspond bijectively to original comparisons modulo $A$ on the source. Projection and lifting are polynomial time. Given generators of $K$ one obtains generators of the full quotient group. The distributivity condition is polynomial-time testable on generators.

The pair extension in this theorem is a case of the separability theory of [Hirasaka, Kim and Ponomarenko, Lemma 6.1 and Theorem 6.2](https://arxiv.org/pdf/1801.01328#page=14). Their condition uses the intersections of kernels inside the local groups. Here those kernels are the images of the other stabilizers in the corresponding quotient groups, so our lattice condition implies theirs. We give the direct lifting argument for use with weaker hypotheses in Sections 4–5.

## 1. Pair data and a system of equations

Let $I$ index the orbits, called cells. Pick one origin in each cell $i$, identifying it with $A/H_i$ by the left action, where $H_i$ is its stabilizer. Put
$$
           Q_i=A/H_i,\qquad Q_{ij}=A/(H_iH_j).
$$
With coordinates $aH_i,bH_j$ the label of an ordered pair is the element $a^{-1}b$ modulo $H_iH_j$, tagged by $(i,j)$. This classifies the pair orbits. Indeed translating the first point to the origin leaves a choice of left multiplication by $H_i$ on the second. Every quotient used here has order at most the degree $n$, regardless of the size of $A$. Its tables and quotient maps can be obtained by coset traversal. For permutation group operations see [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf).

Form a structure with cell vertices carrying their colors, and pair-label vertices carrying the adjacency bit and linked to their ordered endpoints. Use distinct roles. Include the ternary relation of occurring triangles
$$
          \big([x,y],[y,z],[x,z]\big)
$$
over all ordered triples of points with repetitions. Every original comparison carrying the given group to its counterpart induces a comparison of these data, independently of origins.

For the converse write a prospective label comparison as $\theta$, identifying the target cell indices with the source ones by its action on cells. Primes denote target quotients. On the internal labels of cell $i$ the triangle rule is exactly multiplication, hence gives an isomorphism $\phi_i:Q_i\to Q'_i$. On mixed labels the rule with two consecutive points in $i$, or two in $j$, gives
$$
        \theta_{ij}(u v w)=\phi_i(u)\theta_{ij}(v)\phi_j(w),
        \qquad u\in Q_i,\quad v\in Q_{ij},\quad w\in Q_j,
$$
where products use the indicated quotient maps. This follows by taking the two triangles in succession. In particular, with $d_{ij}=\theta_{ij}(1)$, realization by point maps is equivalent to finding $x_i\in Q'_i$ satisfying
$$
               x_i^{-1}x_j=d_{ij}\quad\text{in }Q'_{ij}
               \qquad(i,j\in I).                              \tag{1}
$$
Necessity uses the images of the origins. For sufficiency send $u$ in cell $i$ to $x_i\phi_i(u)$. The formula with $v=1$ verifies all pair labels and hence the graph relations. This map conjugates the two groups by 2-closedness, since it carries their complete partitions on ordered pairs onto one another. Two lifts differ on the source by an element fixing every label, hence by $A$.

The triangle on three origins gives
$$
       d_{ij}d_{jk}=d_{ik}
       \quad\bmod H'_iH'_jH'_k,\qquad
       d_{ji}=d_{ij}^{-1},\qquad d_{ii}=1 .                    \tag{2}
$$
These identities hold for any comparison of the data. We will also impose additional relations when (2) alone is insufficient.

## 2. Distributive stabilizers

To solve (1), process the cells in any order. At a new cell $k$ seek a representative of $x_k$ lying in each of the cosets $x_i d_{ik} H'_iH'_k$ for previous $i$, choosing arbitrary lifts in this formula. These cosets meet pairwise by (1) on previous cells and (2). They have a common point. Indeed for normal subgroups $N_i$ in a distributive lattice, the intersection of the first several compatible cosets is a coset of $\bigcap_i N_i$ by induction. To meet a further coset modulo $N$, pairwise compatibility suffices by
$$
                       (\bigcap_i N_i)N=\bigcap_i (N_iN).
$$
Here common points can simply be found by trying the at most $n$ elements of $Q'_k$. This gives every required lift.

All encodings in this chapter are polynomial-size structures with named colors and relations of bounded arity. To obtain simple graphs, add a distinct vertex for each relation tuple, colored by its relation name, joined to its entries by private intermediate vertices colored by slot. Keep types distinct. To erase colors attach paths of lengths $1,2,j+2$ to each vertex with color number $j\ge1$, using joint numbering. These vertices are identified by degree at least three, and all extensions are unique. Consequently the kernel of projection on original automorphisms is exactly $A$, and projection is onto by the lifting argument. It respects composition since it is the action on labels. This also proves the claim about generators.

### Testing the lattice without listing it

Include $1,A$ in the generated lattice. In a finite lattice a join-irreducible means a nonzero element that cannot be written as a join of two strictly smaller elements. In a distributive lattice such an element below a binary join lies below at least one joinand, by intersecting with it. Every element is a join of join-irreducibles below it, by induction. Thus a finite distributive lattice is the lattice of downward closed subsets of its poset of join-irreducibles. The number of join-irreducibles in our case is at most $\log_2|A|$, by taking the chain of prefixes of a linear extension and observing that each strict subgroup increase at least doubles the order.

Adjoin stabilizers one at a time. Starting from $\{1,A\}$, suppose the old lattice has been certified distributive and its join-irreducibles kept. For a new stabilizer $H$ make the candidate family of the old join-irreducibles, $H$, and the intersections of each old join-irreducible with $H$. Every candidate lies in the new lattice. In the distributive case the candidates generate it by joins alone, by distributing intersections over products and using $H\cap H=H$. Intersections here can be computed by taking a point stabilizer in the old subgroup. Remove repetitions and retain just those candidates $J$ for which
$$
                  J^-=\prod_{L<J}L <J,
$$
using the strict lower candidates. Discarding the others does not affect any of these products or the join span, by induction on inclusion. Denote the retained poset by $P$. Its full product is $A$.

Test the equality
$$
                           |A|=\prod_{J\in P}[J:J^-].          \tag{3}
$$
For any linear extension of $P$ the successive product indices are at most the factors on the right because all lower candidates precede $J$. In the distributive case the retained elements are exactly the join-irreducibles, and $J$ meets the preceding product in $J^-$ by distributivity. Thus equality is necessary.

Conversely equality forces every step tight in every linear extension. For each downward closed $S\subseteq P$, its product $A_S$ has order $\prod_{J\in S}[J:J^-]$ by placing it first. Products realize unions, and the normal subgroup product formula now gives
$$
                    |A_S\cap A_T|=|A_{S\cap T}|.
$$
The inclusion implies equality of subgroups. Distinct ideals give distinct products since a strict increase of ideals strictly increases order and intersections are preserved. This proves that the products form a distributive lattice with the retained join-irreducibles. It contains all old generators and $H$, and is contained in the lattice they generate. Thus the test is exact and the induction continues in polynomial time. This finishes Theorem 1. $\square$

## 3. From a quotient to unambiguous comparison

**Corollary 2.** For graphs whose full automorphism group is quasiregular with distributive stabilizers, recognition and comparison have a smart deterministic polynomial-time Turing reduction to rigid graph isomorphism. With exact groups supplied, comparison needs a single rigid pair. The following are equivalent.

1. Rigid graph nonisomorphism has a promise $\mathsf{UP}$ verifier.
2. Comparison on the stated promise belongs to $\mathsf{UP}\cap\mathsf{coUP}$.
3. Recognition, isomorphic pairs in the class, and nonisomorphic pairs in the class all belong to ordinary $\mathsf{UP}\cap\mathsf{coUP}$.

**Proof.** With full groups given, test quasiregularity by checking normality of point stabilizers, then use (3). Apply Theorem 1 with $A=K$ to obtain rigid graphs. Pinning vertices replaces $K$ by an intersection $B$ of point stabilizers. The new point stabilizers are $B\cap H_i$, normal in $B$ and in the original distributive lattice, even when the old cells split. Thus the hypothesis is hereditary under any pins.

Start with all vertices pinned and the trivial group. Having recovered the exact group fixing vertices $1,\ldots,i$, test the possible images $y>i$ of $i$ after releasing the last pin by comparing extra ordered pins $(i,z)$ against $(y,i)$ for every $z>i$, keeping the earlier pins. Both groups are known by taking one more point stabilizer in the recovered group. Both inherit the hypothesis. Every attainable $y$ occurs by taking $z$ to be the preimage of $i$. Recover witnesses on affirmative rigid pairs by fixing point images successively, which keeps queries rigid, and lift them. These witnesses and the known stabilizer generate the new group. Test the hypothesis on this exact group before proceeding. Failure proves failure on the full graph by heredity, so every oracle call is promised even on rejected inputs.

After recognition compare the original pair by Theorem 1. The first assertion in the list provides the negative certificates for this deterministic query transcript. Positive certificates are unique rigid isomorphisms. Induction on the correct prefix gives exactly one accepting certification of the transcript and hence the third assertion. This implies the second by restriction, which implies the first since rigid graphs satisfy the hypothesis. $\square$

## 4. An exactness test for abelian groups

Suppose now $A$ is abelian and 2-closed. We do not impose distributivity. Use additive notation. Write $C^1$ for the direct product of $Q_{ij}$ on unordered pairs of distinct cells, represented by arrays with $v_{ji}=-v_{ij}$ and $v_{ii}=0$. Put
$$
 \begin{aligned}
 B&=\operatorname{im}\left(\prod_i Q_i\to C^1,\quad
                     (x_i)\mapsto(x_j-x_i)_{ij}\right),\\
 Z&=\{v\in C^1:v_{ij}+v_{jk}=v_{ik}
                     \bmod H_i+H_j+H_k\text{ for all }i,j,k\}.
 \end{aligned}
$$
Then $B\le Z$. In a label comparison the induced mixed-label maps are affine, with a common linear part on $Q_{ij}$ induced by $\phi_i,\phi_j$. Indeed the mixed formula of Section 1 shows that both internal maps carry the kernels to the target kernels and agree on the common quotient. The linear parts carry $B$ to $B'$ and $Z$ to $Z'$ by the quotient formulas. The translation vector $d$ belongs to $Z'$ by (2), and (1) is precisely the condition $d\in B'$.

**Proposition 3.** If $B=Z$ the construction of Theorem 1 applies unchanged. More generally fix $k\ge3$. Define $Z_k$ by requiring that on every set $S$ of at most $k$ cells the edge values belong to the corresponding image $B_S$ of the differences map on $S$. The same quotient conclusion holds whenever $Z_k=B$, using polynomially many additional relations.

**Proof.** The first assertion follows directly. For the second include the relations listing the simultaneous labels of all pairs of entries of each ordered tuple of up to $k$ points in distinct cells. These are polynomial in number for fixed $k$. Original maps preserve them. On the tuple of origins of $S$ they require $d|_S$ to belong to $B'_S$. Thus the hypothesis suffices. Conversely every solvable displacement passes these tests. For three cells the only condition is the triangle relation, as one can fix the first point and intersect the two compatible cosets for the last point.

All subgroup equalities, intersections, image tests and lifts here are polynomial-time computations in finite abelian groups. For clarity, the local groups are explicit tables. Give each table the abelian presentation with one generator per element and its addition equations. The specified maps have matrices from the quotient tables. Integer linear systems modulo the relation lattices reduce to ordinary integer systems by auxiliary integer variables. Smith and Hermite forms with transformations give particular solutions and generators for the kernels, and projection gives the needed subgroup generators. See [Kannan and Bachem](https://doi.org/10.1137/0208040). In particular one may test all $Z_k$ constraints at once by adding separate local unknowns for each $S$. $\square$

This applies even when the lattice test fails. For instance a faithful regular cell makes $Z=B$ by taking that cell as origin for all the shifts. Other cells can have stabilizers three distinct lines in an elementary abelian group of rank two, generating a nondistributive lattice.

## 5. Long relations without listing all tuples

There is also a test for some constraints involving arbitrarily many cells. It uses unordered partial sums within small color classes, so it need not name an order of interchangeable terms.

Fix constants $c\ge1$ and $k\ge3$. Let $E$ be the set of unordered pairs of distinct cells. For each prime $p\le n$ take $m_p$ to be the largest power of $p$ at most $n$. Let
$$
  W_p=\{\lambda:C^1\longrightarrow \mathbb Z/m_p\mathbb Z
             \text{ homomorphic},\quad \lambda(B)=0\}.
$$
Write $\lambda_{ij}$ for the character at one edge, with $\lambda_{ji}=-\lambda_{ij}$ under reversal. In particular $\lambda_{ij}(v_{ij})$ does not depend on orienting the edge. Its support consists of the edges with nonzero character. The joint kernel of all these characters on $C^1$ is $B$. Indeed every cyclic primary summand of $C^1/B$ has order at most the corresponding $m_p$, by the exponent bound on $C^1$. A nonzero projection to that summand is detected by embedding it in $\mathbb Z/m_p\mathbb Z$.

For each $p$ select characters as follows. Take all of $W_p$ when its order is at most $n^c$. One can also use the following enlargement, including when that order is too large. For every cell and each radius at most $n$, take the ball in the graph on cells with edges $ij$ for which $p$ divides $|Q_{ij}|$. Take all characters supported inside this ball if that subgroup has order at most $n^c$. Unite the lists and discard duplicates and zero. These tests and enumerations use the same abelian equations as Section 4 plus support restrictions. More generally any polynomial list of edge sets invariant under the label correspondences can be used for these support restrictions.

For a selected character, try each of its edges as a root. Color its support edges by distance from that edge in the line graph of its support, using a separate infinity color. Keep a rooted choice if every fiber has at most $c\log_2(n+2)$ members. We may refine the colors by any polynomial-time named data preserved under label correspondence and character transport. Call a character retained if at least one rooted choice survives. Keep all surviving roots.

**Theorem 4.** The quotient conclusion of Theorem 1 holds for abelian 2-closed $A$ under the polynomial-time test
$$
               Z_k\cap\bigcap_{p,\ \lambda\ \mathrm{retained}}\ker\lambda=B .
                                                               \tag{4}
$$
In particular the criterion has no bound on the length of a relation tested by one retained character or on the number of distinct distance classes.

**Proof.** Use the data through Section 4. Add a vertex per unordered cell pair, linked to its endpoints. Add a vertex for each retained character marked by $p$. For every ordered pair $u,v$ of labels on the same directed cell pair $ij$, record with the character vertex the named value
$$
                         \lambda_{ij}(v-u).
$$
These relations force the character image uniquely by the induced linear parts of the mixed maps. Distinct characters differ at some coordinate. Conversely the linear parts carry the selected and retained families onto their target families since they preserve the subgroup of differences, the quotient orders and the tests defining the families. Rooted choices and their colored edges transport accordingly. Represent each rooted choice by a vertex linked to its character and root edge, and retain the ordered color classes by their names.

For one rooted choice work modulo $m_p$. For each of its ordered classes $D$ make a vertex for every subset $S\subseteq D$, identified by membership links and its class. Attach an unnamed copy of $\mathbb Z/m_p\mathbb Z$ to each subset. Mark zero at the empty subset. For every $e=ij\in D\setminus S$, with both orientations allowed, and every mixed label $u$ on $ij$, record the transitions
$$
         (a,\ u,\ a+\lambda_{ij}(u))
           \qquad (a\in\mathbb Z/m_p\mathbb Z)
$$
from the copy at $S$ to the copy at $S\cup\{e\}$. These are ternary relation tuples. The evaluation uses the chosen origins. In contrast the previous difference relation is independent of origins.


In every copy record the named differences of all ordered pairs of residues, so only translations can act there. A comparison has a translation amount $t_S$ on each copy, with $t_\varnothing=0$. Preservation of the transitions requires exactly
$$
         t_{S\cup\{ij\}}=t_S+\lambda'_{ij}(d_{ij}),
         \qquad
         t_S=\sum_{ij\in S}\lambda'_{ij}(d_{ij}).
$$
The second expression is forced by the first and satisfies it for every order of insertions. Thus the copy at the whole class $D$ has the translation given by the corresponding class sum.

To add the class sums, make one more copy per prefix of the ordered classes, including the empty prefix. Use the same difference relations. For each new class record ordinary addition triples from the preceding prefix copy and the whole-class copy into the new prefix copy. Mark zero at both ends of this sequence. Addition forces the translation of each prefix to be the sum of the earlier class translations up to that prefix. Hence preservation is equivalent to
$$
                                \lambda'(d)=0.
$$
All auxiliary maps, when they exist, are unique. Conversely, if this equation holds the displayed partial sums supply all maps. Each class has at most $(n+2)^c$ subsets and each residue set has at most $n$ elements, so the entire encoding has polynomial size. Different roots of one retained character merely impose the same equation.

Every original comparison has $d\in B'$ and so extends. Every encoded comparison has $d\in Z'_k$ and passes every retained equation in the target. By (4) this implies $d\in B'$, so the abelian equations give a lift. The auxiliary data add no automorphisms acting trivially on the labels. This proves the quotient assertion. $\square$

**Iteration.** One can use any of the quotient criteria at each of a fixed number of successive stages with intrinsically defined normal subgroups and verified hypotheses. The full groups of the successive graphs are given by projecting generators, comparisons lift in reverse order, and a fixed number of polynomial size increases is polynomial. In particular an abelian Fitting subgroup passing (4) can be removed in one stage. The remaining full group is the actual quotient, which may be nontrivial.

When the initial full group is abelian and (4) holds after every individualization, the two-pin argument of Corollary 2 gives a smart reduction to rigid comparison without generators. On that promise isomorphism belongs to $\mathsf{UP}\cap\mathsf{coUP}$ if and only if rigid nonisomorphism has a promise $\mathsf{UP}$ verifier. Rigid graphs qualify since all the coordinate groups are trivial. For this last application (4) after pinning is a hypothesis. No claim of heredity of (4) or of a general solution for arbitrary nilpotent groups is needed.

## 6. An obstruction of unbounded support handled by Theorem 4

Here is an example distinguishing (4) from every fixed $k$ test of Section 4. It uses the local parity construction of [Cai, Fürer and Immerman](https://people.cs.umass.edu/~immerman/pub/opt.pdf) with the incidence bits read directly from the local assignments.

Let $T$ be a simple 3-vertex-connected cubic graph. At each vertex $i$ use a private color class of four points, the even binary assignments to its three incident edges. For an edge $ij$ join two points in the corresponding cells exactly when their bits there sum to a prescribed bit $\epsilon_{ij}$. Use no other edges.

An automorphism permutes each cell and preserves the two-part partition by the bit at each incident edge, because this partition is equality of rows to the adjacent cell. It therefore adds an even assignment at each vertex. The two additions agree on each shared edge. Conversely all these choices are automorphisms. The full group $A$ is the binary cycle space of $T$, of dimension $|E(T)|-|V(T)|+1$. In particular it does not depend on the prescribed bits.

The projection onto any one cell is the full even-assignment space. The joint projection onto any two cells is restricted only by agreement on a shared edge, when there is one. Indeed apply the prescribed local assignments, then correct the remaining vertex parities using edges in the graph with the one or two vertices removed. The total parity to correct is even since each assigned vertex has even parity. The remaining graph is connected, so paths pairing the odd vertices give the correction. Thus the cells are precisely the orbits, and $Q_{ij}$ for distinct cells is binary on edges of $T$ and trivial on nonedges. The base size is at least $\dim(A)/2$ since one cell imposes at most two linear conditions. There is just one component in the prime projection of [Rank, Section 1](../GraphOrbitLifting/Rank.md).

Now $C^1$ is the binary edge space, and $B$ is exactly the even-weight subspace. Each vertex contributes all pairs of incident edges and these generate the even-weight subspace by connectivity of the line graph. Projection of $B$ onto any proper subset of the edges is surjective. Thus for $k<|V(T)|$ we have $Z_k=C^1\ne B$. In contrast, there is just one nonzero character in $W_2$, supported on every edge. Its value on the change of the prescribed bits is the total change in parity, interpreting the nonzero output as $m_2/2$. This is exactly the obstruction to comparison, since (1) in this case asks for the change of bits to belong to $B$.

The character is retained by refining with the endpoint color names. Even without that refinement take $T$ to be the prism on two cycles of length $h\ge4$ with corresponding vertices joined. These graphs are 3-vertex-connected. If two deletions are in one cycle the other remains intact with links to every surviving vertex of the first. Otherwise both remainders are connected with a link between them. Distance classes in the line graph from any root edge have bounded size. Indeed record the cyclic positions of the endpoints of the root edge. For any other edge, let $a$ be the minimum cyclic distance between its endpoint positions and those of the root. The line graph distance is between $a+1$ and $a+2$, since the distance of vertices of the prism is the cyclic distance plus at most one. Each prescribed cyclic distance from the root endpoints has boundedly many positions and each position has boundedly many incident edges. Thus a constant $c$ suffices throughout this family. This example tests the quotient criteria. It makes no complexity lower bound claim for these graphs.
