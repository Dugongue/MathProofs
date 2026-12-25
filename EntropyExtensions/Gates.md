# Simultaneous entropy transport for increasing events

Write $H$ for entropy in nats, $h$ for binary entropy, $L=\ln 2$ and $D$ for relative entropy. A finite family $\mathcal B$ satisfies the sharp law if every random member $X$ with coordinate inclusion probabilities at most $p\le 1/2$ satisfies $H(X)\le h(p)\log_2|\mathcal B|$.

**Multiple activation theorem.** Take arbitrary finite union-closed input families $\mathcal B_i$ and output families $\mathcal T_j$, on pairwise disjoint ground sets, all containing the empty set and satisfying the sharp law. Choose any tuple of input members. Let $I_i$ indicate that input $i$ is nonempty. For each $j$ fix any increasing Boolean function $g_j$ of the full vector $I$. When $g_j(I)=1$, allow any choice from $\mathcal T_j$. Otherwise require the empty set there. Let $\mathcal S$ consist of all resulting unions. Then $\mathcal S$ is union-closed and satisfies the sharp law. The bound is strict at $0<p<1/2$ if at least one output of size greater than one has a nonconstant gate on the realizable inputs.

The inputs to different gates may overlap arbitrarily. For example, allow any subset of the vertices of a hypergraph. Allow one optional label per hyperedge when at least two of its vertices are present, and another when every vertex is present. Each label may itself be a set from a family as above. No independence hypothesis is imposed on the law on the rows. The theorem can be iterated with entire constructions as blocks.

## 1. A transport inequality independent of the set families

On the Boolean cube let $\mu_r$ be the product probability with bit probabilities $1-(1-r)^{a_i}$ for arbitrary real $a_i\ge1$. For $0<p<q<1$ put
$$
\kappa=\frac{\ln(1/p)}{\ln(1/q)},\qquad
\phi_{p,q}(s)=\frac{\kappa s}{1+(\kappa-1)s}.
$$

**Transport theorem.** For any probability $P$ on the cube there is one probability $Q$ on the same cube satisfying
$$
D(Q\|\mu_q)\le D(P\|\mu_p),\qquad Q(G)\ge\phi_{p,q}(P(G))
\quad\text{for every increasing event }G .
$$

Thus even for a dependent initial law we can multiply the odds of *all* increasing events by at least $\kappa$ while changing the reference measure. We first prove a differential estimate for an arbitrary finite list of increasing events $G_j$ with coefficients $v_j>0$. Discard impossible events. Put
$$
V(x)=\sum_j v_j\mathbf1_{G_j}(x),\qquad
Z(r)=\mathbb E_{\mu_r}e^V,\qquad
P_r(x)=\mu_r(x)e^{V(x)}/Z(r),\qquad s_j=P_r(G_j).
$$
The key estimate, with the coefficients held fixed during differentiation, is
$$
r\ln(1/r)\frac{d}{dr}\ln Z(r)\ \ge\ \sum_j v_j s_j(1-s_j). \tag{1}
$$

### From a derivative to intersections of events

For any increasing event with probability $f(r)$ under $\mu_r$,
$$
r\ln(1/r) f'(r)\ge f(r)\ln(1/f(r)). \tag{2}
$$
Indeed at independent bit parameters $\theta_i$ the entropy inequality for an indicator gives $\sum_i\theta_i\ln(1/\theta_i)\partial_{\theta_i} f\ge f\ln(1/f)$. To see this, the functional $\mathbb E[W\ln W]-(\mathbb E W)\ln(\mathbb E W)$ on nonnegative functions is bounded by the sum of expected one-coordinate functionals. Split off one coordinate by conditioning, then induct on the conditional average using convexity by the log-sum inequality. For an increasing indicator the one-coordinate functional is zero unless the bit is pivotal, which has probability $\partial_{\theta_i} f$. For $\theta=1-(1-r)^a$, $a\ge1$, we have $\theta\ln(1/\theta)\le r\ln(1/r)\theta'(r)$. On dividing by $(1-r)^a$ and setting $y=-\ln(1-r)$ this follows from $B(ay)\le aB(y)$ where $B(y)=(e^y-1)\ln(1/(1-e^{-y}))$. Indeed $B(0)=0$ by continuity and $B'(y)=\sum_{n\ge2}e^{-(n-1)y}/n$ decreases. This proves (2).

Fix $r$ and abbreviate $\mu=\mu_r$, $P=P_r$. For a set $A$ of indices write $F_A=\bigcap_{j\in A}G_j$, $c(A)=-\ln\mu(F_A)$ and $b_j=e^{v_j}-1$. The empty intersection is the whole cube. Every intersection has positive probability since it contains the top. Expansion gives
$$
Z=\sum_A\mu(F_A)\prod_{j\in A} b_j.
$$
Sample $X\sim P$, then independently mark each true event $G_j(X)$ with probability $\rho_j=1-e^{-v_j}$, giving a set $K$ of marks. Its probability of equaling $A$ is exactly the corresponding summand divided by $Z$, by cancellation of the unmarked factors. Hence (2) applied term by term bounds the left side of (1) below by $C=\mathbb E c(K)$.

### Two samples with complementary marking rules

Let $Y$ be an independent copy of $X$. With fresh coins mark its true events **only among those false on $X$**, with probabilities $\rho_j$, forming $J$. Write $W=K\cup J$. For increasing events under the product measure $\mu$, probabilities of intersections are at least the products of the probabilities. This follows by induction, conditioning on one bit and observing that the two conditional probabilities are increasing functions of that bit. Consequently $c(W)\le c(K)+c(J)$.

Write $\mathsf I$ for mutual information. Given $X$, the posterior law of $Y$ after observing $J$ is supported on $F_J$, so its divergence from $\mu$ is at least $c(J)$ by conditioning $\mu$ on $F_J$. Averaging and using independence of $X,Y$ yields
$$
\mathbb E c(W)\le C+D(P\|\mu)+\mathsf I(Y;J\mid X).
$$
Since $J$ can be recovered from $W,X$, we also have $\mathsf I(W;X,Y)\ge\mathsf I(Y;J\mid X)$. Apply the entropy variational inequality for the displayed sum for $Z$ using the law of $W$:
$$
\begin{aligned}
\ln Z
&\ge H(W)+\sum_j\Pr(j\in W)\ln b_j-\mathbb E c(W)\\
&\ge H(W\mid X,Y)+\sum_j\Pr(j\in W)\ln b_j-C-D(P\|\mu)\\
&=\sum_j (2s_j-s_j^2)v_j-C-D(P\|\mu).
\end{aligned}
$$
Indeed, given $X,Y$, each event true on at least one sample is tested exactly once with independent coins, and $h(\rho_j)+\rho_j\ln b_j=v_j$. But $\ln Z=\sum_j v_j s_j-D(P\|\mu)$ by the definition of $P$. Subtraction proves $C\ge\sum_j v_j s_j(1-s_j)$ and hence (1).

### Interpolating the odds

For arbitrary nonnegative $w_j$ and fixed $q$, abbreviate $\phi_r=\phi_{r,q}$ on $p\le r\le q$, using $\phi_q(s)=s$. Consider
$$
M(r)=\max_R\left\{\sum_j w_j\phi_r(R(G_j))-D(R\|\mu_r)\right\}.
$$
The maximum ranges over all laws on the finite cube. The optimizer is unique by strict concavity since $\phi_r$ is concave. It has full support by the infinite entropy slope at a missing atom, and varies continuously by compactness and uniqueness. At any interior $r$, write $s_j=R(G_j)$ at this optimizer. Differentiating in the probability vector under the sum constraint shows that $R$ is precisely the tilted law in (1) with $v_j=w_j\phi_r'(s_j)$, where the prime is the derivative in $s$. Zero coefficients may be discarded.

Differentiate the objective in $r$ holding $R$ fixed. This gives $M'(r)$ by bounding the difference quotient from the two optimizing laws and using continuity. The derivative from $-D$ equals $\mathbb E_R[\partial_r\ln\mu_r]$, which is the derivative of $\ln Z(r)$ with these $v_j$ held fixed. Direct differentiation gives
$$
\partial_r\phi_r(s)=-\frac{s(1-s)\phi_r'(s)}{r\ln(1/r)}.
$$
Therefore (1) gives $M'(r)\ge0$. Evaluating the endpoint maximum by relative entropy gives, for every initial law $P$,
$$
\sum_j w_j\phi_{p,q}(P(G_j)) -D(P\|\mu_p)
\le\ln\mathbb E_{\mu_q}\exp\left(\sum_j w_j\mathbf1_{G_j}\right). \tag{3}
$$

To obtain the simultaneous law $Q$, take the finite list of all nonempty increasing events and write $z_j=\phi_{p,q}(P(G_j))$. Minimize $D(Q\|\mu_q)$ subject to $Q(G_j)\ge z_j$. For any $B>0$ first penalize violations by adding $B\sum_j(z_j-Q(G_j))_+$ to the divergence. By compact convex minimax on the probability simplex and the box $[0,B]^m$ of multipliers, the penalized minimum is the maximum over that box of $\sum_j w_j z_j-\ln\mathbb E_{\mu_q}\exp(\sum_jw_j\mathbf1_{G_j})$. Here $m$ is the number of events, and the objective before minimizing is continuous, convex in $Q$ and affine in the multipliers. Inequality (3) bounds this minimum by $D(P\|\mu_p)$. A convergent subsequence of minimizers as $B\to\infty$ now gives the asserted feasible $Q$ with the claimed divergence bound.

## 2. Using the transport for many outputs

We first treat $1/4\le p<1/2$. Put $\alpha=h(p)/L$, $\phi=\phi_{p,1/2}$ and $\kappa=\ln(1/p)/L$. We need
$$
t(s)=\frac{s h(\min(1/2,p/s))}{h(p)}\le \phi(s),\qquad t(0)=0. \tag{4}
$$
The inequality is strict for $0<s<1$. For $s\ge2p$ set $x=p/s$. Equivalently we need $h(x)(1+(\kappa-1)p/x)\le\kappa h(p)$. Equality holds at $x=p$. The derivative in $x$ has the sign of
$$
\frac{x^2 h'(x)}{-\ln(1-x)}-(\kappa-1)p .
$$
The first term is decreasing on $[p,1/2]$, since $x/(-\ln(1-x))$ decreases and $xh'(x)$ is nonnegative and decreasing there by $\ln3<4/3$. At $x=p$ the sign is strictly negative by $h(p)<\kappa(-\ln(1-p))$. Indeed
$$
\frac{h(p)}{\ln p\,\ln(1-p)}
=\int_0^1(p^u+(1-p)^u)\,du<1/L
$$
by strict concavity and symmetry in $p$ and evaluation at $1/2$. For $s\le2p$ the ratio $t(s)/s$ is constant on positive arguments while $\phi(s)/s$ decreases, proving (4).

Discard singleton input families by fixing their indicators at zero. Let $a_i=\log_2|\mathcal B_i|$, $a=\sum_i a_i$, $w_j=\ln|\mathcal T_j|$. Under independent uniform choices in all input families the indicators have law $\mu_{1/2}$. Disjointness gives unique recovery of the inputs and outputs. Thus
$$
\ln|\mathcal S|=aL+\ln\mathbb E_{\mu_{1/2}}\exp\left(\sum_j w_jg_j\right). \tag{5}
$$

Now take an arbitrary law on $\mathcal S$ with marginals at most $p$. Let $P$ be its law on input indicators and write $s_j=P(g_j=1)$. We claim that the random input choices satisfy
$$
H(B_1,\ldots,B_k)\le a h(p)-D(P\|\mu_p). \tag{6}
$$
To prove this, put $\lambda=\ln((1-p)/p)$. On a sharp-law family of size $2^c$ any law of maximum marginal $v$ has entropy at most $c\ln(1+e^{-\lambda})+c\lambda v$, by tangency at $p$ below half and the support bound above half. For a law $R$ on its nonempty members with maximum marginal $u$, apply this to a mixture of $R$ of mass $d$ with the empty row of mass $1-d$. Maximizing $h(d)+d(H(R)-c\lambda u)$ over $d$ gives
$$
H(R)\le\ln((1+e^{-\lambda})^c-1)+c\lambda u .
$$
Condition on input $i$ being nonempty, of probability $d_i>0$. Its conditional maximum marginal is at most $p/d_i$. By the chain rule, subadditivity and discarding other indicators from the conditioning,
$$
H(B_1,\ldots,B_k)\le H(P)+\sum_i d_i\ln((1+e^{-\lambda})^{a_i}-1)+a\lambda p.
$$
The same estimate holds for zero $d_i$ by bounding the corresponding entropy contribution by zero. The logarithms are the log odds of the individual indicators under $\mu_p$, proving (6).

Given the inputs, the entropy of output $j$ is bounded, after averaging, by $s_j$ times its entropy conditional only on activation. Its marginals there are at most $p/s_j$ if activated with positive probability. The output sharp law or the support bound therefore gives at most $\alpha w_j t(s_j)$ for this contribution. Adding (6), then applying (4) and (3), gives
$$
\begin{aligned}
H(X)&\le a h(p)-D(P\|\mu_p)+\alpha\sum_j w_j t(s_j)\\
&\le a h(p)+\alpha\ln\mathbb E_{\mu_{1/2}}\exp\left(\sum_j w_jg_j\right)
-(1-\alpha)D(P\|\mu_p)\\
&\le \alpha\ln|\mathcal S|.
\end{aligned}
$$
If $P\ne\mu_p$ there is strictness. Otherwise a nonconstant gate with positive coefficient has $0<s_j<1$ so (4) gives strictness.

## 3. Small caps

The family $\mathcal S$ is union-closed: inputs and outputs are separately union-closed and an enabled gate remains enabled under enlargement of the indicator vector. Use [Sawin's two-sample entropy inequality, Theorem 2](https://arxiv.org/abs/2211.11504) in its small-marginal range. For $0<p<1/4$ and independent copies $X,X'$ of a random set with marginals at most $p$, it gives
$$
H(X\cup X')\ge \frac{h(2p-p^2)}{h(p)}H(X).
$$
For a direct proof, use the scalar replacement (2) in [Entropy](Entropy.md) with $k=2$ in each coordinate, conditioning on the two earlier input histories as in Section 3 there. For $x\ge 1-p\ge3/4$ and $b\ge x$ in that notation, $b^2>1-b$ and $b^2<b$, so the derivative formula in Section 2 gives $\psi(b)\ge\psi(1-p)$. Consequently $x\psi(b)\ge(1-p)\psi(1-p)=h(2p-p^2)/h(p)$, giving the stated factor on each entropy increment (zero increments are immediate).

The union stays in the family and has marginals at most $2p-p^2$. Repeatedly replace the cap by $2p-p^2$ while it is below $1/4$, taking independent copies of the current law each time. The caps reach $[1/4,7/16]$ in finitely many steps because the absence bound is squared. The ratio of entropy to binary entropy of the cap cannot decrease. Thus the result including strictness follows from Section 2. Caps zero and one half are immediate.

The increasing-event transport applies to arbitrary dependencies of the initial law. The application to families uses a full Cartesian product of available inputs and a full product of allowed outputs for each input. General union-closed families need not have this form.

## 4. Optimality of the universal odds multiplier

Even if only one event is requested, the constant $\kappa=\ln(1/p)/\ln(1/q)$ of Section 1 cannot be increased uniformly in the dimension. Take all dimensions $a_i=1$ and let $G$ require all $n$ bits to be one. Fix $0<s<1$ and form $P$ from $\mu_p$ by giving $G$ probability $s$ and preserving both conditional laws. Then

$$
D(P\|\mu_p)=s n\ln(1/p)-h(s)-(1-s)\ln(1-p^n).
$$

For any candidate $Q$ with $Q(G)=t$, grouping according to this event gives $D(Q\|\mu_q)\ge t n\ln(1/q)-\ln2$. If an odds multiplier $K$ worked in every dimension with no increase in divergence, we would have $t\ge Ks/(1+(K-1)s)$, so on dividing by $n$ and passing to the limit,

$$
\frac{K}{1+(K-1)s}\le\frac{\ln(1/p)}{\ln(1/q)}.
$$

Now send $s$ to zero. This proves optimality of the dimension-independent multiplier, without asserting pointwise optimality at fixed event probability.
