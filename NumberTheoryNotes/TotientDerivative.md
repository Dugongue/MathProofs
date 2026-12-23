# A logarithmic covering bound for the totient distribution

Write $\mu$ for the limiting probability law of $\varphi(n)/n$, and $F$ for its continuous distribution function. [Erdős problem 50](https://www.erdosproblems.com/50) asks whether $F$ can have a positive finite derivative anywhere. The following bounds restrict the size of the exceptional set and give a pointwise exclusion test. They leave open whether the exceptional set is empty.

## Statements

Let $B(x,r)=(x-r,x+r)$. For $C,r_0>0$ set

$$
E(C,r_0)=\{x\in[0,1]:\mu(B(x,r))\le Cr\text{ for all }0<r<r_0\}.
$$

**Theorem 1.** For all sufficiently small $h>0$,

$$
\mu\{y : \operatorname{dist}(y,E(C,r_0))<h\}
\ll_{C,r_0}\frac1{\log(1/h)}.
$$

Consequently, on imposing the additional bounds $\mu(B(x,r))\ge cr$ for all $0<r<r_0$ with fixed $c>0$, the resulting set can be covered by $O_{c,C,r_0}(1/(h\log(1/h)))$ intervals of length $2h$. In particular the points with finite positive derivative form a set of $\sigma$-finite Hausdorff measure for the gauge $h\log(1/h)$.

**Corollary.** For any $0<\epsilon<1$, outside a set of Hausdorff measure zero for the gauge $h(\log(1/h))^{1-\epsilon}$, either $F'(x)=0$ or the upper symmetric density of $\mu$ is infinite. This also treats points where the derivative might fail to exist.

**Theorem 2.** If $x$ admits infinitely many distinct squarefree $m\ge 2$ satisfying

$$
\left|x-\frac{\varphi(m)}m\right|\le\frac{C}{m\log m}
$$

for a fixed $C$, then $F$ has no finite derivative at $x$. If the normalized error $m\log m\,|x-\varphi(m)/m|$ tends to zero along a subsequence, the upper symmetric density is infinite.

## The random product

Use independent Bernoulli variables $X_p$ with $\mathbb P(X_p=1)=1/p$ indexed by primes. The law in question is that of

$$
Y=\prod_p (1-1/p)^{X_p}.
$$

Indeed the finite products have the required limiting laws by the Chinese remainder theorem. The mean error from primes above $z$ is bounded by $\sum_{p>z}p^{-2}$ both in the model and for uniform integers up to any bound, by the elementary product inequality and $\lfloor N/p\rfloor/N\le 1/p$. This proves the identification by truncation. For background on Schoenberg's theorem see [Kowalski](https://people.math.ethz.ch/~kowalski/probabilistic-number-theory.pdf). The product is positive almost surely since $\sum X_p/p$ has finite expectation.

For integers $j\ge1$ define

$$
Y_j=\prod_{p\le e^j}(1-1/p)^{X_p},
\quad L_j=\sum_{p\le e^j}X_p\log p,
\quad R_j=e^j\sum_{p>e^j}X_p/p.
$$

We have $0\le Y_j-Y\le e^{-j}R_j$ and $\mathbb E R_j\le 2$. The probability of any specified prefix of choices is

$$
\prod_{p\le e^j}(1-1/p)
\prod_{\substack{p\le e^j\\X_p=1}}\frac1{p-1}
\gg e^{-L_j}/j.
$$

Here we use Mertens' product theorem. Independently of the prefix there is probability at least $1/2$ that $R_j\le4$. Thus the interval $[Y_j-4e^{-j},Y_j]$ has $\mu$-mass at least a constant times $e^{-L_j}/j$.

By Mertens' first theorem $m_j=\mathbb E L_j=j+O(1)$. Write $N_i$ for the number of selected primes in $(e^i,e^{i+1}]$. Then $\mathbb E N_i\le(m_{i+1}-m_i)/i\ll1/i$. The $N_i$ are independent and $\mathbb E e^{N_i}\le\exp((e-1)\mathbb E N_i)\ll1$.

## A survival estimate

For any fixed $D\ge0$ put

$$
W_j=L_j-m_j+3\log j+D.
$$

Given all choices up to $e^m$, where $m$ is a sufficiently large integer, we claim

$$
\mathbb P(W_j\ge0\text{ for }m\le j\le T\mid X_p,\ p\le e^m)
\ll \frac{1+\max(W_m,0)}{T}
\qquad(T\ge 2m).
\tag{1}
$$

To prove this, take $W_m\ge0$, as otherwise the event is empty. All probabilities and expectations below are conditional on the initial prefix. Let $P_j$ denote the probability of survival through $j$, and $H_j$ the expectation of $W_j$ times the indicator of survival through $j$. A first crossing below zero has overshoot bounded by an absolute constant because $L_j$ is nondecreasing and $m_{j+1}-m_j=O(1)$. Stopping $L_i-m_i$ at that crossing or $2j$, starting at $j$ on the surviving paths, gives

$$
H_{2j}\le H_j+C_1 P_j .
$$

Indeed this martingale has zero expected change up to the bounded stopping time, the added logarithmic term increases by at most $3\log 2$, and discarding the negative terminal values costs at most the overshoot bound per surviving path.

We also have

$$
P_{2j}\le C_2(H_j+P_j)/j.
$$

For a surviving prefix at $j$, in the absence of new primes through $j+l$ with $1\le l\le j$, the value of $W_{j+l}$ is at most $W_j-l+C_3$, by $m_i=i+O(1)$. Take $l=\lfloor W_j+C_3\rfloor+1$ with $C_3\ge1$. If $l\le j$, survival requires a selected prime in these $l$ blocks, of conditional probability $O(l/j)$. If $l>j$ the same upper bound follows trivially. Averaging proves the inequality.

For $A\ge\max(1,C_1)$ put $U_j=H_j+A P_j$. Then $U_{2j}\le(1+AC_2/j)U_j$. Iteration along $m,2m,4m,\ldots$ costs a bounded factor since the reciprocals sum to $2/m$. Applying the bound for $P_{2j}$ at the last doubling before $T$ proves (1).

## From local mass to survival

Suppose $Y$ is within $e^{-T}$ of some $x\in E(C,r_0)$. For every $j_0\le j\le T$ with $R_j\le j^2$, the prefix interval above is contained in $B(x,(6+j^2)e^{-j})$. Choose $j_0$ large enough in terms of $r_0$ that these radii are below $r_0$. Comparing the lower and upper mass bounds gives

$$
e^{-L_j}/j\ll C(6+j^2)e^{-j}.
$$

Hence $W_j\ge0$ for a suitable fixed $D$ depending on $C$. We can enlarge $j_0$ to meet (1).

It is important that the exceptions $R_j>j^2$ depend on future primes. To localize them, note that

$$
R_j\le\sum_{i\ge j}e^{-(i-j)}N_i .
$$

If $R_j>j^2$, then some $i\ge j$ satisfies $N_i>c_0j^2e^{(i-j)/2}$, where $c_0=(1-e^{-1/2})/2$. Denote this last event by $B_{ji}$. It is measurable at time $i+1$, and

$$
\mathbb P(B_{ji})\ll \exp(-c_0j^2e^{(i-j)/2}).
\tag{2}
$$

In particular the sum over $i\ge j\ge j_0$ of $(1+i)^2\mathbb P(B_{ji})^{1/2}$ is finite. This follows by writing $i=j+l$ and using $j^2e^{l/2}\ge (j^2+e^{l/2})/2$.

When there is no exceptional $j$ in $[j_0,T]$, (1) averaged at $m=j_0$ bounds the desired probability by $O(1/T)$. Otherwise take the **last** exceptional $j$ in this interval and any witnessing $i\ge j$. The events with $i+1>T/2$ have total probability $O(T^{-2})$ by (2) and the summability just proved. For $i+1\le T/2$, the event under consideration implies $B_{ji}$ and survival from $i+1$ to $T$. We need no conditioning on the last-exception property. By (1) the probability of this intersection is at most

$$
\frac{C_4}{T}
\mathbb E\big[\mathbf1_{B_{ji}}(1+\max(W_{i+1},0))\big]
\ll_D\frac{1+i}{T}\mathbb P(B_{ji})^{1/2}.
$$

Here Cauchy–Schwarz applies since $\operatorname{Var}(L_m)\le m\sum_{p\le e^m}(\log p)/p=O(m^2)$. Summation proves the probability bound at $h=e^{-T}$. Taking $T=\lfloor\log(1/h)\rfloor$ proves the first assertion of Theorem 1.

## Covering consequences

For the two-sided bound take a maximal $h$-separated set of centers in the indicated set. The disjoint radius-$h/2$ balls each have mass at least $ch/2$ and lie in the $h$-neighborhood of $E(C,r_0)$. Their number is therefore $O(1/(h\log(1/h)))$, and the radius-$h$ balls cover. Countably many choices of the constants exhaust the points with positive finite derivative, giving the Hausdorff assertion.

For the corollary fix $C,r_0,c>0$ and consider points of $E(C,r_0)$ with $\mu(B(x,r))\ge cr$ at arbitrarily small radii. Group these radii by

$$
e^{-2^{j+1}}\le r<e^{-2^j}.
$$

In each group take a disjoint subfamily of the balls whose fivefold dilates cover their centers, by the standard covering lemma. The sum of the selected radii is $O_c(2^{-j})$ by Theorem 1, with dependence also on $C,r_0$. The sum of the gauge costs for the dilates is therefore $O(2^{-j\epsilon})$. Summing from arbitrarily large starting indices gives measure zero. Countably many choices of constants cover the points with positive finite upper symmetric density. Upper symmetric density zero implies derivative zero by monotonicity.

## Arithmetic approximation

For Theorem 2 prescribe exactly the prime divisors of $m$ among primes up to $m^2$. The prefix probability is at least a constant times $1/(m\log m)$ by Mertens' theorem. With conditional probability at least $1/2$ the tail changes the product by at most $4/m^2$, by the same first-moment bound used above. Thus an interval of length $4/m^2$ ending at $\varphi(m)/m$ carries mass $\gg1/(m\log m)$. Under the approximation hypothesis both endpoints are within $O(1/(m\log m))$ of $x$. A finite derivative there would give mass $O(m^{-2})+o(1/(m\log m))$ by subtracting the two first-order expansions, a contradiction. If the normalized errors tend to zero, a ball of radius $o(1/(m\log m))$ around $x$ contains the interval, proving the stronger assertion.
