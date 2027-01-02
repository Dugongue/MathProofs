# Volume comparison for point identifications and the Yamabe invariant of mixed hyperbolic sums

**Dependence on a preprint.** The comparison results below are consequences of Theorem 1.1 as stated in Stephen McCormick, [*On Volume-Decreasing Maps to Negatively Curved Manifolds*, Hexagon 2701.01610v1](https://hexagonmath.org/pdf/2701.01610v1). We use that smooth comparison theorem as an input. Its proof has not been independently verified here. Subject to that input, we obtain the additive formula asked for in §10.5 and a class of singular targets for the first question there.

For instance, if $M_i$ are arbitrary closed connected hyperbolic $n$-manifolds of curvature $-1$, $n\ge 3$, and $P$ is any closed connected $n$-manifold with Yamabe invariant $\sigma(P)\ge 0$, then for $r\ge 1$

$$
\sigma(M_1\mathbin{\#}\cdots\mathbin{\#}M_r\mathbin{\#}P)
=-n(n-1)\left(\sum_{i=1}^r\operatorname{Vol}(M_i)\right)^{2/n}.
$$

One may omit $P$. The summands may be nonorientable or mutually incommensurable. When $r\ge 2$ the supremum over conformal classes is unattained. Section 5 gives an exact formula with multiplicities for a further class of manifolds specified by fundamental group and fundamental class.

## 1. The singular target theorem

Let $X$ be a connected space obtained from finitely many complete connected Riemannian manifolds $M_i$ of positive dimensions with sectional curvature $K\le -1$ by identifying finitely many marked points in classes. A class can contain several points from a single manifold. Write $a_i:M_i\to X$ for the quotient maps. Give $X$ the induced length metric. Small balls at the identified points are unions of small convex balls glued at their centres. Thus $X$ is locally $\mathrm{CAT}(-1)$ by the point case of the Reshetnyak gluing theorem (Bridson and Haefliger, *Metric Spaces of Non-Positive Curvature*, Theorem II.11.1). This allows cycles of identifications.

Call a map locally smooth if near each source point it factors through a smooth map to a single $M_i$ followed by $a_i$. We can use arbitrarily small target charts for these lifts. Where two such lifts use distinct local branches, the map is locally constant. Hence the $n$-Jacobian $J_n f$ of a locally smooth map from an $n$-manifold is well defined and continuous. We put

$$
\mathcal V(f)=\int_N J_n f\,dV_g,\qquad
\mathcal V_{\min}(F)=\inf_{f\simeq F}\mathcal V(f)
$$

using locally smooth representatives and continuous homotopies. As usual $J_n f=\sqrt{\det(df^*df)}$ in a lift. The volume counts multiplicity by the area formula on the branches, bounds the normalized Hausdorff $n$-measure of the image, and is independent of the choice of $g$.

**Theorem.** Suppose $(N^n,g)$ is closed and connected, $n\ge 3$, and $R_g\ge -c$ with $c=n(n-1)$. For every continuous $F:N\to X$,

$$
\mathcal V_{\min}(F)\le \operatorname{Vol}_g(N).
$$

Equality holds exactly when $K_g=-1$ and $F\simeq a_i u$ for a totally geodesic isometric immersion $u:N\to M_i$ into a single piece. Then $a_i u$ attains the bound. In every other case there is a locally smooth representative with $J_n f<1$ everywhere.

The dimensions of the target pieces may differ from one another and from $n$. The proof uses one complete smooth comparison space for all the pieces together.

## 2. A smooth space above the quotient

We construct a complete connected Riemannian manifold $Y$ with $K_Y\le -1$ containing disjoint totally geodesic isometric copies of the $M_i$, called the cores. There are a locally smooth $1$-Lipschitz map $q:Y\to X$ and a continuous $j:X\to Y$ such that

$$
q|_{M_i}=a_i,\qquad qj\simeq\operatorname{id}_X,\qquad
\|dq\|<1\quad\text{off the cores}.
$$

Here the operator norm uses a local lift. The strict estimate is important for rigidity.

### Equalizing dimensions and creating curvature room

Take $D\ge\max\{n,\dim M_1,\ldots,\dim M_r\}$. Enlarge each piece to a complete $D$-manifold $(B,h)$ by iterating the operation

$$
(A,k)\longmapsto (\mathbb R\times A,ds^2+\cosh^2(s)k).
$$

Mixed sectional curvatures are $-1$, and horizontal ones are $(K_k-\sinh^2s)/\cosh^2s\le -1$. The curvature terms with just one vertical slot vanish, so these bounds give the bound on every plane. The zero slice is totally geodesic. Projection has norm at most $1/\cosh s$, so the composite projection $\pi:B\to M_i$ is strictly contracting in operator norm off the original copy. Mark the same points in that copy.

On $\mathbb R\times B$ use $dt^2+f(t)^2h$. Set $f=\cosh t$ up to $t=1$, then prescribe

$$
p=f'/f=\tanh t+(2-\tanh t)\beta(t),
$$

where $\beta$ is smooth, nondecreasing, zero up to $1$ and one from $2$ onwards. We have $p'+p^2\ge 1$. Indeed $p'\ge (1-\beta)\operatorname{sech}^2t$ and, for $t\ge 1$,

$$
p^2-\tanh^2t=\beta(2-\tanh t)(p+\tanh t)
\ge\beta\operatorname{sech}^2t.
$$

Thus $f''\ge f$, and $f'^2-f^2\ge-1$ by differentiation on $t\ge 1$. The mixed and horizontal curvatures $-f''/f$ and $(K_h-f'^2)/f^2$ are at most $-1$. The projection to $B$ has norm $1/f$, strictly below one off the zero slice. For $t\ge 2$, $f=C e^{2t}$ for some $C>0$.

### Projection and metric near marked points

Take relatively compact disjoint coordinate balls in $B$ centred at the marks, with coordinates $y$. In each ball modify the projection to $B$ to be

$$
(t,y)\longmapsto (1-\lambda(t)\phi(y))y.
$$

Here $\phi$ is a smooth cutoff supported in the ball, equal to one on a smaller ball, with values in $[0,1]$. The smooth step $\lambda$ rises from zero to one over a long interval far out in $t>2$. The horizontal derivatives in the fixed metric $h$ are bounded uniformly in $\lambda$, so their norms from the warped metric are bounded by $C_1/f$. The vertical derivative has norm at most $C_2|\lambda'|$. Taking the starting height and then the transition length large makes the sum less than one. This modified projection, followed by $\pi$, is constant over the smaller balls at all sufficiently large heights. The vertical line above each mark always maps to that mark.

In those constant regions arrange that the metric is exactly hyperbolic of curvature $-4$ on still smaller balls for all sufficiently large $t$. To do this, interpolate $h$ by a smooth path $h(s)$, $0\le s\le 1$, supported as a change inside the smaller balls, to a metric equal to the Euclidean coordinate metric near their centres. A convex combination using spatial cutoffs suffices. Use

$$
dt^2+f(t)^2 h_t,\qquad h_t=h\big(\eta((t-T)/L)\big)
$$

with $\eta$ a fixed smooth step from zero to one on $[0,1]$, $T$ beyond the projection transition and $L$ large. The projection estimate persists since the change is confined to regions of constancy.

For clarity, on the compact coordinate supports and $t\ge T$ the slice shape operator and its derivative satisfy

$$
S=2I+\tfrac12 h_t^{-1}\partial_t h_t=2I+O(L^{-1}),\qquad
\partial_t S=O(L^{-2}).
$$

The fixed smooth path of metrics has uniform inverse and derivative bounds on these supports. In slice orthonormal frames the intrinsic curvature tensor is $O(f^{-2})$ and $\nabla^{\rm slice}S=O(1/(fL))$. The Gauss equation therefore gives the tangential curvature tensor of curvature $-4$ up to $O(f^{-2}+L^{-1})$. Codazzi bounds the terms with one normal slot by $O(1/(fL))$, and the normal curvature operator is $-\partial_t S-S^2=-4I+O(L^{-1})$. This bounds every sectional curvature above by $-1$ for large $T,L$. Elsewhere the previous warped estimate applies. The resulting metric is complete by uniform domination of a positive multiple of $dt^2+h$.

### Gluing complete hyperplanes

In the Euclidean patches at $t>T+L$, put $z=1/(2f)$. The metric is

$$
\frac{dz^2+|dy|^2}{4z^2}.
$$

At each mark remove an open half-ball $|y|^2+z^2<\delta^2$, $z>0$. Its face is a complete totally geodesic hyperplane of curvature $-4$. Taking $\delta$ small gives room for a fixed positive width collar of the entire face in the constant-projection hyperbolic patch. Indeed a path of length at most $b$ from the face in this model has $z\le e^{2b}\delta$ and $|y|\le(1+2be^{2b})\delta$. These estimates also keep the collars disjoint.

For each identification class take a fresh copy of hyperbolic $(D+1)$-space of curvature $-4$ and cut out one such half-ball per mark in the class, at distinct boundary centres with disjoint collars. Glue its faces bijectively to the corresponding faces of the enlarged pieces by hyperplane isometries. Hyperbolic reflection gives a smooth metric across each seam. The truncated pieces remain connected, since a path crossing a removed half-ball can be rerouted along its connected boundary. The incidence pattern gives connectedness of $Y$.

The truncated pieces are complete for their intrinsic metrics, being closed regions with smooth boundary in complete manifolds. The seams have disjoint two-sided hyperbolic collars of uniform positive width. A Cauchy sequence staying a positive distance from the seams eventually has all short joining paths confined to one truncated piece. Otherwise a subsequence approaches a single seam, and sufficiently short joining paths for its tail lie in a closed subcollar strictly inside the full collar. Such a subcollar is complete by the hyperbolic normal coordinate formula. This proves completeness of $Y$.

Use the modified projections followed by $\pi$ and $a_i$ on the enlarged pieces. Map each new hyperbolic region constantly to the point of its class. These maps define $q$, constant on a neighbourhood of every seam. Its local differential bounds give the global Lipschitz bound by lengths of paths. The zero slices containing the cores are unchanged.

### A right inverse up to homotopy

Choose a point in each new region. From each mark on a core take a path vertically to its face and then inside the corresponding new region to the chosen point. The whole path maps by $q$ to the given identified point. Paths can be smooth with constant ends by reparametrization at the joins.

On each $M_i$ use its core inclusion outside small disjoint coordinate balls about the marks. On the outer half of each ball send radii smoothly into the core along the same rays, using a radius function equal to the original radius near the outer boundary and zero near the halfway radius. On the inner half run the chosen path from the mark to the chosen point as the radius decreases, constantly near both endpoints. These smooth maps on the pieces agree at the marks and descend to $j$. After applying $q$, the change on each ball just replaces the radius by a function vanishing on the inner half. Linear interpolation of radius functions fixes the centres, is smooth on each piece even near the centres, and descends to the desired homotopy.

## 3. Proof of comparison and rigidity

Apply McCormick's Theorem 1.1 to $jF:N\to Y$. It supplies a smooth representative $v$ with $\mathcal V(v)<\operatorname{Vol}_g(N)$ unless $K_g=-1$ and the class has a totally geodesic isometric immersion. In the latter case use such an immersion as $v$. In either case $f=qv$ is locally smooth, is homotopic to $F$, and satisfies $J_n f\le J_n v$. For an immersion as above, the inequality is strict on an open set if the image meets the complement of the cores. If the image stays in the cores, it lies in one by connectedness and closedness. The immersion is then totally geodesic and isometric into that piece as well.

Whenever $\mathcal V(f)<\operatorname{Vol}_g(N)$, choose a smooth function $w>J_n f$ with integral $\operatorname{Vol}_g(N)$ by uniform approximation followed by adding a constant. Moser's density argument gives a diffeomorphism $\psi$ isotopic to the identity with $\psi^*(w\,dV_g)=dV_g$. Indeed, solve $\operatorname{div} Z=1-w$ by the scalar Poisson equation and use the flow of $Z/(1-t+tw)$ for $0\le t\le 1$. This works without orientability and yields $J_n(f\psi)<1$ everywhere.

It remains to exclude shortcuts in $X$ for a class represented by $a_i u$ as in the theorem. Form the bipartite graph with vertices the pieces and the identification classes, and one edge per mark joining its piece to its class. Take the universal covering tree of this graph. At each piece vertex of the tree put a copy of its manifold, identifying marks incident to the same class vertex. The resulting space $\widehat X$ covers $X$ since the star at each vertex maps bijectively to the corresponding star downstairs. This covers even identifications of distinct points within one manifold.

Choose one copy of $M_i$. The map $a_i u$ lifts into it, and any homotopy to a locally smooth representative $f$ lifts starting there. Retract $\widehat X$ to that copy by collapsing each complementary branch of the tree to its single attaching point. On each local sheet this is either the identity in the copy or constant. Thus the lifted endpoint followed by retraction is a smooth map into $M_i$, homotopic to $u$ and of volume at most $\mathcal V(f)$. The equality clause of McCormick's smooth theorem applied to $u$ gives $\mathcal V(f)\ge \operatorname{Vol}_g(N)$. This proves the theorem.

The theorem extends to a locally finite collection, with finitely many marks per piece and finitely many points in each identification class. Indeed, compactness of $F(N)$ gives a finite cover by ordinary charts and small stars at identifications. Include all the pieces in these charts and stars and perform only the identifications at the star centres. In this finite quotient the image has the same chart and star neighbourhoods, so $F$ factors continuously through it. Use the connected component containing the image. The further quotient to $X$ preserves local sheet Jacobians and sends an immersion in a piece to the same type of map. The covering-tree argument for the reverse equality applies unchanged to the full graph.

## 4. Simultaneous degree bounds

Write $R_g^-=\max(0,-R_g)$ and

$$
L_c(N)=\left(\frac{\max(0,-\sigma(N))}{c}\right)^{n/2},
\qquad c=n(n-1).
$$

For arbitrary metrics $g$ and continuous $F$ as above,

$$
\int_N (R_g^-/c)^{n/2}\,dV_g
\ \ge\ L_c(N)
=\inf_{R_h\ge-c}\operatorname{Vol}_h(N)
\ \ge\ \mathcal V_{\min}(F).
$$

Indeed the Yamabe quotient and Hölder imply $\sigma(N)\ge Y([g])\ge-\|R_g^-\|_{n/2}$. Conversely take unit-volume Yamabe metrics with constant scalar curvature approaching $\sigma(N)$, rescaling negative constants to $-c$ and shrinking nonnegative ones arbitrarily. This gives the middle equality. The last inequality uses §1 for each such metric.

Now let $X=\bigvee_{i=1}^r M_i$ be a wedge of closed connected $n$-manifolds with $K\le-1$. Write $p_i$ for collapse to its $i$th piece. Put $b_i=|\deg(p_i F)|$ when both manifolds are oriented. In any case one may use $b_i\in\{0,1\}$ equal to the degree modulo two. Then

$$
L_c(N)\ \ge\ \mathcal V_{\min}(F)
\ \ge\ \sum_{i=1}^r b_i\operatorname{Vol}(M_i).
$$

Indeed $p_i f$ are smooth for each locally smooth $f$, and $\sum_i J_n(p_i f)=J_n f$ pointwise by choosing a local sheet. The ordinary degree bound, or counting preimages of regular values modulo two and applying the area formula, proves the assertion. A single map to the wedge is essential to this argument.

In fact the sum bound holds for **all closed $n$-dimensional pieces in a general point identification**, including cycles. In such a piece choose any point $y$ away from the marks. Define $d_i$ by mapping the fundamental class of $N$ via $F$ into

$$
H_n(X,X\setminus\{y\})\cong H_n(M_i,M_i\setminus\{y\})
$$

with integer coefficients and chosen orientations, or coefficients modulo two. This number is constant on the complement of the marks by transport of local orientations, since that complement in $M_i$ is connected. Take $b_i=|d_i|$ or its representative in $\{0,1\}$ as appropriate. For any locally smooth $f\simeq F$, the number is the signed count or parity of preimages at every regular value in that open piece. Sard's theorem and the area formula on the disjoint open preimages therefore give the same sum bound, regardless of the dimensions of the other pieces. Only finitely many pieces contribute for a compact source. For a wedge these local degrees recover the collapse degrees.

If $R_g\ge -c$ and $\operatorname{Vol}_g(N)$ equals the positive sum on the right, §1 forces $F$ to come from one piece. A nonzero local degree locates that piece among the closed $n$-dimensional ones. The immersion into it is a finite Riemannian covering since the dimensions agree and $N$ is compact. In particular that piece is hyperbolic, only its coefficient is nonzero, and the coefficient equals the sheet number. If $\sigma(N)<0$ and a conformal class realizes it, rescaling its Yamabe metric gives volume $L_c(N)$ at $R=-c$, so the same conclusion holds whenever the sum is $L_c(N)$.

For the connected sum in the introduction, take the pinch map to the wedge, collapsing $P$ if present. Each mod-two degree is one. Conversely $L_c$ is subadditive under connected sum by the small neck construction in [*The range of volume mass on each punctured manifold*, §§2–3](../GeometricInequalities/Volume.md). Indeed one can rescale near-minimizers to strict scalar inequality with arbitrarily small added volume, then join them with volume error tending to zero. The local construction works in any chosen coordinate frames regardless of orientability. Equivalently one can use the connected sum bound of Kobayashi. Each hyperbolic metric supplies its own upper bound and $L_c(P)=0$. This proves the formula and the nonattainment statement.

## 5. Exact costs from the fundamental class

Let $n\ge 5$ and let $N$ be closed, connected and oriented with **nonspin universal cover**. Suppose

$$
\pi=\pi_1 N\cong \pi_1 M_1*\cdots *\pi_1 M_r * G
$$

for closed oriented hyperbolic $n$-manifolds $M_i$. Assume $H_n(BG;\mathbb Z)=0$, as holds for a free group or a group with a classifying space of dimension below $n$. We can use the model

$$
B\pi=\bigvee_i M_i\ \vee\ BG
$$

since the hyperbolic pieces are aspherical and the universal cover of this wedge is a tree of contractible spaces joined at points. Let $u:N\to B\pi$ classify the universal cover using the chosen isomorphism, and write $u_*[N]=\sum_i d_i[M_i]$ in integral homology. Then

$$
\boxed{L_c(N)=\sum_i |d_i|\operatorname{Vol}(M_i).}
$$

When this sum is positive, $\sigma(N)$ is strictly negative and unattained. The conclusion requires no connected sum decomposition of $N$.

**Proof.** Compose $u$ with collapse of $BG$. Section 4 gives the lower bound. For the upper bound let $A$ consist of $|d_i|$ copies of each $M_i$, oriented according to the sign of $d_i$ and mapped by the inclusions into $B\pi$. In oriented bordism the difference $[N,u]-[A]$ maps to zero under

$$
\Omega_n^{SO}(B\pi)\longrightarrow H_n(B\pi;\mathbb Z).
$$

By the Jung–Stolz kernel result as stated in [Botvinnik and Rosenberg, *The Yamabe invariant for non-simply connected manifolds*, proof of Theorem 2.7, case 2](https://arxiv.org/pdf/math/0104186), this difference has a representative $Q\to B\pi$ carrying positive scalar curvature. Thus $N$ is oriented bordant over $B\pi$ to $A\sqcup Q$. We may insert a constant round sphere if the representative is empty and connect the components by ordinary connected sums, which preserve the bordism class by the trace of the connecting handles. The maps extend over those handles using paths in $B\pi$. The resulting connected representative $Z$ satisfies

$$
L_c(Z)\le\sum_i |d_i|\operatorname{Vol}(M_i)
$$

by subadditivity.

For the surgery step take $B=BSO\times B\pi$ with the stable normal structure given by the first projection. The normal map $N\to B$ is a $2$-equivalence. It induces the specified isomorphism on $\pi_1$. On the simply connected universal cover nonzero $w_2$ pairs nontrivially with a spherical class, by universal coefficients and the Hurewicz isomorphism. The oriented stable normal bundle has the same $w_2$ as the tangent bundle, so $\pi_2(N)\to\pi_2(B)=\mathbb Z/2$ is onto. The bordism surgery argument in [Botvinnik and Rosenberg, proof of Theorem 2.6](https://arxiv.org/pdf/math/0104186) therefore produces $N$ from $Z$ by surgeries in codimension at least three. Each can only decrease or preserve $L_c$, by [Petean and Yun, Corollary 1](https://arxiv.org/pdf/math/9808052) for nonpositive Yamabe invariant and the Gromov–Lawson positive scalar curvature surgery theorem otherwise. This proves the formula. In the positive-cost case attainment would force a hyperbolic metric by §4, impossible since its universal cover would be contractible and hence spin.

The same proof works if the $H_n(BG;\mathbb Z)$ component of $u_*[N]$ is a sum of images of fundamental classes of closed oriented manifolds with nonnegative Yamabe invariant. Include these representatives in $A$. For example $G$ may be free abelian of arbitrary finite rank since the integral homology of a torus is generated by coordinate subtori.

**Spin version.** Suppose instead that $N$ and the $M_i$ carry spin structures and use the same wedge model. Define $d_i$ by projecting $u_*[N]$ onto the hyperbolic factors. A sufficient condition for the boxed formula is that in connective real $K$-homology

$$
u_*[N]_{ko}-\sum_i d_i(a_i)_*[M_i]_{ko}
$$

is a sum of images of spin fundamental classes of closed spin $n$-manifolds with nonnegative Yamabe invariant. Here $a_i$ are the wedge inclusions. Include those representatives in $A$ and use the kernel of $\Omega_n^{\rm Spin}(B\pi)\to ko_n(B\pi)$ from the same proof of Theorem 2.7, case 1. Now $B=B{\rm Spin}\times B\pi$ has $\pi_2(B)=0$, so the $2$-equivalence holds automatically. All volume estimates are unchanged. The rigidity criterion of §4 still applies, in particular ruling out attainment for two nonzero degrees.

