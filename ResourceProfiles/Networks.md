# Placed tensor networks as exact resource interfaces

## The complete invariant for two terminals

Use an undirected graph with two distinct terminals and independent edge tensors $\Delta_{2^{a_e\cdot x}}$, where $\Delta_m$ is the two-site equality matrix of size $m$, $a_e\in\mathbb N^d$ and $x$ is stock. A vertex groups all its factors. Internal vertices apply arbitrary local linear functionals and terminals apply local linear maps. Work over a field or with Boolean union and conjunction. Stock is public and maps may depend on it. All results here refer to producing a two-terminal diagonal.

The largest deliverable size is exactly $2^{\lambda(x)}$, where
$$
 \lambda(x)=\min_{C}\left(\sum_{e\in C}a_e\right)\cdot x
$$
over terminal cuts. Flatten across a cut. Each crossing edge contributes its dimension to the product bound on rank, and other edges contribute at most one. For Boolean rank the same proof uses rectangle covers and the fact that a rectangle in an identity covers at most one diagonal entry. Conversely split each edge into bit pairs and route an integral maximum flow by edge-disjoint paths in the expanded multigraph. At each interior vertex enforce equality between incoming and outgoing bits of each path and pin unused bits on both ends to zero. This produces the desired diagonal with coefficient one. The integral max-flow min-cut theorem gives equality.

Form the upper polyhedron $P$ by taking the convex hull of the cut vectors and adding the nonnegative orthant.

**Replacement theorem.** Network $A$ can replace $B$ without losing any diagonal demand in any surrounding two-terminal network attached only at the two ports, for all stocks, exactly when
$$
 \lambda_A\ge\lambda_B\quad\Longleftrightarrow\quad P_A\subseteq P_B .
$$
For a fixed exterior cut assignment the minimum contribution is zero if both ports are on the same side and $\lambda$ otherwise. Minimize over exterior assignments. Conversely take the network alone. Inclusion implies the price inequality. If inclusion fails, a generating cut vector is outside $P_B$. Strict separation from this rational polyhedron gives a nonnegative rational normal (nonnegative by the recession cone), which scales to an integer stock witnessing failure. Equivalently solve the finite strict inequalities against all generating cuts and approximate by rationals.

Parallel composition adds prices and takes Minkowski sums. Series takes their minimum and the convex hull of the union of upper polyhedra. Every nonempty finite list of nonnegative integral generators is realized by a series of single edges. Thus the quotient by all these contextual tests has an explicit inverse construction. Pullback under $x=M y$ with nonnegative integral $M$ sends generators to $M^\mathsf{T}a$ and adds the orthant again.

## Recovering the integer points lost by convexification

Allow a stage made from direct sums and tensor products of equality matrices of sizes $2^{a\cdot x+b}$ with nonnegative integral data. Require a nonempty finite expression. Wire stages in series with fresh internal sites. Its exact deliverable size is the minimum of the stage sizes by the same cut bound and equality routing. The stage sizes are finite sums of powers of two with nonnegative integral affine exponents. These are prescribed constructions of the input tensor at stock $x$. Copying a stock parameter provisions separate bundles and does not copy an unknown state.

**Synthesis theorem.** Every upward region of $\mathbb N^d$ occurs as the stocks delivering one fixed diagonal demand. Moreover for a nonconstant region the minimum number of series stages equals the minimum number of downward lattice-convex cylinders covering its complement exactly. Here a cylinder has a finite downward base in some subset of coordinates, contains every lattice point of the convex hull of that base, and ignores all other coordinates.

**Proof.** A stage fails a fixed demand on a downward set. Its real size function is convex by the sum-of-exponentials formula, so every lattice point in the convex hull of failing points fails. Each coordinate appearing with positive coefficient is bounded on failure. The other coordinates are ignored. This gives the cover lower bound.

Conversely take a nonempty cylinder base $B$. Its downward convex hull $\operatorname{conv}(B)-\mathbb R_+^m$ intersects the nonnegative lattice exactly in $B$. Indeed the convex hull of a downward finite base is downward within the orthant by taking convex combinations of boxes from zero to each base point. Its defining inequalities can use nonnegative integral normals and integral right sides by rational polyhedral elimination and downward closure. Write them as $a_j\cdot x\le b_j$, with $b_j\ge0$. Take a common $L$ at least every right side across the cover and $M$ with $2^M$ larger than every stage's inequality count. Use one stage per cylinder of size
$$
 \sum_j 2^{M(L-b_j+a_j\cdot x)}
$$
and demand $2^{M(L+1)}$. All passing inequalities keep the sum strictly below demand. One violated inequality reaches demand on its own. Thus failure is exactly the cylinder. This also handles boxes with unbounded directions. Constant regions use constant dimensions.

A finite cover always exists. By Dickson's lemma take the finite minimal successful stocks. To fail all of them choose for each a coordinate where stock is strictly smaller. Each choice gives a downward box after taking the tightest bound per coordinate. Discard impossible choices. This finishes the proof.

**Sharp examples.** A plain bit network cannot realize success at $(2,0),(0,2)$ with failure at $(1,1)$, since its real success region is convex. A single direct-sum/product stage cannot realize success at $(1,1)$ with both endpoints failing, since its real failure region is convex. Two stages suffice for the latter by demanding one bit on each coordinate in series.

## Asymptotic comparison at two sites

For a nonzero Boolean matrix of Boolean rank $r$ admitting an $r$ by $r$ triangular restriction with diagonal ones and zeros below, $n$ copies can be prepared from $I_{r^n}$ by a product rectangle cover. Conversely in the product restriction group the diagonal words by sum of digit indices. At least $r^n/(n(r-1)+1)$ words share a sum. Distinct such words are incomparable coordinatewise, so their restriction is an identity. Thus the asymptotic price in equality bits is $\log_2 r$ in both directions. For two such matrices of ranks $r,s>1$, the maximal number of target copies from $n$ source copies is $n\log r/\log s+O(\log n)$. The upper bound follows since the target product has a triangular restriction of size $s^m$ in lexicographic order and a rectangle covers at most one of those diagonal entries. The lower bound uses the extracted identity. This comparison works for all finite poset order matrices by linear extension.
