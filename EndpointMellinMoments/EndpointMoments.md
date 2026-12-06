# Endpoint periods, Hecke heights and the central Mellin moments

Let $E/\mathbb Q$ have conductor $N$ and normalized newform $f$. Set $A(z)=\Lambda_E(1+z)$, $M_k=A^{(k)}(0)$ and $r=\operatorname{rank}E(\mathbb Q)$. The target is $M_k=0$ for $k<r$ and $M_r\ne0$. An arbitrary independent tuple of length $h$ only certifies $r\ge h$. A claim of nonvanishing at the length of every independent tuple would give conflicting orders on nested independent tuples. The terminal claim concerns the dimension of the whole endpoint space.

## Arithmetic endpoints inside a formula for the moments

Fix a rational modular parametrization $\phi:X_0(N)\to E$ sending $\infty$ to the origin, and put $\eta=2\pi i f(z)\,dz$. Its pullback of a Néron differential is a rational multiple of $\eta$. Thus the integral along a path, taken modulo the absolute periods and with this fixed scalar, is the elliptic logarithm of the difference of its endpoint images. Marking $P_1,\ldots,P_h$ with moves that add or subtract one generator specifies a subgroup of $E(\mathbb Q)$. Independent marked points give independent logarithms modulo absolute periods, even over $\overline{\mathbb Q}$, by the analytic subgroup theorem. For the latter assertion, a relation defines a proper algebraic Lie hyperplane for the logarithms and an endomorphism-field basis of the periods on a power of $E$. The analytic subgroup theorem and Poincaré reducibility give a nonzero row of geometric endomorphisms killing the vector. Exponentiating eliminates all coefficients of the marked points: in the CM case subtract the conjugate relation and use independence of the rational points modulo torsion. The remaining relation on the period basis is trivial. [Huber and Wüstholz](https://arxiv.org/abs/1805.10104).

Write $g(u)=e^u f(i e^u/\sqrt N)$. Mellin transformation gives $A(z)=\int_{\mathbb R}g(u)e^{zu}du$, with rapid decay at both ends, and Fricke gives $g(-u)=\epsilon g(u)$. Put $U(t)=\int_t^\infty g(u)\,du$. This is $-\sqrt N/(2\pi)$ times the integral of $\eta$ from $i e^t/\sqrt N$ to $\infty$. Integration by parts yields, for each $k\ge1$,
$$
M_k=k(1+\epsilon(-1)^k)\int_0^\infty t^{k-1}U(t)\,dt.
$$
The zeroth moment is the ordinary cusp-to-cusp integral. [Buhler, Gross and Zagier, §4](https://people.mpim-bonn.mpg.de/zagier/files/doi/10.2307/2007967/fulltext.pdf).

**Finite endpoint formula.** Suppose $E(\mathbb Q)$ contains a nontorsion point. Fix any nontorsion $P\in E(\mathbb Q)\cap E(\mathbb R)^0$ and any positive integer $b$. There exist finitely many $t_i>0$ and positive real numbers $w_i$, with $\sum_i w_i=1$, such that the algebraic points $x_i$ represented by $i e^{t_i}/\sqrt N$ all satisfy $\phi(x_i)\in\langle P\rangle$, and simultaneously for $1\le k\le b$,
$$
M_k=k(1+\epsilon(-1)^k)\sum_i w_i e^{t_i}t_i^{k-1}U(t_i).
$$
One can take at most $b+1$ nodes for this statement. Alternatively one may require any finite list of admissible nodes to occur with positive weight, allowing additional nodes. In particular with the whole rational point group allowed, endpoints spanning its full rational rank can be included.

Indeed $E(\mathbb R)^0$ is a circle and $\langle P\rangle$ is dense in it. A nontorsion point can always be doubled to put it in this component. The image of the positive imaginary half-geodesic lies in the identity component because its limit at $\infty$ is the origin and modular conjugation fixes it pointwise. On every open segment the nonconstant real analytic map $\phi$ has a subinterval on which its image is open in the circle. Thus admissible $t$ are dense. Their lifts are algebraic since $\phi$ is finite over $\mathbb Q$ and its image there is rational.

Take probability measure $e^{-t}dt$ on $(0,\infty)$ and the continuous bounded real vector $v(t)=(e^t t^{k-1}U(t))_{1\le k\le b}$. Its mean belongs to the closed convex hull of the vectors on the dense set. It is in the relative interior of that closed hull: any supporting affine functional nonnegative on the hull and zero at the mean must vanish everywhere on the image by continuity and full support. In finite dimension the relative interior of a convex set agrees with that of its closure. Thus the mean belongs to the convex hull itself. Carathéodory's theorem gives the claimed finite positive representation after zero weights are discarded. To include prescribed admissible nodes, assign them sufficiently small positive weights and divide the residual mean by the remaining mass. It stays in the same relative interior. To include a rational basis up to finite index, double independent generators into the identity component. In an open image arc put a nonzero multiple of the first generator and, for each other generator, its sum with a suitable multiple of the first. Density of the cyclic subgroup supplies all those multiples. Their independence is preserved.

This gives actual relative periods for the same form in the moments. The formula remains true with every endpoint in one cyclic subgroup even when the curve has larger rank. Moreover its weights are real. Independence over algebraic scalars cannot force its real weighted sums to vanish.

## A pairing that retains all the independent points

Let $D_i=\phi^*([P_i]-[O])$ in the Jacobian of $X_0(N)$, let $q=\phi_*$, and let $d=\deg\phi$. Then $qD_i=dP_i$. Use the Hecke action convention for which pullback of differentials is the usual action on cusp forms; at bad primes use the corresponding $U$-operator. The relation $qT_n=[a_n]q$ follows from $T_n f=a_nf$ and the fact that in characteristic zero a homomorphism of abelian varieties is determined by its differential. If $G=(\langle P_i,P_j\rangle_{\rm NT})$ is the Néron–Tate height matrix, then
$$H_n=(\langle qD_i,qT_nD_j\rangle_{\rm NT})_{ij}=d^2a_nG.$$
Put $c=2\pi/\sqrt N$ and $W_{n,k}=(1+\epsilon(-1)^k)\int_1^\infty e^{-cnt}(\log t)^k\,dt$. The split Mellin formula and absolute convergence of the Fourier expansion on this half-line give
$$\sum_{n\ge1}W_{n,k}H_n=d^2 M_k G.$$
All ranks and all orders $k$ are allowed. For independent $P_i$ the matrix $G$ is positive definite. The resulting matrix has full rank if $M_k\ne0$ and is zero if $M_k=0$. This exhibits an actual Hecke-equivariant use of all the endpoint heights and identifies its exact limitation. The eigenrelation has left the unknown Mellin moment as a scalar factor. Taking a determinant raises that scalar to a power and does not decide if it vanishes. The Gross–Zagier theorem gets beyond this factorization for the first derivative by identifying the height of a distinguished Heegner point with a derivative. No analogous identity in arbitrary rank has been established here. [Modular parametrizations and Eichler–Shimura](https://www.math.mcgill.ca/darmon/pub/Articles/Research/36.NSF-CBMS/chapter.pdf), [Gross and Zagier](https://doi.org/10.1007/BF01388809).

## An exact sufficient condition involving one raw moment

Fix a prime $\ell\nmid N$. For $j\ge0$ use the degeneracy map represented by $z\mapsto\ell^j z$ from $X_0(N\ell^j)$ to $X_0(N)$ and compose it with $\phi$. The resulting parametrizations all have target $E$. Under pullback the differential is represented by $f_j(z)=\ell^j f(\ell^jz)$. Define the single degree-$r$ functional with one fixed normalization at every level,
$$B_r(j)=\sqrt N\int_0^\infty f_j(it)(\log(\sqrt N\,t))^r dt.$$
This is a raw integral, defined even if every candidate lower derivative is unknown. Changing variables gives the **exact polynomial**
$$
B_r(j)=\sum_{k=0}^r {r\choose k}(-j\log\ell)^{r-k}M_k.
$$
If the central order $m$ is at most $r$, this polynomial has degree $r-m$; if $m>r$, it is identically zero. In particular, for the original primitive elliptic $L$-function,
$$
m=r\quad\Longleftrightarrow\quad
0<\limsup_{j\to\infty}|B_r(j)|<\infty .
$$
Sublinear growth along even one unbounded subsequence suffices for $m\ge r$. Once that bound holds, $B_r$ is constant, and any single nonzero value gives $m=r$. Equivalently the degree-$r$ functional on the span of $f_0,\ldots,f_r$ must send $\sum b_j f_j$ to $C\sum b_j$ with $C\ne0$. Agreement at $r+1$ distinct indices suffices because $B_r$ has degree at most $r$.

The point-height matrix can be transported through all these parametrizations without growth: if $\phi_j$ has degree $d_j$, then $(\phi_j)_*(\phi_j)^*([P_i]-[O])/d_j=P_i$ in the rationalized group. This proves uniform boundedness of the normalized **arithmetic** height matrix. The identity for $B_r$ requires uniform boundedness and survival for the **Mellin** functional. The Hecke pairing above does not transfer the first estimate to the second. Calling $B_r(0)$ a leading coefficient at this stage would assume precisely the unknown lower vanishings.

One can see explicitly what finite marked differences achieve. A single degree-raising difference $f-\ell f(\ell\,\cdot)$ multiplies $A(z)$ by $1-\ell^{-z}$ with the common normalization. Applying $h$ such differences increases its order by exactly $h$, for every nonzero $f$. Each difference acts on a combination of actual pullbacks. Its extra zeros belong to the combination; they supply no divisibility of $A(z)$ itself. The analogous augmentation divisibilities for Kato classes concern cyclotomic or finite-group derivatives, and the passage to the raw archimedean functional remains an independent issue. [Burns, Kurihara and Sano](https://doi.org/10.2969/jmsj/90699069).

These are symbolic comparisons valid uniformly for rational elliptic curves, with positive rank required only for the dense-endpoint formula. They establish neither of the missing higher-rank implications for arbitrary $E$. [Kezuka and Zagier, discussion of the rank conjecture](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf).

## The same complete endpoint space can support different orders on oldforms

This is a uniform statement about test vectors on modular curves. It concerns exactly which input must be kept when using endpoint periods. For every $E$ and $R\ge1$, use the common source $X_0(N\ell^R)$. Let $\pi_i$ denote the degeneracy map represented by $z\mapsto\ell^i z$. For $0\le j\le R$ take the elliptic-valued morphism
$$\Phi_j=\sum_{i=0}^j(-1)^i{j\choose i}\,\phi\circ\pi_i$$
where addition is the elliptic group law. For an invariant differential $\omega$ the group law pulls it back to the sum of the differentials on the factors. Therefore $\Phi_j^*\omega=c\,2\pi i(1-\ell V_\ell)^jf(z)\,dz$, with $V_\ell f(z)=f(\ell z)$ and the same normalization $c$ as for $\phi$. Each differential has first Fourier coefficient one before this common scaling. In particular each morphism is nonconstant and finite.

All these maps give precisely the same relative period space inside $\mathbb C/\overline{\mathbb Q}\Pi_E$, where $\Pi_E$ is the period lattice of $\omega$. Indeed each trace divisor maps to a rational elliptic point. Conversely a closed point above any $P\in E(\mathbb Q)$ has degree $e\le\deg\Phi_j$ and projects under trace to $eP$ (with the path based at the cusp mapping to zero). All absolute periods span $\overline{\mathbb Q}\Pi_E$ after the common scaling, since some positive multiple of every closed elliptic homology loop lifts. Taking the same degree cutoff $\max_j\deg\Phi_j$ for every map therefore suffices.

Yet the completed Mellin functions with the same normalization are $(1-\ell^{-z})^jA(z)$ and their central orders are $m+j$, where $m$ is the central order of the primitive form. Using the common higher-level completion multiplies all these germs by the same analytic unit. Thus even the embedded full endpoint space, not only its dimension, does not determine the Mellin order across modular parametrizations of the same elliptic curve. The BSD question singles out the **primitive newform**, so this theorem is not a counterexample to BSD. It proves that any all-rank endpoint proof must use information that distinguishes this primitive differential inside its degeneracy family.
