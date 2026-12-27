# Moment recovery and scaling curvature at the Witsenhausen benchmark

Take independent $X\sim N(0,25)$ and $Z\sim N(0,1)$, set $a=1/25$, and write $S=f(X)$, $Y=S+Z$. Fit the receiver by $h(y)=E[S\mid Y=y]$. Put

$$
P=ES^2,\quad C=E[XS],\quad V=h'(Y)=\operatorname{Var}(S\mid Y),\quad M_j=E[V^j],\quad A=E[h(Y)^2].
$$

The fitted cost is $L(S)=a(P-2C+25)+M_1$ and $J_*$ is its infimum over square-integrable Borel senders.

* Below we give exact nested series for **one jointly attainable optimal triple** $(A,M_1,M_2)$ with an explicit tie rule.
* [Scaling curvature](Curvature.md) proves that $L(tS)$ has strictly positive second derivative at $t=1$ for every global optimum, with the receiver refitted.
* [Moment freedom](Freedom.md) shows why scaling alone does not close the equations. Arbitrarily near the optimum, an open set of triples survives exact receiver fitting, centering and strict local optimality under translation and dilation. Even imposing many additional sender tests leaves freedom.

The series involve integrals over a prescribed probability law. An elementary evaluation remains open. We use no numerical conjecture about the benchmark.

## A joint formula

Define the concave function $B(u,v)=\inf_S(uP-2vC+M_1)$ for positive arguments. At $p=(a,a)$ we have $J_*=1+B(p)$. With $t_k=2^{-k-8}$ and $0\le z\le1$ put

$$
q_k(z)=\frac{B(p+t_k(1,z))-B(p)}{t_k},\qquad
H(z)=q_0(z)+\sum_{k\ge0}(q_{k+1}(z)-q_k(z)).
$$

Set $T_n=2^n(H(2^{-n})-H(0))$. The optimizer of least power and then greatest cross moment has

$$
P_0=H(0),\qquad C_0=-\tfrac12\left[T_0+\sum_{n\ge0}(T_{n+1}-T_n)\right].
$$

Its three moments are

$$
\boxed{M_1=B(p)-aP_0+2aC_0,\qquad M_2=B(p)+aC_0,\qquad A=P_0-M_1.}
$$

The increments in both series are nonnegative and summable at their own level. We claim neither an interchange of sums nor a tail rate for the derivatives.

### Proof of selection

For parameters converging to a positive pair, near minimizers have bounded power by $|C|\le5\sqrt P$. Replace each state by its increasing quantile coupling with $X$. This preserves its law and maximizes $C$ by rearrangement. For bounded variables this follows by integrating joint upper tails, which the increasing coupling maximizes simultaneously. Truncation in second norm gives the general case. Any optimizer already maximizes this cross moment for its law.

The resulting monotone functions are locally bounded by the power bound and the two Gaussian tail probabilities at each finite argument. A diagonal subsequence on rational inputs converges at continuity points of a monotone limit, hence almost surely. The cross moment converges by truncating $X$ and using uniform integrability of the states. Power is lower semicontinuous. So is fitted loss, by Fatou applied to the nonnegative density

$$
p_2(y)-p_1(y)^2/p_0(y),\qquad p_i(y)=E[S^i\phi(y-S)]
$$

with $\phi$ the standard normal density. Each kernel is bounded continuous in the state at fixed $y$. Comparison with every fixed competitor proves attainment at the limiting parameter, convergence of values and hence separate convergence of power and loss. In particular the states of this subsequence converge in second norm, by almost sure convergence and convergence of second moments.

Comparing optimizers at $p$ and $p+t(1,z)$ bounds the difference quotient below by the perturbed optimizer's $P-2zC$ and above by every base optimizer's $P-2zC$. The compactness just proved gives

$$
H(z)=\min_{S\text{ optimal at }p}(P-2zC).
$$

The same argument for this compact minimum gives $H'_+(0)=-2\max\{C:P=P_0,\ S\text{ optimal}\}$. Concavity proves monotonicity of the two sequences of secants. This avoids combining extrema from incompatible optimizers. More generally all optimal triples coincide precisely when $B$ is differentiable at $p$. Indeed the comparison works in every direction, and if the optimal pairs coincide then perturbed pairs converge to that pair, bounding the linearization error by little-oh of the displacement.

Orthogonality gives $A=P-M_1$. Differentiating the posterior quotient gives $h'=\operatorname{Var}(S\mid Y=\cdot)$. Varying $S$ to $tS$ at one and conditioning on $Y$ gives

$$
0=a(P-C)+E[S(S-h(Y))(1-V)]=a(P-C)+M_1-M_2.
$$

The [regularity argument](Curvature.md) justifies differentiation. Substitution proves the boxed formulas and the cost identity

$$
J_*=1-A/25+24M_1/25-2M_2.
$$

### Evaluating each input without a policy infimum

Use the full law $\mathcal P$ of the [entropy integral](../WitsenhausenIntegral/README.md). In each $[m,m+1)$ make $128D$ equal cells for $D=|m|+20$. On a cell centered at $c$ take $g(y)=32D\sum_{j\ge0}2^{-j}U_j[256D(y-c)]^j$ with independent uniforms on $[-1,1]$ fresh in each cell. For standard normal measure $\gamma$ put

$$
R_g(s)=E_Z(s-g(s+Z))^2,\quad
F_r=-r^{-1}\log E_{g\sim\mathcal P}\exp\left(E_X\log\int
 e^{-r(us^2-2vXs+R_g(s))}\,d\gamma(s)\right).
$$

For all arguments used in the series,

$$
B(u,v)=F_1-\sum_{j\ge0}(F_{2^j}-F_{2^{j+1}}).
$$

Indeed the inner and outer negative log averages divided by their respective parameters decrease with those parameters by Jensen. They are bounded below by pointwise minimization followed by global minimization. The inner loss is continuous, coercive and bounded below by $-v^2X^2/u$. Its leftmost minimizer is measurable by comparison of infima on rational half-lines. The inner limit is the minimum since every open interval has positive Gaussian mass. The reference mean gives an integrable upper bound uniform in $g$ because $|g(y)|\le64(|y|+21)$. At any fixed inner parameter, increasing the outer parameter tends to the essential infimum of the inner average by positive mass of every sublevel above it. Now increase the inner parameter. Countable infima commute with essential infimum, and the diagonal is cofinal.

Finally $v\le u$ here, and comparison with zero gives $\sqrt P\le10$ for an optimizer. Its fitted decoder lies in the support in second norm under its observation law. The analytic estimate in Section 1 of the linked proof bounds its local Taylor coefficients in the stated coordinate by $20D4^{-j}$. Any finite list can be approximated with positive probability. Geometric tails on finitely many cells and a common linear envelope outside them give the claim. Evaluating at the optimal sender and using squared-error projection therefore bounds the essential infimum above by $B$. No optimizer is needed as input to the series.

[Symbolic and numerical checks](Checks.md) accompany the proofs.
