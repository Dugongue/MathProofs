# Three is the least universal dimension for two-term Gram minima

For a finite or countable matrix $M$ of row width at most two, put unit vectors $u_j\in\mathbb R^r$ on its columns and minimize
$$
D_M(u)=\sup_i\left\|\sum_j M_{ij}u_j\right\|_2.
$$
Write $Z_r(M)$ for the space of Gram matrices of all minimizers in the product topology. This is the same as taking all minimizers modulo a simultaneous orthogonal transformation, by compactness and extension of isometries on linear spans. Minima exist by lower semicontinuity. We use no external pins.

**Theorem 1.** Every nonempty compact metrizable space is homeomorphic to $Z_3(M)$ for a countable matrix of width two with all of the following properties.

* Every column has Euclidean norm one and at most seven nonzeros.
* All nonzero entries lie in $\{3,4,5,6,8,10\}/15$.
* The minimum is $1/3$ and every minimizer has rank three.

This holds simultaneously for every countable diagram of such spaces and continuous maps. Each map reads columns of its target from columns of its source. The reindexings respect identities and composition literally.

Finite diagrams of nonempty finite complexes and simplicial maps admit finite matrices. More generally this holds for finite diagrams of closed subsets of real cubes when the sets and map graphs are each given by finitely many simultaneous rational polynomial equations and weak inequalities. The homeomorphisms can be taken semialgebraic. They are bi-Lipschitz when each object uses its coordinates together with those of its images under the outgoing maps. For Lipschitz diagrams this holds already with the original coordinates.

**Theorem 2.** If $Z_2(M)$ is connected for a finite or countable real matrix of width two, it is homotopy equivalent to a finite or countable product of circles or to such a product divided by simultaneous inversion. In particular the bouquet of two circles cannot occur. Thus three is the least universal dimension, even for individual finite complexes.

The construction uses the projective arithmetic of von Staudt. Compare [Mnëv on rank-three realization spaces](https://www.pdmi.ras.ru/~mnev/MnevUnivStrat.pdf) and [King on linkage configuration spaces](https://arxiv.org/abs/math/9811138). For prescribed rank filtrations the construction of *Orthogonal actions and arbitrary rank filtrations in one two-term matrix* uses additional frame dimensions. Here we work at a single dimension and keep the entire realization space with unique choices at every arithmetic operation.

## 1. Oriented incidence in dimension three

Allow constraints $U\cdot V\ge0$ and $U\cdot V=0$ on unit vectors, and lower bounds $3/5,4/5$ for their inner products. Use an orthonormal triple $e_1,e_2,e_3$. It is unique up to the common orthogonal action. We also use opposite vectors, implemented in Section 2.

Set $c=3/4$. Represent the affine point $(x,y)$ by the normalization of
$$
(cx,cy,1).
$$
A line is represented by a unit normal, so incidence means orthogonality. Affine points always use nonnegative third coordinate. Two independent vectors specify a unique orthogonal unit once the sign of a known nonzero coordinate is selected by a weak inequality. This implements joining two points and intersecting two lines.

The points $(\pm1,0),(0,\pm1)$ are constants. For example the vector of $(1,0)$ is forced by lower bounds $3/5,4/5$ against $e_1,e_3$ since the squares already sum to one. Interchanging axes and using opposite axes gives the other constants. Write $X(x)$ for $(x,0)$ and $Y(x)$ for $(0,x)$ in these coordinates. An input $X(x)$ for $-1\le x\le1$ is specified by orthogonality to $e_2$ and nonnegative products with
$$
(\pm4/5,0,3/5),
$$
available by the same rule. These inequalities exclude the points at infinity on the input axis and say exactly $|x|\le1$.

Horizontal and vertical directions at infinity are $e_1,e_2$. Obtain the directions $(1,\pm1,0)$ up to positive normalization by joining $X(1)$ to $Y(\mp1)$ and intersecting with the line at infinity of normal $e_3$. Select positive first coordinate on the directions. For every nonvertical line below choose the normal with positive second coordinate, and for every vertical line choose positive first coordinate. Every such selection uses only a weak sign test.

* A line of slope $-1$ through $X(x)$ meets the other axis in $Y(x)$. Slope $1$ gives $Y(-x)$. The reverse transfers work as well.
* Intersect the vertical through $X(x)$ and horizontal through $Y(y)$ to construct $(x,y)$. The line of slope $-1$ through that point meets the first axis in $X(x+y)$.
* Join the origin to $(1,y)$. Intersect with the vertical through $X(x)$ and project horizontally to obtain $Y(xy)$.

Lines of prescribed direction use the affine point and the direction at infinity. These joins never use coincident points. The variable join in the product uses abscissas zero and one, and all affine intersections use distinct directions. Consequently every output and auxiliary unit is unique even at zero operands. Every coordinate depends smoothly on the inputs by the normalized cross product formulas with these fixed sign choices.

The sign and vanishing of a computed scalar are tested against $e_1$. Clearing positive denominators and using signed integer arithmetic therefore suffices for every rational polynomial test. No bound on the intermediate affine coordinates is needed. Each finite computation is smooth on a neighborhood of the input cube.

## 2. From tests to sparse columns

Use a temporary norm bound of five. A nonnegative product of two units $U,V$ is equivalent to
$$
\|3U-4V\|\le5.
$$
Use both signs for orthogonality. A lower bound $a/10$ for the product, $a=6,8$, is equivalent to $\|5U-aV\|\le5$ by squaring. Include a singleton of weight five on a frame variable.

Give each variable an alternating cycle of positive and negative copies of the same even length at least four, or a doubly infinite alternating sequence. Use the same length for all variables in a diagram. On each directed consecutive pair $U,V$ impose
$$
\|10U+5V\|\le5.
$$
This forces $V=-U$. The first positive copy represents the variable, using index zero in the infinite sequence. Allocate a separate copy of the required sign per occurrence in the preceding tests, so all actual coefficients are positive. Finite systems can use a common length exceeding twice the largest occurrence count. For countably many tests there are countably many copies of either sign.

Each copy already has squared column norm $125+a^2$ with $a$ the occurrence coefficient or zero. Pad to $225$ by private singleton rows, with the following lists of weights.
$$
\begin{array}{c|rrrr}
a&w_1&w_2&w_3&w_4\\\hline
0&5&5&5&5\\
3&5&5&5&4\\
4&5&5&5&3\\
5&5&5&5&\\
6&4&4&4&4\\
8&3&3&3&3
\end{array}
$$
These rows impose no further condition. Division by fifteen gives all the numerical assertions, since the singleton of weight five makes the bound sharp whenever the system is feasible. The frame forces rank three. All choices are unique after fixing it.

## 3. Spaces and maps

Embed each space as a closed subset of a countable cube $[-1,1]^{\mathbb N}$, for example by distances to a dense sequence with a bounded metric. Its complement is covered by countably many open rational balls on finite coordinate projections missing the set, pulled back to the cube. Forbid these by weak polynomial inequalities. The resulting Gram set is homeomorphic to the original space. Indeed in frame coordinates all variables depend continuously on the inputs, and one recovers $x$ by dividing the first coordinate of $X(x)$ by $c$ times its third coordinate. These coordinates are Gram entries with frame vectors.

For a diagram, encode each map graph in the two cubes by the same closed-set procedure. Use a single frame at each object $p$. Use one block of variables at $p$ for each arrow $h:p\to q$, representing a point of the space at $q$. For each $a:q\to s$ impose the graph condition between the blocks for $h$ and $ah$, with auxiliaries labelled by $(h,a)$. The identity block determines every other block by the graph tests, and composition ensures that all tests hold. Keep distinct auxiliary labels even when blocks coincide.

For $f:p'\to p$ read the block for $h$ at $p$ from the block for $hf$ at $p'$, and read $(h,a)$ from $(hf,a)$. Preserve the internal calculation labels, frame indices and copy indices. The equations hold because $(ah)f=a(hf)$, and the reindexings compose strictly. The assignment of occurrences to copies need not be preserved since the readings act on exact solutions.

For finite polynomial presentations use the given tests directly after rational rescaling of cubes. The lift to Gram matrices is bi-Lipschitz onto its image. Each point in an arrow block is computed by the given map, which in general need not be Lipschitz. To specify the metric statement precisely, use the **graph embedding** of the source into the product of its outgoing target cubes, including the identity cube. With these coordinates the forward map is a finite list of smooth functions on a compact cube and the inverse uses the displayed ratios with denominators bounded away from zero. For an individual space and for diagrams of Lipschitz maps this is bi-Lipschitz also in the original coordinates. Semialgebraicity follows from the formulas. For finite complexes use nonnegative barycentric coordinates with total one and vanishing products on nonfaces. The graphs of simplicial maps use the sums over preimages of vertices. This proves Theorem 1 with the indicated metric convention.

## 4. The connected planar case

The case of no columns is immediate. At the minimum value each row with two nonzero entries gives a condition on the angular difference in the circle $\mathbb R/(2\pi\mathbb Z)$. By squaring it is either vacuous or membership in a closed arc of length strictly less than $2\pi$, possibly a point. Each arc is invariant under inversion, centered at zero or $\pi$. Discard vacuous conditions. Make a graph on the columns with one oriented edge per remaining condition, permitting parallel edges.

Root a spanning tree of each connected component and fix the phase of one root to zero by rotation. On every edge lift the angular difference to its unique representative $t_e$ in the specified real interval centered at $m_e\in\{0,\pi\}$. These lifts are continuous. For every nontree edge the signed sum around its fundamental cycle is an integer multiple of $2\pi$. Conversely these conditions suffice. Starting from arbitrary remaining root phases, integrate along the finite tree path to each vertex. The cycle conditions then give all remaining differences.

Thus modulo rotations the space is a product of a torus $H$ of remaining root phases and a compact space of lifts. The vector of cycle integers is continuous into a product of discrete sets. Reflection inverts $H$ and sends $t_e$ to $2m_e-t_e$, hence acts on the cycle data by an involution. Modulo this involution the data space is totally disconnected. Indeed distinct orbits are finite disjoint sets which can be separated by invariant clopen sets, using finitely many coordinates. Connectedness of the Gram quotient forces a single orbit of cycle data.

For fixed data the lift space is a nonempty compact convex set $K$ cut out by the intervals and linear cycle equations. If there are two data vectors interchanged by reflection, the quotient is homeomorphic to $H\times K$ for one choice. If there is one invariant vector, contract $K$ to the midpoint of any lift and its reflected lift by a straight-line equivariant contraction. The quotient then deformation retracts onto $H$ modulo inversion. This proves the homotopy assertion.

A product of circles has abelian fundamental group. On its inversion quotient every continuous circle-valued function is null-homotopic. To see this, pull back to an invariant function on $H$. By compactness it is uniformly approximated by setting all but finitely many coordinates to the identity, retaining inversion invariance. Sufficiently close maps are homotopic by normalized straight segments, also on the quotient. On a finite torus inversion negates each winding number, forcing the winding numbers of the invariant function to vanish. It thus lifts to a real argument. The argument is inversion invariant since the difference under inversion is constant and vanishes at the identity. It descends to the quotient, giving the contraction.

The bouquet of two circles has nonabelian fundamental group and admits a non-null circle map by retraction. It cannot occur in either case. In dimension one the Gram space lies in a product of two-point sets, completing the proof. $\square$
