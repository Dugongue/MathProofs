# Finite-dimensional approximation of optimal distortion for compact orthogonal quotients

For a metric space $X$ let $c_2(X)$ be the infimum of distortions into real Hilbert space and $c_2^{\rm fin}(X)$ the infimum over finite-dimensional Euclidean targets.

**Theorem.** For every finite-dimensional real inner product space $V$ and compact subgroup $G\le O(V)$,

$$
\boxed{\quad c_2^{\rm fin}(V/G)=c_2(V/G).\quad}
$$

The metric on the quotient is $d([x],[y])=\min_{g\in G}|x-gy|$. In particular, the [sharp bound for finite group quotients](FiniteOrbitDistortion.md) gives a finite-dimensional target of distortion $O(\sqrt{\log(2|G|)})$ for every finite group of orthogonal transformations of a finite-dimensional space.

The conclusion concerns approximation with arbitrarily small loss. Whether a finite target always attains the optimum remains open here. See the conjecture at the end of [*Estimating the Euclidean distortion of an orbit space*](https://arxiv.org/pdf/2506.04425), which asks for attainment in the more general setting of Euclidean isometry groups with closed orbits. That work also discusses the finiteness of $c_2$ and the use of slices for compact actions.

The proof replaces an embedding near each stabilizer type by an orthogonal sum of a tangential map and a map on a smaller quotient. Averaging finitely many choices of the transition regions controls the loss for all pairs. A final construction reuses the same coordinates across infinitely many scales.

## 1. Local product charts

Write $X=V/G$, $d_0=\dim V$, and let $x\ne0$. Put $H=G_x$, let $N$ be the orthogonal complement of the tangent space to $Gx$ at $x$, and split $N=E\oplus W$ with $E=N^H$ the fixed subspace. In particular $x\in E$ so $\dim W<d_0$. Use the Euclidean product distance on

$$
E\times(W/H)
$$

and write $0$ also for the vertex of $W/H$. For every $\kappa>0$, on a sufficiently small ball around the origin the map

$$
(z,[v])\longmapsto [x+z+v]
\tag{1}
$$

has lower and upper Lipschitz bounds $1-\kappa,1$, and covers a neighborhood of $[x]$. In these coordinates the points of the same stabilizer type as $x$, meaning conjugacy class of stabilizer in $G$, are exactly those with $v=0$.

Here are details. We use the closed subgroup theorem for matrix Lie groups. For $u,w\in N$ near zero, the upper bound follows by restricting the minimum to $H$. Every minimizing element of $G$ must be close to $H$ as $u,w\to0$, by compactness. Such an element has the form $\exp(A)h$, $h\in H$, with $A$ small in a fixed complement of the Lie algebra of $H$ in that of $G$, by the inverse function theorem at the identity and right translation. On this complement $\|A\|\le C_x |Ax|$ by injectivity. As $H$ preserves $N$,

$$
\exp(A)h(x+w)-(x+u)=Ax+hw-u+O_x\!\left((\|A\|+|w|)|Ax|\right),
$$

where $Ax$ is perpendicular to $hw-u$. Taking the ball small gives the lower bound $(1-\kappa)(|Ax|^2+|hw-u|^2)^{1/2}$. In particular every stabilizer of $x+u$ is precisely $\{h\in H:hu=u\}$. A subgroup of $H$ conjugate to $H$ must equal $H$ by equality of dimension and number of connected components. This proves the type assertion. Finally a representative closest to $x$ in a nearby orbit has displacement normal to $Gx$, by minimizing distance to that orbit of $x$. This proves neighborhood coverage.

There are finitely many stabilizer types. Indeed this holds by induction on $d_0$ using a finite cover of the unit sphere quotient by these charts. In each chart stabilizers are those of $H$ acting on $W$ with the kernel of the action included, and the origin adds at most one type. Order the types by decreasing stabilizer dimension and, within equal dimension, decreasing number of components. In a neighborhood of a point, only its own type and later types can occur. This follows from the subgroup description above, and holds at the origin as well. Thus the union of any initial segment of types is closed.

## 2. A tangential approximation

Let $f$ be a Hilbert map on a Euclidean open ball with lower and upper bounds $a,b$. On any smaller closed concentric ball one may replace it, after an isometric linear inclusion of its target, by a map with image in a finite-dimensional subspace, arbitrarily small uniform error, and bounds $a-\xi,b$ for any $\xi>0$.

To see this, include the original Hilbert space as constant functions in $L_2$ of a small Euclidean ball of translations with normalized Lebesgue measure. Replace $f(z)$ by $t\mapsto f(z+t)$. This has the same bounds by integrating, and uniform error bounded by $b$ times the translation radius. The new map is continuously differentiable on the smaller ball in the $L_2$ norm. Indeed each partial derivative of $f$ exists as a locally bounded weak derivative by the one-dimensional fundamental theorem for Lipschitz Hilbert-valued curves and Fubini. Equivalently, in an orthonormal basis of the separable span of the image, the scalar partial derivatives have sum of squares at most $b^2$ almost everywhere by finite-dimensional projections. The coordinatewise fundamental theorem then gives the Hilbert-valued integral identity on almost every coordinate line. Difference quotients of the translated map are averages of translates of these derivatives, which converge in $L_2$ by continuity of translations. The same continuity gives continuous derivatives.

The values and the images of unit tangent vectors under the derivative form relatively compact sets by finite dimensionality of the domain and compactness of the smaller ball. Project onto the span of sufficiently fine finite nets for both sets. The value error can be made arbitrarily small and the derivative error at most $\xi$. Integrating along segments proves the desired lower estimate.

## 3. Local replacement

We prove the theorem by induction on $d_0$, starting with dimension zero. Assume $c_2(X)<\infty$, since otherwise the equality is automatic. Every normal quotient $W/H$ in (1) satisfies

$$
c_2(W/H)\le c_2(X).
\tag{2}
$$

Indeed the ball of radius $j$ in $W/H$ embeds in $X$ after rescaling in the chart with $\kappa=1/(j+1)$. Embed into Hilbert space with lower bound one and upper bound approaching $c_2(X)$ after rescaling. Translate the vertex to zero and take a diagonal limit of the Gram matrices on a countable dense set as $j$ increases. Each entry is bounded for fixed input points. The limit is positive semidefinite and its Hilbert realization extends by continuity to the whole quotient, proving (2). Thus by induction for every $\xi>0$ this normal space admits a finite-dimensional map with bounds $1,c_2(X)+\xi$ taking its vertex to zero.

Take a global map $f$ of $X$ with distance bounds $a,b$, $0<a\le1\le c_2(X)\le b$. Fix a small number $\xi>0$, and work in one product chart with $\kappa\le\xi<1/10$. In chart coordinates centered at a point of its type, suppose the closed product ball of radius $4R$ is in the chart. Here and below a product ball means a ball for the Euclidean product distance. On the tangential ball $|z|\le2R$ apply Section 2 to $f(z,0)$ with arbitrarily small uniform error $\omega$. Combine this approximation orthogonally with the normal map just constructed. Denote the result on the product ball of radius $2R$ by $g$. Include $f$ isometrically in the enlarged Hilbert space throughout. Then $g$ has finite-dimensional image span, and in the actual quotient metric has bounds

$$
a(1-\kappa)-\xi,\qquad (b+\xi)/(1-\kappa).
\tag{3}
$$

Moreover

$$
\|g(z,[v])-f(z,[v])\|\le \omega+(2b+\xi)|v|.
\tag{4}
$$

This follows by comparison through $(z,0)$ and orthogonality of the model factors.

Shrink the chart scale if necessary so the actual closed ball of radius $R$ about its center $o$ is covered by the product ball of radius $2R$. The following replacement incurs bounds

$$
a-C(b+1)\xi,\qquad b+C(b+1)\xi
\tag{5}
$$

for a universal $C$, provided the first is positive. It agrees isometrically with $f$ outside the actual ball of radius $R$, and its image has finite-dimensional span on a neighborhood of every point $(z,0)$ of actual distance less than $R/2$ from $o$. It also preserves the property of having finite-dimensional image span on any specified subset where $f$ had this property.

Take an integer $M\ge1/\xi$. Choose $M$ disjoint closed intervals $[A_i,A_i+w]$ in $(R/2,R)$ of width $w=R/(4M)$. Choose positive $\tau_i<w/10$ so the intervals $[\xi\tau_i,2\tau_i]$ are disjoint, by geometric decrease. In (4) take $\omega\le\xi\min_i\tau_i$. Let $\chi_i$ be the product of two cutoffs. The first is one for $d(o,\cdot)\le A_i$, zero for $d(o,\cdot)\ge A_i+w$ and linear between. The second is one for $|v|\le\tau_i$, zero for $|v|\ge2\tau_i$ and linear between. Extend the product by zero outside the ball. Use the maps

$$
f_i=f+\chi_i(g-f),\qquad \widetilde f=M^{-1/2}\bigoplus_{i=1}^M f_i .
$$

The asserted span properties follow because $g$ has finite-dimensional image span and every cutoff equals one on the stated inner neighborhood. Outside the ball the map is the diagonal copy of $f$.

Every $f_i$ is $C'(b+1)$-Lipschitz with a universal constant. Inside the ball use (3), the cutoff Lipschitz bound $C'/\tau_i$, and (4) at an endpoint where the cutoff is positive, so $|v|\le2\tau_i$. For a pair crossing the ball boundary, the cutoff at an interior point is at most the distance to the exterior point divided by $w$, again sufficient by (4).

Fix a pair of distinct points. Except for at most four indices, neither endpoint has radial distance in the first transition interval or, for endpoints in the ball, normal length in the enlarged second interval $[\xi\tau_i,2\tau_i]$. For each remaining index the endpoints use either $f$ or $g$ exactly. If they use the same map, use its bounds. If they use different maps, the endpoint using $g$ has normal length below $\xi\tau_i$, so its change from $f$ has norm at most $C'(b+1)\xi\tau_i$. The pair has distance at least $\tau_i$ since either the radial distances differ by at least $w$, or the normal lengths differ by at least $(2-\xi)\tau_i$ in the chart and we use (1). Thus for each such index the distance bounds are $a-O((b+1)\xi), b+O((b+1)\xi)$. For the exceptional fraction $4/M$ use zero as lower bound and $C'(b+1)$ as upper bound. Averaging squared distances and taking square roots gives (5).

## 4. Finite-dimensional image on a compact annulus

Fix a compact annulus $K=\{[x]:r_0\le |x|\le r_1\}$ with $0<r_0<r_1$. Start with a map of $X$ having bounds $1,D$, $D\ge c_2(X)$. For any $\epsilon>0$ we will obtain a global map with bounds $1-\epsilon,D+\epsilon$ whose restriction to $K$ has finite-dimensional image span.

Process the finitely many stabilizer types in the order of Section 1. After each stage keep the open neighborhoods of processed points on which the image has finite-dimensional span. At the next stage the part of the current type in $K$ outside all these neighborhoods is compact, since one can equivalently intersect the closed initial segment of types with the uncovered part of $K$.

For this compact set use charts of accuracy $\kappa\le\xi$ as in Section 3. There is a common sufficiently small $R>0$ such that every point in this set admits the required chart at radius $R$. Indeed take finitely many charts whose smaller open neighborhoods cover the compact set, with positive margins inside the original chart domains and images. In any such chart a center of the same type has coordinates $(z,0)$, so the chart can be recentered by a translation in $E$. A uniform smaller radius works by the finite cover and the lower bound in (1).

Take a maximal $R/4$-separated subset of these centers. It is finite and the balls of radius $R/2$ cover the set. Color the centers with at most $C_{d_0}$ colors so centers of one color have mutual distance greater than $10R$. Indeed around any center, those at distance at most $10R$ have representatives in a Euclidean ball of radius $10R$, by choosing nearest representatives to a fixed lift of the center. These representatives are $R/4$-separated. Volume packing bounds the degree in the conflict graph solely in terms of $d_0$, and greedy coloring suffices.

Within one color carry out the replacements of Section 3 at all centers. The loss for the entire color is $O((b+1)\xi)$ for starting bounds $a,b$ independent of the number of centers. To see this, perform the operations successively. Each chart used for its approximation need only use tangential points and translations at product distance less than $2R$ plus an arbitrarily small margin. Thus every chart used is untouched by earlier operations of this color, up to isometric inclusions. A given pair changes at most twice. If it changes only once the estimates in Section 3 apply directly. If the endpoints are in two distinct support balls, each modified value differs from the diagonally included original by at most $C'(b+1)\max_i\tau_i$ on its own ball by (4). As $\tau_i<w/10\le \xi R/40$ and the balls are separated by at least $8R$, this gives the same loss bound for that pair.

Both the number of types and the number of colors per type are bounded independently of $\xi$. Hence $\xi$ may be chosen small enough that the total accumulated loss is at most $\epsilon$, by iterating (5) with an enlarged universal constant. Each operation preserves local finite-dimensionality wherever it was already achieved. The resulting map has finite-dimensional image span on $K$ by compactness and a finite subcover.

## 5. Reusing coordinates across scales

Take $T>1$ and apply Section 4 on $K=\{[x]: e^{-T}\le |x|\le e^T\}$. Translate the resulting map $f$ so that $f(0)=0$. Its bounds are $a=1-\epsilon$ and $b=D+\epsilon$. Write $U$ for the finite-dimensional span of $f(K)$. On the real line take unit coefficient vectors $w(t)\in\ell_2(\mathbb Z)$ which on each interval $jT\le t\le(j+1)T$ have entries

$$
w_j(t)=\cos\left(\frac{\pi(t-jT)}{2T}\right),\qquad
w_{j+1}(t)=\sin\left(\frac{\pi(t-jT)}{2T}\right)
$$

and all others zero. These vectors have Lipschitz constant $\pi/(2T)$.

For $x\in X\setminus\{0\}$ with radius $r=d(x,0)$ form the vector of blocks

$$
w_j(\log r)\, e^{jT} f(e^{-jT}x),\qquad j\in\mathbb Z,
$$

using the dilation of the orthogonal quotient. Every nonzero block belongs to $U$ by the choice of $K$. Add the blocks with indices congruent modulo four, obtaining a map to $U^4$. Send the origin to zero. Its image norm is between $ar$ and $br$ since the active indices are distinct modulo four.

Consider points $x,y$ of radii $r\ge s>0$. If $\log(r/s)\le T$, the active indices of the pair are distinct modulo four after repeated indices are identified. Thus their image distance is the same as before adding congruent blocks. In that original orthogonal sum, temporarily replace the coefficient vector at $y$ by $w(\log r)$ while keeping the scaled copies of the global map $f$. The resulting difference has norm between $a d(x,y)$ and $b d(x,y)$ by the common weights. Undoing the replacement costs at most

$$
bs\|w(\log r)-w(\log s)\|_2
\le \frac{\pi b}{2T}s\log(r/s)
\le \frac{\pi b}{2T}d(x,y).
$$

If $\log(r/s)>T$, the norm bounds give image distance between $ar-bs$ and $br+bs$. Since $r-s\le d(x,y)\le r+s$ and $s/r<e^{-T}$, the distance bounds in this case are $a-O(be^{-T}), b+O(be^{-T})$. Pairs meeting the origin are already covered by the norm bounds.

Taking $T$ arbitrarily large and $\epsilon$ arbitrarily small proves $c_2^{\rm fin}(X)\le D$. Let $D$ decrease to $c_2(X)$. The reverse inequality is immediate, completing the induction.
