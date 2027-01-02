# Unambiguous verification of weighted triples over large fields

Take the coordinate axes and arbitrary projective points of support three, at most one triple using any given coordinate pair. Use quadratic completion by the span of the ordered squares. Work over any explicitly presented finite field $k=\mathbb F_q$, allowing the characteristic in binary. There is no enumeration of field elements or of the completed set.

## 1. Two local conditions

Use the connected components of the underlying triple system, including isolated vertices. For a component let $X$ be its bipartite incidence graph with the two vertex types distinguished. Require:

1. $X$ satisfies the unconditional Sylow orbit bounds of [Graphs, §4](Graphs.md), with the optional transitive steps of §5 fixed in advance.
2. Under the group $G$ of type-preserving automorphisms of $X$, the orbit of the coefficient assignment **modulo diagonal coordinate scalings and individual triple scalings** has at most $B(n)$ elements for a fixed polynomial in the entire input length.

One can use a different fixed graph test giving unique full tables and deterministic comparison from two such tables, with the corresponding promise if used. Neither field size nor the number of components enters as a factor in the local orbit bound. In particular no bound is imposed on the index of the globally liftable permutations in the full permutation group.

**Theorem.** Recognition of these conditions is in $\mathsf{UP}$. With the conditions required on both inputs there is a unique verified polynomial-time transcript for the entire distribution of projective comparisons by the number of axes sent to triple points, including the zero distribution. Thus either polarity of existence, a threshold on any collection of those coefficients, or any polynomial-time predicate of them, conjoined with the domain condition, belongs to $\mathsf{UP}$. Moreover the actual comparisons subject to any given mask on the number of moved axes admit polynomial-time indexing in both directions from the transcript.

For prime fields the comparison and counting statements apply to ambient projectivities, hence to isotopy classes of homeomorphisms in the four-density presentation of [Completion, §1](../CurvatureComplexity/Completion.md) in McCormick's weighted scalar curvature setting. The finer statistic uses the input axes in addition to the intrinsic comparison.

## 2. Recovering the feasible permutations

Write the coefficient of coordinate $i$ at triple $T$ as the nonzero incidence label $t_{iT}$. The equivalence on assignments in condition 2 is multiplication by $d_i e_T$ at each incidence, for two families of nonzero scalars. On the connected incidence graph choose a deterministic spanning tree and set the multiplier at one root to one. Determine the other multipliers successively so that all tree labels become one. This gives a normal form on the same graph. Two assignments give the same normal form precisely when equivalent. Indeed a change preserving all tree labels multiplies all point factors by the same scalar and all triple factors by its inverse. A singleton has just the empty assignment.

The group $G$ permutes the classes because it preserves the bipartition. Normalize again after each move, using the same tree. The composition law on these normal forms follows from compatibility with the equivalence relation. These are polynomial-size states even when $q$ is large. By [Graphs](Graphs.md) a unique table gives $G$ if the first test passes. Follow generators and inverses from the original class, storing the first transporter to every encountered class and rejecting if more than $B(n)$ appear. This tests condition 2 and yields the stabilizer $G_t$ by Schreier generators. In detail if $u_a$ takes the initial class to $a$, use $u_{ga}^{-1}g u_a$ for each generator or inverse $g$ and reached class $a$. Inserting these representatives into a word fixing the initial class proves generation.

For a second component the two graph tables yield an underlying isomorphism or a definitive failure. Pull its target labels back to the first graph. The new class is reachable exactly when some underlying permutation lifts to a monomial comparison. Indeed if $u$ takes the first labels to the pulled-back class and $v$ is the underlying isomorphism, then $vu$ works, and the entire set of feasible permutations is $vuG_t$. Every triple vertex is determined by its neighbors, so these are exactly the permutations of the coordinates with no extra multiplicity. Tree normalization gives the required scalings.

## 3. Global assembly

Compute all within-list and cross-list component comparisons by §2. They partition the combined list into equivalence classes. For each class $a$ the two multiplicities must be equal, say $m_a$, or every global count vanishes. Put $h_a=|G_t|$ for one member, which is independent of the member by transport. The total number of feasible coordinate permutations on equal profiles is
$$
H=\prod_a m_a!\, h_a^{m_a}.
$$
Indeed choose a component bijection in each class, then an independent member of each indicated coset. For $c$ source components and at least one coordinate, the full comparison polynomial is
$$
H(q-1)^{c-1}\prod_D(1+r_D z^{s_D})
$$
by [the exchange product theorem](../TripleCounts/Symmetries.md). Its constant term counts the projective monomial maps. The remaining factors account for all exchanges of axes with triple points, including those beyond the degree-one exchanges possible with unit entries in odd characteristic. Here the exponent of $z$ always counts axes going to triples, not axes permuted among themselves. All integers have polynomial bit size by the sizes of the field and permutation domains. The certificates so far consist only of the unique graph tables, without any guesses for component bijections.

To index the witnesses, order component bijections by successive unused images. Use stabilizer-chain indices in each coset by successive possible images of the next point, each admitting the same number of continuations by translation. Use a fixed ordering of the nonzero field entries in the explicit basis to index the independent component scalings, setting the first component scale to one. These digits recover the unique projective monomial factor. For the exchange part order the classes $D$ and their alternatives canonically by the input indices, as enumerated in [Symmetries, §§2–4](../TripleCounts/Symmetries.md). The suffix products of the displayed polynomial factors give the exact numbers of completions with each possible remaining exponent. Sum the coefficients allowed by the mask to assign intervals to the next choice. This recursively ranks and unranks the admissible subsets.

The factorization [Equivalence, §§1–2](../SupportThree/Equivalence.md) is unique. In the reverse direction the nonzero pattern of a comparison matrix and its inverse give the matching by [Matching, §3](../SupportThree/Matching.md), and the columns of support three give the active set. Removing its involution recovers the monomial factor. Thus the two directions use polynomial time. By the same integer allocation as [Algebra, §6](Algebra.md), any positive polynomial-bit total on a nonempty masked set can be distributed with fibre sizes differing by at most one. This includes the totals of [equal multiplicities](../IsomorphismAndExactPostselection/Fibres.md), now with optimal rounding even when the total is supplied directly. No accepting word is needed when the set is empty.

## 4. Why work component by component?

Take two inequivalent assignments on the same connected triple system, and $s$ copies of each. The underlying permutations alone give at least $\binom{2s}{s}$ global classes by choosing which copies receive the first type. The local orbit sizes are unchanged.

For a concrete system take triples on $a,b,x$, $b,c,y$, $c,a,z$. Its incidence graph is a six-cycle with one leaf at each triple vertex. With unit labels the class is constant. Over an odd prime field, change exactly one incidence on the cycle to $-1$. The alternating product of edge labels along the cycle, using reciprocal labels at alternating positions, is unchanged by either type of scaling, since every vertex occurs once in each sign. Its values $1,-1$ distinguish the assignments even after a cycle reversal. Both components have bounded size and meet the stated tests for suitable fixed bounds. Hence the global index can indeed be exponential within the recognized domain.

