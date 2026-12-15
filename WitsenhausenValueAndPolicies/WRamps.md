# The exact leading price of a slope constraint on the first controller

Use the setting of [the series construction](AtlasControl.md) with $k,\sigma>0$. Put $X\sim N(0,\sigma^2)$ with density $p$, take independent standard Gaussian $V$, and write

$$
 Q_g(x,t)=k(t-x)^2+\mathbb E(t-g(t+V))^2,\quad
 m_g(x)=\min_t Q_g(x,t),\quad D_g(x,t)=Q_g(x,t)-m_g(x).
$$

For an optimal pair use the monotone intermediate state $f$ and continuous estimate $g$. At each jump $x$ let $a_x=f(x-)$ and $b_x=f(x+)$. Define
$$
 I(f,g)=\sum_{x\text{ a jump}} p(x)\int_{a_x}^{b_x}D_g(x,t)\,dt .
$$

**Theorem.** Let $J_B$ be the infimum of cost subject to the intermediate state being globally $B$-Lipschitz. Then
$$
 \lim_{B\to\infty} B(J_B-J_*)=\min_{(f,g)\text{ optimal}} I(f,g).
$$
The minimum is attained and finite. The same formula holds if the Lipschitz constraint is placed on the first control $f(x)-x$ instead. It holds also if the second estimate is simultaneously required to be $B$-Lipschitz. The constant is strictly positive exactly when every optimal intermediate state has a jump. In particular it is positive throughout the region of [the recurrent jump theorem](WStructure.md), including $\sigma=5$ and weight $0.04$. The second controller alone has an exponentially small constraint cost there.

## 1. Upper bound by explicit ramps

Fix an optimum, taking the right-continuous version of $f$. The linear envelopes, countable ties and local finiteness of jumps are proved in Sections 2 and 6 of the series construction. In particular $|f(x)|\le C(1+|x|)$. Conditional risk is analytic in $t$ by Gaussian convolution. Its first two derivatives are polynomially bounded in $1+|x|+|t|$, by differentiating the shifted density and integrating Gaussian moments with the linear decoder envelope.

Use
$$
 f_B(x)=\inf_{y\le x}\big(f(y)+B(x-y)\big).
$$
It is nondecreasing and $B$-Lipschitz for sufficiently large $B$. Indeed when increasing $x$, old candidates increase by the slope bound and all new candidates are at least the old value. Since $f_B\le f$, only $x-y\le C_0(1+|x|)/B$ is needed for a fixed sufficiently large $C_0$ and all large $B$. This follows from $B(x-y)\le f(x)-f(y)\le 2C(1+|x|)+C(x-y)$ for competitive candidates. Thus $f_B$ has a uniform linear envelope.

On any unit interval $[j,j+1]$, $j\in\mathbb Z$, the difference $f-f_B$ is bounded by $f(x)-f(x-h)$ for $h=C_0(2+|j|)/B$. The integral of this last difference is $O((2+|j|)^2/B)$, by translating the interval and using the envelope. Taylor expansion at the exact minimizer $f(x)$ bounds the defect by a polynomial in $2+|j|$ times $(f-f_B)^2$. The difference is itself at most linear in $2+|j|$. Hence the integral of $B p(x) D_g(x,f_B(x))$ over all unit intervals beyond a large compact set tends to zero uniformly in large $B$, by Gaussian summability.

Work now on a compact interval with endpoints away from jumps. Use a constant $H$ so that candidates come from $[x-H/B,x]$ throughout, increasing $H$ to exceed all jump sizes there. Away from the intervals $[x_i,x_i+H/B]$ at the finitely many jumps, the differences tend uniformly to zero by uniform continuity on the pieces with one-sided endpoints. The integral estimate and the quadratic defect therefore give zero limiting contribution there.

At a jump $x_i$ with limits $a,b$, for fixed $s\in(0,H)$,
$$
 f_B(x_i+s/B)\longrightarrow\min(a+s,b).
$$
Candidates from the left have infimum tending to $a+s$ by the left limit and candidates from the right give $b$ in the limit. Substitution and dominated convergence give exactly $p(x_i)\int_a^b D_g(x_i,t)\,dt$ for the limiting contribution of this interval, since $b$ is also a minimizing action at the jump. This proves the upper bound and finiteness of the sum for each optimum.

The same argument works with simultaneous decoder constraint. Freeze $g$ at its endpoint values outside $[-\sqrt B/2,\sqrt B/2]$. Since $g'(y)\le(|y|+2\sigma)^2$, this is $B$-Lipschitz for large $B$. On observations from $f_B$ the change in expected loss is exponentially small by the uniform linear envelopes and Gaussian tails.

## 2. Lower bound without assuming monotonicity of the competitors

Take a sequence $B_j\to\infty$ realizing the lower limit and policies of excess above $J_{B_j}$ at most $B_j^{-2}$. Replace the second estimates by the corresponding posterior means $g_j$. The first states $F_j(x)$ stay $B_j$-Lipschitz and the costs tend to $J_*$. Their second moments are bounded by the first loss. The posterior estimates have a uniform linear envelope and locally bounded derivatives by the Gaussian ratio and residual estimate. Extract a locally uniformly convergent subsequence with limit $g$. The risks and their minima converge locally uniformly by Gaussian tail domination and coercivity, using the uniform bound for comparison at zero. Dominated convergence gives
$$
 J_*\le\mathbb E m_{g_j}(X)\to \mathbb E m_g(X)=J_*,\qquad
 \mathbb E D_{g_j}(X,F_j(X))\to0 .
$$
Pass to a further subsequence so the pointwise defects tend to zero almost everywhere. At such an input coercivity bounds the actions, and every cluster point minimizes the limiting conditional risk. Thus $F_j$ tends almost everywhere to the monotone minimizing representative $f$, since the tie set is countable. The pair $(f,g)$ is optimal.


Choose finitely many jumps and disjoint small closed neighborhoods around them with endpoints of pointwise convergence. At one such jump $x$ take a closed interval $[a',b']$ strictly inside $(a_x,b_x)$. For large $j$ the continuous state $F_j$ crosses this interval inside the chosen neighborhood $N$. For any continuous nonnegative $w$ on that action interval,
$$
 B_j\int_{N\cap\{F_j\in[a',b']\}} w(F_j(y))\,dy\ge\int_{a'}^{b'}w(t)\,dt .
$$
Indeed integrate the derivative of a primitive along the crossing between a last visit to $a'$ and the next visit to $b'$, using $|F_j'|\le B_j$ almost everywhere. Take $w(t)=\min_{y\in N}p(y)D_{g_j}(y,t)$, which converges uniformly there to the corresponding minimum for $g$. The total excess is at least the expected conditional defect. Sum the bounds, take the lower limit, shrink the neighborhoods, and exhaust first each open jump interval and then all jumps. This proves that the lower limit is at least $I(f,g)$ for this particular optimum, hence proves attainment as well as equality. The same lower bound applies to the more constrained decoder problem by inclusion.

Finally $D_g(x,\cdot)$ is analytic, nonnegative and coercive, so it cannot vanish on a nonempty open interval. Every jump has strictly positive contribution. The minimum just proved to be attained therefore vanishes precisely when there is a continuous optimal state. Changing the constraint from state to control sandwiches the problem between the state budgets $B-1$ and $B+1$, which have the same normalized limit. In the simultaneous case use the upper construction with both budgets $B-1$ and the unrestricted-decoder lower bound with state budget $B+1$.
