# One conjugacy test with the Fitting subgroup supplied

Let $K=\operatorname{Aut}(X)$ for a finite graph. Use $F(K)$ for the Fitting subgroup, the largest normal nilpotent subgroup of $K$. An elementary abelian group is a vector space under its group law. All groups in an input are given by permutation generators.

## Theorem

Fix a rational $0<\delta<1$. The following are equivalent.

1. Graphs with nilpotent full automorphism group form a language in FewP.
2. The promise test below has a FewP verifier.
3. Centrality of a supplied automorphism in the full automorphism group is in FewP.

In item 3 a supplied permutation that is not an automorphism is rejected. One can use plain simple graphs throughout. The equivalence also holds with UP in place of FewP, or with NP throughout.

**Promise test.** The input is a graph on $N$ vertices, a group $F$, an odd prime $q>N^{1-\delta}$, and a basis $e_1,\ldots,e_m$ of an elementary abelian subgroup $E$ of rank at least two. Write $z=e_1 e_2^{-1}$. The following are guaranteed on **both** sides.

* $F=F(K)$ and $E$ is the unique Sylow $q$-subgroup of $K$.
* $F=E\times H_0$ with $q\nmid |H_0|$, and $C_K(E)=F$. The group $K/F$ acts faithfully by permuting the displayed basis. Its members preserve $\{e_1,e_2\}$ setwise.
* The basis permutations have pairwise disjoint supports. $K$ normalizes $\langle z\rangle$ and acts on it by the identity or inversion.

Accept when $K=F$. Reject when **an involution of $K$ interchanges $e_1,e_2$**, and therefore inverts $z$. The latter condition implies $K\ne F$ and $K$ is not nilpotent. The verifier must have between one and polynomially many accepting words on yes instances and zero on no instances. There is no requirement off the promise.

In particular on this promise all of the following are valid single tests for the yes side.

* $N_K(F)=F$.
* $C_K(\langle z\rangle)=K$.
* $e_1$ and $e_2$ are not conjugate in $K$.
* Conjugate elements of $E$ have the same image in $E/\Phi(E)$.

The first uses normality of $F$. The last uses $\Phi(E)=1$. This last test concerns conjugation by all of $K$ on an **abelian** Sylow group. It differs from the condition on nonabelian Sylow groups and conjugators centralizing the other factors in the [one-vertex theorem](../OneVertexKernels/Extension.md).

## 1. One pin per level

We first reduce equality of a supplied nilpotent $A\le G=\operatorname{Aut}(U)$ to a list of comparisons. It is important that when $A<G$ at least one positive comparison has **exact** supplied groups. Other comparisons in that case may give arbitrary answers.

Start with no vertices pinned. At a stage let $A_i,G_i$ be the pointwise stabilizers of the previously selected $i$ vertices. The choices use only $A$. Select an unpinned $x$ of largest $A_i$-orbit size among unpinned vertices, breaking ties by input order. For every unpinned $y$ outside $A_i x$, compare the two copies with all previous pins respected and with $x$ in the first matched to $y$ in the second. Supply $(A_i)_x$ and $(A_i)_y$ respectively. Then pin $x$ and continue. Previously pinned vertices have individual colors. Pins are combined with the old colors, so incompatible colors simply give a negative comparison.

If $A=G$ every comparison is negative with both groups exact. Otherwise choose the largest $i$ with $A_i<G_i$. Such an index exists, and at the next stage $(A_i)_x=(G_i)_x$. By orbit-stabilizer there is $y\in G_i x\setminus A_i x$. For this $y$,

$$
       |(A_i)_x|\le |(A_i)_y|\le |(G_i)_y|
                       = |(G_i)_x|= |(A_i)_x|.
$$

The first inequality is the largest-orbit choice. Consequently the comparison is positive with both groups exact, and every isomorphism of it conjugates the supplied groups. This removes the second pin used to ensure exactness in the [earlier construction](../IsomorphismWithFewWitnesses/Nilpotent.md#finding-one-reliable-discrepancy). Neither the size argument nor the choice of $x$ requires nilpotence. Nilpotence ensures that all supplied groups are nilpotent.

A useful variant chooses the largest orbit inside just one specified invariant color. Its image $y$ must stay in that color, so the proof is unchanged. Colors can be refined anew after each batch of pins, by a fixed deterministic polynomial rule invariant under the full group fixing those pins. The color choice and tie breaking need only be deterministic.

## 2. Put every missing image into one root exchange

Use the [balanced packing construction](../IsomorphismWithFewWitnesses/Nilpotent.md#packing-without-multiplying-witnesses). For clarity, two comparisons $(B,C)$ and $(D,L)$ are replaced by

$$
             \{[B,D],[C,L]\}\quad\text{versus}\quad
             \{[B,L],[C,D]\}.
$$

Brackets denote an ordered pair and braces an unordered pair, implemented with typed roots, distinguishing ordered positions. Enclose each leaf graph under a new root adjacent to all its vertices, with separate colors for the root roles. At higher levels join each new root just to the child roots. Original colors within a comparison are consistent across all copies. Supply on each side the product of the listed groups of the constituent copies, fixing the new roots.

If both comparisons are negative with exact groups, in each unordered pair the two children are inequivalent. The resulting groups are exact, and neither matching of the unordered pairs works. If either comparison has a map conjugating its supplied groups, the result does as well. Use the matching corresponding to that comparison, its map and inverse on the appropriate copies, and the identity maps on copies of the untouched comparison. This works without exactness on the other comparison. Iterate in a balanced binary tree with fixed negative rigid comparisons as padding to a power of two, including for an empty list. The depth is logarithmic and the number of copies is polynomial.

Use the two final rooted graphs as disjoint components of one graph $Z$ with their root roles identical and reserved for just these two roots. Put $J$ equal to the product of the two candidate groups. It is nilpotent and fixes the two roots separately. We have the alternatives

* if $A=G$ then $\operatorname{Aut}(Z)=J$,
* if $A<G$ then an involution in $\operatorname{Aut}(Z)$ normalizing $J$ interchanges the two roots.

For the second assertion use the conjugating map in one direction and its inverse in the other. This is the only root exchange we will need.

## 3. Making a normal subgroup explicit on both sides

An orbital is an orbit on ordered pairs, including loops. The 2-closure $\overline J$ consists of the permutations preserving **each** orbital of $J$ setwise. Since $J$ preserves the colors and adjacency of $Z$, so does $\overline J$. One can compute $\overline J$ in polynomial time by the [2-closure theorem for supersolvable groups](https://arxiv.org/abs/1912.10217), since finite nilpotent groups are supersolvable. A direct proof for nilpotent groups is given in [the direction calculation](Directions.md). It also proves that $\overline J$ is nilpotent.

The orbitals of $\overline J$ are precisely the original orbitals. Enrich $Z$ by adding one vertex for each orbital, all with the same new color, and incidences recording the partition of ordered pairs. For example use one node per ordered pair, attached to its orbital node, with two separately colored position nodes joining it to the respective endpoints. Colors distinguish all the roles. Every allowed vertex permutation extends uniquely. The two distinguished roots still give a distinguished unordered pair of orbital nodes, those for their singleton loops.

Write $B$ for the full group of this enriched graph, acting faithfully on the original vertices of $Z$. Its elements are precisely the members of $\operatorname{Aut}(Z)$ permuting the orbitals as a family. Equivalently

$$
                  B=N_{\operatorname{Aut}(Z)}(\overline J).
$$

Indeed a permutation of the family conjugates the group fixing every class to itself, and every normalizer permutes the orbits on pairs. The kernel on the family is $H_0=\overline J$. At equality $B=H_0=J$. On a wrong table the root exchange still belongs to $B$ since it normalizes $J$, so it permutes its orbitals. In particular $H_0$ is normal whether the table was right or wrong.

## 4. Make the kernel the full Fitting subgroup

Choose a sufficiently large odd prime $q>|Z|$, where $|Z|$ counts the vertices before the orbital nodes were added. At each orbital node attach a private directed $q$-cycle, joining the node to all vertices of the cycle. Use one new color for the cycle vertices. Encode each directed edge by a path with two internal vertices in distinct position colors indicating its direction. The extension on a cycle is determined by one point image and can have any offset. Thus the resulting graph $X$ has group

$$
                K=E\rtimes B,\qquad E=C_q^m,
$$

where $m$ is the number of orbitals. A splitting is obtained by giving all cycles coordinates in $\mathbb Z/q$ and lifting each permutation of cycles with zero offsets. These coordinates are for specifying permutations, not graph colors. Let $e_i$ be the rotation by one in the $i$th cycle, including its induced map on the edge paths. Order the cycles so the two root loop orbitals come first. The $e_i$ have disjoint supports. Conjugation by $K$ permutes them according to the action of $B$ on orbitals.

As $B$ acts faithfully on the original vertices, $q\nmid |B|$. Hence $E$ is the unique Sylow $q$-subgroup. By the kernel calculation,

$$
                     C_K(E)=E\times H_0=F.
$$

This is normal and nilpotent. Here is a direct verification that it contains every normal nilpotent subgroup $D$ of $K$. All the Sylow factors of $D$ are characteristic in $D$ and therefore normal in $K$. Its $q$-factor is in the abelian group $E$. Each other Sylow factor commutes with $E$ since the commutator of two normal subgroups lies in their intersection and the orders are coprime. Thus $D\le C_K(E)$ as claimed. This identifies $F(K)$ without having to find $B$.

When $A=G$ the group $K$ equals $F$. Otherwise the zero-offset lift of the root exchange is an involution interchanging $e_1$ and $e_2$. Every member of $K$ preserves this pair setwise, so $z=e_1e_2^{-1}$ is taken only to itself or its inverse. Its inverse is distinct because $q$ is odd.

### Size and removal of colors

To obtain a plain graph, number the colors by consecutive positive integers. At each vertex of color $j$ attach three private paths of lengths $1,2,3+j$. Exactly the old vertices have degree at least three. Removing them leaves the paths, so their lengths encode colors and every extension is unique. The new vertices on such paths simply follow their owners. Disjoint supports of the rotations, their conjugation action and all group statements are preserved.

The number of colors before this last step is independent of $q$. Therefore for some explicitly computable integer $M\ge 2$, polynomial in the original input size and at least $|Z|$, the final vertex count satisfies $N\le Mq$. For example multiply the number of vertices of the enriched graph plus $3m$ by the maximum number of vertices used to encode a single color, including its owner, and add $|Z|+2$. Choose an integer $a>\max(1,(1-\delta)/\delta)$ and a prime $M^a<q<2M^a$ by Bertrand's postulate. Trial division suffices for this polynomial range. Then $q^\delta>M^{1-\delta}$ and $q>N^{1-\delta}$, as required.

## 5. Ambiguity and the converse

To use item 2 for nilpotence recognition, guess the [unique canonical table](../NilpotentGroupRecognition/Recognition.md#the-table-and-its-cost) of a nilpotent subgroup $A$ of the input group $G$. Verify the encoding and subgroup properties, then perform the entire deterministic construction, with fixed choices and the first eligible prime. Use **one** promise verifier word. A proper subgroup always produces a no instance. If $G$ is nilpotent exactly one table can succeed and its test is on the promised yes side. This proves item 1 with the required word count. Item 3 supplies item 2 by testing $z$.

For the implication from item 1 to item 3, use the [earlier equivalence with adaptive GI computations](../IsomorphismWithFewWitnesses/Nilpotent.md#one-test-for-fullness). Centrality can be tested with polynomially many GI queries. For instance for a supplied permutation $z$, first verify it preserves the graph. A counterexample to commutation is an automorphism $g$ and a point $v$ with $g(zv)\ne z(gv)$. Try all ordered image pairs for $(v,zv)$ with this inequality using pinned graph isomorphism. The equivalence gives the FewP assertion, or its UP version. With unrestricted witness multiplicity the same proof of the earlier equivalence works in NP, since its packing and exactness arguments do not use the multiplicity bound for soundness or completeness.

In particular the promised test can be replaced by the **total** language of nonconjugate pairs of supplied graph automorphisms. Item 1 suffices for that language by GI with the two directed permutation relations added to the graphs, and applying it to $e_1,e_2$ suffices for item 2. All constructions here are reductions. No FewP test for the general inversion question is established.
