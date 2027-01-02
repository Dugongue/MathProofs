# Local Euclidean dimensions with variable degree and no exact tests

We study graphically local dimension reduction as in [Jain and Tu, Questions 3.7 and 3.8](https://arxiv.org/abs/2608.15779), and the common frame problem of [NuShen, *Boundary Domains III*](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/III/paper.pdf), abbreviated BD III. All tests in the additive and metric problems below have the same tolerance, including the tests connecting copies. There are no hard groups.

We prove a bounded-aspect lower bound already at degree three, a transition at aspect excess of order inverse degree for exact realizability, and sharp frame bounds when degree, width and tolerance vary together. Three ingredients are a simultaneous test on many orthogonal directions, a fourth moment estimate for the errors, and a degree-three construction that transports a direction while keeping all input points separated.

## 1. Results

Let $3\le\Delta\le n-1$ and $0\le\varepsilon\le1$. Use $1/0=\infty$. On a simple test graph with $n$ vertices and maximum degree at most $\Delta$, start with real or complex orthonormal frames $X_v$ of given widths from 1 to $r$. Find same-width frames $Y_v$ in one space of dimension $m$. Write $G$ for the worst minimum $m$ under the edge conditions

$$
 \|Y_u^*Y_v-X_u^*X_v\|_{\rm op}\le\varepsilon.
$$

Write $P$ for the analogous cost requiring $Y_u^*Y_v=\theta_{uv} X_u^*X_v$ with $\theta_{uv}\in[1-\varepsilon,1]$. This second requirement keeps zero blocks exactly zero. In both cases take the worst over all test graphs and inputs. Put

$$
 L=\min\{\sqrt{n\Delta},\Delta/\varepsilon\},\qquad
 J=\min\{L,\varepsilon^{-2}\}.
$$

**Theorem A.** With absolute constants in either field,
$$
 P\asymp r L,\qquad
 r J\lesssim G\lesssim \min\{r L,(r+\log(2\Delta))/\varepsilon^2\}.
$$
Consequently $G\asymp r J$ whenever $r\ge\log(2\Delta)$, $\varepsilon\Delta\le1$, or $\sqrt{n\Delta}\le\varepsilon^{-2}$. The lower examples need only zero and identity targets. The case of narrow frames outside these ranges can still have a logarithmic gap.

For metrics let $M_\Phi$ denote the worst minimum real dimension when **all** distinct input distances lie in $[1,\Phi]$, and each tested distance $a$ must become a distance in $[a,(1+\varepsilon)a]$. Translations are free. A common rescaling gives the same question for distortion at most $1+\varepsilon$.

**Theorem B.** For every fixed $\Phi>1$ and all $\Delta$ above a constant depending only on $\Phi$,
$$
 J\lesssim_\Phi M_\Phi\lesssim_\Phi \min\{L,\log(2\Delta)/\varepsilon^2\}.
$$
The lower bound is witnessed on at most $n$ points and remains true at exactly $n$. For $\Phi\ge 160$ the degree threshold can be taken to be **three**. In particular at degree three and this fixed aspect bound the answer is
$$
 M_\Phi \asymp_\Phi \min\{\sqrt n,1/\varepsilon\}.
$$
At degree two a path or cycle is realizable exactly in the plane. For a cycle the longest length does not exceed the sum of the others, so a polygon exists. Components may be superimposed.

**Theorem C.** Let $\delta=(\Phi^2-1)/(\Phi^2+1)$. At zero tolerance, if $\Delta\delta\le1/2$ then $M_\Phi\asymp\Delta$ with absolute constants. In fact any assignment of edge lengths in this interval is realizable in dimension $3(\Delta+1)$, without assuming an original realization. For $\Delta\delta\ge 200$, the exact cost grows without bound with $n$ for every such fixed $\Phi,\Delta$. More precisely it has order $\sqrt{n\Delta}$ with constants allowed to depend on $\Phi$. Thus as $\Phi$ decreases to one, the critical degree for unbounded exact dimension is of order $1/(\Phi-1)$.

BD III, Theorem 2.1 treats fixed degree and allows components of exact tests in the hard instances. Its Theorems 3.1 and 9.1 and Corollary 5.2 provide several of the upper bounds here. The unbounded-aspect degree-three obstruction of Jain and Tu concerns a different regime. We make no claim about the precise transition constant in Theorem C.

## 2. Upper bounds

The exact completion bound in BD III, Corollary 5.2 gives $O(r\sqrt{n\Delta})$ for frames and $O(\sqrt{n\Delta})$ for distances. It comes from bounding the rank of an extreme positive semidefinite completion by the square root of twice the number of real affine constraints. For frames the load in BD III, Theorem 3.1 is at most $r(\Delta+1)$, giving the other bound in $r L$ by proportional shrinkage. The metric upper estimate follows by combining the exact bound with BD III, Theorem 9.1.

Here is the passage from scalar local maps to the logarithmic bound for frames. For every edge take a $1/4$-net of the unit sphere of the joint span of its two frames. Over the complex numbers take the underlying real sphere. The cardinality is at most $9^{4r}$ by packing disjoint balls of radius $1/8$ around a maximal separated set. For each direction replace its edge by a separate path of length two with that direction on both links. The resulting graph is simple with maximum degree at most $2\Delta 9^{4r}$.

Apply BD III, Lemma 9.2 on the resulting graph, in the real ambient input space, with target dimension $m$. Restrict to the original vertices. On each original edge the two maps differ in Frobenius norm by at most $a=C\sqrt{(r+\log(2\Delta))/m}$, by the triangle inequality. Each preserves the length of each net point to additive error at most $a$. Assume $a$ is smaller than a sufficiently small absolute constant. On the joint span, the quadratic error has norm at most $6a$. Indeed the absolute error of squared lengths is at most $3a$ on the net, and replacing a maximizing unit vector by a net point costs at most half the norm of the quadratic error. In the complex case replace a real map $S$ by the complex-linear map
$$
 x\longmapsto (Sx-\mathrm i S(\mathrm i x))/\sqrt2.
$$
Its squared norm on a vector is the average of the two real squared norms, so the same bound holds, and operator norm differences on an edge are at most $a$. Write $T_v$ for the resulting maps in either field.

Put $Z_v=T_v X_v$. At any nonisolated vertex $Z_v^* Z_v$ differs from the identity by at most $6a$ in operator norm. Replace $Z_v$ by its polar frame, changing it by $O(a)$ by the singular value formula. On each edge $Z_u^* Z_v$ differs from $X_u^*X_v$ by $O(a)$, since one can first replace $T_v$ by $T_u$ and then use the quadratic estimate on the joint span. These bounds persist after the polar replacements. Isolates are arbitrary. Taking $m=\lceil C'(r+\log(2\Delta))/\varepsilon^2\rceil$ for large enough $C'$ proves the assertion for positive tolerance.

## 3. A fourth moment inequality on copies

For each number $h\ge1$ of copies fix a simple graph $T$ of degree at most 20 with scalar Poincaré constant at most 4000 as in BD III, Lemmas 6.1 and 6.2. Thus
$$
 \sum_j\|D_j-\overline D\|_F^2\le C\sum_{j\ell\in T}\|D_j-D_\ell\|_F^2
$$
for any same-size real or complex matrices, by summing the scalar inequalities. Write $\|X\|_4^4=\operatorname{Tr}(X^*X)^2$, meaning the trace of the matrix square. We will also use
$$
 \sum_j\|D_j-\overline D\|_4^4\lesssim\sum_{j\ell\in T}\|D_j-D_\ell\|_4^4. \tag{1}
$$

To see this put $E_j=D_j-\overline D$, $A_j=E_j^*E_j$, $V=\sum_j\|A_j\|_F^2$ and $W=\sum_{j\ell\in T}\|E_j-E_\ell\|_4^4$. Applying the first inequality to $E_j x$ for every $x$ gives
$$
 0\le\sum_j A_j\le C\sum_{j\ell\in T}(E_j-E_\ell)^*(E_j-E_\ell).
$$
Monotonicity of the Frobenius norm on positive matrices and Cauchy–Schwarz give $h\|\overline A\|_F^2\lesssim W$ since $|T|\le10h$. Also
$$
 \|A_j-A_\ell\|_F\le(\|E_j\|_4+\|E_\ell\|_4)\|E_j-E_\ell\|_4
$$
by expansion and trace Cauchy–Schwarz. Applying the first inequality to $A_j$ and using Cauchy–Schwarz on edges gives $V\lesssim W+\sqrt{VW}$, proving (1).

## 4. Testing many directions per group

Fix $k\ge2$ and $b\ge1$. Use vertices $(i,j,a)$ with $i,j$ distinct in $[k]$ and $a\in[b]$. At each place the standard $r$-frame of coordinate space $(i,a)$, mutually orthogonal for different $(i,a)$. Group the $b$ vertices at $(i,j)$ into a port. Test all pairs within each port. Test every pair across ports $(i,j),(j,i)$, with zero targets. For each $i$ connect its $k-1$ ports by a copy of $T$ from §3, testing every pair across connected ports. The targets there form the $br$-dimensional identity as an array of blocks. Degree is at most $22b-1$.

Suppose identity blocks have operator error at most $\alpha$ and zero blocks at most $\beta$, where $0\le\beta\le\alpha$ and $\alpha$ is below a sufficiently small absolute constant. Then
$$
 m\gtrsim\frac{kbr}{1+k(\alpha+b\beta^2)} . \tag{2}
$$
Denote the concatenated output frames at a port by $F_{ij}$, of width $R=br$. For each $i$ put $Q_i=\operatorname{mean}_{j\ne i} F_{ij}$ and $E_{ij}=F_{ij}-Q_i$. Within one port,
$$
 \|F_{ij}^*F_{ij}-I\|_F^2\le R b\beta^2,\qquad
 \|F_{ij}\|_F^2=R,\qquad
 \|F_{ij}\|_4^4\le R(1+b\beta^2).
$$
For $D=F_{ij}-F_{i\ell}$ on a copy edge, $\|D\|_F^2\le2R\alpha$. Its matrix $D^*D$ has diagonal blocks of operator norm at most $2\alpha$ and off-diagonal blocks of norm at most $4\beta$. Consequently $\|D\|_4^4\le 16 R(\alpha^2+b\beta^2)$. Applying §3 gives
$$
 \sum_{j\ne i}\|E_{ij}\|_F^2\lesssim kR\alpha,\qquad
 \sum_{j\ne i}\|E_{ij}\|_4^4\lesssim kR(\alpha^2+b\beta^2). \tag{3}
$$
Finally $\|F_{ij}^* F_{ji}\|_F^2\le R b\beta^2$.

By variance and smallness of $\alpha$, $\|Q_i\|_F^2\ge R/2$. By convexity $\|Q_i\|_4^4\le R(1+b\beta^2)$. Write $Q_i=F_{ij}-E_{ij}$ and $Q_j=F_{ji}-E_{ji}$. For two errors use
$$
 \|E_{ij}^*E_{ji}\|_F^2\le(\|E_{ij}\|_4^4+\|E_{ji}\|_4^4)/2 .
$$
For one error, let $\Pi$ project onto the range of $F=F_{ji}$. By singular values $\|FF^*-\Pi\|_F^2\le Rb\beta^2$, even if $F$ has a kernel. Thus
$$
 \|E_{ij}^*F\|_F^2\le\|E_{ij}\|_F^2+
 \tfrac12(\|E_{ij}\|_4^4+R b\beta^2).
$$
Interchange the labels for the other term. Squaring the four-term expansion and summing using (3) gives
$$
 \sum_{i\ne j}\|Q_i^* Q_j\|_F^2\lesssim k^2 R(\alpha+b\beta^2).
$$
For $S=\sum_i Q_iQ_i^*$ we have $\operatorname{Tr}S\ge kR/2$ and $\operatorname{Tr}(S^2)\lesssim kR[1+k(\alpha+b\beta^2)]$. Trace Cauchy–Schwarz proves (2). This step avoids charging the identity error separately for each of the $b$ letters at the opposite port.

For $\Delta\ge21$ take $b=\lfloor(\Delta+1)/22\rfloor$ and the largest $k$ with $k(k-1)b\le n$. Add isolated vertices as necessary. Then $k\ge2$, $b\asymp\Delta$, $kb\asymp\sqrt{n\Delta}$. Taking $(\alpha,\beta)=(\varepsilon,\varepsilon)$ or $(\varepsilon,0)$ proves both lower bounds for small $\varepsilon$. Above the fixed small threshold, the additive bound follows from one width-$r$ frame, and the proportional bound follows from a clique of $\Delta+1$ mutually orthogonal width-$r$ frames.

For $3\le\Delta<21$ take the $b=1$ graph and split each vertex into a cycle of 21 copies of its frame. Give every incident edge a different copy, and test consecutive copies against the identity. Any output has frames at two such copies differing by $O(\sqrt{\varepsilon})$ in operator norm, by the path bound and $(U-V)^*(U-V)=2I-U^*V-V^*U$. In cluster $i$, retain the frames $F_{ij}$ participating in the outside pair tests. Their differences on $T$ edges have squared Frobenius norm $O(r\varepsilon)$ by the same bound, while $\|F_{ij}^*F_{ji}\|_F^2\le r\varepsilon^2$. Subtract the means as above. The squared errors sum to $O(kr\varepsilon)$ per cluster, so the means have squared Frobenius norm at least $r/2$ for small $\varepsilon$. Their operator norms are at most one. Expanding
$$
 Q_i^*Q_j=(Q_i-F_{ij})^*Q_j+F_{ij}^*(Q_j-F_{ji})+F_{ij}^*F_{ji}
$$
and summing gives $m\gtrsim kr/(1+k\varepsilon)$. Take the largest $k$ with $21k(k-1)\le n$, handling smaller $n$ by one frame. This proves Theorem A.

## 5. Distances with all tests soft

Set $\gamma=\min(1,\Phi^2-1)$ and $p=1+\lceil1/\gamma\rceil$. For $r=1$ replace each vertex carrying $u_v$ by $2p$ points using BD III, Lemma 7.1,
$$
 x_{v,\sigma,j}=\sigma\sqrt\gamma\, u_v/2+z_{v,\sigma,j},
 \qquad \sigma=\pm1,\quad 1\le j\le p.
$$
For each $(v,\sigma)$ the $z$ form a centered regular simplex of squared radius $1/2$, in mutually orthogonal private spaces perpendicular to the $u$'s. Distinct squared distances within a simplex are $p/(p-1)$ and across simplices are $1+\gamma/2-(\gamma/2)\sigma\tau\langle u_v,u_w\rangle$. These lie in $[1,1+\gamma]$. Test cliques at vertices and all cross distances on tested pairs, with no exact requirements.

Read $\widehat u_v=\sum_{\sigma,j}\sigma y_{v,\sigma,j}/(p\sqrt\gamma)$. The weights sum to zero, so the inner product at any two labels including a label paired with itself is minus one half the weighted double sum of squared distances. The input readout equals $u_v$. Since absolute weights sum to $2/\sqrt\gamma$ and squared-distance errors are at most $6\varepsilon$, all tested inner products and squared norms change by at most $12\varepsilon/\gamma$. For $\varepsilon/\gamma$ sufficiently small normalize the readouts, with errors now at most $C\varepsilon/\gamma$. This normalization permits soft internal distances.

Use $b=\lfloor(\Delta+1)/(44p)\rfloor$ for $\Delta\ge44p-1$, and the largest $k$ with $2pbk(k-1)\le n$. Degree is at most $44pb-1$, and $k\ge2$. Apply (2). Since $p$ depends only on $\Phi$, this gives $m\gtrsim_\Phi J$. Extra points can be isolated test vertices, using single points from additional copies of the same simplex construction. When $\varepsilon/\gamma$ exceeds the fixed threshold, one positive tested distance suffices for the bound with a constant depending on $\Phi$. This proves the first part of Theorem B. Also $44p\le132/\gamma$ and $\gamma\ge\delta$, so the large-spread assertion of Theorem C follows.

## 6. A degree-three bounded-aspect construction

Take $k\ge2$ and one oriented line per ordered pair $ij$, $i\ne j$, with points
$$
 x_{ij}(t)=f_{ij}+(t-73)e_i .
$$
The $f_{ij}$ and $e_i$ are all mutually orthonormal. The line carries at most 21 disjoint segments, at coordinates $[7h,7h+6]$ for consecutive $h$ starting at zero. Include all seven integer points in each segment, and test the six steps. The initial segment is called the anchor. Test its endpoint distance six as well.

Within cluster $i$ take the graph $T$ on its $k-1$ lines from §3. At each line assign its incident edges bijectively to the segments after the anchor. For each such edge the two assigned segments have equal oriented displacement. On their four endpoints test both connections between corresponding ends and both diagonals. The two segment lengths are bounded above in any output by their six-step paths.

Join consecutive segments on the same line as follows. On the earlier take the points at local positions 4 and 5, and on the later the points at local positions 1 and 2. Test from 4 to 2 and from 5 to 1 across this pair of segments. Finally for each unordered pair $\{i,j\}$ test between anchors on lines $ij,ji$ at equal positions 1, 2 and 3.

All tests have the same tolerance. Endpoints have degree at most three. Each interior point has two path neighbors and at most one extra test. All points are distinct and every input distance is between one and 160, since $0\le t\le146$ and points on different lines differ by orthogonal private offsets. The total number of points is at most $147 k(k-1)$.

Here are the estimates for any output. Use absolute constants, first for $\varepsilon$ sufficiently small. For two assigned segments let $a,b$ and $c,d$ be their respective endpoints in increasing order. The sum of squares of the four side lengths of $abdc$ minus the two squared diagonals equals
$$
 \|(b-a)-(d-c)\|^2 .
$$
The input is a parallelogram, so this difference is zero. The two connecting sides and the two six-step paths give upper bounds $1+\varepsilon$ times the corresponding input sides. Diagonals cannot contract. Thus the displayed square is $O(\varepsilon)$, and **each** of the two squared segment lengths is at least $36-O(\varepsilon)$, since even the sum of the four squared sides cannot drop. The anchor length has this bound from its own test.

It follows that all six steps of a segment differ from its mean step by $O(\sqrt\varepsilon)$. In fact their squared deviations sum to the sum of their squared lengths minus the squared segment length divided by six. Each mean step has norm $1+O(\varepsilon)$, and paired segments across an edge of $T$ have mean steps within $O(\sqrt\varepsilon)$.

For consecutive segments on one line, the path through positions $4,5,1,2$ in that order uses three tested edges whose original lengths sum to the original endpoint distance. This endpoint distance is tested too. If the three output steps are $z_s$ with original lengths $l_s$, then
$$
 \sum_s l_s\left\|z_s/l_s-\frac{\sum_t z_t}{\sum_t l_t}\right\|^2
 =\sum_s\|z_s\|^2/l_s-\frac{\|\sum_s z_s\|^2}{\sum_s l_s}
 \le ((1+\varepsilon)^2-1)\sum_s l_s .
$$
This synchronizes the first and last unit steps to $O(\sqrt\varepsilon)$ and hence the two segment means to the same accuracy. Along at most 20 links, the normalized anchor mean $v_{ij}$ thus agrees to $O(\sqrt\varepsilon)$ with every segment mean on its line. In particular across each edge of $T$ the anchor directions differ by $O(\sqrt\varepsilon)$.

In an anchor the output at $t=1,2,3$ is its initial output plus $t v_{ij}$ up to $O(\sqrt\varepsilon)$. For lines $ij,ji$ their three tested squared distances therefore equal values of a quadratic polynomial with leading coefficient $\|v_{ij}-v_{ji}\|^2$, to $O(\sqrt\varepsilon)$, since the tested distances are bounded. In the input that coefficient is two. Taking second differences yields $|\langle v_{ij},v_{ji}\rangle|=O(\sqrt\varepsilon)$.

Apply the last mean-vector argument of §4 with $r=1$. It uses precisely squared differences $O(\varepsilon)$ across $T$ and squared outside overlaps $O(\varepsilon)$, giving $m\gtrsim k/(1+k\varepsilon)$. Take the largest $k$ satisfying $147k(k-1)\le n$, using extra isolated unit vectors orthogonal to the input. Small $n$ and tolerances above the fixed small threshold need only one edge. For $\Phi\ge160$ this covers all degrees below the constant threshold of §5, since then $p=2$. This proves Theorem B.

## 7. Exact completion near the equilateral metric

For each prescribed length $a_{uv}$ set $z_{uv}=1-2a_{uv}^2/(1+\Phi^2)$, so $|z_{uv}|\le\delta$. Seek real unit vectors with these edge inner products. Scaling them by $\sqrt{1+\Phi^2}/2$ gives the required distances.

Use the free-space variation of BD III, §3, with a different comparison matrix chosen **after** minimization. In dimension $m=3(\Delta+1)$ minimize the sum of squared edge residuals $R_{uv}=y_u^*y_v-z_{uv}$ on the compact product of unit spheres. Let $Q_v$ project onto the complement of the span of $y_v$ and its neighbors and put $k_v=\operatorname{rank} Q_v\ge2m/3$. Then
$$
 \beta_{uv}=\frac{\operatorname{Tr}(Q_u Q_v)}{\sqrt{k_u k_v}}\ge\frac12.
$$
Indeed the numerator is at least $k_u+k_v-m$ and the denominator at most $\max(k_u,k_v)$. Take a symmetric comparison matrix with diagonal one, edge entries $z_{uv}/\beta_{uv}$ and zero elsewhere. It is positive semidefinite by diagonal dominance because $2\Delta\delta\le1$. Write it as the Gram matrix of unit vectors $x_v$.

For every matrix unit $E$ from the comparison space to the output space take $h_{v,E}=Q_v E x_v/\sqrt{k_v}$. Summing over all units gives $\sum_E\|h_{v,E}\|^2=1$ and on each edge $\sum_E h_{u,E}^*h_{v,E}=\beta_{uv} x_u^*x_v=z_{uv}$ by the trace identity $\sum_E E^* A E=(\operatorname{Tr}A)I$. For a fixed unit, vary every vector to
$$
 (y_v+\sqrt t\,h_{v,E})/\sqrt{1+t\|h_{v,E}\|^2},\qquad t\ge0 .
$$
The square-root terms in the inner products vanish on all edges. The sum over units of the right derivatives of one edge inner product is $z_{uv}-y_u^*y_v=-R_{uv}$. The sum of the right derivatives of the objective is therefore $-2\sum_{uv}R_{uv}^2$. Each derivative is nonnegative by minimality, so the residuals vanish. A tested regular simplex on $\Delta+1$ vertices forces dimension at least $\Delta$, completing Theorem C.

All arguments concern simultaneous realizations in one output space. They require no linearity of the embedding of the given points and place no distance conditions on untested output pairs.
