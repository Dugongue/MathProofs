# Entire initial velocities whose mean traces determine every input law

Consider unforced incompressible Navier–Stokes at viscosity one in $\mathbb R^3$. Start with a random **horizontal** solenoidal velocity and observe only the mean vertical velocity at the origin. The vertical heat response vanishes. How much of the law is determined by arbitrarily sparse observations near time zero?

We construct an infinite-dimensional linear family of spatially entire initial velocities for which **every** sequence of times tending to zero suffices. Two different probability laws give mean traces of strictly different values, in a fixed order, throughout some punctured neighborhood of zero. The same holds for means averaged against arbitrary positive time windows shrinking to zero. The input fields have identical radial energy spectra on the parameter sphere.

The argument uses derivatives at zero, without assuming that the solution is analytic in time there. In fact one can discard any finite number of derivatives. At the heart of the proof is a way to separate an interaction of $m$ waves from all lower orders even when its amplitude is exponentially small in frequency. We use a polynomial in the time derivative with zeros at unwanted heat rates. Controlling the much higher orders introduced by that polynomial requires an estimate on all the time orderings of a nonlinear interaction.

## 1. Statements

Let $E$ be the real Hilbert space of square summable sequences and $B$ its closed unit ball with the weak topology. This is a compact metric space and its Borel sets agree with the norm Borel sets. For $a\ge0$ write

$$
\|f\|_a=\|e^{a|D|}f\|_{L^2(\mathbb R^3)} .
$$

Take real linear data $Lx$ with $L$ bounded for each of these norms and small in operator norm into $H^{1/2}$. The data are horizontal and solenoidal. Write $u_x$ for the global solution from $Lx$ and put $v_x(t)=u_{x,3}(t,0)$.

**Theorem 1.** There is one such nonzero $L$ with the following properties.

1. Almost everywhere in $r>0$,
   $\|\widehat{Lx}(r\,\cdot)\|_{L^2(S^2)}=A(r)\|x\|$
   for a common function $A$. Thus $L$ is a scaled kinetic isometry. The map can be arbitrarily small in any prescribed finite collection of the norms above. Every initial field extends holomorphically to all of $\mathbb C^3$.
2. For every integer $N\ge0$ the uniform closure of the real linear span of the functions

$$
x\longmapsto v_x^{(k)}(0),\qquad k>N,
\tag{1}
$$

is exactly $\{F\in C(B,\mathbb R)\mid F(0)=0\}$. Derivatives at zero are from the right.
3. For any finite signed Borel measure $\nu$ on $B$ other than a multiple of the atom at zero, there are an integer $k\ge1$ and a nonzero real $c$ such that

$$
V_\nu(t)=\int_B v_x(t)\,d\nu(x)=c t^k+o(t^k)\qquad(t\downarrow0).
\tag{2}
$$

In fact infinitely many derivatives of $V_\nu$ at zero are nonzero.

The density conclusion in (1) is also generic, in the precise topology given in §7. One may start from **any** sufficiently small band-limited horizontal solenoidal family and add the distinguishing observations wholly above its Fourier support. When the given family has the radial spectrum property, the extension retains it. The resulting full family uses unbounded frequencies with superexponentially small amplitudes. A separate realization in §10 uses smooth data supported in an arbitrarily small ball about the sensor, dropping the radial isometry.

**Consequences for sampling.** A probability law on $B$ is uniquely determined by the following data, in each case separately.

* Values of its mean record at any sequence of positive times tending to zero, with any finite initial segment deleted. Additive errors smaller than every power of the sampled time are allowed.
* Ordinary mean readings averaged over any sequence of intervals in $(0,b_n]$, $b_n\downarrow0$, of arbitrary positive lengths. More generally the averages can use arbitrary probability measures carried by $(0,b_n]$.
* Its exact mean record on any nontrivial positive time interval, or any set of times with an accumulation point in $(0,\infty)$.

The first two statements follow immediately from (2) applied to differences. For the last, the record is analytic at positive times. We include the details in §2. Section 9 shows that for any prescribed countable set of positive times every selection of $2s-1$ distinct times can work simultaneously for all $s$-atomic laws on a countable alphabet. These results extend [the critical construction](../ContrastThresholds/Law.md) and [its one-time application](../ContrastThresholds/Windows.md) for full probability laws. The critical construction has different noise properties. Section 8 explains why no fixed power of the sampled time can replace the all-powers error condition here.

## 2. Regularity and polynomial time derivatives

Use a Fourier convention in which inversion integrates $e^{i\xi\cdot y}\widehat f(\xi)\,d\xi$. Let $P_\xi$ denote orthogonal projection onto $\xi^\perp$. The projected bilinear term at output $\xi$ has symbol on an ordered vector pair

$$
\mathcal M_\xi(v,w)=-i(\xi\cdot v)P_\xi w,
\qquad |\mathcal M_\xi(v,w)|\le|\xi|\,|v|\,|w|.
$$

At zero use its continuous extension by zero. With $H_t=e^{t\Delta}$, the mild identity is the free heat flow plus the time integral of the bilinear term propagated by $H_{t-s}$.

Here are useful details about the solutions. Small $H^{1/2}$ data give a global smooth positive-time Picard limit. For instance, take the Fourier envelope $\sup_{t>0}e^{\sqrt t|\xi|}|\widehat u(t,\xi)|$. The bilinear envelope is bounded by $C|\xi|^{-1}$ times convolution of the input envelopes, by absorbing $e^{\sqrt{t-s}|\xi|}$ in half of the heat decay. For the $L^2$ norm with weight $|\xi|^{1/2}$ apply $\dot H^{1/2}\hookrightarrow L^3$ and its dual to the product of the inverse transforms of the two envelopes. For the unweighted norm use $L^2\cdot L^3\subset L^{6/5}\hookrightarrow\dot H^{-1}$. The contraction works as well on a small fixed time sector $|\arg t|<\pi/4$ with $|t|$ in the weight and time integration on the ray. Indeed $\operatorname{Re}t\ge |t|/\sqrt2$ there. The iterates are holomorphic at interior sector times, as follows by integration with $s=\tau t$, $0<\tau<1$, first truncating the endpoints and then using the same absolute multiplier majorants. On compact subsets of the sector point evaluation after Fourier inversion is uniformly bounded by the envelope norm by the exponential weight. Thus the limit and its integrals against finite signed laws are analytic at positive times.

At zero all we need is smoothness. Boundedness in every exponential norm gives uniform bounds on the unit ball for every Sobolev norm of the data, and spatial entireness by Fourier inversion. For each $r>3/2$ a short-time contraction in $C([0,T],H^r)$ uses the Sobolev product inequality and the projected heat derivative bound $C(t-s)^{-1/2}$. Its iterates agree with the preceding ones, and $T$ can be chosen uniformly over the parameter ball for that $r$. The equation then gives any fixed number of continuous derivatives at zero by taking $r$ sufficiently large and losing at most two spatial orders per derivative. These bounds justify integration of each jet against any finite signed law.

In particular $v_x^{(D)}(0)$ is a finite polynomial in $Lx$ of degree at most $D+1$, by differentiating the equation. It depends continuously, uniformly on bounded sets, on the initial field in the Fourier norm

$$
\int (1+|\xi|)^{2D}|\widehat f(\xi)|\,d\xi .
\tag{3}
$$

Indeed every differentiation costs at most two powers of sums of input frequencies. This norm is controlled by every positive exponential norm. On a fixed bounded Fourier region each polynomial is weakly continuous on bounded $L^2$ sets. Its multilinear integrals have bounded kernels on the finite products of that region, approximable in $L^2$ by finite sums of products of one-variable factors. The resulting errors are uniform on bounded $L^2$ balls by Cauchy–Schwarz. Fourier truncation approximates any of our families uniformly in (3). Therefore (1) consists of continuous functions on $B$, all vanishing at zero.

## 3. The heat rates of an ordered tree

Consider a polynomial $p$ of degree $D$ and the functional $p(\partial_t)u_3(0,0)$ on data with bounded Fourier support. We describe its integral expansion. Throughout the proof the first variable of a velocity is time.

Use the ordered full binary trees obtained by expanding the mild identity, with a free field at each leaf. For a tree with $k$ leaves and fixed leaf frequencies, the vector coefficient is the product by composition of the $k-1$ bilinear symbols at the internal vertices applied to the leaf vectors. At each vertex the frequency is the sum of its leaf frequencies. Order the internal vertices from latest time to earliest, respecting ancestry. Start with the root and successively split the designated vertex into its two children. Write $E_i$ for the sum of squared frequency lengths of the current pieces when there are $i$ pieces, for $1\le i\le k$. The scalar time integral on this ordered simplex is the convolution on the positive half-line of the $k$ functions $e^{-E_i t}$. This follows by using the time gaps between successive vertices, including the two end gaps. Thus its contribution to the functional is

$$
\frac{1}{2\pi i}\oint
\frac{p(z)}{\prod_{i=1}^k(z+E_i)}\,dz ,
\tag{4}
$$

on a positive contour enclosing the poles. Indeed the Laplace transform of the convolution is the reciprocal product. Expansion at infinity gives the derivatives at zero as its successive inverse-power coefficients, also directly by repeated integration by parts. Formula (4) includes repeated rates. It vanishes for $k>D+1$. This finite expansion of the jet follows equally by formal differentiation of the mild identity, since each bilinear integral increases the order of vanishing by one.

A useful bound avoids charging a factorial for the orders of the internal vertices. Put $S=\sum_{a=1}^k|\xi_a|$ for the leaf frequencies. For a fixed tree, the sum over all legal orders of the products of frequency costs in the symbol bound is at most

$$
S^{k-1}.
\tag{5}
$$

In fact at each stage the sum of the frequency lengths of all available vertices is at most $S$, since their leaf sets are disjoint. Sum the choices successively, or use induction on the remaining splits. This bound applies before integration and can be multiplied by the largest absolute scalar bound for (4). There are at most $4^{k-1}$ ordered tree shapes.

## 4. A distinguished rate with a nonzero vertical coefficient

Fix $m\ge2$. Let $k=(1,0,0)$ and $l=(1,s,s)$ with $s>0$ small. Denote the four carriers by $\mathcal C=\{\pm k,\pm l\}$. Consider lists of at most $m$ carriers, partitioned into nonempty groups, and form all rates equal to the sum over groups of the squared lengths of their vector sums. Include rate zero. One distinguished rate is

$$
E_*=|(m-1)k+l|^2=m^2+2s^2 .
$$

It occurs exactly for one group of $m-1$ copies of $k$ and one copy of $l$, or their joint negatives. Indeed choose $s$ so small that both

$$
((m-1)^2+1)(1+2s^2)<m^2,\qquad
(m-2)^2+2m^2s^2<m^2 .
$$

These inequalities exclude smaller lists, split lists, and mixed signs. With a single sign and $m$ terms the rate is $m^2+2j^2s^2$ if $j$ terms have the second type. Zero-frequency leaves may also be inserted anywhere. If the distinguished rate then occurs, all $m$ carriers must still be in one group no matter how the zero leaves are grouped.

Assign horizontal polarizations $i a$ at $k$ and $v_0$ at $l$, where $a=(0,1,0)$ and $v_0=(-s,1,0)$. Assign complex conjugates at the negative frequencies for reality. We show that the coefficient of the root pole $z=-E_*$ in (4), summed over the degree $m$ pure carrier interactions with these polarizations and with $p(-E_*)=1$, is a real nonzero number $C_m$.

For the positive list, a subtree built only of $k$ waves with more than one leaf is zero, since $a\cdot k=0$. Thus the nonzero terms must attach successive single $k$ waves to the term carrying the one $l$ wave. At step $j=1,\ldots,m-1$ put $q_j=l+jk$. The two orders of the bilinear symbol combine to give

$$
v_j=P_{q_j}\big(s v_{j-1}+(v_{j-1})_1 a\big).
$$

Here $i$ in the polarization cancels $-i$ in the symbol, and $v_{j-1}\cdot q_{j-1}=0$. The dot product before projection with $q_j$ equals $2s(v_{j-1})_1$. Consequently

$$
(v_j)_1=s(v_{j-1})_1\frac{j^2-1+2s^2}{|q_j|^2}<0,\qquad
(v_j)_3=s(v_{j-1})_3-\frac{2s^2(v_{j-1})_1}{|q_j|^2}>0 .
$$

All surviving trees have the same sequence of rates and a unique time order. The root residue therefore multiplies this final vertical component by the common nonzero factor $\prod_{i=2}^m(E_i-E_*)^{-1}$. The negative list contributes its conjugate, equal to the same real value. This proves the assertion.

## 5. Inserting one polynomial measurement into a background flow

Let $L_0$ be any bounded linear family in $L^2$ with Fourier support in $|\xi|\le M$, $M\ge1$. Fix a real unit parameter $e\in E$, an order $m\ge2$, and an exponential weight $a_0>0$. We construct arbitrarily small perturbations in the norm $\|\cdot\|_{a_0}$ supported wholly above this ball, for which a linear combination of time derivatives approximates $\langle x,e\rangle^m$ uniformly on $B$. We can require every derivative used to exceed any prescribed order.

Choose $b>3a_0+1$, let $\lambda\to\infty$ and put $h=e^{-b\lambda}$. Use four smooth Fourier bumps of radius one about $\lambda c$, $c\in\mathcal C$, with the assigned polarizations of §4, multiplied by $\lambda h$. More explicitly, translate a real even nonnegative smooth bump of integral one, and at each frequency project its assigned polarization orthogonally to the horizontal line perpendicular to that frequency. This projection is smooth near the four centers and differs from the identity on the assigned vector by $O(1/\lambda)$. Denote the resulting real horizontal solenoidal field by $f_\lambda$, taking $s$ small enough that $|l|<2$. Its norm $\|f_\lambda\|_{a_0}$ tends to zero. For now take the total data to be

$$
L_0x+\langle x,e\rangle f_\lambda.
\tag{6}
$$

Rescale the solution to $w(t,y)=\lambda^{-1}u(t/\lambda^2,y/\lambda)$. The scaled background has Fourier $L^1$ norm at most $C/\lambda$ uniformly in $x$ and frequencies of magnitude at most $M/\lambda$. Each scaled packet has Fourier $L^1$ norm at most $C h$ and lies within $1/\lambda$ of its carrier. After division by $h$, a packet converges as a Fourier measure to the assigned polarized wave weighted by $\langle x,e\rangle$.

Let $\mathcal R$ be the finite set of rates in §4 **excluding** $E_*$. It includes zero. Define

$$
P=\left\lceil\frac{10(mb+1)\lambda}{\log\log\lambda}\right\rceil,\qquad
p(z)=\prod_{r\in\mathcal R}
\left(\frac{z+r}{r-E_*}\right)^P,\qquad D=|\mathcal R|P .
\tag{7}
$$

Thus $D=o(\lambda)$, $p(-E_*)=1$, and no derivative below order $P$ occurs. The assertion is

$$
p(\partial_t)w_3(0,0)
=h^m\big(C_m\langle x,e\rangle^m+o(1)\big)
\tag{8}
$$

uniformly on $B$. In particular division by $C_mh^m$ gives the required linear combination of the original derivatives, since the derivative of order $d$ picks up $\lambda^{-1-2d}$ under this rescaling.

### Rate estimates

Use §3 for trees with $k\le D+1$ leaves, of which $j$ are packets and the rest background. The symbol estimate summed over time orders uses $S\le 2j+M k/\lambda$ for sufficiently large $\lambda$. Leaf assignments, tree counts, and the constants in the Fourier $L^1$ bounds cost at most $C^k$ in addition to

$$
h^j\lambda^{-(k-j)} .
\tag{9}
$$

Constants in the following bounds may depend on the fixed background, $m$, $b$ and the carriers.

For $j\le m$ the sum of the lengths of the deviations of leaf frequencies from their nominal values (zero for the background) is at most $Mk/\lambda$. In every forest the sum of the deviations of the grouped frequencies is at most the same. Therefore the rates $E_i$ differ from their nominal values by at most $C k/\lambda$, uniformly in the order of the tree. All these deviations tend uniformly to zero because $k\le D+1$. Every nominal rate lies in $\mathcal R\cup\{E_*\}$.

Evaluate (4) on separate small circles about the negative nominal rates. Their radii below tend uniformly to zero, so distinct circles are disjoint. We treat three kinds of contributions.

**Circles about $-r$ for $r\in\mathcal R$.** Use radius $d_k=A k/\lambda$ with $A\ge1$ fixed large enough to cover the rate deviations with a factor of two to spare. Each denominator factor on such a circle is at least $d_k/2$ in modulus. The numerator is at most $C^D d_k^P$ by (7). Summing these bounds for a fixed $k,j$ with $j\le m$, including (5) and (9), gives at most

$$
h^j\exp(C_1D)\lambda^m (A k/\lambda)^P k^{-k}.
\tag{10}
$$

Indeed the denominator costs $(2/d_k)^k$ and $\lambda^{-(k-j)}d_k^{-k}=\lambda^j(Ak)^{-k}$. Here $S$ is bounded, and circle length is harmless. If $k\le\lambda/\sqrt{\log\lambda}$, the power in (10) is at most $\exp(-0.4P\log\log\lambda)$ for sufficiently large $\lambda$. For larger $k$ the factor $k^{-k}$ is at most $\exp(-\lambda\sqrt{\log\lambda}/2)$ and $d_k^P\le1$. Both estimates beat $h^m$, even after summing the indices and allowing $\exp(C_1D)\lambda^m$, since $D=o(\lambda)$. This proves that all these contributions together are $o(h^m)$.

**The circle about $-E_*$.** This nominal rate requires $j=m$. It occurs at most $k-m+1$ times in the list $E_1,\ldots,E_k$. Indeed while all $m$ carriers remain in one group, there are at most $k-m$ other groups, and a split separating carriers cannot be reversed. For $k>m$ use radius $r_k=A k/\lambda+D^{-1}$. On the circle $|p|\le\exp(C D r_k)$ by its product form and normalization at the center. The factors belonging to other nominal rates are bounded away from zero. The circle length cancels one inverse power of $r_k$, leaving a bound $C^k r_k^{-(k-m)}\exp(C D r_k)$ for (4). With (5) and (9), the sum over $k>m$ is at most

$$
h^m\sum_{k=m+1}^{D+1} C_2^k
\exp(C_2 D k/\lambda)\left(\frac{D}{\lambda}\right)^{k-m}
=o(h^m)
$$

by a geometric series.

For $k=m$ there is a single root pole at the perturbed rate $E_1$ for the distinguished lists. Its residue is

$$
p(-E_1)\prod_{i=2}^m(E_i-E_1)^{-1}.
$$

Here $p(-E_1)\to1$ uniformly since $E_1-E_*=O(1/\lambda)$ and $D/\lambda\to0$. The other factors converge uniformly to the unperturbed factors. All internal multipliers are continuous, even at zero. Integration against the four shrinking bumps therefore gives exactly the leading term of (8) by §4.

**More than $m$ packet leaves.** For $j>m$ use just one circle of radius $C_3(1+j)^2$ centered at zero. Choose $C_3$ so that this encloses all poles with at least unit separation, since all rates are at most $S^2$. Bound the numerator by $(C_4(1+j)^2)^D$. After (5), (9) and tree counting the bound for fixed $k,j$ is at most

$$
h^j\exp(C_5 D(1+\log(1+j))).
$$

The ratio $(1+\log(1+j))/(j-m)$ is bounded for integers $j>m$. Since $D=o(\lambda)$ this bound is at most $h^m\exp(-b\lambda(j-m)/2)$ for all sufficiently large $\lambda$. The sum over $k,j$ is $o(h^m)$. This completes (8).

## 6. Restoring equal angular norms

The perturbation in (6) singles out a parameter. We can add another field on precisely the same radial band to make its angular energy independent of the parameter direction while changing the normalized measurement in (8) by as little as desired.

Write $\tau_\lambda(r)$ for the angular $L^2$ norm of $\widehat f_\lambda$ at radius $r$. With vertical cosine $p_0$ and horizontal azimuth $\theta$, take a real-linear isometry $J_H$ of $E$ into the angular profiles supported in $1/2<|p_0|<3/4$ using modes of orders at least $H$. Concretely use a smooth even bump there times $\cos(q\theta)(-\sin\theta,\cos\theta,0)$ for distinct positive odd $q\ge H$, normalized in angular $L^2$. These are pairwise orthogonal, even under frequency reversal and horizontal solenoidal. The packet supports lie in $|p_0|<1/2$ for small $s$ and large $\lambda$. Add the Fourier profile

$$
\tau_\lambda(r) J_H\big(x-\langle x,e\rangle e\big).
\tag{11}
$$

Thus the total added field has angular norm $\tau_\lambda(r)\|x\|$ at every relevant radius, preserving the same upper bound on its exponential norm as for $f_\lambda$.

Hold $\lambda$ fixed while taking $H\to\infty$. The added profiles tend weakly to zero in Fourier $L^2$ uniformly on the parameter ball. Against each fixed test vector this follows by projection onto the tail of its azimuthal modes in the tangential frame. All the data now have support in a fixed bounded Fourier region. By the finite product approximations in §2, the contribution of (11) to any fixed jet polynomial tends to zero uniformly on $B$. Indeed in each additional product at least one linear factor tests (11), and all other factors are uniformly bounded. This applies also to the normalized combination of derivatives in (8), however large its finitely many coefficients are. Consequently, given any target accuracy and size, we may first take $\lambda$ sufficiently large and then $H$ sufficiently large to meet both. All added frequencies are above the original band, proving preservation of spectral equality if it was present initially.

## 7. Density and choice of a single family

Consider the real Fréchet space of linear maps into horizontal solenoidal fields with finite operator seminorms

$$
\|L\|_{[n]}=\sup_{x\in B}\|Lx\|_n,\qquad n=1,2,\ldots .
$$

Completeness follows by taking compatible limits in the operator Banach spaces. The equal-spectrum condition of Theorem 1 is closed. Indeed one can require for each rational radial interval that the squared Fourier norm restricted to it be a fixed multiple of $\|x\|^2$. These closed conditions give the angular statement by differentiation of the radial integrals, first on a countable dense rational subspace. At almost every radius the resulting scaled isometry on that subspace extends to all of $E$, giving representatives for every input by $L^2$ convergence.

Work either in the whole space or in that closed subset, restricting to the relatively open set of small maps in the theorem. One can instead prescribe any sufficiently small band-limited starting map on its whole low-frequency ball, by the closed condition that the Fourier restriction there agree with the starting map. In the equal-spectrum space take a starting map having the same property. These are Baire spaces with the indicated relative topologies.

For each $m\ge2$, each $e$ in a countable dense subset of the unit sphere, and integers $N\ge0$, $j\ge1$, require a finite real linear combination of the functions (1) approximating $\langle x,e\rangle^m$ on $B$ to uniform error strictly less than $1/j$. This is open by (3). It is dense. In any prescribed neighborhood first truncate the map to bounded frequencies, above any specified starting band. This changes the map arbitrarily little in the finitely many specified norms by a higher exponential bound. It preserves the radial norm property when imposed. Apply §§5–6 above that band with $P>N$, taking $a_0$ at least the largest weight in the neighborhood. The resulting perturbation can lie inside the neighborhood and achieve the desired accuracy. The combination in (8) is a real linear combination as required.

Choose a map in the countable intersection. The powers for all $e$ follow by norm approximation and homogeneity. Polarization now supplies every product of at least two continuous linear functionals. For unit linear functionals the missing first powers are recovered by uniform approximation on $[-1,1]$ using

$$
t\big(1-(1-t^2)^n\big)\longrightarrow t .
$$

These polynomials have lowest degree three. The coordinate polynomials with constants are uniformly dense in $C(B,\mathbb R)$ by Stone–Weierstrass. Subtracting their values at zero proves (1) with exactly the asserted closure. Each of these maps is nonzero. In particular applying Baire's theorem in a neighborhood of the zero map gives the asserted smallness in any prescribed finite list of norms.

## 8. Laws, sparse samples and errors

Let $\nu$ be a finite signed measure. If all derivatives of $V_\nu$ above some order vanish, integration annihilates the span in (1) and hence all continuous functions vanishing at zero. Thus $\nu=\nu(B)\delta_0$, using uniqueness of finite Borel measures on a compact metric space from their continuous integrals. For every other measure some derivative is nonzero, as are infinitely many others. Taylor expansion at the first nonzero derivative gives (2), since the initial vertical value is zero. This proves Theorem 1 and the sampling assertions in §1. In particular, for a difference of probability laws the exceptional multiple of $\delta_0$ must itself be zero.

For exact measurements the sparse-sample inverse is continuous for the weak topology of laws on $B$, using the product topology of the scalar observations. Indeed $x\mapsto v_x(t)$ is weakly continuous for fixed $t>0$. One way to see this is to use the convergent Picard expansion from §2 and truncate the initial frequencies first. The truncation error tends uniformly to zero by the positive exponential norm bound and continuity of the contraction in the data. With a bounded input spectrum each fixed tree integral at time $t$ has a bounded kernel on the product of the bounded frequency regions and is weakly continuous by the argument of §2. The uniform limits give the claim. Thus the map on laws is a continuous injection of a compact space into a Hausdorff space and is a homeomorphism onto its image.

The all-powers error condition has a limitation intrinsic to smooth data. For every fixed integer $D$ take $D+2$ distinct unit inputs. The constant function one and derivatives of orders $1,\ldots,D$ have a nonzero signed annihilator on these points by dimension. Its two parts, normalized to be probabilities, give distinct laws whose records differ by $O(t^{D+1})$. Therefore no single fixed power error allowance near zero gives uniqueness for all laws from the tail of a sequence. This concerns observations with an unknown bounded error at that rate, independent of the exact recovery established above.

## 9. Every prescribed tuple for sparse atomic laws

The independent time jets give control of *which* times work in the sharp sample theorem of [One time, every order, §1](../ContrastThresholds/Windows.md).

**Theorem 2.** Let $\mathcal X$ be any countably infinite alphabet of distinct inputs in $B$, and $\mathcal T$ any prescribed countably infinite subset of $(0,\infty)$. The map in Theorem 1 can be chosen so that, for every $s\ge1$, **every $2s-1$ distinct times in $\mathcal T$** distinguish all probability laws with arbitrary real weights on at most $s$ atoms of $\mathcal X$, with unknown supports. This number is sharp even for arbitrary scalar expectation tests. At each individual prescribed time one may simultaneously distinguish every finite signed combination on nonzero finitely supported real algebraic inputs with real algebraic weights. One may also prescribe a countable list of probability averages carried on compact intervals of positive times. Every $2s-1$ such averages with pairwise disjoint supporting intervals work, including any combination with point samples satisfying the same disjointness.

For any one map of Theorem 1, the following local assertion needs no exceptional set of times. Let $\nu_1,\ldots,\nu_r$ be finite signed laws independent modulo multiples of $\delta_0$. Then for some $\delta>0$ the evaluation matrix of their records at **any** $r$ distinct times in $(0,\delta)$ is invertible. This also holds with evaluation at times replaced by averaging against probability measures on strictly ordered disjoint subintervals of $(0,\delta)$.

To prove this, the linear map from the span of the $\nu_i$ to the sequence of mean derivatives at zero is injective by §8. Gaussian elimination on these sequences gives a new basis of records $g_i$ with distinct leading orders $k_1<\cdots<k_r$ and leading coefficients $c_i\ne0$. For each initial segment of length $j$ its Wronskian has leading term

$$
\left(\prod_{i=1}^j c_i\right)
\left(\prod_{1\le a<b\le j}(k_b-k_a)\right)
t^{\sum_{i=1}^j k_i-j(j-1)/2}.
$$

Indeed after factoring the powers of $t$ from the rows and columns the limiting matrix is the matrix of falling factorials of the $k_i$, of degrees zero through $j-1$. Taylor expansion of the derivatives gives this limit even for derivative orders exceeding a leading order, where the corresponding entry tends to zero. Thus all initial Wronskians are nonzero on some common interval $(0,\delta)$.

No nonzero combination of the first $j$ basis functions can have $j$ distinct zeros there. For $j=1$ this follows directly. Divide by $g_1$, which does not vanish, and differentiate. The new system $(g_i/g_1)'$, $i\ge2$, again has all initial Wronskians nonvanishing, since its first $k$ have Wronskian $W(g_1,\ldots,g_{k+1})/g_1^{k+1}$ by the product rule. Rolle's theorem and induction give the assertion, including the case of a constant after division. This proves invertibility. The determinant has constant nonzero sign for ordered times by continuity and connectedness. Integrating the rows independently over ordered intervals proves the averaging assertion.

Now take any $r+1$ distinct letters and the $r$ signed differences of their atoms against the last atom. They are independent modulo $\delta_0$ by total mass zero. For any $r$ chosen distinct times $t_i\in\mathcal T$, the evaluation determinant at times $\lambda^2 t_i$ is real analytic in $\lambda>0$ by §2 and nonzero for all sufficiently small $\lambda$ by the preceding argument. Its zero set is countable. Avoid these sets for all choices of letters, times and $r$. Also avoid the zeros at all individual rescaled prescribed times for the countable family of nonzero finite algebraic signed combinations on nonzero algebraic inputs, using (2). For prescribed averages, use the determinant with rows integrated against their respective time measures, allowing point masses. It too is analytic in $\lambda>0$ by the complex sector bound on compact sets. For disjoint intervals it is nonzero at all sufficiently small $\lambda$ by the local assertion, so we can avoid all these zeros as well. Choose $\lambda$ in $(1/2,1)$ and replace $Lx$ by $\lambda(Lx)(\lambda\,\cdot)$. The new record is $\lambda v_x(\lambda^2 t)$, so all requested determinants and individual values are nonzero. The scaling preserves (1), the common radial norm property and spatial entireness. Choose the initial smallness bounds with a factor $\sqrt2$ to spare.

Two candidate probability laws together have at most $2s$ distinct support points. Eliminate the last mass difference using total mass zero, and use the invertible matrix on the remaining differences. This proves sufficiency.

For sharpness take $k\le2s-2$ arbitrary scalar tests. Form columns of their values at the letters with the constant one adjoined as a first row. By the infinite Ramsey theorem applied finitely many times to signs of minors, there is an infinite subsequence on which the sign, including zero, of each fixed choice of rows on increasing columns of the corresponding size is constant. Let its column rank be $r$. Some $r$ rows give nonzero minors all of the same sign. On $r+1$ columns their alternating cofactors give a kernel vector of alternating signs for all the rows, since the selected rows span. Its entries sum to zero. Normalizing the positive and negative parts gives distinct laws with identical readings and at most $\lceil(r+1)/2\rceil\le s$ atoms each. This proves Theorem 2.

## 10. A second realization with compact spatial support

The density of (1) and the sampling conclusions of both theorems also hold with all initial fields smooth and supported in an arbitrarily small prescribed ball about the sensor. In this version we drop the radial isometry and entireness. In fact a bounded map into $H^1$ on fixed compact support is compact into $L^2$ by Rellich, so a scaled kinetic isometry on the infinite-dimensional parameter space would be impossible.

Use the Fréchet space of horizontal solenoidal linear families supported in the closed ball and bounded into every $H^n$, with the operator norms into these spaces. The support condition is closed. The regularity and continuity of §2 still apply since (3) is bounded by a sufficiently high Sobolev norm and bounded sets for all the norms have uniformly small tails in (3).

To repeat the density argument in §7, start with any family $L_0$ in a prescribed neighborhood controlling orders through $n_0$. Take $A>n_0+2$, $h=\lambda^{-A}$, and in (6) use the compact field

$$
f_\lambda=h\,(-\partial_2,\partial_1,0)
\left[\phi(y)\sum_{c\in\mathcal C}d_c e^{i\lambda c\cdot y}\right],
$$

where $\phi$ is real smooth with support inside the ball and $\phi(0)=1$. Choose $d_k=1$, $d_l=-i$, and conjugate coefficients for the negatives. The leading polarizations are precisely those of §4, and the $H^{n_0}$ norm is $O(h\lambda^{n_0+1})$. In the rescaled variables of §5 the background and packets have Fourier $L^1$ bounds $C/\lambda$ and $Ch$ respectively. After dividing by $h$ each packet converges to its assigned wave since $\int\widehat\phi=1$. Derivatives falling on $\phi$ give an extra factor $\lambda^{-1}$.

Use (7) with a **fixed** integer $P$ larger than $N$ and $2m(A+1)+2$. The degree $D$ is now fixed. In the jet expansion we may restrict scaled background frequencies to radius $\lambda^{-1/2}$ and scaled packets to within $\lambda^{-1/2}$ of their nominal carriers. The discarded tails are smaller than every inverse power of $\lambda$ in (3) in the rescaled variables. Indeed before rescaling the truncation is at distance $\sqrt\lambda$ from the respective centers, and all weighted Fourier $L^1$ norms of the background and of $\phi$ are bounded. The loss from the one stream derivative is at most polynomial. Continuity of the fixed jet polynomial on bounded sets of (3), with a Lipschitz bound there by multilinearity, makes the total change $o(h^m)$.

The proof of (8) now simplifies. There are only finitely many trees to consider. For $j\le m$ use circles of radius $C_D\lambda^{-1/2}$ at the unwanted rates, with $C_D$ large enough for the denominator bounds. Each integral there, including (9), is bounded by a constant times

$$
h^j\lambda^{-(k-j)}\lambda^{(k-P)/2}
\le \lambda^{m-P/2}=o(h^m).
$$

At the distinguished rate use a fixed small circle separated from the other rates. Each extra background input gives a factor $O(1/\lambda)$, while the pure $m$-wave integral converges after normalization to the same coefficient as before. More than $m$ packet leaves cost $O(h^{m+1})$ by a fixed enclosing contour. This proves (8) and hence the open dense approximation requirements within the support restriction.

Baire's theorem yields (1) and the law assertions follow as before. To include the prescribed countable sampling theorem, first use a ball of half the requested radius so that the final dilation in §9 stays within the prescribed ball.
