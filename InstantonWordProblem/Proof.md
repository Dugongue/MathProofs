# Undecidable homotopy in a fixed compact component of instantons

*Written research argument, pending independent review. The geometric input is the component construction in [1–2].*

## 1. Two decision problems

**Theorem.** There exist a fixed smooth simply connected complex complete intersection surface $S$, a fixed Kähler metric, a fixed Hermitian bundle with determinant connection, and a fixed finite list of based loops in one compact connected component of its irreducible projectively anti-self-dual moduli space for which the following problem is undecidable.

> Given a finite string of those loops and their reversals, is the concatenation null-homotopic in the moduli space?

In fact **every computably enumerable Turing degree** occurs as the degree of this problem, with the fixed data allowed to depend on the degree. The loops can be specified by the images of real arcs under finitely many algebraic maps from projective lines to the corresponding moduli of stable bundles. The surface equations and bundle families giving the loops can use algebraic number coefficients. Only the string varies. In particular there is no issue of encoding an arbitrary real connection as input.

There is also a uniform undecidability theorem with **no loops given**. Supply equations over the algebraic numbers for a smooth complete intersection surface in projective space and a slope-stable vector bundle on it. Use the hyperplane polarization. Even under the promise that the stable bundle component through this bundle is compact, there is no algorithm deciding whether this component is simply connected. Equivalently one can ask the question on the gauge side with the induced Fubini–Study metric and the corresponding fixed determinant. The surfaces can all have ample canonical bundle and the expected complex dimension can be required to be below any prescribed negative constant.

The components can be singular, and rank is allowed to vary for the uniform problem. The statements concern the space of irreducible solutions modulo gauge. They do not concern homotopies in the space of all connections.

## 2. Encoding the group with projective lines

From a finite presentation of a group construct a connected finite simplicial complex $K$ of dimension at most two with that fundamental group. For example, use a subdivided graph of generators, add triangulated mapping cylinders of the edge words and cone off the outer circles, omitting empty relators. Subdivision gives an effective simplicial model. For each face $\sigma$ take the corresponding coordinate projective subspace in the projective space with one coordinate per vertex. Let $W$ be the reduced union of these subspaces. It is projective over the rationals.

The map
$$
W(\mathbb C)\longrightarrow |K|,\qquad
[z_i]\longmapsto (|z_i|^2/\sum_j|z_j|^2)_i
$$
has the continuous section $t\mapsto[\sqrt{t_i}]$. It induces an isomorphism on fundamental groups. Here are details for injectivity. The finite cover by maximal coordinate subspaces admits compatible triangulations, and all nonempty intersections are connected and simply connected, being projective spaces. A based loop at a coordinate vertex can be taken to be an edge path for such a triangulation. Split the path into parts lying in individual members of the cover. Slide the junctions between consecutive parts to coordinate vertices in the corresponding intersections, inserting paths there and their reversals. Within a member the path between two such vertices is homotopic relative to its ends to the section of the edge between them, or to a constant. Thus the section is surjective on fundamental groups, as required. Equivalently the edge arc can be parametrized by $[1-t:t]$, $0\le t\le1$, in its coordinate line.

By [1–2] there exists a family of stable bundles on $S\times W$ identifying $W$ with a whole component on $S$, with expected dimension as negative as desired. With a Kähler form in the hyperplane class the Kobayashi–Hitchin homeomorphism identifies this component topologically with the asserted gauge component. The determinant is fixed since $H^1(S,\mathcal O_S)=0$. A path through this family uses one underlying differentiable bundle up to isomorphism. The gauge classes are well defined using a fixed determinant identification, since scalar changes of such an identification can be absorbed by scalar bundle automorphisms.

Take the standard edge generators given by a spanning tree of $K$. The word problem in these generators has exactly the original degree, since any two finite generating lists of isomorphic groups admit fixed word substitutions in both directions. A null-homotopy in the whole moduli space has connected image and stays in the same component. Boone's theorem [3] now gives the first assertion, subject only to the coefficient assertion proved next.

## 3. Finding a component effectively

Existence over $\mathbb C$ alone would not justify a uniform reduction. We explain a terminating search, without needing any computable bound for the twists in [1]. Only a homeomorphism onto the component is needed here. All images, complements and closures used to test candidates are taken on geometric points with the Zariski topology.

Enumerate complete intersections $S$ of dimension two with algebraic coefficients, testing smoothness, connectedness and ampleness of the canonical bundle by the Jacobian criterion and the complete intersection formulas, requiring the sum of degrees to exceed ambient dimension plus one. Such surfaces are simply connected by Lefschetz. For fixed positive integers $a,l,r$ with $a>r\ge2$, and a chosen number of columns, consider matrices
$$
D:\mathcal O_S(-l)^{\,b}\longrightarrow\mathcal O_S^{\,a}
$$
of homogeneous forms of degree $l$. Let $Z$ consist of matrices of constant rank $a-r$ everywhere on $S$ for which the $a$ sections of the quotient bundle $E_D$ are a basis of $H^0(E_D)$. This is an open condition on the constant-rank locus. Indeed linear dependence is closed by projecting the incidence of a nonzero constant relation parametrized by projective space, and $h^0\le a$ is open by semicontinuity. On the reduced constant-rank locus the universal quotient is a bundle by the minors criterion.

Use families of these matrices on $S\times W$ allowing the target to be pulled back from a rank-$a$ bundle on $W$. Explicitly enumerate finite principal affine covers of $W$, transition matrices for the target satisfying the cocycle laws, and matrices on these charts with regular coefficients. Require their fibrewise images in the identified targets to agree on overlaps, checked at every point of $S$. Use one $l$ and one $b$, padding with zero columns. Require that every local matrix at every $w$ belong to $Z$. This gives a bundle family since the base is reduced. Such a description exists over $\mathbb C$ for the family in §2 after a sufficiently high common surface twist. Relative sections then give the target bundle, evaluation is onto, and the kernel twisted by $l$ is relatively generated for large $l$. After trivializing the section bundles on charts the generators are given by homogeneous polynomials since complete intersections are projectively normal. Twisting does not change stability, the moduli topology or the trace-free endomorphism bundle.

Two matrices in $Z$ give isomorphic bundles precisely when a constant matrix in $\operatorname{GL}_a$ identifies their images as subbundles at all points of $S$. This follows by functoriality of the complete evaluation and the basis condition. Thus we can require distinct parameters of $W$ to give nonisomorphic bundles. Form the constructible subset $T\subset Z$ of all matrices isomorphic in this sense to members of our family. Require
$$
T\cap\overline{Z\setminus T}=\varnothing .
$$
Require also slope stability of the family and the stated bound on $-\chi(\operatorname{End}_0)$, as detailed below.

These tests suffice. The morphism from $W$ to the stable moduli scheme has closed image by projectivity. To prove openness, take any flat family through an image point on a moduli atlas. Near that point the family consists of bundles. We impose in our search also that at every member of the proposed family the higher cohomology of $E_D$ vanishes, and the kernel of complete evaluation twisted by $l$ has vanishing higher cohomology and is generated by **at most $b$ sections**, taking $b$ at least its space-of-sections dimension. Such bounds hold after the choices just made. On the atlas, after shrinking and trivializing relative section bundles, complete evaluation and the twisted kernel give a morphism into $Z$ as above by base change, padding by zeros. This argument may use a reduced atlas for the topological test. The locus of interest pulls back to the open $T$. This proves openness by the quotient topology. Conversely a genuine open component as in §2 passes the test on $Z$, because stability is open and the universal family on the reduced matrix locus maps to moduli on that open. The bijection from compact $W(\mathbb C)$ to the indicated image is a homeomorphism by separatedness. Its connected image is the whole component.

## 4. The tests are finite

We give details of effectiveness, including how to test stability without a list of line bundles on the surface.

All the algebraic tests on points use quantifier elimination for algebraically closed fields. Constructible images and their closures can be computed by elimination, taking the closure of each locally closed piece by saturation. Cohomology dimensions of the displayed bundles, their duals, kernels and twists can be computed on a finite stratification. For clarity, take the graded module presentations from the polynomial matrices and the surface equations, using syzygies for kernels and duals. On an irreducible parameter stratum compute a homogeneous free resolution over the ambient polynomial ring at the generic point. The finitely many Gröbner basis computations, including leading terms, reductions and the syzygy computations proving exactness, specialize on a computable dense open by keeping the relevant leading coefficients and denominators nonzero. The same holds for finite presentations constructed in preceding steps. Recurse on its closed complement. To compute cohomology of a sheafified resolution one may use the finite complexes of the projective cohomology algorithm of Eisenbud, Fløystad and Schreyer [5], again stratifying on all finite linear algebra choices. Equivalently in the Čech double complex of a finite free resolution, contract the line bundle columns onto their finite cohomology by the usual monomial splitting: each Laurent monomial has its own finite complex of subsets of coordinates, with the denominators required to include the negative exponents. The acyclic pieces contract by adjoining or removing a fixed optional index. Eliminating these contractible summands gives a finite complex, since successive corrections alternate the contracting homotopy with a horizontal differential that strictly advances along the finite resolution. Starting on the finite cohomology bases this uses only finitely many monomials. Thus the tests involve finitely many rank conditions. This computes also the degrees via Hilbert polynomials and the Euler characteristic in §3.

For the slope test, embed $E_D$ into $\mathcal O_S(c)^N$ for some common $c,N$, by generating the twisted dual with sections. The choices can be included as additional data over affine charts on $W$, increasing $c$ until the construction works and checking injectivity on fibres everywhere. Write $h$ for the hyperplane class. Fix $1\le e<r$. A destabilizing saturated subsheaf $F$ of rank $e$ defines at the generic point a rational map to the Grassmannian of $e$-planes in $\mathbb C^N$, by untwisting the embedding. Its Plücker coordinates are sections of
$$
M=\mathcal O_S(ec)\otimes(\det F)^{-1}.
$$
They have no fixed divisor because the inclusions are subbundles in codimension one. Here the determinant is the double dual of the top exterior power. The degree of the moving system is
$$
0\le u=c_1(M)h\le ec\,h^2-e\,\mu_h(E_D),
$$
where $\mu_h$ is degree divided by rank.

If the right side is negative there is nothing to test. Otherwise every such rational map can be written with homogeneous coordinates of degree at most the integer part of this bound. Indeed one nonzero coordinate has divisor $D_0$ of degree $u$. A general linear projection to the plane maps each of its prime components to a curve of degree at most the degree of the component and maps the surface dominantly onto the plane. Pulling back the product of the plane equations with the given multiplicities gives a nonzero section of $\mathcal O_S(u)$ vanishing along $D_0$. For $u=0$ use the constant section. Multiply this section by the ratios of the other coordinates to the chosen one. The results have no divisorial poles, hence are regular by normality, and lift to homogeneous forms by projective normality.

Conversely enumerate the **degrees** up to that bound and quantify over the coefficients of the forms. Check that the tuple is generically nonzero, decomposable, and defines a plane in $E_D(-c)$ at the generic point, all polynomial tests on a dense open. The generic plane gives a unique saturated subsheaf by intersecting with the bundle. To measure its moving degree, if the forms have degree $j$, subtract from $jh^2$ the length of their common zero scheme on a general hyperplane curve of $S$. This is the fixed divisorial degree, since the remaining base locus is finite and a general curve misses it. The generic length is computed over a field with indeterminate hyperplane coefficients by the same graded methods. Equivalently stratify the length test jointly with the hyperplane and test density in its parameter space. After removing the common divisor the coordinate line agrees in codimension one with the determinant of the saturated plane, by the discrete valuation ring criterion for saturation. Thus the inequality for $u$ tests exactly slope destabilization. This proves effectiveness of the stability check.

Finally, with the discrete sizes and chart descriptions fixed, all successful tests above are constructible conditions on the coefficients. For the closure test in §3 one takes the closure **in the matrix fibre at fixed coefficients**. This can be done uniformly by first writing the bad set as a union of locally closed pieces and computing their saturations by Gröbner bases on strata as above. In particular, one need not commute an arbitrary specialization with closure. The known complex solution gives a solution over the algebraic numbers by quantifier elimination. Enumerating the discrete data and algebraic coefficients therefore terminates, with no search over metrics or differential equations. Output the surface and the quotient bundle at the chosen vertex of $W$. The uniform undecidability assertion follows from the Adian–Rabin theorem on triviality of groups given by finite presentations [4].

## References

1. *Arbitrary projective schemes in stable bundle moduli on simply connected surfaces with ample cotangent bundle*, companion argument.
2. *Arbitrary compact projective components of gauge moduli in arbitrarily negative expected dimension*, companion argument, including the moduli form of Kobayashi–Hitchin.
3. W. W. Boone, [Word problems and recursively enumerable degrees of unsolvability. A sequel on finitely-presented groups](https://annals.math.princeton.edu/1966/84-1/p03), Annals of Mathematics **84** (1966), 49–84.
4. M. O. Rabin, *Recursive unsolvability of group theoretic problems*, Annals of Mathematics **67** (1958), 172–194.
5. D. Eisenbud, G. Fløystad and F.-O. Schreyer, [Sheaf cohomology and free resolutions over exterior algebras](https://arxiv.org/abs/math/0104203), Transactions of the American Mathematical Society **355** (2003), 4397–4426.
