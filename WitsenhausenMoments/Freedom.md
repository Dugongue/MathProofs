# How far do finitely many stationarity equations go?

Use the [benchmark notation](README.md). Fix $k,m\ge2$ and a tolerance $\delta>0$. For all sufficiently large $N$ there are centered nondecreasing finite-valued senders with fitted receivers satisfying all of the following.

1. The cost is strictly between $J_*$ and $J_*+\delta$.
2. Translation and dilation of the state have a joint strict local minimum at the original state, with receiver refitting.
3. On at least $N-m-1$ of the $N$ equal-probability Gaussian source bins, the first variation for shifting that bin's action vanishes. For $m=2$ the bins are all except the first and the last two.
4. With those same tests imposed, the attainable vectors
$$
(ES^2,\ldots,ES^k,M_1,\ldots,M_m)
$$
contain a nonempty open set in the full coordinate space.

In particular $(A,M_1,M_2)$ ranges over an open set, since $A=P-M_1$. Even prescribing one common near-optimal cost leaves a relatively open two-dimensional patch in its cost plane for some such cost. This follows from $L=1-P/25+M_1-2M_2$ on the scaling equation. The open sets may shrink with $N$. This result gives no multiplicity claim for global optima.

## 1. Finite base problem

Minimize the fitted cost among senders constant on the $N$ equal-probability bins. A minimum exists by coercivity and continuity, and every minimizer is ordered by rearrangement, since bin means are strictly increasing and a swap preserves the state law. Translation centers the levels. They are distinct. Indeed if two coincide, their first derivatives per unit mass differ by $-2a$ times the nonzero difference of bin means, because their fitted-risk derivatives agree.

The minima tend to $J_*$. Approximate a monotone optimum by its bin averages in second norm, using density of continuous functions of the uniform quantile and contraction of averaging. Fitted loss is continuous under second-norm convergence. On compact observation intervals this follows from the density formula in the [joint recovery proof](README.md) and boundedness of the kernels there. The integrated tail is bounded by $E[S^2{\bf1}_{|S+Z|>R}]$, uniformly small by uniform integrability.

All these minimizers have a common subgaussian tail. Comparison with zero gives $\|S\|_2\le10$, so the [posterior bound](Curvature.md) controls $R_h(0)=E h(Z)^2$ uniformly. In bin $i$ of mean $\mu_i$, compare the level $x_i$ to zero holding the fitted receiver fixed. Global minimality and possible refitting imply $a(x_i-\mu_i)^2\le a\mu_i^2+R_h(0)$, after dropping its nonnegative receiver risk. Hence $|x_i|\le2|\mu_i|+K$. Jensen applied to a small exponential of the squared bin mean gives the tail claim. The uniform consequence of [strict curvature](Curvature.md) gives positive dilation curvature at every such minimizer for sufficiently large $N$. Fix such an $N$ with minimum below $J_*+\delta$.

## 2. Inserting outer levels

Use raw levels $0<a_2<\cdots<a_{N-1}<b$ together with the bottom level zero, then subtract the raw mean. Denote the top level before centering by $b$. Take finitely many fixed ratios $1<r_1<\cdots<r_l$, chosen below. Split off masses $p_j$ from the last bin at new raw levels $s_j=br_j$, in increasing quantile order. The remaining top mass is $1/N-\sum_j p_j$. Write $W=E[XS]$, unchanged by centering. The fitted loss and posterior variance moments are also translation invariant.

Initially set $p_j=\epsilon/l$. Minimize over the weakly ordered base levels including $b$. These minima exist and converge in distance to the compact set of base minimizers as $\epsilon\downarrow0$. Indeed the bottom and old top retain masses bounded below, so the raw variance bounds a positive multiple of $b^2$. On bounded level sets all cost terms are continuous up to zero added mass, by coupling the quantiles and second-norm continuity. Every limiting minimizer therefore solves the base problem. For small $\epsilon$ all base inequalities are strict. Interior location derivatives vanish, and so does the dilation derivative because simultaneous scaling of all base coordinates scales every level. Dilation curvature stays positive by continuity on bounded supports. Translation adds exactly $a d^2$ when adding $d$ to a centered state at any scale. This proves joint strict local minimality. Every finite law has cost strictly above $J_*$ by the nonatomicity argument in [Scaling curvature](Curvature.md).

## 3. The derivative matrix

Write
$$
D=a(P-W)+M_1-M_2,\qquad G_i=\partial L/\partial a_i\quad(2\le i\le N-1).
$$

Thus $D$ is half the dilation derivative, and $G_i$ is the bin shift derivative. Subtracting the mean in the parametrization contributes nothing to the latter because the translation derivative vanishes. Hold the base levels fixed and vary the positive added masses. We show that the rows for the requested moments, $D$, and a selection of $N-m-1$ of the $G_i$ have full rank.

First work at any fixed base minimizer with no added mass, in raw coordinates. Let $h(y)$ and $v(y)$ be its posterior mean and variance. Define the functions of a prospective level $s>b$

$$
H_j(s)=E_Z\left[jv(s+Z)^{j-1}(s-h(s+Z))^2-(j-1)v(s+Z)^j\right].
$$

The limiting derivative of $M_j$ for transferring mass from $b$ to $s$ is $H_j(s)-H_j(b)$. Indeed an added unit of unnormalized mass contributes $\phi(y-s)$ to the density and $\phi(y-s)((s-h)^2-v)/p_Y(y)$ to the variance derivative. Apply the product rule. For centered power $d\ge2$ the corresponding row is the polynomial

$$
(s-\mu)^d-(b-\mu)^d-dE[S^{d-1}]\cdot(s-b)
$$

with $\mu$ the raw mean. Its leading coefficient is one.

The cross moment has a larger derivative. Writing $\Phi$ for the standard normal distribution function and $s_0=b$, direct integration of Gaussian quantiles gives

$$
W=W_{\rm base}+5\sum_{i=1}^l(s_i-s_{i-1})
 \phi\left(\Phi^{-1}(1-\sum_{j\ge i}p_j)\right).
$$

Hence the derivative in $p_j$ divided by $5\Phi^{-1}(1-\epsilon)$ tends to $s_j-b$. Quantiles at fixed positive multiples of $\epsilon$ have ratio tending to one, by the Gaussian tail inequalities. Consequently after dividing the $D$ row by $-5a\Phi^{-1}(1-\epsilon)$, its limit is $s-b$.

For interior $i$, the mixed derivative row from $G_i$ is
$$
-2a(s-b)/N+\partial_{a_i}(H_1(s)-H_1(b)).
$$
Indeed the variance of the raw levels gives the first term, and the inserted part of $W$ is independent of $a_i$. For the second term differentiate the mass formula. All stated fitted-moment derivative limits are continuous as the base levels approach any fixed separated configuration and the added masses tend to zero. For detail, the posterior base-atom probabilities $\pi_i$ lie in $[0,1]$ and
$$
\partial_{a_i}h(y)=\pi_i(y)[1+(a_i-h(y))(y-a_i)].
$$
All levels in this limit stay bounded. The mass derivative integrals have Gaussian weights centered at bounded levels and bounded integrands apart from at most polynomial factors from location differentiation. This gives domination even when the added probabilities vanish.

## 4. Linear independence on the outer ray

Let $d=b-a_{N-1}$ and $\Delta_i=b-a_i$. Keep $N-m-1$ interior indices with $\Delta_i\notin\{d,2d,\ldots,(m-1)d\}$. At most $m-1$ interior indices are excluded. After row operations the limiting rows are the powers of degrees one through $k$ vanishing at $b$, the differences of the $H_j$, and the differences of $\partial_{a_i}H_1$ at the retained indices.

For $y\to+\infty$ the posterior odds of level $a_i$ against $b$ are exactly $\exp((b^2-a_i^2)/2-\Delta_i y)$, since the base masses are equal. Thus $b-h(y)$ and $v(y)$ are asymptotic to positive constants times $e^{-dy}$. Substitution gives, with a possibly different positive constant in each line,

$$
\begin{aligned}
H_1(s)-(s-b)^2 &\sim c_1 s e^{-ds},\\
H_j(s)&\sim c_j s^2 e^{-(j-1)ds}\quad (2\le j\le m),\\
\partial_{a_i}H_1(s)&\sim c_i' s^2 e^{-\Delta_i s}.
\end{aligned}
$$

For the last line use $-2E[(s-h(s+Z))\partial_{a_i}h(s+Z)]$ and the preceding derivative formula. To justify the limits under the expectation, the odds bound $\pi_i(y)$ from above, and $v(y)\le E[(S_{\rm raw}-b)^2\mid y]$. Thus $e^{dy}(b-h)$ and $e^{dy}v$ are bounded on the whole line. After extraction of the displayed factors the integrands are bounded for large $s$ by a polynomial in $|Z|$ times $e^{K|Z|}$.

In any linear dependence the entire polynomial part, including constants, must vanish by decay of the rest. Among the remaining terms all exponential rates are distinct except the first two, which differ in polynomial degree. Removing the slowest term successively forces every coefficient to vanish, then the polynomial rows are independent by degree.

## 5. From the limiting rows to exact equations

Independent functions have evaluation vectors spanning the whole row dimension, since otherwise a nonzero linear functional annihilates them on the ray. Choose enough nodes for a nonsingular minor, recording them as ratios $s/b$. The same minor stays nonsingular on a neighborhood of the base minimizer with these ratios fixed. Cover the compact set of base minimizers by finitely many such neighborhoods and take the union of their ratios. Extra nodes do not change the limiting entries of previously chosen columns. The set of retained indices may depend on the neighborhood.

For these fixed ratios and sufficiently small positive $\epsilon$ a valid minor therefore exists at the enlarged minimum. Otherwise a sequence of failures would converge along a subsequence to a covered base minimizer, contradicting convergence of that scaled minor. At positive masses all maps are continuously differentiable. The inverse function theorem in the selected mass coordinates gives a neighborhood of output values. Hold $D$ and the selected $G_i$ at zero and vary the remaining outputs freely there. Positivity of masses, ordering, the strict curvature and the cost tolerance persist after shrinking the neighborhood. This proves the claims.

