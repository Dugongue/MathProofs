# Periodicity at frame bound two

Let $\Omega\subset\mathbb R$ be measurable of measure one, and write $e(t)=\exp(2\pi i t)$. A multiset $\Lambda$ gives a tight exponential frame of bound $B$ if
$$
 \sum_{\lambda\in\Lambda}\left|\int_\Omega v(t)e(-\lambda t)\,dt\right|^2
 =B\int_\Omega |v|^2 \qquad(v\in L^2(\Omega)).
$$
All sites have coefficient one, counting repetitions. Put $\mu=\sum_{\lambda\in\Lambda}\delta_\lambda$.

**Theorem.** For $B=2$ the following assertions hold.

1. If the distributional support of $\widehat\mu$ meets $(0,1)$ in a finite set, the frame is periodic. In particular this holds whenever the Fourier support is locally finite, without a boundedness assumption on $\Omega$.
2. If the essential diameter of $\Omega$ is strictly less than $7/4$, the frame has a period in $\{1,2,3\}$, with no assumption on its Fourier support.
3. For any bounded $\Omega$ on which no such frame with a repeated site exists, all such frames are periodic. This includes unions of $m$ disjoint intervals of length $1/m$ whose left endpoints are not all congruent modulo $1/m$. It also includes two intervals of unequal length separated by a nonintegral gap.

For every $B>2$ even the unit interval has a uniformly separated nonperiodic tight exponential frame of bound $B$ with locally finite Fourier support and polynomial growth of both measures. Thus two is sharp for the class in assertion 1. Below two the [profinite period theorem](../TowerPeriodicity/Proof.md) with trivial group applies without restrictions on $\Omega$. The unrestricted endpoint for arbitrary measurable $\Omega$ and arbitrary Fourier support is left open.

For context on real-rooted exponential polynomials and Fourier quasicrystals see [Alon and Vinzant](https://arxiv.org/abs/2307.13498). The proof of assertion 1 uses the lengths of edges in the frequency polytope. The small-diameter result uses support endpoints of convolution powers before any discreteness is known.

## 1. A spectral identity for the canonical product

Write
$$
 S=\{t:|\Omega\cap(\Omega+t)|>0\}.
$$
This symmetric open set contains a neighborhood of zero. Taking $v$ to be an exponential gives $f*\mu=B$ for $f=|\widehat{1_\Omega}|^2$, where $f(0)=\int f=1$ and $\widehat f$ is the overlap function. Positivity near zero gives a uniform bound on counts in unit intervals. Local Fourier division and smoothing as in [the real-line interpolation proof, Sections 1–2](../PeriodicConfigurations/Periodicity.md) give
$$
 \widehat\nu=0\text{ on }S,\qquad
 |\mu([u,v))-B(v-u)|\le C,\qquad \nu=\mu-B\,dx.
 \tag{1}
$$
Only the local count bound is needed for those two steps. We use the Fourier convention $\widehat h(t)=\int h(x)e(-tx)\,dx$.

We establish the following description, retaining $B$ for later use. A real entire function $F$ with zeros exactly the sites, counted with multiplicity, can be normalized so that
$$
 E(z)=A^{-1}e(Bz/2)F(z),\qquad A\ne0,
$$
is bounded on the closed upper half-plane and tends uniformly to one exponentially as $\Im z\to+\infty$. The transform $H$ of $E$ on the real line has support in $[0,B]$, symmetric about $B/2$ in the sense of support, and
$$
 H=\delta_0+J,\qquad \operatorname{supp}J\subset[\eta,B]\quad\text{for some }\eta>0 .
$$
On the positive half-line one has
$$
 L:=\log_* H=\sum_{j\ge1}\frac{(-1)^{j+1}}j J^{*j}
 =-\frac{\widehat\mu(\xi)}{\xi}.
 \tag{2}
$$
The series is locally finite in frequency. In particular $L$ vanishes on $S\cap(0,\infty)$ and $H=\exp_*L$ by formal power series identities, with convolution as multiplication.

To prove this take the genus-one product over the nonzero sites with factors $(1-z/\lambda)\exp(z/\lambda)$ and the necessary power of $z$ at zero. Local count bounds give compact convergence. If $Q=F'/F$, then on the line of height $y>0$
$$
 Q'(x+iy)=-\sum_\lambda(x+iy-\lambda)^{-2}
 =-\nu*(\,\cdot+iy)^{-2}(x).
$$
The kernel including the minus sign has transform $4\pi^2\xi e^{-2\pi y\xi}1_{\xi>0}$ by contour integration. We may cut this multiplier off smoothly near zero inside the gap from (1). Indeed the removed kernel has decay $O_y((1+x^2)^{-1})$ and compact Fourier support inside the gap. Multiplying it by $\phi(x/R)$, with $\phi$ Schwartz of compact Fourier support and $\phi(0)=1$, allows use of (1) and passage to the limit by the count bound. The remaining multiplier and its first two derivatives have $L^1$ norms $O(e^{-cy})$ for $y\ge1$ with some $c>0$. Thus $Q'=O(e^{-cy})$ uniformly there, by two integrations by parts and the count bound.

Vertical integration gives a limit of $Q$ independent of $x$ by the horizontal derivative estimate. Its imaginary part is $-\pi B$: use $\Im Q=-\sum_\lambda y/((x-\lambda)^2+y^2)$ and integrate by parts against the bounded discrepancy in (1), with error $O(1/y)$. Multiplying the product by the exponential of a real linear function removes the real part of the limit. Integrating the resulting logarithmic derivative gives
$$
 e(Bz/2)F(z)=A(1+O(e^{-cy}))
$$
uniformly above height one. Indeed a logarithm exists there and its derivative tends uniformly to zero at this rate, so its limiting value is finite and independent of the horizontal position. Real symmetry gives the corresponding estimate below. On $|y|\le1$, $|F(x+iy)|\le |F(x+i)|$ term by term in the product, including the real exponential factor.

The resulting entire-function bounds give the stated support claims by the Paley–Wiener theorem, or by moving the horizontal contour against inverse Fourier tests of compact frequency support. Explicitly the transform at height $y$ is $e^{-2\pi y\xi}H$ on compact frequency intervals. Boundedness above rules out negative frequencies, growth $O(e^{2\pi B|y|})$ below rules out frequencies greater than $B$, and exponential decay of $E-1$ above excludes frequencies below a positive threshold for $J$. Symmetry follows from reality of $F$. At large height the ordinary logarithm series converges uniformly; transforming it locally gives $e^{-2\pi y\xi}L$. Two derivatives and the formula for $Q'$ prove (2). The derivation also applies to another entire function of exponential type with the same zeros if it has the indicated upper normalization: by Hadamard factorization its logarithmic second derivative is the same.

## 2. A finite low-frequency set

Take $B=2$. If $L$ has finite support in $(0,1)$, then so does $H$, by the exponential series and the gap. Reflection gives finite support on all of $[0,2]$. Boundedness on the line excludes derivatives of point masses, by isolating each point with a smooth cutoff. Thus $E$ is an exponential polynomial with frequencies including $0,2$ and constant coefficient one.

Choose an integral basis of the finitely generated additive subgroup of $\mathbb R$ generated by these frequencies. They are now vectors in $\mathbb Z^r$ and real frequency is a linear height function injective on the lattice. Take the convex hull of the vectors. It is centrally symmetric since reflection across height one corresponds to subtracting each vector from the top vector. The lowest and highest vertices are unique.

Consider any edge from the origin. Its primitive lattice direction has height $a>0$. The terms on it give a polynomial
$$
 Q(w)=\prod_{j=1}^m(1-u_j w),\qquad u_j\ne0,
$$
where $ma$ is the height of the other endpoint and $w=e(az)$. The coefficient of $L$ at $ka$ for $k>0$ equals $-\sum_j u_j^k/k$. In fact the edge is an exposed face through zero. Any sum of frequency vectors at that height must be $k$ times the primitive vector, by lattice injectivity. A supporting linear functional zero on the edge and positive off it forces every summand onto the edge. In dimension one the whole segment works directly.

Consequently $\sum_j u_j^k=0$ whenever $ka\in S$, $k>0$. For almost every $x\in[0,a)$, every positive difference $k$ among the integers $l$ with $x+la\in\Omega$ satisfies this condition, by the definition of $S$ and a countable union of null sets. For any finite sublist the matrix
$$
 \left(\sum_{j=1}^m u_j^{l-l'}\right)_{l,l'}
$$
is triangular with diagonal $m$ and has rank at most $m$ by factorization. Thus each such fibre has at most $m$ points almost everywhere. Integration gives $1\le ma$.

The lowest vertex other than the origin must be adjacent to it: a vertex not minimizing a linear functional has an incident edge along which it decreases, by the generating rays of its tangent cone. Hence all nonzero vertices have height at least one. Symmetry leaves only height one for any intermediate vertex. A lattice point of height one would have double equal to the top vector by injectivity, so would be its midpoint with the origin. It cannot be a vertex. The entire polytope is therefore a segment. Its frequencies generate a rank-one group and the zero multiset is periodic.

## 3. The diameter restriction

Put $\Omega\subset[0,D]$ up to null sets after translation, with $D<7/4$. Denote the missing positive overlaps below one by $T=(0,1)\setminus S$. We first prove that either
$$
 T\subset[1/3,3/8)\qquad\text{or}\qquad T\subset[1/2,3/4).
 \tag{3}
$$

If $t\in T$, disjointness gives $D+t\ge2$, hence $t>1/4$. In the fibres modulo $t$, no consecutive integer slots may be occupied. For $t<1/3$ there are at most seven slots per fibre, with a seventh possible only on a set of length $(D-6t)_+$. Thus $1\le3t+(D-6t)_+$, impossible since $3t<1$ and $D-3t<1$. For $1/3\le t<1/2$ there are at most six slots and $1\le 2t+(D-4t)_+$, so $t\le(D-1)/2<3/8$. For $1/2\le t<1$ there are at most four slots and $1\le t+(D-2t)_+$, so $t\le D-1<3/4$.

To exclude coexistence, suppose $t$ is in the lower interval and $u$ in the upper one, both missing. Write $b=1_\Omega$ and
$$
 r(x)=1_{[0,D+t]}(x)-b(x)-b(x-t)\ge0,\qquad
 \int r=D+t-2<t-1/4\le t/3 .
$$
For $0\le x<t$ we have $b(x)=1-r(x)$ and $b(x+2t)=1-r(x)+r(x+t)-r(x+2t)$. These identities and all occupancy statements are almost everywhere. If $x'=x+2t-u$ also lies in $[0,t)$, disjointness at $u$ gives
$$
 r(x)+r(x+2t)+r(x')\ge1.
 \tag{4}
$$
If $u\ge2t$, integrate on all admissible $x$. The domain has length $3t-u>1/4$, whereas the integral on the left is at most $2\int r<1/4$. If $u<2t$, put $v=2t-u>0$. For $v>t/2$, take $x\in[0,t-v)$; the three ranges in (4) are disjoint, and the length is $u-t\ge1/2-t>1/8>\int r$. For $v\le t/2$, pair successive points in each progression modulo $v$ inside $[0,t)$, starting at the first, with no reuse. There are at least two points per progression, so the first members of these pairs occupy measure at least $t/3$ by integration modulo $v$. Use them as $x$ in (4); the three ranges are disjoint again. This proves (3).

We use the [Titchmarsh convolution theorem for compactly supported distributions](https://www.mat.univie.ac.at/~komech/articles/KK-Titchmarsh2013.pdf#page=1): both outer support endpoints add under convolution of two nonzero distributions. We write powers below for convolution powers. If the restriction $U=L|_{(0,1)}$ is zero we are done by Section 2. Otherwise it is compactly supported within that interval by (3); extend it by zero and denote its support endpoints by $a,b$.

### 3.1. Upper interval

Suppose $\operatorname{supp}U\subset[1/2,3/4)$. Below one the positive part of $H$ is $U$. For each $t\in T$ in this range, $2t\in S$. Indeed avoiding both $t$ and $2t$ leaves at most one point per three consecutive slots and at most four slots per fibre, so
$$
 1\le t+(D-3t)_+<1,
$$
a contradiction.

On $(1,3/2)$ the logarithm identity reads
$$
 L=H-\tfrac12 U^2.
$$
If $a>1/2$, the endpoints $2a,2b$ of $U^2$ lie in $S$, so $H$ has both in its support since $L$ vanishes near each. Reflection forces $2-2b$ and $2-2a$ into $[a,b]$. The distance of these two points is $2(b-a)$, so $a=b$.

If $a=1/2$, $L$ vanishes near one and $H$ has no support just above one by reflection. Thus $U^2$ has an isolated left endpoint at one. Its mass there is $c\delta_1$ with $c\ne0$, since $U$ is a smooth frequency cutoff of $H$ and has bounded inverse transform. Factor
$$
 U^2-c\delta_1=(U-\sqrt c\,\delta_{1/2})*(U+\sqrt c\,\delta_{1/2}).
$$
By Titchmarsh one factor vanishes or its support starts strictly above $1/2$. Thus $U=d_0\delta_{1/2}+U_1$ with $d_0\ne0$ and either $U_1=0$ or its left endpoint $a_1$ is larger than $1/2$. In the latter case $1/2+a_1$ belongs to the support of $U^2$ by the cross term. It lies in $S$: otherwise the three translates at $0,1/2,1/2+a_1$ are disjoint in length $D+1/2+a_1<3$. But $H$ has no support there since the reflected frequency $3/2-a_1$ is strictly between $3/4$ and one. This contradicts the logarithm identity. The only possible single frequencies in this case or the preceding case are $1/2$ and $2/3$.

### 3.2. Lower interval

Suppose $\operatorname{supp}U\subset[1/3,3/8)$. Below one the positive part of $H$ is $U+U^2/2$. We show $b=1/3$. Otherwise $4b\in(4/3,3/2)$, and $4b\in S$. In fact in the fibres modulo $b$ there are at most six slots, with a sixth only on a set of length $(D-5b)_+$. At least $1-2b$ in measure of fibres have three occupied slots. Since $1-2b>(D-5b)_+$, some positive measure of these fibres use at most five slots. Avoidance of $b$ forces their occupied slots to be $0,2,4$, as claimed.

By reflection the support of $H$ strictly above one starts no earlier than $2-2b$ and lies in $[2-2b,2-2a]\cup[2-b,2-a]\cup\{2\}$. The central term is at most a point mass at one. Near $4b$, the only contribution to $\log_* H$ is
$$
 \tfrac18 U^4 .
$$
Indeed the terms from $\log_*(\delta_0+U+U^2/2)$ through order four are $U-U^3/6+U^4/8$, and order five starts at $5a>4b$. The central term alone or with one $U$ ends by $1+b<4b$; with two it starts at $1+2a>4b$. The first reflected band ends at $2-2a\le4/3$ and adding even one $U$ to it starts at $2-2b+a>4b$. The next reflected band already starts above $4b$. Titchmarsh now puts $4b$ in the support of $L$, contradicting $4b\in S$.

In each case $U$ is supported at just one point and is an ordinary point mass, since it is a smooth cutoff of $H$ in the indicated low bands. The support of $H$ therefore lies in $\mathbb Z$, $\frac12\mathbb Z$ or $\frac13\mathbb Z$ by the exponential series below one and reflection. Boundedness again excludes derivatives of point masses. This proves assertion 2.

## 4. An obstruction from repeated sites

In this section $\Omega$ is bounded. Suppose no tight exponential frame of bound two on $\Omega$ has a repeated site. All such frames then have a common separation bound. Otherwise translate pairs whose distances tend to zero to the origin, and take a vague limit with multiplicity. The local count bound is uniform by positivity of $f$ near zero. The limit remains a tight frame by the Sobolev tail argument: for each $v\in L^2(\Omega)$ extended by zero, $\widehat v$ and its derivative are in $L^2$, so the squared suprema on integer unit intervals are summable. This contradicts the hypothesis.

In each frame join distinct sites $i,j$ when $f(\lambda_i-\lambda_j)>0$. No connected component can be bipartite. Otherwise each colour class is orthonormal. Exponentials outside the component are orthogonal to its span, so the two orthogonal projections onto the closed class spans sum to twice the identity on the closed component span. Both projections must be that identity there. Replacing the component by two copies of one colour class gives a repeated site.

Every root therefore lies on an odd closed walk, by walking to an odd cycle and back. The length, the distances from the root, and the reciprocals of all edge weights on one such walk can be bounded uniformly over all rooted frames. Indeed the space with a site at zero is compact by the preceding limit argument, and the existence of a given finite walk with strict bounds is open by continuity and separation.

The Gram form for the weight $\widehat f$ equals
$$
 \int\widehat f(\xi)\left|\sum_i a_i e(\lambda_i\xi)\right|^2d\xi
 =\sum_{i<j} f(\lambda_i-\lambda_j)|a_i+a_j|^2.
$$
Here the off-diagonal weights in every row sum to one by $f*\mu=2$. The alternating sum of the edge sums on an odd closed walk is twice the root coefficient. Cauchy–Schwarz and summation over roots give a uniform positive lower bound times $\sum_i|a_i|^2$, since each edge is used a bounded number of times. The support of $\widehat f$ is bounded. The uniform unit-interval upper bound for separated exponential sums permits discarding the region $\widehat f<\epsilon$ at arbitrarily small cost. Majorizing the remaining weight gives a smooth window compactly contained in $S$ with the same type of lower bound. Now apply the cardinal interpolation and equal-primitive-constant argument of [the period theorem, Section 3](../TowerPeriodicity/Proof.md) with one label. The only earlier uses there of the strict inequality on the frame bound were obtaining separation and a positive Gram bound. Both have just been supplied, and (1) gives discrepancy and the required test identities. This proves periodicity.

### 4.1. Equal intervals

Suppose $\Omega$ is a union of $m$ disjoint intervals $a_j+[0,1/m)$ up to null sets. Translate a repeated site to zero. Its two copies exhaust the frame identity on the constant, so every other frequency is orthogonal to the constant. On identifying the intervals by their local coordinate, project onto the diagonal subspace of functions identical in that coordinate. A frequency $\lambda$ with nonzero projection has $\sum_j e(\lambda a_j)\ne0$, so orthogonality to the constant forces $\lambda\in m\mathbb Z$ unless it is zero itself. In the diagonal subspace the exponentials at these frequencies in local coordinates are an orthonormal basis. Each projected vector is the corresponding basis element multiplied by $m^{-1}\sum_j e(\lambda a_j)$, of modulus at most one. There are at most two copies at any frequency by the frame identity. Therefore both copies must occur with modulus one at every frequency in $m\mathbb Z$. Taking $\lambda=m$ gives $m(a_j-a_1)\in\mathbb Z$ for all $j$.

### 4.2. Unequal intervals

After translation and reflection write
$$
 \Omega=[0,a]\cup[a+g,1+g],\qquad 1/2<a<1,\quad g>0,\quad g\notin\mathbb Z .
$$
Let $Z$ consist of zero together with the real zeros of $\widehat{1_\Omega}$. Its upper density on centered intervals is at most $7/6$. In fact equality of the two sine magnitudes in the interval transforms requires $\lambda\in\mathbb Z$ or $(2a-1)\lambda\in\mathbb Z$. For integral $\lambda$, cancellation requires $a\lambda$ or $g\lambda$ integral. The union of these two subgroups of $\mathbb Z$ has density at most $2/3$, since their finite indices are at least three and two respectively, with infinite index allowed. For nonintegral $\lambda$ the two numerator factors $1-e(-a\lambda)$ and $1-e(-(1-a)\lambda)$ coincide and are nonzero, so $(a+g)\lambda\in1/2+\mathbb Z$. Among $(2a-1)\lambda\in\mathbb Z$ this selects at most half the integers in density, contributing at most $(2a-1)/2$ on the real line. These progressions give the same bound on translates.

If there is a repeated site, let $P$ be the set of repeated sites and $X$ the distinct sites. Each repeated site is orthogonal to all other distinct sites. Thus $X$ lies in a translate of $Z$ and (1) gives lower density of $P$ at least $2-7/6=5/6$. For any $x,y\in X$ both $P-x$ and $P-y$ lie in $Z$, so they intersect. Consequently $X-X\subset P-P\subset Z$. All distinct sites are orthogonal, whence all must be doubled and $X$ is an orthonormal spectrum of density one with bounded discrepancy.

For $u=x-y\in X-X$, the sets $X-x,X-y$ both lie in $Z$, so $X\cap(X+u)$ has lower density at least $2-7/6$. Two such intersections for $u,v$ must meet inside $X$; therefore $u-v\in X-X$. The difference set is a discrete subgroup, and $X$ fills its coset by completeness, since any omitted frequency there would be orthogonal to $X$. Density one forces the subgroup to be $\mathbb Z$. But $1\notin Z$ since $a$ and $g$ are nonintegral. This contradiction proves assertion 3.

## 5. Sharpness even for locally finite Fourier support

For $B>2$ choose
$$
 0<\alpha<\min(B/6,B/2-1),\qquad
 \alpha/B\notin\mathbb Q,\qquad 0<c<1.
$$
Take the zeros of
$$
 F(z)=\cos(\pi B z)+c\cos(2\pi\alpha z).
$$
On each vertical line $\Re z=k/B$ the first term has modulus $\cosh(\pi B\Im z)$, strictly larger than the modulus of the second term. The same strict inequality holds on horizontal lines of sufficiently large absolute height since $\pi B>2\pi\alpha$. Rouché's theorem on each rectangle gives one zero with multiplicity in each intervening strip. The real endpoint signs alternate, so all zeros are real and simple. They stay uniformly away from the endpoints by $|\cos(\pi Bx)|\le c$ at zeros. This also gives uniform separation.

Write $a=B/2-\alpha$, $b=B/2+\alpha$. The upper normalization is
$$
 2e(Bz/2)F(z)=1+c e(az)+c e(bz)+e(Bz).
$$
The same logarithmic second derivative calculation as in Section 1 gives (2) on the positive half-line. For precision, without assuming a gap in advance, localize the Fourier transform of $Q'$ to a compact interval away from zero. Convolution of $-(\,\cdot+iy)^{-2}$ with a Schwartz test whose transform is supported there is Schwartz by the multiplier formula. Fubini is justified by the count bound and the quadratic decay. Thus the calculation on that interval requires no gap assumption.

The positive Fourier support of the counting measure lies in the additive semigroup of $a,b$, since $B=a+b$. Both generators occur by (2) as $a<b<2a$. At zero the transform is $B\delta_0$ by the bounded discrepancy from the one-zero-per-strip property: an isolated term can have no derivatives by convolution with a Schwartz cutoff and bounded counts, and its coefficient is the mean density. All other atoms have modulus at most $B$ by averaging with a broad modulated nonnegative Schwartz window of integral one and compact Fourier support isolating the atom. There are $O((1+R)^2)$ possible frequencies of size at most $R$. This proves local finiteness and polynomial growth. The two frequencies $a,b$ have irrational ratio, excluding a period.

Finally $a>1$. For a smooth function compactly supported in $(0,1)$ the inverse transform of its squared Fourier modulus is supported in $(-1,1)$. The Fourier gap therefore gives the tight identity of bound $B$ there. By density the analysis operator extends to $L^2(0,1)$, with the indicated coefficients by continuity of the individual inner products. This proves the example.
