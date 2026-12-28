# Permuting long binary flags

A block may move to another block and change its adapted basis. If it occurs in a thousand pieces of the tensor, all thousand uses must agree on **one** change of basis. We give graph reductions that preserve this requirement while allowing large groups both inside and between blocks.

The problem is $\mathcal F(\infty,1)$ over $\mathbb F_2$. A trilinear form has three ordered modes. Each is a direct sum of unordered blocks of a common dimension in that mode, each carrying a complete flag. The within-block maps in adapted bases are arbitrary upper unitriangular matrices. Write $N$ for the sum of the mode dimensions and GI for ordinary graph isomorphism. The tables are explicit.

**Main result.** There is a polynomial-time many-one reduction to GI with unrestricted block permutations under two local conditions. First, at each argument of a piece, bound the group of choices that must be coordinated with the other two arguments. Second, at each block, bound how much of a permutation inside a subtree must be coordinated with the rest of a binary tree. Polynomial order suffices at each test. There are also versions allowing polynomial-index subgroups of bounded nilpotency class. Neither condition bounds the class of the entire triangular group or even the class of the permutation group acting on all the leaves at a block.

The first test is automatic for pieces of flattening ranks $O(\sqrt{\log(2+N)})$. For one mode of long flags and two modes of lines, only the second test remains. An example has arbitrarily many interchangeable long blocks, a local action of unbounded class, and a dependency using every one of an unbounded number of incident covectors.

## Results by method

| Note | What it proves |
| --- | --- |
| [A graph at every block](Incidence.md) | Turns the three projections of a piece stabilizer into a joint coset relation. Gives the many-one reduction, the rank estimate and the example. |
| [Binary forests](Local.md) | Realizes the precise group on arbitrarily many exchangeable copies in a single graph. The cut test includes polynomial index and bounded subnormal defect. A global subgroup chain can fail on the same family. |
| [Permutation restrictions](Groups.md) | Extends the GI oracle reduction from $2$-groups on the difficult blocks to all solvable groups and, more generally, groups with nonabelian composition factors of bounded order. Also gives a separate method for chains of restrictions retaining large alternating groups. |
| [Alternating symmetries](Boundary.md) | Lifts natural alternating actions on five or more packets to symmetric actions in common frames. Recovers hidden diagonal identifications and removes detected permutations before the GI comparison. Four packets can fail. |
| [Symmetry breaking](Layers.md) | Gives two graph tests for a new coefficient layer. Independent symmetric families in the preceding prefix admit a common-variable construction even if the new layer destroys those symmetries. A small-orbit criterion can finish the later layers without further GI queries. |

## Why two kinds of forests appear

With a single prescribed $2$-group, adding a preserved binary forest confines the remaining graph isomorphisms to a $2$-group on the designated leaves. One can then intersect the resulting coset with the prescribed group. When $m$ whole copies can permute, the forest allows a quotient $S_m$. The same intersection argument no longer applies.

The local construction instead takes the group of the subtree stabilizer acting inside each subtree and divides out the motions possible while fixing the exterior. Equality in this quotient is precisely what permits two actions to be joined across the cut. We impose these agreements inside each copy before letting the copies permute. At a tensor block we use the construction on the choices actually visible to its incident pieces. The separate permutation restriction theorem uses a different forest with a primitive permutation group recorded at each branch.

## Scope and references

These are written proofs for review. The unrestricted reduction of $\mathcal F(\infty,1)$ to GI remains open. The local group tests are sufficient conditions. The layer method has its own hypotheses on the spaces of simultaneous changes or on the projected symmetries. The results give no general polynomial-time algorithm for GI.

The earlier collection *Graph reductions for tensors with unordered complete flags* contains the triangular elimination, multiset normalization and bounded-class graph constructions used here. We refer to its individual notes by title and section. In particular the step from bounded-class cosets to graphs uses *Representing coset constraints by graphs in bounded nilpotency class*, Theorem 1 and Sections 2–5. The group algorithms and the primitive order theorem are cited in [Permutation restrictions](Groups.md).
