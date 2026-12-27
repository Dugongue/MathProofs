# An exact integral for the Witsenhausen benchmark

For independent $X\sim N(0,25)$ and $Z\sim N(0,1)$ put

$$
J_* = \inf_{f,g} E[(f(X)-X)^2/25+(f(X)-g(f(X)+Z))^2].
$$

The policies are Borel and the infimum is over finite costs. Here $f$ is the state after the first action. We give an exact entropy integral containing **no unknown optimizer, policy search, or assumed numerical enclosure**. We also give finite-dimensional integrals with explicit two-sided error bounds. The integral uses countably many independent uniform variables. It does not settle whether the answer is an elementary constant.

## Why a fixed point is insufficient

Write $\phi$ for the standard normal density. For fixed $g$ define

$$
\ell_g(x,s)=(s-x)^2/25+\int (s-g(s+z))^2\phi(z)\,dz.
$$

The best responses minimize this function in $s$ for each $x$ and set $g(y)=E[S\mid S+Z=y]$ for $S=f(X)$. Even requiring both *global* best responses separately admits a bad solution. For $f(x)=bx$ the receiver is $g(y)=cy$ with $c=25b^2/(1+25b^2)$. The sender then chooses $b=1/(1+25(1-c)^2)$. Equivalently

$$
b+25b/(1+25b^2)^2=1.
$$

The left side crosses one between $0$ and $1/10$, so the effort alone exceeds $0.81$ at one fixed point. In contrast, round both the source and observation to the nearest multiple of seven. The effort is at most $49/100$ and the second loss is at most $4E[Z^2; |Z|\ge3.5] < 0.04$ by integration by parts and the Gaussian tail bound. Thus a global selection argument is indispensable.

## A shorter identity at an optimum

There is a direct way to see what remains unknown if one uses only stationarity. For an optimal pair write $S=f(X)$, $Y=S+Z$, $h(y)=E[S\mid Y=y]$ and $V=h'(Y)$. Then

$$
\boxed{J_*=1-\frac{E h(Y)^2}{25}+\frac{24}{25}E V-2E V^2.}
$$

In fact, differentiation of the posterior quotient gives $h'(y)=\operatorname{Var}(S\mid Y=y)$. Hold this receiver fixed and replace $S$ by $(1+\epsilon)S$. Setting half the cost derivative at zero equal to zero gives

$$
0=E[S(S-X)]/25+E[S(S-h(Y))(1-V)]
  =E[S(S-X)]/25+E[V(1-V)].
$$

Here conditioning on $Y$ gives the second equality. The bounds in Section 1 apply directly to an optimum because the receiver is fitted and the sender minimizes almost everywhere. They give linear growth of $S$ in $|X|$ and of $h$ in $|y|$, and at most quadratic growth of $h'$ by Cauchy's estimate. Thus dominated differentiation is valid. Substitute for $E[SX]$ in the cost and use $E S^2=E h(Y)^2+E V$ to obtain the formula.

This is a three-moment identity. It also holds with the corresponding cost at the suboptimal affine fixed point above. Without global selection the equations leave the law in these expectations undetermined.


## Formula

Use the following fixed law $P$ for a random decoder $G$. In each unit interval $[m,m+1)$, $m\in\mathbb Z$, put $D=|m|+20$ and make $128D$ equal half-open cells. In a cell with center $c$ put $u=256D(y-c)$ and set

$$
G(y)=32D\sum_{j\ge0}2^{-j}U_j u^j .
$$

Use fresh independent uniform variables on $[-1,1]$ for every cell and index. In particular $|G(y)|\le64(|y|+21)$. Write $\gamma$ for standard Gaussian measure. For $t>0$ define

$$
A_t(g,x)=\int e^{-t\ell_g(x,s)}\,d\gamma(s),\qquad
B_t(g)=\exp E_X\log A_t(g,X),\qquad
Z_t=E_P B_t(G).
$$

Define probability measures $Q_t$ and $R_{t,g,x}$ by the densities $B_t/Z_t$ relative to $P$ and $e^{-t\ell_g(x,s)}/A_t(g,x)$ relative to $\gamma$, respectively. Write $K(\nu\mid\mu)=\int\log(d\nu/d\mu)\,d\nu$. Then

$$
\boxed{J_*=-\log Z_1-\int_1^\infty
\frac{K(Q_t\mid P)+E_{Q_t}E_X K(R_{t,G,X}\mid\gamma)}{t^2}\,dt.}
$$

All inputs are specified. The two entropy terms measure how much the weights on decoders and on individual sender actions change from their reference laws.

**Finite version.** For integer $n\ge1$ put $M=44+80\lceil\sqrt n\rceil$. Keep only the cells in $[-M,M)$ and powers $0\le j<n$, setting the decoder to zero elsewhere. This uses $d_n=128n(M^2+40M)$ uniforms. Write $F_n$ for $-4^{-n}\log Z_{4^n}$ with that finite law. Then

$$
0\le F_n-J_*\le E_n:=4^{-n}\big[10^9+100+n+d_n(n+1)\log 2\big].
$$

The same bound holds with the full law. Thus the entropy integral beyond $4^n$ is at most $E_n$. Also $F_1+\sum_{n\ge1}(F_{n+1}-F_n)$ converges absolutely to $J_*$ since $E_n=O(n^3 4^{-n})$. These bounds control truncation. Evaluating the high-dimensional integrals accurately is a separate computational problem.

## 1. Uniform control of a near-optimal pair

Start with any pair of cost less than one and arbitrarily close to the infimum. Such pairs exist by the rounding example. Refit the decoder by conditional expectation. We record bounds valid for any input $S$ with $\|S\|_2\le10$, as follows here from the effort bound. The fitted decoder is

$$
h(y)=\frac{E[S\phi(y-S)]}{E[\phi(y-S)]}.
$$

For real $c$ write $E_c$ for expectation tilted by $\phi(c-S)$ and $W=S-c$. At least half the input mass lies in $[-15,15]$ by Markov's inequality, so

$$
E_c e^{W^2/4}\le 2e^{(|c|+15)^2/2}.
$$

Indeed the numerator after dropping the common normalization is at most one. For $c\in[m,m+1)$ this and Jensen give $E_c e^{|W|/(4D)}<3$, using $|W|/(4D)\le W^2/(4D^2)+1/16$. For complex $|v|\le1/(64D)$,

$$
h(c+v)=c+\frac{E_c W e^{vW}}{E_c e^{vW}}.
$$

The denominator differs from one by at most $3/16$ by convexity of the exponential. The numerator has modulus at most $12D$ since $r e^{r/16}\le e^r$ for $r\ge0$, with $r=|W|/(4D)$. Gaussian domination justifies analyticity. Hence $|h(c+v)|\le 20D$. In particular the real decoder grows at most linearly.

Now take a pointwise best sender response to this decoder. The objective is continuous and coercive in $s$, and the leftmost minimizer is measurable. Indeed its comparison with a rational upper cutoff reduces to equality of the minima on the whole line and on the closed left half-line, both countable infima by continuity. There exists $|x_0|\le10$ with conditional cost at most two for the previous sender, by Markov's inequality on source and cost. Its action $s_0$ satisfies $|s_0|\le18$. Comparing to $s_0$ at every $x$ gives

$$
|f(x)-x|\le \sqrt{(s_0-x)^2+50}\le |x|+26,
\qquad |f(x)|\le2|x|+44.
$$

Refit once more and denote the resulting state by $S$, observation by $Y=S+Z$ and decoder by $h$. The cost has only decreased. All analytic bounds above apply again. We have $\|S\|_2\le10$, $\|S\|_4\le60$ and $\||Y|+21\|_4\le100$ by the Gaussian fourth moment and the pointwise bound.

## 2. Probability of a good decoder

In the local coordinate $u$ the analytic disk has radius four. Cauchy's estimate bounds the Taylor coefficients by $20D4^{-j}$. Divide them by $32D2^{-j}$ to get targets inside $[-1,1]$. Require each of the $d_n$ retained uniforms to lie within $2^{-n}$ of its target. The event has probability at least $2^{-(n+1)d_n}$ under either law.

Inside the retained cells the discrepancy is at most $128D2^{-n}$. Indeed, with $q=2^{-n}$, the retained terms contribute at most $64Dq(1-q)$, the random tail at most $64Dq$, and the Taylor tail at most $(80/3)Dq^2$. Outside, use $128D$. The pointwise sender bound gives

$$
\Pr(|Y|\ge M)\le \Pr(|X|\ge20\sqrt n)+\Pr(|Z|\ge40\sqrt n)\le4e^{-8n}.
$$

Consequently Cauchy–Schwarz gives $E(g(Y)-h(Y))^2\le 128^2\cdot10^4(4^{-n}+2e^{-4n})\le5\cdot10^8 4^{-n}$ on this event. By the receiver equation this is exactly the increase in cost for the fixed sender.

## 3. Smoothing a deterministic action

Put $v=4^{-n}$ and replace $S$ by $S+H$ with independent $H\sim N(0,v)$. This step permits comparison with the Gaussian reference measure even for discontinuous policies. Effort increases by $v/25$. Write $T=Z+H$ and $A=S-g(S+T)$. The new second loss is

$$
E A^2+2v E[AT]/(1+v)+v
$$

by Gaussian regression. Both $A$ and its version with $Z$ in place of $T$ have fourth norm at most $6500$ by the linear envelope and the moment bounds above. The density ratio of $N(0,1+v)$ to $N(0,1)$ differs from one in Gaussian second norm by

$$
\sqrt{(1-v^2)^{-1/2}-1}\le2v
$$

by direct integration for $v\le1/4$. Thus the change from replacing $Z$ by $T$ in the square is at most $2v\cdot6500^2$ by Cauchy–Schwarz. The cross term has magnitude at most $4v\cdot6500$. Including effort, smoothing adds less than $10^8v$. Finally the expected relative entropy of $N(S,v)$ against $\gamma$ is $(E S^2+v-1-\log v)/2\le100+n$.

## 4. Global selection and the entropy identity

Write $F(t)=-t^{-1}\log Z_t$ for either reference law. The inner quantity $-t^{-1}\log A_t$ is at least the pointwise minimum of $\ell_g$. The same measurable selection argument applies because convolution with a Gaussian makes the loss continuous even at cell boundaries. Thus $F(t)\ge J_*$.

For any probability $\nu$ absolutely continuous relative to $\mu$, Jensen's inequality gives

$$
-t^{-1}\log\int e^{-tL}\,d\mu\le E_\nu L+t^{-1}K(\nu\mid\mu).
$$

Apply it first to actions with $\nu=N(f(x),v)$ and then to decoders with the prior conditioned on the good event. At $t=4^n$ the cost increase is below $10^9v$ by Sections 2 and 3. The two entropy penalties sum to at most $v(100+n+(n+1)d_n\log 2)$. Let the initial pair approach the infimum. This proves both finite error bounds without needing an attainment or uniqueness theorem.

For the full law, differentiation gives

$$
-t^2 F'(t)=K(Q_t\mid P)+E_{Q_t} E_X K(R_{t,G,X}\mid\gamma).
$$

Indeed $\partial_t\log A_t=-E_R\ell_g$, so $\partial_t\log Z_t=-E_Q E_X E_R\ell_g$. Substituting the log densities gives the claim. All differentiations are justified on compact subintervals of $t>0$. Exponential tilting downwards makes the tilted mean loss no larger than its reference mean by the covariance inequality for oppositely ordered functions. The latter is bounded uniformly in $g$ by a constant times $1+x^2$. Jensen gives the same bound for $-t^{-1}\log A_t$, and $B_t\le1$. These estimates also ensure finite entropies. Nonnegativity now gives monotonicity. The subsequence bound forces the limit to be $J_*$. Integrating proves the displayed formula, with absolute convergence.

## Checks and scope

The [arithmetic checks](Check.md) cover the constants and an exactly solvable restriction. The proof above is analytic. The checks do not compute the benchmark or certify numerical quadrature.

For context on the benchmark and its optimality equations see Quartz, Shevchenko, De Sterck and Liu, [Optimal Transport, Signaling Structure and Global Bounds for Witsenhausen's Counterexample](https://arxiv.org/pdf/2612.29310). The [earlier precision argument](../WitsenhausenValueAndPolicies/WPrecision.md) treats efficient finite approximation. The point here is a direct entropy identity with an explicit prior and a quantitative remainder.

