# A sharp sampling law for universal large-time limits of three-dimensional Navier–Stokes flow

Consider the unforced incompressible equations on $\mathbb R^3$ at viscosity one. One global regular solution, observed on one plane at successively larger scales, can approximate **every smooth three-component velocity history** on the plane. The same solution works for every power normalization above the energy threshold. There is an exact criterion on which observation scales suffice, even if one only wants to approximate a constant record at a single point. For sparser observations Section 8 gives the exact Hausdorff dimension of the exponents that work. Under the sampling criterion the possible normalized total energy histories are exactly the completely monotone functions.

The result is unconditional. It concerns the open set $\mathcal G$ of real, solenoidal $H^4$ data with global regular evolution, with its $H^4$ topology. It does not assume global regularity for all data. There is no spatial support or moment condition on the initial field.

Write $u(t)=S_t f$ for the strong evolution from $f$, so

$$
\partial_tu+(u\cdot\nabla)u+\nabla p=\Delta u,\qquad
\nabla\cdot u=0,\qquad u(0)=f .
$$

The subscript $\sigma$ on a function space imposes zero divergence. Residual means containing a countable intersection of open dense sets in the indicated space.

## 1. The classification

Let $\Lambda\subset[2,\infty)$ be any allowed set of spatial scales. Put

$$
I_\Lambda=\{n\ge1:\Lambda\cap[2^n,2^{n+1})\ne\varnothing\},\qquad
U_{R,\beta}(t,x)=R^\beta u(R^2t,Rx).
$$

Use convergence on compact time intervals in $(0,\infty)$ in every $C^j_t H^k_x$ norm, with the spatial norms on all of $\mathbb R^3$. Denote by $\mathcal H$ the solenoidal heat trajectories in this topology. Equivalently these are continuous $L^2$ paths $v(t)$ for positive times with $v(t)=e^{(t-s)\Delta}v(s)$ for $0<s<t$. No bound at zero is imposed.

**Theorem.** The following are equivalent.

1. $\displaystyle\sum_{n\in I_\Lambda}\frac1n=\infty$.
2. For a residual set of data in $\mathcal G$, simultaneously for **every** $\beta>3/2$, the limits of $U_{R,\beta}$ along sequences $R\in\Lambda$ tending to infinity form exactly $\mathcal H$.
3. For a residual set of data in $\mathcal G$, simultaneously for every $\beta>3/2$, the restrictions of $U_{R,\beta}$ to any plane through the origin have every smooth $\mathbb R^3$-valued function on the product of that plane and $(0,\infty)$ as a subsequential limit in $C^\infty_{\rm loc}$.
4. For some datum in $\mathcal G$ and a set of exponents $\beta>3/2$ of positive measure, the scalar functions $R^\beta u_1(R^2t,0)$ can approach the constant one uniformly on $1\le t\le4$ along arbitrarily large allowed scales.

The sequences can depend on the exponent and target. Below and at the threshold $\beta=3/2$, the rescaled fields of **every** datum in $\mathcal G$ tend to zero in the stated global spatial topology.

One can impose any finite list of smooth real equations on the initial datum and retain the residual conclusions on their regular level set in $\mathcal G$ (where their joint derivative is onto). This includes preserving finite observations at early times under the stated rank hypothesis.

Thus dyadic sampling suffices. Even $\Lambda=\{j!:j\ge2\}$ suffices by $\log(j!)\le j\log j$, whereas $\{2^{j^2}:j\ge1\}$ fails already for assertion 4. The plane assertion concerns the restriction of the velocity, with no restriction on normal derivatives. In the bulk the heat equation remains visible.

**Context.** Cazenave, Dickstein and Weissler studied [universal solutions of the heat equation](https://doi.org/10.3934/dcds.2003.9.1105). A different source of motivation is the separation of scales in OpenAI's [*Robust blowup in unforced 3D Navier–Stokes V*](https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/paper.pdf), especially the choice of later waves before earlier preparation in §§3–4. Here we construct successive large scales while enforcing exponential decay beyond each finite stage. This compensates for low frequencies created by nonlinear interactions, which could otherwise dominate the next requested signal for large $\beta$. We give the analytic argument in full.

## 2. A low-frequency correction giving exponential decay

Write $\mathcal D=-\mathbb P\operatorname{div}$ for projected negative divergence. For $a\ge0$ and a time-dependent field $w$ define

$$
W_a(\xi)=\operatorname*{ess\,sup}_{t\ge0} e^{at}|\widehat w(t,\xi)|,\qquad
\|w\|_{X^k_a}=\|\langle\xi\rangle^k W_a\|_2,\qquad
\|w\|_{Y_a}=\||\xi|^{1/2} W_a\|_2.
$$

Use $P_a$ for the Fourier cutoff $|\xi|^2<a$ and $Q_a=1-P_a$. Given small $g=Q_ag$ in $H^4_\sigma$, solve

$$
w=e^{t\Delta}g+B_a(w,w)
$$

where the high part of $B_a(v,w)$ integrates $e^{(t-s)\Delta}\mathcal D(v\otimes w)(s)$ from $0$ to $t$, and the low part integrates the same expression **from infinity to $t$**, meaning the negative of the integral from $t$ to infinity. The latter exponential is only used on the low frequencies.

For $\lambda=|\xi|^2$ the Fourier envelope of $B_a$ is bounded by

$$
C|\xi|^{-1}(V_a*W_a)(\xi).
\tag{1}
$$

Indeed for $\lambda\ge a$ the scalar integral after weighting is

$$
\int_0^t e^{-(\lambda-a)(t-s)}e^{-as}\,ds\le 2/\lambda
$$

by integrating the faster exponential. For $\lambda<a$ the corresponding future integral is $e^{-at}/(2a-\lambda)\le1/\lambda$. The multiplier of $\mathcal D$ costs at most $C|\xi|$.

The following estimates hold uniformly in $a$.

$$
\begin{aligned}
\|B_a(v,w)\|_{X^0_a}&\le C\|v\|_{X^0_a}\|w\|_{Y_a},\\
\|B_a(v,w)\|_{Y_a}&\le C\|v\|_{Y_a}\|w\|_{Y_a},\\
\|B_a(v,w)\|_{X^4_a}&\le C\|v\|_{X^4_a}\|w\|_{X^4_a}.
\end{aligned}
\tag{2}
$$

The first estimate also holds with the two norms exchanged. To see these facts, take the inverse Fourier transforms of the nonnegative envelopes in (1). For the first line use $\|fg\|_{\dot H^{-1}}\lesssim\|fg\|_{6/5}\le\|f\|_2\|g\|_3$ and $\dot H^{1/2}\hookrightarrow L^3$. For the second use $L^{3/2}\hookrightarrow\dot H^{-1/2}$. For the third distribute $\langle\xi\rangle^4$ over the convolution by the sum of the two input weights and apply the first line.

Consequently the contraction on a small $X^4_a$ ball gives a unique small solution $W(a,g)$ there, real by symmetry. Its initial value is

$$
g+C_a(g),\qquad C_a(g)=P_a B_a(W,W)(0).
$$

Splitting the future integral at zero gives the ordinary forward mild equation for this datum. The integrals are continuous in $H^4$ by (1), dominated convergence and the mild formula. All fixed point bounds, including Lipschitz dependence on $g$, are uniform for $g$ in a fixed small ball. Moreover

$$
\|C_a(g)\|_{H^4}+\operatorname{Lip}(C_a)\le C a^{1/4}\qquad (0<a\le1).
\tag{3}
$$

In fact $V_a*W_a$ is bounded by the product of the two $X^0_a$ norms, and $|\xi|^{-1}$ has $L^2$ norm $O(a^{1/4})$ on the low ball. Apply the same estimate to differences. The maps are smooth by the fixed point equation and invertibility of its linearization.

An important compatibility follows. If $w=W(a,g)$ and $0<b<a$, then

$$
w=W(b,Q_bw(0)).
\tag{4}
$$

On frequencies $|\xi|^2<b$ the exponential bound makes the terminal term in the backward integral vanish. On the remaining frequencies use forward evolution. Uniqueness in the small ball proves (4), taking the input ball sufficiently small throughout.

## 3. Regularity and the topology of limits

We record the positive-time smoothing used below. For the ordinary forward problem with nonlinearity multiplied by $\epsilon>0$, data $f$ with $\epsilon\|f\|_{\dot H^{1/2}}$ sufficiently small give

$$
\left\|\sup_{t\ge0} e^{\sqrt t|\xi|}|\widehat w(t,\xi)|\right\|_{L^2_\xi}
\le C\|f\|_2 .
\tag{5}
$$

The supremum is understood essentially. Indeed the estimates in (2) at $a=0$ for $X^0$ and $Y$ still hold with this weight. In a convolution use $\sqrt t\le\sqrt s+\sqrt{t-s}$ and the triangle inequality on the input frequencies. The excess exponential is absorbed by half the heat decay since $e^{z-z^2/2}$ is bounded for $z\ge0$. The linear term obeys the same weighted estimate. Contract in the weighted $Y$ norm with the additional weighted $X^0$ norm scaled by $\|f\|_{\dot H^{1/2}}/\|f\|_2$ for nonzero $f$. This proves (5). For smooth data this is the usual strong flow by local uniqueness, or by comparing the same Picard iterates on a short regular interval. Away from zero (5) bounds every spatial Sobolev norm. The differential equation then bounds time derivatives by taking more spatial derivatives.

For a global regular finite-energy flow, the energy identity gives a sequence of times with $\|\nabla u(t)\|_2\to0$. Interpolation with bounded energy makes $\|u(t)\|_{\dot H^{1/2}}$ small there. Restart at one such time. By (5), for almost every nonzero frequency the transform tends to zero and has an $L^2$ majorant. Thus $\|u(t)\|_2\to0$, and all $H^k$ norms tend to zero by the same bound at times at least one after restart. This proves openness of $\mathcal G$ by continuous dependence through a sufficiently late time and small-data continuation. The finite-time dependence used here is smooth in $H^4$ by the mild contraction, using the algebra property and the integrable $(t-s)^{-1/2}$ gradient bound on successive short intervals.

Rescaling gives $\|U_{R,\beta}(t)\|_2=R^{\beta-3/2}\|u(R^2t)\|_2$ and a nonlinearity coefficient $\epsilon_R=R^{1-\beta}$. At any fixed positive restart time $t_0$,

$$
\epsilon_R\|U_{R,\beta}(t_0)\|_{\dot H^{1/2}}=\|u(R^2t_0)\|_{\dot H^{1/2}}\longrightarrow0.
$$

For $\beta>3/2$, convergence in $C_{\rm loc}((0,\infty);L^2)$ upgrades on interior intervals to convergence in all the claimed norms. Indeed (5) after an earlier restart gives uniform higher spatial bounds. Interpolation gives convergence in every spatial norm, and the equation with $\epsilon_R\to0$ gives convergence of all time derivatives and the heat equation for the limit. At $\beta=3/2$ the same proof gives zero. Smaller powers follow by scalar multiplication.

## 4. Inserting a prescribed heat trajectory

Work near any fixed $f_*\in\mathcal G$, optionally subject to $F(f)=F(f_*)$, where $F$ is a smooth map to $\mathbb R^d$ and $DF(f_*)$ is onto. Zero equations are allowed. Fix $T$ sufficiently large that $\Phi(f)=S_T f$ takes a neighborhood into a sufficiently small $H^4$ ball as in Section 2. Shrink the neighborhood when needed. All constants below may depend on it, $T$ and the target, and are independent of the large scales.

The equation for exponential decay after $T$ that we shall impose is

$$
M_a(f):=P_a\Phi(f)-C_a(Q_a\Phi(f))=0.
$$

On our neighborhood,

$$
\operatorname{Lip}(M_a-P_a)\longrightarrow0\quad(a\downarrow0).
\tag{6}
$$

In fact the low-frequency part of $(e^{T\Delta}-I)$ has norm at most $Ta$. The remaining finite-time nonlinear integral has low-frequency Lipschitz bound $O_T(a^{5/4})$ by the $L^2$ convolution bound, the factor $|\xi|$ and integration over $|\xi|<\sqrt a$. Use (3) for the correction. Also $M_a(f_*)\to0$.

Here is the precise correction rule. Choose a fixed finite-dimensional map $D\colon\mathbb R^d\to H^4_\sigma$ with $DF(f_*)D=I$ and Fourier supports away from zero, by density. For any preliminary $f$ near $f_*$ and small $a$, we can add $q+Dc$, $q=P_aq$, so that both equations hold, with

$$
\|q\|_{H^4}+|c|\le C\big(\|M_a(f)\|_{H^4}+|F(f)-F(f_*)|\big).
\tag{7}
$$

Indeed in $(q,c)$ the joint derivative is uniformly close to the identity by (6), $P_aD=0$ and $\|DF(f_*)P_a\|\to0$. The last convergence follows from finite rank and strong convergence of the orthogonal projections. Subtract the joint residual from $(q,c)$ and contract on the ball of twice the initial residual, shrinking the neighborhood so the ball stays in the domain of the estimates. In particular we may begin as close to $f_*$ as desired with a datum $f_0$ satisfying both equations for some fixed small $a_0>0$.

Fix a real solenoidal $h$ whose Fourier transform is smooth and supported in a compact annulus. We aim to approximate $H(t)=e^{t\Delta}h$ on $[l,L]\subset(0,\infty)$. Put

$$
h_R(y)=R^{-3/2}h(y/R),\qquad
a=\theta/R^2,\qquad \delta=R^{3/2-\beta},
$$

where $0<\theta<\min_{\operatorname{supp}\widehat h}|\xi|^2$ and $\beta$ lies in a fixed compact interval $[A,B]\subset(3/2,\infty)$. The zero target follows by density. Suppose $f$ already satisfies both equations at a rate larger than $a$. By (4), $M_a(f)=0$.

**One insertion.** Given any $\eta>0$, on a sufficiently small fixed neighborhood of $f_*$ and for all sufficiently large $R$ the new datum $f'$ can be chosen satisfying both equations at rate $a$, with

$$
\begin{aligned}
\|f'-f\|_{H^4}&\le C_h\delta,\\
\|S_{T+\cdot}f'-S_{T+\cdot}f\|_{X^4_a}&\le C_h\delta,\\
\|S_{T+\cdot}f'-S_{T+\cdot}f-\delta e^{\,\cdot\,\Delta}h_R\|_{X^0_a}
&\le \eta\delta .
\end{aligned}
\tag{8}
$$

The constants $C_h$ can be fixed before decreasing $\eta$.

To prove this, first add $\delta h_R$ at time zero. Uniformly on the neighborhood,

$$
\Phi(f+\delta h_R)-\Phi(f)=\delta h_R+o(\delta)
\quad\text{in }H^4.
\tag{9}
$$

Indeed $e^{t\Delta}h_R$ differs from $h_R$ by $O_T(R^{-2})$ in $H^4$ and has $W^{4,\infty}$ norm $O(R^{-3/2})$ through $T$. Subtract the two mild equations and remove this free heat increment. Products of the free increment with either solution cost $O_T(\delta R^{-3/2})$ in $H^4$ by the product rule. Products of the remainder with either solution are bounded by a constant times its $H^4$ norm. Iterating the resulting inequality with kernel $(t-s)^{-1/2}$ on finitely many short intervals proves (9).

Since $P_ah_R=0$, (3) and (9) give $M_a(f+\delta h_R)=o(\delta)$. The other residual, divided by $\delta$, can be made uniformly arbitrarily small by shrinking the neighborhood and taking $R$ large, since $h_R\rightharpoonup0$ in $H^4$ and $DF(f_*)$ has finite rank. Thus (7) restores both equations at cost arbitrarily small compared to $\delta$. In particular

$$
Q_a(\Phi(f')-\Phi(f))=\delta h_R+e,\qquad
\|e\|_{H^4}\le \eta'\delta
$$

for any specified small $\eta'>0$. The second estimate of (8) follows by Lipschitz dependence in Section 2. For the third, let $w',w$ be the two tails from time $T$ and write $v=w'-w-\delta e^{t\Delta}h_R$. In the difference of their fixed point equations the terms containing $v$ have $X^0_a$ norm at most $\frac12\|v\|_{X^0_a}$ by (2) and smallness. Those containing the free increment are bounded by

$$
C\delta\big(\|w'\|_{X^0_a}+\|w\|_{X^0_a}\big)
\|e^{t\Delta}h_R\|_{Y_a}\le C_h\delta R^{-1/2}.
$$

Here the spectral support makes the last weighted norm equal to $\|h_R\|_{\dot H^{1/2}}$. The remaining linear error costs at most $\eta'\delta$. Absorption proves (8).

## 5. Covering a continuum of powers

Fix a tolerance $\varepsilon>0$, an arbitrarily large lower bound for scales, and the target, interval and exponent range of Section 4. Consider the condition

$$
\forall\beta\in[A,B]\quad\exists R\in\Lambda\ \text{above the bound with}\quad
\sup_{l\le t\le L}\|U_{R,\beta}(t)-H(t)\|_2<\varepsilon .
\tag{10}
$$

This is open by compactness of $[A,B]$ and finite-time continuous dependence. We prove density, also in the specified regular level set.

For any fixed large separation factor $D_0>1$ we may select $R_j\in\Lambda$ with $R_{j+1}/R_j\ge D_0$, arbitrarily large $R_1$, and

$$
\sum_j\frac1{\log R_j}=\infty .
$$

Indeed partition the occupied indices into residue classes modulo a sufficiently large integer, retain one divergent class and choose one scale per retained index. Pick $\kappa>0$ small enough that multiplication by any number in $[1,e^\kappa]$ changes the target by less than $\varepsilon/3$ in the indicated norm. Starting with $\beta_1=A$, put

$$
\beta_{j+1}=\beta_j+\frac{\kappa}{\log R_j}.
$$

Stop as soon as the resulting intervals cover $[A,B]$, using only centers $\beta_j\le B$. Let $N$ be the finite number of insertions. Apply (8) successively with rates $a_j=\theta/R_j^2$ and sizes $\delta_j=R_j^{3/2-\beta_j}$. Start from $f_0$ with $a_1<a_0$ and take $R_1$ sufficiently large. Since $\delta_{j+1}/\delta_j\le D_0^{-(A-3/2)}$, all perturbations together remain arbitrarily small and inside the chosen neighborhood.

We check all scales for the **same** final solution from $f_N$. At scale $R_j$ its normalized $L^2$ norm is the original spatial $L^2$ norm divided by $\delta_j$. The contribution from the $j$th increment, after normalization at $\beta_j$, differs by at most $\eta$ from

$$
e^{(t-T/R_j^2)\Delta}h,
$$

which converges uniformly to $H(t)$ on $[l,L]$. By (8) the later increments cost at most $C_h\sum_{m\ge1}D_0^{-m(A-3/2)}$. For $i<j$, write $q=R_j/R_i$. Then

$$
\frac{\delta_i}{\delta_j}\le q^{B-3/2}e^{\kappa(j-i)}
$$

because $(\beta_j-\beta_i)\log R_i\le\kappa(j-i)$. The exponential tail estimate in (8), at elapsed time $R_j^2t-T\ge l R_j^2/2$, bounds the cost of this earlier increment by

$$
C_h q^{B-3/2}e^{\kappa(j-i)}e^{-\theta l q^2/2}.
$$

As $q\ge D_0^{j-i}$ the sum tends uniformly to zero as $D_0$ grows. The initial tail from $f_0$ costs at most $C R_j^{B-3/2}e^{-a_0 l R_j^2/2}$. Choose $\eta$ small, $D_0$ large and then $R_1$ large so the total error at each center is less than $\varepsilon/(2e^\kappa)$. Moving from $\beta_j$ to any exponent in its interval multiplies the velocity by a number between one and $e^\kappa$. This proves (10).

Intersect the open dense conditions for countably many increasing compact time and exponent intervals exhausting their ranges, integer lower bounds, tolerances tending to zero and a countable dense set of annular Fourier targets. Baire's theorem applies also on the regular level set, which is a Banach submanifold. The countable targets may be chosen dense in the annular data in $L^2$ by separability. Their heat trajectories are dense among all of $\mathcal H$ in local-in-time $L^2$ convergence. Indeed at $l>0$ approximate $v(l)$ by an annular smooth Fourier field, preserving reality and solenoidality by symmetrization and projection. Multiplying its Fourier transform by $e^{l|\xi|^2}$ gives an allowed $h$, and heat contraction controls the later error. A diagonal choice of scales proves assertion 2 by Section 3.

## 6. What is visible on one plane

Use coordinates $(y_1,y_2,z)$ with the plane $z=0$. We show every polynomial vector history $p(t,y)$ is the trace of a divergence-free caloric polynomial. Write $D_t=\partial_t-\Delta_y$. Choose a polynomial $q$ satisfying

$$
q_3=-\operatorname{div}_y p_{\parallel},\qquad
\operatorname{div}_y q_{\parallel}=-D_t p_3
$$

by integrating the second right-hand side in $y_1$. Then

$$
V(t,y,z)=
\sum_{j\ge0}\frac{z^{2j}}{(2j)!}D_t^j p+
\sum_{j\ge0}\frac{z^{2j+1}}{(2j+1)!}D_t^j q
$$

is polynomial since both sums terminate. It satisfies $D_tV=\partial_z^2V$. Its divergence and the normal derivative of the divergence vanish on the plane, so the same recurrence gives zero divergence everywhere.

The polynomial is the heat evolution of its polynomial initial field $v$. Indeed the finite heat series has that initial value and the equation determines all polynomial time coefficients. A polynomial vector potential is

$$
A_v(x)=\left(\int_0^1 s\,v(sx)\,ds\right)\times x .
$$

Its curl is $v$ by integrating $\partial_s(s^2v(sx))$. Cut off $A_v$ on increasing balls by a dilated compactly supported function equal to one near zero and take curl. The heat evolutions of the resulting compactly supported initial fields converge to $V$ locally with every derivative for positive times by Gaussian tails and uniform polynomial growth. They belong to $\mathcal H$.

Polynomials approximate smooth functions with derivatives on compact boxes by cutting off, convolving with a narrow Gaussian and taking Taylor polynomials of the entire convolution. Thus the restrictions of elements of $\mathcal H$ are dense on the plane in $C^\infty_{\rm loc}$. Assertion 2 implies assertion 3 by Sobolev embedding and a diagonal choice. The same datum works for every plane, because the bulk limit set contains all heat trajectories before the plane is chosen. Assertion 4 follows at once.

Finally, if assertion 4 holds, for every indicated exponent there are arbitrarily large occupied $n$ and $R\in[2^n,2^{n+1})$ such that

$$
\tfrac12<R^\beta u_1(4^{n+1},0)<\tfrac32 .
$$

Indeed use the rescaled time $t=4^{n+1}/R^2\in[1,4]$. Restrict exponents to a bounded positive interval $[A,B]$ of positive intersection measure. If the velocity at the displayed time is positive, all such exponents satisfy

$$
\left|\beta n\log2+\log u_1(4^{n+1},0)\right|
\le (B+1)\log2.
$$

Otherwise the band contributes none. Each occupied band therefore covers a set of exponents of measure $O_B(1/n)$. If the sum in assertion 1 converges, the measure of the limsup is zero, contradicting assertion 4. This completes the classification.

## 7. Exact local data and finite calibrations

**Local version.** One can keep the initial velocity exactly fixed on any prescribed bounded open region, provided it has at least one extension in $\mathcal G$. The residual conclusions under condition 1 hold relative to that affine restriction in $\mathcal G$. Additional finite smooth equations are allowed if their joint derivative is onto on variations vanishing in the region.

Here are the modifications to Section 4. Let $Z\subset H^4_\sigma$ consist of fields vanishing on the region. For smooth solenoidal $v$ use the preceding potential and put $Ev=\operatorname{curl}(\chi A_v)$ for a fixed smooth cutoff equal to one on a neighborhood of a ball containing the region. On a larger fixed ball $B_0$ containing the support of $\chi$ and centered at zero,

$$
\|Ev\|_{H^4}\le C\|v\|_{C^5(B_0)}.
$$

Consequently $\|Eq\|_{H^4}\le C a^{3/4}\|q\|_{H^4}$ for $q=P_aq$, by Fourier Cauchy–Schwarz on the low ball. Also $\|Eh_R\|_{H^4}=O(R^{-3/2})$. We need $E$ only on these smooth inputs.

In (7) replace the correction by $(I-E)q+Dc$, taking columns of $D$ in $Z$ with $DF(f_*)D=I$. Now $\|P_a D\|\to0$ by finite rank, which is sufficient. The low part of the derivative still differs from the identity by a quantity tending to zero, and the finite equation derivative on $(I-E)P_a$ is small too. For equations only defined on the affine space, extend their derivative to the ambient space by orthogonal projection onto $Z$. The same contraction proves (7). Replace the preliminary increment by $\delta(I-E)h_R$. The change is $o(\delta)$ in $H^4$, so (9), the weak convergence used for the finite constraints, and (8) are unchanged. Every increment now vanishes on the region. The closed affine restriction is a Baire space locally, giving the assertion.

**Exact observations before the universal limits.** As an application of the finite constraints, let $S_t$ denote the regular flow. Fix distinct triples of site $z_j$, positive time $\tau_j$ and time derivative order $d_j$, and any scalar polynomials $p_j$ of degree at most $r\ge1$ with zero constant term. There is an $H^4_\sigma$ field $g$ such that the amplitude germs

$$
x\longmapsto \left.\partial_t^{d_j}(S_t(xg))_1(z_j)\right|_{t=\tau_j}
$$

have precisely these Taylor polynomials through order $r$, while for some positive amplitude $\lambda$ the single global flow from $\lambda g$ has the universal limits of assertions 2 and 3 when condition 1 holds.

Indeed [the regular-flow interpolation result, Theorem 2B](../FluidObservations/Fluid.md) gives a smooth field $g_0$ attaining all jets with surjective differential in the field variable. Choose $\lambda$ so small that $\lambda g_0\in\mathcal G$. The equations that the jets from $x f/\lambda$ equal $p_j$ are smooth and regular near $f=\lambda g_0$. For clarity about the $H^4$ topology, through finite time the mild equation near zero depends analytically on initial data by contraction. At positive times it is smooth into every higher Sobolev space by the weighted estimate (5) with the same contraction for complex data, and the equation gives all the time derivatives there. The finite Taylor coefficients are thus continuous homogeneous polynomials on $H^4_\sigma$. Apply the residual theorem on that level set and put $g=f/\lambda$. This last application uses the cited finite interpolation theorem. The sampling law itself and its local version do not require it.

## 8. The exact dimension for arbitrary sparse sampling

There is a refinement when the sampling criterion fails. Suppose $\Lambda$ is unbounded and put

$$
d=\inf\left\{s>0:\sum_{n\in I_\Lambda} n^{-s}<\infty\right\}\in[0,1].
$$

For a given datum let $E$ be the set of $\beta>3/2$ for which the full heat limit set in assertion 2 is attained. Let $E_0$ be the set of $\beta>3/2$ for which one can approximate the constant scalar record in assertion 4. Always $E\subset E_0$ by Section 6.

**Dimension theorem.** For a residual set of data, in every nonempty open interval $J\subset(3/2,\infty)$,

$$
\dim_{\mathrm H}(E\cap J)=\dim_{\mathrm H}(E_0\cap J)=d .
$$

The set $E$ also contains a dense $G_\delta$ in the exponent variable. The conclusions hold with the local and finite restrictions above. For instance sampling at $R=2^{j^2}$ gives dimension $1/2$, while sampling at $R=2^{2^j}$ gives a dense set of dimension zero.

**Upper bound and category.** The final argument of Section 6 covers $E_0$ on any bounded exponent interval by the limsup of intervals of lengths $O(1/n)$, one per occupied band. For every $s>d$ the sum of the $s$th powers converges. This gives the upper bound for every datum. For each fixed rational $\beta>3/2$ a single insertion at an arbitrarily large scale proves density of the open approximation condition (10) at that exponent alone. Intersecting all the countably many requirements gives all rational exponents simultaneously. For each such datum the requirements themselves are open in the exponent and each contains every such rational, giving the dense $G_\delta$ conclusion and settling $d=0$.

**Coverage after enlarging intervals.** Fix $0<t<s<d$, a compact exponent interval $[A,B]\subset(3/2,\infty)$ of positive length, a target $H$, time window and tolerance as in (10). For a small fixed $\kappa>0$ put $r_R=\kappa/\log R$. Request finitely many allowed scales above an arbitrary lower bound with centers $\gamma_R\in[A,B]$ satisfying both of the following.

* The closed intervals of radii $r_R^s$ about the centers cover $[A,B]$.
* At every exponent within $r_R$ of a center the approximation inequality of (10) holds at its assigned scale.

These are open conditions on the datum for any fixed finite witness, by compactness in the second requirement. Their union is dense. To see this, choose $s<s'<d$ and retain a sequence of occupied indices by always keeping the first available $n$ and skipping the next $\lceil 5\log_2 n\rceil$ indices. The retained indices still have divergent sum of $n^{-s}$, since the sum of $m^{-s'}$ in each discarded block with its leading index is $O(n^{-s'}\log n)\le C n^{-s}$. Choosing a scale in each retained band gives $R_{j+1}/R_j\ge\log R_{j+1}$ for all sufficiently large indices. Indeed the ratio is at least $2^{n_{j+1}-n_j-1}$, which dominates $n_{j+1}+1$ uniformly once $n_{j+1}-n_j\ge 5\log_2 n_j$.

Choose centers starting at $A$ and increasing by $r_{R_j}^s$ until the enlarged intervals cover $[A,B]$. This terminates by divergence. The proof of Section 5 applies with these centers. The sizes still decrease geometrically as rapidly as desired. For the earlier terms one may now bound their sum at scale $R_j$ by

$$
C R_j^{B-3/2} e^{-\theta l(\log R_j)^2/2}
\sum_{i<j}\delta_i ,
$$

since $R_j/R_i\ge\log R_j$. This tends uniformly to zero after increasing the initial lower bound. Thus the errors at the centers are as small as desired. On the original intervals the change of normalization is between $e^{-\kappa}$ and $e^\kappa$, which preserves the requested tolerance for small enough $\kappa$. This proves density.

**Returning to the original radii.** Intersect these open dense requirements over integer lower bounds, rational $s<d$ with $s>0$, rational exponent windows and the countable approximation tests used in Section 5. Fix a datum in this intersection and a rational $s$ with $t<s<d$. We give a direct measure argument inside an arbitrary closed interval of positive length in $(A,B)$.

List the approximation tests in a sequence repeating each infinitely often, with scale lower bounds tending to infinity. Starting with our interval as root, construct finitely many children inside each parent $P$ at the next test. Take the available finite cover by enlarged intervals with arbitrarily small radii, using a sufficiently large scale lower bound. Keep the intervals meeting the middle half of $P$, so small that all are in its interior. Select disjoint enlarged intervals greedily in order of decreasing size. Their triples cover the middle half. The sum of their lengths is therefore at least $|P|/6$. Make the corresponding **original** intervals the children, of radii $r_i$ and enlarged radii $r_i^s$. Distribute the mass of $P$ proportionally to enlarged lengths, starting with unit mass. Each child gets at most

$$
12\,\mu(P)r_i^s/|P|.
$$

Since $s>t$, we can take the radii small enough that this is at most $(2r_i)^t$, with $r_i\le r_i^s/4$ and child lengths below half the parent length. The nested finite construction defines a probability measure on the limit set, for instance by the resulting probability law on infinite descending branches. Every limit point satisfies all the repeated tests at arbitrarily large scales, hence belongs to $E$.

For any interval $I$ meeting the limit set, descend while only one child meets $I$. If this continues forever the mass is zero. Otherwise take the first parent $P$ where at least two children meet $I$. For each such child its enlarged radius is at most $4|I|/3$, by separation of the enlarged intervals and the bound on the original radii. All the corresponding disjoint enlarged intervals lie in an enlargement of $I$ of length at most $5|I|$. Hence

$$
\mu(I)\le \mu(P)\min(1,30|I|/|P|)\le C |I|^t ,
$$

using the child mass bound and a fixed constant for the root. Any interval cover of the limit set therefore has sum of $t$th powers of lengths bounded below by $1/C$. This proves dimension at least $t$. Letting $t$ tend to $d$ and using a rational exponent window inside each $J$ gives the theorem.

## 9. A scalar consequence for total energy

Define $E_u(t)=\|u(t)\|_2^2$. Under condition 1 the same residual set in assertion 2 has the following property for every $\beta>3/2$. The subsequential limits of

$$
R^{2\beta-3}E_u(R^2t)
$$

in $C^\infty_{\rm loc}(0,\infty)$ are exactly **all completely monotone functions**, meaning the smooth functions $F$ with $(-1)^j F^{(j)}\ge0$ for every integer $j\ge0$. This conclusion holds jointly with the normalized dissipation, whose limit is $-F'/2$ when the dissipation is $\|\nabla u\|_2^2$ multiplied by $R^{2\beta-1}$.

To see the restriction, suppose the displayed energies converge. They equal $\|U_{R,\beta}(t)\|_2^2$. On any interior time window these fields are bounded in every spatial norm and with every time derivative by (5) after an earlier restart, since the energies are bounded there. The rescaled equation gives

$$
\partial_t^j U_{R,\beta}=\Delta^j U_{R,\beta}+O_{L^2,j}(R^{1-\beta})
$$

on the window, by induction with sufficiently many spatial derivatives. Thus the $j$th derivative of the energy times $(-1)^j$ differs by $o(1)$ from $2^j\||D|^j U_{R,\beta}\|_2^2$, where $|D|$ has Fourier symbol $|\xi|$. This argument needs no compactness in the spatial variable.

Conversely all finite nonnegative sums of $e^{-\lambda t}$, $\lambda\ge0$, are limits of energies of elements of $\mathcal H$. For each distinct positive $\lambda$ choose smooth solenoidal Fourier data supported in thin disjoint annuli about $|\xi|=\sqrt{\lambda/2}$ with squared norms equal to the coefficients. For $\lambda=0$ take a separate annulus approaching zero. Such data are obtained by projecting a fixed vector onto the planes perpendicular to frequency on a small patch where the projections are nonzero, reflecting for reality and normalizing. Plancherel gives the desired approximation with every derivative on compact time intervals.

For completeness these sums are dense in the completely monotone functions. For $k>0$ the function $g(y)=F(k(1-y))$ has all derivatives nonnegative on $[0,1)$. Its Taylor series at zero converges to $g$ there. Indeed for $0<y<z<1$ the integral remainder after degree $m$ at $y$ is at most $(y/z)^m$ times the remainder at $z$, hence at most $(y/z)^m g(z)$. The series consequently converges with all derivatives in the interior. Substituting $y=e^{-t/k}$ gives positive exponential sums approximating $F(k(1-e^{-t/k}))$, which tends to $F(t)$ smoothly on compact positive time intervals as $k\to\infty$. Assertion 2 and a diagonal choice now give the converse. The exact dissipation relation follows from the energy identity.
