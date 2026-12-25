# Uniform sharp intervals by contraction and missing patterns

Let $\mathcal S$ be any finite union-closed family of $m\ge2$ distinct sets on a finite ground set. Write $L=\ln 2$, $a=\log_2 m$ and $p_k=1-2^{-1/k}$. Use natural units for entropy $H$, binary entropy $h$ and relative entropy $D$. We prove the following extension of [entropy stability](Entropy.md).

**Theorem.** There is a universal $c>0$ such that for every law on $\mathcal S$ with all element frequencies at most $p\in[0,1/2]$,

$$
H(X)\le a h(p)
$$

whenever **either** $p\le c/\sqrt a$ **or** $|p-p_k|\le c/(k\sqrt a)$ for some integer $k\ge2$. No separation from powers of two is required. In particular the first interval has order $1/\sqrt{\ln m}$. The theorem does not include a neighborhood approaching $1/2$ as $m$ grows.

The difficulty near a full cube is that its projection may omit patterns and may have multiple rows above one pattern. We control omissions by thinning a randomly chosen witness. We control multiplicities by adding independent noise and measuring how much information about the choice of a row survives union.

## 1. Stability data

It suffices to exclude any sequence of strict violations with $p>0$ and integers $k\ge2$ satisfying

$$
\sqrt a\, |k\ln(1/(1-p))-L|\longrightarrow0. \tag{1}
$$

Indeed if no constant works, let it decrease to zero along violations. For the second interval apply the mean value theorem. For the first choose the nearest integer to $L/\ln(1/(1-p))$, eventually at least two. Its rounding error in (1) is at most $\sqrt a\ln(1/(1-p))/2$.

Write $\nu_t$ for independent bits of bias $t$ in the dimension in use. Pass to a subsequence on which $p\to p_*\in[0,1-1/\sqrt2]$. We use $o(1)$ along this sequence. With $A=h((1-p)^k)$ we have $a(L-A)=o(1)$ by Taylor's theorem. Thus Sections 2–4 of [Entropy](Entropy.md), through its display (9), apply. In particular for a coordinate set $B$ of size $l$ obtained there, the projected word $U=X_B$ and the union $Y$ of $k$ independent samples satisfy

$$
l=a+o(1),\quad D(U\|\nu_p)=o(h(p)),\quad
D(Y_B\|\nu_{1/2})=o(1),\quad
D(Y\|\operatorname{Unif}(\mathcal S))=o(1). \tag{2}
$$

We identify variables and laws inside divergences. Also $l h(p)-H(U)=o(h(p))$ by the sum of deficits on the selected coordinates in (6) there. Thus every selected marginal has entropy at least $(1-o(1))h(p)$ uniformly. In particular if $p\to0$, all these probabilities are at least $p/2$ eventually, since $h(p/2)/h(p)\to1/2$.

Let $m_x$ be the number of rows projecting to $x$, and define

$$
d=\nu_{1/2}(m_x=0),\qquad e=\mathbb E_{\nu_{1/2}}(m_x-1)_+ .
$$

By (2), $d=o(1)$, and $1-d+e=m/2^l$ implies $e=o(1)$.

## 2. Two contraction estimates

Consider the binary channel taking a bit $x$ to its OR with an independent bit of probability $r=(1/2-p)/(1-p)$, so input bias $p$ gives output bias $1/2$. For any input vector $T$ and independent noise $W\sim\nu_r$,

$$
D(T\vee W\|\nu_{1/2})\le \eta D(T\|\nu_p),\qquad \eta=\frac L{\ln(1/p)}. \tag{3}
$$

Likewise thinning a vector of fair reference bits by retaining ones independently with probability $2p$ gives contraction from fair reference to $\nu_p$ by the factor $\eta'=-\ln(1-p)/L$.

For clarity, for an OR channel sending reference bias $b$ to $c>b$ put $s=(1-c)/(1-b)$. Subtract the output binary divergence at $1-s+sx$ from $\ln(1/c)/\ln(1/b)$ times the input binary divergence at $x$, using references $c,b$ respectively. The difference $F$ satisfies $F(b)=F'(b)=F(1)=0$, and

$$
x(1-x)F''(x)=\ln(1/c)/\ln(1/b)-\frac{sx}{1-s+sx}.
$$

This decreases strictly, so $F$ is convex then concave, with the transition after $b$ by the three equalities. Hence $F\ge0$. Complementing bits gives the thinning statement. For vectors, expand divergence by the chain rule against the product reference. Conditioning each output on the previous inputs as well as previous outputs can only increase the expected one-bit divergence, by convexity. Apply the scalar estimate conditionally and sum.

## 3. Missing patterns

Put $D_0=\{x:m_x=0\}$ and $d_p=\nu_p(D_0)$. We show that eventually

$$
d_p\ge 2\alpha d,\qquad \alpha=h(p)/L. \tag{4}
$$

First handle a possible missing empty pattern. The projected support need not contain the empty word. If it does not, the empty pattern has $\nu_p$-mass $(1-p)^l\ge 2^{-l}$. In fact its ratio to $2^{-l}$ tends to infinity whenever it is missing, because $d=o(1)$ forces $l\to\infty$ on those indices. Thus this one pattern supplies its own bound in (4).

For the other missing patterns let $D_1=D_0\setminus\{\varnothing\}$ and $d_1=\nu_{1/2}(D_1)$. Assume $d_1>0$. For each $v\in D_1$ choose a present coordinate $i$ such that every subpattern of $v$ containing $i$ is missing. Otherwise union of one subpattern in the projected family for each coordinate of $v$ would realize $v$. Partition $D_1$ by the chosen witness.

If $p_*>0$, take a uniform word in $D_1$ and thin it as in Section 2. Its witness is retained with probability $2p$, so the result belongs to $D_1$ with at least this probability. The binary event divergence bound gives

$$
2p\ln(1/\nu_p(D_1))-L\le\eta'\ln(1/d_1).
$$

Since $-\ln(1-p)<2pL$ on $0<p<1/2$ by strict convexity and endpoint comparison, $\nu_p(D_1)/d_1$ tends to infinity. This proves (4) in this case.

### Diffuse witnesses when p tends to zero

Let $f_i$ be the indicator that the chosen witness is $i$, and $\theta_i=\mathbb E_{\nu_{1/2}}f_i$. We first show $\max_i\theta_i\le p$ eventually. On coordinates other than $i$ define the increasing event $E_i$ that the pattern contains the other coordinates of some word of the projected family with bit $i$ on. Conditional on $U_i=1$ this event is certain. By the chain rule and (2),

$$
\frac p2\ln(1/\nu_p(E_i))\le D(U\|\nu_p)=o(h(p)).
$$

Consequently $\nu_p(E_i)\ge\sqrt p$ eventually, uniformly. By the thinning contraction applied to the complement at fair bias,

$$
\nu_p(E_i^c)\ge (\nu_{1/2}(E_i^c))^{\eta'}.
$$

Indeed, thin the fair law conditioned on the decreasing event $E_i^c$. The output remains there surely. Hence $\theta_i\le\nu_{1/2}(E_i^c)\le(1-\sqrt p)^{1/\eta'}\le p$ eventually.

Now let $V$ be fair and $T$ its thinning. Write $g_i(T_{-i})=\mathbb E[f_i(V)\mid T_{-i}]$. Since $f_i$ vanishes unless $V_i=1$,

$$
\mathbb E[f_i(V)\mid T]=
\left(1+\frac{T_i-p}{1-p}\right)g_i(T_{-i}).
$$

The sum of the left sides is at most one. In particular $\sum_i g_i\le2$ eventually. The nonnegative variable

$$
R=\sum_i(T_i/p)g_i
$$

has mean $d_1$ and vanishes off $D_1$, by the witness property and the joint thinning law. We claim $\mathbb E R^2\le C d_1$ for an absolute constant. This yields $\nu_p(D_1)\ge d_1/C$ by Cauchy–Schwarz, sufficient since $\alpha\to0$.

Here are details independent of the number of witnesses. Expand $f_i$ in the orthonormal basis of products of $2V_j-1$ under fair measure, with coefficients $\widehat f_i(S)$. In the analogous basis for $T$ with bits standardized as $\chi_j=(T_j-p)/\sqrt{p(1-p)}$, the coefficient of $g_i$ on $S$ is zero if $i\in S$, and otherwise $\rho^{|S|}\widehat f_i(S)$, $\rho=\sqrt{p/(1-p)}$. This follows by taking the conditional expectation in each independent pair, whose correlation is $\rho$. Thus by orthogonality,

$$
\left\|\sum_i\chi_i g_i\right\|_2^2
\le \sum_i\sum_{S\not\ni i} (|S|+1)\rho^{2|S|}\widehat f_i(S)^2
\le \sum_i\theta_i^2+C p\sum_i\theta_i\le C' p d_1 .
$$

Indeed a product on $S\cup\{i\}$ has at most $|S|+1$ possible contributors, and for positive degrees $(j+1)\rho^{2j}=O(p)$ uniformly as $p\to0$. Since $\mathbb E(\sum_i g_i)^2\le 2d_1$ and $R=\sum_i g_i+\rho^{-1}\sum_i\chi_i g_i$, the claim follows. This completes (4).

## 4. Multiple rows over one pattern

We show that eventually

$$
Z=\mathbb E_{\nu_p} m_x\mathbf1_{\{m_x\ge2\}}\le \alpha e/2. \tag{5}
$$

When $e=0$ there is nothing to show. Otherwise choose a pattern $T$ with distribution proportional to $m_x\mathbf1_{\{m_x\ge2\}}\nu_p(x)$, and a uniform row above it given $T$. Set $J=\mathbb E\ln m_T$. Then $D(T\|\nu_p)=J-\ln Z$.

We need a coupling of noise $W\sim\nu_r$ from (3) with a random row $R'$ such that for every coordinate $j$ of the original family

$$
\Pr(W=R'_B,\ j\notin R')\ge b,\qquad
b=\frac1{2(1-p)}-o(1). \tag{6}
$$

This coupling will be independent of $T$ and its uniform row. Here is its construction.

* If $k$ stays bounded (pass to a subsequence), use the union of $k-1$ independent samples as $R'$. Its projection is within total variation $o(1)$ of independent bits of bias $r'=1-(1-p)^{k-1}$ by (2) and data processing on the product samples.
* If $k\to\infty$ and $r'\le1/2$, use the same union. Apply the chain estimate (4) in [Entropy](Entropy.md) with $k-1$ copies, to the projected coordinates alone. Its range condition holds eventually since $(k-1)\ln(1/(1-p))\to L$. Dropping the gain term gives $H(R'_B)\ge h(r') H(U)/h(p)=(l-o(1))h(r')$ as a lower bound. The marginals are at most $r'\le1/2$, so divergence from $\nu_{r'}$ is $o(1)$.
* If $k\to\infty$ and $r'>1/2$, then $\sqrt l\,p=o(1)$ by (1), since $\ln(1/(1-p))<k\ln(1/(1-p))-L$. Use the union of $k$ samples, whose projection is close to fair by (2).

In the first two cases $\sqrt l\,|r'-r|=o(1)$ by (1), and in the last $\sqrt l\,|1/2-r|=o(1)$. The product reference laws are therefore within total variation $o(1)$ of $\nu_r$, by the binary divergence bound $D(x\|y)\le(x-y)^2/(y(1-y))$ and Pinsker's inequality. Couple the projections with mismatch probability $o(1)$ by taking their common mass first. Every coordinate is absent in the union with probability at least $(1-p)^{k-1}$ in the first two cases and $(1-p)^k$ in the last. This proves (6).

Put $V'=T\vee W$. On agreement in (6), adjoining $R'$ to the uniform row produces a member over $V'$. With $T,W,R'$ fixed on agreement the entropy of this union is at most $\ln m_{V'}$. It is at least the sum of the chain entropy increments of the uniform row given $T$ for the coordinates not in $R'$, because deleting conditioning can only increase these increments. Average and use (6) to obtain

$$
\mathbb E[\ln\max(1,m_{V'})]\ge b J.
$$

Also $\Pr(m_{V'}\ge2)\ge b$, since for each $T$ two rows differ at some coordinate and that difference survives on agreement when this coordinate is absent in $R'$.

Write $s=\Pr(m_{V'}\ge2)$. The variational inequality on the event of multiplicity at least two, whose total fair mass weighted by multiplicity is at most $2e$, gives

$$
D(V'\|\nu_{1/2})\ge bJ+s\ln(1/(2e))-h(s)
\ge bJ+b\ln(1/(2e))-L.
$$

Indeed condition on this event and compare with the law proportional to fair mass times multiplicity there, using nonnegativity of conditional divergence on its complement. Combining with (3) yields

$$
\eta\ln Z\le -(b-\eta)J-b\ln(1/(2e))+L .
$$

We have $\liminf(b-\eta)>0$, since $\ln(1/p)>2(1-p)L$ for $0<p<1/2$ by differentiation and equality at half, and $\eta\to0$ at zero. As $e\to0$ it follows that $Z/e\le\exp(-c_0\ln(1/e)/\eta)$ eventually for some fixed $c_0>0$. This is $o(\alpha)$ even when $p\to0$, since $1/\eta=\ln(1/p)/L$. This proves (5).

## 5. The final entropy comparison

Put the weight $\nu_p(x)$ on each row above $x$. Its total mass is at most $1-d_p+Z$. The relative entropy inequality against the normalized row weights gives

$$
H(X)\le l h(p)+\ln(1-d_p+Z)
\le l h(p)+\alpha(-2d+e/2).
$$

The first step uses the marginal caps on $B$ and the second uses (4)–(5). Since $d,e=o(1)$, we have $-2d+e/2\le\ln(1-d+e)$ eventually, including $d=e=0$, by the quadratic remainder at one. Hence

$$
H(X)\le l h(p)+\alpha\ln(m/2^l)=a h(p),
$$

contradicting a strict violation. This proves the theorem.
