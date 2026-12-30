# Recovering a graph from diagonal and adjacency slices

For a connected noncomplete nonbipartite simple graph $Y$ on $N$ vertices take the tensor over a fixed finite field $F$ with independent slices

$$
 E_{11},\ldots,E_{NN}, A_Y.
$$

Allow independent invertible changes in the three modes, without permuting modes. Equivalently the slice space $\mathcal S_Y$ transforms by $M\mapsto PMQ$ for invertible $P,Q$. The third change is uniquely determined by the two bases of slices.

For any input on $n\ge2$ vertices, add a vertex $c$ joined to the old vertices and append paths $c,a,b$ and $c,d,e,f$ and the edge $ad$. The unique maximum degree $n+2$ identifies $c$. Its nonneighbors other than itself form the singleton $b$ and edge $ef$. Their adjacent vertices among the neighbors of $c$ identify $a,d$, then $e,f$ are distinguished. Thus every isomorphism extends uniquely. This graph satisfies all three hypotheses. Small inputs can be handled separately. The join in [Theorem 1](Order.md) also satisfies the hypotheses.

## Theorem 7. Transporters

Every graph isomorphism gives exactly $(|F|-1)^2$ tensor isomorphisms and these exhaust the transporter.

For a rank-one matrix $\operatorname{diag}(x)+\lambda A_Y$ with $\lambda\ne0$, symmetry forces its left and right factors proportional. Its off-diagonal support would then be a clique plus isolated vertices. Thus the only rank-one lines are the diagonal axes. An equivalence must permute them, giving

$$
 Pe_i=a_i e_{\sigma i},\qquad e_i^{\mathsf T}Q=b_i e_{\sigma i}^{\mathsf T}.
$$

The adjacency slice forces $\sigma$ to be a graph isomorphism and $a_i b_j=\lambda$ for a common nonzero $\lambda$ on all oriented edges. The $a_i$ agree along walks of even length, and similarly the $b_i$. Connectedness and an odd cycle give such a walk between any two vertices. Thus both families are constant. Conversely any two nonzero constants work and the third map is forced. Over the binary field the correspondence is bijective. Simultaneous permutations already give monomial changes on the original lists, so restricting to monomial changes there preserves the decision.

Connected bipartite graphs would allow additional scalings. For the left idealizer $\{T:T\mathcal S_Y\subseteq\mathcal S_Y\}$ there is a separate elementary calculation. Each $TE_{ii}$ has just one possible nonzero column and must be diagonal by symmetry. Then $TA_Y\in\mathcal S_Y$ forces all diagonal entries of $T$ equal since there are no isolates. The right idealizer is scalar as well. For independent block sums applying a multiplier to each supported block identity kills off-block entries, leaving a product of scalar algebras. No proper extension of $F$ embeds as a unital $F$-algebra into such a product.

## Theorem 8. Recognition and decoding after arbitrary changes of basis

Reject dependent slices. Form the span of the two-by-two minors of a generic linear combination of slices, as **formal** homogeneous quadratics in the slice coefficients. This uses coefficient arithmetic even in characteristic two. Left and right basis changes preserve the span by Cauchy–Binet and the inverse transformations.

In the original coordinates $(x_1,\ldots,x_N,\lambda)$ this is the span of all quadratic monomials except the $x_i^2$.

* No $x_i^2$ occurs. An induced path $j,i,k$ gives the minor on rows $i,j$ and columns $i,k$ equal to $-\lambda^2$. Such a path occurs along a shortest path between nonadjacent vertices.
* For each $i$ there is an edge $jk$ avoiding $i$, since otherwise the graph is bipartite. The same row and column pattern gives $x_i\lambda$ modulo $\lambda^2$.
* Principal minors now give $x_ix_j$ for $i\ne j$.

Represent a functional on quadratics by its values on monomials, written as the upper triangle of a symmetric matrix and reflected below the diagonal. Evaluation at $v$ gives $vv^{\mathsf T}$, including in characteristic two. Evaluations span the dual by using coordinate vectors and their pairwise sums. Thus the annihilator of the minor span is

$$
             \mathcal D'=\langle v_i v_i^{\mathsf T}:1\le i\le N\rangle
$$

where $v_i$ are hidden coefficient vectors of the diagonal axes. Let $U$ be the sum of its column spaces. For a basis matrix $B$ of $U$ write each annihilator matrix as $BMB^{\mathsf T}$ using a left inverse. On these $N$-dimensional coordinates compute by linear equations the algebra of left multipliers preserving the space of matrices $M$. In the hidden coordinate basis this is the full diagonal algebra, by multiplication with the individual diagonal matrix units. Congruence changes this algebra by conjugation.

Refine the common eigenspaces of a vector-space basis of this algebra by trying all field eigenvalues. The joint lines give the $N$ hidden axes in $U$. Evaluate the slice combination on each line, factor its rank-one matrix, and use the paired column and row bases to put the lines on the diagonal. Any slice outside their span now has the graph as its off-diagonal support, up to simultaneous permutation.

Reject failures of the required dimensions, splittings, ranks or basis tests. Require symmetric off-diagonal support and the graph hypotheses above. Check that the nonzero off-diagonal entries factor as $a_i b_j$ by propagating values on the bipartite graph of row and column indices, starting at value one in each component and checking every equation. Necessity follows from the remaining row and column scalings, absorbing the common multiple into one family. Conversely inverse scalings preserve the diagonal space and normalize the off-diagonal entries to adjacency. The diagonal part can be subtracted. These tests exhibit an equivalence to the recovered graph list. The time is polynomial in $N$ and $|F|$.

Thus GI and isomorphism on this recognizable family are many-one equivalent. Its tensor stabilizer order is $(|F|-1)^2|\operatorname{Aut}Y|$, so the square-order test is complete for the logarithmic-query class in Theorem 1 over any fixed finite field. These results concern the graph family. Decoding leaves the original graph symmetry to be resolved.
