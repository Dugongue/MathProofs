# The sharp entropy law under an arbitrary increasing activation rule

Use natural logarithms, write $L=\log 2$ and let $h$ denote binary entropy. Say a finite nonempty family $\mathcal B$ satisfies the sharp law if for every $0\le p\le1/2$ and every random member $X$ whose coordinate inclusion probabilities are at most $p$,
$$
H(X)\le (\log_2|\mathcal B|)h(p).
$$

**Theorem.** Let $\mathcal B_1,\ldots,\mathcal B_k,\mathcal T$ be union-closed families on disjoint finite ground sets, each containing the empty set and satisfying the sharp law. Take any increasing Boolean function $g$ on $k$ bits. Choose arbitrary $B_i\in\mathcal B_i$, and put $I_i=\mathbf1_{\{B_i\ne\varnothing\}}$. Allow a choice $T\in\mathcal T$ if $g(I)=1$, and require $T=\varnothing$ otherwise. The family $\mathcal S$ of all resulting unions
$$
B_1\cup\cdots\cup B_k\cup T
$$
is union-closed and satisfies the sharp law. If $g$ takes both values on realizable inputs and $|\mathcal T|>1$, the bound is strict for $0<p<1/2$.

Union closure follows because adding sets cannot turn an enabled choice off. The theorem may be iterated at any depth. It imposes no independence assumptions on the law being bounded. With two-set input families the activation rule may be any monotone formula on the original coordinates, including formulas with repeated variables. With just one input and the identity rule it gives the family consisting of the empty set and all pairs of a nonempty input word and an arbitrary output word.

## An entropy deficit for the input

Discard singleton input families, fixing their bits at zero. Write $a_i=\log_2|\mathcal B_i|\ge1$, $a=\sum_i a_i$, $b=\log_2|\mathcal T|$. We may assume $g$ nonconstant on the remaining cube, since otherwise the conclusion is just subadditivity for products. Take $0<p<1/2$, the endpoints being trivial. For a random member of $\mathcal S$ satisfying the marginal caps, define $s=\Pr(g(I)=1)$.

Let $\mu_r$ be the product law with bit probabilities $q_i(r)=1-(1-r)^{a_i}$, and set
$$
f(r)=\mu_r(g=1),\qquad z=f(p),\qquad u=f(1/2).
$$
Then $0<z<u<1$ and
$$
\log|\mathcal S|=aL+\log(1-u+u e^{bL}). \tag{1}
$$
Indeed the uniform product of the input families gives the indicator law $\mu_{1/2}$.

Use $D$ for relative entropy, also writing $D(s\|z)$ for the binary version. We claim
$$
H(B_1,\ldots,B_k)\le a h(p)-D(s\|z). \tag{2}
$$

Put $\lambda=\log((1-p)/p)$. On a family of size $2^c$ satisfying the sharp law, any law $P$ with maximum frequency $v$ satisfies
$$
H(P)\le c\log(1+e^{-\lambda})+c\lambda v.
$$
This follows from the tangent to $h$ at $p$ for $v\le1/2$ and the support bound for $v>1/2$. For a law $Q$ supported on nonempty members, apply this to $(1-w)\delta_{\varnothing}+wQ$ for every $0\le w\le1$. Maximizing $h(w)+w(H(Q)-c\lambda v_Q)$ in $w$, with $v_Q$ the maximum frequency under $Q$, gives
$$
H(Q)\le\log((1+e^{-\lambda})^c-1)+c\lambda v_Q.
$$
For $d_i=\Pr(I_i=1)>0$ the conditional maximum frequency given $I_i=1$ is at most $p/d_i$. The entropy chain rule and discarding extra conditioning thus give
$$
H(B_1,\ldots,B_k)\le H(I)+\sum_i d_i\log((1+e^{-\lambda})^{a_i}-1)+a\lambda p.
$$
This remains valid if some $d_i=0$. Since $(1+e^{-\lambda})^{a_i}-1=q_i(p)/(1-q_i(p))$, the right side equals $a h(p)-D(\mathcal L(I)\|\mu_p)$. Grouping by $g$ and applying the log-sum inequality proves (2).

## Odds growth for the activation event

Write $\ell(x)=\log(x/(1-x))$. We have
$$
\ell(u)-\ell(z)\ge\log((1-p)/p). \tag{3}
$$
Indeed let $J_i$ be the probability, under $\mu_r$ on the other bits, that toggling bit $i$ changes $g$. Differentiating its multilinear expectation and using monotonicity gives $f'(r)=\sum_i q_i'(r)J_i$. The product variance inequality gives
$$
f(r)(1-f(r))\le\sum_i q_i(r)(1-q_i(r))J_i\le r(1-r) f'(r).
$$
For the first step, the variance of a function of independent variables is bounded by the sum of its expected one-variable variances. This follows by splitting off one variable using total variance and iterating, since averaging over that variable before taking another variance can only decrease the result by Jensen's inequality. Each pivotal bit contributes its Bernoulli variance. For the second step use $q_i(r)\le a_i r$ by convexity of $(1-r)^{a_i}$. Integration of $(\ell\circ f)'(r)\ge1/(r(1-r))$ proves (3).

## Entropy cost of the activated choice

Write $\alpha=h(p)/L$ and define
$$
t(s)=\frac{s h(\min\{1/2,p/s\})}{h(p)},\qquad t(0)=0 .
$$
This function increases continuously from zero to one. It satisfies $\alpha t'(s)\le1$ since its derivative is $1/\alpha$ up to $2p$ and $-\log(1-p/s)/h(p)$ thereafter. Moreover
$$
\ell(t(s))-\ell(s)<\log((1-p)/p)\qquad(0<s<1). \tag{4}
$$
For $s\ge2p$ set $x=p/s$. After exponentiating and clearing the positive denominators, (4) says
$$
\frac{(x+1-2p)h(x)}{x}<\frac{(1-p)h(p)}p .
$$
The left side at $x=p$ is the right side. Its derivative multiplied by $x^2$ equals
$$
x^2\log((1-x)/x)+(1-2p)\log(1-x)<0
\qquad(p\le x\le1/2),
$$
because $\log((1-x)/x)\le(1-2x)/x$ by $\log y\le y-1$, and $\log(1-x)<-x$. For $s\le2p$ the ratio of the odds is $(1-s)/(\alpha-s)$, increasing since $\alpha<1$, so the already proved endpoint suffices.

Combining (3) and (4) gives $t(z)<u$. For $t(s)>u$ we have $s>z$ and
$$
\frac{d}{ds}\big[\alpha D(t(s)\|u)\big]
=\alpha t'(s)(\ell(t(s))-\ell(u))
<\ell(s)-\ell(z)=\frac{d}{ds}D(s\|z).
$$
Starting at the unique point $t(s)=u$ gives $D(s\|z)>\alpha D(t(s)\|u)$ for $t(s)\ge u$, including $s=1$ by continuity and the positive initial gap. For every $v\ge0$ we conclude
$$
D(s\|z)\ge\alpha\big[v t(s)-\log(1-u+u e^v)\big]. \tag{5}
$$
For $t(s)\ge u$ this follows from the binary relative entropy bound against the exponentially tilted Bernoulli law. For $t(s)<u$ the bracket is nonpositive by $\log(1-u+u e^v)\ge uv$. In both cases (5) is strict if $v>0$.

Finally $T$ is empty off the activation event. Conditional on activation its coordinate probabilities are at most $p/s$ when $s>0$. The sharp law on $\mathcal T$ or the support bound gives
$$
H(T\mid B_1,\ldots,B_k)\le b h(p)t(s)
$$
also at $s=0$. Adding (2) and applying (5) with $v=bL$ bounds the total entropy by
$$
a h(p)+\alpha\log(1-u+u e^{bL})=\alpha\log|\mathcal S|
$$
by (1), with strictness as asserted. $\square$
