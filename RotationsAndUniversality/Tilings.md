# Multiple tilings on rotated lattices in every dimension

Call a lattice rational up to scale if a positive scalar multiple of its Gram matrix is rational. For $d\ge2$ consider any full lattice $L$ in $\mathbb R^d$ contained with finite index in an orthogonal sum
$$
 \Lambda\oplus M
$$
where $\Lambda$ is planar and rational up to scale, and $M$ is **any** full lattice of the perpendicular space. For $d=2$ take $M=\{0\}$. All lattices rational up to scale in any dimension qualify. Indeed Gram–Schmidt over the rationals produces an orthogonal basis in the rational span with rational ratios of squared lengths. Dividing its members by a common integer clears denominators in the original generators' coordinates.

**Theorem.** Fix such an $L$ and a countable collection of measurable sets of positive finite volume. The rotations $U\in SO(d)$ for which one can achieve
$$
 \sum_{i=1}^n\sum_{j\in L} c_{ij} 1_{S_i}(x-b-aUj)=1
 \qquad\text{for almost every }x
 \tag{1}
$$
form a Haar-null countable union of closed sets. Here $S_1,\ldots,S_n$ are **any finite selection** from the collection, $a>0$, $b\in\mathbb R^d$, and the $c_{ij}$ are arbitrary nonnegative real numbers. All these choices can vary with $U$. In particular the exceptional set is meagre. The conclusion also holds for a countable menu of lattice shapes.

This covers multiple tilings at every positive integral level, allowing omissions, repetitions and overlaps. There is no lower bound on the positive weights. Already for a single set, almost every orientation fails at **every** multiplicity and **every** scale. The tiles stay fixed in the ambient space.

For the measurable Steinhaus problem see [Kolountzakis and Wolff](https://eigen-space.org/ps/kw.pdf) and [Kolountzakis and Papadimitrakis](https://arxiv.org/abs/math/0009207) on all rotations, in particular the higher dimensional obstruction. For two lattices see [the common fundamental domain theorem](https://eigen-space.org/mk/ps/bcfds.pdf). We use two analytic references.

* [S, the square lattice estimates](../PlanarSteinhaus/README.md), Sections 1–3 and the appendix, independently of any first-moment claim for a tile.
* [A, angular nullity for level one](../AnglesAndLimits/Angles.md), Sections 1–4, especially the estimate for unsmoothed tangencies.

In a level-one tiling the part coming from far away cannot overlap the original tile. That argument breaks down as soon as two layers are allowed. Our replacement is an exact integral over the **whole space**. A remote piece necessarily contributes at least one layer to this integral by meeting itself. Yet on compact sets the same integral already exhausts the available mass in the limit.

## 1. A planar reduction and an integral identity

A planar lattice rational up to scale lies inside a rotated, scaled copy of
$$
 \Lambda_D=\mathbb Z\times\sqrt D\,\mathbb Z
$$
for a positive squarefree integer $D$. Use the orthogonal basis above and write the length ratio as a rational times $\sqrt D$, then clear denominators. Passing to a superlattice of finite index multiplies the level of a full-lattice tiling by the index, by summing over cosets. A fixed rotation and dilation can be absorbed by the angular variable and a rescaling of the function.

Let $V=\sqrt D$ and $0\ne f\in L^1(\mathbb R^2)$ be nonnegative and integer-valued almost everywhere. Take a Borel version. Suppose that for a measurable set $E$ of angles of positive measure
$$
 \sum_{j\in\Lambda_D} f(x-R_\theta j)=k \quad\text{a.e. in }x
 \qquad (\theta\in E).
 \tag{2}
$$
Here $R_\theta$ is rotation through $\theta$. Necessarily $k=V^{-1}\int f$ by integration on a cell. In particular $k$ is a positive integer and $0\le f\le k$ almost everywhere.

Write $B$ for the rotational average of the nonzero points of $\Lambda_D$, with uniform angular probability $\mu$, and $P$ for the same average with density $1_E/\mu(E)$. Then $0\le P\le C B$ and
$$
 f+P*f=k .
 \tag{3}
$$
For every nonnegative integrable $v$, Tonelli and symmetry of $P$ give
$$
 \int f(x)(v(x)+(P*v)(x))\,dx = k\int v.
 \tag{4}
$$
Use dyadic annuli $T\le |x|<2T$, with $T=1$ including the disk $|x|<1$. Let $f_T$ be the restriction and $s_T=\int f_T$. Since $f f_T\ge f_T$, (4) yields
$$
 \frac1{s_T}\int f(P*f_T)\le k-1
 \qquad(s_T>0).
 \tag{5}
$$

The translates $P_t$ of $P$ by $t$ satisfy
$$
 \int \psi\,dP_t\longrightarrow V^{-1}\int\psi
 \qquad (|t|\to\infty)
 \tag{6}
$$
for every smooth compactly supported $\psi$. Insert the origin and use Poisson summation on the rotated lattice. The zero dual vector gives the asserted constant. Each nonzero dual vector $\ell$ contributes the angular average of
$V^{-1}\widehat\psi(R_\theta\ell)\exp(2\pi i t\cdot R_\theta\ell)$
with the indicated angular density. For a smooth density, remove short arcs around the two stationary points and integrate by parts on the remainder. Approximation in angular $L^1$ gives the same limit zero uniformly in the direction of $t$ for our density. Rapid decay permits summation, and the removed term $\psi(t)$ eventually vanishes.

## 2. The analytic inputs for a rectangular lattice

We spell out why the estimates from S and A apply for every fixed $D$. Constants may depend on $D$ and the smooth nonnegative compact window $\phi$. Write
$$
 B=\frac1\pi\sum_{n\ge1} r_D(n)\delta(|x|^2-n),
 \qquad r_D(n)=\#\{(u,v)\in\mathbb Z^2:u^2+Dv^2=n\}.
$$
The radial delta integrates against half the angular measure in radians.

For annuli $R\ge\rho$ use the even nonnegative smooth unit-mass mollifier $\omega_L$ of S at inverse scale $L=R^{1-\eta}\rho$ for $\rho\ge R^{1/5}$ and $L=R^{1+\eta}\rho$ otherwise. For some $\eta,c>0$ the following hold.

For $L^2$ functions supported in the indicated annuli,
$$
 \left|\int\phi(B*h_R)(B*h_\rho-\omega_L*B*h_\rho)\right|
 \lesssim R^{-c}\sqrt{\rho/R}\,\|h_R\|_2\|h_\rho\|_2 .
 \tag{7}
$$
For $X,Y$ in those annuli the smoothed kernel satisfies
$$
 \int\phi(x)(\omega_L*B_Y)(x)\,dB_X(x)
 \le C+E_t(y),\qquad \sup_t\|E_t\|_p<\infty
 \tag{8}
$$
for some $p>1$. Here $t$ is either fixed center of sufficiently large radius and $y$ is the other center, allowed to vary across **all** annuli with the ordering of $X,Y$ chosen accordingly, breaking ties consistently. For $\rho<R^{1/5}$ a constant suffices.

For $\rho\le R/16$, $0\le g\le1$ supported in the $\rho$ annulus, $s=\int g$, and $X$ in the $R$ annulus, the unsmoothed bound is
$$
 \int\phi(B*g)\,dB_X
 \lesssim_\epsilon (1+R^\epsilon 1_{\{\rho>R^{1/10}\}})s
                   +R^\epsilon\rho\sqrt{s/R}
 \tag{9}
$$
for all sufficiently small fixed $\epsilon>0$.

### Counting inputs

There are $O(r)$ lattice points in an annulus of radius $r\ge1$ and bounded width, by disjoint fundamental cells. The disk count is $\pi r^2/V+O(r^{2/3})$, by the mollified disk argument in the appendix of S with dual lattice $\Lambda_D^*$ in Poisson summation. Indeed at smoothing radius $r^{-1/3}$ the nonzero dual terms cost
$O(r^{1/2}\sum_{\ell\ne0}|\ell|^{-3/2}(1+r^{-1/3}|\ell|)^{-3})=O(r^{2/3})$.

Put $K=\mathbb Q(\sqrt{-D})$ and let $\chi$ be its quadratic Dirichlet character. An element $u+v\sqrt{-D}$ of norm $n$ generates an integral ideal of norm $n$, with at most $|\mathcal O_K^\times|$ generators per ideal. Unique factorization of ideals gives $e+1$ ideals of norm $p^e$ at split primes, one at ramified primes, and one or zero according as $e$ is even or odd at inert primes. See the [imaginary quadratic ideal class number formula notes](https://people.reed.edu/~jerry/361/lectures/iqclassno.pdf). This gives $r_D(n)\lesssim_D\tau(n)$ for the divisor function $\tau$.

Here is the substitution in the arithmetic part of S. Omit $2$ and the ramified primes from the names split and inert, put $\chi_0=0$ there, and elsewhere put $\chi_0=\chi$. At the omitted primes use the upper bound $e+1$ throughout. For $P_0=|ab|$ with $a,b$ coprime and nonzero, let
$$
 F_{P_0}(j)=
 \prod_{p\mid P_0}(1-\chi_0(p)/p)
 \prod_{\substack{p\mid P_0\\p\ {\rm split\ or\ omitted}}}
 (1+\min(v_p(P_0),v_p(j)))
 \prod_{\substack{p\mid P_0,\ p\parallel j\\p\ {\rm inert}}}p^{-1}
 \prod_{p\mid j}(1+C/p),\quad j\ne0 .
$$
Then (7)–(9) of **S** hold with this weight and $r_D$ in place of $r$.

* In S (8) majorize the representation numbers up to a fixed constant by the multiplicative majorant there with the new prime classes and the omitted-prime rule. The proof by sieving primitive linear forms uses the bound $e+1$, the option of ignoring the inert restriction at content primes and the probabilities of divisibility of the forms. The omitted primes have bounded local expectations even after tilting by the $1/8$ power of the product, since for two primitive forms the probability of total valuation at least $j$ is at most $2p^{-\lceil j/2\rceil}$. Their local expectations before tilting are at least one. Thus the same progression sieve applies including at two.
* In S (7), on $bm-an=j$, an inert $p\mid P_0$ with $p\parallel j$ again forces a residue class or impossibility, since valuation one cannot occur. The product of these primes gives the same progression loss. Removing contents costs at most the second product above at the split and omitted primes. Away from the omitted primes and $jP_0$, two distinct roots give expectation $1+2\chi_0(p)/p+O(p^{-2})$. At $p\mid P_0$ away from $j$ and the omitted primes just one root gives $1+\chi_0(p)/p+O(p^{-2})$. The baseline product stays bounded above and below by Mertens' theorem in arithmetic progressions for the fixed nonprincipal quadratic character. The remaining primes dividing $j$ cost at most $1+C/p$ in the ratio. This gives the same upper bound $O_\xi(N F_{P_0}(j)+N R^{-\xi/8})$ for intervals of progression length $N\ge R^\xi$ in the ranges of S. The single-form argument likewise gives the one-variable interval bound.
* In S (9) the divisor expansion by differences still has coefficients of magnitude at most one after removal of the prefactor. Local averages at split and inert primes cancel the first-order term of that prefactor just as there. At the finitely many omitted primes the mean of $1+\min(v_p(P_0),v_p(j))$ is at most $1+1/(p-1)$, uniformly in $P_0$. Hence their total extra factor is bounded. The divisor-tail and moment estimates for the last product are unchanged.

Consequently the geometric estimate S (10) gives (8). Its level curves are the same Euclidean circles indexed by integers. Its only lattice inputs are the bounded-width annulus count, the divisor bound, the one-variable estimate and the just verified progression and short-average estimates. The tangent calculation A (8)–(11) gives (9) with the same Euclidean Jacobian, annulus count, divisor bound and disk error. In particular, for fixed $X$ its integral of the kernel on the band of distances at most $\gamma\le1$ to the line of centers, with $Y$ varying in the smaller annulus, still costs $O(\rho\gamma)$. The available angular fraction is $O(\gamma/\rho)$ and the total weight of the smaller radii is $O(\rho^2)$.

### Frequency estimate

For (7) we verify all lattice-dependent steps of S (4). The dual lattice is a right-angle rotation of $\Lambda_D$ divided by $V$. The Fourier transform of $B$ is the full rotationally averaged dual comb times $V^{-1}$ minus Lebesgue measure. Thus the disk mass estimate on a band of radius $\lambda$ used in the first line of S (4) is unchanged up to constants. A disk of radius $1/A$ meets $O_D(1+\lambda/A)$ possible squared radii, now in $D^{-1}\mathbb Z$. Each contributes $O_\epsilon(A^\epsilon/(A\lambda))$ on $4\le\lambda\le A^{100}$. Unit disk masses are bounded by rotating and counting lattice points. The local stationary phase argument for the second line uses only the bounded-width count.

For the third line of S (4) the resulting exponential sum is over $\ell\in\Lambda_D$ with phase $\pm s|\ell|$ and the same radial cutoff. In a sector of width $A^{-2\alpha}$, a primitive lattice vector $q$ of length $O_D(A^\alpha)$ with radial component $O_D(A^{-\alpha})$ is available. Apply Dirichlet approximation to the ratio of the smaller to the larger in absolute value of the two radial projections of the basis vectors, and divide by the gcd. Moving within the sector costs $O_D(A^{-\alpha})$. For $|q|<A^{\alpha-\delta}$ the same angular intervals of length $O_D(A^{-\alpha}/|q|)$ suffice. Summing their thickened areas uses $\sum_{0<|q|\le H}|q|^{-1}=O_D(H)$ and gives $O_D(A^{1-\delta}+A^{2\alpha})$ points. For all other sectors parallel lattice lines now have spacing $V/|q|$, giving the same $O_D(A^{1-3\alpha})$ bound on their number per sector. The derivative test on segments uses only the Euclidean phase, length of the step and near tangency. Thus the strict margins in S (5), segment count and power saving are unchanged. The three bounds of S (4) therefore hold with constants depending on $D$. Their dyadic summation there proves (7).


## 3. Escape of one layer and the moment bound

Choose $0\le\phi\le1$ smooth of compact support with $V^{-1}\int\phi f>k-1$. Such a window exists since $\int f=kV$. For $b>1$ suppose that $A^b s_A$ is unbounded over dyadic radii. Take arbitrarily large $T$ with $T^b s_T\ge1$ and
$$
 s_A/s_T\le (T/A)^b \quad(A\le T),\qquad
 s_A/s_T\le (A/T)^{1/2}\quad(A>T).
 \tag{10}
$$
Indeed starting at a record $T_0$ of $A^b s_A$ above one, maximize $A^{-1/2}s_A$ over $A\ge T_0$. The maximizer $T$ has $s_T\ge s_{T_0}$ and $s_A\le s_T$ between them.

Put $J_T(g)=s_T^{-1}\int\phi(B*f_T)(B*g)$. We claim a contradiction follows if
$$
 \lim_{M\to\infty}\limsup_{T\to\infty}J_T\Big(\sum_{A>M}f_A\Big)=0,
 \qquad
 \limsup_{T\to\infty}J_T(g)\lesssim\|g\|_1
 \tag{11}
$$
for bounded nonnegative $g$ on each fixed annulus. Indeed the same bounds with a fixed constant hold for the analogous expression with both $B$ replaced by $P$. For smooth compactly supported $g$ the latter expression tends to $V^{-1}\int\phi(P*g)$ by (6) applied to $\phi(P*g)$, uniformly over the remote centers being averaged. Approximate each $f_A$ on finitely many annuli in $L^1$ by smooth functions supported in their interiors, using the second bound on absolute errors and local finiteness of $P$ for the limiting functional. The first bound and monotone convergence then give
$$
 s_T^{-1}\int\phi(P*f_T)(P*f)\longrightarrow V^{-1}\int\phi(P*f).
$$
Applying (6) to $\phi$ itself and subtracting via (3) yields
$$
 s_T^{-1}\int\phi(P*f_T) f\longrightarrow V^{-1}\int\phi f> k-1 .
$$
This contradicts (5). In particular, no vanishing of $P*f$ on the support of $f$ is needed.

First take $b=1+e$ for $0<e<\min(c,1/2)$. In $J_T(f_A)$ smooth the smaller scale using (7). Since $\|f_A\|_2^2\le k s_A$, (10) bounds the total error by a constant times
$$
 \sum_{A\le T}T^{-c}(T/A)^{e/2}
 +\sum_{A>T}A^{-c}(T/A)^{1/4}=o(1).
$$
The smoothed tail is bounded by $O_k(s+s^{1-1/p})$ where $s=\sum_{A>M}s_A$, by (8) and Hölder against the tail of $f$, averaging $t$ against $f_T/s_T$. On a fixed annulus the smoothing error against $g$ is $O_g(T^{-c+e/2})$ by $s_T\ge T^{-1-e}$ and (7), while the smoothed kernel is bounded. This proves (11), giving
$$
 s_A\lesssim A^{-1-e}.
 \tag{12}
$$

Now take any $b>1+e$. For $A>T/16$ the same estimates apply since the first ratio in (10) there costs at most $16^b$. The entire contribution from these annuli tends to zero. For $A\le T/16$ apply (9) to $f_A/k$, average over $X$ against $f_T/s_T$, and multiply back by $k$. Choose $0<\epsilon<\min(e/4,1/20)$. The first terms for $A>M$ sum to $O(M^{-1/2})$ by (12) since $T^\epsilon\le A^{1/2}$ on $A>T^{1/10}$. The remaining terms sum to at most
$$
 C_k T^{-1/2+\epsilon}\sum_{A\le T/16}A^{(1-e)/2}
 \lesssim T^{-e/2+\epsilon}.
$$
For fixed $g$ use (9) after dividing by its supremum if nonzero. Thus (11) holds again, proving $s_A\lesssim_b A^{-b}$ for each such $b$. All positive moments are finite.

## 4. The contradiction at a small translation

For $h\ne0$ put $g=|f(\cdot+h)-f|$ and $m=\int g$. Then $m>0$ since a nonzero integrable function has no nonzero period, and $m\to0$ as $h\to0$. Equation (3) yields $g\le C B*g$. Integrality gives $g\le g^2\le k g$. Uniformly for $|h|\le1$ we have $\int_{|x|>M}g=o(M^{-8})$ by the eighth moment.

As in A, Section 1, multiply the inequality for $g$ by $g1_{\{|x|\le M\}}$. Inputs outside radius $2M$ contribute $o(M^{-6})$ since $g\le k$ and $B$ assigns $O(M^2)$ mass to every disk of radius $M\ge1$. The remaining inputs use only $B_{\le3M}$, the restriction to radius $3M$. Extending the two factors by positivity gives
$$
 m\le o(M^{-6})+C\int g(B_{\le3M}*g).
$$
Circle probability at radius $r$ has Fourier transform $O((r|\xi|)^{-1/2})$ by stationary phase. Summing in dyadic radii using the lattice disk bound gives $|\widehat B_{\le3M}(\xi)|\lesssim M^{3/2}|\xi|^{-1/2}$. Split at $|\xi|=m^{-1/2}$. The inner integral uses $\|\widehat g\|_\infty\le m$, and the outer uses $\|\widehat g\|_2^2\le km$. Plancherel bounds the convolution term by
$$
 O_k(M^{3/2}(m^2 m^{-3/4}+m^{1/4}m))=O_k(M^{3/2}m^{5/4}).
$$
Choose $M=\kappa m^{-1/6}$ with $\kappa>0$ sufficiently small and fixed. The convolution contribution is at most $m/2$, the tail is $o(m)$, and we have a contradiction. This rules out (2) at every level.

## 5. Folding, averaging and rational weights

First fix an integrable nonnegative integer-valued function $F$ of positive integral on $\mathbb R^d$ and a lattice of the stated kind. Consider full-lattice periodizations at a fixed spacing, absorbed into the lattice. Their being constant is a closed condition on rotations. Indeed on each bounded disk the translates at large lattice vectors contribute uniformly little in $L^1$, by bounded overlap of translated disks and integrability. Each finite sum varies continuously in local $L^1$, and the constant is prescribed by the integral and covolume.

Suppose the set of good rotations has positive Haar measure. Enlarge the lattice to $\Lambda\oplus M$ as in Section 1. By right invariance of Haar measure and Fubini some fixed rotation $U_0$ gives a positive-measure set of good rotations
$$
 U_0(R_\theta\oplus I).
$$
For $d=2$ this already contradicts Section 4. Otherwise write coordinates in the plane and its perpendicular as $y,z$. For $z$ in a cell of $M$ put
$$
 f_z(y)=\sum_{m\in M} F(U_0(y,z-m)).
$$
For almost every $z$ this is a nonnegative integer-valued integrable function of $y$, by Tonelli. Its integral is positive for a positive-measure set of $z$. By Fubini for almost every $z$ its periodization by $R_\theta\Lambda$ has the prescribed positive constant value almost everywhere in $y$ for almost every good $\theta$ in the preceding set. This contradicts the planar result. Thus each full-lattice exceptional set is closed and null.

We now remove the restriction to full-lattice periodizations. Translate away $b$ and suppose (1) holds. Since each tile has positive volume and contributions are nonnegative, $0\le c_{ij}\le1$. Identify $L$ with $\mathbb Z^d$ using a basis. On a subsequence of growing centered integer boxes the averages of each row $c_{ij}$ tend to numbers $p_i$. Any fixed shift of a box has the same limits, by the boundary-to-volume ratio. Average (1) over translations of $x$ by the corresponding $aUj$ in these boxes. For almost every $x$ all the shifted identities hold and each
$$
 N_i(x)=\sum_{j\in L}1_{S_i}(x-aUj)
$$
is finite, by integration on a cell. Thus the limit is simply
$$
 \sum_i p_i N_i(x)=1 \quad\text{a.e.}
$$
At least one $p_i$ is positive. Delete zero coefficients. The integer vectors $(N_i(x))$ that occur on positive measure now range over a finite set since $N_i(x)\le 1/p_i$ almost everywhere. Their equations have rational coefficients and a strictly positive real solution. Gaussian elimination and rational approximation of the free variables give a strictly positive rational solution. Clearing denominators gives
$$
 \sum_i n_i N_i(x)=q \quad\text{a.e.},\qquad n_i,q\in\mathbb Z_{>0}.
$$

Conversely, this identity realizes (1) by using constant weights $n_i/q$ at all sites. Thus we have an exact union over finite lists, positive integer vectors and $q$ of full-lattice periodization conditions for $F=\sum_i n_i1_{S_i}$. Even the spacing is determined for each such choice, by
$$
 q\,a^d\operatorname{covol}(L)=\sum_i n_i|S_i|.
$$
The countable union of closed null sets asserted in the theorem follows.

## 6. Products without an initial grid

Fix a single measurable planar set of positive finite area. Allow translations of it along two orthogonal axes by any Cartesian product $A\times C$ that tiles at level one. If the ratio of the two positive densities has **rational square**, the possible orientations form a null and meagre set, even when both factors vary with orientation.

Indeed Section 5 of [the product reduction](../OrbitsAndIncidence/Analysis.md), using [periodicity for unbounded tiles on the line](../PeriodicConfigurations/Periodicity.md), gives periodicity of each factor and containment in an affine lattice of spacing a rational multiple of its period. To recall the argument, fixing the other coordinate and summing over the other factor gives a level-one line tiling by an indicator almost everywhere, integrable for almost every slice. Indeed each factor is uniformly discrete by positivity of overlap of small translates of the tile. Integration in the fixed coordinate over bounded intervals then gives finite mass by bounded overlap of the translated intervals. Once periodicity is known, partition the sites in a period by rational differences in units of that period. The Skolem–Mahler–Lech zero-set theorem for the exponential sum of those sites, followed by Vandermonde separation of the classes on progressions, makes the partial periodization of each class a trigonometric polynomial almost everywhere. It is zero or one, hence constant. Its mean is the fraction of sites in the class, forcing a single class.

A factor with $h$ sites per period $p$ has density $h/p$. The square of the ratio of the two lattice spacings is therefore rational. These grids are covered, up to one common scale, by the countable family $\mathbb Z\times\sqrt r\,\mathbb Z$ for positive rational $r$. Equation (1) applies. This extends the rational-ratio case to include, for instance, a density ratio of $\sqrt2$.

The theorem does not cover arbitrary irrational planar Gram matrices. It also uses finiteness of the selection in (1), even when the available collection is countable.
