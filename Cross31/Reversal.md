# Lyapunov stability at the origin of homogeneous quadratic vector fields

**Theorem.** There exist a fixed dimension and two fixed homogeneous quadratic integer vector fields $F_0,F_1$ such that
$$
 \{a\in\mathbb N:0\text{ is Lyapunov stable for }\dot Z=F_0(Z)+aF_1(Z)\}
$$
is $\Sigma^0_2$-complete. Every solution for every such input exists and is bounded on the entire real time axis. There is a common conserved positive semidefinite quadratic form of corank one. The remaining scalar coordinate has finite total variation along every complete solution.

This concerns the origin itself in even degree, the distinction in [Shevchenko, Liu and Liu, §11.3](https://arxiv.org/abs/2610.12434). We use the elementary arithmetic sphere construction in [Stability at the origin of homogeneous quartics, §§1–3](Quadratic.md). The quartic lift in that text is not needed.

## 1. Input to the lift

Use the following output of the cited §§1–3. On the unit sphere of $\mathbb R^N$ there is a family
$$
 \dot v=A_a(v)v,\qquad G(v)\ge0 ,
$$
with $A_a$ skew, affine in $a$ and homogeneous of some fixed degree $m\ge2$, and $G$ homogeneous of the same degree, all over the rationals. The integral of $G$ along each entire orbit is finite. The integrals are bounded uniformly over the orbits for fixed $a$ exactly when $W_a$ is finite, for a standard enumeration of the computably enumerable sets. Here $m$ is the degree of the skew entries, twice the index used for homogenization in that text. To recall the mechanism, frequencies test integer ratios and polynomial identities. An accepted integer $n$ yields an integral proportional to $n^2$ by saturation of a rotating pair. Detuned signals give uniform bounds by integration by parts. The underlying arithmetic input is the Davis–Putnam–Robinson–Matiyasevich theorem.

Replace $A_a$ temporarily by $A_a/(1+a)$, denoting this new matrix by $A$. This rescales integrals for a fixed parameter by a fixed factor. Let $\mathcal A$ be a skew-matrix-valued linear map on the full real tensor power $V_m=(\mathbb R^N)^{\otimes m}$ with $\mathcal A(v^{\otimes m})=A(v)$. Let $\ell$ be a linear form with $\ell(v^{\otimes m})=G(v)$. These are obtained by lifting monomials linearly, with $\mathcal A$ using the same factor $1/(1+a)$. Norms of these maps and the Lipschitz constant of $v\mapsto A(v)v$ on the sphere are bounded uniformly in $a$.

## 2. Quadratic equations

Write $V_j=(\mathbb R^N)^{\otimes j}$ with Euclidean tensor metrics. Use real variables $h,c,D$, a vector $x=Y_1\in V_1$, and pairs $Y_j,d_j\in V_j$ for $2\le j\le m$. All sums below run over these latter indices. Define $C(d_j,Y_{j-1})$ by
$$
 \langle z,C(d_j,Y_{j-1})\rangle=\langle z\otimes Y_{j-1},d_j\rangle ,
 \qquad T=\sum_j C(d_j,Y_{j-1}).
$$
Set $B=\mathcal A(Y_m)$ and denote by $B_j$ the sum of its infinitesimal actions on the $j$ slots. Fix a small positive rational $\varepsilon$. Put
$$
 g=|x|^2+\sum_j |Y_j|^2+c^2-\varepsilon hc,\qquad
 \sigma=D^2+\sum_j |d_j|^2 .
$$
Our system, including one last scalar $q$, is
$$
\begin{aligned}
 \dot h&=\sigma,\\
 \dot D&=g-hD,\qquad \dot c=D(\varepsilon h-c),\\
 \dot x&=Bx-Dx-T,\\
 \dot Y_j&=B_jY_j-DY_j+h d_j,\\
 \dot d_j&=B_jd_j+x\otimes Y_{j-1}-hY_j-hd_j,\\
 \dot q&=h\ell(Y_m).
\end{aligned} \tag{1}
$$
Every expression is homogeneous quadratic. Multiplying the entire system by $1+a$ and then by a common positive integer gives the required integer affine family with the same orbits.

The squared radius
$$
 h^2+D^2+c^2+|x|^2+\sum_j(|Y_j|^2+|d_j|^2)
$$
is conserved. Indeed the skew actions contribute zero. The $x\otimes Y_{j-1}$ terms cancel against $T$, the $h d_j$ in $\dot Y_j$ cancel against $-hY_j$, and the remaining terms cancel directly against $h\sigma+Dg-hD^2$. This proves completeness of the base, hence also of the shear $q$. The zero base is stationary. It suffices by homogeneity to study base radius one.

## 3. Uniformly few exceptional intervals

Since $h$ increases weakly, its total increase is at most two on this sphere. Where $h<0$ negate all variables and reverse time, a symmetry of homogeneous quadratic systems. Where $h=0$ the shear vanishes. We work on the portion with $h>0$.

Fix a small constant $\delta>0$ chosen below and take $\varepsilon<\delta/4$. Call an interval good when throughout it $h>1/2$ and
$$
 \frac1h\max(|x|,|Y_j|,|d_j|,|D|,|c|)<\delta
$$
for every $j$. Any unit time interval with $h\ge0$ which is not good costs a uniform positive increase of $h$, for fixed input. Otherwise compactness and continuous dependence give a limiting such interval with $\sigma=0$ throughout. Then $D=d_j=0$, $g=0$, whence
$$
 |x|^2+\sum_j |Y_j|^2+(c-\varepsilon h/2)^2=\varepsilon^2 h^2/4.
$$
This forces $h>1/2$ on the unit sphere and all the strict smallness bounds for sufficiently small $\delta$. This contradicts failure of an open condition. Thus a subdivision into unit time intervals has uniformly few bad ones. Endpoint fragments of length at most one are harmless because the shear rate is bounded. Good intervals can be concatenated into uniformly few good stretches.

## 4. Tracking the aligned moments

On a good stretch divide all base variables by $h$, use time $ds=h\,dt$, and reuse $x,Y_j,d_j,D,c,T,B,\sigma$ for the normalized expressions. We get
$$
\begin{aligned}
 x'&=Bx-(D+\sigma)x-T,\\
 Y_j'&=B_jY_j-(D+\sigma)Y_j+d_j,\\
 d_j'&=B_jd_j+x\otimes Y_{j-1}-Y_j-(1+\sigma)d_j,\\
 q'&=h\ell(Y_m),
\end{aligned} \tag{2}
$$
where $h$ in the last equation retains its original value. The functions $D,\sigma$ are uniformly small. We track the moments by scalar multiples of the powers of the actual vector $x$, allowing its radius to change throughout the stretch.

Start at any finite left endpoint $s=0$ in the stretch. Put $\alpha_1=1$, and solve for scalars $\alpha_j,\beta_j$ from initial values $1,0$ respectively:
$$
\begin{aligned}
 b&=D+\sigma+\sum_j\beta_j\alpha_{j-1}|x|^{2j-2},\\
 \alpha_j'&=\beta_j+(jb-D-\sigma)\alpha_j,\\
 \beta_j'&=\alpha_{j-1}-\alpha_j+(jb-1-\sigma)\beta_j .
\end{aligned} \tag{3}
$$
On the whole stretch $|\alpha_j-1|+|\beta_j|\le C\delta$, $|b|\le C\delta$, where constants in this section are uniform in the input. Indeed at $D=\sigma=|x|=0$ the system in deviations from $(1,0)$ is constant linear block lower triangular with diagonal blocks
$$
 \begin{pmatrix}0&1\\-1&-1\end{pmatrix}.
$$
Its semigroup is bounded by $C e^{-\gamma s}$ for some $\gamma>0$, since the eigenvalues have real part $-1/2$. On the unit ball in deviations the extra terms are $O(\delta)$. Variation of constants up to first exit proves the stated bound, preventing exit if $\delta$ is sufficiently small. In particular $\alpha_m$ stays positive.

Write
$$
 U_j=Y_j-\alpha_j x^{\otimes j},\qquad
 W_j=d_j-\beta_j x^{\otimes j}.
$$
Set $U_1=0$ and let $E_s$ be the Euclidean norm of the list of $U_j,W_j$. The contraction of aligned powers gives
$$
 H=T-\sum_j\beta_j\alpha_{j-1}|x|^{2j-2}x,\qquad
 |H|\le C\delta E_s,
$$
by bilinearity, since both actual and aligned entries are small. Hence $x'=Bx-bx-H$. If $L_j(x,H)$ denotes the sum of the $j$ tensors formed by replacing one slot of $x^{\otimes j}$ by $H$, direct differentiation gives
$$
\begin{aligned}
 U_j'&=B_j U_j-(D+\sigma)U_j+W_j+\alpha_j L_j(x,H),\\
 W_j'&=B_j W_j+x\otimes U_{j-1}-U_j-(1+\sigma)W_j+\beta_j L_j(x,H).
\end{aligned}
$$
Apart from independent copies of the same stable two-by-two block, the right sides are bounded by $C\delta E_s$ since $\|B_j\|\le C\delta$. Variation of constants and Gronwall therefore give
$$
 E_s\le C E_0 e^{-\lambda s},\qquad |H|\le C\delta^2 e^{-\lambda s} \tag{4}
$$
with a fixed $\lambda>0$ for all sufficiently small $\delta$.

## 5. Angular time and the shear

Put $\rho=|x|$. If $\rho>0$, (2)–(4) give
$$
 |\rho'|\le C\delta\rho+C\delta^2 e^{-\lambda s}.
$$
The barrier $\rho=\delta e^{-\lambda s/2}$ can therefore only be crossed upwards, since there the lower bound for $\rho'$ strictly exceeds the derivative of the barrier for small $\delta$. While below it,
$|\ell(Y_m)|\le C(\rho^m+E_s)$
is integrable with a uniform bound. On the remaining subinterval, starting at $s_0$, put $u=x/\rho$ and $w(s)=\alpha_m(s)\rho(s)^m$. Then
$$
 u'=w(s)A(u)u+e(s),\qquad
 |e(s)|\le C\delta e^{-\lambda s/2},\qquad 0<w\le 2\delta^m .
$$
Indeed the unaligned part of $B$ costs $O(E_s)$ and projecting the $H$ term costs $|H|/\rho$. The scalar radial term disappears.

Let $\phi_t$ be the complete sphere flow of $A(u)u$, with derivative bound $e^{J|t|}$ for uniform $J$. Write $\theta(s)=\int_{s_0}^s w(v)\,dv$. For fixed $s$, the derivative in $t\ge s$ of
$$
 \phi_{\theta(s)-\theta(t)}(u(t))
$$
has norm bounded by $C\delta e^{2J\delta^m(t-s)-\lambda t/2}$. Choose $\delta$ so small that $2J\delta^m<\lambda/4$, along with all preceding smallness conditions. Taking the limit at the right endpoint gives a curve $u_*(s)=\phi_{\theta(s)}(u_*(s_0))$ within $C\delta e^{-\lambda s/2}$ of $u(s)$. This works at either a finite or infinite right endpoint.

Since $|h|\le1$, the total variation of $q$ over this remaining subinterval is bounded by
$$
 C+\int w(s)G(u_*(s))\,ds
 \ \le\ C+\int_{-\infty}^{\infty} G(\phi_t(u_*(s_0)))\,dt .
$$
This uses linearity of $\ell$, (4), the angular error estimate, Lipschitz continuity and nonnegativity of $G$. The bound is finite on each stretch and uniform when $W_a$ is finite.

For clarity on infinite stretches, when the left endpoint is $-\infty$ in physical time it is also $-\infty$ in normalized time since $h>1/2$. Start the scalar equations (3) at earlier and earlier finite times. Their values and derivatives are uniformly bounded. By compactness on finite intervals and diagonal extraction we obtain a solution of (3) throughout the stretch with the same smallness bounds. Estimate (4) from the earlier starts implies $U_j=W_j=0$ identically for this limit. Thus $H=0$, and either $x$ is identically zero, so the shear vanishes, or $\rho>0$ everywhere by its scalar differential equation. In the latter case $u$ follows one exact sphere orbit with time speed $w$. Its shear integral is bounded by the entire two-sided integral on that orbit. This covers the case in which only individual bounds are available.

## 6. Conclusion

The estimates on the uniformly few stretches and the bounded exceptional time establish individual finite variation and, if $W_a$ is finite, uniform finite variation at unit base radius. By homogeneous scaling the variation bound in this latter case is a constant times the initial base radius. Together with the conserved radius this gives Lyapunov stability at the origin.

Conversely on the exact subsystem take $h=1$, $D=d_j=0$, $c=\varepsilon/2$, $x=\rho v$, $Y_j=x^{\otimes j}$, where $\rho>0$ satisfies $\sum_{j=1}^m\rho^{2j}=\varepsilon^2/4$. Then $g=0$ and the constraints persist by (1). The unit vector $v$ follows the sphere flow with speed $\rho^m$ and the shear derivative is $\rho^m G(v)$. Thus every finite forward integral from Section 1 occurs as shear gain from uniformly bounded starts with $q=0$. Infinite $W_a$ gives unbounded amplification and instability by homogeneity.

Finally the general upper bound for homogeneous quadratics is $\Sigma^0_2$. Stability is equivalent to some common integer bound for all forward trajectories from the unit ball, by scaling. Failure for a proposed bound is enumerable by strict escape on finite time segments using rational starts and times. Rational polynomial fields with a Lipschitz cutoff outside a larger ball have effective finite-time approximation by Euler's estimate, and finite-time blowup would first cross any proposed bound. This proves the stated completeness.

## 7. The degree threshold

In one common dimension the same conclusion holds separately for every fixed homogeneous degree $d\ge2$. Append a frozen coordinate $r$ and multiply (1), after clearing denominators, by $r^{d-2}$. Include $r^2$ in the conserved form. Every orbit is a constant time rescaling, possibly reversed or stopped, so completeness and individual bounded variation persist. In the finite case the uniform two-sided variation estimate still bounds amplification. In the infinite case the slice $r=1$ still gives unbounded gains from a bounded set. Homogeneity rescales these trajectories to arbitrarily small starts, and the same upper bound applies. At degree one the problem is decidable by the linear criterion of nonpositive spectral real parts and semisimplicity on the imaginary axis, testable by algebraic number arithmetic.

