# A channel hidden in the lattice of a Witsenhausen problem

In the iterated limit, the state and observation noise in the problems below converge jointly to independent Gaussians. Their optimal costs can converge to **every value between zero and the Gaussian optimum**. The deciding variable is the fractional part of a perturbation measured in lattice steps. Even a singular continuous perturbation occupying a dense set of phases gives limiting cost zero.

The arithmetic input is V. Vojdanovski, [Ordinary Chowla correlations of all orders](https://hexagonmath.org/2612.02033v2), Theorem 1, in the conditional form of the accompanying formal statement $\mathrm{OrdinaryChowla.affine}$ (revision $\mathtt{eb022d3b81880c295389e55757edebb56e03eb8d}$). We assume its primitive Dirichlet GRH hypothesis for the Liouville assertion. The control theorems for independent signs, including the channel classification and asymptotics, are unconditional.

## 1. Arithmetic experiment and theorem

Fix $k,\sigma>0$. Use $k$ as the multiplier of squared effort. Draw an integer $n$ uniformly from $1,\ldots,N$. Write $\lambda$ for the Liouville function, and put

$$
 X_m=\frac{\sigma}{\sqrt m}\sum_{j=0}^{m-1}\lambda(n+j),\qquad
 Z_m=\frac{1}{\sqrt m}\sum_{j=m}^{2m-1}\lambda(n+j),\qquad
 h_m=\frac{2}{\sqrt m}.
$$

The first controller sees only $X_m$ and chooses $S=f(X_m)$. The second sees only $Y=S+Z_m+h_m B_m$, where the real jitter $B_m$ is independent of $n$. Both know the laws. Set

$$
 J_{m,N}=\inf_{f,g}\mathbb E\left[k(S-X_m)^2+(S-g(Y))^2\right].
$$

The infimum is over arbitrary real Borel policies, which may change with both indices. The cost is an ordinary average over starts, with an additional expectation over jitter.

Define the following auxiliary Gaussian problem. Let $X\sim N(0,\sigma^2)$, $G\sim N(0,1)$ and $U\sim\nu$ on $\mathbb T=\mathbb R/\mathbb Z$ be independent. The encoder chooses $(S,A)\in\mathbb R\times\mathbb T$ from $X$, and the decoder observes

$$
 W=S+G,\qquad P=A+U\pmod 1.
$$

Denote the optimal cost for the same loss by $C_k(\nu)$. Only $S$ enters the loss. Write $V_k$ for the ordinary Gaussian Witsenhausen value with only $W$ observed, and $L$ for Haar probability on the circle.

**Theorem 1.** Suppose $h_m B_m\to0$ in $L^4$, and let $\nu_m$ be the law of $B_m$ modulo one. Then

$$
 \lim_{m\to\infty}\left[\lim_{N\to\infty}J_{m,N}-C_k(\nu_m)\right]=0.
 \tag{1}
$$

The phase laws may vary arbitrarily. The same result holds along a diagonal $N=N(m)$ whenever the total variation distance of the $2m$ signs from uniform is $o(1/m)$. No growth rate for such a diagonal is assumed. One may replace the $2m$ arguments by positive-slope integral affine forms with pairwise distinct rational roots, fixed for each $m$, using $\lambda=0$ at nonpositive arguments.

**Theorem 2.** The complete classification for a fixed phase law is

$$
 \begin{aligned}
 C_k(\nu)=0 &\iff \nu\perp L,\\
 C_k(\nu)=V_k &\iff \nu=L,\\
 0<C_k(\nu)<V_k &\quad\text{in all other cases}.
 \end{aligned}
$$

In particular, for any singular probability $\xi$ and $0<q\le1$,

$$
 C_k(qL+(1-q)\xi)=q V_{k/q}.
 \tag{2}
$$

**Theorem 3.** For independent standard normal $H$, write $F(t)=C_k(\operatorname{law}(tH\bmod 1))$, $t\ge0$. This function is continuous and strictly increasing from $F(0)=0$ to $F(\infty)=V_k$. Its endpoint behaviors are

$$
 F(t)=\Theta_{k,\sigma}(t^2)\quad(t\downarrow0),\qquad
 V_k-F(t)\sim D_{k,\sigma} e^{-4\pi^2t^2}\quad(t\to\infty).
 \tag{3}
$$

The constant $D_{k,\sigma}$ is finite, strictly positive and given by an optimization over ordinary Gaussian optima in (8) below. Thus jitter tending to zero in physical units restores the entire Gaussian value if it spans a diverging number of lattice steps. A fixed positive number of Gaussian steps gives a strictly smaller limit.

## 2. The experiment seen at two scales

We may allow private randomness at the encoder in each problem. For each fixed decoder, a randomized encoder on these standard Borel spaces can be sampled with an independent uniform seed. Averaging the costs over the seed proves equality of infima. The decoder can always take a conditional mean when the target is square integrable.

For fixed $m$, expanding the indicator of any prescribed sign vector as a product of $(1\pm\lambda)/2$ and applying the arithmetic theorem gives convergence in total variation to $2m$ independent fair signs. The finitely many nonpositive arguments for fixed affine forms have vanishing frequency. Under the independent law the corresponding two sums are independent. For the lower bound on the limit at fixed $m$, all fair-sign words have relative probability at least $1-o(1)$ under the arithmetic law, and costs are nonnegative. For the upper bound, take any near-optimal policy for the fair signs, extend the encoder by zero to any missing inputs and clip the decoder to the range interval of the finitely many encoder outputs, including zero. Its cost converges since the wordwise losses are bounded.

For the diagonal assertion project the decoder to $[y-2\sqrt m,y+2\sqrt m]$. An increase is possible only when the true state is outside this interval and is then at most the squared noise. Since $|Z_m|\le\sqrt m$, the increase in expectation is at most $4\mathbb E|h_mB_m|^2=o(1)$ under either law. With this decoder the conditional expected second loss given any word is bounded by $\mathbb E(3\sqrt m+|h_mB_m|)^2\le 20m$ for large $m$. Reset the encoder to $X_m$ wherever effort alone exceeds $20m$. This cannot increase expected cost. The total expected loss given any word is now at most $40m$, proving the diagonal assertion by comparison in both directions.

We henceforth use independent signs. Here is a useful uniform comparison for minimum mean square error. Let $T$ be the target and $(W,P)$ the observation. Suppose in two joint laws the fourth moments of $T-W$ are bounded by $K$, and the total variation distance of the triples tends to zero. Then the two minimum errors differ by $o(1)$ uniformly. Indeed, restricting the decoder to $[W-D,W+D]$ increases each minimum by at most $K/D^2$ by the preceding projection argument. For fixed $D$ the restricted squared losses have second moments at most $8(K+D^4)$. A maximal coupling and Cauchy–Schwarz give uniform convergence, and we may then increase $D$.

Write $h=h_m$, $a=-\sqrt m$, so $Z_m=a+hJ$ for a binomial $J$ with parameters $(m,1/2)$. The decoder can split its observation into
$$
 K_0=\lfloor(Y-a)/h\rfloor,\qquad P=\{(Y-a)/h\}.
$$
Replace $K_0$ by $W=a+h(K_0+D_0)$ with $D_0$ uniform on $[0,1)$ and independent. This does not change the minimum error, since $K_0$ can be recovered and the extra randomness is independent. Conditional on $S=s,B_m=b$,
$$
 P=\{s/h+b\},\qquad
 W=s+Z_m+hD_0+h(b-P).
$$

The law of $Z_m+hD_0$ tends in total variation to the standard normal. Its density on each cell is the binomial mass divided by $h$. Stirling's formula gives, for fixed $x$ and $j=\lfloor(x-a)/h\rfloor$,
$$
 2^{-m}\binom mj/h=(2\pi)^{-1/2}
       \exp\!\left(-2(j-m/2)^2/m\right)(1+o(1)).
$$
This tends to the normal density at $x$. Integration of the pointwise minimum with that density gives the claim. Translation of the normal density by $v$ costs at most $|v|/\sqrt{2\pi}$ in total variation. Thus replacing $W$ by $s+G$ independently of $b$ given $s$, keeping $P$ as above, costs $o(1)+O(h+h\mathbb E|B_m|)$ in total variation uniformly in $s$. The fourth moments of $S-W$ stay bounded, since $\mathbb E Z_m^4=3-2/m$. The uniform comparison proves that the value changes by $o(1)$.

The resulting problem is the auxiliary problem with source $X_m$ and the constraint $A=S/h\bmod1$. Removing the constraint can only decrease the value. Conversely, given any unconstrained policy, round $S$ to the nearest $S'$ in $h(A+\mathbb Z)$, breaking ties downward. Effort changes by $O_k(h)$ on policies of bounded cost, which suffice since the identity pair in the auxiliary problem costs one. Keep $P=A+U$. Replacing $S+G$ by $S'+G$ in the observations while retaining target $S$ changes the minimum error by $o(1)$ by the same comparison, since $|S'-S|\le h/2$. Replacing the target by $S'$ changes the square root of this error by at most $h/2$, by the triangle inequality. This proves the reverse approximation without any assumption of regularity on the phase law.

Finally, in the auxiliary problem the square root of the optimal cost changes by at most $\sqrt k$ times the quadratic Wasserstein distance of the source laws. Couple the sources, sample one conditionally on the other at the encoder, use the old policy, and apply the triangle inequality to the two loss coordinates. Exchange the sources for the reverse bound. The central limit theorem and convergence of second moments give quadratic Wasserstein convergence of $X_m$ to $X$ (equivalently, couple their quantiles and use bounded fourth moments). This proves (1).

## 3. Classification of phase laws

A singular probability $\xi$ can transmit any finite alphabet perfectly through $P$. Take a Borel null set $E$ of full $\xi$ mass. For independent uniform shifts $a_i$ the expected mass assigned by the $i$-th translated law to $a_j+E$ is zero for $j\ne i$, by integration over $a_j$. Fix good shifts and resolve any intersections by a fixed order. The decoder knows the message almost surely, and all decoding sets lie in a common Haar null set.

For the mixture in (2), reveal its component to the decoder to obtain the lower bound. In the Haar component the phase gives no information and the effort is charged in either component. This gives at least $qV_{k/q}$. Conversely, for an ordinary encoder of finite cost use the phase to send a finite quantization of $S$ of arbitrarily small mean square error. On the common null set decode that quantization, and elsewhere use the ordinary decoder. This proves (2) and gives zero for $q=0$ by taking $S=X$. The function $qV_{k/q}$ is continuous for $q>0$ by concavity as an infimum of affine costs in $q$, with continuity at $1$ also following from $qV_k\le qV_{k/q}\le V_k$ for $q\le1$. It is at most $q$ by using the identity pair. Thus all intermediate values occur, even with bounded jitter.

For the converse at zero, suppose the phase law has a nonzero absolutely continuous component. It dominates $p$ times a probability with density bounded by some $M<\infty$, for a $p>0$, by truncation. Condition on this component, independently chosen before adding the phase noise. Consider policies of cost at most two. Then $\mathbb E W^2\le R=1+(\sigma+\sqrt{2/k})^2$. For these conditional laws, using natural logarithms,
$$
 I(X;W,P)\le I(S,A;W,P)\le \tfrac12\log R+\log M. \tag{4}
$$
Indeed the Gaussian observation contributes at most $\frac12\log R$ by the maximum entropy bound. Given $W$, the phase contributes at most $\log M$ by comparing its conditional output laws given $(S,A)$ with Haar probability. Equivalently the average relative entropy to Haar equals the conditional mutual information plus the conditional output's average relative entropy to Haar.

For any estimate $\widehat S$ from the observations, the Gaussian entropy bound applied to $X-\widehat S$ gives
$$
 \frac{\sigma^2}{RM^2}\le\mathbb E(X-\widehat S)^2
 \le (1+1/k)\,\mathbb E[k(S-X)^2+(S-\widehat S)^2]. \tag{5}
$$
The first inequality follows from $h(X\mid W,P)\le \frac12\log(2\pi e\,\mathbb E(X-\widehat S)^2)$ for differential entropy $h$. Multiplying the conditional cost bound by $p$ gives strict positivity, including for $V_k=C_k(L)$.

To prove strict gain for nonuniform phase laws, we first record an optimization fact. Let $\pi$ range over joint laws of $(X,S,A)$ with the prescribed Gaussian first marginal and finite second moments, followed by independent observation noise. Write
$$
 J_{\rm ord}(\pi)=k\mathbb E(S-X)^2+\mathbb E(S-\mathbb E[S\mid W])^2.
$$
Its minimum is $V_k$ and its bounded sublevel sets are weakly compact. Indeed the effort bound gives tightness and is lower semicontinuous. The minimum error term is continuous under weak convergence. To see this, let $\phi$ be the standard normal density, $p(w)=\mathbb E\phi(w-S)$ and $b(w)=\mathbb E[(S-w)\phi(w-S)]$. The term equals
$$
 1-\int_{\mathbb R} b(w)^2/p(w)\,dw.
$$
The integrand converges pointwise since the defining kernels are bounded continuous and $p>0$. It is bounded by $\mathbb E[(S-w)^2\phi(w-S)]$, uniformly bounded on compacts, with integral on $|w|>r$ at most $\sqrt{3\Pr(|W|>r)}$ by Cauchy–Schwarz. Tightness finishes the proof. The minimum agrees with the deterministic infimum by private randomization.

No optimal $S$ is constant, since a constant costs at least $k\sigma^2$ and $S=cX$ with decoder zero beats that for $c=k/(k+1)$. Choose an optimal law and a threshold $d$ with mass on both sides of the split $S>d$ versus $S\le d$. Given any $W=w$ these masses remain positive because the normal kernel is positive. Consequently
$$
 \operatorname{Cov}(S,\mathbf1_{\{S>d\}}\mid W=w)>0. \tag{6}
$$
If $\nu\ne L$ it has a nonzero Fourier coefficient at some integer $\ell\ne0$, by density of trigonometric polynomials. Choose the phase so that $e^{2\pi i\ell A}$ is $1$ on the upper class and $-1$ on the other. By independence and (6), $\mathbb E[(S-\mathbb E[S\mid W])e^{2\pi i\ell P}\mid W]\ne0$. Hence the posterior mean changes on a set of positive probability. Orthogonal projection strictly reduces the error, proving Theorem 2.

## 4. Gaussian jitter and the first harmonic

Let $r_t$ be the wrapped normal density for $t>0$. It is strictly positive and continuous on the circle by summing the normal density over integer translates. Its Fourier expansion is
$$
 r_t(u)=1+2\sum_{j\ge1}e^{-2\pi^2 j^2t^2}\cos(2\pi j u),
$$
by the normal characteristic function and absolute summability. For positive $t$, continuity in total variation and the uniform comparison in Section 2 imply continuity of $F(t)$. The same argument applies at infinity with limit $V_k$. For $0\le s<t$, the additional independent wrapped normal of scale $\sqrt{t^2-s^2}$ has density bounded below by some $c\in(0,1)$. Split it into a Haar component of mass $c$ and a residual component. Revealing the component to the decoder and discarding the residual noise in the second case can only help. Thus
$$
 F(t)\ge cV_k+(1-c)F(s)>F(s)
$$
by Theorem 2.

For $0<t\le1$ the Fourier series gives $\|r_t\|_\infty\le C/t$ by integral comparison. Equations (4)–(5) give $F(t)\ge c_{k,\sigma}t^2$. For the upper bound use $S=X$ and $A=1/2+\arctan(X)/\pi$. Represent $P$ in $[0,1)$. Decode by $\tan(\pi(P-1/2))$ clipped to $[-1/t,1/t]$, assigning zero at the pole. On the event
$$
 |\pi tH|\le 1/(4(1+|X|))
$$
there is no wrap. Indeed the angular distance to a pole is at least $1/(1+|X|)$ by $\arctan u\ge u/(1+u)$ for $u\ge0$. The tangent addition formula and $|\tan v|\le2|v|$ for $|v|\le1/4$ bound the unprojected error by $4\pi t|H|(1+X^2)$. Projection adds at most $(|X|-1/t)_+$ to this bound, with squared expectation at most $t^2\mathbb E X^4$. On the complementary event the squared error is at most $2X^2+2/t^2$. Multiply this by $(4\pi t |H|(1+|X|))^4$, at least one there, and take expectations to get $O_\sigma(t^2)$. This proves the first order bound in (3) and continuity at zero.

For the second limit put $\rho=e^{-2\pi^2 t^2}$ and define
$$
 B_\pi(W)=\mathbb E[(S-\mathbb E[S\mid W])e^{-2\pi iA}\mid W],
 \qquad D(\pi)=2\mathbb E|B_\pi(W)|^2 .
$$
For fixed $\pi$, let $J_t(\pi)$ denote its cost with the optimal decoder using both observations. We claim the uniform expansion
$$
 J_t(\pi)=J_{\rm ord}(\pi)-\rho^2D(\pi)+O(\rho^3). \tag{7}
$$
Indeed, writing $R_0=S-\mathbb E[S\mid W]$, the exact saving by conditional projection is
$$
 \mathbb E\int_0^1
 \frac{\left(\mathbb E[R_0 r_t(u-A)\mid W]\right)^2}
 {\mathbb E[r_t(u-A)\mid W]}\,du.
$$
The denominator is $1+O(\rho)$ uniformly. The numerator before squaring equals
$2\rho\operatorname{Re}(e^{2\pi i u}B_\pi(W))+O(\rho^4\mathbb E[|R_0|\mid W])$.
The square of the real part integrates to $|B_\pi(W)|^2/2$. All error terms have the asserted uniform bound since $\mathbb E R_0^2\le1$ by using $W$ itself as estimate.

Now set
$$
 D_{k,\sigma}=\max_{\pi\mid J_{\rm ord}(\pi)=V_k}D(\pi). \tag{8}
$$
This number is at most two by conditional Cauchy–Schwarz and positive by (6) with phases $0$ and $1/2$. To see attainment, $D$ is continuous on the compact sublevels from Section 3. In the density calculation there, define $p_A,b_A$ by inserting $e^{-2\pi i A}$ inside the expectations for $p,b$. Then $B_\pi(w)=b_A(w)/p(w)-b(w)p_A(w)/p(w)^2$. The integrand $p(w)|B_\pi(w)|^2$ converges pointwise and is bounded by $\mathbb E[(S-w)^2\phi(w-S)]$ by conditional Cauchy–Schwarz and the optimality of the conditional mean. The same compact and tail bounds apply.

Using a maximizer in (7) gives the lower bound on the saving in (3). Conversely take $\rho^3$-optimal laws for $F(t)$. Their ordinary costs are $V_k+O(\rho^2)$ by (7), so every sequence as $t\to\infty$ has a subsequence converging to an ordinary optimum. Continuity bounds the limsup of their $D$ by (8). Applying (7) once more proves (3), without uniqueness of the ordinary optimizer.

## Scope and related work

The Gaussian team problem originates in H. S. Witsenhausen, [A counterexample in stochastic optimum control](https://doi.org/10.1137/0306011). For the law-based formulation see Y. Wu and S. Verdú, [Witsenhausen's counterexample. A view from optimal transport theory](https://doi.org/10.1109/CDC.2011.6160829). For source residues see G. Mergen, *A certified lower bound on the optimal cost of Witsenhausen's counterexample*, Section VI. The decoder projection and the question of residue information are motivated by D. Ganz, *Optimal strategies and exact costs in Witsenhausen's counterexample*, especially the analysis of revealing the source modulo a small spacing. Here the encoder can choose a residue through a change of at most half a lattice step, and the jitter acts on that chosen residue.

The arithmetic theorem supplies independence in the fixed-block limit. The lattice comparison explains why weak Gaussian convergence alone cannot predict the optimal value. The claims concern infima over all policies for the specified information pattern. They give no uniform arithmetic rate for increasing block lengths, and the control proofs here are mathematical arguments without machine verification.
