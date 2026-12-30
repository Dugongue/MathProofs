# Ordered and mixed square-zero tuples

**Status.** AI-assisted informal proofs. The distinction between two actions determines whether a graph-to-tensor reduction applies. We also give a conditional unambiguous transfer for the action with slice mixing. General GI membership in UP and coUP remains unresolved.

## 1. What a square-zero block records

Work over a fixed finite field $F$. For maps $B_i:W\to U$ put
$$
             C_i=\begin{pmatrix}0&B_i\\0&0\end{pmatrix}
             \quad\text{on }U\oplus W.
$$
Suppose $\bigcap_i\ker B_i=0$. All pairwise products of the $C_i$ vanish. The joint kernel is precisely $U$, so a conjugator, even allowing invertible linear recombination of the tuple, must have form
$$
             S=\begin{pmatrix}P&T\\0&Q\end{pmatrix},
             \qquad B_i\longmapsto P B_i Q^{-1}.
$$
The off-diagonal block $T$ is unrestricted. Under **ordered** conjugacy these transformed blocks must match the corresponding target blocks individually. Under **mixed** conjugacy one also acts by a matrix in $\mathrm{GL}_r(F)$ on the list of $r$ blocks.

Ordered conjugacy of arbitrary matrix tuples is in deterministic polynomial time by [Brooksbank and Luks, Testing isomorphism of modules](https://ix.cs.uoregon.edu/~luks/ModIso.pdf). Use the free associative algebra on $r$ named generators, with generator $i$ acting by $C_i$. A module isomorphism is exactly an ordered simultaneous conjugator. This applies without nilpotence or a restriction on $r$. Wildness of classifying quiver representations does not yield hardness of this decision problem.

In the mixed case the three independent changes are precisely the three tensor mode changes. Even on independent slices the actions differ. Take $U=W=F^2$ and compare $(I,E_{11})$ with $(E_{11},I)$. Swapping the two slices is allowed in the mixed action. Ordered equivalence fails by the rank of the first slice. Both systems have zero common kernel on $W$.

In particular one cannot infer a reduction to ordered conjugacy merely by writing the tensor slices as these blocks. The example concerns this identification of orbits, without ruling out other complexity reductions.

## 2. A graph image with three independent actions

Use the [connected graph encoding and transporter calculation](../GraphIsomorphismAndOrderBits/GraphSlices.md). On its graph $Y$ of order $n$, use the $n+1$ independent slices
$$
                  E_{11},\ldots,E_{nn},A_Y .
$$
Here $U=W=F^n$. Their sum over the first $n$ positions is $I$, ensuring zero common kernel on $W$. The images span $U$. Thus on a space of dimension $2n$ the joint kernel and the sum of images coincide and have dimension $n$.

For clarity, in the span of the slices the only rank-one lines are the diagonal axes. Otherwise a symmetric rank-one matrix with nonzero adjacency coefficient would force the off-diagonal support to be a clique with possible isolated points, contrary to connectedness and noncompleteness. Hence left and right changes permute the diagonal axes by a common permutation. On the off-diagonal support this permutation is a graph map. The multipliers have constant product on oriented edges, forcing each side constant by connectedness and the odd cycle. Independence determines the mixing matrix uniquely.

Writing $\Pi$ for a graph permutation matrix, the full stabilizer for mixed conjugacy therefore has
$$
                 S=\begin{pmatrix}a\Pi&T\\0&b\Pi\end{pmatrix},
        \qquad a,b\in F^\times,\quad T\in M_n(F).
$$
The mixing matrix is uniquely determined by $a,b,\Pi$ and independent of $T$. Use actual invertible matrices for conjugation throughout, so central scalars are counted. The order is
$$
               q^{n^2}(q-1)^2|\operatorname{Aut}Y|,\qquad q=|F|.
$$
Mixed equivalence on the image is exactly graph isomorphism. The ordered version on these standard presentations forces the diagonal positions individually and hence equality of the adjacency matrices.

## 3. Removing the entire shear ambiguity

Suppose a UP predicate accepts exactly one tuple per mixed orbit in the union of these graph orbits. It need only work on that promise. Then GI belongs to UP and coUP.

In a comparison with the exact graph group supplied, guess the accepted tuple, its unique certificate and an element carrying the source to it. Write that element as a conjugating matrix $L=[L_1\ L_2]$ in two groups of $n$ columns and a mixing matrix. All choices are obtained by right multiplication by the displayed source stabilizer, changing the columns to
$$
                       [aL_1\Pi,\ L_1 T+bL_2\Pi].
$$
Fix once and for all the lexicographically first $n$ independent rows $J$ of $L_1$, found greedily. Their indices are unchanged by invertible right operations on the first block. Require the second block to vanish on rows $J$. For any $b,\Pi$ this forces exactly one shear,
$$
                    T=-L_1[J,:]^{-1} bL_2[J,:]\Pi .
$$
Thus the second block becomes $b(L_2-L_1 L_1[J,:]^{-1}L_2[J,:])\Pi$.

For each scalar pair first minimize the ordered list of columns of $aL_1\Pi$ over the supplied permutation group. The columns are distinct by independence, so the minimizing permutation is unique and greedy point stabilizers suffice. Now apply the unique shear and the forced mixing correction. Minimize the complete resulting representation over scalar pairs, encoding the first block first in column order. Require the guessed transporter to be this normalized member. Every transporter coset has exactly one such member, independently of the initial guess, because we minimized on the intrinsic zero-row condition.

The two normalized accepted targets decide a supplied-group comparison with one computation for either outcome. Remove the supplied groups by [the two-pin argument](../CanonicalSeedOrbits/README.md). The canonical tuple predicate itself is the missing hypothesis. The exponential number of shears is no further obstacle to this implication.
