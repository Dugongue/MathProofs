# One periodic matrix for every countable diagram, with strictly composable column maps

**Theorem.** There exists a single translation invariant matrix on $\mathbb Z^2$, with finitely many row and column types per site and rows supported within single sites or across nearest-neighbor edges, with all the following properties.

* Its entries are in $\{0,3,4,5,6,8,10\}/15$. Each column has norm one with at most seven nonzeros. Each row has at most two nonzeros.
* For unit vectors in $\mathbb R^3$ on the columns the minimum of the supremum of the norms of the row combinations is $1/3$. Every minimizer spans $\mathbb R^3$.
* Fix one pair of columns at the origin. Form the Gram matrices of minimizers, with the product topology, and take fibres of the corresponding Gram entry. For **any countable category** and any diagram of nonempty compact metrizable spaces and continuous maps, distinct values for the objects give fibres homeomorphic to those spaces, with all arrows implemented by column reindexings. These reindexings preserve identities and composition as literal functions on the entire column index set.

In detail, for an arrow $f:p\to q$ the prescribed map in Gram coordinates is
$$
G\longmapsto(G_{\pi_f(i),\pi_f(j)})_{i,j},
\qquad
\pi_{gf}=\pi_f\circ\pi_g,\qquad \pi_{1_p}=1.
$$
The maps act on the indicated fibres. Reindexings need not commute with translations or preserve other fibres. The parameters are arbitrary real values and no computability assertion is made.

Both the spatial dimension two and the vector dimension three are least possible. The former follows from *The sharp spatial dimension for universal Gram fibres*. For the latter, in dimension two any pins just impose further closed angle constraints. The lift proof in *Three is the least universal dimension for two-term Gram minima* therefore still rules out a connected bouquet of two circles. We recall that argument below.

A projection of stored input data need not transport a single auxiliary column of the target computation. We arrange that every local computation on every finite tuple of available scalars is already present, with infinitely many copies. The instruction stream itself has to be available as data for this to work.

## 1. A local geometry with redundant columns

Use the oriented projective arithmetic of *Three is the least universal dimension for two-term Gram minima*, Sections 1–2. Synchronize an orthonormal triple across edges. A register $x\in[-1,1]$ uses the unit proportional to $(3x/4,0,1)$ with positive last coordinate. Constant directions at infinity, joining points by lines and intersecting lines implement signed addition and multiplication. All joins and intersections use distinct points or distinct directions on the whole input cube. For example multiplication joins the origin to $(1,y)$ in affine chart coordinates and uses the vertical through $(x,0)$. Normals have their sign fixed by a known nonvanishing coordinate. Thus polynomial calculations give **total continuous unit-valued functions on the whole register cube**, even for inputs that fail the final tests. Compute integer polynomials after clearing denominators. A final sign or zero test uses the output against a fixed axis and adds no variables.

Use the alternating copy cycles and singleton padding of that construction. Before scaling, opposition of consecutive copies is imposed by $\|10U+5V\|\le5$, and orthogonality or a sign by $\|3U\pm4V\|\le5$. Lower bounds $6/10,8/10$ use $\|5U-aV\|\le5$ for $a=6,8$. With one occurrence of weight $a$ or none per copy, the cycle uses squared norm $125$, and $100-a^2$ is filled by at most four singleton squares from $3,4,5$. Use the prescribed singleton of weight five and divide by fifteen. Take a common sufficiently large finite cycle per variable. Each unit, with either sign, is now a column. The construction is local because there are only finitely many occurrences per site, and neighboring registers can be copied by equality of units. Use fixed routes for larger finite neighborhoods.

## 2. The fixed array of tests

Use the square array in *A single periodic square lattice for all compact orthogonal actions of the permitted types*, Sections 2–3, with scalar data only. We describe the required modifications. The labels $-1,0,1$ for each axis are constant transversely with allowed consecutive pairs $(-1,-1),(-1,0),(0,1),(1,1)$. The joint zero starts a computation on the closed positive quadrant, with the free scalar sequence $y$ on its horizontal boundary copied up, and time increasing vertically. Inactive sites have default data. A constant negative labeling attains the minimum. At the joint zero use an observed scalar $(1+z)/2$ for initial code $z$, zero elsewhere. Read this by inner product of its register with the first axis. This strictly increasing encoding of the scalar makes a positive pin at the origin fix both axes and $z$.

As before, one head carrying bounded scalar registers moves at most one place in each time step. It reads a code in base $2m$ with distinct even digits $0,2,\ldots,2m-2$ for instructions. The rule for reading digit $d$ is $2mz=d+z'$ with tail $0\le z'\le1$. Use a Boolean flag per digit, exactly one at a head, zero away from heads. Impose each conditional test by multiplying its equation or weak inequality by the flag. Finite control states are handled the same way. On a valid marked history all flags are unique, since digit intervals are disjoint. Next-row head data are determined by the sending neighbors, with no multiple arrivals allowed. Only the decoded instruction, never a comparison on free input data, determines movement and control. The operations on data are reading, copying, resetting, negating, adding in range, multiplying, halving and testing nonnegativity. A failed test has no legal continuation.

Include a special prefix consisting of $j$ repeats of one instruction followed by a delimiter. Starting from one, halve a register at each repeat, leaving $u=2^{-j}$. At the delimiter save the entire remaining code $t$ in another register. Neither saved register is subsequently changed. The remaining program can test membership of
$$
(u,t,y)\in E
$$
for any specified closed subset $E$ of $[0,1]^2\times[-1,1]^{\mathbb N}$. Indeed, test exclusion of each open rational ball in finitely many coordinates covering the complement. Read the saved registers like inputs. After clearing denominators evaluate signed monomials with multiplicities, scaling all by the same sufficiently small power of one half before summing, with the sign at the end independent of this scale. Movements, arithmetic and resets are all scheduled by the instructions. A finite list may end in infinite idling. The program tests the actual $t$ as an argument. The closed set will be specified **before** choosing this program.

At this point the finitely many local conditions are simultaneous rational polynomial equations and weak inequalities on bounded scalar fields. Include among the fields all discrete labels, data, flags and codes. Neighbor fields can be routed in as exact copies. Regard the scalar sequence $y$ as the values of a distinguished data field along the nonnegative horizontal axis. All scalar fields on a successful marked computation are obtained by finite expressions in entries of $y$, the parameter $t$ and rational constants, using addition, multiplication and clipping to the register interval. In particular shifted codes are rational affine expressions in $t$ for the fixed stream and time. Discrete flags are constants for fixed object and site. Intermediate affines may be implemented as a single clipped rational polynomial on the input cube.

Let $a$ be the finite number of scalar arguments of the entire collection of calculations at one site. Include local scalar fields as arguments, padding to at least one. At **every** site perform an extra copy of all these calculations on $a$ consecutive horizontal data fields starting there, omitting only the final sign and equality tests on computed answers. Keep all tests defining arithmetic, signs for normalizations and bounds on scalar inputs. The copy is always defined, even for nonsensical assignments of the flags. This adds a fixed finite neighborhood. Routing requires only exact copies. There is no iteration of this duplication step.

Consequently there is a finite list of continuous functions
$$
V_i:[-1,1]^a\longrightarrow S^2
$$
such that every physical column, in the common frame, is one of these functions on a tuple of scalar field values. Conversely every $V_i$ occurs on **every consecutive $a$-tuple** of the input row. Include the constant axes, the input-register units and both signs of each function. The only new units of the extra calculations are outputs and intermediates of the same arithmetic on the new arguments. The columns of the routing and normalization are signed copies. The constraints on the final answers of the actual calculations add only rows. This proves both assertions without requiring any calculation to simulate its own implementation.

## 3. The closed set to be tested

Number the objects by distinct positive integers $j(p)$ and choose countably many continuous scalar coordinates embedding each $X_p$ in the countable cube. On $X_p\times[0,1]$ form a countable family $\mathcal A_p$ of scalar functions.

* Include the coordinate $t$ and every coordinate of $f(x)$ for each arrow $f:p\to q$, using the chosen embedding of $X_q$. Include the identity arrow in this rule.
* Close under all rational polynomials in finitely many arguments followed by clipping to $[-1,1]$, including constants.

All functions are continuous. Pullback by $(x,t)\mapsto(f(x),t)$ takes $\mathcal A_q$ into $\mathcal A_p$. Arrange a sequence $y_p(x,t)$ of these functions evaluated at $(x,t)$ such that every ordered $a$-tuple occurs infinitely often in consecutive positions. Concatenate lists with repetitions. In particular $x$ is recovered from the sequence.

Define $E$ as the closure of the union over objects of the compact sets
$$
\{(2^{-j(p)},t,y_p(x,t)): x\in X_p,\ 0\le t\le1\}.
$$
Each chosen first coordinate is isolated among those coordinates, so its slice is unchanged. Now choose a single stream testing $E$ and denote its actual code by $t_*$. For each object use its own prefix followed by this same stream. There is no fixed point assumption since $E$ used a free variable $t$. The codes give distinct observed Gram entries.

At object $p$ the allowed sequences are exactly $y_p(x,t_*)$ for $x\in X_p$. All remaining data are uniquely determined after frame standardization. Input extraction is continuous on Gram matrices by reading inner products with frame axes. By compactness the Gram fibre is homeomorphic to $X_p$.

## 4. Transporting every column

Let $\mathcal D_p$ consist of the distinct functions from $X_p$ to the unit sphere obtained by applying any $V_i$ to any $a$ members of $\mathcal A_p$ evaluated at $t_*$. These functions pull back along the arrows by Section 3. By Section 2 every physical column belongs to $\mathcal D_p$ as a function on the fibre in its standard frame. This includes prefix and shifted-code registers since the affine constants can depend on the object and site. Conversely every member of $\mathcal D_p$ occurs infinitely often by the extra calculations on the input row.

For each object label the same physical column index set bijectively by $\mathcal D_p\times\mathbb N$ so that the first label is its actual unit-valued function. For $f:p\to q$ send target label $(V,n)$ to source label $(V\circ f,n)$. Inner products give the desired map at every point. Equality of functions, independent of how they were computed, gives the strict composition laws.

## 5. The exact extension to uncountable map families

**Theorem 2.** For a category with countably many objects but arbitrary arrow sets, a diagram of nonempty compact metrizable spaces with continuous maps admits this same realization exactly when each object has a countable separating family of continuous real functions whose pullbacks along arrows into that object form a countable family at each fixed source. For topological arrow spaces with continuous composition, if pointwise continuity of the column reindexings in the arrow is required, add the condition that each such pullback as a function of the arrow be locally constant for fixed source and target.

Necessity uses the countably many Gram entries, whose pullbacks are Gram entries. In the continuous version the two selected indices are locally constant. For sufficiency use bounded rescalings of the separating functions as embedding coordinates. Their pullbacks in Section 3 still form a countable family. For a coordinate already pulled back along an arrow $h$, further pullback by $f$ uses $hf$. Thus in the continuous version this is locally constant in $f$ by continuity of composition. Each resulting label pulls back locally constantly since expressions are finite. The occurrence number is unchanged, giving pointwise continuity. $\square$

For example, take any countable list of nonempty compact zero-dimensional metrizable spaces and **all continuous maps** between them. Use characteristic functions of clopens. Pullbacks of clopens are clopen, there are only countably many, and uniform convergence makes any one pullback locally constant. Thus the fixed matrix represents this entire category by continuously varying column selections. For the Cantor set this includes the full monoid of continuous self-maps. The rotations of a circle acting on the circle fail even the countability condition, since every nonconstant continuous real function has uncountably many translates by evaluation at one point.

The criterion also applies to the curves in *All nonconstant maps between compact curves at consecutive Gram ranks*, Theorem 1, with **all nonconstant maps**. Indeed the vertices form a compact zero-dimensional set. For each color the connecting pieces are indexed by a compact zero-dimensional edge set and have a fixed compact metric model with two distinct ends. Maps act continuously on the vertex and edge parameters, keeping the piece coordinate fixed. Use the following functions.

* Take clopen indicators on the vertices, extended to each piece by interpolation between endpoint values with one fixed continuous weight function per color equal to zero and one at the respective ends.
* On each color use products of clopen indicators in its edge set with a countable collection of functions on the model vanishing at both ends, separating the interior and detecting every interior point. Extend by zero elsewhere. Such a collection comes from distances to a dense sequence multiplied by distance to the two-point end set, including the latter distance itself.

These functions descend continuously from the defining compact disjoint sum and separate the quotient points. Pullbacks only change clopen indicators. They depend locally constantly on the map since vertex restrictions vary uniformly and the edge parameters are the ordered vertex pairs for each fixed color. Thus even the full spaces of nonconstant maps of these connected examples admit the asserted implementation.

## 6. Minimal dimensions

For vector dimension two, a nonvacuous two-term row at the minimum constrains the angular difference to a closed proper arc, and a pin is the intersection of two such inequalities, discarding any vacuous ones. Lift each arc to a real interval centered at zero or $\pi$. Fix a spanning tree in each component of the constraint graph. Differences integrate from root phases exactly when the signed sums on the fundamental cycles are integer multiples of $2\pi$. After fixing one root by rotation, the free root phases form a product of circles. For fixed cycle integers the remaining lifted variables form a compact convex set. Reflection negates root angles and reflects lifts about their centers. The integer data modulo this involution are totally disconnected since distinct finite orbits admit disjoint invariant clopen neighborhoods. A connected Gram fibre thus uses one orbit of data.

For two exchanged data vectors, use one and contract its convex set. For invariant data, contract to the midpoint of a lift and its reflection. Thus the fibre is homotopy equivalent to a product of circles or its inversion quotient. The former has abelian fundamental group. Every circle-valued continuous function on the latter is null-homotopic. Indeed pull it back to the product and approximate uniformly by setting all but finitely many coordinates to one. Sufficiently close invariant maps are homotopic through invariant maps by normalized linear interpolation. On a finite torus inversion invariance kills the winding numbers and hence gives a real lift, which is invariant since its difference under inversion is constant and vanishes at the identity. The lift descends and contracts. The bouquet of two circles has neither property. Vector dimension one gives totally disconnected Gram spaces. Together with the finite-cut bound cited above this proves minimality. $\square$
