# Recovering joint symmetry laws from restricted counts

*Research note with informal proofs and a finite check*

A symmetry may have several observable labels, for instance the determinants on the factors of a tensor and the permutation of equally sized factors. The labels of allowed symmetries are correlated. We ask how much of their joint distribution is determined by a table containing just one number per restriction, averaged over objects. The answer at integer moment order $b$ depends on how many generators subgroups of the label group require.

## 1. What a restriction measures

Let a finite group $G$ act on a finite population with any probability law. Fix a surjection $\pi:G\to Q$ to a finite group of labels. For an object $x$ put
$$
 J_x=\pi(G_x),\qquad m_x=|G_x\cap\ker\pi|.
$$
An observation at $D\le Q$ counts the stabilizer restricted to $\pi^{-1}(D)$. By equal fibers it gives $m_x|J_x\cap D|$. The available moment data and the desired quantities are
$$
 F_b(D)=\mathbb E (m_x|J_x\cap D|)^b,\qquad
 B_b(J)=\mathbb E[m_x^b\mathbf1_{J_x=J}].
$$
Write $r(Q)=\max_{L\le Q}d(L)$, with $d(L)$ the least number of generators, including zero for the trivial group.

**Exact recovery theorem.** At integer $b\ge0$ the linear rank of this observation map is precisely the number of subgroups $L\le Q$ with $d(L)\le b$. The data are equivalent to knowing the containment masses $\mathbb E[m_x^b\mathbf1_{L\le J_x}]$ for exactly those $L$. Complete recovery of arbitrary $B_b$ is possible precisely for $b\ge r(Q)$. The necessity is over unrestricted populations, and particular subclasses can need fewer observations.

This is an application of the classical meet-matrix factorization, for which see [Korkee and Haukkanen](https://www.sciencedirect.com/science/article/pii/S002437950300497X). Here the diagonal weights have a concrete interpretation. Let $g_b(L)$ be the number of ordered $b$-tuples generating $L$, computed in increasing subgroup order by
$$
 g_b(L)=|L|^b-\sum_{I<L}g_b(I).
$$
Classify tuples in $D\cap J$ by the subgroup they generate. Writing $Z_{D,L}=\mathbf1_{L\le D}$ gives
$$
 F_b=Z\operatorname{diag}(g_b)Z^{\mathsf T}B_b .
$$
The triangular matrix $Z$ has unit diagonal. Invert it first, divide by the positive entries of the diagonal, then invert $Z^{\mathsf T}$ when available. The rank claim follows immediately. For singular orders the nullspace includes nonzero rational signed measures. They have total zero by the trivial-subgroup row, so separating positive and negative parts and normalizing gives different probability laws with the same observations. Such laws are realized with $m=1$ by picking basepoints of disjoint coset actions of $Q$.

For instance in the four-group take one distribution uniform on its three subgroups of order two. Take another giving probability $2/3$ to the trivial group and $1/3$ to the whole group. They give the same first moment for every restriction. The second moments at the whole group are $4$ and $6$. Subgroup restrictions retain the common choice of labels, while first moments alone can erase their dependence.

When the input measure is invariant under the group, $B_b$ is constant on conjugacy classes. All three factors of the displayed decomposition preserve this subspace and the triangular factors have inverses preserving it. Thus the corresponding rank counts conjugacy classes of subgroups generable by $b$ elements. One representative observation per such class suffices by the same increasing-order subtraction.

## 2. Recovering the hidden kernel size

Suppose each possible image $J$ occurs with at most $s$ distinct kernel sizes. Then $2s$ consecutive moment tables starting at $r(Q)$ determine the joint distribution of $(J_x,m_x)$ without a supplied list of kernel sizes.

Indeed after the first inversion the sequence at each $J$ has the form $a_j=\sum_i w_i t_i^j$ for $0\le j<2s$, where the distinct positive integers $t_i$ are the kernel sizes and $w_i$ are the joint probabilities times $t_i^{r(Q)}$. The $s$ by $s$ Hankel matrix $(a_{i+j})_{0\le i,j<s}$ has rank equal to the number $l$ of atoms by Vandermonde factorization with positive weights. Ignore rank zero. Solve for a monic polynomial $P$ of degree $l$ using $\sum_{j=0}^l P_j a_{i+j}=0$ for $0\le i<l$. The leading principal $l$ by $l$ matrix is invertible by the same factorization. Vandermonde inversion gives $P(t_i)=0$ for each atom. Its roots give the sizes. Solve once more for weights and undo the initial powers. This is finite exact identification, with no numerical conditioning claim.

For a known finite menu of possible pairs $(J,t)$ and priced moment queries $(D,b)$ the row is just $((t|J\cap D|)^b)_{(J,t)}$. Include normalization at zero cost. The cheapest nonadaptive set identifying all laws on this menu is obtained by sorting nonnegative prices and keeping independent rows until full column rank. A rank deficit admits two laws by perturbing the uniform law along a null vector. Optimality follows by exchanging each accepted row into an optimal basis, replacing a row of at least its price. Even adaptive worst-case exact identification of arbitrary real probability vectors cannot improve this cost: follow the uniform interior law, where a rank deficit leaves a second interior law agreeing on that whole path. This argument concerns exact expectations with no sampling noise.

## 3. Determinants and mode permutations

For independent changes of coordinates and allowed equal-mode permutations take $Q=(\mathbb F_q^\times)^d\rtimes\Pi$. The map recording determinants and the mode permutation is onto. For every $D$ the normalization by the scalar kernel, if used, is known and can be undone before inversion. A tuple of determinant restrictions and a permutation restriction must be evaluated on the same group element.

For the concrete format $2\times2\times2$ over $\mathbb F_3$ with all mode permutations, $Q$ has 48 elements and 98 subgroups. Their minimum generator counts are

| Generators | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| Subgroups | 1 | 33 | 57 | 7 |
| Cumulative rank | 1 | 34 | 91 | 98 |

For uniform entries a finite calculation gives six distinct kernel orders $4,16,36,108,144,13824$ and eleven occupied pairs of image subgroup and kernel order. The tables at orders 3 through 14 suffice to reconstruct this population with the bound $s=6$. This sufficiency bound is not claimed minimal for the example.

A reproducible exact check proceeds as follows.

1. Start from the trivial subgroup of the signed permutation group on three coordinates. Breadth-first adjoin one more element and close under multiplication, recording each subgroup when first encountered. This computes the minimum generator counts above.
2. Enumerate the 48 invertible two-by-two matrices over $\mathbb F_3$ and the $3^8$ arrays. Partition by the independent action of triples of matrices. For each of the eight orbit representatives and each of the six mode permutations, count determinant triples mapping the representative to the permuted array. If the permutation acts first, invert the transporting matrices to read off a stabilizing element. Here every nonzero determinant is its own inverse.
3. The common positive fiber size is $m_x$ and the occupied labels give $J_x$. To average over a labeled orbit, conjugate its image by each of the eight determinant triples, with equal weights. This step matters because labels of stabilizers of two representatives can be conjugate without being equal.
4. Form $F_b$ by direct summation and invert using §1. At each order from 3 through 14 all 98 recovered weighted masses agree with those accumulated from the orbit representatives.

The calculation checks the finite observation map. It does not imply that enumerating the subgroup lattice is efficient for growing label groups.

