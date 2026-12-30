# Rational singularities of genus-zero stable maps to cubic hypersurfaces

Work over an algebraically closed field of characteristic zero. Let $Y=V(f)\subset\mathbb P^{n-1}$ be a smooth cubic with $n\ge9$. For $p\in Y$ write $r(p)$ for the rank of its second fundamental form. This is the quadratic form on the projective tangent space obtained from the quadratic part of a local equation.

For a stable map of positive degree let the core be the minimal connected subtree of the dual tree containing every component of positive degree. Count its vertices of valence one as leaves, counting a singleton as one leaf. Contracted tails outside the core, including those carrying markings, do not count.

## 1. Result

Fix degree $e\ge1$ and any number $b\ge0$ of markings. In the genus-zero Kontsevich stack $\overline{\mathcal M}_{0,b}(Y,e)$ take the following open locus.

| Hypothesis on $Y$ | Allowed number of leaves |
|---|---|
| Smooth | At most $n-3$ |
| $r(p)\ge1$ everywhere | At most $2(n-3)$ |
| $r(p)\ge2$ everywhere | Unrestricted |

The indicated locus is integral, locally a complete intersection of the expected dimension
$$
 (n-3)e+n-5+b ,
$$
and has rational singularities in smooth charts. Its coarse space is integral and has rational singularities. In particular these assertions hold on the **entire** stack and coarse space for $e\le n-3$ on every such smooth cubic, and in **every degree** on a general smooth cubic. The local complete intersection assertion concerns the stack.

For generality in the last statement, fix a projective point and impose that it lie on the cubic with nonzero differential. Keeping the first-order data fixed, the quadratic form on its projective tangent space of dimension $n-2$ varies freely by the cubic monomials with one factor of the nonvanishing coordinate. Rank at most one costs $(n-2)(n-3)/2>n-2$ conditions in that space of symmetric matrices. The incidence over all points on the hypersurface therefore misses a dense open of smooth cubics. The bad condition is closed there by properness.

The leaf bounds define opens. Locally around a nodal domain a deformation can smooth some nodes, contracting the corresponding edges in the dual tree. Degrees are added under this operation. The image of the original core contains the new core and has no more leaves. Pruning it to the new core cannot increase the leaf count. Equivalently one can check this on the finite stratification by marked trees with degrees. Each nonsingleton leaf of a core has positive degree, giving the assertion for $e\le n-3$.

The proof uses [Cubic path jets, §§5–7](../CubicPathJets/README.md) and [Binary cubic maps](../BinaryCubicMaps/README.md). The main issue is controlling several components evaluated at the same point. We first count jets on a chain with a **fixed** endpoint, then use a node with maximal second Smith order to pay for all outgoing chains.

## 2. Estimates for one step

Put $B_N=k[t]/(t^N)$ and write $f(x)=T(x,x,x)$ with $T$ symmetric trilinear. For a primitive vector $p\in B_N^n$, meaning $p_0\ne0$ modulo $t$, set
$$
 H_p=\ker T(p,p,-),\qquad D_p=T(p,-,-)|_{H_p}.
$$
Write $a(p)\le h(p)$ for the first two Smith orders of this symmetric form, putting order $N$ on zero. Use
$$
 \eta(p)=\frac{a(p)+h(p)}2\le h(p).
$$
If $f(p)=0$, the form on $H_{p_0}$ factors through the quotient by the radial direction, where it has rank $r([p_0])$. Thus rank at least one gives $\eta(p)=h(p)/2$ and rank at least two gives $\eta(p)=0$.

We need two estimates, with cost meaning codimension in the indicated affine coefficient spaces.

**Step estimate.** For fixed primitive $p$, the equations in $q\in B_N^n$
$$
 T(p,p,q),\qquad T(p,q,q),\qquad f(q)
$$
of respective lengths $l,u,v$ cost at least $l+u+v-\eta(p)$. Length $j$ means vanishing modulo $t^j$, with $0\le j\le N$. If the first $c$ vector coefficients of $q$ are fixed, the bound on the remaining coefficients is $l+u+v-\eta(p)-6c$.

Here are the modifications to [the fixed-vertex estimate](../CubicPathJets/README.md). First use all lengths $N$. The first equation costs $N$ and leaves the free hyperplane $H_p$. Restrict the other two to a general seven-dimensional free summand of $H_p$. This gives a lower bound on cost by homogeneity, and retains the first two Smith orders. In diagonal coordinates retaining the first two directions attains those orders, and the lower bounds on valuations of entries and minors hold on every restriction. One can compute on power-series lifts even if $a+h\ge N$, since changing entries by multiples of $t^N$ changes the two-row minors by multiples of $t^{N+a}$.

If $f(p_0)\ne0$, the cubic on the constant hyperplane has at most finitely many projective singular points by finiteness of the gradient map, so a general seven-space has smooth restricted projective cubic. If $f(p_0)=0$, a general seven-space there is complementary to $kp_0$ inside the tangent hyperplane of a smooth nine-variable restriction through $p_0$. Indeed take a general nine-space through the line $kp_0$ and a general complement in its tangent hyperplane. Smoothness follows from Bertini and transversality at $[p_0]$. Conversely any seven-space in $H_{p_0}$ missing that line can be completed to such a nine-space as a vector space by adjoining the line and a transverse direction. Thus the generality conditions meet. For $n=9$ just take the original cubic. These are precisely the hypotheses for the seven-variable argument in the cited proof.

For $a=h$ its bound is already $2N-h$ on the remaining equations. For $a<h<N$ keep the sharper sum in the square-root step of that proof. After diagonalization and degeneration the equations are
$$
 t^a x^2+t^h Q'(y),\qquad C_0(y)
$$
where $Q'$ is nonzero and a general five-variable section of the six-variable $C_0$ is smooth projectively. The latter follows from the tangent kernel bound there or from the finite singular locus of a hyperplane section of a smooth cubic. For $j=\min(N-h,\operatorname{ord}Q'(y))$ the costs add to at least
$$
 N+j/2+N-a-(h-a+j)/2=2N-(a+h)/2 .
$$
For $a<h=N$ the diagonal form is just $t^a x^2$. Scaling $x$ to zero and dividing its equation by the square of the scale leaves $C_0(y)$ with the same five-variable section property. The cost is at least $N+\lceil(N-a)/2\rceil$, again sufficient. The case $a=h=N$ needs only the cubic as in the cited proof. Removing scalar equations gives the unequal-length estimate. After fixing a prefix, substitute $q=q_{<c}+t^c w$ and use the highest homogeneous parts in $w$, losing at most $c+2c+3c$ scalar equations. This proves the step estimate.

**Prefix estimate.** The first $c$ coefficients of a primitive $p$ with $h(p)\ge c$ cost at least $(n-2)c$.

We spell out the rank change from [Cubic path jets, §6](../CubicPathJets/README.md). On a fixed Smith stratum over $B_c$ the radical has a free summand of rank $n-2$. The derivative of the matrix on pairs in this summand vanishes along the stratum, since differentiating the congruence orbit gives zero there. At the constant coefficient put $z=p_0$, $H=H_z$ and let $K$ be the reduction of this summand. For $v\in K$ define $\lambda(v)$ by $T(z,v,-)=\lambda(v)T(z,z,-)$. The derivative in a variation $\delta$ on $(v,w)$ is
$$
 T(\delta,v,w)-2\lambda(w)T(z,\delta,v)-2\lambda(v)T(z,\delta,w).
$$
If $f(z)\ne0$ then $\lambda=0$ and the finite gradient map on $K$ gives rank at least $n-2$. If $f(z)=0$, first restrict $\delta$ to $H$ and project $K$ along $kz$ onto a complementary space in $H$. On the projected space the quadratic gradient system restricted to $H$ has no projective basepoint. A nonzero such point would yield a whole singular line in the tangent section, impossible by finiteness of the projective gradient. Its span therefore has dimension at least that of the projection, by ampleness of the pullback hyperplane bundle. This gives $n-2$ unless $z\in K$, in which case it gives $n-3$ and the derivative on $(z,z)$ is $-3T(z,z,\delta)$, supplying one more. In a varying frame for $H_p$ the same constant matrix occurs on every diagonal block of the triangular derivative in the $c$ coefficients. The tangent bound on each stratum proves the estimate.

In particular a primitive root vector $p$ with $f(p)=0$ in $B_N$ and prescribed second order $h$ costs at least
$$
 (n-2)h+(N-h)=N+(n-3)h .
$$
Once a nonempty prefix is fixed, the remaining equations are independent by smoothness at $p_0$. For $h=0$ the entire primitive cubic jet condition costs $N$.

## 3. A chain with one endpoint fixed

Take a chain of projective lines with positive degrees of total $d$, with one smooth point on the first component as incoming endpoint. On each component choose binary coordinates with its two endpoints at the coordinate points, choosing a spare endpoint on the last component if necessary. Trivialize the line bundle at the nodes compatibly. A tuple of sections on the chain is then described by $d+1$ successive vectors $x_0,\ldots,x_d$, with the two adjacent endpoint vectors at a node identified. This description works equally for the cubic power of the line bundle, so the cubic condition has $3d+1$ rows with shared endpoint rows counted once.

Fix $x_0=p$ primitive over $B_N$ with $f(p)=0$. On the remaining $d$ vectors the equations cost at least
$$
 3dN-\eta(p).
$$
To justify degeneration with the endpoint fixed, give $x_i$ auxiliary weight $i$ for $i\ge1$. The cubic rows after the first one are weighted homogeneous of positive degrees. In fact, on a component starting at global index $a_0$, the row of binary degree $j$ in the second coordinate has global weight $3a_0+j$. A shared endpoint gives the same weight from either component. The entries of $p$ are constants of weight zero.

Now degenerate by weights $i^2$ and keep the balanced triples as in [Binary cubic maps, §1](../BinaryCubicMaps/README.md). The fixed vector is unchanged. The auxiliary positive grading on the remaining vectors persists throughout. Thus relative weighted projectivization is proper, and upper semicontinuity gives an upper bound on the affine dimension by that of the initial system. Equivalently replace each scalar variable of auxiliary weight $i$ by the $i$-th power of an ordinary variable, a finite surjective substitution preserving dimension and making every row ordinarily homogeneous. This avoids using an affine degeneration without a properness argument.

In the resulting path, put $r_0=0$, write $x_i=t^{r_i}p_i$ with primitive lifts for $i>0$, and set $p_0=p$ in the path indexing. The convention $r_i=N$ includes the zero vector, and the free unused lift coefficients are subtracted from the dimension count. Each new vertex pays $nr_i$ for its order and $(n-2)h_i$ for its prefix, where $h_i=h(p_i)$. The remaining three lengths from the preceding edge and this vertex are
$$
 (N-2r_{i-1}-r_i)_+,\qquad
 (N-r_{i-1}-2r_i)_+,\qquad
 (N-3r_i)_+ .
$$
By §2 their cost after the prefix is at least the sum of these lengths minus $\eta(p_{i-1})+6h_i$. Each $r_i$ loses at most $9r_i$ over all its incident rows. Each new prefix retains at least $(n-8)h_i\ge h_i$, which pays for the next edge error if there is one. Only the first error $\eta(p)$ remains. This proves the chain estimate. Additional points of attachment along a component do not enter these equations. Their values are determined once the tuple on that component is given.

## 4. A fixed nodal source

Fix a connected nodal genus-zero curve $C$ with a line bundle $L$ of nonnegative multidegree and total degree $e>0$. The source and bundle are held fixed in this section. For a line bundle of nonnegative multidegree on a rational tree, normalization at a terminal node and surjectivity of evaluation there give $H^1=0$ by induction. Thus $h^0(L)=e+1$ and $h^0(L^3)=3e+1$. Work in the open of $H^0(C,L)^n$ where the tuple has no common zero. Let $\mathcal I$ be the ideal of the $3e+1$ coefficient equations of $f$ in this open.

We prove that every length-$N$ jet of this system, in the sense of the dimension of the whole jet locus, costs at least $(3e+1)N$ under the respective leaf bounds. Contracted components impose equality of the vectors at their nodes using compatible trivializations, since their line bundles have degree zero. Remove contracted tails outside the core, which add no choices. A single positive component is covered by [Binary cubic maps](../BinaryCubicMaps/README.md).

Otherwise among all nodes of the core choose one whose evaluation vector $p$ has maximal $h=h(p)$. These vectors are primitive because the centre of the jet is basepoint-free. The order is unaffected by changes of node trivialization. The choices of root and order give finitely many strata at each $N$.

Root the core at the chosen node and travel outwards. At each vertex with children continue along one child, starting a new path along each remaining child. Thus each path ends at a different leaf and the number of paths is the number of leaves. Suppress degree-zero stretches, which only transmit the same vector. Each path contains positive degree since it ends at a positive-degree leaf. Paths may start at a node of a previously treated component, including a point different from the two coordinates used to encode that component. Treat parents before the new paths starting on them. The initial vector for each path is then fixed, with second order at most $h$. This parametrization uses one root vector and $e$ further vectors, with no matching conditions left over.

The root costs at least $N+(n-3)h$. The chain bounds cost at least $3eN$ minus the sum of their initial errors. With $l$ leaves the sum is at most $lh$ in general, at most $lh/2$ if every tangent rank is positive, and zero if every tangent rank is at least two. We used the rank hypothesis only at actual nodes with primitive vectors on the cubic, never at intermediate coefficient vectors after degeneration. Dropping the remaining stratum restrictions in each fibre can only increase its dimension bound. The inequalities of §1 prove the asserted jet estimate.

Consequently the ambient pair with ideal $\mathcal I^{3e+1}$ is log canonical on this open by the [jet formula for log canonical thresholds](https://arxiv.org/abs/math/0109114). Here the exponent means the coefficient of the ideal in the pair. At $N=1$ we obtain the expected codimension and a local complete intersection at all zeros. We will use log canonicity of the ambient pair on the fixed source to prove rational singularities when the nodes can smooth.

## 5. Smoothing the domain

We give the argument in smooth charts. Use a smooth chart of the stack of prestable marked rational curves with a line bundle of total degree $e$, near the prescribed curve and bundle. The base is smooth with independent node smoothing parameters. Indeed nodal curves have unobstructed deformations, with the local smoothing directions independent by the local-to-global deformation sequence, and deforming the bundle has obstruction in $H^2(C,\mathcal O_C)=0$. Shrink around the point so the multidegrees are nonnegative on the fibres and the prescribed leaf bound persists. Nonnegativity also follows from openness of global generation here. The vanishings of §4 and cohomology and base change make $\pi_*L$ and $\pi_*L^3$ vector bundles of ranks $e+1$ and $3e+1$.

In the total space $M$ of $(\pi_*L)^{\oplus n}$ take the open where there are no common zeros and the resulting map is stable. The stable-map chart is cut out there by the section $f(x)$ of $\pi_*L^3$. This description follows by taking the pullback of $\mathcal O(1)$ and its coordinate sections, with the bundle isomorphisms included in the base stack. Write $c=3e+1$ and denote its ideal on $M$ by $J$. The fixed-fibre codimension in §4 gives codimension $c$ in $M$, by the dimension bound over the base and the number of equations. Thus the chart is a local complete intersection, and it is flat over the smooth base by miracle flatness and the same fibre dimension calculation.

At any chart point over a nodal source choose a regular system of local parameters on the smooth base, including one node smoothing parameter $u$. The inverse images of coordinate slices in $M$ are smooth. Starting with the fixed-source pair of §4, apply [Ein–Mustaţă–Yasuda, Corollary 1.8](https://arxiv.org/pdf/math/0209392#page=5) successively along these slices. At each step log canonicity on a smooth Cartier slice gives log canonicity upstairs with the slice added with coefficient one, and one can drop that divisor before the next step. Leave $u$ until the last step. For $H=(u=0)$ we obtain locally
$$
 (M,\ J^c\cdot\mathcal O_M(-H))\quad\text{log canonical}.
$$
The ideals restrict to the actual coefficient equations on the slices. The positive fibre codimension excludes containment of a whole slice in their support.

The contact bound for this pair gives cost at least $cN+1$ for length-$N$ jets satisfying the equations and centred in $H$. Indeed the orders required are at least $N$ on $J$ and one on $H$. In the local description of a nodal deformation the boundary is the union of the finitely many node divisors. The argument applies with each one chosen last. Thus the jets over the nodal locus have strictly smaller dimension than $N(\dim M-c)$, working locally and then on finite-type charts. Over smooth sources rational singularities already follow from [Binary cubic maps, §§2–3](../BinaryCubicMaps/README.md). In charts this uses the open of binary tuples without common zeros, smooth choices of coordinates and bundle frame, and the open of distinct markings. In particular jets centred in the singular locus there also have strictly smaller dimension.

For clarity, the singular-centre bound proves normality before applying the rational-singularity criterion. At length two a singular centre has tangent fibre dimension at least $\dim M-c+1$, so the bound forces singular codimension at least two. The complete intersection is then normal by Serre's criterion. On each integral component of a chart all jets over smooth points form an irreducible open of expected dimension, and every jet component has at least that dimension by the number of equations. The strict singular-centre estimate rules out any other component. Hence [Mustaţă's ordinary jet criterion](https://arxiv.org/abs/math/0008002) proves rational singularities. This argument does not require rational singularities of every fixed nodal fibre.

Finally the smooth-source locus is dense by flatness and the availability of simultaneous smoothings of the domain. It is irreducible by the binary result and the description by distinct markings modulo source automorphisms. The dimension there is $n(e+1)-(3e+1)-1+b-3$, as claimed. This gives integrality of the stack locus. Stable maps have finite automorphism groups, and in characteristic zero the coarse space is étale locally a finite group quotient of a chart, by the [étale local structure of algebraic stacks](https://arxiv.org/abs/1912.06162). Rational singularities descend under such quotients by [Boutot's quotient theorem](https://geodesic.mathdoc.fr/item/IM_1987__88_143444/). This proves the coarse-space assertion.
