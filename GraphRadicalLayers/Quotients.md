# Separating vertices by unnamed prime quotients

This is an independent sufficient theorem. It allows many orderings of the same coordinate set and does not need the tests on normal prime cores. A coordinate can be constant on very large sets. The joint map need only be injective, with arbitrary dependencies among its values.

Let $X$ have $n\ge2$ vertices and transitive full group $G$ with transitive solvable radical. For each prime $p\mid n$ consider the $G$-invariant partitions into **$p$ parts**, with no names for the parts. Optionally retain only those passing a fixed polynomial-time predicate of the graph and the single partition, invariant under transport. It cannot use the group. For instance bound the number of neighbors of a vertex across its own part.

Each retained partition is represented by a projective point of
$$
                   W_p=\mathbb F_p^{V(X)}/\langle\mathbf1\rangle .
$$
In fact the induced group on $p$ parts is primitive and has a transitive solvable normal subgroup. A minimal nonidentity normal subgroup inside that subgroup is elementary abelian and transitive, hence regular of order $p$. Its centralizer is itself, so it is unique among minimal normal subgroups. Label the parts by $\mathbb F_p$ so that this subgroup acts by translations. The whole action is affine since it normalizes the translations. Labels are unique up to affine change. Thus the resulting function $f$ on vertices, taken modulo constants and nonzero scalars, gives the claimed point. Conversely a surjective function spanning an invariant line modulo constants defines such a partition, with that same projective point. Indeed its affine action is transitive and contains the unique translation subgroup of order $p$.

Write $\mathcal D_p$ for the resulting projective points and $r_p$ for their span dimension, using zero for an empty list. Let $b_p$ be the number of **independent subsets** of $\mathcal D_p$, including the empty set. Fix $a\ge1$.

**Theorem.** Suppose the retained partitions jointly separate vertices and
$$
                         \prod_{p\mid n} b_p\,p^{2r_p}\le n^a .
                         \tag{1}
$$
The full group and both comparison outcomes admit the unique polynomial-time computations of the main theorem. No orderings of coordinates, bases or groups are supplied. Separation embeds $G$ into a product of affine line groups, so this particular class is metabelian. It need not have polynomially many invariant chains or bounded multiplicity of a character. An optional predicate must be the same on both inputs.

## 1. Finding the coordinates from any transitive proposal

Use the canonical word for $H\le G$ as in the main theorem, requiring transitivity of its radical. For $p\mid n$ take the permutation representation on $W_p$. To find all invariant lines, start with that space and for each generator replace each current space by its intersections with the generator's eigenspaces over $\mathbb F_p$, discarding zero spaces. The spaces form a direct sum inside $W_p$ at each step, so there are at most $n-1$. No diagonalizability or commutation is assumed. The surviving spaces contain all common eigenlines and the group acts by scalars on each space.

Even **listing the vectors** in each final space takes polynomial time. For a basis of a space of dimension $d$ choose representatives vanishing at one vertex $x_0$ and form their joint map $v$ into $\mathbb F_p^d$. Its values span by independence. For each $h\in H$ we have
$$
                           v(hx)=s_h v(x)+t_h
$$
with a common nonzero scalar $s_h$. These affine transformations form a group since the values contain zero and span. Its translation subgroup is a subspace $U$ and the quotient is cyclic, embedded in $\mathbb F_p^\times$. The image of $v$ is the orbit of zero. It contains $U$ and modulo $U$ it lies in the span of the displacement of a single generator of the cyclic image, by iterating a scalar affine transformation. Consequently $d\le\dim U+1$ and $p^d\le p|U|\le pn$.

Normalize each projective point once, test surjectivity, and apply the prescribed predicate. This gives exactly the retained $H$-partitions. In particular **every true retained point survives**, since its function already transforms affinely under $G$ and hence under $H$. Ranks and independence in this statement refer to the ambient $W_p$, independently of which group produced the lists.

Compute ranks. Enumerate independent subsets in increasing index order by appending only points increasing the rank. Stop and reject if (1) is exceeded on the proposal. Each partial subset is itself counted. Require separation as well. For each simultaneous choice of independent subsets, one per prime, keep it if its coordinates separate vertices. At least one choice consisting entirely of true points exists for any passing proposal on the promise. Indeed take a basis from each true list. Equality of its function values forces equality for every true function, since the missing constants cancel.

## 2. Fullness and comparison

For each retained separating choice, label vertices by their distinct coordinate tuples. Try all maps preserving each coordinate direction with an independent affine map on its values. This takes at most $\prod_p p^{2r_p}$ trials. Test directly whether each maps the displayed vertex set onto itself and preserves adjacency. Require every resulting permutation to lie in $H$. A choice of true bases covers all of $G$, proving $H=G$. Conversely the true word passes, and no choices add paths.

For two recovered groups take one deterministic separating basis choice on the source. Try all target choices with the same numbers of coordinates at each prime. Every graph isomorphism transports the source projective points to a choice on the target by the uniqueness of affine coordinates, and preserves independence. Fix representatives of all points and try the affine value maps indexed by **source** coordinates before permuting the coordinates. We must decide whether some prime-preserving bijection of the coordinates now matches the displayed vertex sets and adjacency. Trying all such bijections explicitly could cost a factorial.

Use [Luks's hypergraph isomorphism algorithm](https://doi.org/10.1145/301250.301427) as follows. For each coordinate of prime $p$ use one main vertex and two sets of $\lceil\log_2 p\rceil$ bit vertices for the two argument slots. Mark the main and bit vertices by singleton edges. Join each bit vertex to its main vertex. Give them types by joining them to fixed markers, one type for each prime on main vertices and one for each slot and bit position on bit vertices. Put the markers on a rigid tree with three arms of pairwise distinct positive lengths, using enough vertices for all markers. The ordinary edges on vertices without singleton edges recover the tree, so all markers are fixed.

For each ordered pair of graph vertices insert an edge containing the bit vertices for the one bits of the two coordinate tuples, three reserved markers and a marker for the adjacency bit, using separate markers for all roles. The tuples on the source have already undergone the proposed affine value maps. These edges have size at least four. The incidence rules force each permutation to move bit positions with their own coordinate and no others. The long edges encode exactly the ordered pairs in the displayed set with their adjacency bits, including the diagonal. Thus matching hypergraphs is equivalent to the required comparison. A representative is recovered by successively prescribing images of main vertices with extra individual markers and asking for an extension.

If $l$ coordinates are used, the total vertex count is
$$
      O\left(l+\sum_p r_p\log_2 p\right)=O(a\log n)
$$
by (1), including all markers. In the comparison take $n$ to be the common order, dealing with unequal orders by emptiness. The single-exponential algorithm therefore runs in polynomial time. A successful map and the full source group give the complete comparison coset.

More explicitly, group the product in (1) over matched choices and maps. There are at most $n^a$ combined trials on each input or comparison, with $O((1+a\log n)^2)$ hypergraph queries per comparison trial. With a bound $C a\log_2 n$ on hypergraph vertices and time $O(2^{k v})$ on $v$ vertices, the total path time is
$$
                  O(n^{a+Cka+e+3})
$$
where $O(n^e)$ covers polynomial preprocessing, the chosen predicate, the cost per visited subset and the nonrecursive work per trial. Enforce the same caps on all proposals. The acceptance table is exactly that in the main theorem. $\square$

## 3. The rank factor is automatic

In fact $\prod_p p^{r_p}\le n^2$. Thus a polynomial bound on the product of the numbers of independent subsets alone suffices, with a possible increase by four in $a$. In particular $O(\log n)$ retained partitions altogether suffice if they separate vertices.

To prove the bound use any transitive group in the preceding argument. In $W_p$ split the span of the retained lines into spaces with common scalar character $\chi$. These spaces sum directly, as seen in the successive eigenspace intersections. Let $t_p$ be the dimension for the trivial character and $d_{p,\chi}$ the dimensions for the nontrivial characters present. Take basis functions within each space, normalized at $x_0$. Write
$$
                     f(hx)=\chi(h)f(x)+b_f(h).
$$
On the derived group $S=H'$ each $b_f$ is an additive homomorphism into $\mathbb F_p$, and conjugation by $h$ on its argument multiplies the value by $\chi(h)$. For different characters at a fixed prime these spaces of homomorphisms sum directly, by the same simultaneous eigenvector argument.

For a nontrivial character the kernel of restriction $f\mapsto b_f|_S$ has dimension at most one. If this restriction vanishes, the scalar affine action in this one coordinate is abelian. Commuting every element with one having multiplier different from one determines all displacements from the displacement of that one element. Transitivity and normalization then determine $f$. Furthermore no retained function of this character is in the kernel. Its affine image is transitive on $p$ points, so contains all translations and cannot be abelian in the presence of a nonidentity multiplier. The rank of the restriction is therefore at least $\max(1,d_{p,\chi}-1)\ge d_{p,\chi}/2$.

Let $s_p$ be the total rank of these restrictions at prime $p$. The simultaneous image of $S$ on the corresponding coordinate values by translations has size $\prod_p p^{s_p}$. Indeed the image at one prime has rank $s_p$ by linear duality, and projections of this additive subgroup to different primes separate by taking integer multiples. The trivial-character functions together map $H$ by displacements onto a group of order $\prod_p p^{t_p}$, since their independence and transitivity exclude any linear dependence of the displacements. These trivial-character values are constant on $S$-orbits. Each such value tuple occurs on at least $\prod_p p^{s_p}$ vertices, by the simultaneous translations within one orbit. Consequently
$$
           \prod_p p^{t_p+s_p}\le n,\qquad
           r_p=t_p+\sum_{\chi\ne1}d_{p,\chi}\le t_p+2s_p .
$$
This proves the assertion.

## 4. An unbounded rank example with many coordinate orders

Subdivide each edge of the complete graph on four vertices into a path, using six pairwise distinct lengths at least two. The resulting graph $T$ on $d$ vertices is triangle-free, has degrees two and three and is rigid. Indeed its original vertices are exactly those of degree three and the different path lengths distinguish all original edges.

On $\mathbb F_2^d$ join words differing in one position or in two positions adjacent in $T$. Write $Z$ for this graph. A one-position edge in direction $i$ has $2\deg_T(i)$ common neighbors. Each neighbor of $i$ gives a singleton change or a double change paired with it. A two-position edge has just two common neighbors, the two single changes, since any other common neighbor would give a triangle of $T$. Thus cube edges are intrinsic. Their directions propagate along opposite edges of squares. After permuting directions, a cube map acts independently on the bits, since changing another bit cannot affect a fixed output bit. Preservation of two-position edges forces the direction permutation to preserve $T$. Hence the full group consists of the translations.

One may take the Cartesian product of $Z$ with cycles of arbitrarily many distinct odd prime lengths at least five. The cycle edges are exactly the edges with no common neighbors. The two edge classes recover the two Cartesian coordinates by components after deleting each class in turn. Therefore the full group is the product of the translations and the cycle dihedral groups, by the square argument of [Examples](Examples.md). This is a solvable transitive imprimitive action.

For a quotient of order two retain a partition if at most four neighbors lie across the cut at each vertex. All invariant two-part quotients arise from nonzero linear functionals of the binary coordinates. Indeed the rotations have odd order, so their images on two points are trivial, and the cycle reflections can be chosen to fix the base point and therefore its part. If the functional has support $A$, its crossing count is
$$
                           |A|+|\partial_T A|,
$$
where the boundary counts edges with one end in $A$. Thus all singleton directions survive. Every retained support has size at most four and is connected in $T$. In fact each connected component of such a proper support contributes at least three to the count, using minimum degree two for a singleton and connectedness of $T$ for larger components. Bounded maximum degree gives only $O(d)$ connected sets of size at most four, by growing from one vertex.

For odd primes retain everything. The only quotient for each cycle prime is its own coordinate. Its rotation subgroup must act nontrivially as only that factor supplies the prime in the group order. The rotation image is regular and the reflection inverts it, so the dihedral image has trivial centralizer. The other factors act trivially. Thus all coordinates separate jointly and Section 3 applies. Even without the cycles there are at least $d!$ ordered bases from the singleton directions while the proposed group may need $d$ generators. The algorithm pays for subsets and resolves the order by hypergraph comparison.
