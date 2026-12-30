# Colored separation from differences in Sylow trees

Write $K=\operatorname{Aut}(X)$ for the color-preserving group of a finite graph. Fix a prime $p$ and a constant $d\ge1$. We give a promise under which both answers to colored graph comparison have unique certificates. In particular nonisomorphism has one positive proof. The verifier is given the two graphs alone.

For a generated $p$-subgroup $P\le K$, we will build a polynomial-size relational structure $Z(X,P)$ and give a polynomial-time test called exposure below. One can use fixed additional polynomial-time labels intrinsic to the structure, meaning that all its isomorphisms carry them to matching labels. Fix any such rule once for the whole promise.

**Theorem.** Suppose that for each graph its group $K$ has a normal Sylow $p$-subgroup $P$ and $Z(X,P)$ passes exposure at bound $d$. Then colored graph comparison has unique evaluation on this promise. There is no bound on the number of exposure rounds, the dimensions of the elementary abelian groups at tree nodes or the initial multiplicities of equal tree profiles. The test is performed on the proposed subgroup. Normality of the true Sylow is a promise.

## The structure

Start from the [Frattini trees](../OrbitRotationsAndSylowIntersections/Sylow.md). Use one rooted tree per $P$-orbit, with singleton leaves. At a nonsingleton node $T$ let $A$ be the transitive group induced on it by its setwise stabilizer in $P$. The children are the orbits of $\Phi(A)=A^p[A,A]$. For $v\in T$ the subgroup $\Phi(A)A_v$ is proper, since a maximal subgroup containing the point stabilizer contains the Frattini subgroup. The quotient by $\Phi(A)$ is elementary abelian, so the induced child group
$$
V_T=A/(\Phi(A)A_v)
$$
acts regularly by translations. In particular two children have a well-defined difference, the unique translation taking the first to the second. All children have the same branching profile by transitivity. These trees, groups and difference tables take polynomial time to construct by stabilizers, normal closure and enumeration of the induced regular group of order at most the number of vertices.

For nodes $T,T'$ at the same depth under the same root, transport by an element of $P$ mapping $T$ to $T'$ identifies their difference groups by conjugation. Such elements exist by transitivity on the leaves. Any two choices differ by an element stabilizing one node, inducing a translation on its children. Translations commute, so the identification is independent of the choice. These identifications compose. Hence use **one difference group per root and branching depth**.

The structure has the following elements and relations.

* There is one element per root, labeled by original vertex color, orbit size and branching profile.
* There is one element per member of each difference group, labeled by depth and linked to its root. Include its ternary addition relation. Distinguish the types of elements.
* On ordered root pairs record the number of ordered adjacent vertex pairs across them. On each difference element record the number of ordered adjacent leaf pairs descending from a common node at that depth whose respective children have that difference. Sum over all such nodes of that root.

All arities are bounded. Every isomorphism of colored graphs conjugating the proposed groups induces an isomorphism of these structures. This follows from characteristicity of $\Phi$, and from the choice independence of transport. In particular this holds for every member of $N_K(P)$.

## Exposure and computation of the full isomorphism coset

Initially no elements are exposed. For every remaining element form its profile consisting of its labels and all relation entries with that element in one position and exposed elements in all other positions, keeping the full ordered coordinates. Expose simultaneously all profile classes of size at most $d$. Repeat. The test succeeds if every element becomes exposed. Equalities of profiles within one structure are independent of the ordering of the exposed coordinates. When comparing structures the exposed points must still be allowed to move.

We use [Neuen's hypergraph and string isomorphism theorems, Theorems 1.1 and 2.4](https://arxiv.org/pdf/2002.06997). For fixed $b\ge2$, write $\widehat\Gamma_b$ for groups all of whose composition factors embed into $S_b$. These algorithms restrict a given permutation coset of this type to the maps transporting a hypergraph or a string. They take polynomial time for fixed $b$ on explicit inputs. A coset can be handled by relabeling the target by a representative. Even a decision procedure here suffices to find generators and a representative by successively specifying point images, restricting to stabilizer cosets and testing feasibility. For automorphisms, retain one solution for each feasible image of the next point with earlier points fixed. Such representatives generate by successive cancellation. We use closure of the class under subgroups, quotients and extensions as in the restricted composition factor framework.

Inductively maintain the full coset of maps on the exposed set respecting the conditions imposed so far, starting with the empty bijection. If the exposed set sizes differ or the coset is empty, reject. On the exposed points the group is in $\widehat\Gamma_{\max(2,d)}$. To take a round, do the following.

1. Restrict to maps carrying the collection of remaining profiles with multiplicities to the other collection. Encode each distinct profile as a hyperedge containing markers for its labels and multiplicity and the coordinates of its relation entries with their values. These coordinates are tuples of exposed points with fixed relation and position tags, and values are fixed tags too. Include the exposed points themselves as a separate sort in the underlying domain so the action is faithful. Use all potential coordinates over the two inputs' value alphabets. The domain and edge list have polynomial size by bounded arity. A map on the exposed points acts on the tuples and fixes the tags. Restricted hypergraph isomorphism therefore imposes precisely this condition.
2. Each surviving map carries newly exposed classes to corresponding classes of equal size. Lift it by all bijections within those classes. To generate this extension lift a representative and each source generator by any such choices, then include independent symmetric groups on the newly exposed classes. The kernel is a product of symmetric groups of degrees at most $d$.
3. Impose all relations on the enlarged exposed set by string isomorphism on ordered tuples. Include the point domain in the action, preserving faithfulness. The resulting group is still in the same class.

This is an iterative sequence of polynomial-size group operations, with generators shortened at each stage by [permutation group algorithms](https://arxiv.org/pdf/2002.06997#page=7). Every actual isomorphism survives each step. After exhaustion every surviving bijection preserves all relations. This gives the full structure isomorphism coset. The exposure argument uses the same principle of small color classes as the bounded color refinement application in Neuen's paper.

## Lifting to the leaves

For an allowed structure map, match roots as prescribed and at each corresponding node pair allow all affine maps of children with the prescribed isomorphism of difference groups as linear part. Such a map exists by choosing the image of one child and then using differences. Recurse independently on the child subtrees. This produces a leaf bijection. All choices are allowed, even if they do not conjugate the proposed groups.

For self-maps, the resulting leaf group $E(X,P)$ maps onto the structure automorphism group. The leaf map determines its root map and all child differences, so this projection is well defined. Its kernel acts by translations independently at successive nodes, and is a $p$-group by the filtration fixing successive tree levels. To generate the kernel lift generators of the translation group at each node, acting trivially off that subtree and using difference-preserving bijections below. These generate by canceling successively from the roots down. Lift the structure generators too. Thus
$$
E(X,P)\in\widehat\Gamma_{\max(2,d,p)}.
$$
For two structures lift one representative in addition to the source generators. All allowed leaf maps form precisely this coset by composition and inversion.

Restrict the leaf group or coset to the original colors and adjacency by string isomorphism on points and ordered pairs. For a self-comparison this computes
$$
N_K(P)\ \le\ M(X,P)=K\cap E(X,P)\ \le\ K .
$$
The first inclusion follows since every normalizing map carries differences by the prescribed induced structure map. All constructions of these sets of maps commute with relabeling, regardless of the coordinates used to generate them.

## Why the certificate is unique

Guess the canonical stabilizer table of a $p$-subgroup $P$ for each graph. At point $i$ in input order list each attainable image under the stabilizer of the earlier points and the lexicographically least representative attaining it. These representatives generate the group. Check the permutations, regenerate their group, check its order is a power of $p$, and recompute the table by successive stabilizers and greedy image minimization. Require exact equality in a fixed encoding. This gives just one possible word per subgroup.

Require exposure and check $v_p(|M(X,P)|)=v_p(|P|)$. This is equivalent to $P$ being Sylow. If $P$ is proper in a Sylow group $S$, then $N_S(P)>P$ by the normalizer property of finite $p$-groups. This larger $p$-group lies in $M(X,P)$. The converse follows from $P\le M(X,P)\le K$. The true normal Sylow is unique. Moreover in this case $M(X,P)=K$.

Now compare the two structures and restrict their lifted coset to graph isomorphisms. Any graph isomorphism conjugates the unique Sylows, so it survives. Any surviving map is a graph isomorphism. Deterministically report whether this coset is nonempty. Only the two canonical tables enter the certificate, with no choices of isomorphism witnesses. Trivial input sizes can be decided directly.

## A version allowing many Sylows

Normality can be removed under an alternative promise. Fix an index bound $b$ and a polynomial tree bound as in [the Sylow tree test](../OrbitRotationsAndSylowIntersections/Sylow.md). On each graph require the following.

* The Sylow $p$-subgroups pass exposure.
* The graph on these subgroups with edges $S,T$ when $[S:S\cap T]\le b$ is connected.
* Every edge intersection passes either exposure or the earlier tree bound.

Then both comparison outcomes still have unique certificates. Here is the argument, using [the relative closure and listing lemmas](../OrbitRotationsAndSylowIntersections/Intersections.md). For each Sylow $S$, take the polynomial list of index-at-most-$b$ subgroups there, including $S$ itself and every intersection at an incident edge. For each listed $D$ passing either test form its overgroup $M(X,D)$ inside $K$ containing $N_K(D)$, prioritizing exposure when both tests work. Generate $L(S)$ from these groups. The list and priority rule are equivariant, so
$$
S\le N_K(S)\le L(S)\le K,\qquad
L(kSk^{-1})=kL(S)k^{-1}.
$$
Every Sylow of $K$ inside $L=L(S)$ has the same $L$ by conjugacy within $L$. If some Sylow lies outside, choose a crossing edge $U,V$ with $U$ inside and $|D|=|U\cap V|$ maximal among crossing edges. Then
$$
D<N_V(D)\le M(X,D)\le L(U)=L.
$$
A Sylow of $L$ containing $N_V(D)$ is a Sylow of $K$ and has larger intersection with $V$, so also gives a crossing edge. This contradiction puts every Sylow in $L$. For $k\in K$ conjugate $kSk^{-1}$ back to $S$ inside $L$ and use $N_K(S)\le L$ to obtain $k\in L$. Hence $L(S)=K$.

Guess the canonical table of a subgroup $H\le K$, compute a Sylow $S$ of $H$ by [Kantor's deterministic algorithm](https://www.sciencedirect.com/science/article/pii/0022000085900522), and require exposure, the valuation test for $S$ and equality $H=L(S)$. The test forces $S$ Sylow in $K$, so the only possible table is that of $K$, which passes. Finally use the deterministically chosen Sylows on the two graphs in the lifted comparison. If any graph isomorphism exists, compose it on the target side with an automorphism conjugating the transported Sylow to the chosen target Sylow. Thus restricting to the lifted coset still finds an isomorphism whenever one exists.

## Examples beyond the original tree bounds

**Many identical root profiles.** Use $r$ pairs, each pair of its own color, with identical neighbors within each pair. Add one vertex of a common new color for each subset of the pairs, adjacent precisely to those pairs and with any graph among these new vertices. The full group at $p=2$ consists of independent pair flips. The singleton roots initially share a profile. The pair roots have distinct colors, so exposure distinguishes the singleton roots by their counts to the pairs. The differences in a pair have order at most two as a group. Thus $d=2$ suffices while the initial singleton bucket has factorial greater than any fixed power of the graph order along this family.

**Arbitrarily high dimension in one tree.** Subdivide the six edges of $K_4$ into paths of distinct lengths at least two, obtaining a triangle-free graph $B$. It is rigid, since path lengths fix all six unordered branch pairs, hence all branch vertices and each path pointwise. Write $h=|V(B)|$. On $\mathbb F_2^h$ take the uncolored Cayley graph with connection set
$$
S=\{e_v:v\in V(B)\}\cup\{e_u+e_v:uv\in E(B)\}.
$$
In the induced graph on the neighbors of zero, the only edges are the sides of the triangles $\{e_u,e_v,e_u+e_v\}$ for $uv\in E(B)$. Indeed adjacency between two edge vectors would require a triangle in $B$. The basis elements have degree at least four and the other elements degree two. Thus the induced graph identifies $B$ on the basis and is itself rigid. A vertex stabilizer therefore fixes all neighbors, and the same argument propagates by connectivity. The full group is the translation group.

At $p=2$ the tree has one split of dimension $h$. The recorded ordered adjacency counts identify $S$ by positivity, and the addition relation recovers its neighbor graph by the test that a sum belongs to $S$. Use a fixed intrinsic labeling rule on each such difference group. If the vertices of degree at least four induce a subdivision of $K_4$ as above, distinguish its branch points by their triples of incident path lengths and its path points by path length and distance from the endpoint with smaller triple. Otherwise keep the existing labels. This rule uses only polynomial time and is invariant under all structure isomorphisms. The root and basis are exposed, then all sums by successive rounds of the ternary relation, since the sum of two exposed elements is uniquely specified. So even $d=1$ suffices. The full local affine group has order $2^h\prod_{i=0}^{h-1}(2^h-2^i)$, superpolynomial in the graph order $2^h$.
