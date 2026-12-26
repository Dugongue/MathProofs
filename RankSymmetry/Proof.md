# All nonconstant maps between compact curves at consecutive Gram ranks

We characterize the countable categories that can occur as **all nonconstant continuous maps** between the spaces in a family of finite filtrations. The only condition on the prescribed arrows for inclusion from one level to the next is left cancellation. The spaces can be taken to be one-dimensional continua, each filtration coming from the Gram matrices of minimizers of one sparse matrix in consecutive dimensions.

## 1. Results

By a curve we mean a nondegenerate connected compact metrizable space of covering dimension one. The curves here have no nonconstant paths. Give continuous map spaces the compact-open topology, equivalently uniform convergence for any compatible metric on a compact target.

**Theorem 1.** Fix a countable relational signature with positive finite arities. Consider nonempty compact zero-dimensional metrizable structures with closed relations and continuous homomorphisms. There is a functor $X\mapsto K(X)$ to curves with the following properties.

* On every pair of objects it gives a homeomorphism from the homomorphism space onto the space of all nonconstant continuous maps. The latter is closed in the entire map space.
* Each structure occurs naturally as a closed subspace. Injectivity of maps is preserved and reflected.

**Theorem 2.** Take a countable category $\mathcal C$ and arrange its objects in rows
$$
p_0\xrightarrow{v_1}p_1\longrightarrow\cdots\xrightarrow{v_k}p_k,\qquad k\ge1,
$$
with specified arrows in the category. There is a realization by curves $Z_{p,j}$ in which

1. the arrows are exactly the nonconstant continuous maps, bijectively and compatibly with identities and composition,
2. these maps form a closed discrete subspace of each entire map space,
3. the specified arrows are inclusions,

if and only if every $v_i$ is a monomorphism, meaning $v_i a=v_i b$ implies $a=b$. Every arrow is then realized in our construction by an embedding exactly when monic, and by a surjection exactly when it has a right inverse.

The spaces can be realized as follows. Put $b=2l+1$ with $l$ the least even integer greater than $k$. Use one countable matrix $M$ per row, with at most two nonzeros per row of $M$, at most 67 per column, unit Euclidean column norms, and a fixed finite alphabet of nonnegative rationals. In dimension $b+j$ assign a unit vector $u_a$ to each column, minimizing
$$
\sup_i\left\|\sum_a M_{ia}u_a\right\|.
$$
The minimum is $1/4$ at each indicated dimension and $Z_{p,j}$ is the set of Gram matrices of all minimizers, with the product topology. The inclusions are literal. Every commuting ladder of arrows between two rows can be realized by one column reindexing at all levels, respecting composition and identities strictly. The assertion about **all** nonconstant maps concerns the bare spaces, with no requirement that a map belong to a ladder.

For example any countable monoid occurs, with the discrete topology, as all nonconstant self-maps of such a Gram space. Use a constant filtration by copying the object at every level with isomorphisms between its copies. A row of proper inclusions is also possible with the same monoid at every level and no nonconstant map from any higher level to any lower one. Use the product of the monoid category with the chain.

For background see [Cook on rigid continua](https://matwbn.icm.edu.pl/ksiazki/fm/fm60/fm60123.pdf) and [Trnková on prescribed nonconstant maps](https://dml.cz/handle/10338.dmlcz/105416). The use of rigid continua for categorical representations is classical. Here we need compactness and metrizability together, control of the topology on maps and simultaneous representation of inclusions. In *Full homeomorphism groups of curves and planar minimum spaces* the corresponding construction controlled homeomorphisms using trees. A path in the target would now permit many further continuous maps.

## 2. Curves with prescribed maps

### The pieces

Use Cook's one-dimensional hereditarily indecomposable metric continuum $M_1$ in Theorems 8 and 9 of his paper. Every nonconstant continuous map from any subcontinuum to $M_1$ is the inclusion. For any fixed finite number of colors take pairwise disjoint nondegenerate subcontinua $C_c$ of $M_1$, one per color. Mark two distinct points $a_c,b_c$ in each.

We recall the elementary connectedness details. In a continuum every component of a nonempty proper closed subset meets its boundary. Otherwise a relatively clopen neighborhood of the component would lie inside the interior, contradicting connectedness. Here components in a compact metric space are intersections of clopen neighborhoods. Indeed such an intersection, if separated into two closed parts, has a clopen neighborhood contained in disjoint open neighborhoods of the two parts by compactness. Splitting this clopen neighborhood contradicts the definition of the intersection. Applying the boundary assertion to small disjoint closed balls about distinct points gives the pieces just requested.

In each $C_c$ any two intersecting subcontinua are nested by hereditary indecomposability. Every proper subcontinuum $L$ is nowhere dense. Otherwise take a nonempty open set with closure inside its interior. The component of the complement through a point outside $L$ meets $L$ by the boundary assertion, but neither contains nor lies in $L$. For a point $x$, the union of proper subcontinua containing it is connected, dense and meagre. Density follows by taking components of complements of small open sets as above. For meagreness use a countable base, since each proper subcontinuum misses a basic open set and hence lies in the component through $x$ of its complement. Choose $x$ outside the two meagre unions for $a_c,b_c$ by Baire's theorem. Its dense connected union misses both marked points. Thus $C_c$ remains connected after deleting them.

### A finite list of relations

First replace a structure $X$ by a compact zero-dimensional space $D$ with finitely many unary and binary closed relations, retaining exactly its homomorphisms.

Use the topological disjoint sum of $X$, a copy of each relation as a tuple space, and a copy of that same space for each argument position. Add a point $\infty$ whose neighborhoods contain all but finitely many whole summands. Add as a separate summand the convergent sequence $\mathbb N\cup\{\omega\}$. Mark the sequence, zero and $\omega$ by unary relations. Use the successor relation on the sequence including $(\omega,\omega)$. Assign distinct natural numbers to the summands of the original sum, once for the signature. Relate each point of such a summand to its assigned number, and $\infty$ to $\omega$. Finally use two directed relations, one linking tuples to their position copies, the other linking those copies to the corresponding entries in $X$. In both relations include $\{\infty\}\times D$.

All relations are closed, by compactness on each summand and the indicated limit rules. The sequence is fixed pointwise by every homomorphism, so the assignment of numbers forces preservation of each summand and of $\infty$. The two links force the action on tuples to be the coordinatewise action on $X$, and conversely every homomorphism on $X$ extends this way. This correspondence preserves injectivity and is a homeomorphism on map spaces. Uniform convergence on $X$ gives uniform convergence on each tuple and position summand by finite products, hence on their union since tails lie uniformly close to $\infty$. The inverse is restriction.

### Joining the labels

Use three disjoint copies of $D$ as vertices of types $1,2,3$. Each color specifies a closed set of directed edges from one type to a different type.

* For every pair of types in increasing order include the entire product as one color. Also include equality of the underlying labels as a separate color for that pair.
* For each binary relation use another color from type 1 to type 2 with the given relation on the two labels. For each unary relation do the same with its diagonal.

Continuous vertex maps preserving the colors are exactly the homomorphisms on $D$ acting on all three copies. For each edge of color $c$ join its ends using a copy of $C_c$, attaching $a_c$ at the source and $b_c$ at the target. Use the quotient of the disjoint sum of the vertex set and the products $E_c\times C_c$, where $E_c$ is the compact edge set. The identifications are closed since the endpoint map is continuous on a closed set. The quotient is compact metrizable. Indeed it is Hausdorff, and complements of images of complements of finite unions of basic open sets give a countable base.

The result $K(X)$ is connected by the complete products. The vertices form a compact zero-dimensional space. Their complement is the disjoint sum of the products $E_c\times(C_c\setminus\{a_c,b_c\})$. Exhaust each by compact products keeping distance at least $1/n$ from the two ends. These have dimension at most one by the product bound for compact metric spaces, since $E_c$ is zero-dimensional. The countable closed sum theorem for covering dimension now gives dimension at most one, hence exactly one by connectedness. There is no nonconstant path. In the open complement any path segment stays in one piece by zero-dimensionality of the edge indices. No piece contains an arc by hereditary indecomposability, so these segments are constant, since a path joining different points in a metric space contains an arc. Any path meeting the complement must then stay constant there by continuity at boundary times. The vertex set also admits only constant paths.

A homomorphism acts on vertices and edge parameters as prescribed, keeping piece coordinates unchanged. This gives a continuous map by the quotient and respects identities and composition. Injectivity holds exactly when it holds on $X$.

### Recovering every nonconstant map

Consider a continuous map from one piece $C_c$ to the target curve. We show that if nonconstant it is the canonical identification onto a piece of the same color. Its image must hit the open complement of the vertices. At any such image point choose a small closed neighborhood in the complement missing some other image point. The component of its preimage through the chosen input point reaches the boundary, so has nonconstant image. Its image is inside a single piece interior because the edge index set is zero-dimensional. Projection to that piece is a nonconstant map of a subcontinuum to $M_1$. Cook's theorem forces equality of color and equality of the piece coordinate to the input.

Consequently the preimage of the open complement lies in the twice-punctured source piece and is both open and closed there. For closedness, along a convergent sequence one can pass to convergent edge indices by compactness. If the limiting input is still away from the ends, the limiting output is in the interior by equality of coordinates. Connectedness after puncturing gives the whole punctured piece, with a single edge index by connectedness again. Continuity recovers the two ends in order.

Any nonconstant map of curves must therefore separate the ends of at least one edge. Otherwise each edge piece maps constantly and the complete products force a single value everywhere. The two separated ends map to vertices of the correct distinct types. Any vertex of the third type must map to the third type, since its image differs from at least one of the first two images and we can apply the piece assertion to that connecting edge. Applying the argument again to the other types gives preservation of all vertex types. No edge can now collapse. The piece assertion forces every color and every piece coordinate, so this map comes uniquely from a homomorphism.

These maps form a closed subspace of the entire map space. A limit cannot be constant since vertices of the first two types always have images in disjoint compact sets. Continuity of the inverse on map spaces follows by restriction to $X$. In the forward direction uniform convergence on $D$ gives uniform convergence on each of the finitely many products before quotienting. Uniform continuity of the target quotient map gives uniform convergence on the curves. This proves Theorem 1.

## 3. Keeping a countable collection of arrows discrete

For each object $p$ of $\mathcal C$ take the countable set
$$
Y_p=\{(a,n)\mid a:r\to p,\ n\ge1\}.
$$
For each arrow $f:p\to q$ act by $T_f(a,n)=(fa,n)$. We construct compactifications on which every map still acts, monomorphisms still act injectively, and suitable relations force exactly the given arrows.

Call a subset small if it meets each set $\{a\}\times\mathbb N_{>0}$ in a finite set. Number the arrows of the whole category injectively by positive integers $e(a)$. Start with the singletons and the small sets
$$
B_p=\{(a,n)\mid n\le e(a)\}.
$$
Close these families simultaneously under finite unions, differences, inverse images by all $T_f$ and direct images by $T_f$ for monic $f$ only. Include the empty sets. All resulting families $\mathcal I_p$ are countable and consist entirely of small sets. The direct image assertion uses that composition with a monomorphism is injective on arrows into its source.

Embed $Y_p$ by membership in $\{0,1\}^{\mathcal I_p}$ and let $X_p$ be its closure. Each original point is isolated by its singleton. For each $a$ the points $(a,n)$ tend as $n\to\infty$ to the same all-zero point $z_p$. Each $T_f$ extends continuously to $F_f:X_p\to X_q$ by the inverse image coordinates, sending $z_p$ to $z_q$. These extensions compose by density. If $f$ is monic they are embeddings since each coordinate at the source is recovered using its direct image. Otherwise composition on two distinct arrows witnesses noninjectivity.

For every object $p$ and every nonempty finite tuple $\mathbf y$ in $Y_p$, introduce one relation interpreted on $X_q$ by
$$
R_{p,\mathbf y}^{X_q}=\overline{\{T_f(\mathbf y)\mid f:p\to q\}} .
$$
Also give each $z_q$ a common unary mark. These relations are closed and preserved by the $F_f$.

Let $h:X_p\to X_q$ be any continuous homomorphism. Since $h(z_p)=z_q$, for some $n$ the image of $y=(1_p,n)$ lies outside the clopen set indicated by coordinate $B_q$. By the relation of this single point it is in the closure of the images $(f,n)$. Only finitely many such images lie outside that clopen set, namely those with $e(f)<n$. Thus $h(y)=(f,n)$ for a unique actual arrow $f$. The relation for $(y,y')$ now forces $h(y')=T_f(y')$ for every $y'\in Y_p$, since $(f,n)$ is isolated. Hence $h=F_f$ by density, and the same test isolates this homomorphism in the map space. The repeated copies indexed by $n$ exclude spurious maps coming from accumulation of infinitely many arrows.

Apply Theorem 1. A resulting curve map is onto exactly when $f$ has a right inverse. One direction follows by composition. For the other direction the original subspace $X_q$ must be covered by $X_p$, since piece interiors map to interiors and vertex labels preserve all types and summands. In particular the isolated point $(1_q,1)$ must be hit, hence by density it is hit by an actual $(a,1)$. Then $fa=1_q$.

## 4. Simultaneous ranks

Necessity of left cancellation is immediate by injectivity of the inclusions and faithfulness. Conversely identify each curve with its embedded image at the last level of its row under the specified monomorphisms. This gives increasing closed filtrations. Every commuting ladder gives a continuous filtration-preserving map on the top spaces whose restrictions are exactly its lower rungs. These ladders form a countable category by finiteness of each row.

Apply Theorem 2 of *Orthogonal actions and arbitrary rank filtrations in one two-term matrix* to that diagram. It realizes these closed filtrations by the indicated Gram spaces and the maps by strictly composable column reindexings, with the stated numerical bounds. All levels are nonempty, so each is a minimum space at the same value. Conjugation by the realizing homeomorphisms preserves the entire continuous map spaces and their topologies. This gives Theorem 2. $\square$
