# Removing central signs before a rigid determinant query

Work over $k=\mathbb F_3$. A rigid diagram has trivial rational automorphism group on **all** its vertices. A plain three-tensor can never be rigid in that sense. Its independent linear action has the scalar kernel
$$
\{(aI,bI,cI):abc=1\}.
$$
We call a tensor with exactly that stabilizer projectively rigid. The distinction matters when a decision oracle is promised a unique comparison.

**Theorem.** For nonzero projectively rigid three-tensors, recovery of any fixed determinant product reduces to ordinary equivalence and one genuinely rigid diagram determinant comparison of polynomial size. Given a promise on both stabilizers one can omit the ordinary test if the rigid query permits empty transporter sets. More generally the reduction applies to any diagram with only vertex-scalar automorphisms, at size $L^{O(1+w)}$ for the coordinate width $w$ below and input length $L$. In particular a bounded number of scalar generators suffices. No transporter or generating set is used.

A sign product nontrivial on the scalar group takes both values whenever a comparison exists, so only products trivial there need the rigid comparison. For an individual physical mode of a projectively rigid tensor this means even dimension. For a product on three modes the three selected dimension parities, taking zero on omitted modes, must coincide.

## The basic rigid quotient for a plain tensor

Given $T\in X_1\otimes X_2\otimes X_3$, use the matrix algebras $E_i=\operatorname{End}(X_i)$ with multiplication, but **do not include** $X_i$ as vertices. Include $P=X_1\otimes X_2\otimes X_3$ with the three algebra actions and pin the vector $T$. An algebra comparison on each $E_i$ is conjugation by $g_i$, unique up to a scalar, by the matrix-unit description of simple modules. The comparison on $P$ is $c(g_1\otimes g_2\otimes g_3)$, because the three actions together generate all endomorphisms. Absorbing $c$ into $g_1$ gives an actual comparison. Its ambiguity is precisely the scalar kernel. Conversely every transporter induces such maps, and the kernel acts trivially. Thus projected rigidity becomes literal rigidity.

To retain an even-dimensional determinant we need to add $S^2X_i$ with **exact** induced action. Merely imposing intertwining would leave an unwanted sign. The following construction removes it. For each required space $X$ add $B=X\otimes X$ with the two $E$-actions. Its possible map is $c(g\otimes g)$ by the same commutant argument. Add the quotient $S^2 X$ from $B$ and the quotient
$$
B\otimes B\longrightarrow S^3 X\otimes X
$$
symmetrizing the first three factors by ordinary symmetric multiplication. The second quotient arrow is a bilinear map on $B,B$. Pin the linear arrow
$$
B\longrightarrow S^3X\otimes X,\qquad x\otimes y\longmapsto x^3\otimes y.
$$
It is linear by ternary Frobenius. On the codomain the comparison is already forced to be $c^2(S^3g\otimes g)$ by surjectivity. The nonzero Frobenius arrow forces $c=c^2$, hence $c=1$. This uses no division by $3!$. Both new quotient actions are unique. The determinant on $S^2X$ is $(\det g)^{\dim X+1}$ by diagonal matrices and elementary shears, giving precisely the desired sign in even dimension.

When all three selected parities are odd, use $\det P$ instead, since all three tensor multiplicities are odd. This proves the first claim. One can combine a product of signs on a rigid diagram into one designated vertex by a direct sum with the summand inclusions, preserving rigidity.

## Many independent signs

We give a version allowing any number of arrows. Present the diagram as spaces $X_i$ with pinned tensors of order at most three, all covariant. A linear or bilinear arrow becomes a tensor by adjoining dual vertices, with the canonical coevaluation tensor pinned for each dual pair. This preserves all maps uniquely. A required subspace can first be specified by adding its domain and inclusion. Zero-dimensional spaces have no sign or group and may be removed. Check the zero pattern of the pinned tensors and omit zeros.

The group $S$ of all scalar automorphisms is obtained by binary linear equations: a nonzero pin contributes the sum of the signs of its argument slots, with multiplicity. Use additive notation in the character group $S^*$. Let $\alpha_i$ be the character of $S$ on $X_i$. Choose a basis of these characters indexed by $F$, choosing a maximal independent subset from **odd-dimensional** spaces first and then completing. Write
$$
\alpha_i=\sum_{j\in F_i}\alpha_j,\qquad F_i\subseteq F,\qquad w=\max_i |F_i|.
$$
The bound also allows unbounded scalar rank if the expansions are sparse. Every odd-dimensional $i$ has only odd-dimensional indices in $F_i$.

For each $i$ introduce the neutral space
$$
W_i=X_i\otimes\bigotimes_{j\in F_i}X_j
$$
in a fixed order. For $i\in F$ this is the exact square $B_i$ above. Introduce every $E_i$, every exact square and its two quotients, and the separate $E$-actions on each slot of every $W_i$. There are no bare $X_i$ vertices except when they themselves are neutral. Given a comparison, choose implementing matrices $g_i$ arbitrarily. Each $W_i$ map can differ from its induced product only by a scalar. For $i\notin F$, absorb that scalar into $g_i$. This changes no other $W_j$ because a nonbasis index never occurs as an auxiliary slot. For basis indices no correction is needed. The remaining choices of signs on basis matrices, with the compensating changes on nonbasis matrices, are precisely $S$: evaluation of its basis characters identifies $S$ with all assignments of those signs.

Now for each nonzero original pin $t\in X_{i_1}\otimes\cdots\otimes X_{i_l}$, form the product of the corresponding $W_{i_j}$, with tensor-product arrows. Reorder its slots so the original slots come first. Among the extra slots every basis index occurs an even number of times because the original pin is neutral. Pair identical extra slots and use the exact square vertices to construct their product $D$. Include the linear arrow
$$
D\longrightarrow\bigotimes_j W_{i_j},\qquad d\longmapsto t\otimes d
$$
with the indicated ordering. For no extra slots use a pinned ground-field line. This arrow is respected exactly when the chosen $g_i$ carry the original pin to its partner, since the action on every paired slot is already exact. All products are generated by surjective linear maps or spanning bilinear arrows, so auxiliary choices add no kernel.

Consequently the new comparison set is precisely the old comparison set modulo the free action of $S$, even when the original automorphism group is larger than $S$. Its automorphisms are trivial under the theorem's scalar promise. A product for one old pin uses at most $3(1+w)$ original slots and the square construction uses at most four. This gives the stated size bound.

For the sign readout, each selected even-dimensional vertex uses its symmetric square. For each selected odd-dimensional index outside $F$ use $\det W_i$. Since every slot then has odd dimension this contributes $\det g_i$ times the signs on $F_i$. After multiplication the parities on the basis indices are exactly those selected originally: this is the equality $\sum_{i\text{ selected odd}}\alpha_i=0$ in the chosen basis. Thus the readout uses no splitting choice for $S$.

## A hidden block version

Suppose the rational automorphism groups are elementary abelian two-groups acting on the vertices, and the joint weight **spaces** are available as unordered lists on both sides. Neither character labels nor generators are necessary. First ask ordinary equivalence. Every comparison carries the weight spaces to their partners by conjugation, and the matching is unique since each source automorphism acts by scalars on every joint weight space. Find that matching by testing one source space against each target candidate by inclusion markings on the original diagrams. Such ordinary diagram tests reduce to ordinary tensor decisions by fixed-signature packing and [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

Split every vertex into the matched spaces and split every pin into its components. Comparisons of the resulting tables are exactly the original comparisons respecting the match. The new automorphisms are vertex scalars. Multiply the sign readout by the known changes from the matched block bases to the external bases. The preceding construction now gives the rigid reduction with the width of the split diagram. More generally it works on any feasible matched block decomposition whose pointwise block stabilizers act by block scalars, under the fixed-sign promise: choose one feasible match by successive ordinary pins when the lists are intrinsic. All comparisons then give the same requested sign.

This construction does not locate hidden weight spaces for arbitrary elementary abelian groups. It also does not kill unknown nonscalar stabilizers. The basic case shows why projective rigidity of a plain tensor and genuine rigidity of an auxiliary comparison can be related without claiming uniqueness of a tensor transporter on its original three spaces.
