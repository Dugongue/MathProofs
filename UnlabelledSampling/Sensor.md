# One mean velocity trace determines both the random input and the random sensor

In each trial of an unforced three-dimensional Navier–Stokes experiment, draw an initial state and a point of observation. The two draws can be arbitrarily dependent. Keep the point fixed during the trial. Record just the **mean vertical velocity as a function of time**, without recording the locations. All initial velocities are horizontal, so the entire vertical heat response is zero.

We construct a single linear family of spatially entire velocities for which this mean determines the **joint distribution** of the input and the observation point. The location can have any distribution on $\mathbb R^3$, with no support, moment or regularity assumption. The sole ambiguity concerns where one places the sensor during a trial with zero initial data. Every sequence of observation times approaching zero suffices. The initial fields on the parameter sphere have identical radial energy spectra.

The main analytic step is to produce an arbitrary spatial Fourier mode multiplied by a power of a linear functional of the input. An interaction among nearly parallel high frequencies can have a prescribed low output frequency. We isolate the heat rate at the leaves of the interaction tree. Incompressibility then suppresses the unwanted choices of signs. This gives information about joint laws that would not follow from a separate inverse theorem at each fixed point.

## 1. Joint identifiability

Use viscosity one in $\mathbb R^3$, and let $E$ be the real Hilbert space of square summable sequences. Write $B$ for its closed unit ball with the weak topology. This is compact metrizable, with the same Borel sets as the norm ball. Consider real linear maps $L$ from $E$ to horizontal solenoidal fields with finite operator norms

$$
\|L\|_{[a]}=\sup_{x\in B}\|e^{a|D|}Lx\|_2,\qquad a=1,2,\ldots .
$$

Restrict to maps sufficiently small into $H^{1/2}$ for the global regular small-data solution. Write $u_x$ for this solution from $Lx$, and set

$$
v(t,x,z)=u_{x,3}(t,z),\qquad
J_d(x,z)=\partial_t^d v(0,x,z).
$$

Derivatives at zero are right derivatives. For any finite real signed Borel measure $\nu$ on $B\times\mathbb R^3$ let

$$
V_\nu(t)=\int v(t,x,z)\,d\nu(x,z).
$$

**Theorem 1.** There is a dense countable intersection of open sets of maps $L$ for which the following hold. The topology is given by the displayed operator norms.

* For every integer $N\ge0$ and every compact $K\subset\mathbb R^3$, the uniform closed linear span of $J_d$ with $d>N$ on $B\times K$ consists of all continuous real functions vanishing on $\{0\}\times K$.
* For every finite signed $\nu$ not concentrated on $\{0\}\times\mathbb R^3$, infinitely many derivatives of $V_\nu$ at zero are nonzero. In particular there is an integer $d\ge1$ and a real $c\ne0$ such that

$$
V_\nu(t)=ct^d+o(t^d)\qquad(t\downarrow0).
\tag{1}
$$

The same generic assertions hold upon imposing the radial energy condition

$$
\|\widehat{Lx}(r\,\cdot)\|_{L^2(S^2)}=A(r)\|x\|
\quad\text{for almost every }r>0
\tag{2}
$$

with $A$ depending on $L$. They also hold in the relative space obtained by fixing any sufficiently small bounded band-limited map on a prescribed low-frequency ball, with (2) if compatible. The added fields can thus be confined to frequencies above that ball. With (2) the resulting map is a positive scalar times an isometry in kinetic $L^2$. The fields extend holomorphically to $\mathbb C^3$ and the unrestricted low-frequency choice allows arbitrarily small size in any finite list of the indicated norms.

**Consequences.** Apart from the stated ambiguity, arbitrary joint probability laws are distinguished by any of the following data.

1. The mean at any positive times tending to zero, even after discarding a finite initial segment and allowing errors smaller than every power of the sampled time.
2. The mean averaged against any sequence of probability measures carried by $(0,b_n]$ with $b_n\downarrow0$.
3. The exact mean on any set of times with an accumulation point in $(0,\infty)$.

Indeed (1) applied to a difference gives a constant strict sign at all sufficiently small positive times. The last assertion uses positive-time analyticity. The total mass of trials with zero input is determined for probability laws. Only the distribution of the observation point within that mass is invisible.

In particular a **single family works at every fixed point**, and for every spatial probability average, even if its distribution is unknown. In the independent model with positive probability of a nonzero input, the two marginal laws are both recovered by restricting the joint law to nonzero inputs. In the dependent model one recovers the entire restriction, with no independence assumption. On a fixed compact set of locations the inverse for laws on any compact subset of $(B\setminus\{0\})\times K$ is continuous in the weak topology of measures for exact sequence data with the product topology.

## 2. Analytic facts and ordered interactions

We use [*Entire initial velocities whose mean traces determine every input law*, §§2–3](../UniversalSampling/Entire.md), denoted by E. Here are the needed analytic facts, including the uniformity in space.

The small solution satisfies the mild equation with heat propagator $H_t$ and bilinear projected derivative with Fourier symbol

$$
\mathcal M_\xi(v,w)=-i(\xi\cdot v)P_\xi w,\qquad
|\mathcal M_\xi(v,w)|\le |\xi|\,|v|\,|w|,
$$

where $P_\xi$ projects orthogonally off $\xi$, and $\mathcal M_0=0$. Use Fourier inversion by integrating $\exp(i\xi\cdot z)\widehat f(\xi)\,d\xi$. In particular the symbol is continuous at zero. The small-data argument in E, §2 uses the Fourier envelope $\sup_t e^{\sqrt{|t|}|\xi|}|\widehat u(t,\xi)|$ on $|\arg t|<\pi/4$. Its bilinear bound is $C|\xi|^{-1}$ times convolution of the two envelopes, giving contraction by $\dot H^{1/2}\hookrightarrow L^3$ and its dual in homogeneous order $1/2$, and by $L^2\cdot L^3\subset L^{6/5}\hookrightarrow\dot H^{-1}$ in order zero. The exponential weight controls point evaluations on every compact positive-time subinterval of the sector uniformly in real $z$. This proves analyticity at positive times also after integration against any finite signed joint law.

At time zero the data have uniform bounds in every Sobolev space. For each $r>3/2$, local contraction in $C_t H^r$ uses the product bound and heat derivative cost $C t^{-1/2}$. Iterating the equation in successively lower Sobolev norms gives continuous time derivatives through each fixed order on some interval from zero with bounds uniform in $x,z$. Thus $V_\nu^{(d)}(0)=\int J_d\,d\nu$. Each $J_d$ is a polynomial in the data of degree at most $d+1$ and is continuous on bounded sets in the norm

$$
\int (1+|\xi|)^{2d}|\widehat f(\xi)|\,d\xi ,
\tag{3}
$$

uniformly in space, by differentiation of the equation. This norm is controlled by any positive exponential norm.

On a bounded Fourier region each jet is weakly continuous in the input on bounded sets. Its multilinear integrals have bounded kernels on finite products of that region. Approximate these kernels in $L^2$ by finite sums of products of one-variable factors, with uniform evaluation errors by Cauchy–Schwarz. The spatial exponential factor varies continuously in kernel norm and can be treated uniformly for $z$ in a compact set. Frequency truncations approximate the full map uniformly in (3). Hence $J_d$ is continuous on $B\times K$. The same holds for $v$ at positive times by the convergent Picard expansion and frequency truncation as in E, §8. This yields the continuity of the inverse asserted above by compactness of the space of probability measures on a compact metric space.

For a polynomial $p$ of degree $D$, the functional $p(\partial_t)v(0,x,z)$ is a sum over ordered full binary trees with $k\le D+1$ leaves. We recall the representation because which heat rate is selected matters. At fixed leaf frequencies $\xi_i$ the internal vector multipliers are composed from $\mathcal M$ with output frequencies equal to the sums of descendant frequencies. Multiply the final vertical component by $\exp(i\sum_i \xi_i\cdot z)$. Order the internal vertices from latest to earliest time respecting ancestry. Starting with the root, split successive vertices into their children. Write $E_i$ for the sum of the squared lengths of the frequencies of the current $i$ pieces. The scalar time factor of this ordering is

$$
\frac1{2\pi i}\oint \frac{p(w)}{\prod_{i=1}^k(w+E_i)}\,dw ,
\tag{4}
$$

with a positive contour around the poles. Indeed the heat factors on the successive time gaps give the convolution of the $k$ exponentials of rates $E_i$. Its Laplace transform is the reciprocal product, whose expansion at infinity gives the derivatives at zero. Formula (4) includes all coincident rates. The order of vanishing $k-1$ justifies the finite tree cutoff.

A useful estimate from E is that the sum over all legal time orders of the products of internal frequency costs is at most $(\sum_i|\xi_i|)^{k-1}$. At each step the available vertices have disjoint descendant sets, so the sum of their costs is at most $\sum_i|\xi_i|$. Iterate this bound, taking the maximum of the scalar estimates (4) separately. We will use the same reasoning with improved costs at certain vertices. The number of tree shapes is at most $4^{k-1}$.

## 3. Selecting a rate that forces every carrier to occur once

Fix $m\ge2$. Put $r=m-1$ and choose positive $a_1,\ldots,a_r$ algebraically independent over the rationals. Write $S=\sum_i a_i$. For a horizontal unit vector $e$ take nominal frequencies

$$
a_1e,\ldots,a_re,-Se,
$$

called carriers, allowing either sign at each occurrence. The last carrier is distinguished. In a list of at most $m$ signed carriers with repetitions, allow an arbitrary partition into groups, and define its rate as the sum of squared lengths of the vector sums of the groups. Include the empty rate zero. The full list of possible rates is finite. Put

$$
E_*=S^2+\sum_{i=1}^r a_i^2 .
\tag{5}
$$

**Rate lemma.** If the rate is $E_*$, there are exactly $m$ carriers, each in its own group. For $m\ge3$ each of the $m$ types occurs once, up to signs. For $m=2$ the two nominal lengths coincide and the type restriction is omitted. In all cases one may also insert arbitrary zero leaves, ignoring them in this assertion.

**Proof.** For each group record the integer vector $d$ of coefficients of the $a_i$ in its sum along $e$. Algebraic independence implies

$$
\sum_{\rm groups} d d^{\mathsf T}=I+\mathbf1\mathbf1^{\mathsf T}.
$$

In the matrix of rows $d^{\mathsf T}$ every column has two entries $\pm1$ and all others zero. Distinct columns have scalar product one, hence their two-element supports intersect in exactly one place. For $r\ge2$ the supports form a star or a triangle. Indeed two intersecting edges leave any further edge either incident to the common vertex or joining their other endpoints. In the latter case no fourth distinct edge can meet all three. In the triangle case $r=3$ and three rows each have support size two, requiring at least two carriers in each such group, since a single carrier has support size one or three. This exceeds $m=4$. A star needs $r+1=m$ nonzero rows, so every group is a singleton after ignoring zero leaves. The off-diagonal entries then force exactly one distinguished carrier, and the diagonal entries force one of each other type. For $r=1$ two nonzero rows are required directly. This proves the lemma.

## 4. A nearly collinear interaction with a low spatial output

Fix a prescribed spatial frequency $\zeta$ whose horizontal projection is nonzero and whose vertical component is nonzero. Choose the horizontal direction $e$ in §3 perpendicular to its horizontal projection, and rotate the horizontal coordinates so

$$
e=(1,0,0),\qquad \zeta=(0,b,c),\qquad b>0,\quad c\ne0 .
$$

Put $\rho=1/\lambda$ for large $\lambda$. In rescaled frequencies use the $r$ ordinary carriers unchanged and shift the distinguished one to $-Se+\rho\zeta$. The ordinary polarizations are $a=(0,1,0)$ and the distinguished one is $v_0=(\rho b,S,0)$. They are horizontal and perpendicular to the corresponding frequencies. We can multiply them by arbitrary complex phases, using conjugate polarizations and opposite shifts for the negative partners.

Consider the terms with $m$ leaves at the pole corresponding to (5). The rate lemma shows this can occur only at the last stage, after all splits. First use all carriers with their given signs. The only nonzero trees attach the ordinary waves one at a time to a chain starting at the distinguished wave, since two ordinary waves alone have zero bilinear symbol on their polarizations. At each attachment sum the two orders. For an ordering $A_1,\ldots,A_r$ of the $a_i$ the successive output frequencies are

$$
q_j=(p_j,\rho b,\rho c),\qquad p_j=-S+\sum_{i=1}^j A_i .
$$

Removing the factors $-i$ and the initial phases gives the real recurrence

$$
v_j=P_{q_j}\big(\rho b\,v_{j-1}+A_j(v_{j-1})_1 a\big).
\tag{6}
$$

Indeed $q_j\cdot v_{j-1}=A_j(v_{j-1})_1$. The dot product of the vector being projected with $q_j$ is $2A_j\rho b(v_{j-1})_1$. Thus

$$
\begin{aligned}
(v_j)_1&=\rho b(v_{j-1})_1
\left(1-\frac{2A_j p_j}{|q_j|^2}\right),\\
(v_j)_3&=\rho b(v_{j-1})_3-
\frac{2A_j\rho^2 b c}{|q_j|^2}(v_{j-1})_1 .
\end{aligned}
$$

For $j<r$ the numbers $p_j$ are strictly negative. Hence $(v_j)_1/\rho^{j+1}$ has a strictly positive limit and $(v_j)_3=O(\rho^{j+2})$. At the last step $p_r=0$. The second term in the vertical recurrence now gives a nonzero limit for $(v_r)_3/\rho^r$, of sign $-\operatorname{sign}c$ independently of the permutation. This includes $r=1$ by using $v_0$ directly.

Every chain has a unique time order. Its other nominal rates are strictly **smaller** than $E_*$. In fact after at least one attachment in the forward interaction, the group containing the distinguished wave has longitudinal length equal to the sum of the remaining positive lengths, strictly less than $S$, and the sum of the singleton squares has decreased too. Therefore the denominator factors in the leaf residue of (4) have a common product sign $(-1)^{m-1}$ in all the chains. No cancellation is possible. The spatial exponential at the rescaled point $\lambda z$ is exactly $\exp(i\zeta\cdot z)$. The opposite list gives its conjugate with conjugate coefficient.

Here and below packet frequencies may vary by $O(\rho^2)$ about these shifted centers, with the polarizations projected back onto the horizontal perpendiculars. We justify the leading term and the exclusion of other signs under these variations. In a distinguished list with $m\ge3$ no proper nonempty subset of the nominal carriers sums to zero, for any signs. This follows immediately from independence of the $a_i$. For $m=2$ the same assertion holds for proper subsets. Thus before the final merger all child frequencies have longitudinal component bounded away from zero. At a binary vertex with two such children the first vector is perpendicular to its child frequency. The multiplier on unit vectors is consequently $O(\rho)$, since the second frequency differs by $O(\rho)$ from a bounded multiple of the first. This also holds at the root. After dividing each multiplier by $\rho$, its limit on the recursively normalized vectors is unchanged by the $O(\rho^2)$ variations. More explicitly, subtract from the second frequency its longitudinal ratio times the first before taking the dot product. The transverse difference divided by $\rho$ has the same limit. Projections converge at nonzero nominal outputs, and at a final output $\pm\rho\zeta+O(\rho^2)$ they converge to $P_\zeta$.

If the signs are neither the original list nor its simultaneous negative, the total nominal longitudinal frequency is nonzero by independence, except for the repeated-type possibilities when $m=2$. At every nonzero longitudinal output the limiting projection after this normalization is onto $e^\perp$. Starting with horizontal vectors, the normalized output therefore has zero vertical limit. For $m=2$, two copies of one type either have nonzero nominal output or have opposite signs of the same type. In the latter case their true sum is $O(\rho^2)$, giving $o(\rho)$ directly by the multiplier bound. This accounts for every term. In particular the desired vertical term has order $\rho^{m-1}$, and all unwanted sign patterns are $o(\rho^{m-1})$.

## 5. The approximation lemma

Fix a bounded horizontal solenoidal family $L_0:E\to L^2$ with Fourier support in $|\xi|\le M$, $M\ge1$. Fix $m,\zeta$ as above, a unit vector $f\in E$, a phase $\phi$, a derivative cutoff $N$, and a compact spatial ball $K$. For any exponential weight $a_0>0$ we can add a band above the background with arbitrarily small $\|\cdot\|_{[a_0]}$ and obtain a linear combination $F$ of jets of order greater than $N$ satisfying, for any given $\epsilon>0$,

$$
\begin{aligned}
\sup_{B\times K}
|F(x,z)-\langle x,f\rangle^m\cos(\zeta\cdot z+\phi)|&<\epsilon,\\
\sup_{B\times\mathbb R^3}|F(x,z)|&<1+\epsilon.
\end{aligned}
\tag{7}
$$

If the starting family has property (2) the addition can preserve it.

### The packets

Take $H>S+\max_i a_i+|\zeta|+2$ and $\beta>a_0 H+1$. Put $h=\exp(-\beta\lambda)$. For each shifted center $u$ of §4 use in physical Fourier variables a smooth nonnegative bump of integral one about $\lambda u$, supported within radius $1/\lambda$. Multiply by $\lambda h$ and by the polarized vector with its chosen phase, projecting onto the horizontal perpendicular at the actual frequency. Use the reflected conjugate at the opposite center. The projection changes the vector by $O(\rho^2)$ because the rescaled perturbation is at most $\rho^2$. The resulting field $g_\lambda$ is real, horizontal and solenoidal. The weighted $L^2$ cost is at most $C\lambda^{5/2} h e^{a_0 H\lambda}$ using scaled copies of a fixed bump. The data for now are $L_0 x+\langle x,f\rangle g_\lambda$.

Write $w(t,y)=\lambda^{-1}u_x(t/\lambda^2,y/\lambda)$ for the rescaled solution. Its background initial field has Fourier $L^1$ norm at most $C/\lambda$ and support at radii at most $M/\lambda$. Each rescaled packet has Fourier mass bounded in absolute value by $C h$, with scalar bump of mass $h$ before multiplying by the polarization and parameter. The spatial point used for $w$ is $y=\lambda z$.

Let $\mathcal R$ be the finite set of §3 excluding $E_*$ and including zero. Take

$$
P=\left\lceil \frac{10(m\beta+1)\lambda}{\log\log\lambda}\right\rceil,\quad
p(w')=\prod_{r\in\mathcal R}
\left(\frac{w'+r}{r-E_*}\right)^P,\qquad D=|\mathcal R|P.
\tag{8}
$$

Thus $D=o(\lambda)$, $p(-E_*)=1$, and the polynomial has no terms of degree below $P>N$ for large $\lambda$. We will apply $p(\partial_t)$ to $w_3(0,\lambda z)$ and divide by $h^m\rho^{m-1}$ and a fixed nonzero constant. This is a real linear combination of the original jets because a derivative of order $d$ acquires the factor $\lambda^{-1-2d}$.

### Rates other than the selected one

For a tree with $k\le D+1$ leaves let $j$ count packet leaves, the others being background. The integration bounds on the leaves, the tree count, and the choices of types cost at most

$$
C^k h^j\lambda^{-(k-j)} .
\tag{9}
$$

The sum of leaf lengths is bounded by $Hj+Mk/\lambda$. For $j\le m$ replace each packet frequency by its unshifted nominal carrier and each background frequency by zero. The sum of the deviations of all grouped frequencies at any stage is at most $Ck/\lambda$, and hence each rate differs from a nominal one by at most $C'k/\lambda$. These deviations tend uniformly to zero because $D=o(\lambda)$. Split (4) into circles about the negative nominal rates.

On the circles other than the distinguished one use radius $d_k=A k/\lambda$ with $A$ fixed large enough that all rate errors are at most $d_k/2$. Each denominator factor has modulus at least $d_k/2$, while the numerator is bounded by $C^D d_k^P$. Including (9) and the sum over time orders from §2 gives at most

$$
h^j e^{C_1D}\lambda^m (A k/\lambda)^P k^{-k}
\tag{10}
$$

for fixed $j,k$, since $\lambda^{-(k-j)}d_k^{-k}=\lambda^j(Ak)^{-k}$ and the sum of frequency lengths is bounded. For $k\le\lambda/\sqrt{\log\lambda}$ the power with exponent $P$ is at most $\exp(-0.4P\log\log\lambda)$ for large $\lambda$. For larger $k$, $d_k^P\le1$ and $k^{-k}\le\exp(-\lambda\sqrt{\log\lambda}/2)$. Both bounds give $o(h^m\rho^{m-1})$ even after summing all the indices.

For $j>m$ use a single circle centered at zero of radius $C_2(1+j)^2$, enclosing all poles at distance at least one since every rate is at most the square of the sum of leaf lengths. The numerator costs $(C_3(1+j)^2)^D$. Using §2 and (9) the full bound for fixed $j,k$ is at most $h^j\exp(C_4D(1+\log(1+j)))$. The ratio $(1+\log(1+j))/(j-m)$ is bounded for $j>m$. Since $D=o(\lambda)$, the sum here too is $o(h^m\rho^{m-1})$.

### The selected circle with background leaves

Here $j=m$ and the carrier list has the types from the rate lemma. The selected nominal rate requires at least $m$ groups, so it appears at most $k-m+1$ times. When $k>m$ use a circle of radius $r_k=A k/\lambda+D^{-1}$ about $-E_*$. The numerator is bounded by $\exp(C D r_k)$ by normalization at the center. The other nominal poles are uniformly separated. The length of the circle cancels one inverse power of its radius, giving the bound

$$
C^k r_k^{-(k-m)}\exp(C D r_k)
\tag{11}
$$

for (4).

It is crucial here to retain the extra factor $\rho^{m-1}$ from near collinearity. In any tree mark every vertex whose two child subtrees both contain packet leaves. There are exactly $m-1$ marked vertices by counting mergers of the $m$ packet groups. Both child frequencies at such a vertex have nonzero nominal longitudinal components, since each child has a proper nonempty subset of the carriers. Their deviations from the longitudinal axis are bounded by $Ck/\lambda$. The orthogonality argument in §4 therefore bounds the multiplier cost at each marked vertex by $Ck/\lambda$. This uses only the solenoidal property of the child vectors, regardless of earlier background interactions.

Pull a factor $k/\lambda$ out at every marked vertex. In summing the remaining costs over time orders, use the constant bound $C$ at each marked vertex and the ordinary frequency length at the other vertices. At any stage the available costs sum to at most $C(m-1)+Hm+Mk/\lambda$, uniformly bounded. Hence the sum of products of original costs is at most $C^k(k/\lambda)^{m-1}$. With (9) and (11) this bounds the entire contribution with background leaves by

$$
h^m\rho^{m-1}
\sum_{k=m+1}^{D+1} C_5^k k^{m-1}
\exp(C_5 D k/\lambda)(D/\lambda)^{k-m}
=o(h^m\rho^{m-1}).
$$

All bounds are uniform in real $z$ because its exponential factor has modulus one.

### Pure carrier leaves

For $k=j=m$ the distinguished pole is simple and at the last stage. Its residue in (4) equals

$$
p(-E_m)\prod_{i<m}(E_i-E_m)^{-1}.
$$

The nominal earlier rates differ from $E_*$. The first factor tends uniformly to one by $E_m-E_*=O(1/\lambda)$ and $D=o(\lambda)$. Consequently §4 applies to the normalized vector coefficients, with the same limiting scalar factors in each chain. In particular the positive list has some nonzero complex limiting coefficient $C_*$ before the free phases are chosen, and the negative list has its conjugate. Choose the phase on the distinguished packet so the positive coefficient becomes $|C_*|e^{i\phi}$.

For the positive list the total frequency at the rescaled point $\lambda z$ gives $\exp(i(\zeta+O(1/\lambda))\cdot z)$. On $K$ this converges uniformly to $\exp(i\zeta\cdot z)$. On all space we still have the bound $|C_*|+o(1)$ for the normalized sum over positive terms, excluding the factor $\langle x,f\rangle^m$. Indeed the normalized limiting coefficients can be summed before integration, ordering the integration variables by their distinct packet labels. The spatial factor depends only on their sum and the scalar bump product is then the same probability density for every tree. Equivalently, the nonzero chain coefficients have the same argument. The negative list gives the conjugate. Every other sign choice contributes $o(1)$ uniformly by §4. Dividing by $2|C_*| h^m\rho^{m-1}$ proves (7) for these packets.

## 6. Restoring the angular norm uniformly for every location

We finish the approximation lemma with (2). Write $\tau(r)$ for the angular norm of $\widehat g_\lambda$ at radius $r$. Once $\lambda$ has been fixed the packet support is on a bounded annulus and lies in $|\xi_3|/|\xi|<1/2$. As in E, §6 we add on the same radii the profile

$$
G_H(x;r,\vartheta)=\tau(r)\,T_H\big(x-\langle x,f\rangle f\big)(\vartheta)
$$

with $T_H$ an angular isometry into horizontal solenoidal modes supported in $1/2<|\xi_3|/|\xi|<3/4$. Use a fixed smooth even bump of the vertical cosine supported in this region, multiplied by the horizontal unit tangent $(-\sin\theta,\cos\theta,0)$ and $\cos(q\theta)$ for distinct **odd** integers $q\ge H$, where $\theta$ is the azimuth. Normalize the angular modes and send an orthonormal basis to them. They are even under frequency reversal and define real fields. The angular supports are disjoint from the packets, so the total addition has angular norm $\tau(r)\|x\|$ with no increase in operator norm above the packet bound. To preserve the estimates at all points require successive orders to increase by at least a factor of two.

We claim for each fixed $L^2$ Fourier test function $g$ on this annulus that

$$
\sup_{x\in B,\ z\in\mathbb R^3}
\left|\int e^{i\xi\cdot z}g(\xi)\cdot G_H(x;\xi)\,d\xi\right|
\longrightarrow0 .
\tag{12}
$$

The elementary bound behind this assertion is

$$
\sup_{R\ge0,\ \theta_0\in\mathbb R}
\left|\int_0^{2\pi}e^{i(n\theta+R\cos(\theta-\theta_0))}\,d\theta\right|
\le C |n|^{-1/3}\qquad (n\ne0).
$$

By symmetry assume $n>0$. If $R<n/2$ split into intervals of monotone phase derivative and integrate by parts with derivative at least $n/2$. For $R\ge n/2$ the set where $|n-R\sin(\theta-\theta_0)|\le n^{1/3}$ has length at most $C\sqrt{n^{1/3}/R}\le C'n^{-1/3}$. This follows by integrating $(1-y^2)^{-1/2}$ on an interval of length at most $2n^{1/3}/R$ in $[-1,1]$. On the complement use the monotone derivative estimate at level $n^{1/3}$ on boundedly many intervals. This proves the bound.

For $g$ with finitely many azimuthal Fourier modes, integration in that angle therefore costs $O_g(q^{-1/3})$ per added mode, uniformly in $z$. The vertical phase has modulus one and the remaining integrals use Cauchy–Schwarz. The square sum of these bounds tends to zero by geometric separation. Cauchy–Schwarz on the parameter coefficients then proves (12) for these tests, and approximation in $L^2$ proves it for all tests.

For a fixed jet polynomial at the chosen $\lambda$, approximate each multilinear kernel before inserting the spatial phase by finite sums of products on the bounded frequency region as in §2. The approximation error is uniform in $z$ by modulus one. The spatial phase factors over the leaves, so every additional term involving $G_H$ has a factor tending uniformly to zero by (12), with all other factors bounded. This applies also to the normalized polynomial in §5, since all its coefficients are fixed before taking $H\to\infty$. We can thus enforce both strict inequalities in (7) and (2) simultaneously. This completes the approximation lemma.

## 7. A single map for all locations and laws

The space of maps in §1 before the smallness restriction is Fréchet by completeness in each operator norm and compatibility of the limits. The radial norm condition is closed. Indeed for every rational radial interval require the squared Fourier norm there to be a scalar multiple of $\|x\|^2$. These are closed conditions. Differentiating the radial integrals gives the assertion at almost every radius on a countable dense rational subspace, and the resulting scaled isometry there extends to the full parameter space at each such radius. Fixing a prescribed low band is also a closed condition. We work in any of these spaces, intersected with the open smallness restriction, using a compatible starting band if one is fixed. These are Baire spaces.

In (7) take all $m\ge2$, all $N\ge0$, a countable dense subset of the unit sphere for $f$, a countable dense subset of the frequencies of §4 for $\zeta$, and phases $0,\pi/2$. For each positive integer $n$ use the ball of radius $n$ for $K$ and $\epsilon=1/n$. Require existence of a finite linear combination using orders above $N$ meeting both strict bounds in (7). Each requirement is open by (3), including the bound uniform over all space. It is dense. In a given neighborhood truncate the existing map at a sufficiently high frequency, keeping the prescribed low band. This is arbitrarily accurate in the finitely many specified norms by a higher exponential bound and preserves (2) when imposed. Then use §§5–6 above the truncation radius with $a_0$ at least the largest specified weight and small enough perturbation. The countable intersection proves the simultaneous approximation assertions for one generic family.

For clarity, finite linear combinations of the indicated powers of parameter functionals are uniformly dense in the continuous real functions on $B$ vanishing at zero. Indeed use continuity in the unit test vector, homogeneity and polarization to get products of at least two linear functionals. For first powers use the uniform approximation $t(1-(1-t^2)^n)\to t$ on $[-1,1]$. Coordinate polynomials with constants are dense by Stone–Weierstrass, and subtracting the value at zero gives the claim. On a compact set of locations the sine and cosine factors from the dense set of frequencies generate by linear span a uniformly dense subspace. Their closure includes every frequency by compactness, hence an algebra separating points and containing constants. Applying Stone–Weierstrass on the product and subtracting the restriction at $x=0$ proves the first assertion of Theorem 1.

Now suppose that $\int J_d\,d\nu=0$ for every $d>N$ on the full product. Fix any of the countably many targets in (7). The approximating combinations converge pointwise and are bounded by two **on the whole product**. Thus dominated convergence gives

$$
\int \langle x,f\rangle^m e^{i\zeta\cdot z}\,d\nu(x,z)=0
$$

using both phases. Continuity extends this to all $f,\zeta$ with $\|f\|=1$. By the parameter density argument it holds with every continuous $F(x)$ vanishing at zero in place of the power. Fourier uniqueness on $\mathbb R^3$ gives

$$
\int_{B\times A} F(x)\,d\nu(x,z)=0
$$

for every Borel set $A$ of locations. Hence the signed measure $\nu(\,\cdot\,\times A)$ is a multiple of $\delta_0$. Uniqueness on rectangles proves that $\nu$ is concentrated on $\{0\}\times\mathbb R^3$. Conversely every such signed law has zero record. Taylor expansion at the first nonzero derivative now proves (1), and Theorem 1 follows.

The common radial norm property implies the kinetic assertion by integration and polarization. The scalar is positive by the density conclusion. Spatial entireness follows from Fourier inversion using a larger exponential weight than the imaginary distance of any given compact set. Taking the Baire construction inside any small neighborhood of zero yields the stated smallness.

## 8. What an unknown sensor can measure

If a spatial probability kernel is chosen independently of each trial, with no restriction on its support, the theorem identifies both that kernel and the input law as soon as some nonzero input occurs with positive probability. More generally a stationary random sensor may be coupled to the input through any unknown conditional law. Two such experiments can have the same mean record only if the joint laws agree away from zero input. Thus even conditional sensor distributions are determined for almost every nonzero input, in the usual sense of uniqueness of conditional probabilities.

This result uses the same location at all times in a trial, or equivalently the same joint law for the input and the point at each observation time. A time-varying family of unknown joint laws is outside the assertion. The inverse also uses exact limits. No fixed power error allowance near zero can distinguish all laws, even at one known location. For any $D$ take $D+2$ distinct unit inputs and fix the location. The constant row and the first $D$ time derivatives admit a nonzero annihilating vector on these inputs by dimension. Normalizing its two signs produces two probabilities with distinct laws and mean difference $O(t^{D+1})$.
