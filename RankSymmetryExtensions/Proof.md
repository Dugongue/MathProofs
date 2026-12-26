# A metric criterion for realizing topological categories by all homomorphisms

When a group acts on a compact zero-dimensional space, continuity is detected by clopen subsets. For a category, one must also decide which maps are to be embeddings. We give an exact criterion in terms of metrics on the arrow spaces alone. The construction gives compact curves on which the arrows account for **every nonconstant continuous map**. It also puts all the objects, allowing uncountable spaces of maps, on different fibres of a single periodic system on a line.

## 1. The criterion

Let $\mathcal C$ be a category with countably many objects. Each space $\mathcal C(p,q)$ of arrows has a topology and composition is jointly continuous. Write $gf$ for $g$ after $f$. Mark any collection $\mathcal M$ of arrows, possibly uncountable.

**Theorem 1.** The following are equivalent.

1. There exist nonempty compact zero-dimensional metrizable spaces $X_p$ with actions of the arrows by continuous maps. More precisely there is a functor $f\mapsto F_f$ which embeds each arrow space homeomorphically onto a closed subset of $C(X_p,X_q)$, with the uniform topology. Each marked arrow acts by an embedding.
2. The same holds with a single countable signature of closed relations of positive finite arities on the spaces, with $F_f$ running through **all** continuous homomorphisms for each pair.
3. Each arrow space admits a separable complete compatible ultrametric $d_{p,q}$ of diameter at most one. These metrics can be chosen together satisfying both conditions below.
   * Precomposition is nonexpanding. For $f,g:p\to q$ and $h:r\to p$,
$$
d_{r,q}(fh,gh)\le d_{p,q}(f,g).
$$
   * Postcomposition by every arrow is uniformly continuous on each arrow space. For a marked arrow $u:p\to q$ require also uniform continuity of the inverse on the image. For each $r$ and $\epsilon>0$ there is $\delta>0$ such that for $h,h':r\to p$,
$$
d_{r,q}(uh,uh')<\delta\quad\Longrightarrow\quad d_{r,p}(h,h')<\epsilon .
$$

A marked map must be monic, since it acts injectively. For discrete countable arrow spaces monicity suffices by using the discrete metrics. For one object and no marks the criterion is the version with opposite multiplication of the theorem of [Bodirsky and Schneider](https://arxiv.org/abs/1508.07404) about endomorphisms of countable structures. The simultaneous lifting of tests through all marked maps matters here. Without it an action constructed from a regular representation can turn even a monomorphism into a noninjective map.

**Theorem 2.** Under these equivalent conditions there are one-dimensional connected compact metrizable spaces $K_p$ with no nonconstant paths, in which the given arrow spaces are realized homeomorphically as the closed spaces of all nonconstant continuous maps between the corresponding objects. These identifications preserve identities and composition and the marked maps are embeddings.

All these spaces can simultaneously be fibres of one Gram entry of a **single fixed translation-invariant matrix on the line**, independent of $\mathcal C$, at vector dimension five. Alternatively each finite chain of marked arrows can be realized as the actual inclusions of Gram minimum spaces of an unpinned matrix at consecutive vector dimensions. In both versions the minimum is $1/4$, each column has Euclidean norm one, every row has at most two nonzeros, every column at most 67, and entries belong to a fixed finite alphabet of nonnegative rationals.

Here the Gram space is formed by assigning unit vectors to columns and minimizing the supremum of the norms of the row combinations. Its points are the resulting Gram matrices with the product topology. The map classification concerns the bare topological spaces. The metric criterion in Theorem 1 is asserted as a necessity for the zero-dimensional presentation only.

## 2. Necessity

Item 2 implies item 1 since preserving closed relations is closed under uniform limits. Assume item 1 and choose bounded compatible ultrametrics on the $X_p$ using refining finite clopen partitions with mesh tending to zero. Take the supremum metric on each map space. It is a compatible complete ultrametric. It is separable since locally constant maps on finite clopen partitions with values in countable dense sets are dense and the clopen sets form a countable collection by compactness. Restriction to a closed subspace gives the required complete separable metric on each arrow space.

Precomposition is nonexpanding. Postcomposition is uniformly continuous by compactness of the intermediate space. If the arrow is marked, its inverse on its image is uniformly continuous as well, which gives the second inequality.

## 3. A contravariant action on countable sets

Assume item 3. A test at $p$ consists of a source $r$ and a function
$$
\xi\colon\mathcal C(r,p)\to\mathbb N
$$
constant on all pairs at distance less than some fixed $\epsilon>0$. Retain the source as part of the test. For $f:p\to q$ a test at $q$ pulls back to the function $h\mapsto\xi(fh)$ at $p$.

By uniform continuity of postcomposition a pullback is a test. For fixed $\xi$ the pulled-back test is locally constant in $f$. Indeed if $f,g$ are within the test radius then so are $fh,gh$ for **all** $h$ at once. In particular only countably many pullbacks occur for fixed source and target by separability.

For a marked $u:p\to q$, every test $\xi$ at $p$ lifts to a test $\eta$ at $q$. Keep its source $r$. Use the radius in the inverse continuity condition for $\xi$'s threshold. Partition $\mathcal C(r,q)$ by distance less than this radius, an equivalence relation by ultrametricity. For a class meeting the image set
$$
\eta(uh)=\xi(h)
$$
on the whole class. This is consistent by the choice of radius. Use zero elsewhere. Moreover the same $\eta$ works for all marked arrows in a neighborhood of $u$ by local constancy of pullback. For fixed $\xi$ and $q$, **countably many lifts suffice for all marked arrows** from $p$ to $q$, since the marked subspace is second countable and hence Lindelöf.

Now choose countable sets $S_p$ of tests.

1. For every source $r$ and integer $n\ge1$ start with a test numbering the equivalence classes of distance less than $2^{-n}$ on $\mathcal C(r,p)$. The classes form a countable collection of disjoint open sets by separability.
2. At each step include all pullbacks of the current tests, and for each test include countably many lifts covering all relevant marked arrows into each target.
3. Take the union over the steps. Countability of the object set gives countability at each object throughout.

Write $T_f:S_q\to S_p$ for pullback along $f:p\to q$. This action satisfies $T_{gf}=T_f T_g$, and $T_u$ is surjective for every marked $u$. The map
$$
\mathcal C(p,q)\to S_p^{S_q},\qquad f\mapsto T_f
$$
is a closed embedding, the test sets being discrete. Continuity follows by local constancy. Agreement on the test numbering $2^{-n}$ classes for source $p$ at $q$ implies $d_{p,q}(f,g)<2^{-n}$ by evaluating the pulled-back test at $1_p$. Thus the map is injective with continuous inverse. Any pointwise converging sequence of these actions comes from a Cauchy sequence of arrows by the same observation and hence has its limit in the image by completeness. The product is metrizable so this suffices for closedness.

## 4. Compact structures with precisely these maps

Use the Cantor cubes $X_p=2^{S_p}$, interpreted as sets of subsets. Let
$$
F_f(A)=T_f^{-1}(A).
$$
This action is covariant and $F_u$ is injective for marked $u$. On each cube use closed relations for the graphs of binary intersection and complement and for the constants empty and full. A continuous map preserving these relations is the inverse image map of a unique function $T:S_q\to S_p$. Indeed at each output coordinate the Boolean value depends by compactness on finitely many input coordinates. A Boolean homomorphism on a finite cube with values in $\{0,1\}$ picks a unique coordinate by evaluating on the singleton sets.

We need to enforce membership in the particular closed collection of functions $T_f$. For each object $q$ and each finite nonempty tuple $\mathbf t=(t_1,\ldots,t_m)$ in $S_q$, put a relation on every $X_p$ given by
$$
R_{q,\mathbf t}^{X_p}(A_1,\ldots,A_m)
\quad\Longleftrightarrow\quad
\text{for all } f:p\to q\text{ there is }i\text{ with }T_f(t_i)\notin A_i.
$$
This relation is closed by the coordinate tests. There are countably many relation symbols. Composition shows that every $F_f$ preserves all of them.

Conversely suppose the inverse image map given by $T:S_q\to S_p$ preserves all relations. If no $T_f$ agrees with $T$ on some $\mathbf t$, take $A_i=\{T(t_i)\}$. These sets satisfy the relation on $X_p$. Their inverse images violate it on $X_q$ by the identity arrow. Thus every finite restriction of $T$ agrees with some $T_f$, which by closedness gives $T=T_f$ for an actual arrow $f$.

Uniform convergence of inverse image maps between these cubes is precisely pointwise convergence on test sets. Indeed agreement of the output at one coordinate on every input is exactly agreement of the selected input coordinate, and finite coordinate tests determine the uniformity of a compact cube. This proves item 2 and the equivalence.

### Dropping the extra continuity condition without marks

When nothing is marked one may omit uniform continuity of postcomposition. To see this take just the initial tests and all their pullbacks by single arrows, viewed as functions with their source tags. They are closed under further pullback by composition. The initial tests still have locally constant pullbacks, using only the precomposition inequality. The same is true for every derived test since further pullback uses composition with its defining arrow, continuous by hypothesis. These families are countable and the argument of closedness and the cube construction go through unchanged.

For instance, let $M$ be any separable topological monoid with a compatible complete ultrametric for which right multiplication is nonexpanding. Truncate distances at one. With the one-object category this gives a compact structure realizing $M$ with its topology, and the curve construction below gives all its elements as all nonconstant self-maps. No local compactness is required.

## 5. Curve and matrix realizations

Apply Theorem 1 of *All nonconstant maps between compact curves at consecutive Gram ranks* to the structures just constructed. That theorem takes compact zero-dimensional metrizable structures in a countable closed relational signature to pathless curves. It carries continuous homomorphisms homeomorphically onto all nonconstant continuous maps, a closed subspace of the map space, preserving composition, identities and injectivity. This proves the first assertion of Theorem 2.

For simultaneous fibres use Theorem 1 of *The sharp spatial dimension for universal Gram fibres* with dimension bound one. The fixed matrix there realizes every compact metrizable space of covering dimension at most one by a Gram entry value. Its code may have an arbitrary finite prefix of idle instructions, so use distinct values for the countably many objects. Conjugate the maps by the realizing homeomorphisms. This identifies the whole topological category since homeomorphisms induce homeomorphisms on continuous map spaces.

For a finite chain of $k$ marked arrows place every curve inside the last one by composition. The images are closed by compactness. Use Theorem 2 of *Orthogonal actions and arbitrary rank filtrations in one two-term matrix* for these closed subsets with $b=2l+1$, $l$ the least even integer exceeding $k$. It gives a single matrix for the chain in dimensions $b$ through $b+k$, with the bounds in the statement and the literal rank inclusions. Any countable diagram of commuting ladders between chains of this length can be included, with all those ladders implemented by column reindexings that compose strictly. No implementation of uncountably many maps by column indices is needed for the topological statement. $\square$
