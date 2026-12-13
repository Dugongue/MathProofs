# Infinite geodesics of rational lines on one smooth Fano hypersurface

**Theorem.** Assume the Diophantine definition of $\mathbb Z$ in $\mathbb Q$ of [Bhargava and Burungale](https://arxiv.org/abs/2611.16130). There are a fixed smooth Fano hypersurface $X/\mathbb Q$ and a fixed plane conic $p : \mathbb P^1\to X$ with the following properties.

1. On inputs $e\in\mathbb N$, existence of a geodesic ray of rational lines starting at $p([1:2e])$ is $\Sigma^1_1$-complete under computable many-one reductions. The same is true for an infinite simple chain.
2. At some such mark there is a geodesic ray but no hyperarithmetic infinite simple chain.
3. The finite rational line distance between any two rational points of the marked conic is computable, with a separate answer for disconnected points.
4. At every marked input a simple infinite chain exists over **every completion** of $\mathbb Q$. Over each completion all points of the marked conic are at distance at most two from each other.

The metric on rational points counts the minimum number of rational lines in a chain with rational junctions. A geodesic ray consists of successive points $v_0,v_1,\ldots$ at distances $d(v_i,v_j)=|i-j|$. A simple chain here consists of consecutive distinct lines, with $v_i,v_{i+1}$ on the $i$th line and the points $v_i$ pairwise distinct. These conditions prevent spending infinitely many steps on one line or repeatedly changing lines at a single point.

## 1. A computable forest

Use a uniformly computable family of rooted trees $T_e\subseteq\mathbb N^{<\mathbb N}$ whose ill-founded indices are $\Sigma^1_1$-complete. This is the tree normal form of effective analytic predicates. Explicitly one may take all primitive recursive tests on finite strings, requiring the test to pass on every nonempty prefix and adjoining the root. The uniform evaluator is computable. Kleene's normal form expresses any analytic predicate on integers by existence of a function satisfying such tests at every length. Computation times for recursive tests can be included in the function as witnesses. One may also insert a fixed computable tree with a path but no hyperarithmetic path, by [Kleene's theorem, as cited in the proof of Corollary 9.6 here](https://www.cs.uky.edu/~marek/papers.dir/97.dir/recRest.pdf#page=39).

Code the root of $T_e$ by $2e$. Use the odd integers to encode pairs $(e,\sigma)$ for nonempty strings by a computable bijection. Invalid nodes are isolated. The directed parent-child relation $R$ on $\mathbb N$ is computable. Its underlying graph is a forest, and the distance between two codes is computable by listing their finite ancestor sets.

## 2. Projective witnesses

By the Davis–Putnam–Robinson–Matiyasevich theorem and the given Diophantine definition, there is an affine variety with two distinguished coordinates whose rational image is exactly $R\subset\mathbb Q^2$. Include the nonnegative integer conditions on both coordinates. Take projective closure in $(\mathbb P^1)^2\times\mathbb P^m$. Apply [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782) to the original affine open. This gives a projective scheme $Y$ with maps $s,t:Y\to\mathbb P^1$ for which

$$
 (s,t)(Y(\mathbb Q))=R.
$$

For each actual edge a rational witness can be found uniformly by enumeration. No uniqueness or bound on the number of witnesses is needed.

Embed $\mathbb P^1$ as a plane conic and $Y$ by the quadratic Veronese of a projective embedding in a disjoint coordinate block. For each $y\in Y$ include the two lines from its image to the conic points for $s(y),t(y)$. Include the entire conic and witness variety. This is a closed projective scheme $S$ after reduction, since the two families are images of projective bundles over $Y$.

Every line on $S$ is one of these joining lines. Neither block variety contains lines, and projecting a line to either block gives a constant direction whenever defined, since a nonconstant linear projection would produce a line there. The pair of directions is one of the prescribed incidences, as is seen at any interior point. Distinct lines can meet only at a block endpoint. A rational joining line has rational endpoints by intersection with the two rational coordinate subspaces.

## 3. The Fano enlargement

Let $E$ be the finite scheme of roots of $(T^2-13)(T^2-17)(T^2-221)$, which has a point at every completion and none over $\mathbb Q$ as verified in *Preserving bounded-degree rational curves inside a smooth Fano hypersurface*. Form the projective join of $S$ with $E\times\mathbb P^1$ embedded in a third disjoint block. Every rational point of the join lies on $S$ since otherwise projection to the third block would give a rational point of $E$. Thus every rational line on the join lies on $S$, by density of its rational points.

Apply the bounded-curve theorem of that note to the join with step bound one. Its smooth Fano enlargement $X$ has exactly the same rational lines meeting $S$ as $S$ itself. This holds inductively for all rational line chains from the marked conic. Locally one may choose infinitely many distinct points on the third block and on the conic, starting with any specified conic point, and alternate the two lists. The successive joining lines form a simple chain. A common point of the third block also gives the local two-line bound. No local geodesic assertion is needed.

## 4. Decoding the chains

On rational points the line incidence graph starting at a conic vertex is precisely the forest of Section 1 with each edge replaced by one two-edge path for each rational witness. Indeed distinct joining lines meet only at their endpoints. A shortest chain between conic points reduces to a graph path by deleting consecutive repetitions of a line. Therefore the distance between conic marks is twice their tree distance. Distinct conic points outside the valid codes are isolated from all other conic points, and equality of points has distance zero. This proves computability of the marked distance.

Every infinite simple chain from a root passes through alternating conic and witness vertices because each interior junction is an intersection of distinct lines. Each witness has exactly two neighbours, the two distinct endpoints of the underlying edge. Returning to a previous conic vertex is forbidden. Thus the conic subsequence follows an infinite branch of $T_e$. Conversely choose a witness for every successive edge of a branch. This gives a simple chain and in fact a geodesic ray. For the even-indexed vertices the shortest-distance formula gives exactly their index differences. Any shorter subchain, including one between odd-indexed vertices, would shorten a segment between even-indexed vertices by adjoining at most one step at each end.

The passage from a branch to a chain is computable relative to the branch, by searching for a rational witness for each edge. The reverse passage simply reads conic coordinates. This proves both hardness and the nonexistence of hyperarithmetic chains at the chosen Kleene tree. For the upper bound, existence of a sequence of coded rational points and lines satisfying the required arithmetical conditions is analytic. In the geodesic case the assertion that no shorter finite chain exists is itself arithmetical by coding all finite rational chains. This proves both completeness statements.
