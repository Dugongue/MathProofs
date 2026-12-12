# When Sobolev extension becomes undecidable

## A sharp tail criterion and the first dimension for a sphere target

Fix a compact smooth Riemannian manifold $M$ with boundary and a compact connected smooth Riemannian target $Y$ without boundary. Embed the target isometrically in Euclidean space. For a Lipschitz map $f: \partial M\to Y$ consider the Dirichlet cost
$$
E_p(f)=\inf_{\operatorname{Tr}u=f}\int_M |Du|^p,\qquad u\in W^{1,p}(M,Y).
$$
The empty infimum is infinite. We describe a sharp obstruction for general $M,Y$, then use a fixed five-manifold and $Y=S^2$ to make detection of the obstruction as difficult as the halting problem.

**Theorem A.** For each computably enumerable set $A$ there is a fixed compact connected oriented smooth five-manifold with two boundary components $S^2\times S^2$ and smooth data $f_e$ given on them by projection to the first sphere followed respectively by the identity and a degree $e$ self-map. Here $e\ge0$ and the degree maps may have Lipschitz constants $O(1+e)$.

* For $e\in A$ there is a smooth extension.
* For $e\notin A$ there is an extension with $Du\in L^{4,\infty}$, but none with $Du\in L^{4,q}$ for any finite $q\ge1$. Moreover
$$
0<c\le\liminf_{p\uparrow4}(4-p)E_p(f_e)
\le\limsup_{p\uparrow4}(4-p)E_p(f_e)<\infty ,
$$
where the positive lower bound is independent of $e$.
* For any fixed finite increasing convex $\Phi$ on $[0,\infty)$ with $\Phi(0)=0$, a $W^{1,1}$ extension of finite $\int\Phi(|Du|)$ exists exactly when
$$
e\in A\quad\text{or}\quad \int_1^\infty \Phi(t)t^{-5}\,dt<\infty .
$$

Thus even within data admitting extensions for every $p<4$, deciding whether the costs stay bounded as $p$ tends to four can be computably enumerable complete. For example growth comparable at infinity to $t^4/\log^\alpha(2+t)$ gives universal solvability in this family for $\alpha>1$ and exactly the test $e\in A$ for $\alpha\le1$.

**Theorem B.** In dimensions at most four the existence of a $W^{1,4}$ extension to $S^2$ of finite simplicial boundary data on a compact triangulated smooth manifold is decidable. In dimension five this problem is computably enumerable complete, already on a fixed oriented manifold. The boundary data in Theorem A can equivalently be represented by finite simplicial maps in the same homotopy classes.

### Context

The role of skeleta in the trace problem goes back to White. See [Mazowiecka and Van Schaftingen](https://arxiv.org/abs/2101.10934) and [Van Schaftingen](https://arxiv.org/abs/2403.18738) for the broader trace problem. We work with Lipschitz data and isolate a distributional inequality at every sufficiently high gradient level. The related [Dirichlet energy limit theorem of Canevari, Le, Oliver-Bonafoux and Orlandi](https://arxiv.org/abs/2505.21257) assumes a $(k-2)$-connected target. Here the critical example has $k=4$ and $\pi_2(Y)\ne0$. We prove estimates up to constants and do not identify a limiting energy functional. The topological starting point is the quadratic extension construction of [Čadek et al.](https://archive.math.muni.cz/project/amega/files/data/publications/Cadek/VY_02_02.pdf), as developed in the Manin–Ganz project. We give a direct realization suitable for a full Dirichlet boundary.

## 1. A bound at every gradient scale

Fix a smooth triangulation of the $m$-manifold $M$ with boundary a subcomplex. For $2\le k\le m$, suppose $f$ on the boundary $(k-1)$-skeleton does not extend continuously to the $k$-skeleton of $M$. Equivalently one can require $f$ on the entire boundary in the union of that boundary and the $k$-skeleton. Indeed one may discard all boundary $k$-simplices while constructing the extension, then use the prescribed ones.

**Lemma.** There are constants $c,C>0$ depending only on the fixed geometry and triangulation such that for every $W^{1,1}$ extension $u$ and every $t\ge C(1+\operatorname{Lip} f)$,
$$
\int_M (|Du|-t)_+ \ \ge\ c t^{1-k}.                                      \tag{1}
$$

**Proof.** Add a fixed exterior collar, extending $u$ constantly in the normal direction by $f$. Matching traces give a $W^{1,1}$ map. Work inside a slightly larger smooth manifold with metric of bounded geometry. For small $r$ average the extended map over radius $r$ balls, writing $u_r$ for the continuous Euclidean-valued result. Call a center bad if $u_r$ has distance at least $\delta$ from $Y$, where $2\delta$ is within its tubular radius. At any bad center the average deviation from the mean is at least $\delta$. The $L^1$ Poincaré inequality gives
$$
\int_{B_r}|Du|\ge c_0 r^{m-1}.
$$
Consequently for a fixed sufficiently small $a>0$ the same integral with integrand $(|Du|-a/r)_+$ is at least $c_0 r^{m-1}/2$.

Here is the geometric estimate on the number of bad balls. Push $M$ slightly outwards into the added collar by a fixed smooth embedding, taking the boundary to a parallel copy strictly inside that collar. Move this embedding by small random smooth diffeomorphisms. They can be chosen with one uniform Lipschitz bound and with the image of each fixed point having density bounded by one common constant. Indeed choose finitely many smooth vector fields spanning all tangent spaces near the compact image. Compose their flows for independent uniform times in a sufficiently small cube about zero. At each starting point some $m$ fields give a Jacobian bounded below in local coordinates, uniformly by a finite cover. After shrinking the cube the corresponding partial maps remain uniformly bi-Lipschitz onto their images by closeness of their derivatives to the initial matrices. Condition on the other times and change variables. Boundary images stay a fixed distance inside the exterior collar and project to boundary points homotopic to the original inclusion by the flow paths.

For every such movement, the moved $k$-skeleton must contain a bad point. Otherwise nearest-point projection of $u_r$ gives a continuous map on it whose restriction on the moved boundary skeleton is homotopic to $f$ after pulling back. In fact the averaging balls there see only the collar data, with oscillation at most $C_1 r\operatorname{Lip} f$. For $r\le c_1/(1+\operatorname{Lip} f)$ this allows interpolation and projection, followed by the boundary homotopy just described. Homotopy extension would give a forbidden extension.

Take a maximal disjoint collection of bad radius $r$ balls with centers in the compact region traversed by the skeleton, of cardinality $N$. Their doubled balls cover the bad centers. The original skeleton has an $r$-net of size at most $C_2 r^{-k}$. If the moved skeleton hits any doubled ball, a moved net point lies within $C_3r$ of its center. The probability for each such pair is at most $C_4r^m$. The union bound gives
$$
1\le C_5 N r^{m-k}.
$$
Summing the disjoint integral bounds now gives $c_2 r^{k-1}$. For $r$ in the indicated range, further reduced by a fixed factor, $a/r$ exceeds the collar gradient, so the whole excess comes from $M$. Set $t=a/r$. $\square$

One further consequence will be used below. For any extension, if (1) fails at one sufficiently large $t$ with the constants from the proof, projection on a good moved skeleton gives a map of Lipschitz constant at most $C't$. This follows from the $O(r^{-1})$ Lipschitz constant of ball averages of bounded functions, by the volume of the symmetric difference of nearby balls. The boundary data of this map agree up to homotopy on the boundary skeleton.

## 2. The matching upper bound and the integral test

Let $k$ be the first obstructed skeleton. If there is none, relative approximation gives a Lipschitz extension. Otherwise there is a Lipschitz extension to the union of the boundary and the $(k-1)$-skeleton. To see the Lipschitz assertion in either case, approximate a continuous extension uniformly by piecewise affine Euclidean maps, correcting the boundary error in each coordinate by a Lipschitz extension clamped to the size of the error. Project back to $Y$. A compact finite polyhedron in its usual linear realization has equivalent intrinsic and ambient distances on each connected component.

Extend successively on nonboundary simplices of dimensions $d=k,\ldots,m$ by radial projection from the barycenter. The resulting map is in $W^{1,1}$ and
$$
|\{|Du|>t\}|\le C_f t^{-k}.                                               \tag{2}
$$
Indeed a face gradient $g$ contributes at most $C g/s$ at radial parameter $0<s<1$ and the volume factor is proportional to $s^{d-1}ds$. At $d=k$ the face gradients are bounded. At $d>k$ the weak bound already proved on the faces propagates by integrability of $s^{d-1-k}$. For the weak derivative, work first away from the centers in conical coordinates. Traces agree across the radial interfaces because each face retains the data on its own boundary. The boundary term from deleting a small neighborhood of a center tends to zero by boundedness of the map and $d\ge2$. This proves the assertions by induction.

The convex function $\Phi$ in Theorem A has representation
$$
\Phi(s)=b s+\int_{(0,\infty)}(s-t)_+\,d\mu(t)
$$
with $b=\Phi'_+(0)$ and $\mu$ its second derivative measure. Integrating against $s^{-k-1}ds$ on $[1,\infty)$ shows that the test at infinity is precisely finiteness of $\int_1^\infty t^{1-k}d\mu(t)$, since the integral of a hinge for $t\ge1$ is $t^{1-k}/(k(k-1))$. By (1) this is necessary. By (2) and integration in $t$ it is sufficient. For $1<p<k$, (1) gives the explicit lower bound
$$
E_p(f)\ge cp(p-1)\frac{[C(1+\operatorname{Lip} f)]^{p-k}}{k-p}.
$$
The upper bound is $O_f(1/(k-p))$ near $k$ by (2). For finite Lorentz index $q$, membership in $L^{k,q}$ would imply $|\{|Du|>t\}|=o(t^{-k})$, by absolute continuity of the Lorentz norm on the tail or by integration over $[t/2,t]$. Integrating that estimate contradicts (1).

Thus for any Lipschitz data and any compact connected target as above, the first obstructed dimension determines the entire convex integrability test. In particular for integer $2\le j\le m$ existence in $W^{1,j}$ is equivalent to continuous extension on the $j$-skeleton with the indicated boundary restriction. This also proves independence from the chosen triangulation.

## 3. A five-manifold made of quadratic equations

By the Davis–Putnam–Robinson–Matiyasevich theorem choose a polynomial over the integers whose solvability in integer variables at input $e$ represents $A$, using four squares to enforce nonnegativity. Introduce an integer for each gate in a sum and product expression, homogenizing each gate to degree two with a distinguished variable $x_0=1$. For example $x_i x_j=x_l x_0$ expresses multiplication. Write $x_1=e$. We obtain finitely many homogeneous rows
$$
\sum_{h=1}^{r_j}\epsilon_{jh}x_{a(j,h)}x_{b(j,h)}=0,\qquad \epsilon_{jh}=\pm1.       \tag{3}
$$
Repeat terms for coefficients. Harmless cancelling terms involving each variable and $x_0$ ensure the incidence graph is connected and both marked variables occur.

**A row.** For a row with $r$ terms take
$$
X=\mathop{\#}_{h=1}^r(S^2\times S^2),\qquad N=X\times S^1 .
$$
Use the $2r$ coordinate spheres of the summands, placed at distinct times on $S^1$. They are disjoint with trivial normal bundles. Remove the interiors of their disjoint product tubes $S^2\times D^3$, giving a block $R$ with $2r$ boundary components $S^2\times S^2$. In these coordinates the first sphere is the original coordinate, the second a meridian.

Restriction $H^2(N;\mathbb Z)\to H^2(R;\mathbb Z)$ is an isomorphism and $H^4(N;\mathbb Z)\to H^4(R;\mathbb Z)$ is injective. Indeed excision and Thom isomorphism give relative groups in degrees 2, 3, 4 equal to $0,\mathbb Z^{2r},0$. The middle group maps isomorphically to $H^3(N)$ by Poincaré duality since the removed spheres form a basis of $H_2(N)$. Consequently every two-class on $R$ has only a first-sphere coefficient at each boundary component. With these coefficients $a_h,b_h$ in pairs, its square vanishes exactly when
$$
\sum_h a_h b_h=0.
$$
This follows from the hyperbolic intersection forms on $X$.

Conversely any coefficients satisfying this equality are induced by a map $X\to S^2$. For a direct proof use the CW presentation of the connected sum with a wedge of $2r$ two-spheres and one four-cell attached by the sum of the pairwise Whitehead products. This presentation follows by removing a ball from each product's top cell and pinching the connecting necks. The sphere degrees send the attaching map to $(\sum a_h b_h)[\iota_2,\iota_2]$, which vanishes. Pull back to $N$. Each boundary restriction is homotopic to the map on its coordinate sphere composed with projection, by contraction inside its original tube.

**Identifying variables.** For each variable with $d$ occurrences take one copy of
$$
S^2\times\left(S^3\setminus\bigcup_{\ell=1}^{d+\eta}\operatorname{int}B_\ell^3\right),
$$
with disjoint balls and $\eta=1$ for a marked variable, zero otherwise. Glue its first $d$ boundaries to the row occurrences by product diffeomorphisms. Give the first sphere sign $+1$ on the first input of each pair and sign $\epsilon_{jh}$ on the second. The sign on the meridian can be chosen to reverse boundary orientation. The unused boundaries are precisely the two marked ones. The result is connected, smooth after using collars, and oriented.

The first-sphere coefficient of any two-class is the same at every end of a variable piece. Thus a square-zero integral two-class restricting to the prescribed boundary classes yields a solution of (3). Conversely a solution gives row maps as above, and on each variable piece a degree $x_i$ map on the first sphere. Glue by homotopies on collars using classification by degree on $S^2$. This realizes the prescribed boundary maps exactly. Relative smoothing is available by first making the map constant in the normal direction in boundary collars.

For clarity, even without a solution one may choose arbitrary values for the unmarked variables. Their signed coefficients define integral two-classes on the row pieces and variable pieces agreeing on all interfaces. Mayer–Vietoris gives a global class. Its map to $\mathbb CP^\infty$ can be arranged on the boundary to be the composite of $f_e$ with the standard inclusion $S^2=\mathbb CP^1\hookrightarrow\mathbb CP^\infty$, by classification of line bundles and homotopy extension. On the three-skeleton it can be deformed into $S^2$ relative to the prescribed part, since the relative cells start in dimension four. Hence every input passes the three-skeleton test.

Conversely any extension on the four-skeleton induces an integral two-class there with square zero. It comes from a unique two-class on the manifold, whose square vanishes by injection on fourth cohomology. Its boundary values are the prescribed ones by restriction to the boundary three-skeleton. Thus every failure of (3) first appears in dimension four. Sections 1 and 2 prove Theorem A. For smooth degree maps one may use $z\mapsto z^e$ on the Riemann sphere for $e>0$, with spherical derivative at most $e$ by the hyperbolic cosine formula, and a constant at zero.

## 4. Why dimension four is still decidable

For $m\le4$ existence in $W^{1,4}$ agrees with continuous extendability by §§1–2. Work componentwise and ignore closed components. In dimensions at most three just test extension of the integral two-class by integer linear algebra as in §3.

For a connected four-manifold put $B=\partial M$. First test extension of the two-class. If this succeeds, choose an extension $F_0$ to $\mathbb CP^\infty$ relative to the prescribed boundary map and inclusion. The relative homotopy classes of such extensions form a torsor under $H^2(M,B;\mathbb Z)$. One can see this with line bundles with a specified boundary identification, twisting by a line bundle trivialized on $B$. Retaining the identification is important when $H^1(B)$ is nontrivial.

Write $L_0$ for the resulting line bundle, using the quotient convention. Extension into $\mathbb CP^1$ is equivalent to the existence, for some twist $L$, of a pair of sections of $L$ without common zero and agreeing with the two standard quotient sections on $B$. Indeed the pair defines the quotient line and conversely every map supplies its quotient. The only obstruction is the relative Euler class of $L\oplus L$ in $H^4(M,B;\mathbb Z)$, since the unit fibre is $S^3$. This group is $\mathbb Z$ for an orientable connected component and $\mathbb Z/2$ otherwise by duality. In the latter case evaluate modulo two throughout.

For the twist $a\in H^2(M,B;\mathbb Z)$ the obstruction number is
$$
o(0)+\langle 2c_1(L_0)\smile a+a\smile a,[M,B]\rangle .                 \tag{4}
$$
Indeed double the manifold with the opposite orientation on the second half where applicable. Glue the twisted bundle to the reference bundle using the boundary identification. Its first Chern class is the class of the doubled reference plus the extension of $a$ by zero. The square of that Chern class evaluates to the difference of the two relative obstruction numbers, by counting zeros on the two halves with the same nonvanishing boundary sections. For the doubled reference the difference is zero. Expansion gives (4), also modulo two in the unoriented case.

Here are explicit effectiveness details for $o(0)$. Enumerate a simplicial extension into $\mathbb CP^1$ on the three-skeleton together with the whole boundary, allowing subdivisions and a boundary homotopy certificate. Such an extension exists by the two-class test. Use this choice to define the reference by filling the four-simplices in $\mathbb CP^\infty$. Its absolute two-class is read on the three-skeleton. On each four-simplex the Euler obstruction is the degree of the boundary pair in a trivialization, equivalently the Hopf invariant of its projectivization up to one fixed convention. Indeed the Hopf projection induces an isomorphism on $\pi_3$ and any two trivializations on a three-sphere are homotopic. One can determine this integer by searching in parallel for simplicial homotopies to integral multiples of a fixed signed Hopf map, choosing the sign from the quotient convention. Equivalently choose the generator by projecting the identity of the unit sphere in $\mathbb C^2$ through the quotient-pair map. The oriented sum, or sum modulo two, gives the reference obstruction. Boundary homotopies are absorbed on a collar.

Formula (4) is one quadratic equation in integer coordinates on a generating set of the relative group. In the mod-two case a finite search suffices. In the integral case apply [Grunewald and Segal, *How to solve a quadratic equation in integers*](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/how-to-solve-a-quadratic-equation-in-integers/8A32C96D9C99FD9389B240556129893C). This proves decidability through dimension four. In dimension five, enumerate simplicial maps and boundary homotopies on the four-skeleton. This proves the upper bound, and §3 supplies hardness. Triangulations and product parametrizations can be fixed once for the reduction. Degree $e$ is represented effectively, for instance by suspending the degree $e$ polygonal circle map. This proves Theorem B.

## 5. No computable bound on finite critical energies

Take $A$ undecidable in §3. There is no total computable function of $e$ bounding $E_4(f_e)$ on its finite values. The same holds for any fixed $p>4$ by Hölder's inequality.

Suppose $B(e)$ were such a bound. On a yes instance take an extension with fourth energy at most $B(e)+1$. By Tonelli,
$$
12\int_0^\infty t^2\int_M(|Du|-t)_+\,dt =\int_M |Du|^4
$$
where the inner integral uses volume measure. Thus (1) with $k=4$ must fail at some level between $T=C'(1+e)$ and $T\exp(C''(1+B(e)))$ for fixed sufficiently large constants. The quantitative observation after (1) gives a map on the four-skeleton of Lipschitz constant at most a fixed multiple of this upper endpoint, in the prescribed boundary homotopy class on the three-skeleton.

The first-sphere readings in §3 can be taken on a finite fixed collection of two-cycles in that skeleton. Indeed triangulate compatibly with the interfaces and choose the coordinate spheres there. The degree bound on each is a fixed constant times the square of the Lipschitz bound by the area formula. Consequently every yes instance has a solution of (3) in an integer box with computable side length. The finitely many geometric constants can be replaced by fixed integer upper bounds, which suffice even without an algorithm to find them from an arbitrary manifold. Finite search would decide $A$, a contradiction.

For $1<p<\infty$ each nonempty class with finite energy has a minimizer by weak compactness, compactness into $L^p$, continuity of the trace and lower semicontinuity. Thus the bound fails already for the energies of minimizing maps. No regularity of these minimizers beyond Sobolev membership has been used.

## 6. The Manin–Ganz threshold for Sobolev traces

This extension of the analysis uses two results from an earlier manuscript. The five-dimensional theorem above is independent of them.

Let $Y$ be a fixed simply connected compact smooth manifold without boundary. Let $D$ be the first degree of a relation in its rational cohomology algebra on homogeneous lifts of its positive indecomposables, relative to the free graded-commutative algebra. Set $D=\infty$ if there is no relation. Consider triangulated smooth compact sources with full boundary data given by finite simplicial maps into a triangulation of $Y$. For each fixed $1\le p<\infty$ the following conclusions hold.

* For $p<D$ the $W^{1,p}$ trace extension problem is decidable.
* For $D<\infty$ and $p\ge D$ it is computably enumerable complete. One fixed connected source of dimension $2D+1$ suffices for all these $p$. Each negative instance in the reduction first fails at $D$, hence has precisely the tail and convex integrability criteria of §§1–2 at that exponent. Positive instances have Lipschitz extensions.

**Inputs and proof.** Use the preceding [paper on the cyclic cutoff, §§1–2 and 5–6](https://github.com/Dugongue/MathProofs/blob/9685fd7e5f4bf3146dc3b2672ed7d83790c6e4e8/ManinGanzRestrictionAndArithmetic/Cutoff.md). Below $D$, finite-complex extension is decidable. In the cited model enumerate the finite labels and solve integer linear systems with residue constraints. By §§1–2 here the analytical problem is precisely extension on the $j$-skeleton, with $j=\min(\lfloor p\rfloor,\dim M)$, imposing the data on its boundary part. This proves the first assertion and gives a semidecision by simplicial approximation in all cases. For $j\le1$ connectedness suffices.

For the lower bound, use §§5–6 of the cited paper with a single finite Diophantine system. This gives a finite $D$-complex $K$ with marked spheres of dimensions at most $D-2$ and markings varying by a single integer multiple, for which extension realizes any given computably enumerable set. All markings extend over its $(D-1)$-skeleton in the arithmetic cell structure. The degree scalings allow arbitrary assigned sphere classes to extend over the individual fat wedges. Only the top cells test the arithmetic rows. Separate the marked spheres by intervals attached to a common vertex, transporting the attaching maps along the intervals. Free and based sphere classes agree here by simple connectivity.

Use a finite polyhedral model of $K$ under the marked spheres, by simplicial approximation and mapping cylinders. Keep the original cell structure for the skeleton assertion. Embed the polyhedron in $\mathbb R^{2D+1}$ by general position. Take a compact connected smooth domain containing it in its interior inside a retracting open neighborhood, by a regular level of a smooth cutoff function. Double the domain and fold back. This supplies a closed smooth manifold $N$ and maps in both directions between $K$ and $N$ preserving the marked spheres. More explicitly, smooth the images of the individual spheres to disjoint smooth embeddings in the interior by general position. Extend their homotopies to the map out of $K$ and correct the reverse map on those embeddings by homotopy extension. Both maps can now be taken to identify the marked spheres exactly.

Delete open tubes around these embedded spheres to give $M$. The normal bundles are stably trivial since the spheres lie in a Euclidean open set and have stably trivial tangent bundles. Their ranks exceed the sphere dimensions, so they are trivial. Give each tube boundary the prescribed sphere map pulled back by projection. A full extension over $K$ gives one over $N$, made constant on normal disks by radial collapse near the cores, hence one over $M$.

Every marking extends on the $(D-1)$-skeleton of $M$ with the boundary fixed. Indeed compose the map back to $K$ with radial collapse on $N$ so that tube boundaries map by projection to the marked spheres. By relative cellular approximation send the $(D-1)$-skeleton into the original $(D-1)$-skeleton of $K$, keeping the whole boundary already mapping into that lower skeleton. Compose with the lower-skeleton extension. Conversely a map on the $D$-skeleton of $M$ with the boundary fixed can be supplemented on the tubes by the prescribed projections. Take a compatible triangulation of $N$ including the marked cores. The resulting map is defined on its $D$-skeleton and on the cores. By cellular approximation the map from $K$ into $N$ can be taken into that skeleton relative to the marked spheres. Composition gives a full solution on $K$. The boundary projection maps can be represented by fixed product triangulations with subdivisions and simplicial approximation of the varying sphere maps. This proves the transfer and the asserted first failure on negative instances.
