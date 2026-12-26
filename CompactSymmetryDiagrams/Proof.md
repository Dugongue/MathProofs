# Full homeomorphism groups of curves and planar minimum spaces

We use curve to mean a connected compact metrizable space of covering dimension one. Our curves will also be path connected. A diagram of maps of curves need not determine their individual homeomorphism groups. We construct curves for which the underlying spaces alone have exactly the prescribed groups, while restriction to embedded curves implements the prescribed homomorphisms.

## 1. Results

Fix a countable relational signature with positive finite arities. Take nonempty compact zero-dimensional metrizable spaces $X$ with closed relations. Homomorphisms are continuous maps preserving the relations. Embeddings are homeomorphisms onto induced substructures.

**Theorem 1.** There is a faithful functor $X\mapsto K(X)$ from these structures and homomorphisms to path-connected curves and continuous maps. It sends embeddings to embeddings, and
$$
\operatorname{Iso}(X,Y)\ \longrightarrow\
\operatorname{Homeo}(K(X),K(Y))
$$
is a bijection and a homeomorphism in the compact-open topologies. Each $X$ occurs naturally as a closed subspace of $K(X)$. For an embedding, the image of the curve is invariant under the full target homeomorphism group exactly when the original image is invariant under the full target automorphism group.

For comparison see [Rosendal and Zielinski on compact metrizable structures](https://arxiv.org/abs/1610.00370) and [Chang and Gao on classification of continua](https://arxiv.org/abs/1510.08969). Here both uniqueness of the homeomorphism over a given isomorphism and the behavior on maps matter. An ordinary interval for each ordered pair would introduce many homeomorphisms fixing the original space pointwise.

A closed permutation group below is a closed subgroup of the permutation group of a countable set, with pointwise convergence on that discrete set. Suppose given a countable category $\mathcal C$ and a contravariant diagram of such groups $G_p$ with continuous homomorphisms $\phi_f\colon G_q\to G_p$ for $f\colon p\to q$. Countable includes finite.

**Theorem 2.** The following conditions on this diagram are equivalent.

1. The congruence test of Section 5 below holds.
2. There is a faithful functor assigning path-connected curves $Z_p$ and topological embeddings $i_f$ with invariant images, with topological isomorphisms $G_p\cong\operatorname{Homeo}(Z_p)$ under which $g i_f=i_f\phi_f(g)$ for all $g\in G_q$.
3. The same holds with all the $Z_p$ realized as full pinned planar minimum spaces of **one fixed matrix** of normalized incidence entries. Every $i_f$ is a binary subtree restriction on those spaces.

In particular every such diagram works when all arrows cancel on the left and all object automorphisms of $\mathcal C$ are identities. This includes every countable poset. Taking a single object and its identity realizes any closed permutation group as the full homeomorphism group of a pinned planar minimum space. Taking the free commutative monoid on countably many generators realizes any countable commuting family of continuous endomorphisms by restriction along commuting proper self-embeddings. In all cases homeomorphisms are of the bare spaces, without any requirement to preserve distinguished points, coordinates or arrows.

## 2. Rigid trees

Take countably many colors. For each color $j$ construct a compact metric tree $T_j$ with two specified distinct leaves $a_j,b_j$. The complements of those two leaves are path connected, are rigid as topological spaces and are pairwise nonhomeomorphic. Each point of each tree admits only finitely many arcs out of it which are pairwise disjoint except at that point, in the sense that the sizes of such families have a finite bound there.

Here are details. Give each color an infinite set of integers at least three, disjoint across colors. Start with an interval with ends $a_j,b_j$. At step $n\ge 1$ choose a fresh interior point on an interval already constructed. Attach $d_n-2$ new intervals of length $2^{-n}$ there, where the $d_n$ enumerate the assigned set without repetition. Choose the points densely in every interval eventually, for instance by taking rational interior points in the original parameter of each interval and scheduling pairs of interval and point indices fairly. Only use points not previously chosen. Use the path metric and complete.

Every tail past step $n$ lies within $2^{-n}$ of the finite tree then present. Nearest-point retraction onto this tree contracts distances and extends to the completion. These retractions are compatible. Compactness follows by total boundedness. For a new point in the completion its successive projections trace nested initial paths from $a_j$ with lengths tending to its distance from $a_j$, yielding a path ending at it. Two distinct points have distinct projections at some finite stage. The finite tree arc between those projections, together with the two tails, is their unique arc. Indeed each interior point of the finite tree arc separates the two directions in the completion. Removing an old point leaves precisely the directions at that point after its last attachment. To see this, any point different from it eventually has a different projection and belongs to the corresponding direction. These direction sets are open by the projection test and path connected by the paths to their projections. Applying the separation argument at all later stages forces the whole arc. A new point is a leaf since paths from the root to any other point separate from its path by a finite stage.

Thus exactly the chosen points have branch orders at least three and each such order occurs once in its tree. Removing $a_j,b_j$ leaves these orders unchanged, since these are leaves and none is the sole point of a direction. The branch points are dense, giving all the claimed rigidity. In particular a homeomorphism between two copies of a twice-punctured tree must be the canonical identification. This remembers the two ends in order by continuity.

## 3. The construction

First make a compact zero-dimensional space $D$. Take the topological disjoint sum of the following compact summands, and add one point $\infty$ whose neighborhoods contain all but finitely many whole summands.

* The original $X$.
* For each relation symbol $R$ of arity $l$, one copy of the closed set $R^X\subseteq X^l$, called its tuple summand.
* For each such symbol and $1\le i\le l$, another copy of $R^X$, called its position-$i$ summand.

Use the usual one-point compactification topology, with $\infty$ isolated in case of a finite sum. Thus $D$ is compact metrizable and has a clopen base. Give each summand a distinct unary mark and give $\{\infty\}$ its own mark. All marks are closed.

Take three closed binary relations on $D$.

* $F_0=D^2$.
* $F_1$ joins each tuple to each of its position copies, directed in that order. Include also $\{\infty\}\times D$.
* $F_2$ joins each position copy to the corresponding coordinate of the tuple in $X$, directed in that order. Again include $\{\infty\}\times D$.

They are closed because over each clopen source summand they are closed, and the whole exceptional source fibre is present. Every homomorphism of original structures acts on this system by the given map on $X$, coordinatewise on tuples and their position copies, and fixing $\infty$. This action is continuous, including at $\infty$ since summand names are preserved. Every isomorphism of these marked systems comes uniquely in this way. Indeed the position indices, tuple links and coordinate links determine each tuple by its entries, and the inverse gives reflection of all relations.

We now build $K(X)$. Start with $D$. Use a separate tree color for each $F_i$. For every $(v,w)\in F_i$ glue a copy of the corresponding tree with $a_i$ at $v$ and $b_i$ at $w$. Coincident ends are allowed. In addition use countably many fresh loop colors $j$. Their parameter sets $C_j\subseteq D$ are the individual unary marks and infinitely many repetitions of $D$. For each $v\in C_j$ attach a copy of $T_j$ with both ends at $v$.

The topology is important. Use compact products $F_i\times T_i$ for the first three colors. For the loop colors let $U$ be the one-point compactification of the topological disjoint sum of their trees, with added point $\dagger$. Use the closed subspace
$$
(D\times\{\dagger\})\ \cup\ \bigcup_j (C_j\times T_j)
\quad\subseteq D\times U.
$$
Identify $D\times\{\dagger\}$ with the starting $D$. From the disjoint sum of this compact space and the three compact products, take the endpoint quotient described above. The endpoint loci together with $D$ are closed. Their map to $D$ is continuous, including in the tail of loop colors where it is projection. Thus the equivalence relation is closed and the quotient compact metrizable. Here one may use that a Hausdorff quotient of a compact metric space has a countable base, obtained by taking complements of images of complements of finite unions of basic open sets. The copy of $D$ is embedded. The space is path connected because every point joins an end and $F_0$ joins every ordered pair of points in $D$.

On homomorphisms use the indicated map of $D$ on parameters and the identity on each tree coordinate. This respects the endpoint quotient, is continuous by the product construction, and is functorial. Faithfulness follows on $X$. An embedding gives an injection also on the interiors of all the pieces and thus a topological embedding by compactness.

## 4. Recovering the system

The set $D$ is intrinsic. It consists exactly of the points from which arbitrarily large finite families of arcs emanate with pairwise intersection equal to that point. For points in $D$ take arcs in the different loop copies. The complement of $D$ is open and is the disjoint sum over colors of products of zero-dimensional parameter spaces with twice-punctured trees. This follows because the open saturated complement before taking the quotient is unaltered. Its path components are precisely the individual punctured trees. At any point in this open set, initial segments of arcs must stay in its path component. The finite order at that point in the tree gives the required bound.

A homeomorphism therefore acts on $D$ and permutes the punctured trees. Rigidity in Section 2 forces their colors and all internal coordinates. Limits in the original interval towards its two ends give the two attachment points in order, including for coincident ends. Thus the map on $D$ respects and reflects every $F_i$ and unary mark. There is only one piece of a given color with specified ordered ends. We conclude that the homeomorphism is induced by exactly one original isomorphism.

Restriction to $X$ is continuous for compact-open topologies. Conversely uniform convergence of isomorphisms on $X$ gives uniform convergence on $D$. This holds on each tuple or position summand by finite products and on all of them together because tails are uniformly close to $\infty$. It gives uniform convergence on each of the three parameter products and on the compact loop space, where the tree coordinate stays unchanged. Uniform continuity of the target quotient map gives uniform convergence on the curves. For the invariant image assertion, a target automorphism stabilizing the original image acts there by an automorphism of the induced substructure, and so stabilizes the image curve by functoriality. Conversely the original image is the intersection of the image curve with the target's original summand.

### Dimension

In any compatible metric, there are continuous maps from $K(X)$ to finite graphs with arbitrarily small fibres. To see this, partition $D$ into small clopen sets, taken as vertices of the finite graph. Retain finitely many loop colors and all three binary colors. For each retained color and each occurring ordered pair of partition cells use a separate finite subtree from the construction of that color and attach it by the corresponding endpoints to the two vertices. This allows loops. Project each retained tree onto its finite subtree, and send omitted loops to their attaching vertices. The resulting map is continuous by the quotient construction, since the partition is clopen and the whole omitted tail maps by the partition of the first coordinate.

For any tolerance $\epsilon>0$, the omitted loops can first be chosen to lie within $\epsilon/6$ of their attaching points, uniformly by compactness of the loop space and continuity of the quotient map. In each of the finitely many retained products, making the parameter cells small and taking the finite subtree sufficiently late ensures that two points with identical image away from graph vertices have distance less than $\epsilon/3$ in the curve. Indeed their parameters are close, their tree coordinates lie within twice the retraction error, and the quotient maps are uniformly continuous. Points projecting to a tree end are likewise within $\epsilon/3$ of the corresponding attachment point. With cells of diameter less than $\epsilon/3$, every fibre has diameter less than $\epsilon$.

For any given finite open cover, take $\epsilon$ smaller than a Lebesgue number. The map to the finite graph is closed, so each fibre has a neighborhood pulled back from the graph and contained in a cover member. A finite graph has open refinements of multiplicity at most two by sufficiently fine subdivision and open vertex stars. Pulling these back proves dimension at most one. Nontrivial connectedness gives equality, proving Theorem 1. $\square$

## 5. Restriction diagrams

Here is the congruence test from *Which diagrams of groups are restriction diagrams?* Form arrows $(f,a)$ for $f\colon p\to q$ and $a\in G_p$, with composition
$$
(f,a)(h,b)=(fh,\phi_h(a)b).
$$
Test for the existence of an equivalence relation on each set of parallel arrows, compatible with both compositions, such that in the quotient

* the original arrows $(f,1)$ remain distinct for distinct parallel $f$, and the group arrows $(1_p,a)$ remain distinct for distinct $a$ at $p$;
* all arrows cancel on the left;
* every invertible endomorphism is one of the group arrows.

Any realization as in Theorem 2 gives such a quotient by identifying equal maps $i_f a$. Indeed the restriction law gives the displayed multiplication, embeddings cancel on the left and the full homeomorphism groups are prescribed.

For sufficiency we use Theorem 2 of the cited paper. It gives a faithful diagram of nonempty countable simple graphs with induced embeddings, invariant images and full automorphism groups realizing the homomorphisms. When the category is left cancellative with trivial object automorphisms the equality congruence works and noninvertible arrows can be taken proper.

To apply Theorem 1 to a countable graph, compactify its discrete vertex set by one added point, isolated for a finite graph. Mark the added point by a unary predicate. Use the ordered adjacency relation together with **all** pairs having at least one coordinate the added point. This is closed. An induced embedding extends by sending added point to added point. The extension is continuous by injectivity and it preserves and reflects both relations. The full automorphism group is unchanged topologically. Indeed pointwise convergence of permutations implies uniform convergence on the compactification since all but finitely many points are near the added point and the preimages under the limit of each exceptional point eventually map correctly. Conversely uniform convergence implies eventual agreement at each isolated vertex. Thus Theorem 1 gives exactly the curves and arrows of condition 2. A proper embedding remains proper.

Finally use *All countable diagrams of compact spaces in a single planar discrepancy problem*. Its fixed matrix has finitely many columns per site of a rooted binary tree times two discrete nonnegative integer coordinates. For a fixed positive integer $C$, every entry is zero or $1/C$ and every column has $C^2$ nonzeros. A planar configuration assigns a unit vector $u_k$ to each column. The discrepancy is
$$
\sup_i\left\|\sum_k M_{ik}u_k\right\|_2 .
$$
The minimum is $1/C$. Use the product topology modulo a simultaneous orthogonal map and pin the Gram entry of two specified columns. The cited theorem realizes every countable diagram of compact metrizable spaces and continuous maps by homeomorphisms onto the entire pinned minimum spaces, using one pin value per object. Each arrow becomes restriction to a binary subtree, meaning the site indexed by a tree word $c$ reads its columns from $wc$ for a fixed word $w$ assigned to that arrow, leaving the other two site coordinates unchanged.

Apply this to the constructed curves and their embeddings. Conjugation by these homeomorphisms transports the **full** homeomorphism groups with the compact-open topology. Equal composites agree as maps on the pinned spaces. No claim of equality of the binary words is required. This proves condition 3, which implies condition 2 directly. Theorem 2 follows. $\square$

## 6. A continuous family of pins

There is also simultaneous control of uncountably many spaces, as a family over a parameter space.

**Theorem 3.** In the same fixed matrix, let $P$ be a compact zero-dimensional metrizable space and let $Y\subset P\times Q$ be closed, where $Q=[1/4,3/4]^{\mathbb N}$. There is a continuous injection $t$ from $P$ to Gram pin values and a homeomorphism over $P$ from $Y$ to the family of pinned planar minimum spaces at $t(p)$. A prescribed pin may have empty fibre. In particular:

* One Cantor set of pin values realizes all compact metrizable spaces.
* There is a continuous injection of the Cantor space of all simple graphs on $\mathbb N$ into the pin values with path-connected curve fibres. For any two graphs the isomorphisms correspond bijectively and homeomorphically to **all** homeomorphisms of the corresponding fibres. This correspondence preserves composition and identities.

**Proof.** We use the local presentation in Sections 1–3 of *All countable diagrams of compact spaces in a single planar discrepancy problem*. Here are the precise features needed. Trees have a label in $Q$ at each node of the rooted binary tree. The zeroth coordinate is $1/4+m/2$ with mark $m$ either zero or $2^{-i}$ for a nonnegative integer $i$. Each basic open cylinder specified by finitely many strict dyadic bounds on node coordinates has a finite test block over one fixed instruction alphabet. A block excludes the cylinder on every subtree. Its accumulator begins and ends at one. Each tested coordinate and threshold is loaded anew before use. There is an idle symbol. A reset of the data field alone is a different symbol, legal anywhere between blocks, without affecting any later test.

If the string of instructions is $(d_j)_{j\ge0}$, with alphabet numbered from zero to $D-1$, the value
$$
\theta=\sum_{j\ge0}\frac{2d_j}{(2D)^{j+1}}
$$
is a continuous injection of the string space into $[0,1]$, by separation of the digit intervals. Pinning the distinguished Gram entry to $1/2+\delta(1+\theta/2)/2$, for the fixed constant $\delta>0$ in that construction, selects precisely this string and root mark one. The planar minimum configurations modulo the common orthogonal action then recover precisely the trees of that mark passing all tests. Recovery of tree coordinates is continuous in the configuration by the dot-product formulas, and all auxiliary fields are unique.

Use a closed family of trees over $P$. For each $p$ include the tree with every label coordinate $1/4$. Also for each $(p,y)\in Y$ include the same tree with the root label replaced by the mark-one label with remaining coordinates $y$. The family is closed by compactness, and each fibre is invariant under subtree restrictions.

List a countable collection of rectangles covering exactly the complement of this family in the product of $P$ and the full tree cube. Each rectangle has a clopen parameter set and a basic open cylinder as above. For each rectangle reserve a block of the length of its cylinder test. On parameters in its clopen set use that test, and elsewhere fill its block with idle instructions. Interleave one instruction per member of a countable separating clopen family of $P$, choosing reset for membership and idle otherwise. Pad lists if finite. Every symbol now depends continuously on the parameter, and different parameters give different strings. The root tests give exactly the stated closed family, since for its members the extra subtree tests hold automatically. The mark-one requirement selects exactly $Y$.

This gives the injection $t$ and the required fibrewise bijection. Over $P$ the collection of pinned minima is compact since it is cut out by the closed Gram condition inside the product of $P$ and the compact space of minimizers modulo the common orthogonal group. The continuous map recovering $(p,y)$ is a bijection to $Y$, hence a homeomorphism.

For the first consequence take one bit per basic open set of $Q$ and let the fibre be the complement of the union of the sets with bit one. The total family is closed. Every compact metrizable space embeds as a closed subset of $Q$, for instance using distances to a countable dense set after bounding and rescaling, so all occur.

For the second consequence use the compactified graphs of Section 5, now with a common underlying space $\mathbb N\cup\{\infty\}$. All admit injective homomorphisms into the compactified complete graph on the same domain, via the identity. Thus their curves are naturally embedded in the curve for that complete graph. Indeed the construction on an injective homomorphism is one-to-one by the coordinate description even if it does not reflect relations.

This is a closed family in the product of the graph parameter space and the latter curve. To see this first observe that the membership relation for an ordered pair in a compactified graph is closed jointly in graph and pair. Failure requires two finite coordinates and a missing edge, or equal finite coordinates. Thus membership of points in the subspaces $D$ of Section 3 is closed jointly on each clopen summand, and the extra point is always present. On these subspaces each of the three binary relations and each unary mark is just the restriction of the corresponding relation or mark for the complete graph. Therefore the families before the endpoint quotient are closed in each of the three products and in the compact loop space, including its limit summand. Their images are compact after the quotient. Embed the common curve in $Q$ and apply the first assertion of this theorem. Transporting by the fibre homeomorphisms gives exactly the claimed correspondence by Theorem 1. $\square$
