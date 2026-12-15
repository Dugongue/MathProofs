# The first nonlinear gain and the two transitions out of the central region in Witsenhausen control

## 1. Result

Let $X=\sigma U$ with $U,V$ independent standard normal variables. Use the weight $k$ itself in
$$
 J(f,g)=\mathbb E[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2].
$$
Write $J_*$ for the minimum and $J_{\rm lin}$ for the best affine cost. Here $f$ is the intermediate state and $g$ the estimate. Fix $\sigma>1/2$ and let $k\downarrow0$. Below, $\phi$ is the standard normal density, $\bar\Phi$ its upper tail and all logarithms are natural. Define
$$
 L=\sqrt{2\log(1/k)},\quad b=\frac{4\sigma}{4\sigma^2-1},\quad a=2\sigma b,\quad c=a-1,\quad
 \lambda=\frac{a+1}{2\sigma}.
$$
In particular $c^2=1+b^2$, $2\sigma c-b=2\sigma$, $b\lambda=ac-2$. Set
$$
 U_0=bL+\lambda\log L/L,\qquad T_0=2\sigma U_0,\qquad
 Y_0=cL+a\log L/L,\qquad P=\phi(U_0)/L .
$$
The following elementary maximization specifies the constant. Put
$$
 C=2\sigma/b,\qquad \theta=c/a,\qquad
 K=\frac{a\pi}{\sin(\pi/a)}\phi(0)^\theta,
$$
$$
 \Psi(m,z)=am[C(1-\log(bm))-z]-K m^\theta e^{-\theta z},\qquad m>0,\ z\in\mathbb R.
$$
Let $(m_*,z_*)$ be its unique maximizer and $s_*=-\log(bm_*)/b$. Explicitly,
$$
 z_*=\theta^{-1}\log(K\theta/a)-c^{-1}\log m_*=2\sigma s_*-1.
$$

**Theorem.** The first improvement over the best affine law satisfies
$$
 J_{\rm lin}-J_* \sim 2a m_*(C-1/c)\,kP.
$$
In particular it has order $k^{1+b^2}L^{-1-b\lambda}$. Every optimal first state in the monotone representative has jumps on both sides. For each sign $\nu=\pm1$ and fixed real $s\ne s_*$,
$$
 \nu f(\nu\sigma(U_0+s/L))=
 \begin{cases}
 o(1),&s<s_*,\\
 T_0+(z_*+o(1))/L,&s>s_*.
 \end{cases}
$$
The transition between the central and outer states occurs by a jump of size $(a+o(1))L$ at standardized distance $U_0+(s_*+o(1))/L$ from zero. For every fixed real $d$ the posterior decoder satisfies
$$
 \frac{\nu g(\nu(Y_0+d/L))}{L}\longrightarrow
 a\,\frac{m_*\phi(0)e^{ad-z_*}}{1+m_*\phi(0)e^{ad-z_*}} .
$$

The two transitions here need not be the only jumps. These statements concern the weak first-control penalty at fixed source variance. They do not describe all farther steps at fixed $k$. See [Zhu](https://arxiv.org/abs/2609.18992) for the transport and quantization approach and a leading small-penalty law, and [Lu and Li](https://arxiv.org/abs/2610.25853v2) for the linear optimality boundary. In the convention charging a squared parameter, substitute that square for $k$. The argument below compares directly with the full affine benchmark, retaining its higher corrections even when the gain is extremely small.


## 2. The achievable gain

For slope $q$ of the affine first state the optimal intercept is zero by translation and the best decoder is $ry$ with $r=q^2\sigma^2/(1+q^2\sigma^2)$. Minimize $k\sigma^2(1-q)^2+r$. Any minimizing $q$ tends to zero by comparison with zero and satisfies
$$
 k(q-1)+(1-r)^2 q=0,
$$
so $q=O(k)$ and $r=O(k^2)$.

Fix $m,z$ and set $s_0=-\log(bm)/b$. Keep $qX$ on $|U|<U_0+s_0/L$, replacing the two tails by states $\pm t$ with $t=T_0+z/L$. Each tail has mass $p\sim mP$, by substitution $u=U_0+s/L$. The normalized density $\phi(U_0+s/L)/(LP)$ tends to $e^{-bs}$, with exponential domination for $s\ge s_0$. The improvement in first cost divided by $kP$ tends, per side, to
$$
 \int_{s_0}^\infty a(2\sigma s-z)e^{-bs}\,ds
 =am[C(1-\log(bm))-z].
$$
Indeed $2Xt-t^2=(t/L)(2\sigma s-z)$ on the positive side and the original $q$ corrections contribute $O(kL^2)$ in this normalization.

Use the conditional mean given the observation for this modified law. For a mixture of components with observation densities including weights $p_i(y)$ and conditional means $h_i(y)$, the estimation loss is the sum of within-component optimal losses plus
$$
 \int\sum_{i<j}\frac{p_i(y)p_j(y)}{\sum_l p_l(y)}(h_i(y)-h_j(y))^2\,dy.
$$
This is conditional variance decomposition. The central within-component contribution is at most the original full estimation loss by using $ry$. Each tail has zero internal loss. Interaction between tails is at most $8t^2p\bar\Phi(t)=o(kP)$ by bounding with the smaller density. The central mean is $O(kL)$ and the central density is bounded above by the unrestricted centered Gaussian density $\phi_v$ of variance $v=1+q^2\sigma^2$.

For positive arguments write $H(A,B)=AB/(A+B)$. The positive tail interaction is bounded above by
$$
 (a+o(1))^2L^2\int H(\phi_v(y),p\phi(y-t))\,dy.
$$
At $y=Y_0+d/L$,
$$
 \frac{L\phi_v(y)}{kP}\to e^{-cd},\qquad
 \frac{L p\phi(y-t)}{kP}\to m\phi(0)e^{d-z}.
 \tag{1}
$$
These follow by expanding the squares and using $Y_0-T_0=-L-\log L/L$. For $d\ge0$ the first scaled density is bounded by a constant times $e^{-cd/2}$ and for $d\le0$ the second by a constant times $e^{d/2}$, from the slopes at zero and log concavity. Hence the normalized upper bound tends to
$$
 a^2\int_{\mathbb R} H(e^{-cd},m\phi(0)e^{d-z})\,dd
 =K m^\theta e^{-\theta z}.
$$
Substitute $w=m\phi(0)e^{ad-z}$ and use the beta integral. Reflection treats the other tail. Thus the lower limit of the normalized gain is at least $2\sup\Psi$.

For fixed $m$, maximizing in $z$ gives $z=\theta^{-1}\log(K\theta/a)-c^{-1}\log m$. The resulting function has derivative $a[-C\log(bm)-z-1]$ and second derivative $-a(C-1/c)/m<0$. This proves the assertions about the maximizer and its positive value $am_*(C-1/c)$.


## 3. Separating central estimation loss from tail gains

All subsequent arguments can be made along any sequence $k\downarrow0$ and any sequence of optimal pairs. Use the monotone pointwise best response and continuous posterior representatives from *A series for the Witsenhausen value and a convergent selection of optimal controllers*. Write $F=f(X)$. Translating the state and estimate by the same constant, shifting the decoder input accordingly, proves $\mathbb EF=0$. Also $\mathbb E F^2\le4\sigma^2$ and the estimation loss tends to zero by comparison with zero. The posterior bound in that note gives $|g(y)|\le2|y|+2\sigma$.

We have $F\to0$ in probability. Indeed twice the estimation loss equals the integral of $(t-t')^2$ against two independent posterior draws, averaged over the observation. On any compact square of states the weight relative to two prior draws is bounded below uniformly. Integrate $\phi(y-t)\phi(y-t')/p_Y(y)$ over $|y|\le1$, using $p_Y\le\phi(0)$. Every weak limit must therefore be a point mass, and its mean is zero by the second moment bound.

Choose $\delta\downarrow0$ sufficiently slowly that $\delta\ge1/L$ and $\Pr(|F|>\delta)\to0$. Fix $B>b+2$. Define the central event $D=\{|F|\le\delta,\ |U|\le BL\}$ and write $p=\Pr(D^c)=o(1)$. Translate by subtracting
$$
 \mu=\mathbb E[F-qX\mid D],\qquad t=F-\mu,\qquad \tilde g(y)=g(y+\mu)-\mu .
$$
Here $|\mu|\le\delta+O(k)$, the translated estimation cost is unchanged and the first cost increases by $k\mu^2$. In this section $t$ denotes the random translated state. Write $h(y)=\tilde g(y)-ry$, $w(y)=\mathbb E[1_D\phi(y-t)]$, and $E_D Z=\mathbb E[1_D Z]$, using the same convention for other events.

On $D$, relative to the original affine pair, the change of total cost is exactly
$$
 (k+(1-r)^2) E_D(t-qX)^2+\int wh^2-2\int h(y)N(y)\,dy,\quad
 N(y)=E_D[(t-ry)\phi(y-t)] .
$$
The linear term in $t-qX$ vanishes by the slope equation. We claim
$$
 \left(\int N^2/w\right)^{1/2}
 \le o(1)(E_D(t-qX)^2)^{1/2}+O(k\sqrt p).
 \tag{2}
$$

To verify this, $w(y)\ge c_0\phi(y)e^{-|y|}$ for an absolute $c_0>0$ eventually, since $|t|\le 2\delta+O(k)$ on $D$. Use the norm of $L^2(dy/w)$. For $A(s,y)=(s-ry)\phi(y-s)$ its second derivative in $s$ has uniformly bounded norm for $|s|\le1$, by polynomial times Gaussian domination. Subtract $A(qX,y)$ on $D$ and expand the difference to first order at zero. The first derivative cancels after averaging by the choice of $\mu$. The remainder norm is at most $O(\delta+kL)(E_D(t-qX)^2)^{1/2}$. Also $\mathbb E A(qX,y)=0$ by Gaussian regression. The omitted part has norm at most $\sqrt p(\mathbb E\|A(qX,\cdot)\|^2)^{1/2}=O(k\sqrt p)$. Indeed completing the square bounds the squared norm at $s$ by a constant times $(s^2+r^2(1+s^2))e^{s^2+2|s|}$. This proves (2).


We take $\delta$ slowly enough that also $\Pr(|F|>\delta^2)\to0$, ensuring $\mu=o(\delta)$. Thus $|t|\ge\delta/2$ on $D^c$ for $|U|\le BL$. Let $\mathcal R(t)=\int(t-\tilde g(y))^2\phi(y-t)\,dy$ and $G_*=J_{\rm lin}-J_*$. By (2) and Young's inequality, spending $O(\sqrt k)$ of the decoder square to absorb the $O(k\sqrt p)$ term, we obtain
$$
 G_*+(1-o(1))\int wh^2+ E_{D^c}\mathcal R(t)
 \le kE_{D^c}(2Xt-t^2)+k\mu^2+
 O(k^{3/2}p+k^2 E_{D^c}(1+X^2)).
 \tag{3}
$$
Here the original affine cost at $X$ differs from $kX^2$ by $O(k^2(1+X^2))$. A nonnegative central state square was discarded. Also
$$
 (1-p)\mu=-E_{D^c}(F-qX),\qquad
 \mu^2\le O(p)E_{D^c}(t^2+k^2 X^2)
 \tag{4}
$$
by $\mathbb E(F-qX)=0$, substitution and Cauchy–Schwarz.

## 4. Localizing the transition

We first prove that for each fixed $0<\beta<b$,
$$
 p=O(k^{\beta^2}),\qquad
 G_*+\int wh^2+k E_{D^c}t^2=O(k^{1+\beta^2}L^2).
 \tag{5}
$$
Choose $2\sigma\beta<A<1+\sqrt{1+\beta^2}$, possible since $2\sigma b=1+\sqrt{1+b^2}$. On $D^c$ with $|U|\le\beta L$ and $|t|>AL$, $2Xt-t^2$ is at most a negative constant times $t^2$. Elsewhere use $2Xt-t^2\le C_0 X^2-c_1 t^2$ for positive constants. Let $E$ denote the remaining central-range exception $D^c\cap\{|U|\le\beta L,\ |t|\le AL\}$, of mass $p_E$. Thus (3)–(4), absorbing the small square term and using $p\le p_E+O(k^{\beta^2})$, give
$$
 G_*+\tfrac12\int wh^2+ E_{D^c}\mathcal R(t)+c_2 k E_{D^c} t^2
 \le C_2 k L^2(p_E+k^{\beta^2}).
 \tag{6}
$$

If $p_E\ge k^{\beta^2}$, distribute the half central square across $E$ with density $1/p_E$ relative to the source law. For each such $t$, completing the square gives a lower bound for its two estimation terms of
$$
 \frac12\int\min\{w(y)/(2p_E),\phi(y-t)\}(t-ry)^2\,dy .
$$
In this inequality a lower bound on $p_E$ alone does not bound $1/p_E$ from below. To obtain the needed estimate one must use the actual mass exponent. We give the resulting bootstrap next.


Assume $p=O(k^{\beta_0^2})$ for $0\le\beta_0<\beta$ with $2\sigma\beta<1+\sqrt{1+\beta_0^2}$. Take $A$ below this last bound. Choose $0<\tau<1$ so that $A^2-2A\tau<\beta_0^2$. Integrate on a unit interval centered at $t-\operatorname{sign}(t)\tau L$. The normal density $\phi(y-t)$ there is $k^{\tau^2+o(1)}$, and the bound on $w$ gives
$$
 w(y)/(2p_E)\ge k^{(|t|/L-\tau)^2-\beta_0^2+o(1)}
 \ge k^{\tau^2+o(1)}
$$
uniformly, by convexity of the exponent on $[0,A]$. The residual has magnitude at least $\delta/3$. Thus if $p_E\ge k^{\beta^2}$ the left side of (6) dominates a constant times $p_E\delta^2 k^{\tau^2+o(1)}$, contradicting (6). This gives (5) at $\beta$. Start at $\beta_0=0$ and advance in finitely many sufficiently small steps to any fixed target below $b$. The continuous slack $1+\sqrt{1+s^2}-2\sigma s$ has positive minimum up to that target.

Jensen's inequality gives
$$
 w(y)\ge (1-p)\phi(y)\exp(y\mathbb E[t\mid D]-\tfrac12\mathbb E[t^2\mid D])
 \ge(1-o(1))\phi(y)
$$
uniformly on every $|y|\le C_3 L$ with fixed $C_3$, since $\mathbb E[t\mid D]=q\mathbb E[X\mid D]=O(k)$. From (5), the common linear growth bound on $\tilde g$, and $r=O(k^2)$ we have $\mathcal R(0)=O(k^{1+\epsilon})$ for some $\epsilon>0$ by using a sufficiently large $C_3$. Also $\mu$ is polynomially small in $k$ by (4)–(5). Compare the pointwise optimal state with original state $\mu$. Uniformly in $X$,
$$
 (t-X+\mu)^2\le (X-\mu)^2+O(k^\epsilon).
 \tag{7}
$$
In particular on $|U|\le BL$, $\mathcal R(t)=O(kL^2)$, and for $|t|\ge\delta/2$ the signs of $t,X$ agree with $|t|\le2|X|+o(1/L)$.


For every fixed $0<\zeta<a$ there is eventually **no** selected state with $\delta/2\le |t|\le(a-\zeta)L$ and $|U|\le BL$. Indeed choose $\tau<1$ sufficiently near one and $\beta<b$ sufficiently near $b$ so that
$$
 \max_{0\le v\le a-\zeta}(v-\tau)^2<1+\beta^2.
$$
Use the same unit interval as before. On it the unweighted integral of $h^2$ tends to zero faster than a power of $k$ by (5) and the lower bound on $w$. Therefore on at least half of it $|\tilde g(y)|\le\delta/4$. This forces $\mathcal R(t)\ge k^{\tau^2+o(1)}\delta^2/32$, contradicting the conditional bound. This argument includes any minimizing choice at ties.

## 5. A sharp two-sided comparison

All terms on the right of (3) except the signed first term are $o(kP)$ by (4)–(5), choosing $\max\{b^2/2,b^2-1/2\}<\beta^2<b^2$ with $\beta>0$ and using $E_{D^c}X^2=O(L^2 k^{\beta^2})$. Choose $\epsilon_L\downarrow0$ sufficiently slowly that $\epsilon_L L^2/\log L\to\infty$ and every state from $D^c$ with $|U|\le BL$ has $|t|\ge(a-\epsilon_L)L$, by Section 4. Discard from $D^c$ the inputs $|U|>(b+\epsilon_L)L$. Their contribution to the right side of (3) is bounded above by $k$ times their source second moment, which is $o(kP)$. Retain only the remaining two events $E_\nu$, one per sign $\nu$ of $U$. On them
$$
 |U|=bL+o(L),\qquad |t|=aL+o(L)
$$
uniformly by (7). Allocate the central decoder square to the corresponding disjoint windows $\nu y\in[Y_0-L/2,Y_0+L/2]$. All omitted left terms are nonnegative for small $k$.

Consider one side and reflect to positive coordinates $u=|U|$, $t'=|t|$, $y'=\nu y$. Write $mP$ for its mass and, when nonzero, set
$$
 s=L(u-U_0),\qquad z=L(t'-T_0),\qquad \bar z=\mathbb E[z\mid E_\nu].
$$
One has $2\sigma s-z\ge-o(1)$ uniformly. Its first gain in units $kP$ is bounded above by
$$
 (a+o(1))m\left(C_L[1-\log(b_L m)]-\bar z\right)+o(1)m ,
 \qquad b_L=U_0/L,\quad C_L=2\sigma/b_L .
 \tag{8}
$$
Indeed the density of $s$ divided by $P$ is at most $e^{-b_L s}$. Among submeasures of mass $m$ the mean is maximized by filling the right tail of this envelope, with mean $(1-\log(b_Lm))/b_L$. Now use $(2|X|-t')t'=(t'/L)(2\sigma s-z)$.


On the allocated window the observation density from this side is at least
$$
 mP\phi(y'-T_0-\bar z/L)
$$
by Jensen's inequality, since $t'-y'\ge L/3$ and the Gaussian density is convex there. Completing the square between the central penalty and the estimation risk on this side bounds their sum in units $kP$ from below by
$$
 (a^2-o(1))\int_{|d|\le L^2/2} H(A_L(d),B_L(d))\,dd ,
 \tag{9}
$$
where $y'=Y_0+d/L$ and
$$
 A_L=\frac{L\phi(y')}{kP},\qquad B_L=\frac{Lm\phi(y'-T_0-\bar z/L)}{k}.
$$
Indeed the weighted mean of $t'-ry'$ on this event conditional on $y'$ is $(a+o(1))L$ uniformly. Use $w\ge(1-o(1))\phi$, discard the conditional variance, and use monotonicity and homogeneity of $H$.

Here are details ensuring the comparison also controls escaping masses and offsets. Along subsequences with exponentially small $m$ in $L^2$ the first gain is $O(m L^2)=o(1)$, including zero mass. Otherwise pass to subsequences with $|\log m|=o(L^2)$, since the upper bound on the mass follows already from $u=bL+o(L)$. Always $\bar z=o(L^2)$. If $N=1+|\log m|+|\bar z|$ diverges, restrict (9) to the unit interval starting at $d_0=(\bar z-\log(m\phi(0)))/a$. There
$$
 \log A_L=-cd+o(N),\qquad
 \log B_L=\log(m\phi(0))+d-\bar z+o(N).
$$
The errors are bounded by $O((N+\log L)^2/L^2)=o(N)$ from expanding the squares. Thus the logarithm of the penalty is at least $\theta(\log m-\bar z)-o(N)$.

If the net upper bound from (8) minus (9) stayed above a positive constant, we would have
$$
 C_L\log m+\bar z\le O(1),\qquad mN\ge c_4>0 .
$$
Write $x=\log m$. If $x\to-\infty$, then $|x|=o(N)$ by the second inequality, so $\bar z=-(1+o(1))N$. If $x$ is bounded the latter conclusion also holds. If $x\to+\infty$, then $-\bar z\ge C_L x-O(1)$. In all cases, after subselection, $\theta(x-\bar z)-x$ is bounded below by a positive multiple of $N$, since $\theta C>1-\theta$. This contradicts the $O(mN)$ bound on the first gain. Hence escaping parameters contribute at most zero in the limit superior.


For finite limits $m\to m_0>0$, $\bar z\to z_0$, (1) and Fatou's lemma bound the net limit superior by $\Psi(m_0,z_0)$. Thus (3) gives the claimed sharp upper bound after adding both sides. Since Section 2 attains it asymptotically and the maximum is strictly positive and unique, **each** side has $m\to m_*$ and $\bar z\to z_*$. This conclusion required no symmetry assumption on the optimal pair.

## 6. Identifying the policies in the transition windows

The upper envelope in (8) must be asymptotically attained. The event $E_\nu$ is a terminal interval up to the discarded far tail, by monotonicity and the sign property in (7). More explicitly, for $|U|\le(b+\epsilon_L)L$ on the specified side it is the condition $\nu F>\delta$. The discarded mass divided by $P$ tends to zero. The tail mass formula from Section 2 and strict monotonicity of $m=e^{-bs_0}/b$ force its lower endpoint in $s$ coordinates to tend to $s_*$. The excluded state interval of Section 4 and (7) imply a jump of size $(a+o(1))L$ there. On the central side of this endpoint $|F|\le\delta$.

For the finer outer assertion, $z-\bar z$ tends to zero in conditional probability on $E_\nu$. To see this, for bounded $d$ consider as a function of $z$ the ratio
$$
 Q_L(z)=\frac{\phi(Y_0+d/L-T_0-z/L)}
 {\phi(Y_0+d/L-T_0-\bar z/L)} .
$$
It is convex throughout the range of $z$ and its convex hull. The function and its first two derivatives converge on compact sets to those of $e^{-(z-z_*)}$, uniformly for bounded $d$. Its excess over its tangent at $\bar z$ is therefore bounded below by a positive constant whenever $|z-\bar z|\ge\epsilon$ for any fixed $\epsilon>0$, using monotonicity of that excess on either side. A nonvanishing conditional probability would improve the density bound in (9) by a fixed factor on, for example, $|d|\le1$. Since $H$ is strictly increasing and both limiting arguments there are positive, this contradicts saturation. Every fixed interval strictly above $s_*$ has positive limiting conditional mass. Monotonicity of the reflected first state thus gives the claimed pointwise assertion at each $s>s_*$, using $\mu=o(1/L)$.

Finally the observation density of the retained side on bounded $d$ converges after scaling by $L/(kP)$ to $m_*\phi(0)e^{d-z_*}$. The ratio to $B_L$ is the conditional expectation of $Q_L$ and is at least one. If it exceeded one by a fixed amount at some bounded $d$, the excess would persist on a unit interval, since the logarithmic derivative of $Q_L$ in $d$ is $(z-\bar z)/L^2=o(1)$ uniformly. This is the same contradiction to saturation.


In the completion of the square on each compact $d$ interval the discarded square must also tend to zero in normalized integral. We may use the lower weight $(1-o(1))\phi$ for the central component throughout, and the actual retained density for the other. Their two scaled weights converge uniformly on compact sets to $e^{-cd}$ and $m_*\phi(0)e^{d-z_*}$, with sum bounded away from zero. The weighted optimum divided by $L$ therefore tends uniformly there to the stated logistic expression, since the normalized conditional mean tends uniformly to $a$ and $ry'/L=o(1)$. This proves local mean square convergence in $d$ of the scaled translated estimates. Posterior means are nondecreasing by the conditional variance derivative formula. Monotonicity and continuity of the limit turn this into pointwise convergence, also after shifting the $d$ coordinate by $O(L|\mu|)=o(1)$ and the output by $O(|\mu|/L)$. This returns the original decoder and finishes the proof.
