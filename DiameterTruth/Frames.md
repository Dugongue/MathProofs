# One distance relation for full truth at any infinite dimension

Let $\kappa$ be any infinite cardinal and $H=\ell^2(\kappa)$. Let $H_{\kappa^+}$ consist of the sets whose transitive closures, including the sets themselves, have size at most $\kappa$. Work in classical set theory with choice. All powers, subsets and quantifiers have full external semantics.

**Theorem.** The following sentence theories have uniform effective translations in both directions.

* The first-order theory of the [diameter graph](Poles.md) $G(H)$.
* Membership truth on $H_{\kappa^+}$.
* Full second-order truth on a pure set of cardinality $\kappa$, allowing arbitrary finitary relations.

Neither a basis nor the cardinal is named in the graph. Write $D_\kappa$ for its set of true sentences under a fixed syntax coding.

## Frames and the cost of two inputs

Use one sign from the pole interpretation. The traces of graph vertices on this copy are all attainable zero sets, using complementation if needed. Choose such a trace $D$ maximal as a distance-four equilateral set, requiring directly that no **point** can be added. This test is first order.

Every such set is infinite. A finite nonempty equilateral set of size $n$ has squared radius $8(1-1/n)$ about its mean, by expanding the pairwise squared distances. A perpendicular displacement of squared length $16-8(1-1/n)$ from the mean extends it. For infinite $D$, fix $p\in D$. The vectors $v_x=x-p$ for $x\ne p$ have squared norms 16 and mutual inner products 8. The averages along a sequence of distinct indices converge to $c$ since for coefficients summing to zero the squared combination norm is eight times the sum of the squares of the coefficients. In particular the difference of averages after $m\le n$ terms has squared norm $8(1/m-1/n)$. Then $\|c\|^2=8$ and $\langle c,v_x\rangle=8$ for every $x\ne p$. Relative to center $p+c$ and scale $\sqrt8$, the points form an orthonormal family. Maximality forces completeness by adding any missing orthogonal direction. Conversely a whole orthonormal basis in this normalization is maximal. A further vector would have equal inner products with every basis vector, necessarily zero by square summability, and zero is at the wrong distance.

In the normalized coordinates $x=(x_i)$ the polynomial

$$
(\|x\|^2-1)^2+\sum_i x_i^2(x_i-1)^2
$$

vanishes precisely at the basis. Multiply by $\epsilon\exp(-\|x\|^2)$ to get an allowed vertex with this zero set. All sums here are continuous polynomials. For example the cubic sum on three inputs is bounded by the product of norms by Cauchy–Schwarz and the supremum bound on a coordinate. For any set $R$ of unordered distinct pairs the form $\sum_{\{i,j\}\in R}x_i^2x_j^2$ is likewise obtained by symmetrizing a bounded four-linear form, using absolute sums over all ordered pairs as a bound. Polynomial growth of the functions and first derivatives is absorbed by the Gaussian. Small positive $\epsilon$ ensures the range and Lipschitz bounds after rescaling. This proves existence of the frame and of the following codes.

* Every subset of $D$ is a trace on $D$, using $\sum_{i\text{ excluded}}x_i^2$ times the same Gaussian factor.
* Every family of pairs is a trace on their definable midpoints, using the quartic sum with $R$ the excluded pairs. At a midpoint the sum is either zero or $1/16$.

Partition $D$ into three blocks and match each of the last two bijectively to the first via pair codes. These requirements are first order and force each block to have size $\kappa$. We now have arbitrary binary relations on the first block by taking one endpoint in a matched copy. For any fixed arity use codes for a domain of tuple names in the first block and binary projections onto that block, requiring exactly one name per tuple. Such codes exist by infinite cardinal arithmetic. Subsets of the names code arbitrary relations. Existentially choose the coordinates around a whole sentence. Every permitted choice gives the same truth.

## Membership and the reverse translation

On subsets of the block code a rooted relation of children to parents. Require that every nonempty subset has a minimal element, distinct vertices have different child sets and the only child-closed subset containing the root is the whole domain. By well-founded recursion send each vertex to the set of images of its children. This is injective by induction on the rank of a common image, using extensionality. Its image is precisely the transitive closure of the singleton of the root value. Conversely every member of $H_{\kappa^+}$ has such a code. Equality is rooted isomorphism and membership is isomorphism to the part below a child, with descendants obtained by intersecting child-closed subsets. All these tests use just the available subsets and relations. This also proves the translation from membership to full second-order truth on the pure set.

Internally in $H_{\kappa^+}$ the largest cardinal is $\kappa$, since all bijections between ordinals in the domain are present. Arbitrary finitary relations on it belong to the domain. For the graph, use rational finite vectors on $\kappa$ as a dense set. A vertex is coded by the sequence of symmetric multilinear coefficients on basis tuples, plus its constant. Require a finite multilinear bound at each degree on rational finite vectors, which gives extension by density. Test the series norm condition using the suprema of the diagonal polynomials on the rational unit ball. The interval and Lipschitz conditions are also tests on the dense set. All codes have hereditary size at most $\kappa$. Equality is agreement on the dense set. Adjacency says that for every positive integer $n$ the absolute difference somewhere on that set exceeds $1-1/n$. This proves the reverse translation even for nonattained distances.

## Small thresholds and small neighborhoods

For each fixed positive integer $m$, replace the edge relation by distance at least $1/m$. Its negation is distance below $1/m$. Two vertices have distance below one exactly when joined by $m$ such short steps, allowing repetitions. Use the triangle inequality and subdivision of the straight segment in this convex family. Thus the theory is unchanged in degree, with the same upper coding.

In the original metric take the closed ball of radius $0<r\le1/2$ about the constant $1/2$ and join pairs at its diameter $2r$. It gives an isomorphic graph for **every** such radius. The bijection is

$$
f\longmapsto \left[x\mapsto \tfrac12+2r\big(f(x/(2r))-\tfrac12\big)\right].
$$

The inverse restores the range and the Lipschitz bound exactly. The two results concern different graphs, one on the full domain with a changed threshold and one on a smaller ball with rescaled diameter.
