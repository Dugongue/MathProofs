# Exact realization of compact families of simplices by convex bodies

## 1. Statement

Let $X$ be a nonempty compact subset of the line and $k\ge2$. Let $\mathcal S$ be a hereditary family of nonempty subsets of $X$ of size at most $k$, containing all singletons. Hereditary means closed under nonempty subsets. Give these finite sets the Hausdorff metric, so that vertices may coalesce in a limit.

**Theorem 1.** The following are equivalent.

1. $\mathcal S$ is closed.
2. There is a convex body $K$ in $\mathbb R^{2k}$ and a topological embedding $v:X\to\operatorname{ext}K$ such that the nonempty proper faces of $K$ are precisely
   * the simplices $\operatorname{conv}v(S)$, $S\in\mathcal S$, and
   * singleton extreme points outside the copy.

   Every nonempty proper face is exposed.
3. There is such a realization in some finite dimension, even without requiring exposure.

The dimension $2k$ is the least universal bound, already on finite vertex spaces. For **every finite complex** a realizing body in this dimension has a rational second-order cone lift of size linear in the number of faces at fixed $k$. For general compact data the construction is effective from compact names (finite rational approximations to arbitrary Hausdorff precision) for $X$ and $\mathcal S$.

For $k=2$ this prescribes the entire ordinary edge graph up to isolated vertices, with no higher-dimensional proper faces. In particular the result concerns **ordinary** faces and the order of inclusion among them. [The earlier exposed-edge construction](../UniversalSpectra/Edges.md) allows more general countable unions of closed edge relations but works in dimension five, prunes auxiliary vertices, and distinguishes exposed edges from other edges. Here closedness is also necessary.

## 2. Necessity and the dimension obstruction

Suppose (3) holds. If $S_n\to S$, choose exposing or supporting unit normals of the proper faces for $S_n$ and pass to a convergent subsequence. The limiting unit normal supports the body at every point of $v(S)$ by continuity. Its face is proper. If $|S|\ge2$ this face is a listed simplex, so its vertices include all of $v(S)$ by extremality. Heredity gives $S\in\mathcal S$. Singletons are included from the outset.

Take all nonempty sets of size at most $k$ on $2k+1$ vertices. In dimension at most $2k-1$ affine dependence produces disjoint nonempty sets of vertices with intersecting convex hulls, by separating positive and negative coefficients. The smaller side has at most $k$ vertices. Its hull must be a face, forcing a vertex of the other side into it, impossible for distinct extreme points.

## 3. A convex penalty with exactly one flat region

On a fixed closed ball of radius $R$ centered at zero put $t(x)=1+R^2-\|x\|^2$. For nonempty compact convex $A$ put
$$
 \Phi_A(x)=\frac{\operatorname{dist}(x,A)^{2k}}{t(x)^{2k-1}}.
$$
This is continuous jointly in $A,x$, vanishes exactly on $A$, and is at most $\operatorname{dist}(x,A)^{2k}$. The function $f(r,t)=t(r/t)^{2k}$ on $r\ge0,t>0$ is convex by Jensen's inequality with weights proportional to the weighted denominators. It increases in $r$ and decreases in $t$, strictly in the latter when $r>0$. Distance to a convex set is convex and $t(x)$ is strictly concave. Thus $\Phi_A$ is convex. For distinct $x,y$ with at least one outside $A$, its midpoint inequality is **strict**. Indeed the average of the distances is positive, and replacing the average denominator variable by $t((x+y)/2)$ strictly decreases $f$ at that average distance, before using the distance inequality.

## 4. Exactly the prescribed faces

Rescale into $[0,1]$ and put $v(t)=(t,t^2,\ldots,t^{2k})$. Let $L\ge1$ be a rational Lipschitz bound on the curve. Use every tuple $a=(a_1,\ldots,a_k)$ whose support is in $\mathcal S$. This parameter space is compact. It is the union of $S^k$ over $S\in\mathcal S$ by heredity, and taking these powers and then the union preserves Hausdorff approximations in the sup metric.

Let $A_a$ be the convex hull of its marked points and let $p_a$ be the affine functional with
$$
 p_a(v(t))=-\prod_{i=1}^k(t-a_i)^2 .
$$
Define $K$ inside the closed Euclidean ball centered at zero of radius $2k+2$ by all constraints
$$
 p_a(x)+\lambda\Phi_{A_a}(x)\le0.
$$
Choose a positive rational $\lambda$ with $\lambda L^{2k}<1$. At $v(t)$ the negative of the first term is at least $\min_i |t-a_i|^{2k}$ and the penalty before scaling is at most $L^{2k}$ times that quantity. This includes the entire curve, even unmarked points. In particular $K$ is full-dimensional by the Vandermonde determinant. Each constraint implies $p_a\le0$ with equality exactly on $A_a$, since the penalty is positive outside and $A_a$ is contained by convexity. Thus each required simplex is exposed.

At a boundary point some constraint is active, possibly the ball, by compactness of the parameters and continuity. Choose $x$ in the relative interior of a nonempty proper face $F$. If the ball is active then $F$ is a singleton by strict convexity. Otherwise choose an active tuple $a$. For each $y\ne x$ in $F$ extend the segment from $y$ beyond $x$ inside $F$. The active convex function has equality in the convexity inequality at an interior point of this segment, so is affine there. The strict midpoint property forces both endpoints into $A_a$. Thus every nonsingleton $F$ is contained in one listed simplex. It is a face of that simplex and therefore listed by heredity.

At an extreme point outside all listed simplices any supporting plane of an active constraint body there exposes the singleton in $K$. Indeed a second contact would contradict strict midpoint inequality, since points with strict inequality are interior to the constraint body. Such a supporting plane exists because an active point lies on the boundary of the constraint body. The defining function is strictly negative at a curve point away from the finite support, so it cannot have an interior local maximum of value zero (extend the segment from that negative point). The ball case is immediate. This proves (2).

**Effectivity.** The maximum constraint function is computable on the bounding ball by compact maximization. Distance to $A_a$ is a minimum over the standard simplex of coefficients. These formulas also work on a neighborhood where $t>0$. The complement of $K$ is effectively open. Points satisfying every inequality strictly are dense in $K$. Indeed average $2k+1$ distinct rational curve samples. For each tuple at least one sample is strict, and compactness makes strictness uniform at the average. Mix the average into any feasible point. Enumerate strict rational points and stop when their open balls of the requested radius together with the open complement cover a bounding box. This cover is semidecidable, giving the required finite nets.

**Finite complexes.** Assign distinct rational parameters to the vertices. Only one tuple per nonempty face is necessary here, repeating an entry to fill the tuple. For each tuple introduce a convex combination $y$ of its marked points, $r\ge\|x-y\|$, $u=-p_a(x)/\lambda\ge0$, and a shared $1\le t\le1+R^2-\|x\|^2$. Impose
$$
 r^{2k}\le u\,t^{2k-1}.
$$
These inequalities are equivalent after projection to the original constraints by taking nearest points and the largest $t$. For a power of two $N\ge2k$ less than $4k$, form a binary geometric-mean tree with leaves one $u$, $2k-1$ copies of $t$ and $N-2k$ copies of $r$. Require nonnegative internal variables with square at most the product of the two children and root at least $r$. This gives exactly the displayed condition by cancellation for $r>0$, and both tests hold for $r=0$. The inequality $z^2\le ab$ on nonnegative inputs is $\|(2z,a-b)\|\le a+b$. The same identity with a vector and $b=1$ handles the quadratic bound on $t$. This proves the stated lift with rational data.

## 5. Rational spectrahedra without auxiliary variables

**Theorem 2.** For every finite complex in Theorem 1 one can take a rational spectrahedron in the same sharp dimension, with a strictly feasible pencil of order linear in the number of faces for fixed $k$.

Keep the finite rational parameters and one tuple per face as above. Write $d=2k$, $E_a=\operatorname{aff} A_a$ and $Q_a(x)=x-\operatorname{proj}_{E_a}x$. This is rational affine by the Gram matrix formula on a basis of vertex differences. Replace each constraint inside the same ball by
$$
 p_a(x)+\lambda\|Q_a(x)\|^2/t(x)\le0 .
$$
Choose one additional rational curve parameter outside the marked set. A common sufficiently small positive rational $\lambda$ gives strict inequality on every marked point outside the corresponding face and on the additional point, since the affine term is strictly negative at each of these finitely many tests. The points of the face remain feasible for this constraint with equality. The extra point gives strict feasibility for the whole system.

The apparent enlargement from a simplex to its affine span adds no contact points. Indeed $p_a$ vanishes on $E_a$. For a face with at least two vertices, delete each vertex in turn. The affine inequality for the remaining face, restricted to $E_a$, is a strictly negative constant times the barycentric coordinate of the deleted vertex, bounded above by zero. Thus all barycentric coordinates are nonnegative. For a singleton the span is already the point. Hence $K\cap E_a=A_a$, and $p_a$ exposes exactly this simplex. The strict midpoint argument of §3 with exponent two and distance to the closed affine space applies verbatim. Any segment of contact must lie in that space and hence in the simplex. The boundary and singleton arguments of §4 now give the full face assertion.

Include the ball inequality by the pencil with diagonal blocks $R^2,I_d$ and off-diagonal column $x$. For each tuple include the block
$$
 \begin{pmatrix}
 -p_a(x)/\lambda & Q_a(x)^\top &0\\
 Q_a(x)&(1+R^2)I_d&I_d\otimes x^\top\\
 0&I_d\otimes x&I_{d^2}
 \end{pmatrix}\succeq0 .
$$
Successive Schur complements leave the middle block $t(x)I_d$ and then the required scalar inequality. Taking the direct sum proves the order bound and strict feasibility.

## 6. Vertex spaces of higher dimension

For compact $X\subseteq[0,1]^p$ the same equivalence holds with sufficient dimension $\binom{p+2k}{2k}-1$. Use the map of all nonconstant monomials through degree $2k$ and the polynomial $-\prod_{i=1}^k\|t-a_i\|^2$. The entire cube image affinely spans, by independence of the monomials. Any at most $k$ distinct points give affinely independent images by separating the points with a linear functional and using univariate interpolation. Use a ball large enough to enclose the cube image strictly and average any $k+1$ distinct rational samples for strict feasibility. All other arguments apply unchanged.

Thus for an abstract compact metrizable vertex space the two exact requirements for realization in some finite dimension are embeddability into some Euclidean space and Hausdorff closedness of the hereditary family. Necessity uses the given topological embedding and §2. The Hausdorff topology here is unchanged under a homeomorphism of compact spaces.

The proof is informal and independent of graph parameter realization theorems.
