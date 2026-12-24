# Linear counting width and integral separation in the same graphs

**Theorem.** Fix a prime $`p`$ and an integer $`a\ge2`$. For arbitrarily large orders $`N`$ there are $`a`$ pairwise nonisomorphic $`N`$-vertex graphs with the following simultaneous properties, for a constant $`c>0`$ depending only on $`p,a`$.

1. They are regular of degree $`N/4+1`$, triangle-free, of diameter two and chromatic number four, with all triangle-free extensions over at most three vertices.
2. They agree in $`C^{\lfloor cN\rfloor}`$, first-order logic with counting and that many variable names. In particular they are adjacency cospectral.
3. A single parameter-free rule on these graphs supplies zero-one order-three tensors. All corresponding single-mode flattenings agree in rank over every field and in real singular values. Every closed contraction of these tensors of index treewidth less than $`\lfloor cN\rfloor`$ agrees as well, in the precise sense below.
4. The torsion orders from a single integral flattening run through $`p,p^2,\ldots,p^a`$. No two tensors are mutually obtainable by integral restriction.

The width argument is a version of the [Cai–Fürer–Immerman lower bound](https://people.cs.umass.edu/~immerman/pub/opt.pdf). We give details to relate the same examples to the integral invariant.

## Bases with a large component after deletions

For arbitrarily large $`n`$ divisible by four, start with a cycle on $`n`$ vertices and its distance-two edges. Add the undirected edges of 20 independent uniform permutations, forgetting loops and multiplicities. For fixed disjoint sets of size $`n/4`$ the probability that a permutation sends no point of the first into the second is at most $`(3/4)^{n/4}`$ by successive sampling without replacement. There are at most $`3^n`$ ordered disjoint pairs. Since $`3(3/4)^5<1`$, some graph has an edge between every two disjoint sets of size at least $`n/4`$. This is an existence argument.

Fix that graph $`B`$. It is connected, simple and has degrees between four and 44. After deleting at most $`n/4`$ vertices it still has a unique component of size greater than $`n/2`$. Otherwise a component of size between $`n/4`$ and $`n/2`$ would leave at least $`n/4`$ other vertices in the remaining graph. If all components were smaller, accumulate them until first reaching $`n/4`$, still below $`n/2`$. Either case violates the disjoint-set property. Denote this unique component after deleting $`S`$ by $`U(S)`$. If $`S\subseteq S'`$ in this range then $`U(S')\subseteq U(S)`$.

## Moving a defect

Use the [abelian graphs](Smith.md) over this one base and the group $`A=\mathbb Z/p^a`$. In comparing two assignments, a family of translations by $`c_{ve}\in A`$ sends ports to ports at the same incidence. The external matching is respected when
```math
c_{ue}+c_{ve}=l'_e-l_e.
```
The corresponding coordinate translations of all middle assignments at $`v`$ give a bijection of that gadget when
```math
\sum_{e\ni v}c_{ve}=t'_v-t_v.
```
One can enforce every equation except the vertex equation at a prescribed vertex $`w`$, by tree elimination in the subdivided base rooted at $`w`$. The discrepancy can be moved along any path by adjusting the two incidence constants at each traversed edge by opposite amounts. This fixes the vertex just left and puts the discrepancy at the next one. It changes nothing at vertices outside the path.

Use $`k=n/4`$ names. Consider a partial pairing of vertices in the two graphs obtained by these translations on the occupied gadgets, with the sole allowed discrepancy somewhere in $`U(S)`$, where $`S`$ consists of their base vertices. Such pairings preserve equality and adjacency and exist for the empty assignment.

When a name is released the old discrepancy is still in the large component for the remaining $`S`$. For **each possible** next base vertex $`v`$ choose a location in $`U(S\cup\{v\})`$. Move the discrepancy to that location along a path in $`U(S)`$. The new translations agree on all occupied gadgets and are correct at $`v`$. Use their restriction to the single gadget at $`v`$ as the bijection on that gadget. Doing this for every $`v`$ gives one bijection of the entire vertex sets before the next vertex is selected. Whichever vertex is chosen, the translations used for its gadget witness that the enlarged pairing again has the stated property. The bijection need not respect edges between two as yet unselected gadgets.

Induction on formulas gives $`C^k`$ agreement. At a counting quantifier release its name, and the displayed bijection pairs precisely the choices satisfying the body by induction. The same argument applies to ordinary quantifiers. This proves the width bound for any two twists without a base ordering in the graph language.

## Holding all field ranks fixed

Use zero edge labels and put one of $`p,p^2,\ldots,p^{a-1},0`$ at a single base vertex, with all other vertex labels zero. Denote the resulting graphs by $`X_j`$ for $`1\le j\le a`$, using zero at $`j=a`$. By the [integral presentation](Smith.md) the cokernel torsion is cyclic of order $`p^j`$. These orders distinguish the graphs. All ranks of the indicated tensor flattenings agree over every field since every twist is divisible by $`p`$, and the rational ranks and matrix sizes agree.

Now take $`L(X_j)`$ from [the finite reduction](Lift.md). Isomorphism reflects back to $`X_j`$ and the full width $`k`$ agreement is preserved. All graphs have the same order $`N`$ since the size of each gadget is independent of the twist. With $`q=|A|`$ we have
```math
N\le 580n(44q+q^{43}).
```
Take $`c=1/(4\cdot580(44q+q^{43}))`$. The structural conclusions follow from the reduction.

For an actual tensor on the lifted vertex set, use the interpreted root-row representatives. On three such representatives take the tensor entry of their decoded vertices in $`X_j`$, and set all other entries to zero. This rule is first-order, since root decoding and the graph tests of the [tensor construction](Smith.md) are fixed first-order formulas. In each mode it replaces each index by two identical copies and adds zero slices. These operations are equivalent over the integers to adjoining zeros by subtracting duplicate rows or columns. Thus the nonzero Smith factors and all field ranks are unchanged. The torsion separates the lifted tensors by the same divisibility argument.

## Closed contractions and spectra

Here a closed contraction means a finite sum over assignments of graph vertices to index variables of a product of tensor entries. Index repetitions, permutations of slots, adjacency tests and equality tests are allowed. Its index graph has the variables as vertices, making a clique of the distinct variables in each factor. Its index treewidth is the usual treewidth of this graph. In particular this definition bounds the variables jointly present in a bag, independently of the number of factors.

We prove a more general observation. For two $`C^k`$-equivalent finite graphs take factors that are indicators of fixed $`C^k`$ formulas on their arguments. If a tree decomposition has bags of at most $`k`$ variables, the sums agree. Each factor fits in a bag by the subtree intersection property for a clique. Assign each to such a bag. Root the decomposition and process it towards the root, using copies of bags to forget or introduce one variable at a time. One may add an empty root.

For each assignment to a bag the partial sum over internal variables in its subtree is specified by its $`C^k`$ type, in the following concrete sense. Over the two finite graphs together, each possible value is defined by a $`C^k`$ formula on the bag. This holds initially for factors. Multiplication of separate child contributions and local tests uses finite disjunctions over lists of values with the desired product. At a forget step, for each child value require exactly the indicated number of extensions attaining it, taking a finite disjunction over count lists giving the desired sum. The forgotten variable is the only additional name needed. Introducing an unused variable requires no work. This proves the observation at the empty root. The finite disjunctions are for the two fixed graphs and require no uniform size bound. Local tests can rebind names they do not take as free arguments.

The lifted tensor entry has some fixed finite width independent of $`n`$, so for large $`n`$ the observation applies with $`k=\lfloor cN\rfloor`$. It yields the stated contraction agreement. Closed walks give equal adjacency traces of all powers by bags of size at most three. For any single-mode flattening $`F`$, the trace of $`(FF^{\mathsf T})^r`$ is a cycle of single indices with a fresh pair of summed indices on each edge. Triangulate the cycle with bags of size at most three and attach a bag of size four at each edge for its two extra indices. The cases $`r=1,2`$ use the same bound directly. Hence all these traces agree. Newton identities give equality of the characteristic polynomials, proving the claims on eigenvalues and singular values.

This statement covers the displayed tensors and the specified contractions. It places no restriction on arbitrary invariants outside this class. In particular the integer determinantal divisors already give a complete separation here.

## The distinguishing width is linear

For these tensors the lower bound has the correct order of growth, even if the only permitted factors are copies of the tensor and the semiring of evaluation is the nonnegative integers. Consider any two different members $`T,T'`$ of the family. Both have the same number of one-entries, since the numbers of middle vertices of each degree and of external edges are fixed and duplication uses the same multiplicity. A simultaneous index permutation identifying them would give integral equivalence, which the torsion orders exclude.

Use one variable for each of the $`N`$ indices of $`T`$. Form the product of one target entry for each ordered triple where $`T`$ is one, applying the corresponding three variables in order. Its sum over **injective** assignments is positive on $`T`$ by the identity map and zero on $`T'`$. Indeed an injection here is a bijection and preserving the one-entries forces equality because their counts agree.

Apply inclusion-exclusion over forbidden equalities of pairs of variables. Each term identifies some variables and sums the same product freely on the quotient, a closed contraction with at most $`N`$ indices. Variables not occurring in any factor simply contribute a power of $`N`$, common to both targets. If every contraction agreed, the injective sums would agree too. At least one ordinary contraction thus separates the tensors over the nonnegative integers, with index treewidth at most $`N-1`$. Together with the lower bound, the least distinguishing index treewidth for each pair is $`\Theta(N)`$ for fixed $`p,a`$.

The same argument applied to the one-entries of the ordinary adjacency matrix shows that the least treewidth of a graph distinguishing a given pair by homomorphism counts is also linear. After identifications any loop gives a zero contribution and repeated edges can be merged. There is no need for colors or tensor data for this last assertion.
