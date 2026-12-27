# Uniform length and Lyapunov stability for quadratic flows with rectifiable entire orbits

Write $L(z)=\int_{\mathbb R}|\dot z(t)|\,dt$ for the length through $z=z(0)$. In each statement the input is one natural number $a$ in a fixed pencil $F_0+aF_1$ of integer homogeneous quadratic vector fields.

**Theorem.**

1. There is such a pencil for which every orbit is complete and has finite length, yet Lyapunov stability of the origin is $\Sigma^0_2$-complete. There is a common conserved positive semidefinite quadratic form of corank one. Stability is equivalent here to a single bound $L(z)\le C|z|$ for all $z$.
2. There is such a pencil preserving **Euclidean norm**, again with every entire orbit rectifiable, for which existence of a bound $L(z)\le C|z|$ is $\Sigma^0_2$-complete. The origin here is always stable.

In both cases the equilibrium set is independent of the input, and every nonconstant orbit joins two distinct equilibria. Forward length gives the same uniform boundedness question. The finite constants required on affirmative inputs have no computable majorant in the input.

The degree-two stability question appears in [Shevchenko, Liu and Liu, §11.3](https://arxiv.org/abs/2610.12434). For convergence in odd degree see [Lu, Theorem 1.1](https://hexagonmath.org/2612.08900v1). We use [Quadratic, §§1–3](Quadratic.md) and the lift of [Reversal](Reversal.md). The earlier arithmetic sphere has persistent rotations. We give a finite clock and control the variation introduced by the lift.

## 1. A finite clock with arbitrarily long running times

Use the sphere system $v'=A_a(v)v$ and nonnegative observable $G$ from Quadratic. Both $A_a$ and $G$ are homogeneous of one even degree $m\ge2$. Integrals of $G$ along entire orbits are individually finite and uniformly bounded precisely for finite $W_a$. Arbitrarily large finite forward integrals occur for infinite $W_a$, where $W_a$ is the enumerated set there.

On a larger unit sphere write $y=Rv$, $R=|y|$. Include frozen scalars $b,t$ and a pair $p,z$. Use
$$
 \dot y=btz^2 A_a(y)y,\qquad
 \dot p=bR^m(R^2+t^2)z^2,\qquad
 \dot z=-bR^m(R^2+t^2)pz.
$$
For the first pencil use the signed observable $S=btz^2G(y)$. For the second add another pair $u,w$ rotating by $(\dot u,\dot w)=S(-w,u)$ and take zero observable. All pairs preserve radius. All skew entries and observables have common even degree $m+4$. Equilibria occur exactly where $bRz=0$, and there the observable vanishes.

If $bRz\ne0$, the clock travels a semicircle of length at most $\pi$, with $p$ strictly monotone. With $s$ physical time put
$$
 d\theta=btR^m z^2\,ds=\frac{t}{R^2+t^2}\,dp .
$$
Then $v$ follows the original flow in time $\theta$ and $S\,ds=G(v)\,d\theta$. Total absolute angular time is at most $2|t|/(R^2+t^2)\le1/R$. Thus the length of $y$ is at most the maximum speed of the original sphere flow. Also $\int |S|\,ds$ is finite on each orbit and uniformly bounded when $W_a$ is finite. Stationary clocks present no issue.

Conversely choose $t=R>0$ arbitrarily small, $b$ fixed positive and $p=0$ initially. In the second construction fix the output pair at a positive radius. Choose these fixed coordinates small enough that the remaining norm gives $z$ bounded away from zero. Forward angular time then tends to infinity as $R\downarrow 0$. Every desired finite forward segment can be run. Thus for infinite $W_a$ we obtain unbounded positive observable integrals in the first construction and unbounded lengths in the second.

## 2. Radial variation of the quadratic lift

Apply (1) of Reversal to the new sphere with degree index $m+4$. Divide the skew field by $1+a$ before lifting, then clear denominators as there. Time rescaling leaves length unchanged and rescales integrals by a constant for fixed input. Omit $q$ in case 2. In case 1 the bound on variation of $q$ in Reversal §5 uses $|S|$ in place of $G$, since absolute value is Lipschitz.

Work at unit base radius in the notation of Reversal. It suffices to bound lengths on good stretches in $h>0$, by reversal and the uniform bound on total exceptional time for fixed input. In physical coordinates $h>1/2$ and the other base variables are small. Set
$$
 U=1-h^2-\varepsilon hc,\qquad y_0=\varepsilon h-c .
$$
By the radius identity $g=U-\sigma$, and
$$
 \dot D=U-hD-\sigma,\quad
 \dot U=-\varepsilon h y_0 D-(2h+\varepsilon c)\sigma,\quad
 \dot y_0=\varepsilon\sigma-Dy_0,\qquad \dot h=\sigma .
$$
On every finite subinterval $\int\sigma\le2$. For $\kappa=1/4$ the region $D\le0,\ U\le\kappa D$ is forward invariant within the stretch. Indeed
$$
 (\dot U-\kappa\dot D)=-\kappa(U-\kappa D)+(\kappa(h-\kappa)-\varepsilon h y_0)D-(2h+\varepsilon c-\kappa)\sigma .
$$
The linear system in $(D,U-\kappa D)$ has nonnegative off-diagonal coefficients and nonpositive forcing. Before entry, whenever $D<0$ we have $\dot D\ge |D|/4-\sigma$. Integrating the derivative of the negative part bounds its integral uniformly before entry. After entry the positive part vanishes. Split the interval at entry.

On either piece $\int |D y_0|$ is uniformly bounded. Indeed $(|y_0|)'=-D|y_0|+O(\sigma)$ almost everywhere, and one sign of $D$ already has bounded integral. Thus $c,U$ have bounded variation. So does $D$, since $D-U/h$ solves a scalar equation with decay rate $h$ and forcing $-\sigma-(U/h)'$ of bounded integral in absolute value. Hence $\int |D-U/h|$ is bounded, giving the claim by the equation for $\dot D$.

## 3. Variation of the moments

Use normalized coordinates and time $s$ of Reversal (2). The one-sided integral estimate persists because normalized $D$ is physical $D/h$ and $ds=h\,dt$. The normalized $\sigma$ has bounded integral since $h>1/2$. All estimates below apply on arbitrary finite pieces, starting (3) at the left endpoint. Implicit constants are uniform in sufficiently small stretch parameter $\delta$ unless stated otherwise.

Let $\xi$ collect $\alpha_j-1,\beta_j$ of (3), and let $\rho=|x|$. By (3) and (4),
$$
 \xi'=M\xi+O(|D|+\sigma+\delta|\xi|),\qquad
 \rho'=-D\rho+O(\sigma\rho+\delta^2|\xi|\rho+|H|),
$$
almost everywhere, with $M$ the constant stable triangular matrix in Reversal §4, $|\xi|\le C\delta$ and $|H|\le C\delta^2 e^{-\lambda s}$. Indeed the extra sum in $b$ is $O(\delta^2|\xi|)$. Apply variation of constants to $\rho\xi$. Its equation has linear part $M$ and error bounded by
$$
 C(\rho|D|+\sigma+|H|+\delta\rho|\xi|).
$$
Integrating the exponentially decaying convolution and absorbing the last term gives
$$
 \int \rho|\xi|\le C(1+\int \rho|D|).
$$
Integration of the radial equation now bounds $|\int D\rho|$ by $C+C\delta^2\int\rho|D|$. Since $\rho$ is bounded and one sign of $D$ has bounded integral, another absorption gives uniform bounds for $\int\rho |D|$, $\int\rho|\xi|$, and $\int|\rho'|$.

In particular (3) gives $\int\rho|\xi'|$ bounded. The defects $U_j,W_j$ have integrable derivatives with uniform bounds by their equations and exponential decay in Reversal §4. Thus finite variation of $x$ suffices for all moments, by differentiating the aligned powers. Multiplication back by the monotone bounded $h$ preserves the estimates.

## 4. Angular length and completion

Below the radial barrier in Reversal §5, the angular contribution to $|x'|$ is at most $C\rho+|H|$, integrable uniformly by the barrier. Above it, use the comparison with the sphere curve $u_*$ there. With $f$ the new sphere field at the rescaled speed, $u'=wf(u)+e$ and $u_*'=wf(u_*)$, so
$$
 |u'|\le |u_*'|+Cw|u-u_*|+|e|.
$$
The last two terms are uniformly integrable. The first costs at most the entire length of one sphere trajectory. This yields uniform estimates for finite $W_a$ in both cases. For individual estimates use a fixed start on a right-infinite stretch, hence one comparison orbit independent of truncation. For a left-infinite stretch take the limiting scalar coefficients of Reversal §5. The defects vanish there and either $x=0$ or the direction follows one exact sphere orbit. The radial estimates still hold on every truncation because their constants only use small initial deviations. This proves individual rectifiability on the whole axis.

Finite length gives equilibrium limits by completeness and continuity of the flow. At any equilibrium on the unit base, $\sigma=0$, $g=0$, $x\otimes Y_{j-1}=hY_j$, and $h\ne0$ by the radius identity. Thus at $x\ne0$ the remaining condition is precisely sphere stationarity in the normalized direction, independent of $a$, with zero observable. At $x=0$ all moments vanish. The zero base is stationary as well. An orbit with equal endpoints would have constant $h$ and hence the same algebraic constraints. Here $c$ and $|x|$ are constant, and any nonstationary direction would have strictly monotone clock coordinate. Thus the orbit is constant.

On the exact subsystem of Reversal §6 the first construction gives unbounded gains from bounded starts when $W_a$ is infinite. This proves instability by homogeneity. In the second the $x$ projection alone gives a fixed positive multiple of the sphere lengths, hence no uniform bound. Conversely a uniform length bound gives stability by the triangle inequality. Forward bounds suffice by antipodal reversal and length scales linearly with initial radius.

For any proposed integer bound a violation is enumerable. A finite partition on a finite time segment already witnesses a strict excess by polygonal length, and rational initial data and rational partition times suffice by continuous dependence. Finite-time approximation follows as in Reversal §6. Thus uniform boundedness is $\Sigma^0_2$, and a computable majorant valid on all affirmative inputs would make it co-enumerable by testing just that bound. This contradicts completeness, proving all claims.

