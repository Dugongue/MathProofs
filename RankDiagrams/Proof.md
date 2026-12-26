# Prescribing the action of every homeomorphism across Gram ranks

Given a compact space with a group action, one can ask whether every homeomorphism of some larger compact space acts on the original space by the prescribed rule. We do this for whole diagrams, including actions with kernels. Only a one-dimensional addition is needed after replacing the given maps by embeddings. The addition preserves cohomology from degree two upward. The final spaces are minimum spaces of matrices with two entries per row at most.

## 1. Statement

Let $P$ be a countable nonempty poset with finite principal lower sets, $k\ge1$, and $T=P\times\{0,\ldots,k\}$ in product order. Give the following data.

* Each $t\in T$ has a nonempty compact metrizable space $X_t$ and a closed permutation group $G_t$ acting continuously on it. Such a group is a closed subgroup of the permutations of a countable discrete set, with pointwise convergence.
* For $s\le t$ give continuous maps $f_{st}:X_s\to X_t$ and continuous homomorphisms $\phi_{st}:G_t\to G_s$. Require identity and composition laws and
$$
g f_{st}(x)=f_{st}(\phi_{st}(g)x).
$$

Write $b=2l+1$ with $l$ the least even integer larger than $k$. For a real matrix assign a unit vector $u_a$ to each column and minimize
$$
\sup_i\left\|\sum_a M_{ia}u_a\right\|_2 .
$$
Take the Gram matrices of minimizers with the product topology.

**Theorem.** One countable matrix for each $p\in P$ gives Gram minimum spaces $Z_t$ in dimension $b+j$ for $t=(p,j)$ with the following properties.

1. The spaces are path connected, compact metrizable and pairwise nonhomeomorphic. Vertical arrows are literal inclusions. Horizontal arrows are column reindexings respecting identities and compositions strictly, the same at each level. They preserve exact rank. All arrows are embeddings with invariant images, proper at strict comparisons.
2. The full homeomorphism group of $Z_t$, with the compact-open topology, is topologically isomorphic to $G_t$. Restricting homeomorphisms gives exactly $\phi_{st}$.
3. Each $Z_t$ contains an invariant closed subspace $K_t$ with an equivariant strong deformation retraction onto a copy of $X_t$. The retraction maps $K_t\to X_t$ commute with the arrows exactly. Every homeomorphism acts on the copy of $X_t$ by its prescribed action.
4. For every abelian coefficient group, restriction induces natural equivariant isomorphisms in Čech cohomology
$$
\check H^n(Z_t)\ \longrightarrow\ \check H^n(K_t)
\ \longleftarrow\ \check H^n(X_t),\qquad n\ge2.
$$
They respect cup products. In particular any compatible continuous actions on a diagram of compact spaces can be prescribed on these cohomology groups, with no additional homeomorphisms.
5. The minimum is $1/4$ throughout. The matrices have unit columns, at most $67$ nonzeros per column, at most two per row and entries in one fixed finite set of nonnegative rationals.

If the original maps are already embeddings one may use $K_t=X_t$ provided their images satisfy the rectangle intersection condition in Section 2. In particular a single matrix can preserve a given finite increasing filtration by nonempty closed subspaces exactly inside its minimum spaces. The theorem does not require the given maps to be injective in general.

The previous paper *Full symmetry groups across consecutive Gram ranks* treats the groups alone on arbitrary countable posets. Here we prescribe what the homeomorphisms do on an additional diagram of compact spaces. Finiteness of each predecessor set permits a compact construction even for noninjective maps.

## 2. Replacing maps by embeddings

For $K_t$ take the finite union over strict chains $s_0<\cdots<s_m\le t$ of
$$
X_{s_0}\times\Delta^m
$$
with the following face identifications. Delete a zero-weight vertex. If it was the initial one, apply $f_{s_0s_1}$ to the space coordinate. The diagram laws give a unique representation using only positive weights. The result is compact metrizable. Indeed equality between two pieces is a finite union of closed conditions, one for each common nonempty face on which the weights are supported, requiring equality after pushing the space coordinates to the first vertex of that face. A closed equivalence relation on a compact metric space gives a compact metrizable quotient.

Use the maps $\phi_{s_0t}$ on each piece for the action. Compatibility gives continuity and the prescribed restrictions. Inclusions of chains give embeddings $K_s\subseteq K_t$. The map to $X_t$ applies $f_{s_0t}$. It is an equivariant strong deformation retraction upon identifying $X_t$ with the one-vertex piece at $t$. Simply transfer a common fraction of every weight to $t$, appending this vertex when needed. These retraction **maps** are natural. No simultaneous natural contraction is needed.

For $p\le q$ and $i\le j$ the equality
$$
K_{p,j}\cap K_{q,i}=K_{p,i}\quad\text{inside }K_{q,j}
\tag{1}
$$
follows by the positive-weight representation. This is the rectangle condition. If it holds already for embeddings of the $X_t$, take those instead of the chain spaces.

## 3. Closed relations controlling the group and the action

For each $s$ there is a compact zero-dimensional metrizable $G_s$-space $Y_s$ with an equivariant continuous surjection $h_s:Y_s\to K_s$ having infinite fibers. To see this, for each $\epsilon>0$ cover $K_s$ by finitely many open sets of diameter below $\epsilon$ with open stabilizers. A sufficiently small open subgroup moves every point by less than $\epsilon/4$, by continuity and compactness. Saturate balls of radius $\epsilon/8$ by this subgroup and take a finite subcover. Use $\epsilon$ tending to zero, including all translates of the chosen sets. There are countably many translates by second countability and openness of the stabilizers.

Take the closure in the binary product of the membership patterns of points for these open sets. The coordinate permutations give a continuous action. The closure of the graph of the pattern map identifies each limiting pattern with exactly one point. Indeed at each cover scale at least one bit of that cover is one, forcing the point into the closure of a set of the indicated diameter. Compactness gives existence and continuity. Multiply by a Cantor set with trivial action to make the fibers infinite.

The clopen subsets of $Y_s$ form a countable set permuted continuously, since a clopen is determined by finitely many bits. Add this set of clopens as a separate summand to a countable set on which $G_s$ is a closed permutation group. Write $L_s$ for the enlarged discrete set. The resulting representation is again a closed topological embedding by restriction to the original summand and continuity on the new one.

Make a single countable relational signature for all $t$. At $t$ start with the disjoint union of the following blocks for $s\le t$.

* A discrete block $L_s$ and another single letter $d_s$.
* A copy of $Y_s$.

Compactify the union of discrete letters by one point $*$ common to all objects, isolated for finite sets of letters. Take the topological disjoint sum with the finitely many spaces $Y_s$. Denote this compact zero-dimensional space by $W_t$. Mark $*$ and each $d_s$ separately, mark each $L_s\cup\{*\}$ and each $Y_s$ separately, using the empty set for absent blocks. In particular the mark $L_s\cup\{*\}$ is $\{*\}$ when $s\not\le t$. Add for each $s$ the closed binary relation of membership between clopen letters in $L_s$ and points of $Y_s$, including $\{*\}\times Y_s$.

On the letters at level $r$ the group $G_r$ acts through $\phi_{sr}$ on each $L_s$ and fixes the anchors $d_s$. For every orbit $O$ on nonempty finite ordered tuples of these discrete letters add a separate relation, interpreted by
$$
(d_r,\mathbf y),\qquad \mathbf y\in O
$$
when $r\le t$. Always include all tuples of that arity having at least one coordinate $*$, even when $r\not\le t$. All relations are closed. Inclusions for $s\le t$ are induced embeddings since the first letter $d_r$ is present precisely when all the letters for that orbit are available.

At level $t$ preservation of the orbit relations for $t$ forces every automorphism on the letters to agree on each finite set with some member of $G_t$. Its image on the letters is closed by restriction to $L_t$ and continuity on each earlier summand. The membership relations then determine the action on all the $Y_s$, since clopens separate points. Conversely each $g\in G_t$ preserves all relations by compatibility. This is a topological identification. Restriction to isolated letters detects convergence in the group. Pointwise convergence of permutations gives uniform convergence on the compactified letters by tracking preimages of any finite exceptional set under the limit permutation. Joint continuity and compactness give uniform convergence on each $Y_s$. Distinct levels are distinguished by their anchors.

## 4. Adding the action to a rigid curve

We use the construction in Sections 2–4 of *Full homeomorphism groups of curves and planar minimum spaces*. Recall its precise properties. A compact zero-dimensional metrizable space $W$ with countably many closed relations is a subspace of a compact zero-dimensional base $D$. Besides $W$, the base contains copies of the true tuples and their marked positions, and a point at infinity. Unary marks record summands, and binary relations record tuple links, coordinate links and all ordered pairs. A path-connected curve $C(W)$ is made by gluing copies of compact metric trees to $D$ by two designated leaves, using a separate color per binary relation, loop colors for unary marks and infinitely many universal loop colors. For each color the tree interiors, meaning trees with the two attaching ends removed, form a product with a zero-dimensional parameter space in the open complement of $D$.

The trees have finite order at every point and rigid, path-connected, mutually nonhomeomorphic interiors for different colors. One can reserve an extra color, by partitioning the available branch degrees into one more infinite set. The cited theorem identifies every homeomorphism of curves with a unique isomorphism of structures, homeomorphically for the compact-open topologies. It also gives functorial embeddings for induced embeddings of structures, retaining parameters and tree coordinates.

Use this curve at $W_t$. Add the disjoint $K_t$, and attach copies of the extra tree $T_*$ with leaves $a,b'$ using the compact product
$$
\left(\coprod_{s\le t} Y_s\right)\times T_*.
$$
For each $y\in Y_s$ attach $a$ at $y$ in the curve and $b'$ at the image of $h_s(y)$ in $K_t$. The endpoint relation is closed by continuity, giving a compact metrizable space $Z_t$. Every point is joined to the curve by a path.

Both the curve and the entire added $K_t$ can be recognized intrinsically. The points emitting arbitrarily many arcs disjoint except at the starting point are exactly
$$
D\ \sqcup\ K_t .
$$
At the old base use the universal loops. At each point of $K_t$ use the infinite fiber of $h_t$. Outside this union, initial segments of arcs stay in a single tree interior because the color pieces are open there and their parameters zero dimensional. The finite branch orders give the converse.

After removing this intrinsic union, path components are the individual tree interiors. Their colors and coordinates are forced by any homeomorphism. Limits along the original arc between the leaves recover both attaching ends in order. The old base $D$ is exactly the set of attachment points for a universal loop color. Hence the whole old curve and $K_t$ are invariant. The old curve determines the element of $G_t$. The action on $K_t$ is now forced by the other ends of the new trees, since $h_t$ is onto. Conversely the prescribed action extends, using the identity on tree coordinates and the action on each parameter space. This is continuous jointly by the compact product constructions and the continuity of the action on the curve. Restriction to the old curve gives continuity of the inverse identification with $G_t$.

All these constructions respect the original inclusions of predecessor sets and the embeddings of $K_s$. In particular the map from $Z_s$ to $Z_t$ is injective on the old curve, on $K_s$ and on extra tree interiors, with the three types disjoint. It is a topological embedding by compactness and intertwines the actions as required. A missing anchor gives properness and distinguishes nonhomeomorphic spaces. Equation (1) continues to hold. For the curve this follows from induced relations and the common tree coordinates. A tuple lies in both substructures exactly when all entries are in both and it is true in the ambient structure. Extra tree interiors belong to the intersection exactly when their parameter block belongs to both predecessor sets.

## 5. Cohomology and the matrices

The quotient $Z_t/K_t$ has covering dimension at most one. The old curve and the collapsed point form a closed subspace of dimension one. Its complement is the product of the zero-dimensional parameter space with the twice-punctured tree. This is a countable union of compact subsets of dimension at most one, by exhausting the tree away from the ends. Here we use the product inequality and the countable closed sum theorem for covering dimension of separable metric spaces. Hence relative Čech cohomology of $(Z_t,K_t)$ vanishes in every degree above one by the compact quotient axiom and the open-cover definition. Exactness proves assertion 4, including naturality by construction.

Finally use Theorem 2 of *Orthogonal actions and arbitrary rank filtrations in one two-term matrix* on the countable diagram over $P$ with the finite closed filtrations just constructed. That theorem supplies exactly the stated numerical bounds, minimum, Gram inclusions and strict horizontal reindexings. Its forced orthonormal frame of length $b$ ensures that the rank of a point is $b$ plus the first level containing it. Equation (1) on $Z$ means the horizontal embeddings preserve this first level. Transporting the intrinsic spaces and actions completes the proof. $\square$
