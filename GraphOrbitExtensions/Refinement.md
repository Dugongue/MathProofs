# Comparison from tuple refinement with movable individualizations

The subset-family theorem lets us compare a graph even when it is necessary to choose an induced subgraph to individualize and the individualization does not make the refinement discrete. We state an ordinary-language version. A promise variant follows at the end.

Fix constants $k\ge2$ and $l\ge0$, and a polynomial-time computable integer $t=t(n)\ge5$ with $\log^2(t+2)=O(\log(n+2))$. A fixed polynomial-time invariant rule gives a nonempty polynomial list of subsets of the vertices of an $n$-vertex graph. Isomorphisms must carry the list as a set to the other list. No ordering or correspondence on its members is given. One may take all subsets obtained by removing at most a fixed number of vertices, or use a rule allowing much larger deletions.

Here are two choices of a class $\mathcal B$ of graphs for the induced subgraphs on listed sets.

* Vertex-primitive graphs, by [Primitive Actions, Theorems 1–2](../GraphPrimitiveActions/README.md).
* Graphs with solvable full group and the invariant tuple-color bound in [Pairs, Theorem 9](../GraphOrbitLifting/Pairs.md), for fixed parameters.

In either case membership has an ordinary unambiguous verifier, full group computation has a unique successful transcript on members, and complete comparison, including emptiness, has a unique successful transcript for pairs of members. We may include graphs of size zero or one by direct tests.

## 1. The domain

For each listed set $R$ require $X[R]\in\mathcal B$. Require its automorphism group $U$ to have a normal nilpotent subgroup with quotient in $\widehat\Gamma_t$ as defined in [AllSets](AllSets.md). For a group with generators this condition is testable. Use the Fitting subgroup, or equivalently check that each Sylow subgroup at primes greater than $t$ is normal and that the quotient by their product lies in $\widehat\Gamma_t$.

For clarity, testing embedding of an arbitrary composition factor in $S_t$ is unnecessary if one uses the following explicit convention for this result. Fix one of the following two tests on the quotient as part of the definition of the domain.

1. The quotient is solvable with prime divisors at most $t$.
2. All its simple factors have order at most $t$, hence embed by their regular actions.

The same proofs work if the group condition is guaranteed on the promise or by a different fixed deterministic polynomial-time sufficient test invariant under permutation isomorphism. The two displayed tests use only standard composition-series and order computations.

For an ordered list of at most $l$ additional distinct points outside $R$, individualize these points and all of $R$ with distinct names, retaining old colors. Allow the names from $R$ to move by $U$ while additional names are fixed by their positions. Run the following version of $k$-dimensional Weisfeiler–Leman refinement.

* The initial color of an ordered $k$-tuple records all vertex names or old colors, equality, and adjacency at all positions.
* A round retains the old tuple color and records the multiset, over all replacements $y$, of the ordered list of $k$ colors obtained by replacing entry $1,\ldots,k$ in turn by the same $y$.
* Stop at stability. Use colors of constant tuples for the final vertex classes.

Keep the counts of tuples having each color at every stage. Let $V\le U$ consist of the permutations of the names in $R$ preserving all these successive color data including counts, with the induced actions on color names. This refers to the actual observed colors and their defining records, without requiring that a name permutation be realizable by a graph automorphism. Section 2 computes $V$.

Require that **for at least one choice** of $R$ and the additional list:

* every final vertex class has size at most $t$,
* the product of the Sylow subgroups of $V$ at primes greater than $t$ fixes each nonsingleton final vertex class as a name.

The second condition is automatic if there are at most $t$ nonsingleton classes, regardless of the number of singleton classes. The Sylow subgroups in question are normal since $V$ is a subgroup of $U$.

**Theorem 1.** For either displayed choice of $\mathcal B$ and either explicit quotient test, recognition and the two in-domain predicates of isomorphism and nonisomorphism belong to ordinary $\mathsf{UP}$. Full group recovery, order and the full comparison coset are unambiguous polynomial time on the domain. In particular comparison on the promise belongs to $\mathsf{UP}\cap\mathsf{coUP}$. The full graph group can be nonsolvable. There is no bound on the number of vertices outside the successful $R$.

## 2. Comparing the refinements

For a trial with prescribed additional images start with the complete comparison between the two retained induced graphs and the prescribed images. A graph comparison must respect these choices. If this initial coset is empty stop the trial. Otherwise a full transport of every subsequent round is possible. We use [AllSets, Theorem 1](AllSets.md), hence the stated preprint inputs there. At each step the acting group is a subgroup of the group on the original retained set, with auxiliary actions appended. It still has a normal nilpotent subgroup with quotient in $\widehat\Gamma_t$. Keep its faithful action at every step.

For the initial colors, encode the record by a subset with disjoint slots for each of the $k$ positions, marking the appropriate name or old color in each slot. Fixed positions record the equality pattern, adjacency pattern and binary count of tuples of that color. Impose transport of this family of subsets. Distinct colors have distinct records, so append the induced bijection of colors by lookup without adding any new choices.

For a later round use a marked copy of the old color set, and positions indexed by an ordered $k$-tuple of old colors and a bit index. In the subset for the new color mark its old name and the bits describing all multiplicities in its replacement multiset. Mark separately the bits of its tuple count. These positions have induced actions of the current group, since an old color correspondence is already present. The number of positions is polynomial for fixed $k$. Transport this family and append the uniquely induced maps again. Reject different stabilization times. There are at most $n^k$ strict rounds. Use short indices for colors at each round, with defining records referring to the preceding round only.

Constant tuples are distinguished by their equality pattern. Thus the final vertex classes are matched with their sizes, and every singleton belonging to $R$ or an extra point has its prescribed image. The group on a self-comparison at this stage is exactly $V$ by construction. In a successful cross-comparison the group on the source is this same $V$, since two maps of all the data differ on the source by precisely a symmetry of these data. No actual graph comparison has been lost.

## 3. Restoring the vertices

At a successful choice on the source, let $P$ be the product of the large Sylow subgroups of $V$. The quotient $V/P$ belongs to $\widehat\Gamma_t$ by restriction of the original quotient after removing the large primes. Choose arbitrary model coordinates in each final vertex class. Lift every class map by matching the identical coordinates and adjoin independent symmetric groups on all classes. This is the full coset allowed by the final data. Its source group $W$ maps onto $V$, since $R$ remains visible among the singletons. The kernel is the product of the within-class symmetric groups.

The coordinate lifts of $P$ are a normal nilpotent subgroup of $W$. Indeed they are normal among the coordinate lifts of $V$ and commute with the entire kernel since they move only singleton classes. The quotient is an extension of $V/P$ by the product of symmetric groups of degree at most $t$, hence belongs to $\widehat\Gamma_t$. Use [Coprime, Theorem 1a](../GraphOrbitLifting/Coprime.md) on the adjacency string on ordered pairs and the original vertex colors. This returns exactly the comparisons satisfying this trial. Arbitrary model coordinates impose no restriction because all within-class permutations were included.

## 4. Unambiguous choices

Use a deterministic order of the listed sets and run the membership and group recoveries for all of them. Require every group test. For recognition run all source self-trials through Section 2 and check whether at least one passes Section 1. The tests require no guesses after the unique retained groups. On a pair perform recognition for both sides, then choose the first passing source trial in the input order. Try **all** listed target sets and ordered extra images of the same sizes, using the complete induced comparisons with unique transcripts. The source choice need not be canonical because every true image is tried. If sizes of the whole graphs disagree return the empty comparison after the two recognition checks.

The union of the resulting cosets equals the full comparison. When nonempty, generate it from a fixed representative by the individual stabilizers and the differences of representatives. A self-comparison recovers the full group. All computations have polynomial size, and the order of subcalls is fixed. A nonmember has no successful recognition transcript. On members there is exactly one sequence of successful subcalls, so either outcome can be verified unambiguously. This proves the theorem. $\square$

**Promise version.** One may replace $\mathcal B$ by any class with unambiguous group and comparison recovery on the promised induced inputs. For example, suppose each listed induced graph has nilpotent full group with at most $t$ point orbits per fixed invariant vertex color. Require the Sylow images on the individual prime coordinates of each orbit to have bounded generator number. Apply [Hall, Theorem 1 and Corollary 7](Hall.md) with all primes. The quotient condition is automatic. Keep the same two final refinement conditions, allowing any number of deletion candidates within the polynomial list. This gives promise $\mathsf{UP}\cap\mathsf{coUP}$ without group data. It does not require a pair-orbit bound on the original graph or the retained graphs.
