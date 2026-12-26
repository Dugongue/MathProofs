# Polynomial canonization of binary algebras from their arrow quivers

Let $A$ be a finite-dimensional associative unital algebra over $\mathbb F_2$ given by structure constants. Suppose it is split basic, so $A/J$ is a product of copies of $\mathbb F_2$ for the radical $J$. The intrinsic arrow quiver has one vertex for each factor and arrow space
$$
Q_{ij}=e_i(J/J^2)e_j
$$
for each ordered pair, using the coordinate idempotents of the quotient. We use the direction $i\to j$. Assume $\dim Q_{ij}\le1$, including loops. Thus an occupied arrow space has a **unique** nonzero vector.

**Theorem 1.** If the underlying simple undirected arrow graph has maximum degree at most three, a canonical multiplication table, an isomorphism to that table and generators of the full algebra automorphism group are obtainable in deterministic polynomial bit time. No restriction is imposed on the ranks of radical products, the radical length, the number of indistinguishable simple factors, or the dimensions of the spaces $e_iJe_j$.

The degree hypothesis can be replaced by either of the following, independently on each weak component.

1. There is a vertex from which every vertex is reachable by a directed path and every vertex has at most two outgoing neighbors other than itself. Incoming degrees can be arbitrarily large.
2. A bounded ordered tuple of vertices suffices for the closure test of Section 1. The exponent in this case is polynomial with an additive dependence on the tuple length.

We use the rooted $2$-group idea of [Luks, Isomorphism of graphs of bounded valence can be tested in polynomial time](https://www.sciencedirect.com/science/article/pii/0022000082900095). The algebraic step keeps that group coupled to a triangular action on **all** powers of the radical. Canonizing the quiver without retaining its possible movements would lose information about the algebra.

## 1. A closure test for arbitrary directed graphs

Use any intrinsic initial vertex colors, or one color. Start with an ordered tuple of distinct marked vertices, the initial set $S$. For every outside vertex record its color, loop bit and the two binary incidence vectors giving directed adjacency to and from $S$. Simultaneously adjoin all classes of equal records having size at most two. Repeat until no change. The test passes if all vertices enter.

In a connected graph of degree at most three with at least two vertices, mark the endpoints of an edge in order. Every marked vertex then has an already present neighbor and hence at most two neighbors outside. This remains true for each new adjacent vertex. Vertices added without any adjacent predecessor may not have this property, so for this case use the following equivalent sufficient variant of the test. Adjoin **only** classes of size at most two with at least one adjacent predecessor. All vertices reached in this variant have a neighbor in the growing set. Each outside neighbor of a present vertex lies in a class of size at most two, so connectedness proves success. The unrestricted test is at least as strong, since adding extra vertices can only refine remaining classes and reduce their sizes. A singleton is immediate.

For directed reachability use one root. All outside out-neighbors of each present vertex lie in classes of size at most two. This proves success under the first alternative. More generally one may try all ordered tuples of size at most $k$ in each component and use just the passing tuples. If a passing tuple exists, the search takes at most $(k+1)n^k$ trials on $n$ vertices, with a polynomial cost per trial. Taking $k=2$ covers both special cases.

**Lemma 2.** A quiver with a specified passing tuple admits deterministic polynomial-time canonical labeling and generators of its tuple-fixing automorphism group. This group is a $2$-group.

*Proof.* During closure keep a canonical numbered copy of the induced quiver on $S$ with the chosen tuple and the insertion rounds marked. Keep a labeling and the whole automorphism group $P$ of this copy with these marks. Initially the tuple order fixes every point. The induction uses the following fact about a permutation $2$-group on $S$.

A colored multiset of ordered pairs of subsets of $S$ can be canonized under $P$, with a witness and full stabilizer, in polynomial time. Write each pair as a vector $v$ of length $m=2|S|$ over $\mathbb F_2$ and append a constant first coordinate to form $\widehat v=(1,v)$. Separate colors and bits of multiplicity. For each bit use the tensor
$$
\sum_{v\text{ having this bit}}\widehat v^{\otimes m}.
$$
At $m=0$ the corresponding tensor is a scalar. Each has a polynomial-size binary tree network, since a pure tensor has bond dimension one and sums use direct sums of bonds. The encoding is injective. Its entries include all sums of square-free monomials in the $m$ coordinates, padding with the constant coordinate. These determine the indicator at each vector because the products of factors $x_i$ and $1+x_i$ include every point indicator. The proof of injectivity needs no expansion. The action permutes the two copies of $S$ simultaneously and fixes the constant. Apply [canonization under a common defining-characteristic group](../UnipotentTensorBehaviors/README.md) to these compressed tensors under $P$. Apply its witnessing permutation to the original multiset to read off the normalized records. The stabilizer is exact by injectivity.

Apply this operation to the new records, retaining their multiplicities. Fix their normalized order by sorting the distinct records and numbering the one or two members of each consecutively. All extensions respecting the previous data and the incidence to $S$ form a group on the normalized copy. Lift each residual generator on $S$ by matching equal positions inside the corresponding classes. Include the transpositions within every size-two class. These generate the whole group since the kernel is exactly the independent class permutations. The group is an extension of a $2$-group by a $2$-group. Finally canonize the directed adjacency matrix among the newly inserted vertices under this group, by the same tensor result on the permutation representation of the enlarged set. Retain the entire stabilizer. The preceding data remain fixed. Every arbitrary labeling of a class before the last step differs by an allowed swap, proving canonicity.

The insertion rounds are invariant under every tuple-preserving automorphism. The final group is consequently the full tuple-fixing group without any extra constraint. All tensor lists, generators and rounds have polynomial size. $\square$

## 2. Reducing the algebra to the radical with a coupled action

The following split basic reduction is included to explain why fixing a set of idempotents is legitimate. Compare [radical corner canonization, Sections 2 and 5](../RadicalCornerCanonization/README.md).

On the dual space find simultaneous eigenspaces of precomposition by left multiplication by each basis element. Repeatedly intersect with the zero and one eigenspaces and omit zero results. The surviving spaces at each stage form a direct sum, so there are at most $\dim A$ of them. A nonzero simultaneous eigenfunctional $v$ satisfies $v(xy)=\lambda(x)v(y)$ for a linear $\lambda$. Setting $y=1$ shows that $v(1)\ne0$ and $v/v(1)=\lambda$ is a multiplicative character. Conversely every character appears. The characters are the coordinate maps of the split quotient since they kill the nilpotent radical. They give its quotient map and kernel by linear algebra.

Lift the coordinate idempotents to a complete orthogonal family. For an element reducing to an idempotent, repeated squaring makes it idempotent, since the successive errors are powers of the original error in the nilpotent ideal. Continue inside complementary corners and take the remaining identity last. For any two such systems over identical quotient coordinates the element $\sum_i e'_i e_i$ reduces to one and satisfies $te_i=e'_i t$, where $t$ denotes that sum. It is a unit in $1+J$. Thus any isomorphism can be corrected by an inner map to carry the chosen systems onto each other in the prescribed vertex correspondence.

Let $C$ be the vector space with the lifted idempotents as basis. In $A=C\oplus J$ it suffices to store multiplication on $J$ and the two actions $C\times J\to J$ and $J\times C\to J$. Multiplication on $C$ is fixed coordinatewise. The arrows, with their unique nonzero vectors, give a basis of $J/J^2$. In the numbering supplied by Lemma 2 a tuple-fixing quiver permutation $\pi$ acts on $C$ by its permutation matrix and on $J/J^2$ by the corresponding permutation of arrows. **Both movements must use the same $\pi$.**

## 3. Polynomial time on the entire radical

**Lemma 3.** Given the marked canonical quiver and the group $P$ from Lemma 2, the multiplication and two actions of Section 2 can be canonized in polynomial time under isomorphisms preserving the chosen idempotent systems and the marked vertices. One obtains the full group of these symmetries.

*Proof.* In the arrow space choose a common basis making $P$ upper unitriangular. This is deterministic from the concrete permutation group. A nonzero quotient module has a nonzero fixed vector, by counting vector orbits modulo two. Solve the common fixed equations and take the first vector in a reduced basis of solutions, then repeat in the quotient with deterministic lifts. If the arrow space vanishes, nilpotence implies $J=0$ and only the quiver data remain.

Lift the resulting ordered arrow-space basis arbitrarily to $J$. Use the selected product basis of [nilpotent word canonization](../NilpotentWordCanonization/README.md), Lemma 2. In the present associative case it has the following short description. The powers $J^a$ are spanned by words of length at least $a$ in the lifts, since replacement of a radical element by its expression modulo $J^2$ leaves an error in strictly higher degree. In $J^a/J^{a+1}$ take the first independent words of length $a$ in lexicographic order. Use their actual evaluations in $J$, placing the lists in decreasing degree. To compute the next list it suffices to append each generator to the previous selected words. A discarded prefix is a combination of earlier prefixes modulo the next power, so after appending the same suffix it cannot be first independent. There are at most $\dim J$ nonzero powers and each retained list has polynomial size.

Under a permitted isomorphism a lifted generator changes by earlier generators plus an error of degree at least two, with unit diagonal in the chosen quotient bases. Substitution in a word gives that word plus earlier words of the same length and terms of greater length. The selected positions therefore agree under isomorphisms, and the induced map on the full selected basis is upper unitriangular. The final coordinates are exactly the lifted arrow-space basis.

Act on $C\oplus J$ by the following group. On $C$ use $\pi\in P$. On $J$ use every upper unitriangular matrix whose last diagonal block is the arrow action of that same $\pi$ in the chosen quotient basis. Generate this group by the paired block lifts of the generators of $P$ and elementary shears on $J$ having trivial last diagonal block. The kernel over $P$ is unitriangular and the whole group is a $2$-group. The group is given by polynomially many generators, reducing the permutation generator list by ordinary membership tests if needed.

Canonize the three tensors simultaneously by [the defining-characteristic theorem](../UnipotentTensorBehaviors/README.md). Its witnesses are movements in this group. Every permitted isomorphism between normalized inputs lies in the modeled group by the preceding word argument. Conversely any group movement carrying the three tensors preserves multiplication on $C$ as well, hence is a genuine algebra isomorphism. The common quotient action is essential to the forward implication. This proves the lemma. $\square$

## 4. Removing the marks and recovering all automorphisms

Suppose first that the quiver is weakly connected. For each passing tuple use as key the canonical marked quiver and the normalized algebra data of Lemma 3. Minimize this pair. Equivalent inputs have the same keys up to permutation of the trials, by the inner correction of Section 2 and the two lemmas. The multiplication table from a minimum trial belongs to the original isomorphism class. The marked quiver may be forgotten after selection.

Each winning trial gives the whole coset of maps to the chosen output carrying the chosen idempotent systems onto each other and respecting the trial marks. Every system-preserving isomorphism to that output pulls its marks back to a passing tuple, so these cosets exhaust such maps. Translate by one winner to get the group, taking generators of the individual subgroups and the translated representatives. Adjoin conjugations by generators of $1+J$. Use $1+x$ for lifts of basis vectors of $J^a/J^{a+1}$ for every $a\ge1$. These generate by cancellation in successive quotients, where multiplication reduces to addition. The correction argument now gives the full automorphism group.

Finally no nonzero corner can cross two weak components. Indeed $J^a/J^{a+1}$ is spanned by products of arrows of length $a$, and the idempotents require consecutive endpoints to match. A crossing corner therefore vanishes in every successive quotient and hence is zero. The algebra is a direct product on its weak components. Sort the canonical copies of these factors. In addition to the individual automorphism groups use adjacent swaps of identical copies in this order, transported back by the witnesses. Any algebra isomorphism permutes the weak components of the intrinsic quiver and hence these direct factors, proving completeness. Tuple enumeration is performed per connected component, with no Cartesian product of such choices. This proves Theorem 1. $\square$

The binary field enters twice. It makes a nonzero arrow vector intrinsic in each line, and it puts the class swaps in the defining characteristic of the linear actions. Degree-three support alone does not give either of these two features over a general field.
