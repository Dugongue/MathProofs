# Exact wires between equal-first-input gates

Use the capped designated-link anchor and its pinned multiplication tori from the previous construction. Write the marked basis of torus \(i\) as \((\gamma_i,\eta_i)\), and write its three readings as \(x_i,y_i,z_i\). The common odd scale is \(\lambda\), with \(x_i y_i=\lambda z_i\). The standard anchor has \(\lambda=1\).

## A relative realization theorem

Partition a finite ordered list of gates into consecutive blocks. Attach the existing chain of first-input annuli in each block. In a block choose a finite list of extra wires. Each extra wire between gates \(i<j\) identifies its two boundary circles with the oriented primitive slope \((a,b)\) on torus \(i\) and \((a',b)\) on torus \(j\), respectively. The slope means the straight simple circle through the origin in the torus with the marked basis. Different wires may use different slopes; coincidences or transverse intersections of their attaching loops are part of the specified complex. Assume the intervals \([i,j]\) of all extra wires in a block and of the first-input chain are *laminar*: two with overlapping interiors are nested, allowing equality and sharing an endpoint.

For every PL embedding, each wire forces
\[
    \lambda a+b y_i=\lambda a'+b y_j.
\]
Conversely, every simultaneous assignment of all \(x_i,y_i\) satisfying the block equalities and these equations at \(\lambda=1\) occurs in a PL embedding of this finite complex, with \(z_i=x_i y_i\). Slopes \((0,1)\) give second-input and output copying across gates with common first input. Slopes \((k,1)\) and \((\ell,1)\) impose the exactly prescribed shift \(y_j-y_i=k-\ell\) at the unit scale. In particular, the theorem allows both marked curves to support wires at their common point, without introducing any undesignated surface intersections.

**Extraction.** The extra annulus lies in the complement of both spheres, so the windings on the two oriented boundary circles agree. Evaluate the second winding, using \(\alpha_B(\gamma_i)=\lambda\) and \(\alpha_B(\eta_i)=y_i\). Within a block the first winding equation follows from this equation and the pinned multiplication equation: the two readings on the first sphere are \(a x_i+b z_i\) and \(a' x_i+b z_j\). The first-input annuli enforce the block equality as before.

**Construction.** In the usual local coordinate chart at the designated transverse point, use \(\mathbb{C}^2\) coordinates \(z_1,z_2\), with the two spheres at \(z_1=0,z_2=0\) and the cap the positive real quadrant. In a block let \(x\) be the common first input. Give the gate pins distinct increasing \(z_2\)-radii \(r_i\). Write \(s=\arg(z_2)/(2\pi)\). For a small fixed \(\epsilon>0\), the three variables
\[
(s,n_1,n_2)\longmapsto \big( (\epsilon+n_1)e^{2\pi i(xs+\delta+n_2)},\ r_i e^{2\pi i s}\big)
\]
are a chart around the pinned core in the slice \(|z_2|=r_i\). Use \(\delta\) at positive distance from the integers and \(|n_2|\) sufficiently small. It follows that even over \(s=0\), where \(z_2\) is positive real, the chart misses the cap. The chart extends as a product in \(r=|z_2|\) across the band of this block.

In the small \((n_1,n_2)\)-plane choose a polygonal disc \(D\) with \(0\in\partial D\) and with every other point of \(D\) in \(n_1>0\). Let \(P:\mathbb{R}/\mathbb{Z}\to\partial D\) be a piecewise-linear parametrization with \(P(0)=0\). The prototype unmarked torus is \(T_0=S^1\times\partial D\). At level \(r_i\), put the marked torus at
\[
(u,v)\longmapsto (u+y_i v, P(v),r_i).
\]
Its marked curves have the required windings. The pin strip at level \(r_i\) is \(n_2=0\), \(n_1\le 0\), from the sphere to the outside boundary torus, so only meets the prototype at \(S^1\times\{0\}\). A prototype collar \(T_0\times[0,d]\) enters \(S^1\times D\) and consequently lies strictly in \(n_1>0\) at every positive collar depth.

At unit scale the slope curves on the two ends of an extra wire become exactly the same oriented straight prototype slope \((a+b y_i,b)=(a'+b y_j,b)\). The chain annuli for first inputs use the slope \((1,0)\), so the same construction applies to them. For wire \(e\) in interval \([r_i,r_j]\), use this common prototype circle, at depth
\[
  d_e(r)=\kappa_e\min(r-r_i,r_j-r),\qquad r_i\le r\le r_j.
\]
Choose every \(\kappa_e>0\) so small that the depth lies in the prototype collar. If an interval contains another interval, its two distances from the endpoints are at least the corresponding inner distances. Choose \(\kappa_e\) strictly larger on containing intervals, and also order equal intervals with distinct coefficients. All wire interiors with overlapping radial slices thus lie at distinct depths. Interiors miss every torus, which has depth zero, and every pin strip, which never has strictly positive \(n_1\). Coincidences at zero depth are exactly the prescribed attached intersections on the marked gate surfaces. Separate blocks use disjoint \(r\)-bands.

This construction is PL. One can use the PL model of the coordinate chart from the pinned construction, or use a polygonal angular chart constructed by triangulating the compact annular products and transporting the collar in those product coordinates. For the latter method, fix a polygonal meridian in the \(z_2\)-plane, use its radial PL product chart across the band, and in the \(z_1\)-plane choose an angular PL product chart across a small radial annulus. The same charts with a cone in the \(z_1\)-plane realize each pin down to the prescribed common polygonal meridian on the sphere. Circle arithmetic is PL after seams are subdivided; the product and collar maps are PL after common subdivisions. Geometric refinements identify the same abstract attaching loops for every integer assignment.

## A separate exact constant test for the second input

One can force any one normalized second input \(y_i/\lambda\) to equal a specified integer \(k\). Attach a disk to the primitive slope \((-k,1)\) on that torus and make it disjoint from the anchor off its attachment. Its second winding vanishes, so every embedding satisfies \(y_i=k\lambda\). Every integer first input has a witness at \(\lambda=1\): for \(y_i=k\), the marked slope maps to the prototype meridian \(\{s=0\}\times\partial D\) above, so use \(\{s=0\}\times D\) as the attached disk at that gate level. Its interior is on the strictly positive side and misses the pin. A collection of such disk tests on separately placed gates can be realized simultaneously in distinct bands. This test is stated independently of any wires passing those gate levels.

## A transport annulus for a relative graph boundary

Let \(Q\) be a PL surface, \(\ell:S^1\to Q\) a locally embedded PL loop with finitely many double points, and \(R\) a radial plate. Around a simple path in \(R\), use a PL product strip with longitudinal coordinate \(t\). Put a small convex polygon \((p(s),q(s))\) in this strip, parametrized once around. Reparametrize \(\ell\) so that no two distinct parameters at an angular double point have the same \(q\)-coordinate. This is possible by choosing the finitely many marked parameters in their original cyclic order and avoiding finitely many coordinate equalities. Then
\[
       (s,t)\longmapsto(\ell(s),t+p(s),q(s))
\]
is a PL embedded annulus in \(Q\) times the strip. If the images coincide, the \(Q\) and \(q\) coordinates force \(s=s'\); the longitudinal coordinate forces \(t=t'\). Several transports in disjoint radial strips are disjoint. This gives a controlled collar for a graph boundary whose angular word is not simple. It does not use a homotopy of knots in a three-dimensional boundary.

The torus wire theorem and the constant test are informal PL proofs. They do not supply a reduction for general embeddability. A gate port checked against unrelated first inputs, with projected relator disk transports allowed to overlap, is outside the constructions above.

## Arbitrarily many graph relator disks cleared by one orientable handle

Use a compact product region of the two-sphere complement, with angular torus coordinates `(theta_1,theta_2)` taken modulo 1 and radial plate coordinates `(u,v)`. Initially the cap in this region is the constant angular section (0,0). These are rescaled affine radial coordinates, so the displayed rectangle can fit in any small radial plate away from the spheres. Let c be the meridian of the cap section in the punctured angular torus and let a follow the first angular coordinate once, detouring around the puncture at its ends.

**Claim.** For any finite number of requested relator disks, a single orientable handle on the cap provides pairwise disjoint fillings of their angular boundary words, which are conjugates of [c,a] or its inverse. The disks are graphs over pairwise disjoint radial rectangles. The two footprints of the handle and the radial envelope are fixed independently of the number of disks. There is an identical statement for the other angular generator b.

Choose h>delta>0 small. Take radial rectangles [-h,1+h] x [v_j-e_j,v_j+e_j] pairwise disjoint in the v-direction, all strictly inside |v|<V. Let the jth disk be the graph of

    f_j(u,v) = (u mod 1, (1-2u)(v-v_j) mod 1).

Choose the widths so that the second coordinate has magnitude less than 1 over each rectangle. The old cap has exactly two transverse intersections with the jth disk, at (0,v_j) and (1,v_j), with opposite signs. The central segment v=v_j joins those two preimages along the first angular generator. The angular map of the punctured rectangle expresses its outer boundary as a product of a positively and a negatively oriented meridian, joined by that generator. Transporting to a common basepoint gives a conjugate of [c,a] or its inverse, according to boundary orientation. The detour for a is taken along the boundary of a small deleted disk about (0,0). Exchanging the angular variables gives the construction for b.

Remove the two end faces of the three-dimensional tube

    (t,d,v) -> (t mod 1, d sin(pi t) mod 1, t + d cos(pi t), v),
    0 <= t <= 1, |d| <= delta, |v| <= V

from the cap section and replace them by its lateral cylinder. The angular first coordinate separates interior values of t, and the two points t=0 and t=1 that agree in that coordinate have disjoint radial ranges. For fixed t the sine and cosine jointly separate d. Thus this is an embedded tube. Its end faces are contained in the old cap, and its interior misses that cap. The radial d framing is reversed at the second foot. This yields an orientable handle, so the changed cap still spans its original boundary over the integers.

No graph disk can meet a lateral face |v|=V. At a possible meeting with d=+delta or d=-delta, equality of angular first coordinates and |d|<1 force u=t and d cos(pi t)=0. Thus t=u=1/2, where f_j has second angular coordinate zero and the tube wall has second angular coordinate +delta or -delta. Taking delta<1/4 makes them distinct. The former intersections lie in the removed feet. This proves disjointness from the changed cap. There is room for small disjoint radial graph collars around all disk boundaries. The smooth formulas can be rounded at the finitely many product corners and approximated by PL embeddings relative to the unchanged region, after choosing all disks and collars. The relevant embeddings are embeddings of compact smooth pieces with standard product collars and positive separation from all disjoint pieces. The cap replacement is performed along its PL feet disks, preserving the one-sided collars and orientable framing.

This local theorem produces disjoint relator fillings with a bounded number of cap handles. A surrounding planar graph wire cannot simply route its outer seam through the feet footprints. The theorem's collar claim is for the individual graph disks.

## Explicit fanout models

**Multiplication torus with three incidences.** In the angular annular neighborhood of its simple core write g_x(s,xi) for a parallel family of the core curves g_x(s), with signed height xi and the puncture outside the entire annular neighborhood. In the radial plate let the torus follow a fixed circle P through its pinned radial point b, with angular value g_x(s+y t,0) on its marked coordinates (s,t). Two annuli can leave the marked curve eta in opposite signs of xi, one for each incidence. On each annulus use a strictly monotone xi and a family of embedded radial circles, beginning at P, with angular core phase y s. The monotone height and radial circle together recover both parameters, even for y=0 or a multiple covered angular phase. The annuli meet each other and the torus precisely in the specified eta. The gamma incidence can leave at xi=0: near b expand its radial point to a tiny circle in an exterior cone of P missing the pin ray. Use angular phase s, so distinct s are separated even when radial projections overlap. After its initial expansion, its radial circle travels in the complement of P and the pin ray. The two eta pages have nonzero heights and do not interfere with this gamma page. Thus the three attached loops can end at graph circles over pairwise disjoint prescribed radial chambers, with their own angular words.

Each terminal chamber can be approached along a very narrow radial track, then use concentric enlargement inside the chamber to form the full radial port circle. This separates the terminal collar from the earlier track's angular height band where their projections overlap. A crossing of that narrow track by another attached radial sheet still requires a choice of angular map. The model supplies the explicit geometry and separation of the three port annuli.

**Variable fanout.** A marked cylinder provides an arbitrary finite number of mutually disjoint ports for the same integer n. Use one annulus with angular coordinates (n s,tau(t)), where tau is strictly increasing in an interval disjoint from zero, and a moving embedded radial circle r_t(s). The annulus is embedded because tau recovers t and the radial circle recovers s. Put each marked level at its prescribed distinct radial chamber, using a small translated radial circle between chambers and concentric enlargement and contraction inside each chamber before the next translation. The equality of all angular readings follows abstractly from the cylinder. Its interiors near the port circles occupy lower and higher angular height intervals on incoming and outgoing tracks respectively. The track projections can be routed along a simple radial path through the port chambers in their intended order, so each chamber meets only its two neighboring tracks.


## An exact decision procedure for shift-wired blocks

Allow one constant disk test on the first gate and one on the last gate in a block, with a single test when those gates coincide. Use only extra wires of slopes (k,1) and (l,1) between gates in the same block. Retain the laminar hypothesis on the wire intervals. The resulting family has a decidable PL embeddability problem.

Construct an integer-labelled directed graph on the gates. A wire with slopes (k,1) at i and (l,1) at j gives the equation Y_j-Y_i=k-l. A test with integer q at i gives Y_i=q. Decide consistency by starting one potential at zero in each connected component, propagating the integer edge labels, and checking every edge. The constant tests in a component must give the same required translation of its propagated potentials. A component without a test can retain its zero base potential. This uses a linear number of exact integer additions and comparisons in the number of gates and constraints.

For necessity, any embedding gives rational potentials Y_i=y_i/lambda because the common odd scale lambda is nonzero. Their differences along wires are exactly the indicated integers and the tests impose the indicated integer values. The consistency check accepts any rational solution. In a component without tests, subtracting one base value gives integer potentials, because all edge differences are integers. In a component with a test, start from that integer test value, again giving integer potentials.

For sufficiency, take these integer potentials as the unit-scale second inputs; the first input in each block can be any integer. The relative realization theorem embeds all tori, pins and wires. Add the constant test disks at their respective first and last radial levels, each on the meridian disk of its gate's prototype. No wire interior has either tested radial level. At a tested level the wires have only their prescribed attaching curves on the torus. A test disk's interior lies off that torus, and its boundary meets the wire boundaries in exactly their prescribed intersections on the torus. Test disks at distinct levels are disjoint. This proves the promised equivalence for the abstract finite complex.

