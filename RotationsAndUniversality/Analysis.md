# The sharp Gaussian growth window for analytic norms of three-dimensional Navier–Stokes flow

Write $D=\sqrt{-\Delta}$, $H_t=e^{-tD^2}$ and use the unitary Fourier transform with phase $-ix\cdot\xi$. Consider the unforced incompressible Navier–Stokes equations on $\mathbb R^3$ with viscosity one. For $\sigma\ge0$ consider all finite-energy Leray–Hopf solutions satisfying

$$
 \|u(t)\|_2=o(t^{-\sigma/2})\quad(t\to\infty).
 \tag{1}
$$

Here and throughout $\|\cdot\|_2$ means the ordinary $L^2$ norm. The case $\sigma=0$ includes every such solution by energy decay. We measure analytic norms against the free heat operator norm $\|e^{aD}H_t\|_{2\to2}=e^{a^2/(4t)}$, using the time scale $L=t/(1+a^2/(4t))$ of the frequencies it selects.

**Theorem.** Let $A(t)\ge0$ be any finite-valued function of large positive times. The following are equivalent.

1. For every solution in (1),
   $$
   \sup_{0\le a\le A(t)}
   L^{\sigma/2}e^{-a^2/(4t)}\|e^{aD}u(t)\|_2\longrightarrow0 .
   \tag{2}
   $$
2. Even restricting to global smooth solutions in (1) with arbitrarily small $H^4$ data, the quantity in (2) stays bounded for each solution at all sufficiently large times.
3. The squared window satisfies
   $$
    A(t)^2/t\le (1+2\sigma)\log t+(4-2\sigma)\log\log t+O(1).
    \tag{3}
   $$

In (2) one may also replace $u(t)$ by $u(t)-H_tg$ for the fixed effective heat datum from the [relative heat profile theorem](../EverywhereLocal/Heat.md). Indeed for this difference the norm at each radius under (3) is bounded by

$$
 e^{-a^2/(4t)}\|e^{aD}(u(t)-H_tg)\|_2
 \le o(1)\, t^{-1/4} L^{-\sigma}
      \frac{e^{a^2/(4t)}}{1+a^2/(4t)}
 \tag{4}
$$

uniformly in the window. In the necessity proof the norm in (2) becomes unbounded even on boxes of frequencies, so the converse does not require that the whole analytic norm be finite.

In particular, with $\operatorname{rad}(u(t))=\sup\{a\ge0:e^{aD}u(t)\in L^2\}$,

$$
 \frac{\operatorname{rad}(u(t))^2}{t}
 -(1+2\sigma)\log t-(4-2\sigma)\log\log t
 \longrightarrow +\infty .
 \tag{5}
$$

Indeed every fixed additive constant in (3) is allowed. The sharpness assertion concerns the Gaussian-normalized norms. A large norm does not prove failure of analytic continuation. No regularity assertion before the regular tail is needed.

[Herbst and Skibsted, Theorems 1.2 and 6.1](https://arxiv.org/pdf/0907.4351) give the leading large-time radius bound under power decay. For refined small-time lower bounds see [Li and Zhang](https://arxiv.org/abs/2406.10865). We use the effective datum and the [frequency tree construction](../AnglesAndLimits/Flows.md), together with the sparse-scale strategy of [late sampling](../ProjectiveSchemesAndLimits/Sampling.md). A finite window of high derivatives alone does not bound an exponential multiplier. Our upper estimate uses a directional Fourier integral together with the radial analytic norm. Two transverse effects, angular concentration and incompressibility, produce the power of the logarithm in (4).

## 1. Starting at the diffusive scale

The effective datum theorem and its [fixed derivative extension](../OneCubicAndOneSensor/Hierarchy.md) give one $g\in L^2$ such that

$$
 \|u(s)-H_sg\|_2=o(s^{-1/4})\|H_sg\|_2,\qquad
 \|D^2u(s)\|_2\le 2\|D^2H_sg\|_2
$$

on the sufficiently late regular tail. In particular $\|H_sg\|_2=o(s^{-\sigma/2})$ and $\|D^2u(s)\|_2=o(s^{-1-\sigma/2})$ by smoothing over the last half of the time interval.

We will need the following slightly stronger unweighted error bound. For $M\to\infty$,

$$
 \|u(M)-H_Mg\|_2=o(M^{-1/4-\sigma}).
 \tag{6}
$$

To obtain the extra decay when $\sigma>0$ we recall details about the trees. After a fixed restart time $S$, at elapsed time $s$, the solution is $\sum_{n\ge1}U_n(h,s)$ with $U_1=H_sh$ and $h$ as small in $H^1$ as needed. The passage from $H_sh$ to the effective heat profile at physical time $S+s$ changes it by an exponentially small error, by cutting off above a fixed squared frequency. Thus $\|H_sh\|_2=o(s^{-\sigma/2})$. We choose the effective datum from this construction.

Here are the precise tree bounds used from Sections 1–3 of the [derivative window proof](../AnglesAndLimits/Flows.md). For each ordered full binary tree of size $n\ge2$ with frequencies $\eta_i$ summing to the output frequency, the integrand in absolute value is at most

$$
 C^n R e^{-sR^2}\prod_i B(\eta_i),\qquad
 B(\eta)=|\widehat h(\eta)|/|\eta|,\qquad
 c^n\max_i|\eta_i|\le R\le\max_i|\eta_i|,\qquad c=\sqrt{7/8}.
 \tag{7}
$$

The last inequalities follow by iterating the bounds for the parent label. The tree count is at most $4^n$. The same construction works conversely for any sufficiently small real solenoidal $h$ in $H^4$, producing a global regular solution with small $H^4$ datum at $S=0$. For a pair of leaves with output squared frequency at least twice the larger input squared frequency the tree uses the ordinary forward Duhamel integral. These facts will also be used in the converse.

For $s\ge1$, Cauchy–Schwarz on dyadic frequency shells gives

$$
 \|Be^{-s|\cdot|^2}\|_1=o(s^{-1/4-\sigma/2}).
 \tag{8}
$$

Indeed the mass in Fourier $L^2$ on a ball of radius $r$ is $o(r^\sigma)$ as $r\downarrow0$ by testing the heat norm at $r^{-2}$. A shell of radius $r$ thus costs at most $C r^{1/2+\sigma}e^{-s r^2/4}$ with a vanishing coefficient at small radii. The bound with a constant holds on all shells by integrability in $L^2$.

In (7) cancel a largest denominator against $R$ and put this factor in $L^2$. Reserve another factor for (8). Put half of the exponential on each of these two factors with time $sc^{2n}/2$, and bound the remaining $L^1$ norms by $\|B\|_1\lesssim\|h\|_{H^1}$. Young's inequality bounds the degree $n$ norm by

$$
 C_{h,\sigma}(C_\sigma)^n\|B\|_1^{n-2}s^{-1/4-\sigma}
$$

with little-oh for each fixed $n$. This uses bounds by the same powers also at times below one, by the unweighted norms. Choose the restart sufficiently late for geometric summability. This proves (6). The same reasoning with just the largest factor shows that small $h$ with $\|H_sh\|_2=o(s^{-\sigma/2})$ gives a solution satisfying (1), taking $\|B\|_1$ sufficiently small depending on $\sigma$.

For every fixed $K>0$ we have

$$
 \|e^{K\sqrt M D}u(M)\|_2+
 M^{3/4}\|e^{K\sqrt M|\cdot|}\widehat u(M)\|_1=o(M^{-\sigma/2}).
 \tag{9}
$$

To see this rescale $v(\tau,x)=M^{3/4}u(M\tau,\sqrt M x)$ on $1/2\le\tau\le1$. The nonlinear coefficient becomes $M^{-1/4}$ and the initial $H^2$ norm is $o(M^{-\sigma/2})$ by the estimates above and interpolation. Use the supremum of the $H^2$ norm weighted by $e^{2K(\tau-1/2)D}$. The product estimate follows by submultiplicativity of the weight and the ordinary Fourier proof of the $H^2$ algebra inequality. The heat multiplier with one derivative between weights at times $\rho<\tau$ has norm at most $C_K(\tau-\rho)^{-1/2}$ by completing a square. The mild equation therefore contracts on a ball of radius $C_K$ times the initial norm, increasing $C_K$ if necessary. Uniqueness on the regular tail identifies the solution. The Fourier $L^1$ bound follows from $H^2$ by Cauchy–Schwarz.

For $a^2/(4t)\le2$ we already obtain (2). For (4) start at $t/2$ with (6), propagate the error by the heat semigroup to $t$ and use the preceding rescaled bilinear estimate for the nonlinear integral. Its weighted norm is at most $C_K t^{-1/4}o(t^{-\sigma/2})^2$, as required.

## 2. A directional estimate across the long interval

Put $\beta=a^2/(4t)\ge2$, $b=a/(2t)$, and $M=b^{-2}=t/\beta$. Thus $M$ is comparable with $L$ and tends uniformly to infinity under (3). Work on $M\le s\le t$. For a field $v$ put

$$
 F_s(v,\xi)=e^{2sb|\xi|-sb^2}|\widehat v(s,\xi)|,\qquad
 W_s(f)=\sup_{|e|=1}\int e^{-sb(|\xi|-e\cdot\xi)/2}|f(\xi)|\,d\xi .
$$

Use the norm

$$
 \|v\|_X=\sup_{M\le s\le t}
 \left(\|v(s)\|_2+\|F_s(v)\|_2+s^{3/4}W_s(F_s(v))\right).
$$

All Fourier bounds below apply to vector lengths. One can take continuous $L^2$ fields with finite displayed norm, a Banach space by pointwise lower semicontinuity in $L^2$ of the weighted terms. Unit vectors $e$ in the supremum provide control near a chosen direction with no loss from summing over directions.

The linear solution $H_{s-M}u(M)$ has norm $o(M^{-\sigma/2})$. Indeed its weighted transform in absolute value is

$$
 e^{-(s-M)(|\xi|-b)^2}F_M(u,\xi).
$$

For $s\le2M$ use (9). For $s>2M$ the additional weight defining $W_s$ gives an overall multiplier bounded by $e^{-s|\xi-be|^2/4}$ on $F_M$, of $L^2$ norm $O(s^{-3/4})$ uniformly in $e$.

Let $\mathcal B(v,w)$ be the forward integral from $M$ of the heat semigroup applied to $-\mathbb P\operatorname{div}(v\otimes w)$, where $\mathbb P$ is the Leray projection and both fields are solenoidal. We claim

$$
 \|\mathcal B(v,w)\|_X
 \le C b^{1/2}e^\beta\beta^{-5/4}\|v\|_X\|w\|_X .
 \tag{10}
$$

Normalize both input norms to at most one. For $\xi=\eta+\zeta$ put $\Delta_*=|\eta|+|\zeta|-|\xi|$. At output time $s$ and input time $r<s$ the radial weighted integrand is bounded, up to an absolute factor, by

$$
 e^{rb^2} |\xi| e^{-(s-r)(|\xi|-b)^2}
 \int \sin\vartheta\, e^{-2rb\Delta_*}
 F_r(v,\eta)F_r(w,\zeta)\,d\eta ,
 \qquad \vartheta=\angle(\eta,\zeta).
 \tag{11}
$$

Here a qualification is needed for almost opposite frequencies. The divergence contraction directly gives the smaller of $|\xi|$ and the length of the other input frequency times $\sin\vartheta$. When $\vartheta\le\pi/2$ this gives (11). For $\vartheta>\pi/2$ use (11) with $\sin\vartheta$ replaced by one. Denote this modified factor by $m(\vartheta)$. In all cases the outer frequency factor with the Gaussian costs at most $C(b+(s-r)^{-1/2})$.

We show that the convolution inside (11), with the modified factor, costs at most

$$
 C (b\sqrt r)^{-1}r^{-3/4}\quad\text{in }L^2,\qquad
 C (b\sqrt r)^{-1}r^{-3/2}\quad\text{in }W_s .
 \tag{12}
$$

By symmetry take $|\eta|\le|\zeta|$. If $|\eta|\le b/4$, then

$$
 \|1_{\{|\eta|\le b/4\}} F_r(v)\|_1
 \lesssim b^{3/2}e^{-rb^2/2}
 \lesssim (b\sqrt r)^{-1} r^{-3/4}.
$$

Use Young's inequality for $L^2$. For $W_s$ use $s\ge r$ and the identity

$$
 |\xi|-e\cdot\xi+\Delta_*=
 |\eta|-e\cdot\eta+|\zeta|-e\cdot\zeta .
 \tag{13}
$$

This pays the directional weights of both inputs and we use $W_r(F_r(w))\le r^{-3/4}$.

Otherwise $|\eta|\ge b/4$. Since

$$
 \Delta_*\ge \tfrac12|\eta|(1-\cos\vartheta),
$$

we have $m(\vartheta)e^{-rb\Delta_*/2}\lesssim(b\sqrt r)^{-1}$. This proves the second bound by (13). For the first, apply the Schur test to the operator on $F_r(w,\zeta)$ with kernel

$$
 1_{\{b/4\le|\eta|\le|\zeta|\}}
 e^{-3rb\Delta_*/2}F_r(v,\eta),\qquad \eta=\xi-\zeta .
$$

With $\xi$ fixed, $\Delta_*\ge|\eta|-(\xi/|\xi|)\cdot\eta$ by (13), using any direction at zero. With $\zeta$ fixed, the preceding lower bound on $\Delta_*$ gives at least half the corresponding deficit with direction $\zeta/|\zeta|$. Both kernel integrals are bounded by $W_r(F_r(v))\le r^{-3/4}$. This proves (12).

Combining (11) and (12), substituting $y=sb^2$ and $x=rb^2$, gives for the two weighted terms in the norm the bound

$$
 C b^{1/2}\int_1^y e^x(1+(y-x)^{-1/2})x^{-5/4}(y/x)^{3/4}\,dx
 \lesssim b^{1/2}e^y y^{-5/4}
 \lesssim b^{1/2}e^\beta\beta^{-5/4}.
$$

Indeed split at $y/2$, with any polynomial loss in the earlier part absorbed by the exponential. For the unweighted term, the input Fourier $L^1$ norms are $O(b^{3/2})$. On $|\xi|\le b$ this follows from ordinary $L^2$. Outside, the multiplier defining $W_r(F_r)$ on the unweighted transform is at least one for **every** $e$, since $2|\xi|-(|\xi|-e\cdot\xi)/2\ge|\xi|$. Thus the ordinary unweighted integral costs at most $C b^{3/2}\sqrt t=C b^{1/2}\sqrt\beta$, also covered by (10).

## 3. The upper bound

Write $K=b^{1/2}e^\beta\beta^{-5/4}=t^{-1/4}e^\beta/\beta$. Condition (3) gives

$$
 KM^{-\sigma/2}=t^{-1/4-\sigma/2} e^\beta\beta^{\sigma/2-1}=O(1)
$$

uniformly for $2\le\beta\le A(t)^2/(4t)$ by monotonicity and substitution. Hence (10) gives a contraction on a ball of radius $o(M^{-\sigma/2})$ about zero for the mild equation with the linear term above. The resulting solution is the given one by uniqueness. For instance both solutions have bounded Fourier $L^1$ norms on this interval, so an $L^2$ difference estimate with integrable kernel $(s-r)^{-1/2}$ gives uniqueness on successive short intervals. This proves (2) and bounds the nonlinear contribution in (4) by $o(KM^{-\sigma})$.

The linear error at time $t$ is bounded after weighting by

$$
 \exp\!\left(\frac{\beta M}{t-M}\right)\|u(M)-H_Mg\|_2.
$$

By (6) this is $o(M^{-1/4-\sigma})=o(KM^{-\sigma})$, uniformly for $\beta\ge2$. This proves (4). Also for the linear heat profile alone one has

$$
 \|e^{aD-\beta}H_tg\|_2=o(L^{-\sigma/2})
 \tag{14}
$$

whenever $L\to\infty$, since $e^{-t(|\xi|-b)^2}\le C e^{-L|\xi|^2/4}$ by completing the square. This explains the choice of normalization independently of the nonlinear argument.

## 4. Sparse pairs of packets

Suppose (3) fails. Choose times $t_j$ tending to infinity so fast that $t_{j+1}\ge\exp(t_j)$ and, writing

$$
 \beta_j=\left(\tfrac14+\tfrac{\sigma}{2}\right)\log t_j+
       \left(1-\tfrac{\sigma}{2}\right)\log\log t_j+4j ,
$$

we have $a_j=2\sqrt{t_j\beta_j}\le A(t_j)$. This is possible since the excess in (3) is unbounded along some sequence. Take $t_1$ sufficiently large. Set $B_j=\sqrt{\beta_j}$, $M_j=t_j/\beta_j$ and $m_j=\delta\,2^{-j} M_j^{-\sigma/2}$ for a fixed arbitrarily small $\delta>0$.

Use the coordinates $p=\sqrt{t_j}\xi$ in the $j$th family. For $B=B_j$ take cubes of fixed half-width $\kappa>0$ at the centers

$$
 B e_1,\qquad B e_1+e_2 ,
$$

and their reflections through zero. Write $P(p)=I-pp^{\mathsf T}/|p|^2$. The Fourier field on the first two cubes is respectively $P(p)e_3$ and $P(p)e_2$, extended evenly to their reflections and zero elsewhere. Denote it by $V_j(p)$. Define

$$
 \widehat h_j(\xi)=m_j t_j^{3/4} V_j(\sqrt{t_j}\xi),
 \qquad h=\sum_{j\ge1} h_j .
$$

These are real solenoidal data. Each family has Fourier $L^2$ norm comparable to $m_j$ and occupies frequencies comparable to $M_j^{-1/2}$. The supports are disjoint and bounded, so $h$ is small in $H^4$. The $L^2$ mass in a ball of radius $r$ is $o(r^\sigma)$ as $r\downarrow0$ by summing from the first family meeting the ball and using $2^{-j}$. A dyadic sum as in (8) gives $\|H_th\|_2=o(t^{-\sigma/2})$.

Take the solution $\sum_n U_n(h,t)$ from (7), with coefficient smallness ensured by the choice of $\delta$. It satisfies (1) by Section 1. Even its actual initial datum lies in every $H^k$, since the Fourier support in degree $n$ lies in a ball of radius $O(n)$ and the unweighted norms decrease geometrically by (7).

We estimate the analytic norm at time $t=t_j$, restricting to the cube $Q$ of half-width $\kappa/2$ centered at $2B e_1+e_2$ in $p$-coordinates. Suppress $j$ from $m,M,\beta$. The multiplier including Gaussian normalization is

$$
 \mathcal E(p)=e^{2B|p|-\beta}\le e^{3\beta+O(B)}
     = t^{3(1/4+\sigma/2)+o(1)}
 \quad (p\in Q).
 \tag{15}
$$

We first consider only family $j$. The linear and cubic terms have no support on $Q$ by their first coordinates. In degree two only the positive cross interactions contribute. Their output squared frequency exceeds twice the larger input squared frequency, so this is the ordinary forward integral.

In the rescaled Fourier variable we measure $t^{-3/4}\widehat u(t,p/\sqrt t)$ in $L^2(dp)$, which preserves the physical $L^2$ norm. Changing the time variable to the fraction of $t$ in the quadratic integral gives overall coefficient $C m^2 t^{-1/4}$, up to a common imaginary unit, with $C>0$ fixed. At $p=y+z$ the scalar time factor is

$$
 \int_0^1 e^{-(1-s)|p|^2-s(|y|^2+|z|^2)}\,ds
 \ \gtrsim\ \beta^{-1}e^{-|y|^2-|z|^2}
$$

by using the final interval of length $\beta^{-1}$. Multiplication by $\mathcal E(p)$ gives at least $c_0 e^\beta/\beta$, since

$$
 2B|p|-\beta-|y|^2-|z|^2
 \ge\beta-|y-Be_1|^2-|z-Be_1|^2\ge\beta-C_0 .
$$

For $y$ in the first cube and $z$ in the second put $U=P(y)e_3$, $V=P(z)e_2$. The third component of the summed multiplier after pairing the orders is

$$
 e_3\cdot P(p)\big(U(p\cdot V)+V(p\cdot U)\big).
$$

At the centers this equals $-B^2/(B^2+1)$. Its variation is $O(\kappa)$ since derivatives of $P$ are $O(B^{-1})$ on these frequency regions. Fix $\kappa$ small so it has one sign and absolute value at least $1/2$. For every $p\in Q$ the available intersection of the two input cubes has volume bounded below by a fixed positive constant. Thus the Gaussian-normalized quadratic contribution restricted to this box has $L^2$ norm at least

$$
 c_1 m^2 t^{-1/4} e^\beta/\beta .
 \tag{16}
$$

## 5. Isolation from every other interaction

We show the remaining contributions on $Q$, including the multiplier (15), are $o(M^{-\sigma/2})$. We give details because the multiplier can greatly magnify an ordinary error estimate. Put $d=1/4+\sigma/2$ and let $n$ denote tree size.

* **Large trees.** By (7) and Young's inequality the sum at degree $n$ in ordinary $L^2$ is at most $C\|h\|_2(C'\|B(\cdot)\|_1)^{n-1}$, where $B(\cdot)$ here denotes the function in (7). Indeed cancel the largest denominator and sum over which input is largest. The geometric base can be made arbitrarily small by decreasing $\delta$. Fix $\epsilon>0$ with $2\epsilon|\log c|<1/4$ for the constant in (7). Choose $\delta$ so that the sum for $n>\epsilon\log t$ is $O(t^{-3d-\sigma/2-2})$. This suffices by (15).

* **An earlier family at size $n\le\epsilon\log t$.** Its frequencies have squared length at least a constant times $1/M_{j-1}$. Hence $tR^2\gtrsim t^{3/4}/M_{j-1}\ge t^{1/2}$ for all large $j$, by the spacing. The exponential in (7) absorbs the whole loss in (15) and the final normalization. The absolute convolution bound just used applies unchanged to subsets of the frequency domain.

* **A later family at size $n\le\epsilon\log t$, without earlier inputs.** If all inputs are later, their sum cannot reach $Q$ since $n/\sqrt{M_{j+1}}=o(t^{-1/2})$. Otherwise a largest frequency belongs to family $j$. In addition to the largest factor used in $L^2$, designate one later factor and bound its weighted Fourier $L^1$ norm by $C M_{j+1}^{-1/4}\|h\|_2$ by Cauchy–Schwarz on the ball. This decays faster than every negative power of $t$. The additional choices of index cost at most $n$, absorbed in the geometric sum.

* **Only family $j$, degree at least four.** Now the weighted Fourier $L^1$ norm of one input with reciprocal radius is at most $C m M^{-1/4}$, again by the ball bound. In degree four the exponential in (7) gives the extra factor $e^{-c_2\beta}$ for fixed $c_2>0$, since every input radius is comparable to $M^{-1/2}$. In degrees at least five ignore this gain and sum geometrically. Before multiplication by (15) the resulting upper bound is
  $$
    C\left(e^{-c_2\beta}m^4 M^{-3/4}+m^5 M^{-1}\right).
  $$
  Since $m\le M^{-\sigma/2}$ and $M=t^{1+o(1)}$, after multiplication by (15) and $M^{\sigma/2}$ the first term is $O(t^{-c_2 d+o(1)})$ and the second $O(t^{-d+o(1)})$.

These estimates prove isolation. By (16) and the definition of $\beta_j$, the lower bound for the norm in (2) at $a_j$ is, up to fixed positive factors and a vanishing error,

$$
 M^{\sigma/2}m^2 t^{-1/4} e^\beta/\beta
 =\delta^2 4^{-j}e^{4j}
     \left(\frac{\beta}{\log t}\right)^{\sigma/2-1}
 \longrightarrow\infty .
$$

Here $M/L$ stays bounded and tends to one. By (14) subtracting the effective heat orbit cannot remove this divergence. This proves the converse and the theorem.

## 6. The exact criterion for general doubling decay bounds

There is a version with no power law. Let $m:(0,\infty)\to(0,\infty)$ be nonincreasing, constant below one and satisfying $m(s)\le C m(2s)$ everywhere. In (1) replace $t^{-\sigma/2}$ by $m(t)$, and in (2) replace $L^{\sigma/2}$ by $1/m(L)$. Then statements 1 and 2 remain equivalent, with the exact window criterion

$$
 \frac{e^{\beta_*}}{1+\beta_*}t^{-1/4}
 m\left(\frac{t}{1+\beta_*}\right)=O(1),
 \qquad \beta_*=\frac{A(t)^2}{4t}.
 \tag{17}
$$

For example, $m(t)=(1+\log^+ t)^{-q}$ for $q>0$ changes the coefficient of $\log\log t$ in (3) at $\sigma=0$ to $4+4q$.

Here are details of the extension. Doubling gives $m(x)/m(y)\le C(y/x)^p$ for $0<x\le y$, with some fixed $p\ge0$, so (17) forces $\beta_*=O(\log t)$. The left side is nondecreasing in $\beta_*$. Section 1 uses the ball bound $o(m(r^{-2}))$ and (8) becomes $o(s^{-1/4}m(s))$. For shells of radius $r\le s^{-1/2}$ use monotonicity, and above that scale absorb the factor $C(sr^2)^p$ in the Gaussian. Replacing time by $sc^{2n}/2$ costs at most a fixed exponential in $n$, still absorbed by taking the restart sufficiently late. This gives (6) with $M^{-1/4}m(M)^2$ on the right, and (9) with $m(M)$. Now (17) gives $K m(M)=O(1)$ in Section 3, completing the positive implication. All bounds use comparability of $m(L)$ and $m(M)$.

For necessity choose $t_j$ as before, now with the left side of (17) at least $e^{4j}$, and choose $\beta_j\le\beta_*$ making that expression comparable to $e^{4j}$. This is possible even for discontinuous $m$ by taking the first crossing at integer arguments or the terminal argument if earlier. Each step increases the expression by at most $eC$. We still have $\beta_j\asymp \log t_j$ by the power lower bound and boundedness of $m$, using $j=o(\log t_j)$. Take packet amplitudes $\delta 2^{-j}m(M_j)$. The same ball estimate follows by monotonicity and doubling, and the heat estimate follows by the shell argument. The first three isolation bounds apply with polynomial losses of fixed order, since $1/m(M_j)$ and $e^{3\beta_j}$ are polynomially bounded. For the last bound use
$$
 e^{3\beta_j}=t_j^{3/4+o(1)}m(M_j)^{-3}.
$$
After dividing by $m(M_j)$ the fourth degree costs at most $t_j^{o(1)} e^{-c_2\beta_j}$ and the higher degrees at most $t_j^{-1/4+o(1)}m(M_j)$. Both vanish. The normalized main term is bounded below by a positive multiple of $\delta^2 4^{-j} e^{4j}$. This proves (17).
