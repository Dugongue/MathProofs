# An explicit capacity function and finite-length coding bounds for binary deletions

Let $p=1-d$ be the survival probability. All logs use bits, except $\ln$ and natural exponentials. Each of $n$ input bits survives independently with probability $p$. Neither terminal sees the mask. The output is the concatenation of surviving symbols. Messages are equiprobable. The capacity below is for vanishing average error.

## 1. The function

For a word $x$ of length $n$ and any word $y$ of length $k\le n$ let $e(x,y)$ count increasing embeddings of $y$ into $x$, with $e(x,\varnothing)=1$. Put $b_k=p^k(1-p)^{n-k}$. Starting all $u_0(x)=1$, make exactly $n$ passes, with $j=0,\ldots,n-1$,

$$
 r_j(y)=\sum_{|x|=n}e(x,y)u_j(x),\qquad
 u_{j+1}(x)=u_j(x)\prod_{y:e(x,y)>0}
 \left(\frac{e(x,y)}{r_j(y)}\right)^{b_{|y|}e(x,y)}.
$$

Use fresh initial data at each size. Define the elementary function

$$
 L_n(p)=\log\sum_{|x|=n}u_n(x).
$$

**Theorem.** For every $0<d<1$ the exact answer in series form is

$$
 \boxed{\displaystyle C_{\rm del}(d)
 =p+\sum_{j=1}^\infty
 \frac{L_{2^j}(p)-2L_{2^{j-1}}(p)}{2^j}.}
 \tag{1}
$$

The sum is absolutely and uniformly convergent. At **every** positive integer $n$, with $H_n$ the entropy of $\operatorname{Bin}(n,p)$,

$$
 L_n-H_n\le n C_{\rm del}(d)\le L_n+1. \tag{2}
$$

Thus the signed remainder after size $n=2^J$ belongs to $[-H_n/n,1/n]$. All terms use finite sums, products, quotients, powers and logarithms of explicit data. There is no maximization, equation to solve, derivative to evaluate, or unspecified choice of source in (1). The endpoints by continuity are $0$ at $p=0$ and $1$ at $p=1$.

The second result is a direct operational test of the same functions. It uses edit-distance smoothing on actual output strings, without segmenting the received word.

**Finite-length theorem.** Choose $\lambda\ge1$, $t>0$, $s>0$ and set

$$
 a=n\log\big((1+2^{-\lambda})(1+2^{1-\lambda})\big),\quad
 B=2n\lambda+n,\qquad
 \beta=\exp(-t^2/(2n\lambda^2))+2^{-s}.
$$

For any positive integer $M$ the following statements hold.

* If $\log M\le L_n-a-1-t-s-\log(B+1)$, there exists a length-$n$ code with $M$ messages and average error at most $\beta$.
* If $\log M\ge L_n+1+2a+t+s$, every length-$n$ code with $M$ messages has average success probability at most $\beta$.

Taking $\lambda=\log(2n)$, $s$ fixed and $t$ a fixed multiple of $\lambda\sqrt n$ gives

$$
 \log M^*(n,\varepsilon)=n C_{\rm del}(d)+O_\varepsilon(\sqrt n\log(2n))
$$

uniformly over the channel parameter for every fixed $0<\varepsilon<1$. Here $M^*$ is the largest message count at average error at most $\varepsilon$. Choose $\beta<\min(\varepsilon,1-\varepsilon)$, round the lower count down and use one message if the lower exponent is negative. For a fixed rate gap $\delta>0$ on either side of capacity, choose $\lambda$ constant large enough that $2a/n<\delta/4$ and $s=t=n\delta/4$. Equation (2) gives exponential error below capacity and exponential decay of success above it for all sufficiently large $n$. This includes a strong converse.

**Scope and antecedents.** The [Atlas question](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for the exact capacity function. Equation (1) is an explicit infinite expression. It is expensive to evaluate and gives no elementary closed form. The [survey of Cheraghchi and Ribeiro](https://arxiv.org/abs/1910.07199) discusses the problem. The information limit is due to Dobrushin, the block length bounds are related to [Fertonani and Duman](https://arxiv.org/abs/0810.0785), and the iteration is a form of Blahut–Arimoto. [Papailiopoulos](https://arxiv.org/abs/2609.19412) gives much more practical uniform numerical bounds. [Zhang and Yang](https://hexagonmath.org/pdf/2612.02064v1) already give an exact polynomial series with integer recurrence. Here we use one unconditioned channel and its last iterate. We claim no priority for a series solution. Neither the uniqueness argument nor the results of those papers are needed below.

## 2. A primal input and a converse distribution

Write $W_x(y)=e(x,y)b_{|y|}$ and let $I(P)$ be the mutual information for an input of law $P$. Normalize $u_j$ to $P_j$ and put $Q_j=P_j W$, $D_j(x)=D(W_x\Vert Q_j)$ where $D$ is relative entropy. Then

$$
 u_{j+1}(x)=P_j(x)2^{D_j(x)},\qquad Z_j=\sum_x u_{j+1}(x).
$$

Indeed $b_k$ cancels inside each ratio, and the exponents sum to one. Jensen and data processing give

$$
 I(P_j)\le\log Z_j
 = I(P_{j+1})+D(Q_{j+1}\Vert Q_j)-D(P_{j+1}\Vert P_j)
 \le I(P_{j+1}).
$$

The middle identity follows by taking the $P_{j+1}$ expectation of $\log(P_{j+1}/P_j)=D_j-\log Z_j$. In particular the normalizers increase weakly and $I(P_n)\ge\log Z_{n-1}=L_n$. Also $0\le L_n\le n$.

Let $Q$ be the normalized geometric mean of $Q_0,\ldots,Q_{n-1}$. The unnormalized mass is at most one by the arithmetic-geometric mean inequality. Thus for every $x$,

$$
 D(W_x\Vert Q)\le \frac1n\sum_{j<n}D_j(x)
 =\frac{\log(P_n(x)/P_0(x))+\sum_{j<n}\log Z_j}{n}\le 1+L_n.
$$

Averaging this over an arbitrary input law $P$ gives $I(P)+D(PW\Vert Q)\le L_n+1$.

## 3. Why these numbers give the operational value

Let $A_n$ denote the maximum mutual information for the length-$n$ experiment, attained by compactness. For any split into two input blocks, revealing the output split can only help. The two outputs are independent conditional on the input, so entropy subadditivity gives $A_{n+m}\le A_n+A_m$. Conversely, concatenating $k$ independent maximizing $n$-blocks and forgetting their output lengths loses at most $kH_n$ bits. Hence $A_{kn}\ge k(A_n-H_n)$. Writing $c=\inf_n A_n/n$, subadditivity gives $A_m/m\to c$ by division into full blocks and a bounded remainder. Sending $k$ to infinity gives

$$
 L_n-H_n\le A_n-H_n\le nc\le A_n\le L_n+1.
$$

The finite-length theorem proved next uses no identification of $c$ with capacity. Taking $\lambda=\log(2n)$ and $s=t=n^{2/3}$ gives $\beta\to0$ and both rate thresholds converge to $c$. This proves achievability at every rate below $c$ and the converse at every rate above $c$. One may also expurgate the worst half of the messages to obtain vanishing maximal error. Finally $L_1=p$, and the partial sums in (1) telescope to $L_n/n$ at dyadic $n$. The deviation from $c$ is at most $(1+\log(n+1))/n$. Summing the bounds at consecutive dyadic scales proves absolute uniform convergence. Each term extends continuously to the endpoints, since $p$ enters the recurrence through continuous exponents and all recursively computed bases stay positive. At $p=0,1$ direct substitution gives $L_n=0,n$ respectively.

## 4. Smoothing on the space of traces

Work on all words of lengths zero through $n$. Use insertion and deletion distance $\ell$, with each operation costing one. For any probability vector $R$ on those words put

$$
 R^+(y)=\max_z R(z)2^{-\lambda\ell(y,z)}.
$$

This is positive everywhere and dominates $R$. Its log changes by at most $\lambda$ per edit by the triangle inequality. Its total mass is at most $2^a$. Indeed, replace the maximum by a sum. For fixed $z$ every shortest edit can be performed by deleting $i$ symbols and inserting $j$ symbols, by preserving a longest common subsequence. There are at most $\binom ni$ deletion choices and $\binom nj 2^j$ choices for the inserted symbols and their positions in the final word. Summing these bounds against $2^{-\lambda(i+j)}$ gives $2^a$. The same log regularity and mass bound hold for convex combinations of such smoothed vectors, by summing their multiplicative inequalities.

Set $U_x=W_x^+$. For any positive denominator $V$ with this log regularity, changing a single mask bit changes the score $\log(U_x(Y)/V(Y))$ by at most $2\lambda$, for fixed $x$. The independent bounded differences inequality therefore bounds each one-sided deviation of size $t$ from its conditional mean by $\exp(-t^2/(2n\lambda^2))$. This follows also by exposing the mask successively. The conditional mean increments have conditional range of length at most $2\lambda$ by coupling the same remaining bits, so Hoeffding's lemma and exponential Markov give the bound.

### Converse

Take $V=Q^+$. Under $W_x$, the mean score is at most

$$
 D(W_x\Vert Q)+\mathbb E_{W_x}\log(U_x/W_x)
 \le L_n+1+a,
$$

using Jensen on the support of $W_x$. For a decoding region where the score is at most $L_n+1+a+t$, the true output probabilities are bounded by $2^{L_n+1+a+t}V(y)$. Summing over disjoint regions costs a further factor $2^a$. Therefore the average success probability is at most

$$
 \exp(-t^2/(2n\lambda^2))+2^{L_n+1+2a+t}/M.
$$

This proves the converse assertion. A randomized decoder obeys the same bound by weighting each output by its decoding probabilities. Randomized encoding cannot beat the best word for each message.

### Achievability

Use $P=P_n$ and $V=\sum_x P(x)U_x$. Write $S_x(y)=\log(U_x(y)/V(y))$ and $g(x)=\mathbb E_{W_x} S_x$. Then

$$
 \mathbb E_P g\ge I(P)-\mathbb E_{PW}\log(V/(PW))\ge L_n-a
$$

by $U_x\ge W_x$ and Jensen. Each $W_x$ puts at least $2^{-n}$ on some word, since there are only $2^n$ masks. Every pair of possible outputs is at edit distance at most $2n$. Hence every $U_x$ is at least $2^{-B}$ everywhere and at most one, so $g(x)\le B$.

Put $T=L_n-a-1$. Under the hypothesis for achievability $T>0$. The mass $\gamma$ of $G=\{x:g(x)\ge T\}$ is at least $1/(B+1)$ since $\mathbb E_P g\ge T+1$ and $\mathbb E_P g\le T+\gamma B$. Draw the codewords independently from $P$ conditioned on $G$. Accept a unique message scoring at least $T-t$ and declare error on ambiguity. The true score fails the test with probability at most the bounded differences tail. For each fixed received word $y$, the unconditioned expectation of $2^{S_x(y)}$ under $P$ equals one. A wrong codeword, independent of $y$, thus passes with probability at most $(B+1)2^{-T+t}$. The union bound proves the assertion for some deterministic code. For repeated words, keep one representative per distinct word, directing all previous decisions for the group to that representative. This preserves total success. Give all remaining messages unused input words without changing those decisions, possible since $M\le2^n$.

This proves the finite-length theorem. The edit envelope costs at most $a$ bits of log mass, which is bounded independently of $n$ when $\lambda=\log(2n)$. A raw likelihood ratio can have arbitrary jumps near an impossible trace. Smoothing both numerator and denominator is what allows the same bounded differences estimate in both directions.

## 5. The same iteration gives the optimizing source

For a stationary binary law $\mu$ let $J(\mu)$ be the limit of length-$k$ mutual information divided by $k$. The limit exists by subadditivity and is at most $c$. Concatenating independent $n$-blocks of law $P_n$ with a uniform random phase gives a stationary law of rate at least $(L_n-H_n)/n$. Indeed after conditioning on phase, the cost of revealing the lengths of the separated full blocks is at most $H_n$ each. The two partial ends and the phase cost a bounded number of bits at fixed $n$. This proves that the stationary supremum is $c$. It is attained by compactness and upper semicontinuity, since $J$ is the infimum of the normalized continuous finite information functions.

The [inverse proof](Inverse.md) and [finite-scale proof](Uniform.md) each imply a unique maximizing stationary law $\mu^*$. For a binary word $v$ of length $r$ define

$$
 h_n(v)=\frac{\sum_x u_n(x)\,\#\{i:x_{i+1}\cdots x_{i+r}=v,\ 0\le i\le n-r\}}
 {(n-r+1)\sum_xu_n(x)} .
$$

Then $\mu^*([v])=\lim_{n\to\infty}h_n(v)$. Indeed every subsequential limit of the stationary laws above attains $c$, and windows crossing a seam account for at most $(r-1)/n$. The convergence even has an explicit, though extremely large, modulus. Use the zero reward, $s=1$ and tolerance $\epsilon/2$ in the [finite-scale bound](Uniform.md), obtaining $L_*$. For all $n\ge r$ with

$$
 (1+\log(n+1))/n\le1/L_*,\qquad (r-1)/n\le\epsilon/2,
$$

the error is below $\epsilon$ on every $r$-word. This follows directly from (2) and the lower rate of the stationary laws. The same elementary terms therefore determine the operational value and every finite-dimensional distribution of its unique stationary input. Only the second conclusion depends on uniqueness.


## 6. An explicit penalty for atypical words in good codes

Here is a uniform version of the earlier local-statistics result. Two improvements follow by combining the proofs.

**Shorter tests.** In the [finite-scale theorem](Uniform.md) for binary inputs one may use the smaller of the stated $K$ and

$$
 K'=\left\lceil 2+p^{-3/\ln 2}\log(2^{r-1}/\epsilon)\right\rceil
$$

and then recompute the subsequent parameters. Indeed if two $r$-word probabilities differ by at least $\epsilon$, the metric of the [inverse theorem](Inverse.md) is at least $2^{1-r}\epsilon$. Their survivor distance is thus at least $2^{2-K'}$. The supremum in that metric is attained when positive since the length weights tend to zero. At an attaining length $k$ we have $k\le K'$ and some word probability differs by at least $2^{1-k}$ times total variation, by summing the absolute differences. This supplies exactly the test required in Section 1 of the finite-scale proof.

**An operational bound.** Fix $r$ and $0<\epsilon<1$, and take $L_*$ at tolerance $\epsilon/2$ and zero reward, with the optional improvement above. Let $n\ge r$ satisfy $(r-1)/n\le\epsilon/2$. For any deterministic code of size $M$, let $E$ be the event that some internal $r$-word frequency differs from its probability under $\mu^*$ by at least $\epsilon$. For every $\lambda\ge1$ and $t>0$, with $a$ from Section 1,

$$
 \Pr(E\ \text{and correct decoding})
 \le \exp(-t^2/(2n\lambda^2))
 +\frac{2^{r+1}}{M}2^{nc-n/L_*+H_n+2a+t}. \tag{3}
$$

To prove this, partition atypical messages according to the first witnessing word and sign in a fixed enumeration. For any input law supported on one such class, join independent blocks and take a uniform phase. The stationary law has the same signed discrepancy of at least $\epsilon/2$, because at most $(r-1)/n$ of the windows cross block boundaries. Its rate is below $c-1/L_*$ by the quantitative theorem and is at least $(I(P)-H_n)/n$. Thus even the maximum block information within that class is at most $nc-n/L_*+H_n$.

Take as reference the output law of a maximizing input restricted to the nonempty class. Every row in the class has divergence to that reference at most the class maximum. Indeed mixing in a new row of weight $h$ would give positive infinite right derivative of output entropy at zero if that row used a missing output. Otherwise the derivative of information is the row divergence minus current information, by direct differentiation. It cannot be positive. Apply Section 4 with this reference separately to each class. The exceptional tail is paid once per transmitted word. The low-score success mass sums to at most $2^{nc-n/L_*+H_n+2a+t}$ per class before division by $M$. There are at most $2^{r+1}$ classes. This proves (3).

In particular choose $\lambda$ so $2a/n\le1/(8L_*)$, take $t=n/(8L_*)$ and require $\log M\ge nc-n/(4L_*)$. Then the second term is at most $2^{r+1}(n+1)2^{-n/(2L_*)}$. The first term also decays exponentially at fixed $r,p,\epsilon$. The message fraction with atypical words is bounded by (3) plus the code's average error. These exponents are explicit and extremely small.

The finite checks and the exact enclosure procedure for rational $p$ are described in [the calculation guide](Checks.md).
