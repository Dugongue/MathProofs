# Polynomial diagrams as restrictions of one matrix

A reduction preserving integer tuples on separate instances can still fail when witnesses have to agree on an overlap. The following construction preserves the restriction maps and also controls homotopies of the witnesses.

All matrices in this note have entries zero or one, and $0\le t<1/4$. For an indicated submatrix let $Y$ denote the sublevel $p^\top Cq\le t$ on the two probability simplices. The common target $D$ is the disjoint-support sphere in a distinguished four by four identity block. Write $\mathcal R(Y)$ for the space of retractions onto $D$ with the compact-open topology.

## Statement for systems of equations

Give a finite list of integer variables and integer polynomial equations. A subsystem selects some variables and some equations using only those variables. Include the empty subsystem. There is one finite matrix with a marked submatrix $C_I$ for every subsystem $I$ with the following properties.

1. Subsystem inclusions give row and column inclusions. All marked sublevels $Y_I$ are therefore subspaces of one space, by extension of laws by zero. Intersections satisfy $Y_I\cap Y_J=Y_{I\cap J}$.
2. The degree maps biject $\pi_0\mathcal R(Y_I)$ with the integer solutions of $I$, naturally under restriction.
3. For $I\subseteq J$, restriction $\mathcal R(Y_J)\to\mathcal R(Y_I)$ is surjective on fundamental groups at every chosen retraction of $Y_J$, using its restriction as the other basepoint.
4. For two subsystems, $Y_I\cup Y_J$ is a strong deformation retract of $Y_{I\cup J}$. Thus two retractions agreeing pointwise on the overlap extend simultaneously, and the space of their joint extensions is contractible.

All claims hold for the same marked matrices throughout the specified threshold range. No existence of a retraction on an inconsistent subsystem is presumed.

## Separate the auxiliary variables by equation

Use the construction of [One retraction class per integer solution](Classes.md). Give each listed polynomial its own arithmetic circuit and fresh gate variables. For **each** resulting homogeneous quadratic equation $Q_i=0$ introduce two fresh auxiliary spheres with inclusions $\nu_{i0},\nu_{i1}$. Instead of a shared sum of squares, attach two four-cells with maps

$$
\nu_{i0}\eta+\nu_{i1}\eta,\qquad
\beta_i+\nu_{i1}\eta,
$$

where $\eta$ is the Hopf map and $\beta_i$ is the sum of Whitehead products for $Q_i$. The first forces the two auxiliary degrees to vanish. The second then imposes $Q_i=0$. The two loops of auxiliary sphere maps act on the corresponding extension ambiguities by $(1,0)$ and $(1,1)$ modulo two. They identify all filling choices as proved in [Classes.md](Classes.md). Deleting a listed equation deletes its entire circuit and associated auxiliary pairs and cells. This proves the degree assertion at the level of cell complexes, including naturality.

## Lifting loops of retractions

Work first on the wedge with reduced attaching cones. For a subsystem $I$, let $G_I$ be the space of based sphere maps on all wedge summands, with the distinguished summand fixed to the identity. Thus $G_I$ is a product of copies of $\operatorname{Map}_*(S^2,S^2)$ for the free summands. Let $H_I$ be the product of $\operatorname{Map}_*(S^3,S^2)$ over the attaching maps. Composition with those maps gives $\Phi_I:G_I\to H_I$. The retraction space is the homotopy fiber of $\Phi_I$ over the tuple of constant maps, since filling each cone specifies a path to the constant map.

Choose a retraction for the larger subsystem $J$. By a path we may take each auxiliary sphere map to be constant. Restrict this choice to $I$. The homotopy-fiber sequences yield a commuting diagram of exact sequences, one row for each subsystem, of the form

$$
\pi_2 H\longrightarrow \pi_1\mathcal R
\longrightarrow \pi_1 G\xrightarrow{\Phi_*}\pi_1 H.
$$

The given nullhomotopies transport basepoints in $H$. The vertical maps on $G,H$ are coordinate projections.

Given a loop class of retractions downstairs, project it to $\pi_1 G_I$ and lift that class to $\pi_1 G_J$ by using constant loops in new coordinates. Its obstruction in $\pi_1 H_J$ vanishes on every old cell. On each new pair of cells it can be cancelled independently by the two auxiliary loops above. This puts the lift in the kernel of $(\Phi_J)_*$, so exactness gives a loop of retractions upstairs. Its restriction and the prescribed loop have the same image in $\pi_1 G_I$. Their discrepancy therefore comes from $\pi_2 H_I$. Lift that element to $\pi_2 H_J$ by the product projection and use its image to correct the upstairs loop. This proves surjectivity without any assumption about vanishing of higher homotopy groups.

## Simultaneous finite complexes and matrices

For the passage to disjoint spheres use a separate edge from the basepoint of each free sphere to the basepoint of the distinguished sphere. Represent each attaching map using only its participating spheres and their edges. Choose its simplicial approximation and the joins and cone of [Classes.md](Classes.md) once, with domain and cone vertices private to that cell. In this construction subdivision of the attaching domain suffices. The initial spheres keep their tetrahedral boundaries. Each subsystem gives a subcomplex $K_I$. The rules give

$$
K_{I\cap J}=K_I\cap K_J,\qquad K_{I\cup J}=K_I\cup K_J.
$$

To see compatibility of the homotopy comparisons, collapse the initial tree for every subsystem by the same map on retained edges. For each cell choose the homotopy to the specified wedge attaching map inside its own participating wedge once and use it on a collar of its cone. The joins collapse to the initial complex by sending domain vertices to their images. The resulting maps to the wedge with attached cells commute with inclusions. They are homotopy equivalences by homotopy invariance of the attached cones. Collapsing the basepoint radii for the reduced cones is likewise compatible. All comparisons fix the distinguished sphere.

Subdivide relative to the union of the initial spheres as in [Spectra.md](Spectra.md), a construction commuting with these subcomplex inclusions. For each subsystem use all vertices as rows and **all nonempty faces** as columns. A matrix entry is one for nonincidence. This preserves the identity marks. Since the nonfaces still contain an incompatible pair or an entire marked tetrahedral boundary vertex set, the row complex at every indicated level is exactly the subdivided $K_I$. The row and column index intersections give assertion 1.

The comparisons $Y_I\to U_I\leftarrow |K_I|$ through the row image commute with inclusions. They induce equivalences on spaces and on the distinguished marks. The mapping-space argument in [Classes.md](Classes.md) gives weak equivalences comparing retraction spaces. These also commute with restriction, using throughout the same projection from the target block sphere to the boundary of its row simplex. Thus the component and fundamental group assertions transfer to the actual matrices. Changes of basepoint along paths preserve surjectivity.

## Extension over unions

Consider the span of spaces for $I,J$ over $I\cap J$. The maps just described compare its homotopy pushout with that of the corresponding span of simplicial complexes by objectwise homotopy equivalences. All comparisons commute with the maps to the spaces indexed by $I\cup J$. For the complexes the ordinary union equals the larger complex, and is a homotopy pushout because subcomplex inclusions are cofibrations. For the matrix spaces the ordinary union is also a homotopy pushout by compatible triangulation of the closed semialgebraic pairs. Thus $Y_I\cup Y_J\hookrightarrow Y_{I\cup J}$ is a homotopy equivalence. Being a cofibration it is a strong deformation retract inclusion. Precomposing any extension with this deformation contracts the space of extensions to the one obtained by composing the prescribed map on the union with the endpoint retraction. This proves assertion 4.

## Consequence for polynomial diagrams

Let $P$ be a finite poset. For each $j\in P$ let $Z_j$ be an integer polynomial zero set. Suppose for $i\le j$ there are polynomial maps $f_{ij}:Z_j\to Z_i$, identity on equal indices and compatible with composition on the solution sets. Use separate tuples $x_i$ for the objects. Impose the equations of each $Z_i$ and the equations $x_i=f_{ij}(x_j)$ for strict comparisons. For the subsystem indexed by $j$ take all data supported on the downset of $j$. Its solutions are in bijection with $Z_j$, since the top tuple uniquely forces every lower tuple and the composition law guarantees consistency. Consequently the original maps are realized by literal restrictions of retractions on one collection of nested submatrices, after passing to components. The construction makes no choice of inverse separately along each arrow.
