# Rigid graph comparison from tuple orbits without invariant direct factors

Fix $b\ge1$. Say that a permutation group $H$ on $\Omega$ satisfies the **factor bound** if there is an internal direct product
$$
                       H=\prod_{a\in I} H_a
$$
in which every point stabilizer splits as a product of its intersections with the factors, and each $H_a$ acting on $\Omega$ has a base of size at most $b$. A base is a tuple whose pointwise stabilizer in the indicated group is trivial. The trivial group is allowed as the empty product.

**Theorem.** For graphs with their full automorphism groups supplied, the factor bound suffices for a polynomial-time reduction to a single pair of rigid graphs. The reduction and the recovery of original isomorphisms need neither the factors nor any choice of them transported by an isomorphism. A given correspondence on the reduced data can be lifted greedily to the lexicographically least original comparison. For lifting it suffices that the target have the factor bound.

This eliminates the normalizer-invariance condition of [canonical direct factors](Cartesian.md). For example, let $\mathbb F_p^{s+1}$ act on $s$ copies of $\mathbb F_p^2$ by addition of $(a_0,a_i)$ on copy $i$. The individual coordinate factors have base one and meet the condition here, although the finest normalizer-invariant compatible splitting has a single factor of base size $s$. This action is realizable as a full group. Use separate colors for the copies, label ordered pairs within each copy by their differences, and between copies record equality of the first coordinates. These relations force independent translations with a common first component.

An independent [algorithm for compatible factors](CompatibleFactors.md) tests the bound from generators. We use that result only in the applications to groups of unknown completeness. The tuple construction and lift below do not require this test.

## 1. The records

Allow fixed vertex colors and ordered pair labels, including absence of edges. Let $X$ be the graph and let $H\le\operatorname{Aut}(X)$ be the supplied group. Set $r=b+1$. Use the following data.

* For every length from $1$ through $r$ put a node for each $H$-orbit of ordered tuples of that length. Include repetitions in the tuples. Record length, orbit size, equality pattern, colors, ordered pair labels, and projections to all nonempty increasing subsequences.
* For each length through $b+r$ record which lists of nodes on all nonempty increasing subsequences of length at most $r$ occur together on one tuple. Keep a single record per distinct list in fixed position order.

There are polynomially many tuples of these bounded lengths. Their orbits are obtained by traversal under the given generators. Use standard position vertices and one relation vertex per distinct record to realize these data as a colored simple graph. Label projections by positions. All auxiliary vertices are determined by the nodes and incidences they record. For positive integer color names in a common polynomial alphabet one can remove colors by attaching paths of lengths $1,2,3+c$ to each vertex of color $c$. The old vertices have degree at least three and all extensions are unique. The empty case can be treated separately.

An isomorphism of original graphs conjugating the supplied groups necessarily induces a correspondence of these records. This applies to every isomorphism when both groups are full.

## 2. A polynomial extension test

Suppose $\theta$ is an isomorphism of the records from $(X,H)$ to $(Y,G)$. Denote the node of a source tuple $s$ by $[s]$. We say a map realizes $\theta$ if it sends every tuple $s$ of length at most $r$ into $\theta([s])$.

For a partially prescribed point map $f$ with domain $D\subseteq V(X)$ use this test.

For every source tuple $t$ with $1\le |t|\le b$, require at least one target tuple $t'$ in $\theta([t])$ such that
$$
                         (t',f(x))\in \theta([(t,x)])
                           \qquad(x\in D).
$$
Different $t$ may have different witnesses. There is no comparison of their choices across tests. All possible witnesses for each test can be tried in polynomial time. Every partial map extending to a realization passes.

**Claim.** If $G$ satisfies the factor bound, the test is sufficient. This includes $D=\varnothing$, so every record isomorphism lifts.

To prove it, fix any witnessing decomposition $G=\prod_a G_a$ for the argument. On a target vertex orbit $\Lambda$ take the coordinates
$$
                 \Lambda_a=\Lambda\Big/\prod_{c\ne a}G_c.
$$
These are sets of orbits, and the natural map $\Lambda\to\prod_a\Lambda_a$ is a bijection. Indeed identifying $\Lambda$ with a coset space of $G$ at any point, the stabilizer splits and the cosets are products of the corresponding cosets in the factors. On an ordered product of specified vertex orbits, two tuples are in the same $G$-orbit if and only if their coordinate tuples are in the same $G_a$-orbit for every $a$. This uses the independence of the factors, without any restriction on how many of them move a vertex.

For each $a$ choose in the target a base of length at most $b$ for $G_a$. Any tuple in its $G$-orbit is also such a base, since $G_a$ is normal. Take $t_a$ to be a representative in the source node mapped by $\theta$ to that orbit. Choose a target representative $t'_a$ passing the extension test for $t_a$. These choices are made separately for each factor.

For every source point $x$ take the target vertex orbit $\Lambda(x)=\theta([x])$. The node
$$
                      \theta([(t_a,x)])
$$
determines a single $a$-coordinate in $\Lambda(x)$ over the prefix $t'_a$. Indeed its prefix projection is the orbit of $t'_a$, so there is an extension. Any two extensions differ by the stabilizer in $G$ of $t'_a$. The stabilizer splits, by intersecting split point stabilizers, and its $a$ component is trivial by the base condition. This proves uniqueness of that coordinate. Combining all the forced coordinates gives a point $F(x)\in\Lambda(x)$. For $x\in D$ the test forces $F(x)=f(x)$. For a trivial group the product is empty and the target vertex orbits are singletons.

Consider any $s$ of length at most $r$. The simultaneous record on $(t_a,s)$ ensures that there is a target tuple realizing all indicated subtuple nodes. Align the prefix with $t'_a$ by a target group element. The suffix belongs to $\theta([s])$ and each of its $a$-coordinates is forced by the corresponding one-point extension. Thus the $a$-coordinate tuple of $F(s)$ lies in the $a$-projection of $\theta([s])$. This holds for each factor, so by the product description $F(s)$ belongs to $\theta([s])$ itself.

The equality patterns on pairs imply injectivity, and the recorded singleton orbit sizes imply that the two domains have equal size. Colors and pair labels imply $F$ is a graph isomorphism. It induces $\theta$ on all nodes and therefore on their simultaneous records. This proves the claim.

In fixed source point order, try each target point in order and use the extension test to retain the first choice that passes. Induction gives the least realization in polynomial time. Even the choices of the source representatives $t_a$ in the proof never enter this procedure.

## 3. Rigidity and cosets

When both groups are full and satisfy the bound, the graphs are isomorphic exactly when their record graphs are. For a self-comparison every record automorphism lifts to an actual graph automorphism. Such an automorphism belongs to the full group, so fixes each tuple orbit. Hence the record graph is rigid. There is one comparison of the records for an isomorphic pair, and its lifts are the entire comparison coset.

Independently of fullness, the point permutations of the target preserving all its tuple nodes individually are exactly $G$ under the factor bound. Indeed fix a base for each factor as above. Given a node-preserving permutation, align the image of each base by a group element. The one-point extension argument forces the permutation's action on that factor coordinate everywhere. Thus its action is a single product of the indicated coordinate actions. This also shows why distinct lifts of a record isomorphism differ by $G$ on the target.

## 4. Verifying a proposed group

Write $\mathcal B_b$ for the factor bound, always measured on the whole given point set. It is hereditary under taking pointwise stabilizers. Indeed the stabilizer of an arbitrary set of points is the product of the corresponding factor stabilizers. The new point stabilizers still split, and the former bases continue to work on subgroups. This property does not require inheritance by arbitrary subgroups.

For $\mathcal C\in\{\mathsf P,\mathsf{NP},\mathsf{UP}\}$ the following two assertions are equivalent.

1. Graph rigidity belongs to $\mathcal C$.
2. The total language of pairs $(X,H)$ with $H=\operatorname{Aut}(X)$ and $H$ satisfying $\mathcal B_b$ belongs to $\mathcal C$.

For the reverse implication use the trivial proposed group. For the forward direction check membership of the generators in the graph automorphism group and test $\mathcal B_b$ by [compatible factors](CompatibleFactors.md).

Apply the [maximum-orbit argument](MaximumOrbits.md). For clarity, at each stage take a point $x$ in a largest orbit of the current proposed group on the as yet unmarked vertices. Compare the graph with a new mark at $x$ to the graph with that mark at $y$, for every $y$ in another equally large orbit. Supply the two corresponding point stabilizers of the current proposed group. Then permanently mark $x$ and continue with its stabilizer. In every comparison both groups satisfy $\mathcal B_b$ by heredity.

Construct the two record graphs and require their nonisomorphism by testing rigidity of their disjoint union, making each component connected first with a new common root color and edges from the root to every old vertex. Use a shared color alphabet and erase colors by asymmetric paths. With the full proposed group each comparison is between nonisomorphic marked graphs with full groups. Its two record graphs are rigid and nonisomorphic. All rigidity tests pass.

For a proper proposed group there is a last stage with strict inclusion $K<L$ between the current proposed and true groups. At that stage $K_x=L_x$. Thus $Lx$ strictly contains $Kx$. For $y\in Lx\setminus Kx$ one has
$$
                     |K_y|\le |L_y|=|L_x|=|K_x|.
$$
Maximality of $|Kx|$ forces equality throughout. Hence $y$ is tested, and both supplied groups for this comparison are full. The marked graphs are isomorphic and so are their record graphs, forcing a failed rigidity test. This suffices whatever happens on the other comparisons. Polynomially many tests are conjoined in fixed order, giving a unique word for the true positive case when using UP.

## 5. Recovering the full group and deciding comparisons

Under rigidity in UP, the class of graphs whose full group satisfies $\mathcal B_b$ has a UP recognizer with the full group as output on the unique accepting computation. Guess the canonical group encoding from successive point stabilizers, verified by orbit operations. Specifically use all possible next images in each stabilizer and the lexicographically least permutation for each, with fixed lengths and forced padding. These generate by stripping successive images. Recompute the encoding in the generated group by minimizing successive images inside cosets and apply Section 4. Only the full group can pass.

Positive comparison with the source in this class is therefore in UP. Check the source certificate and take the least isomorphism in its right coset under the source group, tested by the same pointwise minimization. Nonisomorphism with both inputs in the class belongs to UP by certifying both groups and applying the rigidity test on the two record graphs. The NP counterparts hold with possibly nonunique words under rigidity in NP.

Under rigidity in P, even the class itself and the two restricted comparison languages are in P. Here are details for the step of finding the group. Start with the trivial subgroup of automorphisms and run the maximum-orbit procedure, skipping individual comparisons if either of their supplied groups fails the factor test. One must not require the current subgroup itself to qualify. On the remaining comparisons try to find a correspondence of the record graphs by rigidity tests, pinning images successively. For two rigid graphs all such pinning queries are valid because further colors preserve rigidity. The disjoint-union test decides nonisomorphism for each query.

Check every found correspondence directly, try the lift in Section 2 and check the resulting original map including all current marks. A successful map taking $x$ to $y$ enlarges the starting subgroup of that round, since any member of that subgroup preserving the prior marks belongs to $K$. Adjoin it and restart. Each enlargement at least doubles the order. All attempts can be kept within the same polynomial bounds even on incorrect groups.

If the true group satisfies $\mathcal B_b$ and the starting subgroup of the round is proper, the last strict stage supplies a comparison with both stabilizers full and satisfying the bound by heredity for the **true** group. It cannot be skipped, and rigidity search and lifting succeed on it. Thus when no enlargement is found, apply the total test of Section 4 to the resulting group. It accepts exactly for inputs in the class and supplies the full group there. This proves the deterministic assertion.

Unconditionally, fix any polynomial-time isomorphism invariant of colored graphs and require that it distinguish each pair of records in the maximum-orbit procedure for the full group. With this extra source condition and the factor bound, positive comparison is in UP. Use inequality of the invariants instead of the rigidity tests in Section 4. The decisive comparison for a proper subgroup necessarily has equal invariants. For the full group the extra condition is exactly what ensures acceptance. This condition need not hold in general.

The reduction does not prove rigidity in UP. It separates the role of that question from a choice of direct factors that can fail to be invariant even on elementary abelian actions.
