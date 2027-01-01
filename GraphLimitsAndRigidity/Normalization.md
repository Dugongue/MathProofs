# Open basins of fractional limits in iterative graph normalization

For a finite simple graph $G=(V,E)$ and positive initial weights, iterate

$$
F_i(x)=h\left(\frac{x_i}{x_i+\sum_{j\sim i}x_j}\right).
$$

The same formula applies at nonnegative vectors with all denominators positive. A start is **exceptional** if its coordinates are positive and pairwise distinct and the iterates fail to converge to the indicator of a maximal independent set.

The first remark on page 4 of [*Distinct weights do not force iterative graph normalization to reach a maximal independent set*](https://hexagonmath.org/pdf/2612.09013v1) (Yufeng Liu, responsible person) asks whether the exceptional set always has Lebesgue measure zero. The answer is **no**, even with a continuously differentiable activation on a three-vertex path.

**Theorem.** There is a single $C^1$ activation $h$ of type (b) in [Guigues, Definition 2.3](https://arxiv.org/abs/2012.07764) with the following property on every finite simple graph. If every component is complete, there are no exceptional starts. Otherwise the exceptional set contains a nonempty open set of starts converging to one fractional fixed point.

In particular the exceptional set in the second case has Hausdorff dimension $|V|$ for this activation. The theorem makes no assertion that every activation has this behavior.

## The activation

On the path we want endpoint weights $L$ and middle weight $H=4L$. Their normalized values must then be $b=1/5$ and $c=2/3$. Set

$$
L=\frac{79}{400},\qquad H=\frac{79}{100},\qquad
D=\frac{201}{200}\frac{L}{b},\qquad d=\frac{13}{20}.
$$

We prescribe $h(b)=L$, $h(c)=H$ and slopes $D,d$ there. The remaining requirements are $h(0)=0$, $h(1/2)=1/2$, $h(1)=1$, strict convexity on the lower half and strict concavity on the upper half.

On $[1/2,c]$ and $[c,1]$ use, respectively,

$$
h(u)=H+d(u-c)-\frac{327}{50}(u-c)^2,\qquad
h(u)=H+d(u-c)-\frac{3}{50}(u-c)^2.
$$

These quadratics meet with derivative $d$, take the required endpoint values and have strictly decreasing derivative from $283/100$ at $1/2$ to $61/100$ at $1$.

On $[0,b]$ use $h(u)=L(u/b)^{201/200}$. To interpolate on $[b,1/2]$ put

$$
t=\frac{u-b}{1/2-b},\qquad
S=\frac{1/2-L}{1/2-b},\qquad
p=\frac{283/100-D}{S-D}.
$$

Since $D<S<283/100$, we have $p>1$. Use

$$
h(u)=L+(1/2-b)\left(Dt+(S-D)t^p\right).
$$

This reaches $1/2$ with derivative $283/100$. The derivative on the lower half increases strictly from zero through $D$ to that value. Thus $h$ is $C^1$, strictly increasing, maps $[0,1]$ onto itself and satisfies all the shape requirements.

## The path and its stability

For the path with endpoints $\ell,r$ and middle $m$, the vector with entries $L,H,L$ is fixed by construction. Use logarithmic coordinates on the positive weights. For a perturbation $v$ of the logarithms, differentiating the logarithms of the updated weights gives the linear map

$$
v'_\ell=\alpha(v_\ell-v_m),\qquad
v'_r=\alpha(v_r-v_m),\qquad
v'_m=\beta\left(v_m-\frac{v_\ell+v_r}{2}\right),
$$

where

$$
\alpha=\frac{b(1-b)D}{L}=\frac{201}{250},\qquad
\beta=\frac{c(1-c)d}{H}=\frac{130}{711}.
$$

Indeed the derivative of a normalized share $u$ with respect to its own log weight is $u(1-u)$. The negative of this quantity is split among its neighbors in proportion to their weights.

Common scaling gives eigenvalue zero, the endpoint difference gives $\alpha$, and the difference between the mean endpoint logarithm and the middle logarithm gives $\alpha+\beta$. All three are strictly less than one in modulus. The derivative in the original weights has the same eigenvalues by change of coordinates at a fixed point.

## Extension to arbitrary graphs

Choose any nonempty family of vertex-disjoint induced three-vertex paths with no edges between different paths. Write $P$ for their union of vertices. In the induced subgraph on $V\setminus N[P]$, where $N[P]$ includes $P$ and all its neighbors, choose any maximal independent set $I$. Assign the path weights above on each path, weight one on $I$ and zero elsewhere.

Every zero vertex has a positive neighbor by construction and maximality. The vertices of $I$ have only zero neighbors, and each path sees no other positive vertices. Thus all denominators are positive and the vector is fixed.

Order the coordinates by zero vertices, vertices of $I$, and paths. At a zero vertex the derivative row vanishes because $h'(0)=0$. At a vertex of $I$ the normalized share is identically one when its neighbors stay at zero, so only columns of zero vertices can contribute to its row. Each path couples only to itself and zero vertices. The derivative is therefore block lower triangular with zero diagonal blocks off the paths and the previously analyzed blocks on the paths.

Its spectral radius is less than one. To apply the local contraction argument even at boundary coordinates, extend $h$ beyond each endpoint by its tangent line. All denominators stay positive in a neighborhood of the fixed point. Some power of the derivative has Euclidean operator norm less than one, so the corresponding iterate of $F$ is a contraction on a sufficiently small closed ball centered at the fixed point. Continuity of the intervening iterates gives convergence of the entire orbit. The interior of this ball meets the positive orthant in a nonempty open set, and removing all coordinate equality hyperplanes leaves a nonempty open set. Those starts stay positive and converge to the fractional vector.

Every connected noncomplete graph contains an induced three-vertex path, obtained from the first three vertices of a shortest path between nonadjacent vertices. This proves the open-set assertion whenever some component is noncomplete.

For completeness, on a clique let $u$ be the normalized share of the unique winner and $v<u$ that of a rival. Then $v<1/2$. If $u\le 1/2$, strict convexity and $h(0)=0$ give $h(v)/v<h(u)/u$. If $u>1/2$, the same inequality follows from $h(v)<v$ and $h(u)>u$ for $u<1$. Each rival-to-winner ratio therefore decreases strictly. The ratios have limits, and $u$ tends to the reciprocal of one plus their sum. Any positive limiting ratio would still be strictly less than one, contradicting the strict decrease formula applied at the limiting shares by continuity. Thus the winner tends to one and every rival to zero. A singleton reaches one immediately. Applying this argument componentwise proves the clique assertion, also given by [Guigues, Theorem 4.1](https://arxiv.org/abs/2012.07764).

## Many distinct attracting limits

**Corollary.** For every $k\ge 1$ there is a connected graph on $3k+1$ vertices with at least $3^k-2^k$ different fractional fixed points, each attracting a nonempty open set of positive, pairwise distinct starts.

Join one universal vertex to $k$ otherwise disjoint three-vertex paths. On each path choose the fractional profile, the middle vertex alone at weight one, or both endpoints at weight one, setting the other entries to zero in the binary cases. Keep the universal vertex at zero and require at least one fractional choice. The binary choices form a maximal independent set in the residual graph of the construction above. The choices give distinct fixed points and excluding the all-binary choices gives the claimed count.
