# Periodicity on finite cylinders up to changes of labels

Let $G$ be a finite abelian group of order $n$, with Haar probability measure, and $\Gamma=\widehat G$ with counting measure. Write $e(t)=\exp(2\pi i t)$. On the real factor use Lebesgue measure. We consider the following two problems separately, scaling the horizontal coordinate to make $|\Omega|=1$ in each.

* A tiling of $\mathbb R\times\Gamma$ by the translates of a measurable $\Omega$ at sites $\Lambda\subset\mathbb R\times\Gamma$, of multiplicity one almost everywhere.
* An orthonormal basis of $L^2(\Omega)$, $\Omega\subset\mathbb R\times G$ measurable, consisting of the characters $e(\lambda t)\gamma(x)$ for $(\lambda,\gamma)\in\Lambda\subset\mathbb R\times\Gamma$.

Write $C_\lambda=\{\gamma:(\lambda,\gamma)\in\Lambda\}$. The following data specify what each problem sees of the labels at $\lambda$.

**Tilings.** Let $E_X$ be the set of times at which the vertical section of $\Omega$ is exactly $X\subset\Gamma$. Use the nonempty $X$ with $|E_X|>0$. For $C\subset\Gamma$ define its mask
$$
 h(C)_{X,y}=\sum_{\gamma\in C}1_X(y-\gamma),\qquad y\in\Gamma.
$$
For an actual tiling its entries are zero or one. The data at $\lambda$ are $h(C_\lambda)$.

**Spectra.** Write $\Omega_x=\{t:(t,x)\in\Omega\}$, $A=\{x:|\Omega_x|>0\}$ and
$$
 W=\ell^2(A,w),\qquad w_x=|\Omega_x|/n,\qquad u_\gamma(x)=\gamma(x).
$$
The data at $\lambda$ are the orthogonal projection
$$
 P(C_\lambda)=\sum_{\gamma\in C_\lambda}u_\gamma u_\gamma^*
$$
on $W$. Here $u v^*$ means the rank-one operator with kernel $u(y)\overline{v(x)}$ against the weight $w_x$. Orthogonality at the same horizontal frequency makes the vectors in this sum orthonormal.

**Theorem.** In either problem there is a positive period, depending only on $\Omega$ and the problem, for the data at all horizontal positions of every solution. It can be taken to be an integer for tilings and an integer divided by $n$ for spectra. Every solution is obtained from a periodic solution by independently replacing the labels at each horizontal position by a subset with the same data.

For tilings this replacement preserves the covering function. For spectra, let
$$
 U_\lambda:W\longrightarrow L^2(\Omega),\qquad
 (U_\lambda v)(t,x)=e(\lambda t)v(x).
$$
This is an isometry. The subspace contributed by $\lambda$ is $U_\lambda\operatorname{ran} P(C_\lambda)$. Any sum of unit-vector projections equal to that projection consists of orthogonal summands, by evaluating on each vector. These observations prove the replacement assertion once periodicity is known, by repeating one choice in each residue class.

In particular the sites themselves are periodic for spectra if $A-A=G$, since the entries of $P(C)$ give all Fourier coefficients of $1_C$. For tilings they are periodic if every character of $\Gamma$ has nonzero sum on at least one of the shapes $X$. Indeed the mask then determines $1_C$ by Fourier inversion. In general the freedom can be real. For a spectrum on just one vertical layer, changing a label changes its basis element by a scalar of modulus one.

This extends the compact Fourier interpolation argument for [the real line](../PeriodicConfigurations/Periodicity.md). One issue is that some vertical Fourier modes can have a gap away from zero only. Another is that near a collision two different orthogonal decompositions of a projection can look alike. We handle the first by an integrality argument on orbit closures and the second by interpolating matrix entries.

## 1. Compact spaces and primitive constants

Use the vague topology of locally finite measures, coordinatewise. Let $M$ denote the measure on the line with the specified data as masses. In both problems the underlying labels have a uniform separation within each fixed label. This follows from positive overlap near zero in a tiling, and from continuity of the inner product near zero for exponentials. Consequently the numbers of sites in unit intervals, counted with labels, are uniformly bounded.

The labelled solution spaces are compact. To see closedness for tilings, test the covering equation against compactly supported continuous functions. Tail contributions are bounded by a constant times a tail integral of $1_\Omega$ by the local count bound. For spectra, orthogonality passes to limits. Completeness follows by passing Parseval to the limit first for functions supported in a bounded horizontal interval. Their Fourier transforms in the horizontal variable, for each label, and their first derivatives are square integrable. Thus the sum over integer unit intervals of the squared suprema is finite by the one-dimensional Sobolev inequality. The local count bound controls the tails. Density gives the result. Subsequence compactness follows by local boundedness and separation. The data spaces, as continuous images, are compact and metrizable.

For a labelled configuration write $\mu_\gamma$ for its counting measure in label $\gamma$ and
$$
 \mu_g=\sum_{\gamma\in\Gamma}\gamma(g)\mu_\gamma\quad(g\in G)
$$
for a Fourier mode, using subscripts from the respective groups. The scalar time Fourier transform uses the negative sign. We call a mode visible if it occurs in the data as follows.

* In the tiling problem put $k_g(t)=\sum_y y(g)1_\Omega(t,y)$, and take $S_g=\{\xi:\widehat k_g(-\xi)\ne0\}$. Visibility means $k_g\ne0$ in $L^1$. Write $B_{(X,y),\gamma}=1_X(y-\gamma)$, so $M=B\mu$. The matrix $B^+B$, with $B^+$ the Moore–Penrose inverse, is projection onto precisely the visible modes. This follows by Fourier transforming each convolution $1_X*v$. Write $R=I-BB^+$.
* In the spectral problem the kernel entry $(y,x)$ of $M$ is $\mu_{y-x}$, for $x,y\in A$. For this entry use
$$
 S_{yx}=\{\xi:|\Omega_y\cap(\Omega_x+\xi)|>0\},\qquad
 S_g=\bigcup_{y-x=g} S_{yx}.
$$
Visibility means $g\in A-A$. Each $S_{yx}$ is open and nonempty, by continuity and the integral of the correlation.

For every Schwartz test $h$ with Fourier support compact in $S_g$,
$$
 \int h\,d\mu_g=d\,1_{g=0}\int h,\qquad
 d=n.
 \tag{1}
$$
In the tiling case $k_g*\mu_g=n1_{g=0}$ and $\int k_0=1$ in counting normalization. The division on the open nonvanishing set is the local $L^1$ inverse argument in Section 1 of the real-line proof, with reflection for testing measures. In the spectral case test Parseval by pairs of functions on layers $x,y$. This gives the assertion first for tests formed from products of their transforms. Equivalently, for $f(\lambda,\gamma)=|\widehat{1_\Omega}(\lambda,\gamma)|^2$, Parseval gives $f*\delta_\Lambda=1$; the Fourier transform of $\sum_\gamma \gamma(g)f(\cdot,\gamma)$ at $-\xi$ is $n^{-1}\sum_{y-x=g}|\Omega_y\cap(\Omega_x+\xi)|$. Its value for $g=0,\xi=0$ is one. Local division gives (1).

Let $T$ translate the sites by $-1/d$, so positive iterates inspect the right tail. For two configurations use a vector or matrix primitive $D$ of $M-M'$, with step values anchored to be zero at a chosen common gap. Its growth about the anchor is at most linear. In tilings $RD=0$, and we take modes of $B^+D$. In spectra we take the kernel entries of $D$. Denote these primitives of the visible differences by $D_g$. From (1)
$$
 \int D_g(t)h(t)\,dt=c_g\int h\quad
 (\operatorname{supp}\widehat h\Subset S_g),
 \tag{2}
$$
with $c_g=0$ if $0\notin S_g$. Indeed the derivative vanishes in this testing region and a distribution killed by multiplication by frequency is a multiple of point mass at zero. Put $c_g=0$ also on invisible modes and write $V=\{g:0\in S_g\}$.

For two shifts of one reference configuration by powers of $T$, on $V$ the constants have the form
$$
 c_g=\sum_\gamma p_\gamma\gamma(g)-k1_{g=0},\qquad k\in\mathbb Z,
 \tag{3}
$$
where $p$ is an integer combination of whole label sets $1_{C_\lambda}$ of the reference. In fact taking the difference of translates of a cumulative count gives a signed moving-window count over an interval of length $|k|/d$. Testing near zero using (1) gives the term of magnitude $|k|$ in the trivial mode. Anchoring at a gap adds or subtracts the count in that window at the anchor. We use either sign of $k$ according to the order of subtraction. For fixed lag $k$ this gives a finite set of possible constant vectors, uniformly over all configurations.

For pairs in the orbit closure of a reference, $c$ lies in the closure of the vectors (3) from that reference, using anchors in a gap. Indeed the primitives converge locally off their jumps and have uniform linear growth. Their constants converge by testing at zero. Thus every discrete constraint on (3) given by a continuous linear functional with image in a fixed closed lattice persists for these pairs. In particular $c_0$ is an integer.

## 2. Interpolation and close matches

We detail how closeness is measured. Fix any compatible metric on the data space. If two configurations are sufficiently close under all nonnegative iterates of $T$, their restrictions to a right half-line, starting within a bounded distance of zero, match as described below, with any prescribed sufficiently small tolerance $\varepsilon$. Closeness under those iterates gives uniform local vague closeness on windows of every fixed size far enough to the right, by recentering at the nearest integer iterate. We may use a common gap as anchor at bounded distance, since a unit interval contains a uniformly bounded number of sites. In a sequence of increasingly close pairs we can choose such a gap of uniformly positive size.

For tilings the coordinates $M_{X,y}$ are counting measures, each separated with a uniform constant, because the translates of $E_X$ in the corresponding layer are disjoint. Here matching means matching each coordinate within $\varepsilon$ in order. It follows by compactness and separation. On the matched tail the primitive in that coordinate is a sum of signed intervals from the first sites to their partners.

For spectra, any two sites with horizontal distance smaller than some fixed $\delta>0$ have orthogonal label vectors, even at different frequencies. Indeed there are finitely many nonzero inner products of the label vectors and continuity excludes those pairs near zero. Fix a much smaller $\eta>0$, with $2n\eta<\delta$. Group the first sites into clusters by joining adjacent positions at distance less than $\eta$. Each cluster contains at most $n$ labelled sites and has diameter at most $n\eta$, by considering the first $n+1$ if necessary. Consecutive clusters have gaps at least $\eta$. Use midpoints in these gaps to assign second sites to first clusters. On a sufficiently close tail the two clusters have the same total projection and each nonorthogonal pair across them has horizontal distance at most $\varepsilon$. To verify this, a contrary sequence can be recentered at the offending cluster and passed to a common local data limit. The cluster boundaries have a positive margin, or one can cut in the empty part of the gap within $\eta/3$ of the cluster. No second sites can persist in the middle of the gaps. Total projections agree eventually by finiteness. The limiting projection at each position is the same for both lists. Different positions within the limiting cluster have mutually orthogonal ranges. This proves the claim by passing also to constant label lists.

Write the first cluster as $(\lambda_i,u_i)$ and the second as $(\tau_j,v_j)$ in label-vector notation, with projections $P_i=u_i u_i^*$ and $P'_j=v_j v_j^*$. In this cluster the primitive is
$$
 D(t)=\sum_{i,j}P_iP'_j\,1_{[\lambda_i,\tau_j)}^{\rm or}(t)
$$
where the interval is signed when reversed. This follows by summing the products over either index. The linear term against a smooth test at $\lambda_i$ has coefficient
$$
 L_i=\sum_j(\tau_j-\lambda_i)P_iP'_j,\qquad
 \|L_i\|_{\rm HS}^2=\sum_j|\tau_j-\lambda_i|^2|\langle u_i,v_j\rangle|^2.
 \tag{4}
$$
It lies in the span of $u_i u_l^*$ for $l$ in this first cluster. Thus its norm controls the largest displacement of a nonorthogonal partner by a fixed factor.

In both cases the interval description gives $\|c\|\le C\varepsilon$ by translating tests of integral one in (2) arbitrarily far to the right. Constants in estimates below are uniform in the configurations. We will use cardinal tests, meaning test fields which at the first sites read off one specified linear coefficient and annihilate all the others. In the tiling case these are the single-coordinate displacements. In the spectral case these are the coefficients in the matrix rows just described.

### 2.1. Tiling tests

For finitely supported scalars $a_{s,j}$ on sites $\lambda_{s,j}$ in coordinate $s=(X,y)$ put $P_s(\xi)=\sum_j a_{s,j}e(\lambda_{s,j}\xi)$. Disjointness and Plancherel give
$$
 \int\sum_y\left|\sum_X \widehat{1_{E_X}}(-\xi)P_{X,y}(\xi)\right|^2d\xi
 =\sum_{X,y,j}|E_X|\,|a_{(X,y),j}|^2.
 \tag{5}
$$
Each $\int_I|P_s|^2$ on a unit interval is bounded by a constant times the corresponding coefficient square sum, by majorizing $1_I$ with a translate of a smooth compactly supported function and using separation in the Fourier row sums. One can retain a fixed positive lower bound times $\|a\|_2^2$ on a large compact frequency interval in (5). Indeed truncate each $E_X$ to a bounded set, controlling the remainder by the same disjointness identity. The squared suprema on integer unit intervals of the transforms of the bounded pieces are summable by the Sobolev inequality used above.

On the compact interval write $P=BB^+P+RP$. After vertical Fourier transformation the first contribution inside (5) is $\widehat k_g(-\xi)$ times the $g$-mode of $B^+P$. The second contribution is bounded in norm by $C|RP|$. The part of each first contribution where $|\widehat k_g(-\xi)|$ is below a small threshold has arbitrarily small squared integral relative to $\|a\|_2^2$ by the unit interval bound. Majorizing the retained weights by smooth compactly supported weights yields a positive lower Gram bound using just the modes of $B^+P$ with supports compact inside $S_g$, and $RP$ on a compact band. These are precisely tests allowed by (2) and $RD=0$.

### 2.2. Spectral tests

Choose compact density subsets $K_x\subset\Omega_x$ with total omitted mass at most $\epsilon_0<1/(8n)$, and all within $[-R_0,R_0]$. Then $K_y-K_x\subset S_{yx}$ by the density-point property. Let $U$ be the unitary synthesis operator of the first spectrum, and $b=(b_{il})$ a finite matrix supported on pairs in the same cluster. With $K$ denoting the union of these labelled subsets,
$$
 \|1_K U b U^*1_K\|_{\rm HS}^2\ge(1-2n\epsilon_0)\|b\|_{\rm HS}^2.
$$
Indeed the diagonal cluster blocks of $U^*1_{\Omega\setminus K}U$ have operator norm at most their trace, bounded by $n\epsilon_0$. Apply this to the squared losses on the two sides, using that $bb^*$ and $b^*b$ are block diagonal.

In the kernel on $K\times K$ replace $e(\lambda_i s-\lambda_l t)$ by $e(\lambda_i(s-t))$. The loss in Hilbert–Schmidt norm is at most
$$
 \big(\exp(2\pi R_0 n\eta)-1\big)\|b\|_{\rm HS}.
$$
Expand the extra exponential in powers of $t$. At degree $j$ the array with entries $b_{il}(\lambda_i-\lambda_l)^j$ has Hilbert–Schmidt norm at most $(n\eta)^j\|b\|_{\rm HS}$, and multiplication by $t^j$ on $K$ costs at most $R_0^j$. Choose $\eta$ small once and for all after choosing $K$. This proves a positive lower bound for the squared norm of the new kernel. That squared norm is the sum over $y,x$ of the squared $L^2$ norms of
$$
 \sum_{i,l} b_{il}e(\lambda_i\xi)u_i(y)\overline{u_l(x)}
$$
with weights $n^{-2}(1_{K_y}*1_{-K_x})(\xi)$ supported in $S_{yx}$. Smooth compact majorants inside those open sets give the permitted lower Gram bound.

### 2.3. From Gram bounds to rigidity or a limiting identity

For clarity, each Gram bound just obtained has the form
$$
 \sum_\alpha\int \rho_\alpha(\xi)
 \left|\sum_j a_j e(t_j\xi)\ell_\alpha(v_j)\right|^2d\xi
 \ge b_0\sum_j|a_j|^2,\qquad b_0>0 .
$$
Here $v_j$ are the coordinate unit vectors or the matrix units $u_i u_l^*$ at $t_j=\lambda_i$, and $\ell_\alpha$ are the fixed linear tests on masses described above. The nonnegative $\rho_\alpha$ are smooth with compact support inside the allowed regions. The number of indices in every unit interval is bounded. The Gram matrix is bounded and has rapidly decaying entries in $|t_j-t_k|$, by integration by parts. Its inverse has the same decay. Indeed conjugate by the diagonal phases $e(t_j u)$, differentiate in operator norm using the uniform absolute row and column bounds, and differentiate the inverse. All derivatives are uniformly bounded. Taking entries proves the assertion.

The kernel sections with coefficients from the inverse Gram matrix now give the cardinal tests $H_i$. More explicitly let $G_{kj}=\sum_\alpha\int\rho_\alpha e((t_k-t_j)\xi)\ell_\alpha(v_k)\overline{\ell_\alpha(v_j)}\,d\xi$. Use as $H_i(t)$ the linear functional
$$
 \sum_{j,\alpha}(G^{-1})_{ji}\overline{\ell_\alpha(v_j)}\,\ell_\alpha
 \int \rho_\alpha(\xi)e((t-t_j)\xi)d\xi.
$$
Then $H_i(t_k)v_k=1_{i=k}$. Each component has the prescribed Fourier support, and the fields and their derivatives of every fixed order are $O_N((1+|t-t_i|)^{-N})$ for every $N$.

Let $r(L)$ be the largest displacement in supremum norm at first sites at or beyond $L$, considering only nonorthogonal partners in the spectral case. For $L$ large the tests give
$$
 r(L)\le C\big(\|c\|+r(3L/4)^2+e^{-bL}\big)
 \tag{6}
$$
with fixed $C,b>0$. Indeed for $t_i$ large multiply $H_i(t)$ by $w((t-t_i)/q)^{2q}$ with $q=\lfloor t_i\rfloor$ and $w$ the Fourier transform of an even smooth probability density supported sufficiently near zero. The resulting support remains admissible, its first derivative has the same uniform decay bound, and the multiplier is exponentially small for $|t-t_i|\ge t_i/8$. The integral over the earlier part costs exponentially little by linear growth, absorbing a polynomial factor. On the later signed intervals Taylor expansion yields the linear terms and a sum of squared displacements with uniformly summable weights. The cardinal values are unchanged. Equation (2) costs $O(\|c\|)$ by the bounded integrals of the test fields. Taking the supremum and using (4) proves (6).

For sufficiently small matching tolerance, if $c=0$ the data agree globally. Indeed (6) first gives $r(L)\to0$, then $r(L)=O(e^{-b'L})$ by induction: start with a small prefactor $a$ with $Ca<1/4$, choose a sufficiently late interval $[L_0,2L_0]$ where $r<a/2$ and $Ce^{-bL/2}<a/2$, choose $0<b'\le b/2$ small enough there and propagate $r(L)\le a e^{-b'L}$. Thus each primitive has an exponentially integrable right tail and at most linear growth on the left. A visible mode has a Fourier gap on some open interval by (2). Such a primitive vanishes. To see this, divide it by $(1+t^2)^2$ and take the Fourier transform. The result is holomorphic in an upper strip and continuous to the real axis. On the gap, after reflection of the testing interval, its boundary values satisfy $(1-\partial_\xi^2/(4\pi^2))^2 F=0$ distributionally. They extend there as a linear combination of $e^{\pm2\pi\xi}$ and $\xi e^{\pm2\pi\xi}$. Subtract that entire function and use Schwarz reflection and analytic uniqueness. Decay at both real ends forces the combination to vanish. This proves uniqueness for all visible modes, hence for the data.

Suppose now there are distinct pairs increasingly close under all nonnegative iterates. We have $0<\|c\|\to0$ and (6) gives $\lim_{L\to\infty}r(L)\le 2C\|c\|$. Shift the matched tail back to the origin by powers of $T$ so the displacements are $O(\|c\|)$ on expanding windows and the earlier part makes a negligible contribution to any fixed Schwartz test even after division by $\|c\|$. For example, after the tail estimate holds, go at least twice as far again plus $\|c\|^{-2}$ in horizontal distance. The translated primitive retains its constants. Divide (2) by $\|c\|$ and pass to subsequences with limiting unit vector $c^*$ supported on $V$. Taylor expansion on the matched intervals, with error tending to zero after division, yields the following limiting identity on a common data limit. The marks are the limits of the linear coefficients divided by $\|c\|$. They are bounded, and a diagonal subsequence suffices by the uniform local counts.

* For tilings there is a measure $m$ of real marks on each occupied coordinate of $M$, with $Rm=0$. For $\alpha=B^+m$ we have $\int h\,d\alpha_g=c_g^*\int h$ on the test region $S_g$. Here $Rm=0$ also follows by taking the limit against unrestricted vector tests applied to $RD=0$.
* For spectra there is a measure of bounded operator marks $L_\lambda$ at the limiting positions. Each is supported on the range of the projection there, on both sides. In fact a term linking $i,l$ in (4) requires a second label nonorthogonal to both, so the two first positions have the same limit. No cross term survives between distinct positions. The kernel entry $(y,x)$ of the marked measure integrates $h$ to $c^*_{y-x}\int h$ on $S_{yx}$.

We next rule out these identities in any minimal closed nonempty $T$-invariant data space. Every point there has dense two-sided orbit. All pairs can therefore use any one member as the reference in (3).

## 3. The spectral trace obstruction

Choose a labelled realization of the limiting spectrum. Consider the bounded operator on $L^2(\Omega)$ acting by $U_\lambda L_\lambda U_\lambda^*$ on each mutually orthogonal horizontal subspace. The marked identity says precisely that this operator acts at almost every time $s$, on the vertical fibre $X=\{x:(s,x)\in\Omega\}$, by
$$
 N_X(c^*)=\left(c^*_{y-x}/n\right)_{y,x\in X}.
 \tag{7}
$$
To check this, pair the operator against two functions supported on compact density subsets of the layers $x,y$. The product of the two horizontal transforms appearing in the pairing has Fourier support in $K_y-K_x$ in the test variable, since the kernel phase is $e(\lambda(s-t))$. Convolve the two horizontal functions with smooth approximate identities to make the test Schwartz, keeping this support in $S_{yx}$. The extra factors in the transforms are bounded by one and tend to one. The series of products is absolutely summable by Bessel and Cauchy–Schwarz, with at most $n$ terms per horizontal block on either side. Passing to the limit and exhausting the layers proves (7), including the factor $1/n$ for vertical integration. Here one may choose any orthonormal basis of the range of each projection in forming the block matrices.

The constants have conjugate symmetry and $c^*_0=0$, since the small unnormalized constants have integral trivial coordinate. Let the distinct eigenvalues of (7) over all positive-measure shapes be $t_j$, with spectral projections $Q_j$ on the full space and ranks $r_{jX}$ on each shape. There are finitely many. The trace-zero equations are
$$
 \sum_j t_j r_{jX}=0.
$$
For any rational solution $q$ of the same equations put $Q=\sum q_j Q_j$. Each horizontal spectral subspace reduces the operator (7) and therefore $Q$.

Use the limiting spectrum as the reference in (3). If $c'$ is one of the small unnormalized constants, then
$$
 n\int_{\mathbb R}\operatorname{tr}\big(Q_X N_X(c')\big)\,ds
 \tag{8}
$$
lies in a fixed discrete rational lattice. Indeed for an exact vector (3) the $k$ term drops out by the trace equations. All differences within a shape of positive measure lie in $V$. A whole label set at a site contributes $n$ times the trace of $Q$ on its horizontal spectral subspace, by the formula for $U_\lambda$. This trace is a sum of the rationals $q_j$ with integer multiplicities. The same lattice contains the limits. Since (8) tends to zero it eventually vanishes for each fixed $q$. Divide by $\|c'\|$ and pass to the limit. Rational solutions span the real kernel of the integer rank equations. By linearity take $q=t$, obtaining
$$
 \int_{\mathbb R}\operatorname{tr}(N_X(c^*)^2)\,ds=0.
$$
Every difference in $V$ occurs in a shape of positive measure, contradicting the unit norm of $c^*$.

## 4. The tiling trace obstruction

For the limiting tiling marks put
$$
 Z_y=\sum_X 1_{E_X}*m_{X,y}.
$$
These bounded functions give the marks on the corresponding pieces of the tiling. Define $F\in\mathbb R^\Gamma$ by its vertical Fourier coefficients
$$
 F_g=\widehat k_g(0)c_g^*.
$$
We first show that a further translated limit of the marked tiling satisfies $Z_y=F_y$ almost everywhere. The unmarked part of this new limit is a real translate of a point in the minimal subsystem, since real shifts are powers of $T$ followed by shifts in a compact interval.

Take a translation-invariant probability on the compact real-translation orbit closure of the marked configurations, obtained by subsequential averaging over long intervals. Here one retains the unmarked data as well. Marks remain bounded, coordinates separated, and the marked identities, including $Rm=0$, pass to the closure by rapid decay of the tests. For a smooth compactly supported horizontal function $\psi$ of integral one, consider the stationary process
$$
 Y(t)=(\alpha_g*\psi)(t)-c_g^*.
$$
For modes outside $V$ use zero for the subtracted constant. Its spectral measure has no mass on $-S_g$. In fact convolution by any Schwartz function whose transform is compactly supported there annihilates $Y$ by the marked identity with reflected tests. By the spectral theorem for the strongly continuous unitary translations on the probability space, the squared mean of such a convolution is the integral of the squared Fourier multiplier against the spectral measure of $Y(0)$. The same formula applies to $L^1$ convolution by norm approximation. Since $\widehat k_g$ vanishes outside $-S_g$, it follows that $k_g*Y=0$ in mean square. For an invisible mode $k_g=0$.

As $m=B\alpha$, vertical transformation of $Z*\psi$ gives $k_g*\alpha_g*\psi$ by absolute convergence after smoothing. Thus $Z*\psi=F$ almost surely, first at zero and then at all rational positions by invariance, hence everywhere by continuity. A countable approximate identity gives the asserted realization for $Z$. Translate it back by a bounded amount to use its unmarked part as reference in the minimal subsystem.

For every whole mask $h$ occurring at a position of this reference, the array $(h_{X,y}F_y)_{X,y}$ lies in $\operatorname{im}B$. Indeed $Z_y$ equals the unique mark on each occupied piece, every such piece has positive measure, and $Rm=0$ as a measure. These conditions on $F$ are rational linear equations. For a rational solution $w$, choose rational vectors $z_h$ with
$$
 Bz_h=(h_{X,y}w_y)_{X,y}
$$
for all the finitely many occurring masks. For an exact vector $c'$ as in (3), define $F'$ as for $F$. Fourier inversion gives
$$
 F'_y=\sum_X |E_X|(Bp)_{X,y}-k/n .
$$
Indeed the missing modes have $\widehat k_g(0)=0$. The pairing of $F'$ with $w$ lies in a fixed discrete rational lattice, since $Bp$ is an integer combination of whole masks and
$$
 \sum_X |E_X|\sum_y h_{X,y}w_y
 =\sum_X |E_X|\,|X|\sum_\gamma(z_h)_\gamma
 =\sum_\gamma(z_h)_\gamma .
$$
This persists under closure. For the small unnormalized vectors the pairings eventually vanish. After normalization $F$ is orthogonal to the entire real solution space of the rational equations, so $F=0$. This contradicts $c^*$ being a unit vector supported where $\widehat k_g(0)\ne0$.

## 5. From minimal systems to a common period

On each minimal subsystem the preceding argument proves positive expansivity. Otherwise distinct pairs could be chosen increasingly close under all nonnegative iterates. A positively expansive homeomorphism on a compact metric space has finite space. For completeness, if closeness within $\varepsilon$ for all nonnegative times forces equality, compactness gives an $N$ for which closeness through times $0,\ldots,N$ forces closeness at time $-1$. Given any finite set of distinct points, let $L$ be so large that each pair has separated by more than $\varepsilon$ by time $L$. Every pair must then separate somewhere in $[L,L+N]$ by backward propagation. Compactness of the finite product bounds the size of the set independently of $L$.

Now fix $k>0$ and compare any point to its $k$th iterate. Sufficiently close right matching forces $c=0$ by the finite possibilities in (3). Thus the two points are equal. The same holds on the left by reflection. By compactness, closeness of this pair on a sufficiently long finite interval of iterates propagates both backwards and forwards, using the argument of the preceding paragraph with a common small tolerance. Consequently the points fixed by $T^k$ form an open set, and every point whose orbit closure contains a point fixed by $T^k$ is itself fixed by $T^k$.

Every orbit closure contains a minimal nonempty compact invariant subset, hence a periodic point. The open sets just obtained cover the data space. A finite subcover and a common multiple give a period for the whole space. Multiplying by $n$ if needed gives an integer in the tiling case. This proves the theorem.

## 6. Rational spacings for tilings

There is a positive integer $Q$ depending only on the tile such that, whenever labels $\gamma,\gamma'$ occur at horizontal positions $s,s'$ and their translated vertical supports intersect, $s-s'\in Q^{-1}\mathbb Z$. Thus only independent vertical components can carry incommensurable offsets.

Indeed use the common integer period $p$ for masks. If the two positions differ modulo $p$, choose a periodic realization retaining the prescribed labels at those two residues. On $(\mathbb R/p\mathbb Z)\times\Gamma$ the periodized tile is an indicator almost everywhere by multiplicity one. Its translation list $D$ has $np$ elements. For every prime $\ell>np$ the list $\ell D$ tiles as well. With $P$ the sum of the corresponding translation operators, the sum over $\ell D$ applied to the indicator is congruent modulo $\ell$ to $P^\ell$ applied to it, hence to $(np)^{\ell-1}\equiv1$. The result lies between zero and $np$. Iterating proves the assertion for all positive multipliers $1+jL$ with $L=(np)!$, which preserve the vertical labels. This is the dilation argument used for [common spectra on the line](../UniversalTileSpectra/Spectrum.md).

If the two translated supports intersect in a layer, the two horizontal pieces in that layer each have positive measure. Their overlap after translation is positive on some open interval of relative positions on the circle. All $(1+jL)(s-s')$ avoid that interval. Hence the difference is rational, and the order of $L(s-s')$ on the circle is bounded by the circumference divided by the interval length. Only finitely many label pairs are involved. Clearing the bounded denominators proves the claim, including the immediate case $s=s'\bmod p$.
