# Sharp graph-local dimension bounds for additive Gram tests and bounded-aspect distances

We determine the additive frame dimension uniformly in width, degree, tolerance and vertex count in the small-error regime. In particular the logarithmic gap for narrow frames in [Local Euclidean dimensions, Theorem A](../BoundaryProfilesAndQueries/Frames.md) disappears. We also obtain a sharp bounded-aspect local Johnson–Lindenstrauss theorem. Two different restrictions of the logarithm are necessary. One comes from the total test count and the other from the degree.

The main new upper estimate uses a finite probability space. The conditional centering argument in [NuShen, Boundary Domains III, Lemma 9.2](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/III/paper.pdf#page=16) compares the distribution of a selected test with the distribution at a vertex. We instead charge that comparison only while the conditional weight of the test is small. When its weight is large we remove its direction from the motion, using the geometric idea of Theorem 3.1 there. The lower estimate exploits the small norm, but potentially large collective influence, of discrepancies among copies of a vector.

## 1. Statements

Let $3\le\Delta\le n-1$ and $r\ge1$. At the vertices of a simple $n$-vertex graph of maximum degree at most $\Delta$ place orthonormal frames $X_v$ of widths $r_v\in[1,r]$ in a common real or complex space. Write $G$ for the worst minimum dimension of frames $Y_v$ with the same widths satisfying

$$
 \|Y_u^*Y_v-X_u^*X_v\|_{\rm op}\le\varepsilon
 \qquad(uv\text{ an edge}).
$$

Define
$$
 L=\min\{\sqrt{n\Delta},\Delta/\varepsilon\},\qquad
 t=\min\{\varepsilon\Delta,\varepsilon^2\sqrt{n\Delta}\}.
$$

**Theorem 1.** For $0<\varepsilon\le 1/1000$, over either field, with absolute implied constants,
$$
 G\asymp \min\{rL,\ \varepsilon^{-2}(r+\log(2+t))\}. \tag{1}
$$
At zero tolerance the answer is $\Theta(r\sqrt{n\Delta})$.

For metrics let $M_\Phi$ be the corresponding worst minimum real dimension for input points with all distances between distinct points in $[1,\Phi]$, requiring only the tested distances to be between their original values and $1+\varepsilon$ times those values.

**Theorem 2.** For fixed $\Phi>1$ and $\Delta\ge\Delta_0(\Phi)$, throughout $0<\varepsilon\le1$,
$$
 M_\Phi\asymp_\Phi \min\{L,\ \varepsilon^{-2}\log(2+t)\}. \tag{2}
$$
For $\Phi\ge160$ one may take $\Delta_0=3$. At zero tolerance the answer in the same degree ranges is $\Theta_\Phi(\sqrt{n\Delta})$.

These bounds concern simultaneous realizations, with no linearity requirement on outputs. The distinction between bounded and unbounded aspect in this problem is discussed by [Jain and Tu, Questions 3.7–3.8](https://arxiv.org/abs/2608.15779). In particular (2) does not apply with uniform constants to arbitrary aspect ratios.

## 2. A degree-sensitive lemma

Work over the reals. A scalar test $e$ on $uv$ specifies unit vectors $a,b$ in the respective coefficient spaces. Its error is
$$
 \left|a^T(Y_u^T Y_v-X_u^T X_v)b\right|.
$$
Allow several tests on a pair. Suppose each vertex meets at most $D$ tests. We may discard isolates and assume the test family is nonempty.

**Lemma.** For positive integers $s$ and $m\ge r$ there are output frames in dimension $m$ with every test error at most
$$
 C\left(\frac{r+s}{m}+\sqrt{\frac{\log(2+D/s)}{m}}\right). \tag{3}
$$
All constants in (3) are absolute.

### Conditional weights

Let $d$ be the input dimension. A sample consists of $N$ independent uniform matrices $H$ from the alphabet of signed $m$ by $d$ matrix units scaled by $\sqrt{md}$. Under this law $U$, each entry has mean zero and the entries have identity covariance. Write $w_e$ for strictly positive functions of the sample summing pointwise to one and $p_v=\sum_{e\ni v}w_e$. At a prefix, use the same notation for conditional means of the weights under $U$. Let $P_e,P_v$ be the next-letter laws tilted by $w_e,p_v$, respectively. For example $P_e(H)=U(H)w_e(\text{prefix},H)/w_e(\text{prefix})$. Denote by $\mathbb E_e$ expectation under the whole tilted law, normalized by $\pi_e=\mathbb E_U w_e$. Put $\pi_v=\mathbb E_U p_v$.

For an incidence $e\ni v$ write $z=w_e/p_v$ at the current prefix. Call this incidence light if $z\le1/s$. We claim
$$
 \sum_v\sum_{e\ni v}\pi_e\,\mathbb E_e
 \sum_{\text{steps, light and regular}} {\rm KL}(P_e\|P_v)
 \le C\log(2+D/s). \tag{4}
$$
Regular here means both probability densities relative to the uniform next-letter law are in $[3/4,5/4]$ pointwise. The total expected number of irregular steps in the same weighted sum, including heavy incidences, is bounded by a constant depending on the fixed alphabet and graph, independent of $N$ and the chosen weights. Indeed the chain rule gives
$$
 \pi_e\mathbb E_e\sum_{\rm steps}{\rm KL}(P_e\|U)
 =\mathbb E_U[w_e\log(w_e/\pi_e)]\le \pi_e\log(1/\pi_e)
$$
and similarly for $v$. Summing weights of all incident tests reproduces $p_v$. On a fixed finite alphabet failure of the density condition costs a strictly positive amount of relative entropy by compactness.

Under the law tilted by $p_v$, $z$ is a martingale with next value $z'=z P_e(H)/P_v(H)$. Use the convex function equal to $z\log z$ up to $c=\min(1,2/s)$ and extended by its tangent above $c$. Call it $\phi$. The conditional expected increment is nonnegative. At light regular steps both arguments lie at most $c$, so the increment in expectation is $z{\rm KL}(P_e\|P_v)$. For each vertex the final sum of the potentials over its incidences is at most $\phi(1)$ by convexity and $\phi(0)=0$. At the start the sum is at least $D\phi(1/D)$ by padding with zeros. The difference is at most $\log(2+D/s)$ up to an absolute factor. When $cD\ge1$ it equals $\log(cD)+1-c$, and otherwise it equals $(D-1)c$. Thus (4) follows since $\sum_v\pi_v=2$.

Let $B_e,B_v$ denote the respective conditional means of $H$. On regular steps
$$
 \|B_e-B_v\|_F^2\le C\,{\rm KL}(P_e\|P_v).
$$
Indeed the entries of $H$ are orthonormal functions in the uniform law, so Bessel bounds the left side by the squared $L^2(U)$ difference of the densities. On the stated interval this is bounded by relative entropy times an absolute constant by the second derivative of $u\log u$.


### Motion with a protected subspace

Start with arbitrary orthonormal $Y_v$. Fix $T>0$, let $h=T/N$ and update at each step using the current prefix. Put $P=I-Y_vY_v^T$. For incidence $e$ at $v$ with opposite test vector $a$ at $u$, put $y_e=PY_u a$. Form the positive contraction
$$
 Q_v=P\left(I+N\sum_{e\ni v}(s w_e/p_v-1/2)_+ y_e y_e^T\right)^{-1}P.
$$
Thus $Q_v Y_v=0$, $\operatorname{rank}(I-Q_v)\le r+2s$, and on a heavy incidence $\|Q_vY_u a\|^2\le2/N$. The last claim follows by inverse order using the one summand $(N/2)y_e y_e^T$, and $Q_v^2\preceq Q_v$.

For the new letter $H$ put
$$
 V_v=m^{-1/2} Q_v (H-B_v)X_v,\qquad
 Y_v^{\rm new}=(Y_v+\sqrt h V_v)(I+hV_v^T V_v)^{-1/2}.
$$
This keeps the columns orthonormal. In estimates below a subscript $*$ allows dependence on the fixed graph, dimensions and alphabet, but never on the weights or $N$. The matrices $V_v$ are uniformly bounded by such a constant. Write $C_e=a^T Y_u^T Y_v b$ and $c_e=a^T X_u^T X_v b$. Taylor expansion gives
$$
 C_e^{\rm new}= C_e+\sqrt h A_e+h J_e+O_*(h^{3/2}),
$$
$$
 A_e=a^T(V_u^TY_v+Y_u^TV_v)b,\qquad
 J_e=a^T(V_u^TV_v-\tfrac12 V_u^TV_uY_u^TY_v-\tfrac12 Y_u^T Y_v V_v^T V_v)b .
$$

We spell out the error accounting under the tilted laws. Put $D_j=(1-h)^{N-j}$ at step $j$ with $N>T$. We estimate the sum of errors in absolute mean, averaged over tests with weights $\pi_e$.

* For the conditional mean of the term involving $V_v$ in $A_e$, light regular steps cost at most $m^{-1/2}\|B_e-B_v\|_F$. By (4) and Cauchy–Schwarz using $\sum h D_j^2\le1$, their weighted total after multiplication by $\sqrt h D_j$ is $O(\sqrt{\log(2+D/s)/m})$. Irregular steps cost $O_*(\sqrt h)$ in total by the bounded expected count. On heavy steps one gains $\sqrt{2/N}$ from $Q_v$. The sum of the expected squared mean differences over **all** steps and incidences with the same probability weights is $O_*(1)$, by the chain rule above and boundedness on the finite alphabet (on regular steps use the two divergences to $U$). Hence the heavy cost is $O_*(N^{-1/2})$. The other endpoint obeys the identical estimates.
* The centered parts of $A_e$ are martingale differences under the tilted law of $e$. On steps regular at both ends the conditional variance is at most $5/m$, by the density bound and identity covariance applied to the two linear forms in $H$. Elsewhere it is bounded by $O_*(1)$. Orthogonality of the differences bounds the weighted mean absolute value of their sum with coefficients $\sqrt h D_j$ by $(5/m+O_*(h))^{1/2}$.
* For $J_e$ first take uniform next-letter law and set both $B$'s to zero. Then $V_u^TV_v$ has expectation $X_u^TX_v\,\operatorname{Tr}(Q_uQ_v)/m$ and the corresponding self products have means $I\operatorname{Tr}(Q_i^2)/m$. Each multiplier lies between $1-2(r+2s)/m$ and one, by positivity and the rank bounds on $I-Q_i$. Thus this conditional drift is $c_e-C_e+O((r+s)/m)$. Changing back to $P_e,B_u,B_v$ costs $O_*(1)$ times the sum of the three conditional total variation distances from $U$, by boundedness and the displayed polynomial. The sum of their expected squares over steps in the weighted average is $O_*(1)$ by the entropy chain rule and Pinsker's inequality. Multiplication by $h D_j$ and Cauchy–Schwarz make the total change $O_*(\sqrt h)$. The centered parts cost $O_*(\sqrt h)$ likewise by martingale orthogonality.

Iterate the resulting linear recurrence for $C_e-c_e$ with multiplier $1-h$. Since $\sum hD_j\le1$, including the Taylor remainders gives
$$
 \sum_e\pi_e\mathbb E_e|C_e^{\rm final}-c_e|
 \le 2e^{-T}+C\left((r+s)/m+\sqrt{\log(2+D/s)/m}\right)+o_*(1)
$$
as $N\to\infty$ for fixed $T$.

For fixed $N$ choose the weights by Brouwer's theorem. Given weights, compute these final errors on every sample, then replace the weights pointwise by the normalized exponentials of $N$ times the errors. The map is continuous on the product of probability simplices truncated below by $e^{-2N}$ divided by the number of tests, and maps that compact convex set to itself. At a fixed point the maximum error at each sample exceeds the weighted average by at most $\log(\#\text{tests})/N$ by the entropy identity. The left side above is the uniform sample mean of these weighted averages. Some sample therefore achieves the desired estimate up to the vanishing terms and $2e^{-T}$. Take $N\to\infty$ then $T\to\infty$ in the minimum possible maximum error, attained by compactness. This proves (3).

### Upper bound in Theorem 1

Use $1/4$-nets on the coefficient spheres at both ends of each edge, of size at most $9^r$ by volume packing. The operator error is at most twice the maximum tested scalar error by approximating both maximizing arguments. Take $s=\lceil1/\varepsilon\rceil$. Since $D\le\Delta 9^{2r}$, (3) yields
$$
 m\lesssim\varepsilon^{-2}(r+\log(2+\varepsilon\Delta)).
$$

We need a second bound when $n$ is small. [Jain, Theorem 1.2](https://arxiv.org/abs/2608.13782) halves real dimension from $2l$ to $l$, preserving squared norms of $B$ prescribed unit vectors within $C\sqrt{\log(2+B/l^2)/l}$. Take a $1/4$-net on each joint frame span on an edge, so $B\le n\Delta 9^{2r}$. Pad the ambient dimension to a dyadic multiple of the target $m$ and iterate the lemma on the normalized current images of the original net points. The errors sum geometrically and the products deviate from one by $O(\sqrt{\log(2+B/m^2)/m})$ when this is small. For
$$
 m=\left\lceil C'\varepsilon^{-2}(r+\log(2+\varepsilon^2\sqrt{n\Delta}))\right\rceil
$$
this is an arbitrarily small multiple of $\varepsilon$ for large $C'$. On each joint span the quadratic error norm is at most twice its maximum on the net. Taking polar frames therefore changes each mapped frame by an arbitrarily small multiple of $\varepsilon$ by the singular value formula, as needed. Isolates are free.

For complex frames first regard each as a real isometry on a real coefficient space of twice the complex dimension. Apply the real result. Convert each real output map $Y$ on the coefficient space to $z\mapsto(Yz-\mathrm iY(\mathrm i z))/\sqrt2$. These are complex isometries. The real parts of cross inner products average the two corresponding real pairings, hence retain the same error on all unit inputs. Varying phase gives the full complex bound. Finally take the minimum with $O(rL)$ from [Frames, Theorem A](../BoundaryProfilesAndQueries/Frames.md), which also gives the zero-error statement.


## 3. A lower bound using copies with small displacements

By [Frames, Theorem A](../BoundaryProfilesAndQueries/Frames.md) we have the lower estimate $c r\min(L,\varepsilon^{-2})$. This suffices when $t$ is bounded. Since $t=\varepsilon^2 L$, it remains to prove the scalar lower bound $\Omega(\varepsilon^{-2}\log t)$ for all sufficiently large $t$. We work over the reals. For complex outputs on real scalar inputs, taking real parts gives the same inequalities in real dimension twice the complex output dimension.

Choose small absolute constants $a,c>0$, first $a$ and later $c$, and put
$$
 d=\lfloor a\varepsilon^{-2}\log t\rfloor,\qquad
 k=\lfloor c t\varepsilon^{-2}\rfloor.
$$
All sufficiently large thresholds for $t$ below may depend on these fixed constants.

### A redundant spherical test

There exists a set $\mathcal U$ of $\exp(\Omega(d))$ unit vectors in $\mathbb R^d$, pairwise separated by at least one, and a fixed list $w_1,\ldots,w_k$ of unit vectors such that for every distinct $x,y\in\mathcal U$,
$$
 |\langle x-y,w_j\rangle|>16\varepsilon
 \quad\text{at more than } k t^{-1/2}\text{ positions}.
$$
For example greedily pack normalized sign vectors with Hamming distance at least $d/4$. Each deletion removes at most $2^d\exp(-d/8)$ points by the Bernoulli tail bound. For a uniform random sphere point the displayed separation has probability at least $c_0\exp(-C_0d\varepsilon^2)$. To see this, normalize a standard Gaussian vector and require its first coordinate along $x-y$ to be between $40\varepsilon\sqrt d+1$ and $40\varepsilon\sqrt d+2$, and the remaining squared norm at most $2d$. The latter has probability at least one half independently and the whole norm is at most $2\sqrt d$ for large $d$. Choose $a$ sufficiently small that this probability exceeds $t^{-1/4}$ eventually. A binomial lower-tail estimate and a union bound over at most $4^d$ pairs prove the claim, since $k t^{-1/4}/d\to\infty$.

Choose $k$ vectors $x_i$ independently from this alphabet in the sense that every list is allowed. The $k$ by $k$ matrix of comparisons against the fixed list determines most of the choices even if each entry has error at most $6\varepsilon$ except on at most $k^2t^{-1/2}/16$ entries. More precisely, at least $3k/4$ rows then have fewer than $kt^{-1/2}/3$ errors and each of those rows uniquely specifies $x_i$ by the separation property. Thus any description giving such a reconstruction for every list needs $\Omega(kd)$ bits in the worst case. For a given description the exceptional row set can be specified in $k$ bits and its symbols in at most $(k/4)\log_2|\mathcal U|$ bits, so this lower bound also holds for descriptions allowing errors on the other rows.

### The test graph

If $k\le\Delta$, test the complete bipartite graph between the two lists, with no copies. Otherwise let $h=\lceil k/(\Delta-1)\rceil$ and partition each side into $h$ groups of size at most $\Delta-1$. Each of the $2k$ vectors has a centre and $h$ leaves carrying that same input. Test the centre against each leaf. For each pair of opposite vectors test the leaves indexed by the group of the opposite vector. This uses at most $2k(1+h)\le n$ vertices for $c$ sufficiently small since $k\le c\sqrt{n\Delta}$ and $\Delta\le n$. Also $h\le 3k/\Delta\le3c/\varepsilon\le\Delta$. Each leaf has degree at most $\Delta$. In the no-copy case $2k\le n$ as well.

In any admissible output let the centre vectors be $A_i,B_j$ and write a tested pair of leaves as $A_i+E,B_j+F$. The identity tests imply $\|E\|,\|F\|\le\sqrt{2\varepsilon}$. Thus
$$
 \langle A_i,B_j\rangle+\langle E,B_j\rangle+\langle A_i,F\rangle
$$
already estimates the desired comparison within $3\varepsilon$. In the no-copy case keep only the first term.

### The cost of recording short vectors

Here are elementary probabilistic descriptions for real unit-ball vectors. In dimension $l$, round every coordinate independently to a neighbouring multiple of $\eta/\sqrt l$ with its original mean, with $0<\eta\le1$. The rounded vector has norm at most two. Its lattice index takes $O(l\log(C/\eta))$ bits by enclosing disjoint grid cubes in a ball of radius three and using the Euclidean ball volume bound $(C/\sqrt l)^l$. For two separately rounded vectors the inner product has error above $u$ with probability at most $4\exp(-c_1 l u^2/\eta^2)$ by Hoeffding's inequality applied to the first error and then conditionally to the second. A vector is rounded once and reused in all tests.

Alternatively, in any dimension first apply a shared Gaussian map to $l$ dimensions with independent entries of variance $1/l$, clipping vectors at radius two. For each pair, squared-length concentration on their sum, difference and the two vectors bounds the probability of inner product error above $u/2$ by $C\exp(-c_2lu^2)$ for $0<u\le1$. This follows from the chi-square moment generating function $(1-2z)^{-l/2}$ and polarization, with zero vectors treated exactly. Round these bounded images with unit mesh parameter as above, changing only absolute constants. Thus $O(l)$ bits per vector suffice with error probability $C\exp(-c_3lu^2)$ at tolerance $u$. The decoder needs only the rounded vectors.

Suppose now every list has a realization in dimension at most $m=\lfloor b\varepsilon^{-2}\log t\rfloor$, where $b>0$ is a sufficiently small constant. Pad to $m$ and record the centres by the first scheme with $\eta=c_4\sqrt b$ for an absolute small $c_4$. It estimates each centre pairing within $\varepsilon$ except with probability at most $t^{-2}$ for large $t$. The cost is
$$
 O(k b\log(C/b)\varepsilon^{-2}\log t).
$$
If leaves are used, apply the second scheme to all normalized displacements $E/\sqrt{2\varepsilon}, F/\sqrt{2\varepsilon}$ and all centres, at tolerance $\sqrt{\varepsilon/2}$, using $l=\lceil C_5\varepsilon^{-1}\log t\rceil$. Both mixed terms are each recovered to within $\varepsilon$ except with probability at most $t^{-2}$ per term. This additional cost is
$$
 O(k h\varepsilon^{-1}\log t)=O(kc\varepsilon^{-2}\log t).
$$
The indexing conventions are fixed by the test graph. The expected number of unsuccessful entries is at most $3k^2t^{-2}$, below the allowed error count, so some description meets it for each list. The total cost contradicts the $\Omega(kd)$ requirement by taking $b,c$ small enough after $a$ is fixed. This proves (1). Probabilities here are used only to show existence.

## 4. Bounded-aspect distances

Translate one input to the origin. Normalize the nonzero position vectors, use (1) with $r=1$ and tolerance $c_\Phi\varepsilon$, and restore the lengths (keeping the zero point fixed). Each tested squared distance changes by at most $2\Phi^2 c_\Phi\varepsilon$. Since tested lengths are at least one, taking $c_\Phi$ sufficiently small and applying a common dilation gives the metric upper bound.

For the matching lower bound use [Frames, §5](../BoundaryProfilesAndQueries/Frames.md), based on NuShen's simplex construction. With $\gamma=\min(1,\Phi^2-1)$ and $p=1+\lceil1/\gamma\rceil$, each scalar unit vector is replaced by two regular simplices of $p$ vertices, with centres at $\pm\sqrt\gamma/2$ times the vector and private orthogonal squared radii $1/2$. Test all distances within each group of $2p$ vertices and across each tested group pair. All squared distances lie in $[1,1+\gamma]$. Reading the differences of the two output centroids divided by $\sqrt\gamma$ and normalizing recovers additive errors $O(\varepsilon/\gamma)$ by polarization as proved there. Use $\lfloor n/(2p)\rfloor$ input labels and degree $\lfloor(\Delta+1)/(2p)\rfloor-1$, so the new degree is at most $\Delta$. For sufficiently large $\Delta$ depending on $\Phi$, both input parameters remain within constant factors depending only on $\Phi$ of their original values. Unused positions can be isolated single points from fresh simplex groups. Apply the real scalar lower bound at tolerance $C\varepsilon/\gamma$ for sufficiently small $\varepsilon$ depending only on $\Phi$. The quantities on the right of (2) change by at most such constant factors.

For larger tolerances a tested regular simplex of size $\Delta+1$ forces dimension $\Omega(\log(2+\Delta))$ by packing radius-$1/2$ balls in a ball of radius $5/2$ after scaling. This suffices. When $\Phi\ge160$ and $\Delta$ is below the constant degree threshold, the degree-three construction of [Frames, §6](../BoundaryProfilesAndQueries/Frames.md) supplies (2) since degree is then bounded. The zero-tolerance assertions follow from the exact estimates there.
