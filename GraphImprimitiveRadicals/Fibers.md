# From coupled fibers to an explicit quotient table

Here the initial partition is given by a fixed deterministic polynomial-time rule preserved by graph isomorphisms. It can be computed from the graph alone. The conclusion will use a **separate** primitive comparison result only for a specified quotient. The hidden-chain results elsewhere in this package do not use this input.

Fix constants $a,d,m\ge1$. Require at least two fibers, each of size at least two and either of size at most $m$ or inducing a simple cycle. This gives explicit lists of every individual fiber comparison in polynomial time, by permutations for small fibers and by an image of a vertex and an incident edge for cycles. The bounds below are independent of the cycle lengths.

## 1. Passing a bounded tuple test is sufficient

Choose a nonempty set $A$ of at most $a$ fibers, called anchors. For each other fiber $C$ let $K_C$ be the group of automorphisms of $X[C]$ preserving the neighborhood of every anchor vertex in $C$. On the fibers outside $A$ join two distinct ones $C,D$ if their edge rectangle is not invariant under $K_C\times K_D$. Require that **some** $A$ gives connected components of size at most $d$. This is a polynomial-time check. Use any such source choice deterministically. No matching of distinguished anchors is part of the input.

A finite group has coset Helly number at most $h$ if any family of subgroup cosets with empty intersection has an already empty subfamily of at most $h$ members. Fix
$$
          b=\max(4,m!),\qquad h=b^a,\qquad l=\max(3,a+2dh).
$$
For the group $U$ on the union of anchors preserving their names and their induced graph, the coset Helly number is at most $h$. Indeed each small fiber group has order at most $m!$, which bounds its Helly number by excluding the individual elements. Cycle groups are dihedral, so have bound four by the cyclic bound two and the normal extension inequality of [Domokos and Szabó, Corollary 2.3 and Lemma 2.4](https://arxiv.org/pdf/0911.0404#page=3). The extension inequality also bounds a direct product by the product of the bounds. A subgroup inherits the bound since each coset in it is a coset of the same subgroup in the ambient group. Apply this to $U$ in the product of the individual groups.

On the set of fibers form a table of colors on ordered tuples of distinct fibers of lengths one through $l$. A color is the isomorphism type of the graph on their union with those fibers individually named in tuple order. Use a separate default for repeated entries. Equalities of colors are decidable by trying the individual maps, polynomially many for a constant number of fibers. Assign names by first occurrence, working jointly for two inputs. Only equality of the resulting labels matters.

**Theorem 6.** Every bijection of fiber sets preserving this table lifts to a graph comparison. The converse holds for every graph comparison by the partition rule. For a prescribed fiber map one can decide liftability and compute all lifts as a coset in deterministic polynomial time.

**Proof.** Fix a proposed map. Test for a comparison on the anchors with the prescribed images. If one exists, the set of all such maps is a coset over $U$. For every one or two whole components of the graph outside the anchors defined above, require the anchor map to extend to their union with the anchors, respecting all prescribed fiber images. The possible restrictions are empty or a coset over a subgroup of $U$, by projecting the named comparison coset. All these lists can be computed directly. Check also the case with no outside components.

If their intersection is empty, some at most $h$ conditions already fail together, using any one anchor comparison to identify the ambient coset with $U$. Thus the named comparison on the anchors and the union of the corresponding components fails. This is witnessed on at most $a+2dh$ fibers. Table preservation excludes it and also excludes failure on the anchors alone.

Choose any common anchor comparison. For each component choose one matching extension. On any two components there exists a joint extension with that anchor comparison. On each of their fibers $C$, the chosen extension differs from this joint one by precomposition with a member of $K_C$. Between components all rectangles are invariant under these independent changes by construction. Thus all chosen maps work together. The same argument is an explicit decision and search procedure even without prior table preservation.

For completeness, for the identity fiber assignment and identity on anchors, the kernel is the product of the named component groups fixing the anchors pointwise, restricted to those components. The same rectangle argument proves independence. For every surviving anchor permutation include one simultaneous extension. Together these generate the full fiberwise kernel. Any one comparison lifting a prescribed bijection times this kernel gives all lifts. This proves the theorem. $\square$

The condition includes the case where columns into the anchors distinguish all vertices of each other fiber. It also allows ambiguous columns and genuinely coupled choices on different fibers.

## 2. Arbitrarily many further quotients without arity growth

Use an explicit table of arity at most $l$ with $l\ge3$. Choose a further partition by an invariant polynomial rule. Require that the rule commute with renaming the colors of each relation, and use only the table itself. For simplicity assume each new fiber has between two and a fixed number of points. Form the next table in exactly the same way, taking induced **tables** with the fibers named, still on at most $l$ fibers at a time. For a fiber $C$ let $I_C$ be its induced-table automorphism group, and let $L_C\le I_C$ consist of maps extending by the identity on all other points to an automorphism of the current table.

Require both of the following, verifiable by enumeration on bounded sets and testing original table entries.

* On each union of at most $l$ fibers, its named automorphism group projects onto $I_C$ for each constituent $C$.
* On any two distinct fibers $B,C$, every named automorphism of their union fixing $B$ pointwise acts on $C$ by a member of $L_C$.

**Lemma 7.** Theorem 6's exact lifting conclusion holds at each such step.

Fix a table comparison on the new points. Choose any comparison on one fiber $B$ and extend to each other fiber $C$ using a named pair comparison. It can be aligned on $B$ by precomposing with a named source automorphism, by surjectivity. Every pair of these choices works together. Indeed use a named triple comparison aligned on $B$. On each other fiber it differs from our choice by a source element of $L_C$ by the second condition, and these changes can be applied independently.

Now consider any set of at most $l$ fibers, even one disjoint from $B$. Align a witnessing comparison at **one of its own fibers**. Pair consistency just proved and the second condition show that the choices on the other fibers differ only by independent supported maps. Hence the chosen maps preserve every such restriction, proving that they lift the comparison on all tuples. For the kernel take lifts of generators of $I_B$ and all supported groups $L_C$ off $B$. They suffice by the two-fiber test after canceling the restriction to $B$.

Along a hierarchy of these steps pass a representative and generators down one level at a time, adjoining the kernel and compressing generators. The arity stays fixed. The depth is at most logarithmic, and a new table is built from the preceding explicit table by direct comparison of bounded unions. No iterated expansion of previous descriptions is needed. The rules, including the stopping rule, must respect isomorphisms and color renaming. On a pair use shared names at each level. When the hierarchy lengths or required profiles disagree there is no comparison.

## 3. Precisely what is used at the primitive level

**Theorem 8, promise version.** Apply Section 1 and optionally any number of steps of Section 2. Suppose the full group of the final colored table is primitive affine $V\rtimes K$ on $p^e$ points, with $V$ the regular elementary abelian group and $K$ irreducible. For a fixed integer $b_0$ suppose every decomposition of $V$ into nonzero subspaces permuted by $K$ has at most $b_0$ summands.

Use as a separate input [GraphPrimePowerActions, Bounded](../GraphPrimePowerActions/Bounded.md), in its explicit fixed-arity table version. Under exactly the preceding hypotheses this gives unambiguous full group recovery, and on a pair with both promises, unambiguous comparison including emptiness. There is no invocation on a pointed or individually colored auxiliary instance whose group may have lost primitivity. The table on the quotient has full group exactly the action induced from the original graph, by the preceding lifting proofs. It can have arbitrarily many points.

Consequently the original graph has one recovery word, and on two promised graphs GI is in promise $\mathsf{UP}\cap\mathsf{coUP}$. Lift generators and representatives as above. Every quotient comparison lifts, so emptiness is preserved. The deterministic preliminary checks introduce no choices of words. This applies to imprimitive graphs with transitive solvable radical satisfying these conditions. The reduction itself does not require the radical hypothesis.

## 4. Ordinary languages via a graph on the final parts

There is a distinct version using a graph $Y$ computed on the final parts by a fixed polynomial-time rule carried to the corresponding graph under every original isomorphism. For example join pairs attaining the minimum cross-edge count between distinct final parts, measured in the original graph. All initial partitions, tests and stopping rules are fixed as above, with deterministic rejection if undefined or outside their prescribed bounds.

**Theorem 9.** Take the class of original graphs passing the preliminary tests, for which $Y$ is primitive affine with the same summand bound, every element of $\operatorname{Aut}Y$ lifts, and the original full group has transitive solvable radical. Membership and the two pair predicates requiring membership of both graphs and the indicated sign of isomorphism are ordinary UP languages.

Use the separate **exact graph recognition** result [GraphPrimePowerActions, Recognition](../GraphPrimePowerActions/Recognition.md) for $Y$. This has one recovery word on the specified affine graph class and none off it. Apply the same primitive comparison result with both successful graph recognitions, reusing the recovered data or verifying its unique comparison word. Every original automorphism acts on $Y$. For the reverse inclusion test the recovered generators of $\operatorname{Aut}Y$ by the prescribed-map lift procedure. This amounts to testing the final table colors and then lifting through every level. Checking generators suffices since liftable maps form a subgroup. Recover the original full group from their lifts and the kernels. Compute its solvable radical by [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) and require transitivity. These are deterministic checks. A proper nontrivial invariant partition and transitivity ensure imprimitivity.

On two members, if there is a comparison of $Y$-graphs, test **one** representative for a lift using joint table colors. If some other representative lifts, their difference is a source automorphism of $Y$, all of which lift. Thus failure on that representative proves nonisomorphism. If no comparison of $Y$-graphs exists, the original graphs are nonisomorphic by invariance. This gives exactly one word for the restricted predicate of the correct sign and zero for the other. Outside the common domain both predicates reject. The promise version of Section 3 by itself would not give this ordinary-language conclusion.

## 5. A graph with a common permutation and independent ambiguities

For prime $p\ge11$ take $p$ cliques of size three indexed by the cycle on $\mathbb Z/p$. In each clique use letters $1,2,3$. Between cyclic neighbors join equal letters and between other distinct cliques join unequal letters. Replace every vertex by two nonadjacent twins, with every old edge replaced by the complete bipartite graph between the corresponding pairs.

The original indices can be recognized without names. Before doubling the degree is $2p-2$ and two different letters at the same index have $p-2$ common neighbors. For different indices set $e=1$ if they are adjacent on the cycle and $0$ otherwise, and let $c$ be their number of common cycle neighbors. Among other indices $u=4-2e-2c$ are adjacent to just one. For different letters the common-neighbor count is $p-c$, by counting one at each of the $p-2-c$ other indices outside the common cycle neighbors and one at each endpoint index. For equal letters the count is $2(p-2-u-c)+c+4(1-e)$, by counting two at each index adjacent to neither, one at each common cycle neighbor and the contributions at the two endpoints. These latter values are $2p-8$ or $2p-5$. All different-index counts are strictly above $p-2$ and below the degree. Thus there were no equal open neighborhoods before doubling. Collapse the equal neighborhoods after doubling, then group pairs with common-neighbor count $p-2$ in the collapsed graph. This recovers the six-point fibers upstairs.

Cross-edge counts recover $Y=C_p$ by the minimum rule. Every cycle symmetry lifts. Each cross rectangle forces the same permutation of the three letters at both ends. The full group is therefore
$$
                        S_2^{3p}\rtimes (S_3\times D_p),
$$
where $D_p$ has order $2p$. It is solvable and transitive. One anchor leaves independent twin swaps on each outside fiber, giving singleton components in Section 1. The action on $Y$ is primitive affine in dimension one. This example meets Theorem 9 with $m=6$, $a=d=b_0=1$.
