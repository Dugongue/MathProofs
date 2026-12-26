# A Hawaiian Whitehead theorem and compactified telescopes invisible to all shrinking spheres

Karimov and Repovš ask in [Problems 5.2 and 5.3](https://doi.org/10.1090/S0002-9939-09-10217-4) whether Hawaiian groups at infinity detect homotopy equivalences of one-point compactifications of polyhedra. We obtain a finite-dimensional recognition theorem and counterexamples in unbounded dimension. The examples have infinite homotopy dimension in the sense of [Conner and Kent](https://arxiv.org/abs/1702.05194).

Write $L^+$ for the one-point compactification of a locally finite countable polyhedron, based at the added point $o$. Write $\mathcal H_n(X,o)$ for based homotopy classes of maps from a shrinking wedge of countably many $n$-spheres. Use $\mathcal H_\infty$ for the shrinking wedge of these earrings over all $n\ge1$, as in [Karimov and Repovš, §4](https://arxiv.org/abs/0910.0531). Thus every positive sphere dimension occurs infinitely often. A sequence of maps **shrinks** if every neighbourhood of $o$ contains all but finitely many of their images. The wedge topology says precisely that the individual based sphere maps shrink. A based homotopy is a family of based homotopies shrinking in the same sense, by compactness of the time interval.

**Theorem A.** Suppose $X=L^+$ and $Y=M^+$ are connected, with the polyhedra of dimension at most $d<\infty$. A based map $f:X\to Y$ inducing isomorphisms on $\mathcal H_n$ for $1\le n\le d+1$ is a based homotopy equivalence.

This answers Problem 5.2 affirmatively for connected compactifications, including connected polyhedra. The printed question permits disconnected spaces. In that generality the answer is negative and we give the precise additional component conditions in Section 2.

**Theorem B.** For every subset $S$ of the odd primes there is a connected countable polyhedron $L_S$ whose one-point compactification $X_S$ is a Peano continuum with the following properties.

* All positive-dimensional homotopy groups and all $\mathcal H_n$ at infinity, including $\mathcal H_\infty$, vanish.
* The primes occurring as orders of elements of the reduced complex $K$-groups of $X_S$ are exactly those in $S$.
* For nonempty $S$, no finite-dimensional Hausdorff space homotopy dominates $X_S$. For empty $S$ the space is a compact interval.

Thus the constant map to the compactified ray answers Problem 5.3 negatively for every nonempty $S$. There are continuum many distinct homotopy types. This does not give the finite-dimensional example asked for in Problem 5.1.

The Peano dimension of a group is the least covering dimension of an aspherical Peano continuum with that fundamental group, when defined. Aspherical means vanishing of all higher homotopy groups. Conner and Kent's Conjecture 1 asserts that each such realization has homotopy dimension equal to the Peano dimension of its group. Homotopy dimension minimizes covering dimension over Hausdorff spaces in the homotopy type.

**Corollary.** For every group with a finite-dimensional aspherical Peano realization, the asserted equality fails for some other realization. Its homotopy dimension can be infinite even with a map back inducing isomorphisms on all homotopy and Hawaiian groups at the chosen points.

Indeed take the product of the given realization with any $X_S$ for nonempty $S$. Products preserve the indicated groups coordinatewise and $X_S$ is a retract. For the trivial group, failure already follows from the earlier weakly contractible noncontractible Peano continua of Karimov and Repovš, since homotopy dimension zero would force contractibility. The new distinction here includes the infinite Hawaiian group. [Theorem 4.1 of Karimov and Repovš](https://arxiv.org/abs/0910.0531) detects the Taylor example by that group.

## 1. Simultaneous fillings

If $L^+$ is connected, $L$ has no compact components. Every point can be joined to $o$ by a path, and points approaching $o$ can be so joined by shrinking paths. Take a finite subcomplex containing a prescribed compact set and remove all its vertices from the one-skeleton. Discard the finitely many finite components meeting their finite neighbour set. All remaining components are infinite, since an untouched finite component would have been compact to begin with. Outside a larger finite subcomplex each point can be joined within its simplex to a remaining vertex while missing the prescribed compact set. Each such vertex begins an infinite simple ray in its component by local finiteness. The ray tends to $o$. An increasing finite exhaustion gives the shrinking assertion.

Use the reduced mapping cylinder $C$ of $f$, identifying the interval over the basepoint to a point. It contains $X$ at its lower end and retracts by a based deformation to $Y$. The inclusion $X\subset C$ induces the indicated isomorphisms on Hawaiian groups. Both spaces have the shrinking path property. For $C$, apply the cylinder deformation followed by paths in $Y$. A continuous based homotopy carries shrinking maps to shrinking homotopies.

**Filling lemma.** Suppose $1\le k\le d+1$. For a shrinking sequence of maps of pairs
$$
 u_j:(D^k,S^{k-1})\longrightarrow (C,X)
$$
one can choose maps $v_j:D^k\to X$ with the same boundaries, and homotopies in $C$ from $u_j$ to $v_j$ relative to the boundary, such that all these homotopies shrink. Finite lists are included by padding with constants. For $k=0$ one can move shrinking points into $X$ by shrinking paths.

Moving the basepoint of a sphere along a path uses a boundary collar in the cube model $I^n/\partial I^n$. The reverse move cancels it by contracting a path and its reverse. These operations use only the original images and the paths. A filling of a sphere gives a based null homotopy by contracting the parameter disk to a marked boundary point.

For $k\ge2$ join the marked points of the boundary maps to $o$ by shrinking paths in $X$. After basepoint change the resulting $(k-1)$-spheres in $X$ are simultaneously null in $C$ by the given disks. Injectivity on $\mathcal H_{k-1}$ gives shrinking based null homotopies in $X$. Undo the paths to obtain shrinking fillings $b_j$ in $X$ of the original boundaries. For $k=1$ use paths in $X$ between the two endpoints via $o$.

On the boundary of $D^k\times I$ put $u_j$ below, the unchanged boundary on the side and $b_j$ above. This gives shrinking $k$-spheres in $C$. Flatten a small disk in the interior of each top face to its centre by a reparametrization fixed on the rim of the face. Mark a point on the rim of the small disk and join its image to $o$ by shrinking paths in $X$. Transport the sphere classes to $o$. By surjectivity on $\mathcal H_k$, their inverses are represented by shrinking spheres in $X$ with shrinking based comparison homotopies in $C$.

Transport back and insert the inverse sphere in the flattened disk. Pinching its rim produces the product of the original class with its inverse, choosing the orientation of the insertion accordingly. This works also for loops read in traversal order. The comparison homotopies followed by cancellation supply shrinking null homotopies of these modified boundary maps. Indeed product, reversal and cancellation use fixed parameter maps and the only paths added were the shrinking basepoint changes. Extend over the cylinders by coning the null homotopies. The new top disks are the desired $v_j$, proving the lemma.

## 2. Finite dimension

Let $Z$ be another compactification of this kind with polyhedron dimension at most $d+1$. A based map $Z\to C$ taking a closed subpolyhedron together with infinity into $X$ can be deformed into $X$ fixing that subset.

Use a locally finite triangulation respecting the subpolyhedron. Work in order of increasing dimensions. Vertex paths exist by the lemma. At a $k$-simplex the original map on the bottom and the tracks already assigned on the sides of its prism form a $k$-disk with boundary in $X$. The lemma supplies the top face in $X$ and a filling of the prism. In detail, two maps of disks homotopic relative to their common boundary give an extension over the ball bounded by the two disks, by collapsing the constant side tracks of the homotopy. The images shrink over distinct simplices. This follows inductively since the original map is continuous at infinity, each face occurs in finitely many simplices, and the lemma applies simultaneously in each dimension. On the prescribed subset use the constant tracks. Local finiteness gives continuity off infinity and the finite number of dimensions gives continuity there.

Apply this with $Z=Y$ to deform its inclusion in $C$ to a map $g:Y\to X$. Cylinder retraction gives $fg\simeq 1_Y$ by a based homotopy. In $C$ the maps $gf$ and $1_X$ are based homotopic. Apply the same construction to this homotopy on $(L\times I)^+$ fixing its ends. This space is $X\times I$ with the basepoint interval collapsed. Thus $gf\simeq 1_X$ in $X$, as required.

In the disconnected case the component of infinity consists of infinity and all noncompact components of the polyhedron, by the ray argument. It is itself the compactification of their union, or a singleton. Other components are compact and open. The positive Hawaiian groups at infinity see only its component. The extra necessary and sufficient conditions for a homotopy equivalence are bijectivity on components and homotopy equivalences on all the other components. Indeed the preceding proof applies on the component of infinity, and inverses and homotopies on distinct compact components assemble continuously since all but finitely many whole components are in any neighbourhood of infinity. For a counterexample without these conditions, take a ray and a separate circle, and collapse that circle to a separate point. This even preserves the based Hawaiian set in dimension zero since only finitely many terms of a convergent sequence can lie in the isolated component.

## 3. Maps killing spheres and retaining complex K-theory

Write $M_r(p)=S^r\cup_p e^{r+1}$ for a Moore space with bottom dimension $r$ and attaching map of degree the odd prime $p$. Put $q=2(p-1)$. We will take $r$ sufficiently large and divisible by $q$.

By [Adams, *On the groups J(X) IV*, Theorems 1.7 and 12.1](https://doi.org/10.1016/0040-9383(66)90004-8), there is a map
$$
 M_{r+q}(p)\longrightarrow M_r(p)
$$
inducing an isomorphism on reduced complex $K$-theory in both parities. Indeed apply the prime case in a sufficiently high odd bottom dimension and suspend as necessary. The other parity group in the initial case is zero by the cofiber sequence. Consequently one can lower the bottom dimension by any positive multiple of $q$ ending in this range, by composition.

For large $r$ there is also a retraction up to homotopy
$$
 M_r(p)\wedge M_r(p)\longrightarrow M_{2r}(p)
$$
of the bottom-sphere inclusion in the first factor. Here are the details. In the stable category let $M$ be the cofiber of $p$ on the sphere spectrum. Then $\pi_0 M=\mathbb Z/p$ and $\pi_1 M=0$, since the first stable stem has order two. Applying stable maps into $M$ to the cofiber sequence gives $[M,M]\cong\mathbb Z/p$, so $p$ times its identity is zero. The cofiber sequence smashed with $M$ therefore splits at the inclusion $M\to M\wedge M$. Suspending this stable retraction and its identity composite sufficiently far realizes the map and the homotopy on spaces, by the definition of stable maps between finite complexes. Using even suspensions gives the displayed dimensions, and one may suspend further.

For large $a$ divisible by $q$ put $r=a+q$. Compose
$$
 M_r(p)\times M_r(p)
 \longrightarrow M_r(p)\wedge M_r(p)
 \longrightarrow M_{2r}(p)
 \longrightarrow M_a(p) .                                          \tag{1}
$$
The first map is the smash quotient, the middle map the retraction and the last an iterate of Adams maps, since $2r-a=a+2q$. This composite kills **all** positive homotopy groups at once. The two factors generate the homotopy groups of the product and each is collapsed by the first map.

In the other direction (1) is injective on reduced complex $K$-theory by pullback, even after smashing it with any based finite complex. For the last map the isomorphism persists on smashing by cellular induction using the cofiber exact sequences. The retraction gives a split injection. For the first map use the natural stable splitting of a product into its two factors and their smash. Indeed after suspension the inclusion of the wedge has a left inverse by pinching and using the two projections. The quotient onto the smash thus splits stably, also after smashing with a further factor. All statements use both parities. By the same natural splitting, replacing one factor in a product by (1) and taking the identity on any other factors still gives such an injection. Hence so do products of these maps. Projection away from additional factors is harmless by its section.

Enumerate the odd primes as $p_1,p_2,\ldots$. At stage $i\ge1$, for each $j\le i$ with $p_j\in S$, include $2^{i-j}$ copies of
$$
 M_{a_j+(i-j)q_j}(p_j),\qquad q_j=2(p_j-1),
$$
where $a_j$ is a sufficiently large multiple of $q_j$ exceeding $j+2$. Write $P_i$ for the product, with empty product a point. Put $P_0$ equal to a point. Define $f_i:P_{i+1}\to P_i$ by pairing successive factors of each old prime and applying (1). Ignore any newly introduced prime. Then
$$
 (f_i)_*=0\text{ on every }\pi_k,\ k\ge1,\qquad
 f_i^*\text{ is injective on }\widetilde K^*.                        \tag{2}
$$
The spaces have CW structures with one vertex and no positive cells of dimension at most $i+1$. In particular their connectivity goes to infinity. Their reduced $K$-groups are finite with prime support exactly the primes used by that stage. Indeed each factor gives a summand of order $p_j$ by the cofiber sequence and projection. The stable product splitting reduces the upper bound to smashes of factors, obtained by repeatedly taking cofibers of prime multiplication on suspensions of smaller smashes. Exactness gives finiteness and introduces no other primes.

## 4. The telescope and its tails

Take based piecewise linear representatives of the bonding maps by simplicial approximation relative to the vertex. One can subdivide the successive finite source polyhedra in order with the target triangulation already chosen. Join $P_i$ at height $i$ to $P_{i+1}$ at height $i+1$ by the mapping cylinder of $f_i$ with target below. The resulting telescope $L_S$ is a connected locally finite countable polyhedron. Finite simplicial mapping cylinders are polyhedra with both end spaces subpolyhedra, so their triangulations can be matched by common subdivisions on the shared levels and relative subdivision. Write $X=X_S=L_S^+$, and let $T_i$ be the closed tail from height $i$ including infinity. These tails shrink to infinity and each is a neighbourhood of it. Open tails are path connected by the ray of basepoints. Thus $X$ is compact metrizable, connected and locally connected, a Peano continuum.

We check that the inclusion
$$
 P_i\longrightarrow T_i                                             \tag{3}
$$
is a weak homotopy equivalence. In particular this is a statement about maps into the compactified tail. No interchange of homotopy groups with an inverse limit is assumed.

Fix $k\ge1$. For $m>k$, every based $k$-sphere in $T_m$ at infinity can be pushed into $T_{m+1}$ within $T_m$, fixing the basepoint. To see this, build $T_m$ from $T_{m+1}$ by adding first the basepoint interval down to the bottom vertex. Attach the positive cells of $P_m$, then the open prisms over the positive cells of $P_{m+1}$ in increasing source dimension. The bottoms of the prisms use $f_m$. These are finite attachments in dimensions greater than $k+1$. One uses here the small CW structures on the products, independently of triangulations. Even if the attachment order is not by total dimension, each step separately preserves $\pi_k$ by relative cellular approximation for a cell attachment. The initial interval retracts onto its upper endpoint. This proves the assertion.

Iterate the pushing homotopies in successive time intervals tending to time one. Extension by the constant map at time one is continuous because the tails shrink. Thus $T_m$ is $k$-connected for $m>k$, applying the argument also to all lower dimensions.

For fixed $i$ and any $k\ge2$ take $m>\max(i,k+1)$. The finite beginning from height $i$ to height $m$ retracts to $P_i$. It meets $T_m$ in $P_m$. Use open collars from the cylinders to apply van Kampen and Mayer–Vietoris, splitting if desired in the product region just below $P_m$. Both $P_m$ and $T_m$ are $(k+1)$-connected and $P_i$ is simply connected. Thus $T_i$ is simply connected and the finite beginning maps isomorphically on integral homology through degree $k+1$. The relative Hurewicz theorem applied successively gives an isomorphism on homotopy through degree $k$. Equivalently one can first use CW approximations of the map, which preserve singular homology and homotopy groups. This proves (3).

Under (3) the inclusion $T_{i+1}\to T_i$ acts on homotopy by $f_i$, transporting basepoints along the basepoint ray. This follows from the mapping cylinder homotopy. Hence by (2) **one step of enlargement kills every sphere dimension simultaneously**. Also $X=T_0$ is weakly contractible since $P_0$ is a point.

Take any shrinking sequence of based sphere maps at infinity, of arbitrary positive dimensions. Apart from finitely many terms the images lie in $T_{i_j+1}$ with $i_j\to\infty$, by the neighbourhood property. Null homotope them within $T_{i_j}$ and the finitely many remaining maps in $X$. These based null homotopies shrink. This proves every claimed Hawaiian vanishing, including for $\mathcal H_\infty$.

## 5. Detection and homotopy dimension

Write $A_m$ for the finite telescope from height zero to $m$. It is contractible and
$$
 Q_m=X/T_m=A_m/P_m .
$$
These finite polyhedra form an inverse sequence by further collapse. Its limit is $X$, since the quotient maps separate points and each consistent sequence has a preimage by compactness. The exact sequence for the finite pair identifies
$$
 \widetilde K^{s+1}(Q_m)\cong \widetilde K^s(P_m).
$$
The collapse $Q_{m+1}\to Q_m$ comes from retracting the last cylinder in $A_{m+1}$ to its bottom, mapping $P_{m+1}$ by $f_m$. Naturality thus identifies the pullbacks with $f_m^*$. Continuity of complex $K$-theory on inverse limits of compact spaces gives
$$
 \widetilde K^{s+1}(X)\cong\varinjlim_m\widetilde K^s(P_m).
$$
By injectivity and the prime calculation following (2), the orders of prime-order elements give exactly $S$.

Each $Q_m$ has the homotopy type of the suspension of $P_m$ by the cofiber description and contractibility of $A_m$. In particular its connectivity tends to infinity. For a compact Hausdorff space $B$ of covering dimension at most $d$, every map to $Q_m$ is null homotopic once its connectivity reaches $d$. Indeed embed the finite polyhedron in Euclidean space with a neighbourhood retraction. Take a finite open cover of $B$ with images of sufficiently small diameter and refine to order at most $d+1$. A partition of unity gives a map to the nerve. Interpolate linearly using one image point per member, then apply the neighbourhood retraction. Small diameters ensure the interpolation on each simplex and the straight homotopy from the original map before retraction stay in that neighbourhood. The resulting map factors through a complex of dimension at most $d$, which proves the assertion by connectivity.

Consequently precomposition along any $B\to X$ kills every reduced $K$-class of $X$. Represent the class on a stage as late as needed and use the preceding null homotopy. A homotopy domination by any finite-dimensional Hausdorff space would factor the identity up to homotopy through the compact image $B$ of $X$ in that space. This closed subspace still has finite covering dimension, by extending a finite open cover and adding its open complement. The factorization is impossible when $S\ne\varnothing$. For $S=\varnothing$ the original telescope is just a ray. This completes Theorem B.
