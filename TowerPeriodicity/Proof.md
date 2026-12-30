# One horizontal period across a profinite tower

Let $G$ be a compact metrizable profinite abelian group with Haar probability measure, and $\Gamma=\widehat G$ with counting measure. Write $e(t)=\exp(2\pi i t)$. The real factor has Lebesgue measure. All sets below are measurable and may be unbounded.

**Theorem.** In each of the following settings there is a positive integer $m$, depending on the set and the bound alone, such that every admissible $\Lambda\subset\mathbb R\times\Gamma$ satisfies
$$
 \Lambda+(m/B,0)=\Lambda .
$$

1. Let $\Omega\subset\mathbb R\times G$ have measure one and satisfy $|\Omega\cap(\Omega+(0,g))|>0$ for every $g\in G$. The characters $e(\lambda t)\gamma(x)$ indexed by $(\lambda,\gamma)\in\Lambda$ form a tight frame of bound $B<2$ in $L^2(\Omega)$, with coefficient one at each site. Thus the sum of squared inner products with any vector is $B$ times its squared norm. This includes orthonormal bases with $B=1$.
2. Let $\Omega\subset\mathbb R\times\Gamma$ have measure one and write $\Omega_\gamma$ for its horizontal layers. Assume
$$
 \sum_{\gamma\in\Gamma}|\Omega_\gamma|\gamma(g)\ne0\qquad(g\in G).
$$
The translates of $\Omega$ by $\Lambda$ tile with multiplicity one almost everywhere. Here $B=1$.

For example, $G$ may be the inverse limit of the signed ray class groups of a number field. By global reciprocity its dual consists of the finite-order characters of the abelianized absolute Galois group, equivalently the finite-order Hecke characters. The real frequency records a twist by an imaginary power of the norm when the real variable is the logarithm of the norm. The same period works across **all** finite conductors and all labels. No bound on the conductors in the frame is imposed. This application uses just the abelian character setting of the [anonymous general linear group project](https://github.com/constantterm/gln) and classical reciprocity; it needs no conjectural spectral input.

The overlap condition matters. On a nontrivial finite $G$, a spectrum on a single vertical layer permits arbitrary relabelling at each horizontal frequency. The entire frame need not then be periodic. Even for the full product $[0,1]\times G$, the labelled frequency sets $\mathbb Z+\theta_\gamma$ with independent offsets give an orthonormal basis. Thus a common period leaves room for infinitely many choices of offsets.

The proof extends [compact interpolation on the line](../PeriodicConfigurations/Periodicity.md). The key step is to find a finite group of labels for the interpolation, without assuming that the original set or the frame descends to a finite quotient.

## 1. A common testing region

Use the Fourier transform with phase $e(-t\xi)$ and conjugate characters. Write $\widetilde u(x)=\overline{u(-x)}$. On $\mathbb R\times\Gamma$ set
$$
 f=|\widehat{1_\Omega}|^2\quad\text{in case 1},\qquad
 f=1_\Omega*\widetilde{1_\Omega}\quad\text{in case 2}.
$$
In both cases $f$ is continuous, integrable, nonnegative and even under group inversion, $f(0)=\int f=1$, and
$$
 f*\delta_\Lambda=B.
 \tag{1}
$$
For frames apply tightness to an arbitrary character restricted to $\Omega$. For tilings convolve the covering equation with the reflected indicator, using Tonelli. The result holds at every point. Since $B<2$, two sites in a common label must have a uniform positive separation: otherwise both terms at one of the sites contribute arbitrarily close to one.

The transform $\widehat f$ is nonnegative. In the two cases it is respectively the overlap function of $\Omega$ and the squared modulus of its indicator transform. Thus the open symmetric set $S=\{\widehat f>0\}$ contains $(-a,a)\times G$ for some $a>0$, by the hypotheses and compactness.

For any function $h$ Schwartz horizontally and supported in finitely many labels with $\operatorname{supp}\widehat h$ compact in $S$ we have
$$
 h*\delta_\Lambda=B\int h.
 \tag{2}
$$
Here is the local division argument on this group. Choose decreasing open subgroups with trivial intersection in $G$. Their annihilators $D_j$ are increasing finite subgroups exhausting $\Gamma$. At a dual point $\omega\in S$ with $c=\widehat f(\omega)$ use
$$
 k_j(t,\gamma)=\omega(t,\gamma)\,\epsilon_j k(\epsilon_j t)
 \frac{1_{D_j}(\gamma)}{|D_j|},
$$
where $\epsilon_j\downarrow0$ and $k$ is Schwartz with transform one near zero. After removing the character factor this family is asymptotically translation invariant in $L^1$ for each fixed translation, since every fixed label eventually belongs to $D_j$. Integration against $|f|$ gives $\|k_j*f-ck_j\|_1\to0$. Therefore $c\delta_0+k_j*f-ck_j$ is invertible in the measure algebra by geometric series for large $j$. Its transform equals $\widehat f$ near $\omega$. A finite partition of unity, smooth horizontally and locally constant vertically, gives $h=q*f$ for $q\in L^1$. Indeed localize $\widehat h$ in the chosen neighborhoods and convolve the inverse transforms of the pieces with the corresponding inverse measures. The absolute convolution with $|q|*f$ is bounded on summing over sites by (1), giving (2).

Taking a single-label test of integral one that is nonnegative with horizontal transform supported in $(-a,a)$ gives bounded discrepancy **in each label**, uniformly. Such a test is obtained by squaring the modulus of the inverse transform of a smooth function supported in a sufficiently small interval. Integrate (2) over $[u,v)$ in the chosen output label. Smoothing changes its site count by at most the integral of $C(1+|t|)$ against the test, by separation. Hence the sites can be written
$$
 \lambda_{i,\gamma}=i/B+b_{i,\gamma},\qquad i\in\mathbb Z,\qquad
 |b_{i,\gamma}|\le C_0 ,
 \tag{3}
$$
by taking $i=0$ to be the first nonnegative site of that label and indexing in order.

## 2. A window involving finitely many label differences

For finitely supported coefficients let
$$
 P(\xi,g)=\sum_{i,\gamma} a_{i,\gamma}e(\lambda_{i,\gamma}\xi)\gamma(g),
 \qquad \|a\|^2=\sum|a_{i,\gamma}|^2.
$$
We claim that one nonnegative $\rho$, smooth horizontally and locally constant vertically, with compact support in $S$, satisfies
$$
 \int\rho |P|^2\ge b\|a\|^2
 \tag{4}
$$
for some $b>0$ and all solutions. We can symmetrize under inversion, since conjugating the coefficients preserves the lower bound.

**Frames.** Choose a compact subset $K$ of $\Omega$ of mass $\kappa>B/2$ such that $K-K\subset S$. For existence, the normalized boxes $[-1/j,1/j]\times H_j$ for shrinking open subgroups $H_j$ form an approximate identity by translation continuity in $L^1$. A subsequence of the resulting averages of the indicator tends to one almost everywhere on $\Omega$. Take a compact subset of these points by inner regularity. For any two points in it their translated boxes eventually have more than half their mass in $\Omega$, so the corresponding overlap is positive.

With weight $1_K*\widetilde{1_K}$ the Gram matrix has entries $|\widehat{1_K}(\lambda-\mu)|^2$, writing $\lambda,\mu$ for the full sites. Its row sums are bounded by $B\kappa$ by applying the frame bound to the character at that row restricted to $K$. The diagonal is $\kappa^2$. The absolute off-diagonal contribution is at most $(B\kappa-\kappa^2)\|a\|^2$ by $2|uv|\le |u|^2+|v|^2$. Thus the lower bound is $\kappa(2\kappa-B)>0$. Take a smooth, locally constant majorant supported compactly in $S$.

**Tilings.** For every measurable $U\subset\Omega$, disjointness of the translates and Plancherel give
$$
 \int|\widehat{1_U}|^2|P|^2=|U|\|a\|^2 .
$$
The reflected translation set also packs, by symmetry of overlap. For every unit interval $I$,
$$
 \int_{I\times G}|P|^2\le C\|a\|^2.
$$
Indeed integration on $G$ separates the labels, and in each label one majorizes $1_I$ by a translate of a fixed smooth compactly supported function whose Fourier transform has uniformly bounded absolute row sums on the separated sites.

Choose $K\subset\Omega$ bounded horizontally and contained in finitely many labels, with $|\Omega\setminus K|<1/16$. The sum over integer unit intervals of the suprema on $I\times G$ of $|\widehat{1_K}|^2$ is finite. This follows by the one-dimensional Sobolev inequality and Plancherel for each of the finitely many horizontal pieces and their products by the coordinate. Thus the integral for $K$ outside a large compact strip costs at most $\|a\|^2/16$. The remainder costs that much even globally by disjointness. The squared triangle inequality bounds the tail for $\Omega$ by $\|a\|^2/4$. Within the strip, where $|\widehat{1_\Omega}|^2$ is below a sufficiently small positive threshold the cost is at most $\|a\|^2/4$ by the unit-strip bound. Majorize the retained weight by a smooth, locally constant function compactly supported in $S$. This proves (4).

By compactness and local constancy in the construction one open subgroup $H$ works for the vertical invariance of $\rho$. Put $D=H^\perp$, a finite group. The horizontal Fourier kernel with vertical coefficients of $\rho$ vanishes on differences outside $D$. Thus all interpolation can be performed within a coset $\gamma_0+D$. Relabel that coset by $D$. The available region on $\mathbb R\times(G/H)$ is
$$
 S_H=\{(\xi,g+H):\{\xi\}\times(g+H)\subset S\}.
$$
It is open, contains the full strip about zero, and contains the compact support of the descended $\rho$. Tests supported on this coset use (2) independently of the other cosets: more precisely, use test labels in $D$ and evaluate the convolution at output labels in $\gamma_0+D$. Translation in the label variable only modulates the transform and does not change the support condition. Formula (4) holds on every such block with identical constants, because the common character factor in $P$ has modulus one.

## 3. Uniformity across infinitely many blocks

In the finite number of labels in a block, take the arrays (3) and their bilateral shifts in the index $i$. A shift by $j$ reindexes and translates horizontally by $-j/B$. Take the compact closure of the arrays from all solutions, blocks and shifts, in the product of copies of $[-C_0,C_0]$. Separation, the testing identity for block tests, and (4) persist by rapid decay or finite support of the coefficients.

For each label separately take the primitive
$$
 F_\gamma(x)=i-Bx\quad(\lambda_{i,\gamma}\le x<\lambda_{i+1,\gamma}).
$$
It is uniformly bounded. Its convolution with the fixed horizontal low-pass probability density from Section 1 is a constant by (2). This constant is invariant under the index shift just described and continuous on the compact space by dominated convergence. The constants can differ between blocks.

Consider only pairs of arrays with equal constants in each corresponding label, a closed condition which holds in particular for any two shifts of a common block. For the primitive differences $D_\gamma^0=F_\gamma-F'_\gamma$ and every admissible block test $h$ we have
$$
 \sum_{\gamma\in D}\int D_\gamma^0(t)h(t,\gamma)\,dt=0 .
 \tag{5}
$$
Indeed the corresponding convolution is constant by (2), and smoothing horizontally by the fixed low-pass density gives zero by the equality of the constants. Reflection of the test is allowed by symmetry. In a single label the primitive difference is the locally finite sum of oriented intervals from the first sites to the corresponding second sites. In particular its Fourier transform vanishes near zero.

We recall the cardinal estimate to make its uniformity explicit. Index all sites in a block by pairs $(i,\gamma)$. The Gram matrix of (4) has entries rapidly decaying in the difference of integer indices and is bounded below uniformly. Its inverse has the same decay: conjugate by the diagonal phases $e(iu)$, differentiate in operator norm using the summable row and column bounds, and differentiate the inverse. Taking entries gives the claim at every order. Combining the kernel sections of $\rho$ with the columns of this inverse gives functions $h_{i,\gamma}$ interpolating one at that site and zero at every other site, with transform supported in the descended support of $\rho$. They and their horizontal derivatives decay faster than any power of the distance from $\lambda_{i,\gamma}$, uniformly in all labels and blocks. This follows by summing the two rapid decay estimates and using (3).

If two such arrays differ by at most $\epsilon$ in every label for all nonnegative indices, set
$$
 r_j=\sup_{i\ge j,\gamma\in D}|\lambda'_{i,\gamma}-\lambda_{i,\gamma}|.
$$
For positive large $i$ multiply the cardinal function by
$$
 w((t-\lambda_{i,\gamma})/i)^{2i},
$$
where $w$ is the transform of an even smooth probability density supported sufficiently near zero. The support in frequency stays in $S_H$ by compactness, and the first derivative retains the uniform decay bound. The factor is exponentially small for $|t-\lambda_{i,\gamma}|\ge i/(8B)$, by strictness of the triangle inequality away from zero. Apply (5). Indices below $\lfloor3i/4\rfloor$ contribute exponentially little. In the remaining oriented intervals Taylor expansion leaves only the selected displacement to first order and a sum of squared displacements with uniformly summable weights. Thus
$$
 r_j\le C_1 r_{\lfloor3j/4\rfloor}^2+C_2 e^{-c j}.
$$
Choose $\epsilon<1/(2C_1)$. Taking limits gives $r_j\to0$, and induction gives exponential decay, as in [Section 4 of the line proof](../PeriodicConfigurations/Periodicity.md). In detail choose $A_0$ with $C_1A_0<1/4$, take $N$ large with $r_N<A_0/2$ and $C_2e^{-cj/2}\le A_0/2$ for $j\ge N$, then choose $0<\beta\le c/2$ small enough for $r_j\le A_0e^{-\beta j}$ on $[N,2N]$. For $j>2N$ use $2\lfloor3j/4\rfloor\ge j$.

Each $D_\gamma^0$ is bounded with exponentially integrable right tail. Its Fourier gap forces it to vanish: the transform of $D_\gamma^0(t)/(1+t^2)$ is holomorphic in an upper strip and continuous to its boundary. On the gap its boundary values solve $L''=4\pi^2L$ distributionally. Subtract the corresponding entire linear combination of $e^{\pm2\pi z}$ and reflect across the gap. Analytic uniqueness and decay at both real ends give $L=0$. Thus the arrays agree in every coordinate, including the indexing.

By compactness of the **pairs with equal constants** there is one $N_0$ such that closeness within $\epsilon$ on $0,\ldots,N_0$ implies closeness within $\epsilon$ at $-1$, in all labels. Otherwise a limiting pair would agree by the preceding result and differ by at least $\epsilon$ at $-1$. For any finite collection of distinct shifts of one block, take $T$ so large that each pair separates by more than $\epsilon$ somewhere in $[0,T]$. By backward propagation each pair must separate somewhere in $[T,T+N_0]$. Packing that fixed finite-dimensional cube gives one bound $M$ for the number of shifts of **each** block. No comparison of constants between different blocks is needed.

Every block therefore has index period at most $M$. Taking $m=\operatorname{lcm}(1,\ldots,M)$ gives the simultaneous horizontal period $m/B$ on the entire dual group, as asserted.
