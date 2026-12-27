# Stationary branch entropy and fixed-error scaling for the binary polar kernel

## Statement

Consider binary-input memoryless symmetric (BMS) channels, allowing general mixtures of binary symmetric channels with the mixture index revealed. Write $W^-$ and $W^+$ for the two transforms of Arıkan's original kernel. Use successive cancellation (SC) with the usual synthetic-channel likelihoods, uniform information bits and independent fair tie breaking. Define
$$
 G_n(W,\epsilon)=I(W)-\max\{R : \text{a length }2^n\text{ polar code on }W
 \text{ has SC block error at most }\epsilon\}.
$$
Only the information set and frozen bits are varied. All logarithms use base two.

Let $K$ be any nonempty closed forward-invariant family in the channel space defined below, containing a channel of capacity strictly between zero and one. This includes all BMS channels and, separately, all binary erasure channels. Consider probability measures $\nu$ on pairs $(W,B)$ with $W\in K$, $B\in\{-,+\}$, satisfying
$$
 0<I(W)<1\quad\text{almost surely},\qquad
 \operatorname{law}(W^B)=\operatorname{law}(W).
$$
These measures control the choice of branch solely for the variational calculation. The actual polar transform uses both branches.

**Theorem.** The following maximum exists and is strictly between zero and one.
$$
 h_K=\max_{\nu} H_\nu(B\mid W).
$$
There is an absolute $\epsilon_0>0$ such that for every fixed $0<\epsilon\le\epsilon_0$,
$$
 \lim_{n\to\infty}\frac1n\log\sup_{W\in K}G_n(W,\epsilon)=h_K-1.
$$
The same limit holds **without the supremum** for almost every fixed channel under the channel marginal of any maximizing law. Thus the worst-channel logarithmic exponent is exactly $1/(1-h_K)$, attained by fixed channels. This is a variational characterization, with no numerical evaluation assumed.

For every nontrivial fixed $W$ a further conclusion is
$$
 \log G_n(W,\epsilon)=\log\mathbb E_W[I(W_n)(1-I(W_n))]+O_\epsilon(\log(n+2))
$$
for all sufficiently large $n$ depending on $W$, with independent fair branches in $W_n$. In particular the two sequences have the same upper and lower logarithmic rates even when convergence is unknown.

This treats a worst-channel logarithmic formulation. The theorem leaves open whether each individual nontrivial BMS channel has the same rate, a constant-factor power law, larger target errors, and the evaluation of the entropy maximum. Background includes [Arıkan's construction](https://arxiv.org/abs/0807.3917), [finite-length scaling](https://arxiv.org/abs/1304.4778), [unified scaling](https://arxiv.org/abs/1501.02444) and [Sub-4.7 Scaling Exponent of Polar Codes](https://arxiv.org/abs/2204.11683).

## A common comparison of both ends

Represent $W$ by the law of the reliability $D\in[0,1]$ of the revealed binary symmetric component, whose crossover is $(1-D)/2$. Equivalently use the absolute posterior bias under uniform input. These laws form a compact metrizable space for weak convergence. Put
$$
 Z=\mathbb E\sqrt{1-D^2},\qquad
 I=\mathbb E[1-h_2((1-D)/2)],\qquad m=I(1-I),
$$
where $h_2$ denotes binary entropy. With independent copies $d,e$ of the reliability, the minus reliability is $de$. The plus reliability takes the values $(d+e)/(1+de)$ and $|d-e|/(1-de)$ with probabilities $(1+de)/2$ and $(1-de)/2$. This follows by conditioning on agreement of the two noise observations after the first bit is known. The zero-weight branch at $de=1$ is omitted. Both maps are continuous on laws, since integration of a continuous test gives a continuous bounded integrand even at that corner.

Write $Lf(W)=(f(W^-)+f(W^+))/2$. By the chain rule $LI=I$. Expansion of the binary entropy gives
$$
 I=\sum_{j\ge1} c_j a_j,\quad I^-=\sum_{j\ge1}c_j a_j^2,\qquad
 a_j=\mathbb E D^{2j},\quad c_j=\frac{1}{(\ln 2)2j(2j-1)} .
$$
The $c_j$ sum to one. Thus $I^2\le I^-\le I$, with the last inequality strict on nontrivial channels. In particular
$$
 Lm=m-(I-I^-)^2\ge m-m^2\ge \tfrac34 m. \tag{1}
$$

We use $Z^+=Z^2$ and $Z\sqrt{2-Z^2}\le Z^-\le 2Z-Z^2$. Indeed with $x=\sqrt{1-d^2},y=\sqrt{1-e^2}$ the minus integrand is $\sqrt{x^2+y^2-x^2y^2}$, separately convex and at most $x+y-xy$. The plus identity follows directly from the two probabilities above. We also use $1-I\le Z$ and $I\le2(1-Z)$, by the elementary binary entropy bound $h_2(p)\le2\sqrt{p(1-p)}$ and $I\le a_1$.

Set
$$
 f(W)=\frac{\sqrt{1-Z}}{(1+\log(1/Z))^2},
$$
with value zero at both endpoints. Then $m\le C f$ for some absolute $C$, by the preceding bounds. The ratios $r_b=f(W^b)/(2 f(W))$ extend continuously to the two trivial channels. In the order $(-,+)$ their limiting pairs are
$$
 (1/2,1/8)\quad (Z\to0),\qquad
 (0,1/\sqrt2)\quad (Z\to1).
$$
In particular choose $1/\sqrt2<q<3/4$. Compactness off the ends gives a finite $A$ with $Lf\le q f+A m$. Put $F_n=L^nf$ and $M_n=L^nm$. Iteration and (1) give
$$
 M_n\le C F_n,\qquad
 F_n\le q^n f+\frac{A}{3/4-q} M_n . \tag{2}
$$
Indeed each earlier $M_j$ is at most $(3/4)^{j-n}M_n$. For every fixed nontrivial $W$, eventually $F_n\le C_1 M_n$ with $C_1=1+A/(3/4-q)$, since $M_n\ge (3/4)^n m(W)$.

## Relating the gap to an actual block-error constraint

Under SC, the block error for an information set is the probability of the union over its positions of genie-aided errors, in which each decision is given the true past. This follows by considering the first wrong decision, using the same tie coins. By BMS symmetry each such event has probability $p=\mathbb E[(1-D)/2]$ for its synthetic channel. In detail, adding any binary shift to the input bits translates the transmitted word by its encoded shift and permutes the outputs by channel symmetry. In the synthetic likelihood all future bits are summed over, so the shift permutes these terms and translates the past and the decision accordingly. This makes the genie error probability independent of the transmitted vector, including frozen choices. Applying the bit-channel formula for fully uniform bits therefore suffices. We have $2p\le Z\le2\sqrt{p(1-p)}$ by direct comparison and concavity.

Take all positions with $Z\le\epsilon\,2^{-n}$. The union bound gives feasibility. Capacity conservation implies
$$
 G_n\le \mathbb E[I(W_n)\mathbf1_{\{Z(W_n)>\epsilon 2^{-n}\}}]
 \le 2(1+n+\log(1/\epsilon))^2 F_n. \tag{3}
$$
Conversely every selected channel of a feasible code has $p\le\epsilon$, hence $Z\le2\sqrt\epsilon$. At an unselected position the gap contribution $I$ dominates $m$. At a selected position it is $I-1\ge m-2(1-I)$. Since $1-I\le Z$, this gives
$$
 G_n\ge M_n-2\eta(\epsilon)F_n,\qquad
 \eta(\epsilon)=\sup_{0<z\le2\sqrt\epsilon}\frac{z(1+\log(1/z))^2}{\sqrt{1-z}}.
$$
Choose $\epsilon_0<1/4$ so small that $2\eta(\epsilon_0) C_1\le1/2$. By (2), $G_n\ge M_n/2\ge F_n/(2C_1)$ eventually at each fixed nontrivial channel. Together with (3) this proves the fixed-channel comparison.

## Stationary optimization

Define the continuous positive transfer operator on $K$ by
$$
 Pg(W)=\sum_b r_b(W)g(W^b),\qquad
 \lambda=\inf_{n\ge1}\|P^n1\|_\infty^{1/n}.
$$
Here positive means preserving nonnegativity. The infimum equals the limit by submultiplicativity. At nontrivial channels $P^n1=F_n/f$. Thus $\lambda\ge3/4$ by (1) and (2). For the moment allow stationary laws to charge the endpoints and define
$$
 J(\nu)=H_\nu(B\mid W)+\int\log r_b(W)\,d\nu(W,b)
$$
with $\log0=-\infty$. We prove $\max J=\log\lambda$.

For a fixed starting state $w$ and any probability $Q$ on length-$n$ paths of branches, write $w_i$ for the state before branch $b_i$ and use $0\le i<n$. The finite log-sum inequality gives
$$
 \log P^n1(w)\ge H(Q)+\mathbb E_Q\sum_{i=0}^{n-1}\log r_{b_i}(w_i),
$$
with equality for probabilities proportional to the products of weights. For stationary $\nu$, choose the Markov rule given by its conditional branch probabilities. Average over the initial state under its marginal. The chain rule gives $nJ(\nu)$ on the right, proving $J(\nu)\le\log\lambda$ on taking the limit.

Conversely choose a maximizing starting state for $P^n1$ and use the equality law on paths. Let $\nu_n$ be the average of the $n$ pair laws. Then $H(Q)/n\le H_{\nu_n}(B\mid W)$, since the past determines the state and forgetting the time index can only increase conditional entropy. Hence $J(\nu_n)\ge n^{-1}\log\|P^n1\|_\infty$ with the same formula for $J$ on arbitrary laws. Any weak subsequential limit is stationary by telescoping expectations of continuous functions of the state. The integral term is upper semicontinuous by decreasing truncation. So is conditional entropy, since it is the infimum of
$$
 -\int\log p_b(W)\,d\nu
$$
over strictly positive continuous probability vectors $p$. For the latter identity first smooth the conditional probabilities by mixing in a small uniform mass, then approximate in marginal $L^1$ by continuous functions clipped away from zero and one. This proves attainment and the reverse inequality.

At either endpoint the best $J$ is the logarithm of the sum of the limiting weights, strictly below $\log(3/4)$. The two endpoints and the interior are separately invariant under the transforms, so any stationary law decomposes by these three sets and $J$ averages the corresponding values. A maximizer therefore gives both endpoints mass zero.

In the interior $\log r_B(W)=-1+\log f(W^B)-\log f(W)$. The difference has expectation zero even without assuming integrability of $\log f$. Indeed its positive part is bounded by continuity of the ratios on the compact space. Truncate both log terms below at $-L$. The truncated difference has mean zero by stationarity, and its positive and negative parts increase separately to their respective limits. Thus $J=H_\nu(B\mid W)-1$ for all interior stationary laws. This gives $h_K=1+\log\lambda>0$. Equality $h_K=1$ would force conditionally fair branches, impossible by the strict decrease of $m$ in expectation in (1) and stationarity.

## Fixed channels attaining the maximum

For a maximizing law let $\pi$ be its marginal, $p_b$ its conditional probabilities and $Tg(w)=\sum_b p_b(w)g(w^b)$. Set
$$
 a(w)=\sum_b p_b(w)\log\frac{r_b(w)}{p_b(w)}
$$
with zero contribution from zero probabilities. This function is integrable by the preceding argument. The finite path inequality applied to this Markov rule from each starting state gives, for $\pi$-almost every $w$,
$$
 \frac1n\log P^n1(w)\ \ge\ \frac1n\sum_{i=0}^{n-1}T^ia(w).
$$
The right side converges almost surely by the pointwise ergodic theorem for positive contractions on $L^1$ and $L^\infty$ (Dunford–Schwartz), applicable since $\pi T=\pi$. Its limit has integral $\int a\,d\pi=\log\lambda$. Indeed the averages are uniformly integrable by approximating $a$ in $L^1$ by bounded functions and using both contractions. The left side has upper limit at most $\log\lambda$ everywhere. Thus the right limit must be $\log\lambda$ almost surely, forcing convergence on the left as well.

Since $f(w)>0$ almost surely, $F_n(w)$ has this logarithmic rate. The block-error comparison transfers it to $G_n$. Taking any one such channel gives the required lower bound for the supremum. Its upper bound follows uniformly from (3) and $F_n\le \|f\|_\infty\|P^n1\|_\infty$, proving the theorem.

The variational constraint retains the **joint** law of a parent and its chosen branch. In particular one cannot optimize a branch transition separately at each depth using only a scalar interval for $Z^-$, since the resulting transitions may fail to preserve a common law on channels. The formula gives two directions for bounds. Each admissible interior stationary law supplies a lower bound on $h_K$ and every finite iterate supplies the upper bound $1+n^{-1}\log\|P^n1\|_\infty$. Finding sharp matching certificates remains open here.
