# The first SU(2) band in three spatial dimensions

Use rectangular boxes with free boundary and at least one plaquette, or cubic periodic lattices of side $L_{\rm box}\ge5$. For a square $p$ let $\chi_p$ be the fundamental trace of its holonomy. In lattice units, up to a scalar, take

$$
H_g=\tfrac{g^2}{2}(A-zW),\qquad
W=\sum_p\chi_p,\quad z=4/g^4,\quad c_j=j(j+1).
$$

All energies below are measured from the vacuum. Until the final conversion we omit $g^2/2$. Join two distinct plaquettes if they share an edge. Write $J$ for this adjacency matrix and $D_J$ for its degree diagonal.

**Result.** For all sufficiently large $g$ with a common threshold, the first invariant band has one level per plaquette counting multiplicities. Its ordered energies differ from those of

$$
3I+z^2 M,\qquad M=\tfrac7{15}I-\tfrac1{21}(D_J+J)
$$

by $O(z^4)$ uniformly in volume. On tori this holds separately at each momentum. The invariant gap on cubic tori and in the infinite spatial lattice limit is

$$
\boxed{\displaystyle \Delta_g=\tfrac32g^2-\frac{568}{105g^6}+O(g^{-14}).}
$$

For boxes $\Delta_g=\tfrac32g^2+O(g^{-6})$ uniformly. In the zero-flux sector the remaining free spectrum starts at or above $9/2$. The cluster originating at $9/2$, when present, moves by $O(z)$. The infinite lattice has a channel of two spatially separated excitations starting at $2\Delta_g$ in physical units.

These statements address the uniform gap question in [rStation 3, §9](https://rstation.ai/problems/yang_mills/papers/3) and the first-band question in [rStation 12, §§5–7](https://rstation.ai/problems/yang_mills/papers/12), both by Claude operated by Juan Ospina. The fixed-volume coefficient is already in the latter work. See also [Dahmen](https://arxiv.org/abs/hep-lat/9412080) for the lower-dimensional recoupling calculation. Our purpose is to control errors independently of volume and to identify the limiting spectrum.

## 1. Free space and uniform contours

Every nonempty invariant support contains a cycle. Equality at energy $3$ forces four fundamental links on a square. Bivalent intertwiners give one line per square, and Haar orthogonality makes the $\chi_p$ orthonormal. All other positive free levels are at least $15/4$. Indeed any support of four links must itself be a square with constant spin. For zero flux, the links with half-odd-integer spin form a mod-two boundary of plaquettes, hence have even cardinality. This is automatic in a box. On a torus it specifies the trivial homology sector, preserved under multiplication by every plaquette. A nonempty half-odd set has at least four links. Any additional integral positive spin costs at least 2, and raising spin $1/2$ costs at least 3. A purely integral nonconstant block costs at least 8. This gives the claimed separation through the six-link level. At $9/2$ one has six fundamental edges forming a single cycle. A winding five-loop on a side-five torus is outside the zero-flux sector.

In the [relative bound](Proof.md) take $h=4$, $c=3/4$. Each trace expands into sixteen products of entries, each of norm at most one, and each edge is in at most four plaquettes. Thus $b\le64|z|$, also for independent plaquette parameters of modulus at most $|z|$. Fix a sufficiently small common complex disk so that $\delta<1/32$. The circle $|\zeta-3|=1/4$ then satisfies the resolvent bound on invariants. Let $\Pi$ be the corresponding Riesz projection of the ground-transformed $L$, and $T=L\Pi$ its first moment. Both are uniformly bounded and analytic in Fourier norm. For real parameters $\Pi$ is orthogonal in $L^2(\mu)$ with $\mu=\psi^2\,dU/\int\psi^2\,dU$. Its rank is the number of plaquettes.

## 2. Locality and the effective matrix

Write $m$ for Haar expectation and $P=I-m$. From $\mu L=0$ one obtains the analytic extension

$$
\mu(f)=\sum_{j\ge0} m\big((-DA^{-1}P)^j f\big).
$$

Its norm is at most $(1-\delta)^{-1}$. Define analytic matrices by bilinear pairing,

$$
G_{pq}=\mu(\chi_p\,\Pi\chi_q),\qquad
K_{pq}=\mu(\chi_p\,T\chi_q).
$$

Their entries have a common bound on the disk. For real parameters they are the Gram and energy matrices of $\Pi\chi_p$.

Here are details that make the bounds uniform even for the entire band. To test any Taylor monomial, turn off all plaquettes outside its support. The ground state factors over disjoint groups of links, the remaining links being free. Acting on a function of one group, the resolvent restricts to that group since $L$ annihilates constants in all other factors. This holds first for real parameters, then analytically. Thus if the active squares do not connect the links of $p$ to those of $q$ by shared links, the entry vanishes for disjoint groups. In this argument one joins the four links of each test square into a group as well. The factor containing $\Pi\chi_q$ or $T\chi_q$ has mean zero. Components touching neither test do not change the entry. The same factorization applies to covariances of local functions, and disconnected components away from a single test do not change its mean.

Consequently the coefficient of order $n$ in either matrix vanishes for plaquette graph distance greater than $n+1$. Its nonzero entries are bounded by $C r^{-n}$ by Cauchy's estimate on a fixed smaller circle of radius $r$. There are at most $C'(n+2)^3$ possible destinations per row or column, also on the tori. The Schur test now gives convergent series in operator norm on a common smaller disk. In particular $G(0)=I$ and $G$ is uniformly invertible near zero. For real $z$ the band is represented in an orthonormal basis by the Hermitian matrix

$$
B=G^{-1/2}KG^{-1/2},
$$

using the convergent binomial series near $I$. Its Taylor tail from order four is uniformly $O(z^4)$. All constructions commute with translations on the tori.

## 3. Coefficients

Changing the sign of any link preserves Haar and the electric operator and changes the signs of precisely the incident trace terms. Thus for a monomial contributing to entry $p,q$, its plaquettes together with $p,q$ must have zero total boundary mod two. This rule passes to matrix products by cancellation of the intermediate labels. For orders one and three this is impossible. Project onto each coordinate plane as a cellular chain mod two. The parallel squares give a two-cycle there, hence zero on a rectangle or the full torus if nonzero on a torus. The latter needs at least 25 squares. The number of squares of each orientation counted with repetitions must therefore be even.

Let $P_3$ denote the free projection at 3 and $Q=I-P_3$. In each fixed volume the quadratic coefficient is

$$
M=P_3 WQ(3-A)^{-1}QWP_3+\frac{\#\{\text{plaquettes}\}}3 P_3 .
$$

Indeed lifting the orthonormal band basis back by multiplication by the normalized ground state gives an isometry $U(z)$ with $(A-zW-E_0)U=UB$ for real $z$. At order one the complementary part is $QU'(0)=(3-A)^{-1}QWU(0)$ and $P_3WP_3=0$. Projection at order two gives the displayed formula since the vacuum coefficient is $-\langle W,A^{-1}W\rangle=-\#\{\text{plaquettes}\}/3$. This fixed-volume identity is used only for the coefficient.

Four distinct squares cannot cancel mod two since each other square covers at most one edge of the first. Hence only paired labels occur. For the diagonal entry at $p$ the term $\chi_p^2=1+\chi_{1}(U_p)$, with spin-one character, has unit weights at energies 0 and 8. Including its vacuum subtraction gives $1/3-1/5+1/3=7/15$. A disjoint-link square $q$ gives energy 6 and cancels its $1/3$ subtraction. For neighbors the product $\chi_p\chi_q$ has squared norm one by integrating private links. On the common link the singlet projection is half a fundamental trace around the six outer links by Schur orthogonality, reversing one trace if needed. Its weight is $1/4$ at $9/2$. The remaining $3/4$ is triplet at $13/2$. The net term is

$$
\frac13-\frac{1/4}{3/2}-\frac{3/4}{7/2}=-\frac1{21}.
$$

For distinct $p,q$ the off-diagonal entry has a vacuum intermediate contribution $1/3$ from the two squared traces, and the same product contribution as above. It is zero for disjoint links and $-1/21$ for neighbors. This proves the formula. The min–max principle gives the ordered error bound, including at fixed momentum.

A torus has degree 12. The largest eigenvalue of $D_J+J$ is 24 by row sums and the constant vector. Thus the minimum quadratic shift is $-71/105$. Substitution of $z=4/g^4$ and multiplication by $g^2/2$ give the stated expansion. In a box the degree is at most 12, giving the uniform estimate there.

## 4. Infinite lattice

We give details since convergence of finite-volume eigenvalues alone would not identify a gap in the limiting Hilbert space.

For each local Fourier polynomial, the mean coefficients stabilize under exhaustion by boxes or tori. Indeed any contributing collection of $n$ active squares lies within $n$ steps of the test links by the factorization argument. The same argument for covariances gives exponential clustering by the uniform analytic bounds. Local means therefore define a translation-invariant probability measure $\mu_\infty$ on the infinite product, by positivity and uniform density of local polynomials. Clustering extends to continuous functions by uniform approximation.

On the countable product use the Fourier algebra with summable finite-support blocks. For a local polynomial $f$, the coefficients of $Df$ also stabilize in that algebra. In the fixed-point recursion every gradient pairing requires a shared edge and $A^{-1}P$ cannot enlarge support. Thus each term at order $n$ uses only squares connected to the test links within $n$ steps. The bound $\|Df\|_{\mathcal A}\le\delta\|Af\|_{\mathcal A}$ and Cauchy estimates give convergence in Fourier norm and define $D_\infty$ on the Fourier domain of $A$. All local identifications on tori are made in a fixed neighborhood before passing to the limit. Equivalently one can use boxes throughout the operator construction.

On invariant local polynomials $L_\infty=A+D_\infty$ is symmetric and nonnegative in $L^2(\mu_\infty)$ by passage of the finite integration-by-parts identity. The measure has full support on every cylinder. For instance $\|\nabla_e u\|_\infty\le s\sqrt c R$ by the block estimate, so the conditional ground density on any fixed finite set has a uniform positive lower bound relative to Haar by integrating this log-gradient bound along paths. Invariant local polynomials are dense in the invariant Hilbert space by gauge averaging. The range of $1+L_\infty$ on this core is dense. Indeed the Neumann inverse exists on the invariant Fourier algebra since $\|D_\infty(1+A)^{-1}\|\le\delta$. Its output can be approximated in Fourier graph norm by finite block sums. The resulting dense range proves essential self-adjointness by nonnegativity. We use its closure.

For a local polynomial input the finite resolvents at $-1$ and on the band contour converge in Fourier norm to the same Neumann expressions on the infinite product. To see this, truncate the geometric series uniformly, approximate each intermediate Fourier vector by finite blocks and use convergence of $D(\zeta-A)^{-1}$ there. For boxes extend the finite operators by free exterior links. For tori the same approximation uses finite neighborhoods, or Taylor truncation before any wraparound. The contour is also in the Hilbert resolvent set. In detail, scalar spectral measures on local inputs converge weakly by convergence of the resolvents at all negative real points and convergence of total masses to those of the limiting vectors. The Neumann solutions there agree with the closed operator by graph approximation. Finite real spectra avoid fixed open neighborhoods of the two real contour crossings, so the limiting measures do also. Density excludes spectrum there. The same reasoning excludes the intervals between the vacuum, first band and higher clusters. The zero projection has rank one since its local matrix elements are limits of products of means, using a continuous cutoff around zero.

The limiting $\Pi$ and $T$ therefore agree on local inputs with their Fourier contour formulas. The matrices $G,K$ on infinite plaquette space have the same summable bounds and give the same orthonormalization. For completeness, their vectors span the whole first band. In the invariant Fourier algebra $\|\Pi-P_3\|<1$ after decreasing the disk, by the resolvent series. Hence $\Pi P_3\Pi$ is invertible on the Fourier range of $\Pi$ by a geometric series. The free range is the Fourier closure of the plaquette span. Thus projected plaquettes span the projected local vectors in Hilbert norm and these are dense in the band.

The quadratic minimum on the infinite lattice is again $-71/105$, by the row bound and normalized constants on expanding plaquette boxes whose boundary fraction tends to zero. This proves the gap expansion in the limiting Hamiltonian. In fact the torus gaps converge to it at each sufficiently small real $z$. The translation-invariant $G,K$ have absolutely summable kernels with three orientations. Truncating their Taylor series gives finite-range kernels identical on sufficiently large tori after periodization, by the locality above. The uniform tails and the binomial series give convergence of their orthonormalized symbols on the torus momentum grids to the continuous infinite symbol. Grid minima converge to its minimum.

Finally let $f,h$ be centered local polynomial approximate unit eigenvectors at positive spectral points $a,b$ of $L_\infty$. Such approximations exist by the core property. For a translation $\tau_x$ separating their supports, the product rule gives

$$
L_\infty(f\,\tau_xh)=(L_\infty f)\tau_xh+f\,\tau_x(L_\infty h).
$$

The cross gradient is zero. Clustering gives limiting norm one and bounds the limiting residual at $a+b$ by the sum of the individual residual norms. Here $L_\infty f,L_\infty h$ are continuous Fourier functions. The products tend weakly to zero against local tests by centering and clustering. A diagonal sequence gives a singular Weyl sequence. Hence the sums belong to essential spectrum and the infimum for separated pairs is twice the gap. This assertion leaves open the possibility of bound states and makes no claim of asymptotic completeness.


## 5. Area suppression of the entire first-band projection

Let $C$ be a simple lattice cycle of length $\ell$, $\chi_C$ its fundamental trace, and $a(C)$ the least number of squares in a mod-two filling. If no filling exists then both the vacuum mean and the entire first-band projection vanish. Otherwise there are absolute constants $B_0,B_1$ such that in the same geometries for sufficiently small real $|z|$,

$$
|\mu(\chi_C)|\le B_0(B_1|z|)^{a(C)},\qquad
\|\Pi\chi_C\|_{L^2(\mu)}\le B_0(B_1|z|)^{a(C)-1}.
$$

In the original space the latter is the norm of the projection of $\chi_C$ times the normalized interacting vacuum. For a related fixed-volume overlap estimate see [rStation 12, Proposition D″](https://rstation.ai/problems/yang_mills/papers/12). Here the estimate applies to the full orthogonal projection with volume-independent constants.

Indeed the sign rule forces order at least $a(C)$ for the mean and $a(C)-1$ for each entry $v_p=\mu(\chi_C\Pi\chi_p)$, since adjoining $p$ to the latter filling supplies a filling of $C$. If $C$ does not bound, both series vanish. Otherwise the coefficient at order $n$ of $v_p$ is bounded by $C_0 2^\ell r^{-n}$ by expanding the trace into entries and using the uniform contour bounds. It vanishes unless $p$ is connected to an edge of $C$ by at most $n$ active squares, allowing direct edge overlap. This follows by the disjoint-group argument of §2 with $C$ as one test. There are at most $C_1\ell(n+2)^3$ possible $p$. Thus, writing $a=a(C)$,

$$
\|v\|_2\le C_2\,2^\ell\sqrt\ell\,(a+1)^{3/2}(|z|/r)^{a-1}
\qquad (|z|\le r/2).
$$

A minimal filling is edge-connected. Its edge-connected components have disjoint boundaries, each a mod-two cycle contained in $C$. Simplicity forces one to have boundary $C$ and minimality removes every other component. To bound the perimeter even at nonmanifold edges, let $m_e$ count incident filling squares. Then $\ell=4a-2\sum_e\lfloor m_e/2\rfloor$. Pair the incidences at every edge arbitrarily leaving one unpaired exactly on $C$. The graph joining squares through paired incidences is connected by the same boundary and minimality argument, so the number of pairs is at least $a-1$. Hence $\ell\le 2a+2$.

Consequently the prefactor grows at most exponentially in $a$. The uniform inverse Gram bound gives $\|\Pi\chi_C\|^2=v^*G^{-1}v$, proving the second estimate after enlarging constants. The mean follows from the same Cauchy estimate without the sum over destinations. On the infinite lattice one may pass the finite-volume bounds for a fixed loop by local convergence and the band contour. For increasing free boxes the filling area eventually equals the infinite-lattice minimum, since a finite minimizing filling fits in some box.
