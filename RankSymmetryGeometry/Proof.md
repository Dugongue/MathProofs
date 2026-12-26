# When can every nonconstant map be an embedding?

A closed permutation group acting as the full homeomorphism group of a compact space may force additional continuous self-maps. Every right Cauchy sequence of homeomorphisms converges uniformly to a surjection, which can fail to be injective. We show this obstruction is exact. It is exact even for whole diagrams of groups with prescribed restrictions, with no other continuous maps except constants and the maps forced by composition and these limits.

## 1. The single-space theorem

A closed permutation group is a closed subgroup of the permutation group of a countable set in the topology of pointwise convergence on that discrete set. It is **CLI** if it admits a compatible complete left-invariant metric, equivalently a compatible complete right-invariant metric by inversion. Write $G^R$ for its right uniform completion. In a given permutation representation it can be written explicitly as
$$
G^R=\overline{\{g^{-1}:g\in G\}}\subseteq L^L
$$
with reversed composition, where $L$ is the countable set and the closure uses pointwise convergence. Indeed agreement of the inverses on finite sets is a base of the right uniformity. This closure is a topological monoid by continuity of composition on functions on a discrete set. It consists of injections and its units correspond exactly to $G$ by closedness in the permutation group. For background see [Metric Scott analysis](https://www.sciencedirect.com/science/article/pii/S0001870816309896) on one-sided completions and CLI groups.

**Theorem 1.** For every closed permutation group $G$ there is a nondegenerate connected compact metrizable space $Z$ of dimension one, with no nonconstant paths, on which

* the full homeomorphism group is topologically $G$,
* the full monoid of nonconstant continuous self-maps is topologically $G^R$,
* every such map is onto and is a uniform limit of homeomorphisms.

Consequently the following are equivalent.

1. $G$ is CLI.
2. $G$ is the full topological homeomorphism group of a nondegenerate compact metrizable space on which every nonconstant continuous self-map is an embedding.
3. Such a space exists even as a curve as above with every nonconstant continuous self-map a homeomorphism.

For example, for the full permutation group of $\mathbb N$ the monoid can be taken to be all injections of $\mathbb N$ with reversed multiplication, acting by **surjections** on the curve. Every finite restriction of an injection extends to a permutation.

The necessity and the lower bound on maps are general. For any compact metrizable space the uniform metric on its homeomorphism group is right invariant and compatible with the topology. Its completion lies inside the continuous self-maps, since a uniform Cauchy sequence has a continuous limit. That limit is surjective, by taking converging subsequences of preimages of each point. Thus on a nondegenerate space it is nonconstant. If all such maps are injective the group is already complete in this metric. On any realization the whole $G^R$ is forced, with its multiplication, by continuity of composition. All compatible right-invariant metrics give the same uniformity by translation to the identity.

## 2. The diagram theorem

Take a category $\mathcal C$ with countably many arrows. Give every object $p$ a closed permutation group $G_p$. For each $f:p\to q$ take a continuous homomorphism $\phi_f:G_q\to G_p$, preserving identities and reversing composition. A realization uses nondegenerate compact metrizable spaces $Z_p$ with full homeomorphism groups topologically identified with $G_p$, and a faithful functor of embeddings $i_f$ satisfying
$$
g i_f=i_f\phi_f(g)\qquad(g\in G_q).
\tag{1}
$$
In particular images are invariant under all target homeomorphisms. We ask about **all** continuous maps between these spaces.

Recall the test from *Which diagrams of groups are restriction diagrams?*. Form a category of pairs $(f,a)$ for $a\in G_p$, with
$$
(f,a)(h,b)=(fh,\phi_h(a)b).
$$
Allow any equivalence relations on parallel pairs compatible with composition, and denote the quotient by $\mathcal D$. Call it admissible when all three requirements hold.

* The original category and the groups inject on their respective sets of parallel arrows under $f\mapsto(f,1)$ and $a\mapsto(1_p,a)$.
* Every arrow is monic, meaning that one can cancel it on the left.
* The invertible endomorphisms of $p$ are exactly $G_p$.

Every realization gives an admissible quotient by identifying pairs having the same map $i_f a$. This follows by (1), faithfulness, injectivity of embeddings and fullness of the homeomorphism groups. For a poset the equality quotient always works. The same is true for any category with all arrows monic and no nonidentity object automorphisms, by cancellation in the formula for pairs.

**Theorem 2.** For every admissible quotient there is a realization by curves as in Theorem 1 inducing exactly that quotient. Write $J_u$ for the embedding representing $u\in\mathcal D$. For each $p,q$ choose representatives $s_c$ of the classes $c$ of arrows $p\to q$ under right composition by $G_p$. Then all nonconstant continuous maps $Z_p\to Z_q$ are, uniquely,
$$
J_{s_c} a,\qquad a\in G_p^R .
\tag{2}
$$
Here the completion acts by uniform limits. The topology is the topological sum over $c$ of the indicated completion spaces. The nonconstant maps form a closed subset of the whole continuous map space. They are embeddings exactly for $a\in G_p$, and are onto exactly for invertible $s_c$.

In particular a realization with **every** nonconstant continuous map an embedding exists exactly when some admissible quotient exists and every $G_p$ is CLI. In this case all nonconstant maps can be required to have the form $i_f g$. Theorem 1 is the case of one object with just its identity prescribed.

In any realization the maps in (2) must occur. For a fixed class this follows by postcomposition with the embedding, which preserves distinctness and the uniform topology on maps. Different classes have different images. Indeed all completion maps are onto, and two embeddings with the same source and the same image differ by a source homeomorphism. Thus the theorem gives exactly the minimum collection of maps forced by the prescribed embeddings and groups for that quotient.

The construction also realizes all the spaces on fibres of a single fixed periodic matrix on a line. For a finite chain of groups and restriction homomorphisms one may instead use the literal inclusions of consecutive Gram minimum spaces of a single matrix with no pinning. In this case all nonconstant maps go weakly up the chain. Each is an inclusion following a uniform limit of homeomorphisms of the source.

## 3. The countable classes and their actions

Fix an admissible quotient. For $u:p\to q$ in $\mathcal D$ and $g\in G_q$ there is a unique $\alpha_u(g)\in G_p$ with
$$
g u=u\alpha_u(g).
$$
Indeed a representative $(f,a)$ gives $\alpha_u(g)=a^{-1}\phi_f(g)a$, and cancellation gives uniqueness. This is a continuous homomorphism.

The classes $c$ form a countable category $\mathcal A$ with composition induced by $\mathcal D$. Each class contains an original arrow. Composition is well defined since group elements move to the right by the displayed identity. All arrows remain monic, since $uw=uw'g$ gives $w=w'g$. If a class is invertible then its representatives are invertible, because composition with a representative of the inverse in each order gives group elements. Choose identity representatives for identity classes.

Let $L_r$ be a nonempty countable set representing $G_r$ as a closed permutation group. For each object $p$ form a countable set
$$
Y_p=\coprod_{r,\ c:r\to p\ \text{in }\mathcal A}\{c\}\times L_r .
$$
We use the action of *Which diagrams of groups are restriction diagrams?* without its anchor points. An arrow $u:p\to q$ sends each class $c$ to a class $uc$ and determines a unique $\gamma(u,c)\in G_r$ by
$$
u s_c=s_{uc}\gamma(u,c).
$$
Set
$$
T_u(c,x)=(uc,\gamma(u,c)x).
$$
These maps are injective since classes cancel on the left and the letters are permuted inside each class. They compose by uniqueness. The action of $G_p$ fixes the class indices and acts on class $c$ by $\alpha_{s_c}$. It is continuous in pointwise convergence and the identity class carries the original faithful action, so this is a topological embedding.

### A compact action whose closures can be computed

For each $p$ take a nonempty compact zero-dimensional metrizable space $M_p$ representing $\mathcal A$ with the following features. Arrows give embeddings $m_c$ acting functorially. Each set of these maps for given source and target is closed discrete in the corresponding continuous map space, and $m_c$ is onto only for invertible $c$.

Here we use the countable construction of *All nonconstant maps between compact curves at consecutive Gram ranks*, Section 3, before its curve step. To recall why it has these features, take copies $(a,n)$ of each arrow ending at the object for all $n\ge1$, acting by composition on $a$. Number the arrows injectively by positive integers $e(a)$. Use as clopen tests the singletons and $\{(a,n):n\le e(a)\}$, closing the families under inverse and direct images by all arrows. Every test is finite on each fixed $a$ since arrows are monic. Take the closure of the membership vectors in the countable binary cube. Inverse images give continuous actions and direct images recover every input coordinate, giving embeddings. The points $(a,n)$ tend to a common zero vector as $n$ grows. In a uniformly convergent sequence of maps, for some fixed large $n$ the image of $(1_p,n)$ must eventually avoid the numbering test since the limit preserves zero. Thus only finitely many acting arrows are possible and convergence forces eventual constancy since the action is faithful. Finally, hitting the isolated point $(1_q,1)$ forces a right inverse by density of original points, hence invertibility by cancellation.

Now use the compact zero-dimensional spaces
$$
X_p=M_p\sqcup 2^{Y_p}.
$$
For $u:p\to q$ act on the first summand by $m_{[u]}$, and on subsets of $Y_p$ by direct image under $T_u$. Denote this map by $F_u$. The direct image operation is a continuous embedding because each output coordinate reads one input coordinate or is identically zero, and every input is read. These actions are functorial. On the group $G_p$ the action on $X_p$ is a topological embedding into the homeomorphism group. Uniform convergence on the cubes means eventual agreement of the inverse permutations at each letter, equivalent to pointwise convergence in the permutation group.

Take the uniform closure of the $F_u$ on each pair of objects. This gives a category $\mathcal H$ since composition is continuous. The marker summands $M_p$ make these closures topological disjoint sums over classes, since any converging sequence must use an eventually fixed class. Inside one class the closure is exactly
$$
F_{s_c}G_p^R.
$$
Indeed $F_{s_c}$ is an embedding of a compact space, so postcomposition with it identifies the entire self-map space homeomorphically with the closed space of maps into its image. The group closure is precisely the right completion by the uniform metric argument in Section 1. Original arrows are represented faithfully by these two tests.

For clarity, a nonunit of $G_p^R$ fails to act injectively on $X_p$. Its action on the identity class coordinates of the cube reads the coordinates of a pointwise limit of inverse permutations. This injection of $L_p$ misses a letter, since otherwise the limit lies in the closed permutation group. No output coordinate in a different class can read the missing input letter since the group preserves all classes. Changing only that input does not change the output. Thus the embeddings in $\mathcal H$ are precisely the original arrows from $\mathcal D$. All completion elements act surjectively. An arrow of the closure is onto exactly if $s_c$ is invertible, by the marker summand. Hence every invertible endomorphism in $\mathcal H$ belongs to $G_p$.

## 4. From closed map spaces to all continuous maps except constants

We apply *A metric criterion for realizing topological categories by all homomorphisms*, Theorems 1 and 2, to $\mathcal H$, marking every arrow of $\mathcal D$. It has countably many objects and is already represented by closed map spaces on compact zero-dimensional metrizable spaces, with embeddings on all marks. That result therefore gives pathless curves $Z_p$ on which the morphisms of $\mathcal H$ are, homeomorphically and functorially, all nonconstant continuous maps. Their spaces are closed in the full continuous map spaces. All marked maps are still embeddings. Invertible endomorphisms are now exactly homeomorphisms, because inverses of homeomorphisms are nonconstant maps and hence represented. Thus the full groups are precisely $G_p$, and (1) holds.

Every element of $G_p^R$ still acts surjectively as a uniform limit of homeomorphisms. If it acts injectively it must be a homeomorphism by compactness, hence a unit. A marked arrow is onto only if invertible, by the same inverse argument between objects. This proves both exact map tests in (2) and finishes the proof of Theorem 2.

## 5. Geometric consequences

Here we assign unit vectors to matrix columns and minimize the supremum of the norms of the row combinations. Take the Gram matrices of minimizers with the product topology. A fibre fixes one Gram entry. All the spaces above occur simultaneously on different fibres of a single periodic matrix on a line at vector dimension five by the curve theorem used in Section 4. For a chain of $k$ restrictions the same theorem gives closed inclusions of Gram minimum spaces in dimensions $b$ to $b+k$ without pins, with $b=2l+1$ where $l$ is the first even integer greater than $k$. Use the equality quotient of the chain category. Only upward classes exist, one per comparable pair in the given direction. Strict inclusions are proper by the surjectivity test. In both constructions the minimum is $1/4$, with nonnegative rational entries from a fixed finite alphabet, at most two nonzeros per row and at most 67 per column of norm one.

There is also a simultaneous implementation of **every** map in (2), with its full topology, by strictly composable column reindexings in one periodic matrix on the square lattice. Indeed the curves supplied by the metric criterion are obtained by the functor of Theorem 1 of *All nonconstant maps between compact curves at consecutive Gram ranks*. Apply Section 5 of *One periodic matrix for every countable diagram, with strictly composable column maps* to these curves. Its separating functions use clopen tests on the vertices and on the indices of each color of connecting pieces. Pullback changes those tests locally constantly in the map and keeps the internal piece coordinates unchanged. The matrix has unit columns with at most seven nonzeros, two nonzeros per row at most, and minimum $1/3$ in dimension three. The objects occur as different fibres. The column selections vary continuously in each map for pointwise convergence on indices. Conversely convergence of the selections gives uniform convergence on each fixed finite set of output Gram entries by eventual agreement, hence convergence of the maps in their uniform topology. $\square$
