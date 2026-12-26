# Canonizing multisets of placements by successive projections

This gives an elementary alternative for the local canonization step. It uses the occupied projections and the two-sided action in Section 3.2 of [Graph isomorphism parameterized by rank-width, treewidth and leafage](https://hexagonmath.org/pdf/2612.07401v1). The additional step is to canonize all the descendants before enumerating any motion at their parent. The enumeration then acts on a tuple of placement cosets, even if their stabilizers couple all the coordinates.

## Theorem

Let $D=\prod_{i=1}^m\operatorname{Sym}(B_i)$, where the disjoint blocks have a prescribed order and each has size at most $b$. Use standard numbered copies for output coordinates. Groups are given by generators and permutations act on the left. A placement is a pair $(c,xK)$, where $c$ is a fixed tag, $x\in D$ and $K\le D$. The action sends $xK$ to $gxK$. The subgroup may vary between entries.

Under any given $H\le D$, an ordered tuple or unordered multiset of placements admits a canonical representative and the full coset of elements carrying the input to it in deterministic time
$$
  2^{O(b\log(b+1))} N^{O(1)}
$$
for explicit input length $N$. The ambient group and the tags are fixed in the definition of the orbit problem. The exponent of $N$ is absolute. There is no bound on the number of blocks, on multiplicities written in binary, or on the depth of the projection tree.

## Basic operations

Use ordinary polynomial-time permutation group operations, including point stabilizers, membership, kernels and lifts. For an explicitly small image one can enumerate the image with lifts by traversing its generator graph. The discrepancies between lifts along generator edges generate the kernel by telescoping a word representing a kernel element. Compress subgroup generators by retaining successive generators only when they enlarge the group. This retains at most the logarithm to base two of the ambient group order.

A subgroup of a numbered symmetric group has an unambiguous polynomial-size code. For each point in order, take its orbit under the subgroup fixing earlier points and record the lexicographically first element in that stabilizer taking the point to each attainable image. The elements generate by successive cancellation. Greedy extension of a partial image list in a coset uses orbit tests in point stabilizers and computes each least lift. Encode a coset by its least member and its right subgroup in this convention. In particular, no ordering of an input generator list is visible. Use length-delimited encodings and sort multisets including multiplicities. We may refine every tag by the code of $K$, since $K$ is recoverable from $xK$ and unchanged by left multiplication.

For one placement, choose the lexicographically first element $y$ of $HxK$, using block order followed by a fixed order on permutations of each block. To fix the next block of $y$, retain all pairs
$$
   (h,k)\in H\times K,\qquad h_i x_i=y_i k_i
$$
on the blocks fixed so far. For given $x_i,y_i$, the solutions on block $i$ form a left coset of the subgroup of pairs $(u,v)$ satisfying $u x_i=x_i v$. Hence the maintained set is empty or a coset. Given the current coset, enumerate its projection to the next two copies of the block, of size at most $(b!)^2$, and try the possible next values in order. For the first nonempty restriction take one lifted solution, generate the new right subgroup by differences from that solution to the other lifted solutions and include the entire projection kernel of the current right subgroup. This preserves precisely the solutions, including any dependence on later blocks. At the end project to $H$. The result is all transporters to $yK$. The target is invariant under replacing $x$ by $h_0 xk_0$ with $h_0\in H,k_0\in K$.

For an ordered tuple carry the entire tuple by a winning element for its first entry, then use the stabilizer of the resulting entry in $H$ for the next entry. Continue inside the stabilizer of the whole fixed prefix. The stabilizer at the target is obtained by conjugating the right subgroup of the transporter by a winner. Different winners leave the pending entries in a single orbit of this target stabilizer. Induction proves canonicity and gives all transporters by composing the chosen moves and retaining the last target stabilizer on the left. Fixed data interspersed in the tuple require no action.

## Replacing a canonized object

If an object $A$ has a canonical representative $T$ under $D$, put $L=\operatorname{Stab}_D(T)$. Its descriptor consists of the fixed tag encoding $T$ and the placement
$$
       \{x\in D:xT=A\}=x_0 L .
$$
This is the inverse of the transporter returned by canonization. Within the orbit, the descriptor is injective and equivariant. Thus tuples of already canonized objects can be canonized under any subgroup of $D$ by the ordered operation. To recover an actual object from a moved descriptor, apply any member of the new placement to its tag object. All members give the same result.

## Unordered entries of one tag

First use the full ambient group $D$ and one common $K$. For a prefix $C$ of the blocks write $K_C$ for its projection. Form the tree of distinct occupied projected cosets $x_C K_C$. Each node projects to a unique parent. At the full prefix store the multiplicity. The empty multiset can be handled directly. For a nonempty multiset there are at most $1+mM$ nodes for $M$ distinct entries.

A subtree includes the key at its root, all descendant keys and the multiplicities. Compute a canonical representative and all transporters under $D$ for every subtree, from the leaves upwards. For a node with key $x_C K_C$ first move the key to $K_C$ by any lift of $x_C^{-1}$ and move all child descriptors accordingly. Its residual group is
$$
      G=\{g\in D:g_C\in K_C\}.
$$
All possible normalizations differ by this group. At leaves only the multiplicity remains, so every such normalization wins.

Let $V$ be the next block. Above the normalized key, each possible child key has a representative $(1,z)$ on $C,V$, by right multiplication by an element of the projected subgroup. Its exact identifier is the coset
$$
 zM_0,\qquad M_0=\{k_V:k\in K,\ k_C=1\}\trianglelefteq K_V.
$$
These identifiers form a fixed universe of size at most $b!$, ordered by their least representatives. For $g\in G$ lift $g_C$ to $k\in K$. After the action, right multiplication by the inverse of this lift restores the first coordinate. Thus the induced motion is
$$
                   zM_0\longmapsto g_V z k_V^{-1} M_0 .
$$
Normality and the definition of $M_0$ make this independent of both choices. There are at most $(b!)^2$ motions because a motion is determined by a pair of permutations of $V$. Compute the image, one lift per image element, and the kernel $J$ of this action on the **whole** universe.

For each lift, move the normalized child descriptors and sort the occupied keys in their new positions. The kernel $J$ fixes these positions. Canonize the ordered tuple of child descriptors under $J$ in that order, keeping the full transporter. Record the occupied positions and the resulting actual subtrees in that order, using the fixed serialization above. Minimize this record over the image. For each winning branch compose the kernel transporter with the lift and the initial normalization. The union of the resulting cosets is the full transporter to the chosen tree. Indeed every motion taking the initial parent key to the normalized one lies in some branch, and in that branch taking all children to the specified targets is exactly the ordered problem. Canonicity follows because two normalized inputs in the same $G$-orbit give the same collection of $J$-orbits with their occupied positions. If the winning cosets are $a_i L_i$, their union is a transporter and hence a coset. Represent it by $a_1$ and the subgroup generated by the $L_i$ and all $a_1^{-1}a_i$.

At the root the tree and the multiset determine each other equivariantly by projection and by reading the leaves. The winning tree therefore supplies the required multiset representative and its exact transporter.

## Assembly and bound

Canonize each tag group independently under $D$. In sorted tag order take one descriptor of the entire group per tag and canonize the resulting tuple under the original $H$. This imposes one common motion across all tags, including when $H$ couples different blocks. The same argument covers a single tag with restricted $H$.

Each stored canonical subtree is an actual tree of projected cosets with multiplicities, not a history of the search. Its size is polynomial in the original explicit size. Subtrees may be copied across ancestors at polynomial total expense. A branch at a parent uses only already computed child descriptors and ordered operations. It makes no recursive canonization call on the child. There are polynomially many nodes and, per node, at most $(b!)^2$ branches, each with polynomially many operations using images of size at most $(b!)^2$. These bounds prove the theorem.

The factorial dependence here is for a direct proof. For bounded-orbit canonization of more general combinatorial objects, see Schweitzer and Wiebking, [A unifying method for the design of algorithms canonizing combinatorial objects, Theorem 17](https://arxiv.org/abs/1806.07466).
