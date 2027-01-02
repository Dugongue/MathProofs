# Four densities and the complexity of completing a finite point set

We define a family of decision classes by comparing the **intrinsic topology** of admissible weighted scalar curvature loci. The finite input is a list of points, and the points on the list are forgotten after taking a closure. Just changing the degree of that closure gives the following classification.

* Degree one requires only a rank comparison.
* Degree two gives exactly the polynomial-time many-one degree of ordinary finite-field tensor isomorphism. This holds even with linearly many ambient coordinates in the sum of the three prime-field mode dimensions, quadratically many listed points and a linearly independent list of their square tensors.
* Graph isomorphism belongs to the second class. Under a different finite presentation, the full affine defect comparison in [Sections](Sections.md) gives precisely the graph isomorphism degree.

This is a geometric characterization. It does not identify the two isomorphism degrees or assert a faster general deterministic algorithm. The completeness proof is independent of any conjectural comparison theorem in negative curvature.

## 1. The classes

Use a binary prime $p$, $k=\mathbb F_p$, and a based vector space $V=k^m$, $m\ge4$, with $m$ charged in unary. Given a finite possibly empty list $S$ of nonzero vectors, put

$$
B_d(S)=\operatorname{span}_k\{s^{\otimes d}:s\in S\},\qquad
Z_d(S)=\{[v]\in\mathbb P(V):v^{\otimes d}\in B_d(S)\}.
$$

All tensor powers here are ordinary ordered powers. Equivalently take the common projective zeros of **all** homogeneous polynomials of degree $d$ vanishing on the list. Indeed every homogeneous polynomial is evaluation of a linear functional on the ordered power, with no division by factorials. This works in characteristic two. The power span is unchanged by replacing the original list by all points of its closure, taking any representatives.

Take the incidence graph of **all points and all lines** of $\mathbb P(V)$. Attach one new leaf to each point in $Z_d(S)$. The output is the geometric realization of this uncolored graph as a one-dimensional space, with no label for the original list. Its weighted realization is given below.

Let $\mathcal H_d$ consist of the languages admitting a deterministic polynomial-time many-one reduction to homeomorphism of two such spaces presented by lists over the same prime. Write $\mathcal H_d(p)$ for a fixed prime. Malformed pairs are rejected. For fixed $d$ the finite descriptions charge every entry on the lists. No part of the input is a table indexed by all projective points. In particular the time to expand the incidence graph is **not** being counted as polynomial.


**Geometric interpretation.** Use four densities in dimension three and fix horizon area and any mass strictly above the Penrose value. Place the vertices at distinct parameters of a small affine copy of the moment curve $(t,t^2,t^3)$ inside the mixture simplex. Use straight edges. Affine independence of each four vertices prevents any extraneous intersection. By [the weighted mixture theorem](../MassAndCurvature/Mixtures.md), as in [the four-density construction](../GeometricIsomorphism/Mixtures.md), the resulting closed subset is exactly an admissible locus, with strict outer minimization and common mass and area. The same interpretation works at equality allowing tied enclosures. This uses the weighted problem of [McCormick](https://arxiv.org/abs/2601.19875). Only the homeomorphism type is compared, so the choices of embedding and smooth realization are immaterial. The list is a finite presentation of that topology, without requiring any oracle on smooth functions.

A leaf has local valence one, a line has valence $p+1$, and a point has valence at least $(p^{m-1}-1)/(p-1)>p+1$. All open edge points have valence two. Thus a homeomorphism exactly recovers point-line incidence and the marked subset. In particular $m$ is determined by the point count. The [fundamental theorem of projective geometry](https://www.math.uwaterloo.ca/~cgodsil/pdfs/bigGeom.pdf#page=187) identifies the resulting collineations with projective linear maps, since prime fields have trivial automorphism group. Conversely each such collineation carrying the marked set onto the other induces the unique graph isomorphism with that point action. Homeomorphisms giving the same isomorphism are isotopic by interpolation on intervals. Hence the witnesses modulo isotopy are precisely

$$
\left\{g\in\mathrm{GL}(V):g^{\otimes d} B_d(S)=B_d(S')\right\}/k^\times. \tag{1}
$$

Here we identified the two coordinate spaces when their dimensions agree. In (1) the scalar subgroup acts by multiplication on witnesses. For $d=1$, equality of dimensions and of the two list ranks is necessary and sufficient. Thus $\mathcal H_1=\mathrm P$ since both answers occur.

## 2. A polynomial reverse reduction

For each fixed $d\ge2$ use the unital truncated tensor algebra

$$
A(S)=k\oplus V\oplus\cdots\oplus V^{\otimes(d-1)}
\oplus (V^{\otimes d}/B_d(S)).
$$

Multiply by concatenation, killing higher degrees. This is associative by construction. Its positive part $J$ is exactly the set of nonunits by nilpotence. Its powers give the degree filtration, since the algebra is generated in degree one. Thus an ungraded algebra isomorphism induces a map of $J/J^2$ carrying the kernel of $d$-fold multiplication into $J^d$ onto the corresponding kernel. That map is exactly a linear witness of (1) before taking the scalar quotient. Conversely such a linear witness gives a graded isomorphism.


The multiplication table is an ordinary three-tensor with the output dualized. Three independent changes of basis on such a table give $a(x)b(y)=c(xy)$ in the target. Both $u=a(1)$ and $v=b(1)$ are units because the corresponding left and right multiplications are bijective. The map $x\mapsto u^{-1}c(x)v^{-1}$ is multiplicative since it equals both $u^{-1}a(x)$ and $b(x)v^{-1}$. Thus ordinary tensor isomorphism suffices. Quotients and tables require polynomially many field operations by elimination since the algebra dimension is at most $\sum_{j=0}^d m^j$. Arithmetic is polynomial in the bit length of $p$. Unequal dimensions, malformed inputs or other decided cases can be sent to fixed pairs with the appropriate answer.

## 3. Encoding a tensor by quadratic completion

Take a bilinear map $T:X\times Y\to Z$ of positive mode dimensions, with the output the dual of the third mode in the trilinear convention. Work first over $k$. Seek invertible $A,B,D$ with $T'(Ax,By)=DT(x,y)$. Compare equal formats, disposing of other cases directly. We may take $|Z|>2$ by putting a largest mode last in both inputs (break ties in a fixed order). If that is impossible then all dimensions are one over the binary field, and the two possible coefficients are compared directly. Put

$$
V_0=k\oplus X\oplus Y\oplus Z,\qquad n=\dim V_0,
$$

with blocks $E_0,E_1,E_2,E_3$ in this order and coordinates $(s,x,y,z)$. Introduce independent supplementary spaces $R_i$ so that the four subspaces $P_i=E_i\oplus R_i$ have dimensions $n+1+i$. Take $V=V_0\oplus\bigoplus_i R_i$, of dimension $4n+10$.

Consider the following subset $U_T$ of vectors before taking projective points.

1. Include all four $P_i$.
2. In $V_0$ include every $(1,x,y,T(x,y))$ and the two subspaces $X\oplus Z$, $Y\oplus Z$.

Ignore zero vectors. We will give short lists having the same power span as $U_T$. For the moment use the whole set. Let $C$ be the affine cone over its degree-$d$ completion, with zero included, for $d\ge2$. Every homogeneous quadratic vanishing on the set also vanishes on $C$, by multiplying it by the $(d-2)$nd power of any coordinate nonzero at the point in question. In particular the following two properties hold.

* The product of an $R_i$ coordinate with any coordinate outside $P_i$ vanishes. Consequently every vector in $C$ is either in $V_0$ or in a $P_i$.
* The vector equation $T(x,y)=s z$ holds throughout $C$.


Any vector subspace in $C$ containing a vector with a nonzero $R_i$ coordinate is contained in $P_i$. Indeed any vector outside $P_i$ in $C$ has zero $R_i$ coordinates and adding it to the first vector violates the first property. Hence the maximal subspaces of dimension larger than $n$ are precisely the four $P_i$, distinguished by dimension. Moreover $V_0$ is the span of the vectors of $C$ outside their union. Indeed every $z\in Z$ is a difference of two nonzero vectors since $|Z|>2$. Fix nonzero $x$ and subtract corresponding vectors $(0,x,0,z_j)$ to recover all of $Z$. Then $(0,x,0,z)$ and $(0,0,y,z)$ with nonzero entries recover the other two nonscalar blocks. Finally $(1,x,0,0)$ with $x\ne0$ gives the scalar line.

Thus the intersections $P_i\cap V_0$ recover the four ordered blocks. Any equivalence restricts there to $(s,x,y,z)\mapsto (a s,Ax,By,D_0z)$, where $a\ne0$. Applying the second quadratic identity to the images of the listed affine chart gives

$$
T'(Ax,By)=aD_0 T(x,y).
$$

The three maps $A/a,B/a,D_0/a$ are a tensor witness independent of projective scaling. They compose under composition of projective witnesses. Conversely a tensor witness with $a=1$, extended by the identity on the supplementary coordinates, sends $U_T$ onto $U_{T'}$ and therefore also takes closures onto closures. This splits the witness projection. No claim of uniqueness is needed.

## 4. Short lists, including at small primes

For $d=2$, on each of the six listed subspaces use the basis vectors and the sums of each two distinct basis vectors. They span all squares there by expansion, also in characteristic two. On the affine chart take just the pairs $(x,y)$ where each argument independently ranges over zero and its basis vectors. To verify sufficiency, let a homogeneous quadratic vanish on these lists. On $V_0$ its restrictions to $X\oplus Z$ and $Y\oplus Z$ vanish as polynomials by the basis tests. Its remaining terms there are

$$
c s^2+s(L_X(x)+L_Y(y)+L_Z(z))+M(x,y)
$$

for linear forms and a bilinear form. The affine tests at zero and with one input zero force $c=L_X=L_Y=0$. The two-basis tests now give $M=-L_Z\circ T$ by bilinearity, hence vanishing on the whole chart. This proves equality of spans by duality with $O(n^2)$ vectors. Gaussian elimination can even discard a vector whenever its square depends on preceding retained squares. Representative choices and their number are forgotten.

For fixed $d>2$, on each listed subspace take all vectors with at most $d$ nonzero coordinates chosen in a grid of $\min(p,d+1)$ distinct elements including zero, using its indicated basis. On the chart use pairs with at most $2d$ nonzero coordinates in total, from a grid of $\min(p,2d+1)$ elements including zero. Indeed substitution on the chart gives degree at most $2d$. A polynomial of degree at most $b$ in any number of variables is determined **as a function** by these tests with support bound $b$ and grid size $\min(p,b+1)$. Reduce each variable by $X^p=X$ as needed. On each coordinate subspace of dimension at most $b$ ordinary grid interpolation applies. Each surviving monomial lies on such a subspace. This also proves equality of power spans in the higher degrees by duality. The lists have polynomial size for each fixed degree, independently of field cardinality.

## 5. Classification and scope

Write $\le_m^P$ for deterministic polynomial-time many-one reduction. For every fixed $d\ge2$,

$$
\begin{aligned}
\mathcal H_d(p)&=\{L:L\le_m^P\mathrm{TI}_{\mathbb F_p}\},\\
\mathcal H_d&=\{L:L\le_m^P\mathrm{TI}_{\rm fin}\}.
\end{aligned}
$$

The prime-field statements follow directly from §§2–4. For arbitrary explicitly presented finite fields use the restriction of scalars with the marked multiplication operator in [Cohomology, “Allowing extensions”](Cohomology.md). It produces a prime-field algebra of polynomial dimension. Its multiplication table gives an ordinary tensor by §2. This preserves the characteristic without requiring a list of all field elements. Here finite-field inputs use a prime and a dense monic irreducible defining polynomial with dimensions and dense arrays charged in the input. Graph isomorphism enters already over the binary field via [the diagonal tensor pencil](../GeometricIsomorphism/Tensors.md). That construction preserves witnesses, with the projection onto graph permutations split.


**Upper bounds.** The classes lie in NP, directly by (1). They also admit honest-verifier perfect zero-knowledge protocols in both directions. Here is an explicit argument for the ordered power subspaces, so no sampling from a huge incidence graph is needed.

With equal ambient dimensions, write $U,U'$ for the two subspaces. Sample an invertible matrix by independent uniform matrix trials, with a fixed cutoff and a failure symbol. For strict polynomial bit time, a single trial draws a binary integer of $\lceil\log_2(p^{m^2})\rceil$ bits, rejecting out-of-range samples and otherwise using all base-$p$ digits. Invertibility has conditional probability $\prod_{i=1}^m(1-p^{-i})\ge1/4$, by keeping the first factor and bounding the remaining product below by one minus the sum of its deficits. Thus a constant cutoff gives failure probability below $1/10$. Conditional on success the matrix is exactly uniform. Send subspaces in canonical echelon form.

For equivalence the honest prover sends a uniform translate of $U$, receives a fair challenge selecting $U$ or $U'$ and exhibits a matrix carrying that selection to the sent space. An unbounded prover can use exact uniform sampling. An efficient prover with an isomorphism can use the capped distribution, sending a fixed failure symbol on failure, which the verifier rejects. In the capped version the simulator samples the challenge and a capped matrix from the selected side, uses its image as first message on success, and simulates the failure branch otherwise. On equivalent inputs this distribution is exact by translation invariance. If the spaces are inequivalent, a first message can answer at most one challenge. Two independent parallel challenges with independent first messages give soundness at most $1/4$ and completeness above $0.81$.

For inequivalence the verifier sends the image of a secretly chosen side under a capped matrix, accepting automatically on sampling failure. The prover identifies the side. On inequivalent inputs this gives perfect completeness, and the simulator knows the chosen side. On equivalent inputs the image distribution is identical from both sides, so success is at most $0.55$ per trial, below $1/3$ after two independent trials requiring both successes. Use a fixed dummy exchange on failure. The protocols use exact honest-verifier simulation on their respective affirmative inputs.

Assuming [the finite-field signed counting theorem, Theorem 1.1](https://hexagonmath.org/pdf/2612.09926v1), the classes also lie in SPP and therefore have a single reduced Euler test as in [Euler](Euler.md). The signed counting input is external. The projective classes give a new presentation of a many-one degree, without claiming a strict containment or a separation from polynomial time. In particular identifying $\mathcal H_2$ with the graph isomorphism degree would require an additional reduction.


## 6. Two sparse regimes inside the same degree-two class

Fix $d=2$ and require the list to contain the coordinate basis. Measure support in that input basis only. The comparison still forgets the list and the basis.

**At most two nonzero entries per point gives GI-completeness.** Draw an edge for each occurring support of size two. Since the individual squares are present, each such vector contributes exactly the corresponding symmetric cross direction modulo those squares. Thus $Z_2$ consists of vectors of clique support, up to scale. Every vector subspace contained in the cone has its union of supports a clique. Indeed if two nonadjacent coordinates are both active somewhere, the subspace would be covered by two proper coordinate hyperplanes, which is impossible even over the binary field. The maximal vector subspaces are therefore exactly the spans of the maximal cliques.

A linear equivalence preserves this collection and all intersection dimensions. These dimensions count the vertices common to each subfamily of maximal cliques. By inclusion-exclusion they determine the multiplicity of each exact membership pattern. Matching equal patterns gives a vertex permutation preserving adjacency, because two distinct vertices are adjacent exactly when they belong to some common maximal clique. The converse uses permutation matrices. No enumeration of cliques is needed for the reduction to GI, which just takes the edge graph. Conversely list the basis and $e_i+e_j$ for the edges of any graph, padding small graphs to at least four vertices by a fixed number of isolated vertices. This proves both reductions.

**At most four nonzero entries per point already gives the full tensor degree.** Start with the output of §3 and the quadratic lists of §4, retaining all coordinate vectors. Denote this space by $V$ and its completed cone by $C$. The translation subgroup $\{w:C+w=C\}$ is zero. For a nonzero $w\in C$ with a supplementary coordinate choose a nonzero supplementary vector at a different block. Adding it leaves the cone by the cross equations. For $w\in V_0$ choose a supplementary vector whose block omits a nonzero coordinate of $w$. No vector outside $C$ can preserve it since $0\in C$.

Construct a surjection $\pi:\widetilde V\to V$ that is the identity on the original coordinates. Adjoin new basis vectors successively whose images represent the listed vectors using additions of two scaled earlier vectors. Allow a single scaled copy. Arrange that **every** image belongs to $C$. For the subspace lists all additions stay in the subspace. For a chart vector $(1,x,y,z)$ first build $(0,x,0,z)$ within $X\oplus Z$ by partial sums, and separately $(1,0,y,0)$ from the scalar vector and one basis vector or zero. The second vector is in the chart by bilinearity. Add these two results, omitting a zero summand when necessary. Thus each original seed is the image of some individual basis vector and each additional basis vector maps into $C$.

For each new coordinate take its defining relation $r$, the new basis vector minus the combination of earlier ones. These vectors have support at most three and form a basis of $\ker\pi$ by triangularity. Equalize the numbers of additions in the two constructions by adding copy relations, so that the kernel dimensions match. List the new ambient basis in full, all relations $r$, and every $r+e_j$ for every relation and every ambient basis vector, skipping zero. This list has support bound four and polynomial size. Its quadratic completion is exactly

$$
\widetilde C=\pi^{-1}(C).
$$

Indeed pullbacks of all defining quadratics of $C$ vanish on the list, giving one inclusion. Conversely let a quadratic $Q$ vanish on the list. Then $Q(r)=0$ and $Q(r+e_j)-Q(r)-Q(e_j)=0$ for every indicated pair. Bilinearity of the polar form gives $Q(v+r)=Q(v)$ for all $v$, also with any scalar multiple of $r$. Consequently $Q$ descends to a quadratic on $V$ by restricting to the original coordinate complement. It vanishes on every original seed, so it vanishes on $C$. This proves the reverse inclusion.

The translation subgroup of $\widetilde C$ is exactly $\ker\pi$, by surjectivity and the zero translation subgroup downstairs. Any linear equivalence thus descends to an equivalence in §3. Conversely every such equivalence lifts using the coordinate complements and any isomorphism of the kernels. The constructions also work with independent square tensors on the final list by retaining the coordinate squares first and then extending to a basis from that list.

This establishes a support-two graph regime and a support-four tensor regime in the same presentation, without asserting that these regimes differ in complexity.
