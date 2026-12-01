# Two exact results for periodic crystal geometry

## 1. Higher-order point packing limits

Widdowson and Kurlin's Conjecture 5.5 asks whether the ratio $a(h,k)/(h!k)^{1/(hn)}$ converges for each fixed order $h\geq 2$ for any periodic point set in $\mathbb R^n$. Here $a(h,k)$ is the motif-weighted average of the $k$-th entries of the higher-order pointwise distance distribution in their Definition 3.1. We prove the conjecture for all nonempty full-rank periodic point sets. The limit is positive, depends on the crystal only through its point density, and has a bounded additive error before normalization. [Widdowson and Kurlin, *Higher-order, generically complete, continuous, and polynomial-time invariants of crystalline materials*, Definition 3.1, Theorem 5.1 and Conjecture 5.5](https://doi.org/10.1007/s40314-026-03905-z)

Write $S=M+\Lambda\subset\mathbb R^n$, with $\Lambda$ a full-rank lattice and $M$ a nonempty finite set of distinct coset representatives. Its point density is $\rho=|M|/\det\Lambda$, where $\det\Lambda$ is the positive covolume. For $p\in S$, let $q_p(k)=a(p;h,k)$ be the $k$-th smallest average pairwise distance among configurations consisting of $p$ and an unordered set of $h$ distinct points of $S\setminus\{p\}$. Equal values retain their multiplicities. Let $d=nh$, set $x_0=0$, and define the norm and its unit-ball volume by

$$
F_{n,h}(x_1,\ldots,x_h)=\frac{2}{h(h+1)}
  \sum_{0\leq i<j\leq h}\|x_i-x_j\|_2,
\qquad
V_{n,h}=\operatorname{vol}_d\{x:F_{n,h}(x)\leq 1\}.
$$

The triangle inequality follows by summing the Euclidean triangle inequalities, and the summands $\|x_i\|_2$ force positive definiteness. In particular the ball is compact and has nonzero volume.

**Theorem 1.** For fixed $S,n,h$, uniformly for $p\in S$,

$$
q_p(k)=\rho^{-1/n}V_{n,h}^{-1/(nh)}(h!k)^{1/(nh)}+O_{S,n,h}(1).
$$

Consequently $a(h,k)/(h!k)^{1/(nh)}$ converges to $\rho^{-1/n}V_{n,h}^{-1/(nh)}$, with error $O_{S,n,h}(k^{-1/(nh)})$. The conclusion holds at $h=1$ as well and agrees with the original point packing coefficient.

**Proof.** Let $D_T=\{x:F_{n,h}(x)\leq T\}$. The ordered configurations before imposing distinctness are the points of $(S-p)^h$ in $D_T$. This is the intersection of $D_T$ with the disjoint union of $|M|^h$ translates of $\Lambda^h$. Let $P$ be a half-open bounded fundamental parallelepiped of $\Lambda^h$ containing $0$ and let $C=\sup_{x\in P} F_{n,h}(x)$. For a translate $\Gamma$ of $\Lambda^h$, the cells $y+P$ with $y\in \Gamma\cap D_T$ form a disjoint union contained in $D_{T+C}$. For $T\geq C$ this union contains $D_{T-C}$, because the lattice anchor $y$ of the cell containing any $x$ satisfies $F_{n,h}(y)\leq F_{n,h}(x)+C$. It follows that

$$
\frac{V_{n,h}(T-C)^d}{(\det\Lambda)^h}
\leq |\Gamma\cap D_T|
\leq \frac{V_{n,h}(T+C)^d}{(\det\Lambda)^h}.
$$

Summing yields an ordered count $\rho^h V_{n,h} T^d+O(T^{d-1})$. Every point of $D_T$ has each coordinate vector in a Euclidean ball of radius $h(h+1)T/2$ because its distance to the origin is one summand in the norm. In any translate of $S$, this ball contains $O((1+T)^n)$ choices, by the same fundamental-cell bound in dimension $n$. Imposing either $x_i=0$ or $x_i=x_j$ therefore leaves $O((1+T)^{n(h-1)})$ ordered choices. There are finitely many such forbidden relations. Their union has at most this order, which is $O(T^{d-1})$ for $T\geq 1$. After removing those configurations the permutation group on $h$ labels acts freely with orbits of size $h!$. Each orbit is exactly one of the unordered configurations in Definition 3.1. Thus the counting function with all ties retained is

$$
N_p(T)=\frac{\rho^hV_{n,h}}{h!}T^d+O(T^{d-1}).
$$

All constants are independent of the coset shifts, in particular of $p$. To invert the count, put $A=\rho^hV_{n,h}/h!$ and $t=(k/A)^{1/d}$. For a sufficiently large constant $K$, the error bound gives $N_p(t-K)<k\leq N_p(t+K)$ for all sufficiently large $k$, because the shifts in the leading term are $\mp A d K t^{d-1}+O(t^{d-2})$. When $d=1$ the same inequalities follow from the bounded error and the exact linear shift. The inequalities put $q_p(k)$ between these two radii, including at ties. Averaging over $p\in M$ proves the column-average assertion. At $h=1$, $F_{n,1}$ is Euclidean length, so $V_{n,1}$ is the ordinary unit-ball volume. $\square$

**Explicit coefficients.** If $h=2$, write $\kappa_n$ for the volume of the Euclidean unit ball of $\mathbb R^n$. For $r=\|x_1\|_2\leq 3/2$, the fiber in $x_2$ of $F_{n,2}\leq 1$ is an ellipsoid with foci $0,x_1$, longitudinal semiaxis $(3-r)/2$ and the other $n-1$ semiaxes $\sqrt{9-6r}/2$. The fiber is empty for $r>3/2$. Radial integration, substituting $r=3t/2$, gives

$$
\begin{aligned}
V_{n,2}
&=n\kappa_n^2(3/2)^{2n}
  \int_0^1 t^{n-1}(1-t)^{(n-1)/2}(1-t/2)\,dt \\
&= n\kappa_n^2(3/2)^{2n}
  \frac{2n+1}{3n+1}\,\mathrm B(n,(n+1)/2).
\end{aligned}
$$

Here $\mathrm B$ is the beta integral, and the second line uses $\mathrm B(a+1,b)=a\mathrm B(a,b)/(a+b)$. In particular $V_{2,2}=27\pi^2/14$ and $V_{3,2}=567\pi^2/160$.

If $n=1$, the hyperplanes $x_i=x_j$ including $x_0=0$ decompose $\mathbb R^h$ into $(h+1)!$ coordinate-order chambers with disjoint interiors. In each chamber let $g_i$ be the gap between positions $i$ and $i+1$ of the sorted $h+1$ numbers, for $i=1,\ldots,h$. The inverse linear transformation adds or subtracts consecutive gaps from the fixed coordinate $0$, so its determinant has absolute value $1$. The unnormalized sum of pair distances is $\sum_i i(h+1-i)g_i$. Let $H=h(h+1)/2$. The unit-ball region in the chamber is the weighted simplex $\sum_i i(h+1-i)g_i\leq H$, $g_i\geq 0$, of volume $H^h/(h!^3)$. Consequently $V_{1,h}=(h+1)H^h/(h!)^2$.

## 2. Exact computation of the rotational Voronoi metrics

Bright, Cooper, and Kurlin identify exact optimization over rotations for two Voronoi-cell lattice metrics as an open computation, with the original method using finitely sampled angles. The following result computes the precise quantities of Mosca and Kurlin. In particular, the two directed terms are optimized separately, as in their equations (3)–(6). [Bright, Cooper, and Kurlin, *Geographic style maps for two-dimensional lattices*, §2](https://journals.iucr.org/a/issues/2023/01/00/uv5012/index.html) · [Mosca and Kurlin, *Voronoi-based similarity distances between arbitrary crystal lattices*, §§4.3–4.4](https://kurlin.org/projects/lattice-geometry/Voronoi-based-metrics.pdf)

For centered full-dimensional convex polytopes $P,Q\subset\mathbb R^n$ with the origin in their interiors, let

$$
\begin{aligned}
\delta(P,Q)&=\min_{R\in SO(n)}\min\{ r\geq0: RP\subset Q+r B_2\},\\
\sigma(P,Q)&=\min_{R\in SO(n)}\min\{ s>0: RP\subset s Q\}.
\end{aligned}
$$

For lattice Voronoi cells, the metrics in question are $\max(\delta(P,Q),\delta(Q,P))$ and $\log\max(\sigma(P,Q),\sigma(Q,P))$.

**Theorem 2.** In fixed dimension and for a rational basis of each full-rank lattice, there is a deterministic polynomial-bit-time algorithm returning each of the directed quantities above by an exact real-algebraic representation, together with optimizing rotations. The logarithmic distance is represented exactly as the logarithm of a positive real algebraic number. For rational polygons one may instead use only operations on univariate polynomials of degree at most four. In that case $\delta(P,Q)^2$ has algebraic degree at most four over $\mathbb Q$, and $\sigma(P,Q)$ has degree at most two.

**Extracting the Voronoi data.** For $\Lambda=B\mathbb Z^n$, choose one shortest vector $w$ from each nonzero class in $\Lambda/2\Lambda$. The inequalities $2x\cdot w\leq \|w\|_2^2$ for these vectors and their negatives define the cell. To prove this, it suffices to show the omitted lattice-vector inequalities follow. For any nonzero lattice vector $v$ outside the selected list, take the chosen shortest $w$ in its class, or $w=0$ in the zero class. Put $u=(v+w)/2$ and $z=(v-w)/2$. Both lie in the lattice and are strictly shorter than $v$. Indeed $\|w\|_2\leq\|v\|_2$ and equality in the triangle bound for either sum would force $v=\pm w$. The two inequalities for $u,z$ imply

$$
2x\cdot v\leq \|u\|_2^2+\|z\|_2^2
 =\tfrac12(\|v\|_2^2+\|w\|_2^2)\leq \|v\|_2^2.
$$

Induction on the finite set of lattice-vector lengths up to $\|v\|_2$ proves the claim. Each parity minimizer is obtained by an exact closest vector query in $2\Lambda$, whose dimension is fixed. Scaling all rational data by a common denominator reduces to integer data. There are only $2^n-1$ queries, and known exact deterministic closest vector algorithms have polynomial bit time for fixed $n$. The chosen vectors have polynomial bit length because their norms are bounded by those of the original basis-parity representatives. The vertices of the bounded cell are found by enumerating $n$ independent tight facet inequalities and testing their solution against the whole list. The count of facets and vertices here is bounded solely in terms of $n$. [Micciancio and Voulgaris, *A Deterministic Single Exponential Time Algorithm for Most Lattice Problems based on Voronoi Cell Computations*](https://cseweb.ucsd.edu/~pvoulgar/files/voronoi_full.pdf)

**Exact rotation optimization.** Let $p_1,\ldots,p_m$ be the vertices of $P$ and $Q=\{y: c_j\cdot y\leq b_j,\ j=1,\ldots,\ell\}$, with every $b_j>0$. Because $Q+rB_2$ is convex, the squared offset feasibility relation is

$$
\begin{gathered}
 R^\top R=I,\quad \det R=1,\quad t\geq 0,\\
 \exists y_1,\ldots,y_m\quad
 c_j\cdot y_i\leq b_j\ (\text{all }i,j),\qquad
 \|Rp_i-y_i\|_2^2\leq t\ (\text{all }i).
\end{gathered}
$$

Projecting to $t$ gives a closed ray with least value $\delta(P,Q)^2$. Attainment follows because the distance to $Q$ is continuous and $SO(n)$ is compact. For $\sigma$, use the same rotation conditions, $s>0$, and $c_j\cdot Rp_i\leq s b_j$ for all $i,j$. Again the ray starts at a positive attained minimum, because $P$ contains a positive-radius ball and $Q$ is bounded. The equations have fixed dimensions and degrees after extracting the lattice cells. Real quantifier elimination, univariate root isolation and exact sample extraction compute each endpoint and an attaining $R$ in polynomial bit time for fixed $n$. Reverse the roles of $P,Q$ to obtain the two directed terms for each published distance. One may also use $O(n)$ by dropping the determinant constraint if reflections are desired, with the same bounds. [Basu, Pollack, and Roy, *Algorithms in Real Algebraic Geometry*, Chapters 12–14](https://link.springer.com/book/10.1007/978-3-662-05355-3)

**Planar degree bounds.** Write a rotation using $(c,s)$ on the unit circle and parametrize that circle by

$$
c=\frac{1-u^2}{1+u^2},\qquad s=\frac{2u}{1+u^2},
$$

with the missing point $(-1,0)$ handled separately. For a transformed vertex $x=Rp_i$ and a boundary segment $[a,b]$ of $Q$, let $v=b-a$, $L=v\cdot v>0$, and $\tau=v\cdot(x-a)$. The squared distance from $x$ to this segment is $\|x-a\|^2$ if $\tau\leq 0$, $\|x-b\|^2$ if $\tau\geq L$, and $\|x-a\|^2-\tau^2/L$ otherwise. If $x$ lies in $Q$, its squared distance to $Q$ is zero. If it lies outside, its squared distance is the minimum over boundary segments because a closest point cannot be in the interior. The squared directed offset for a fixed rotation is the maximum of these squared distances over the finitely many vertices of $P$.

Facet membership and projection-regime comparisons are linear in $(c,s)$. Every squared feature-distance formula is a polynomial of degree at most two in $(c,s)$. On substitution, these feature formulas have the common denominator $(1+u^2)^2$ and numerators of degree at most four. Include the zero formula for vertices inside $Q$. Isolate all real roots of nonzero difference polynomials among the numerators and all nonzero projected facet or projection-regime comparisons. On each open interval left after these cuts the segment and polygon membership comparisons have fixed signs, so the max–min objective is one of the feature formulas. For every possible numerator $N(u)$ add the roots of the derivative numerator

$$
(1+u^2)N'(u)-4uN(u).
$$

Its degree is at most four because the coefficient of $u^5$ cancels. On each refined open interval the objective is constant or strictly monotone. Therefore it suffices to compare the objective at the algebraic cuts, one rational sample in each open interval, and the missing circle point. The amount of work is polynomial in the polygon data since there are polynomially many such univariate polynomials. Every candidate objective value is a rational function of a number of degree at most four. The smallest value has that bound as well.

For scaling, the objective of a fixed rotation is $\max_{i,j}(c_j\cdot Rp_i)/b_j$. Each branch is linear in $(c,s)$. The same difference and derivative cutting argument uses denominator $1+u^2$ and polynomials of degree at most two. This proves the planar bounds and gives an explicit finite search over exact candidates. $\square$

Both proofs are mathematical arguments in prose. The first proves convergence of the higher-order distance statistic, and leaves the separate reconstruction Conjecture 3.5 open.
