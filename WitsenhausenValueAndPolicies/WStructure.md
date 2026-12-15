# Large jumps recur on both tails of optimal Witsenhausen encoders

## 1. Statement

Let $X\sim N(0,\sigma^2)$ and $V\sim N(0,1)$ be independent. Write $f$ for the state after the first action and $g$ for the second estimate. Minimize
$$
 \mathbb E\{k(f(X)-X)^2+(f(X)-g(f(X)+V))^2\}
$$
over measurable policies. Our $k$ is the **weight**, so a convention using a squared parameter takes its square here. Use a monotone representative of any optimum, with jump size $f(x+)-f(x-)$ independent of the convention at the point.

**Theorem.** Suppose $\sigma>1$ and
$$
 0<k\le q_0(1+q_0)^2,\qquad q_0=\sqrt{1-\sigma^{-2}}. \tag{1}
$$
There are constants $A>1$, $\delta>0$ and $r_0<\infty$ depending only on these parameters such that for every optimum and **every** $r\ge r_0$, each of $[r,Ar]$ and $[-Ar,-r]$ contains a jump of size at least $\delta r$.

In particular each tail of the law of $f(X)$ has gaps of size comparable to their distance from the origin at bounded successive scale ratios. There are at least order $\log R$ jumps up to distance $R$ on each side. Continuous encoders, even ones with gains oscillating forever, cannot be optimal under (1). For example the usual $\sigma=5$ and weight $0.04$ are included, since the right side of (1) exceeds $3.8$.

Section 8 extends the conclusions to sufficiently small positive weights for each $\sigma>1/2$.

This addresses the structure of the controllers in [ProofAtlas 359](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). The analysis draws on [Wu and Verdú, *Witsenhausen’s Counterexample: A View from Optimal Transport Theory*](https://www.stat.yale.edu/~yw562/reprints/wasswitz.cdc11.pdf) and [Lu and Li, version 1, the tail comparison in Lemma 4](https://arxiv.org/pdf/2610.25853v1). In particular the latter manuscript studies the failure of limiting gains. Our proof allows arbitrarily steep continuous transitions and moves the comparison to a limit of rescaled output likelihoods. We do not use their linear optimality boundary or their gain theorem. The region (1) is sufficient, with no claim of sharpness or priority. This is a written argument for independent scrutiny.

## 2. Best responses and compactness under scaling

The argument applies to any optimal pair. Existence can be obtained from the compact posterior description in *A series for the Witsenhausen value and a convergent selection of optimal controllers*. We recall the ingredients so the structural assertion does not depend on any approximation algorithm. Put $F=f(X)$. Comparison with zero gives $\|F\|_2\le2\sigma$. The second action must be the posterior mean, uniquely up to null sets. Use its smooth version
$$
 g(y)=\frac{\mathbb E[F e^{-(y-F)^2/2}]}{\mathbb E[e^{-(y-F)^2/2}]}.
$$
Differentiation gives the posterior variance as derivative, hence monotonicity. The posterior second moment of $F-y$ is at most its prior second moment since the weight decreases in $(F-y)^2$. Thus $|g(y)|\le2|y|+2\sigma$.

Define $R(t)=\mathbb E(t-g(t+V))^2$. It is smooth by Gaussian convolution and $0\le R(t)\le C(1+t^2)$ with $C$ depending only on the parameters. Choose the largest minimizer of $k(t-x)^2+R(t)$ at every $x$. Coercivity gives compact minimizing sets. Adding the inequalities for two inputs shows all choices are ordered, hence measurable, with at most countably many ties by disjointness of their open spans. The largest choice is right continuous by local compactness and continuity of loss. Strict increase follows since the derivative equation for a fixed minimizing $t$ determines $x$. Optimality forces agreement almost everywhere with this representative.

For fixed constants $c>0,C_1<\infty$ depending only on $k,\sigma$ we have
$$
 |f(x)|\le2|x|+C_1,\qquad f(x)\ge c x-C_1\quad(x\ge0), \tag{2}
$$
and the reflected bounds for negative $x$. The first follows by comparison with zero. For the second, trying $t=kx/(k+C)$ gives cost at most $kC x^2/(k+C)+C$. Use the first loss alone as a lower bound. This also proves unboundedness of the range in both directions.

Suppose the positive-tail conclusion fails. For each integer $j\to\infty$ one can choose an optimum $(f_j,g_j)$ and a scale $r_j\to\infty$ so that the jumps of
$$
 a_j(x)=f_j(r_j x)/r_j
$$
on any fixed compact subinterval of $(0,\infty)$ tend uniformly to zero. Indeed apply failure with $A=j^2$, required size equal to the starting radius, and starting radius at least $j$. Take $r_j$ equal to $j$ times that radius. Write $b_j(y)=g_j(r_j y)/r_j$, $F_j=f_j(X)$. Put
$$
 E_j(y)=-2r_j^{-2}\log\mathbb E e^{-(r_j y-F_j)^2/2},\qquad
 R_j^*(t)=\mathbb E(t-b_j(t+V/r_j))^2 ,
$$
$$
 C_j(x)=\min_t\{k(t-x)^2+R_j^*(t)\}.
$$
The logarithmic cost $E_j$ has derivative $2(y-b_j(y))$ and $E_j(0)\to0$ by Jensen. Also $C_j(0)\to0$ and the common envelope (2) makes $C_j$ locally equi-Lipschitz by comparing minimizers. By compactness and monotone subsequence selection we can take
$$
 E_j\to E,\qquad C_j\to C_*,\qquad a_j\to a,\qquad b_j\to b,
$$
the first two locally uniformly and the last two at continuity points of the monotone limits. Both monotone limits have value zero at zero and $a$ obeys (2) without the additive constant. On positive arguments they are nonnegative. We have
$$
 E(y)=2\int_0^y(v-b(v))\,dv.
$$
For $y>0$, $E(y)>0$. On $|X|<r_j y/4$ the upper bound in (2) makes $|r_jy-F_j|\ge r_jy/3$ eventually. The complementary event has exponentially small probability in $r_j^2$.

## 3. The limiting convex function and the output law

For $t>0$ put
$$
 P(t)=\sup_{x\in\mathbb R}\{C_*(x)-kx^2+2kxt\},\qquad H(t)=P(t)-kt^2.
$$
The same supremum with $C_j$ defines $P_j$. The quadratic trial bound from (2) shows the supremum is reached in a common bounded interval of $x$ for bounded $t$. Thus $P_j\to P$ locally uniformly, including at zero. The functions $P_j$ are convex and lie below $kt^2+R_j^*(t)$, with equality at $t=a_j(x)$ and supporting slope $2kx$. Also $P(0)=0$ by the zero trial and $C_*(0)=0$.

Write
$$
 U_j(t)=\inf\{x:a_j(x)\ge t\}.
$$
These increasing functions are locally bounded uniformly by (2). The assumed small jumps imply $a_j(U_j(t))\to t$ for every $t>0$, because the crossing input stays in a compact positive interval. Therefore any cluster value of $2kU_j(t)$ is a supporting slope of $P$ at $t$. Define $U=P'_+/(2k)$, the right derivative divided by $2k$. At every continuity point of $U$ we have $U_j(t)\to U(t)$, and
$$
 P(t)=2k\int_0^t U(s)\,ds,\qquad t/2\le U(t)\le t/c. \tag{3}
$$
At every continuity point of $b$, the same crossing actions give, by dominated convergence,
$$
 H(t)=(t-b(t))^2. \tag{4}
$$
Here one uses that $b_j(y_j)\to b(t)$ whenever $y_j\to t$ by monotonicity. In particular $H\ge0$ everywhere. For every $x>0$ there is some $s>0$ such that
$$
 C_*(x)=k(s-x)^2+H(s). \tag{5}
$$
Indeed take a cluster value of $a_j(x)$ and use the contact equality for $P_j$. For any other $s$ the right side is at least $C_*(x)$.

Two likelihood comparisons will be needed. At a continuity point $y>0$ of $b$, put $s=b(y)$. Whenever $0<v<s$ is a continuity point of $U$,
$$
 E(y)\ge (y-s)^2+U(v)^2/\sigma^2. \tag{6}
$$
For the proof, under the posterior tilted by $\exp(-(r_j y-F_j)^2/2)$ the random variables $F_j/r_j$ concentrate at $s$. Indeed their normalized logarithmic moment generating functions at speed $r_j^2$ converge at parameter $\lambda$ to
$$
 \lambda y+\lambda^2/2-\tfrac12(E(y+\lambda)-E(y)),
$$
whose derivative at zero is $s$. Exponential Markov inequalities with small positive and negative $\lambda$ prove concentration. Restrict the expectation defining $E_j$ to $|F_j/r_j-s|<\epsilon<s-v$. This keeps a fraction tending to one and forces $X/r_j\ge U_j(v)$. The upper Gaussian tail bound and then $\epsilon\downarrow0$ give (6).

Conversely, for continuity points $0<v<w$ of $U$ with $U(v)<U(w)$,
$$
 E(y)\le U(v)^2/\sigma^2+\max\{(y-v)^2,(y-w)^2\}. \tag{7}
$$
Indeed use $U_j(v)<X/r_j<U_j(w)$ in the expectation. The state then belongs to $[v,w]$ in rescaled units. The Gaussian probability has negative logarithm times $2/r_j^2$ tending to $U(v)^2/\sigma^2$, by integrating on fixed subintervals arbitrarily near the lower endpoint.

**Claim.** The limiting decoder is continuous and $0\le b(y)\le y$ for $y>0$.

First take a continuity point with $s=b(y)>y$. Equations (6) and (7) force $U$ constant on $(y,s)$. Otherwise choose $y<v<w<s$ in (7) with a strict increase and use the same $v$ in (6), an impossibility. Choose the right-continuous version of $b$. If $b(y)>y$ anywhere, the same strict inequality holds just to the right. Let $z$ be the first subsequent point with $b(z)\le z$, or infinity. Right continuity gives $b(z)\le z$ when finite. On $(y,z)$ the function $U$ is locally constant. Indeed at each point $w$ there one has $b(w-)\ge w$. Equality would imply $H(w)=0$ by the left limit in (4), and hence $b(w)=w$ by the right limit, impossible. Thus some continuity point just left of $w$ has image greater than $w$, and the preceding flat interval contains $w$. Consequently $U$ is constant on the whole interval. By (3), $z$ is finite. Monotonicity then gives $b(z)=z$ and $H(z)=0$.

On $(y,z)$, $H$ is an affine function minus $kt^2$ by (3), strictly positive there by (4) and its one-sided limits. Such a function vanishing at $z$ is bounded below by a positive multiple of $z-t$ near $z$ from the left. Yet $t<b(t)\le z$ implies $H(t)\le(z-t)^2$ at continuity points, a contradiction. Thus $b\le y$. Taking one-sided limits in (4) now forces the two limits equal at every point, proving the claim.

## 4. Moving a rare input interval

For $x,y>0$ with $x^2/\sigma^2<E(y)$, optimality gives
$$
 C_*(x)\le k(y-x)^2. \tag{8}
$$
Indeed change the state to $r_j y$ for all $X$ in the interval $I_j=[r_j x,r_j x+1/r_j]$. Change the decoder to $r_j y$ whenever its observation lies within $\epsilon r_j$ of that value. Choose $\epsilon>0$ small so $E$ stays strictly above $x^2/\sigma^2$ throughout the closed scaled observation interval. Under the old law the observation density at $r_j v$ is $(2\pi)^{-1/2}\exp(-r_j^2 E_j(v)/2)$. The uniform convergence therefore bounds the old probability of that interval by $o(\mathbb P(X\in I_j))$, since the latter has rate $x^2/\sigma^2$ on the negative logarithmic scale $2/r_j^2$.

Outside $I_j$ only the decoder change can increase cost. When $|F_j|\le B r_j$ its increase is at most $(B+y)^2r_j^2$ on the observation interval. For $|F_j|>B r_j$ the expectation of $(F_j-r_j y)^2$ is $o(r_j^2\mathbb P(X\in I_j))$ for sufficiently large fixed $B$, by (2) and the Gaussian tail. On $I_j$ the new second loss vanishes except for $|V|>\epsilon r_j$, with conditional expectation $o(r_j^2)$ by the decoder bound. After division by $r_j^2\mathbb P(X\in I_j)$ the old cost on the input interval tends to $C_*(x)$ by local uniform convergence and the new cost to $k(y-x)^2$. This proves (8), also with equality in its hypothesis by continuity from below.

Consequently $E(y)\le y^2/\sigma^2$. If strict reverse inequality held on an interval, (8) would imply $C_*(x)=0$ throughout that interval. By the first loss term this forces $a_j(x)\to x$ pointwise there. On any smaller closed interval convergence is uniform by monotonicity. Taking $X/r_j$ in a short interval starting at $y$ inside that region, the likelihood estimate as in (7) then gives $E(y)\le y^2/\sigma^2$ on shrinking the interval.

## 5. The extremal scale

Write
$$
 L=\sup_{y>0}E(y)/y^2,\qquad q=\sqrt{1-L},\qquad
 z=\sigma\sqrt L,\qquad M=z/q.
$$
We have $0<L\le\sigma^{-2}<1$. The continuous nondecreasing $b$ is unbounded, since otherwise $E(y)/y^2\to1$. For every $s>0$ choose $y$ with $b(y)=s$. From (6),
$$
 U(v)^2/\sigma^2\le Ly^2-(y-s)^2\le Ls^2/(1-L)
$$
for continuity points $v<s$. Letting $s$ decrease to an arbitrary $v$ and using monotonicity gives $U(v)\le Mv$ everywhere. In particular $M\ge1$ by $P(t)\ge kt^2$ and (3).

There are scales $t_i>0$ with
$$
 E(t_i)/t_i^2\longrightarrow L,\qquad H(t_i)/t_i^2\longrightarrow L^2.
$$
Indeed maximize $E(e^u)e^{-2u}-i^{-1}\sqrt{1+u^2}$ on the real line and let $t_i$ be the exponential of a maximizing argument. The first limit follows by comparison with each fixed $u$. The logarithmic derivative of $E(t)/t^2$ with respect to scale, meaning $t(d/dt)(E(t)/t^2)$, has absolute value at most $1/i$ there. Since $E'(t)=2(t-b(t))$, (4) gives the second limit.

Take $t=t_i$, $x=\sigma\sqrt{E(t)}\le t$, and choose $s$ from (5). By (8),
$$
 k(s-x)^2+H(s)\le k(t-x)^2.
$$
Thus $s\le t$. Using (3) and $U(v)\le Mv$ between $s$ and $t$ gives
$$
 \begin{aligned}
 H(t)&\le H(s)+k(M-1)(t^2-s^2)\\
 &\le k\{2(Mt-x)(t-s)-M(t-s)^2\}\\
 &\le k(Mt-x)^2/M .
 \end{aligned}
$$
In fact $z<1$. Otherwise $x/t\to1$ and $0\le t-s\le2(t-x)$, so the middle line divided by $t^2$ tends to zero, contradicting $L>0$.

Taking limits in the last inequality now gives
$$
 L^2\le k M(1-q)^2,\qquad
 k\ge\frac{(1+q)^2}{M}=\frac{q(1+q)^2}{z}
 > q_0(1+q_0)^2,
$$
since $z<1$ implies $q>q_0$. This contradicts (1). Reflection gives the same result on the negative tail. For the support assertion, strict monotonicity and a positive source density put both limiting endpoints of each jump in the support and leave the open intervening interval disjoint from it. The bounds in (2) place those endpoints at comparable distance from the origin. Applying the result to disjoint intervals starting at $r_0 A^{2j}$ proves the logarithmic lower bound. $\square$

A slightly stronger necessary condition for the hypothetical sequence of small jumps follows from the middle inequality. Along a subsequence let $d$ be the limit of $(t-s)/t$. Then $0\le d\le2(1-z)$ and
$$
 (1-q^2)^2\le k M\big(2(1-q)d-d^2\big).
$$
One can therefore test a larger sufficient parameter region by excluding this inequality with $q,z>0$, $z^2=\sigma^2(1-q^2)$, $q\le z<1$ and $M=z/q$. These are polynomial tests after clearing positive denominators.

## 6. Decoder transitions and complex poles

Use the canonical posterior mean, and continue it meromorphically as
$$
 g(z)=A'(z)/A(z),\qquad A(z)=\mathbb E\exp(zF-F^2/2).
$$
Here $A$ is entire by the Gaussian weight. Its zeros give simple poles of $g$ with residues equal to their multiplicities.

**Corollary.** Under (1), after increasing a fixed $B>1$ if necessary, every sufficiently large interval $[r,Br]$ contains a subinterval of length comparable to $1/r$ on which $g'$ is comparable to $r^2$. For each fixed $1\le p<\infty$,
$$
 \int_r^{Br}|g'(y)|^p\,dy\asymp r^{2p-1}.
$$
For a sufficiently large fixed $K$, the number of poles satisfying $1\le\operatorname{Re} z\le R$ and $|\operatorname{Im}z|\le K/\operatorname{Re} z$ is of order $\log R$, even counting with residue weights. No poles occur for $|\operatorname{Im}z|<c_0/(1+|\operatorname{Re}z|)$ for a uniform $c_0>0$. All these conclusions hold also on reflection. In addition, the number of jumps with size at least $\gamma |x|$ on either tail between absolute inputs $1$ and $R$ is of order $\log R$ for sufficiently small fixed $\gamma>0$.

**Proof.** The last assertion follows from the theorem and an upper bound on each dyadic interval by total variation and (2). For the decoder, the posterior variance $g'(y)$ is bounded above by $(|y|+2\sigma)^2$ by Section 2. We first show that $g(y)\ge c_1y$ for sufficiently large positive $y$, uniformly in the optimum. Fix a sufficiently small $\lambda>0$ and restrict $X$ to $[\lambda y,\lambda y+1]$. Then (2) gives $c\lambda y/2\le F\le y$ for large $y$, using the constant $c$ there. Hence
$$
 \log A(y)\ge (c\lambda/4-\lambda^2/(2\sigma^2))y^2-O(y+1).
$$
The coefficient can be made positive. Convexity of $\log A$ and $A(0)\le1$ give the claim.

Take a gap $(a,b)$ furnished by the theorem, with $a,b,b-a$ all comparable to $r$. The strictly increasing decoder crosses the middle half of this gap at arguments comparable to $r$ by its two-sided growth. Throughout the crossing the posterior has no mass in the gap, so its variance is at least $(b-a)^2/16$. The derivative upper bound shows the crossing has length comparable to $1/r$. Adjust the input starting radius by a fixed factor and enlarge $B$ to place the whole crossing inside $[r,Br]$. This proves the integral lower bound. The upper bound uses $\sup |g'|^{p-1}$ times total variation.

For any real $y$, the normalized $A(y+i\tau)/A(y)$ is the characteristic function of the posterior. Centering and taking real parts gives the lower bound $1-\tau^2g'(y)/2$ on its modulus, proving the zero-free region. To see that the scale is attained, choose $y$ in the preceding crossing and put $D(z)=A(y+z/r)/A(y)$. From the real linear bound on $g$ and $|A(w)|\le A(\operatorname{Re}w)$ we have
$$
 \log|D(z)|\le C_2 |z|+|z|^2/r^2
$$
with $C_2$ independent of $r$. If $D$ were zero-free in a disk of radius $T$, its analytic logarithm $l$ with $l(0)=0$ would satisfy
$$
 |l''(0)|\le 4(C_2/T+1/r^2).
$$
Indeed on a circle of radius $s<T$ bound the second Fourier coefficient of $C_2s+s^2/r^2-\operatorname{Re}l$ by its average and let $s\uparrow T$. But $l''(0)=g'(y)/r^2$ is bounded below by a positive constant. Choosing $T$ large and then $r$ large forces a pole within $T/r$ of $y$. Applying the argument to separated geometric scales proves the logarithmic lower bound.

For the upper bound fix $K$ and take all poles with real part $y\in[r,2r]$ in the specified strip. Each such real part has $g'(y)\ge 2r^2/K^2$ by the characteristic function bound. On $[r-1,2r+1]$, $|g''|\le C_3 r^3$. In fact $g''$ is the posterior third central moment, and the posterior third absolute moment about $y$ is at most the corresponding prior moment by decreasing tilt, as in Section 2. Bound the prior moment by (2). Thus $g'$ remains at least $r^2/K^2$ for distance $c_K/r$ on either side. A maximal set of these real parts separated by $2c_K/r$ has bounded cardinality by total variation. All poles in question lie in disks of radius $(2c_K+K+1)/r$ about the selected points. Each disk contains boundedly many zeros counted with multiplicity, by Jensen's formula at twice the radius and the displayed growth bound for $D$ with $y$ the selected center. Summing over dyadic scales proves the result. The initial bounded portion also has a uniform count by the same growth estimate and Jensen's formula centered at zero, using $A(0)\ge e^{-2\sigma^2}$. $\square$

## 7. The price of a Lipschitz bound on the second controller

Let $J_B$ be the infimum when the decoder must be globally $B$-Lipschitz, with the first policy unrestricted. Write $J_*$ for the unrestricted optimum.

**Theorem.** Under (1), some $C>c>0$ depending only on the parameters satisfy
$$
 e^{-CB}\le J_B-J_*\le e^{-cB}
$$
for all sufficiently large $B$. Equivalently the necessary and sufficient Lipschitz budget for excess loss at most $\epsilon$ has order $\log(1/\epsilon)$.

For the upper bound use any optimal encoder and freeze its posterior mean beyond each end of $[-\sqrt B/2,\sqrt B/2]$. The derivative estimate of Section 6 gives the Lipschitz bound. Equation (2) gives Gaussian tails for the noisy observation up to constant factors, and the squared decoder change is bounded by a quadratic there. Its expectation equals the excess by conditional orthogonality.

For the lower bound suppose along $B_j\to\infty$ some eligible policies have excess at most $\epsilon_j>0$ with $|\log\epsilon_j|/B_j\to\infty$ and $\epsilon_j\to0$. Set $r_j^2=\sqrt{B_j|\log\epsilon_j|}$. Thus $B_j=o(r_j^2)$ and the excess is smaller than $e^{-D r_j^2}$ eventually for every fixed $D$. Denote the Lipschitz decoders by $\ell_j$. Replace their encoders by exact largest minimizing responses $f_j$, preserving the excess bound. These responses are strictly increasing and right continuous by the argument of Section 2, since convolution smooths the squared loss for a Lipschitz decoder. The state $F_j=f_j(X)$ has uniformly bounded second moment by the first loss. Denote its actual posterior mean by $g_j$.

The bounds for posterior means and their derivatives therefore hold with uniform constants, and
$$
 \mathbb E|\ell_j(F_j+V)-g_j(F_j+V)|^2\le\epsilon_j.
$$
The noisy observation density on $[-D r_j,D r_j]$ is bounded below by $\exp(-C_D r_j^2)$ for large $j$, by Jensen's inequality and the uniform second moment. Both decoders have Lipschitz constants $O_D(r_j^2)$ there. Consequently on every such interval
$$
 \sup|\ell_j-g_j|=o(e^{-A r_j^2})\qquad\text{for each fixed }A>0.
$$
Indeed a discrepancy of size $e^{-A r_j^2}$ persists to half that size over a one-sided interval of length at least a constant times $e^{-A r_j^2}/r_j^2$, contradicting the weighted estimate. The two noise-averaged risks also differ by $o(1)$ uniformly for $|t|\le D r_j$. Use the decoder comparison on the enlarged interval with $D+1$, and on $|V|>r_j$ use the linear bound for $g_j$ and $|\ell_j(y)|\le O(1)+B_j|y|$.

These estimates allow the scaling argument above with the following precise modifications.

* In $R_j^*$ and $C_j$ use $\ell_j$ as decoder. Keep $b_j$ and $E_j$ defined by the actual posterior and actual likelihood. The risk at zero is bounded uniformly, giving the upper bound of (2) globally. Its lower growth estimate holds for $|x|\le D r_j$ for every fixed $D$ eventually, with constants independent of $D$, by the same trial action and risk comparison. For $P_j$ at bounded positive $t$ the supremum can still be restricted to bounded $x$. In fact it is attained at a supporting input for the convex envelope, or directly bounded in location as follows. Outside a fixed large interval use the two fixed rescaled trial actions $\pm T$ with $T>\sup |t|+1$. Their rescaled risks stay bounded, so the supremand is at most a constant minus $2k|x|$. Thus all compactness and contact arguments of Sections 2 and 3 apply once small jumps are verified.
* No jump of size comparable to $r_j$ can occur for positive inputs in any fixed scaled compact interval bounded away from zero. Otherwise the corresponding gap forces $g_j$ to cross its middle half on an interval of length $O(1/r_j)$ with increment at least a fixed multiple of $r_j$, exactly as in Section 6. The crossing occurs within $|y|\le D r_j$ for some fixed $D$. Indeed the proof there of $g_j(y)\ge c_1 y$ at $y=D r_j$ uses only the growth estimates on $[\lambda y,\lambda y+1]$, available for each fixed $D$, with $c_1$ independent of $D$. On this crossing $\ell_j$ must have the same increment up to $o(1)$, impossible since $B_j=o(r_j^2)$.
* For (8) the competing decoder may violate the Lipschitz budget. Its cost is still at least $J_*$, so the improvement is at most $\epsilon_j$. The normalized allowance $\epsilon_j/(r_j^2\mathbb P(X\in I_j))$ tends to zero. The old decoder outside the transmission window on the changed inputs grows at most polynomially in $r_j$ times $1+|V|$, harmless on $|V|>\epsilon r_j$. All other estimates use the unchanged posterior law or the global upper bound of (2).

Section 5 now gives the identical contradiction. If no uniform exponential lower bound existed, taking budgets tending to infinity with gaps smaller than $e^{-jB_j}$ and approximating each infimum would produce exactly such a sequence. This proves the theorem. $\square$

## 8. Extending the region down to every $\sigma>1/2$ for small weights

There is a further sufficient test. For any $\sigma>1/2$, all conclusions of Sections 1, 6 and 7 hold if there is no pair $0<q\le z<1$ satisfying
$$
 z^2=\sigma^2(1-q^2),\qquad
 kz\ge q(1+q)^2,\qquad
 (1+k)(1-z)^2\ge (z-q^2)^2 .
 \tag{9}
$$
In particular put $v=\sqrt{(2\sigma-1)/(2(2\sigma+1))}$. It suffices that
$$
 0<k\le\min\{2\sigma-1,\ v(1+v)^2\}.
$$

For this extension, Sections 2–4 did not require $\sigma>1$. In Section 5 we still have $L\le\sigma^{-2}$, and in fact $L<1$ for every fixed $\sigma>0$. To see this restrict $X/r_j$ to $[\lambda y,2\lambda y]$ at each fixed $y>0$. By (2), for $0<\lambda<1/4$ the scaled state lies between $c\lambda y-o(1)$ and $4\lambda y+o(1)$, with $c$ the positive constant in (2). Thus
$$
 E(y)/y^2\le (1-c\lambda)^2+\lambda^2/\sigma^2<1
$$
for a sufficiently small fixed $\lambda$, reducing $c$ to at most one if needed. This also works with the compact-scale growth bounds of Section 7.

Repeat Section 5 up to $kz\ge q(1+q)^2$. At its extremal sequence $t=t_i$, equation (4) gives $b(t)/t\to1-L=q^2$. For $s\le t$ monotonicity gives $H(s)\ge (s-b(t))_+^2$. Hence
$$
 k(t-x)^2\ge k(s-x)^2+(s-b(t))_+^2\ge
 \frac{k}{1+k}(x-b(t))_+^2.
$$
Divide by $kt^2$ and pass to the limit to obtain the last inequality in (9). This excludes the hypothesized lack of jumps wherever the test is infeasible. Section 7 uses precisely the same contradiction.

For the explicit sufficient range, if $q\ge v$ the middle inequality gives $k>v(1+v)^2$. If $q<v$, then $2z-1-q^2\ge2\sigma(1-q^2)-1-q^2>(2\sigma-1)/2$. Thus $(z-q^2)/(1-z)>1+(2\sigma-1)/2$ and the final inequality gives $k>2\sigma-1$. Both are impossible in the indicated range.
