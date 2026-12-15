# A uniform quantitative uniqueness bound for the deletion channel

Let each input bit survive independently with probability $0<p<1$. Write $W_j$ for the channel on $j$ bits with output the ordered surviving string. For a stationary two-sided binary input law $\mu$ put

$$
 J(\mu)=\lim_{j\to\infty}j^{-1}I(X_1^j;W_j(X_1^j)),\qquad
 A=\sup_\mu\{J(\mu)+\mu(f)\},
$$

where $f$ is any real function on $s$ consecutive bits. All logarithms are binary. The zero-reward supremum is the usual capacity by the deletion-channel coding theorem, see [Kanoria and Montanari](https://arxiv.org/abs/1104.5546). The result below concerns the maximizing source. It gives a second proof of uniqueness using finite scales in place of convergence of ergodic averages.

**Theorem.** Fix $r\ge1$ and $0<\epsilon<1$. Choose the following bounds, with every integer rounded upwards as needed,

$$
 \begin{aligned}
 F&=\|f\|_\infty,\quad B=(s-1)F,\quad M=(2/p)^{r-1},\\
 b&=\lceil8/p\rceil,\quad K=\lceil 2+2^b\log(M/\epsilon)\rceil,\quad
 R=r+K,\quad a=p\,2^{-K}/8,\\
 m_0&=2^{16}\lceil 1+R+s+F+B+1/a\rceil,\quad
 H=\lceil 2^{24}a^{-3}\rceil,\qquad L_* = 2^{4m_0\,128^H}.
 \end{aligned}
$$

Any two stationary sources with rewarded values at least $A-1/L_*$ differ in the probability of each $r$-bit word by less than $\epsilon$. The sources need not be ergodic. The bound is intentionally very large. All the parameters can use conservative estimates from a positive lower bound on $p$ and upper bounds on norms. Keep $m_0$ a multiple of 32.

The idea is to test two possible maximizers using a change of source at an unknown location. A finite extension of each test source is selected by its **expected** output statistic, so the channel still uses fresh randomness. We select at a much larger scale than the eventual test. This separation makes the cost of selecting favorable inputs small enough to pay for the boundary uncertainty.

## 1. From messages to a finite output test

For each stationary source, read its survivor sequence beginning at a retained bit at zero, conditional on retaining it. The successive input gaps are independent geometric variables of parameter $p$, independent of the input. This gives a stationary law in survivor index by translation invariance.

If the two input laws differ by at least $\epsilon$ on some specified $r$-word, the survivor laws differ by at least $2^{-K}$ on some word of length at most $R$. For $r=1$ this is immediate. Otherwise set $d=r-1$. Let $u(j)$ be the difference of input probabilities of seeing the specified symbols at successive gaps $j_1,\ldots,j_d\ge1$, and set

$$
 P(z)=\sum_j u(j)z^{\sum_i(j_i-1)}.
$$

Then $|P|\le M$ on $|z|\le1-p/2$ and $|P(0)|\ge\epsilon$. Let $v(h)$ be the analogous difference at survivor gaps $h_i\ge1$. For $c=1-p$,

$$
 P(c+w)=p^{-d}\sum_h v(h)(w/p)^{\sum_i(h_i-1)}.
$$

Indeed, expanding each factor $(c+w)^{j_i-1}$ gives the coefficients $\binom{j_i-1}{h_i-1}c^{j_i-h_i}$, which after multiplication by $p^{h_i}$ are the probabilities of sums of $h_i$ geometric gaps. The expansions converge absolutely for $|w|<p$.

If every indicated contiguous survivor word difference has magnitude at most $2^{-K}$, terms with total excess gap $k=\sum_i(h_i-1)<K$ have $|v(h)|\le2^{k-K}$ by summing over intervening bits. This bound continues to hold trivially for $k\ge K$. Thus for $|w|\le p/8$,

$$
 |P(c+w)|\le p^{-d}2^{-K}(1-1/4)^{-d}\le M2^{-K}.
$$

Move the center from $c$ to zero in $b$ equal steps of length at most $p/8$. At each center the disk of radius $p/2$ has bound $M$. Hadamard's three-circle theorem for radii $p/8,p/4,p/2$ takes the geometric mean of the small and large bounds on the middle disk, which contains the next small disk. Hence $|P(0)|\le M2^{-K/2^b}<\epsilon$, a contradiction.

## 2. A favorable window with a small information cost

For a distribution $P_j$ of input words of length $j$ let $Q_j(P_j)$ be the block mutual information plus the expected sum of $f$ over its internal windows. It is concave in the input law. The information for adjacent blocks is at most the sum of their informations, by revealing the output cut and using conditional independence of the channels. Thus the stationary information limit exists and is the infimum of the normalized terms. This gives upper semicontinuity and hence existence of a maximizing stationary source by compactness of consistent marginals. For $j\ge s$ we have

$$
 Q_j(P_j)\le jA+\log(j+1)+B.
$$

Indeed concatenate independent $j$-blocks and randomize the phase. Given phase, separating their outputs improves information by at most $\log(j+1)$ per block, the cost of their survivor counts. Two end fragments cost a bounded amount at fixed $j$. Removing the phase information costs at most $\log j$ in total. At most $s-1$ reward windows per block cross seams. Passing to rates proves the bound.

Suppose two near-maximizers as in the theorem violate its conclusion. Fix the separating survivor word $v$ of length $l\le R$ from Section 1 and let $q$ be the midpoint of its two survivor frequencies. In each stationary experiment, write

$$
 U_i=\mathbf1_{\{i\text{ survives}\}}\left(
 \mathbf1_{\{\text{the survivor word beginning at }i\text{ is }v\}}-q\right).
$$

Its mean is at least $4a$ in the first source and at most $-4a$ in the second, ordering them appropriately. Let $V_t$ be the second moment of the average of $U_1,\ldots,U_t$, separately for each source. For multiples $t'$ of $t$, the expected mean squared difference between the aligned $t$-block averages and the full $t'$-average equals $V_t-V_{t'}$ by stationarity.

Take $m=m_0\,128^i$ with $0\le i<H$, and put

$$
 n=2^m,\qquad h=2^{m/32},\qquad T=h^2,\qquad L=n^4.
$$

The next $h$ equals the current $L$. The sum of both sources' drops telescopes to at most two. Choose one index where each drop $V_h-V_L\le 2^{-22}a^3$. In the following estimates $L\le L_*$, and $h\ge 2^{20}(1+R+s+F+B+1/a)^4$ by the choice of $m_0$.

For an input window of length $L$ let $Z$ be the count of internal occurrences of $v$ in its trace minus $q$ times the trace length. The difference from $\sum_{i=1}^L U_i$ is bounded by $l$, allowing for unfinished words. Set $G=\mathbb E[Z\mid X_1^L]/L$. Select the event $G\ge2a$ in the first source, $G\le-2a$ in the second. Each event has probability $w\ge a$ by $|G|\le1$ and the mean estimates. Importantly the event uses only input symbols.

Under this conditioning the $L$-block law has score at least

$$
 LA-E,\qquad E=(2+2B+\log(L+1))/a.
$$

In fact the original law has score at least $LA-B-1$ by the infimum formula. Revealing the event indicator loses at most one bit in average conditional information, and the complementary law has score at most $LA+B+\log(L+1)$. These bounds give the assertion.

For $4n\le k\le8n$ take a uniformly located contiguous $k$-block of the selected input window. Its marginal law $P_k$ satisfies

$$
 Q_k(P_k)\ge kA-B-1.
$$

To see this, partition into full $k$-blocks for each of the $k$ offsets, leaving two short ends. Information is subadditive and the ends contribute at most $2k(1+F)$ together. The missing reward across cuts costs at most $(L/k+1)B$. Every possible full-block start appears exactly once over these partitions. Concavity therefore gives

$$
 Q_k(P_k)\ge \frac{k}{L-k+1}
 [LA-E-2k(1+F)-(L/k+1)B].
$$

Using $|A|\le1+F$, the loss beyond $B$ is at most
$k[E+3k(1+F)+2B]/(L-k+1)<1$ by the size choices.

## 3. Simultaneous tests at a random endpoint

In either selected window the average $\overline U$ of all $L$ scores has the desired sign and magnitude at least $a$ except with conditional probability below $1/1024$. Indeed changing one survival bit changes $Z$ by at most $2(l+1)$ since only windows straddling the edit can change. The conditional variance of $Z$ given the input is at most $4L(l+1)^2$ by the martingale of successively revealed mask bits. The selection leaves this bound unchanged. Use Chebyshev at deviation $aL/2$ and $l/L\le a/2$.

Replace $U_i$ by the average on its aligned $h$-block and let $d_i$ be the square of the difference of this replacement from $\overline U$. By the drop estimate,

$$
 \mathbb E\left[L^{-1}\sum_i d_i\mid\text{selection}\right]\le 2^{-22}a^2.
$$

For a deterministic nonnegative list the number of starting indices having some forward interval of average above $a^2/16$ is at most $16\sum_i d_i/a^2$. Indeed take the leftmost offending start, select a witnessing interval, and repeat after that interval. The disjoint intervals cover all offending starts. The same applies backwards. For a uniformly chosen $k$-block the starting index and final index are each uniform on $L-k+1\ge L/2$ possibilities. Thus with conditional failure probability at most $64\cdot 2^{-22}$, every prefix and suffix has replacement average within $a/4$ of $\overline U$ by Cauchy–Schwarz.

Undoing the replacement in an interval of length $j\ge T$ costs at most $4h/j\le a/4$ in average, since only two partial blocks contribute. For any prefix or suffix of the trace of length $t\ge T$ take the corresponding input prefix or suffix, of length $j\ge t$, cutting at the appropriate survivor. Its score sum differs from the trace statistic (internal count minus $qt$) by at most $l$. Since $l/T<a/4$, all these trace statistics have the desired strict sign simultaneously, except with probability below $1/256$. The auxiliary infinite continuation was used only for the estimates. The tests themselves use just the trace.

## 4. A finite contradiction

Choose independent lengths $L_1,L_2,L_3$ uniform on the integers from $4n$ to $5n$, and $L_4=20n-L_1-L_2-L_3$. Given these lengths draw independent input segments with the corresponding $P_k$ laws, alternating the two types. Let $X$ be the joined input, $Y$ its joined trace, $Z'$ the four separate traces, $K_i$ their lengths, and $\mathbf L,\mathbf K$ the length vectors.

For each of the first three cuts, discard earlier traces using their revealed lengths. In the remaining trace search for a cut between $3.5pn$ and $5.5pn$, with at least $\lfloor3pn\rfloor$ symbols on either side, satisfying the correct opposing sign tests for every integer length $T\le t\le\lfloor3pn\rfloor$ immediately before and after it. Take the first such cut or a default if none exists. The true cut passes except with probability below $1/16$. Indeed use Section 3 on the adjacent segments, and binomial concentration to place the first length in that range and the next at least $3pn$. Chebyshev gives failure at most $40/(p^2n)$ for the lengths. Any two passing cuts are less than $T$ apart, since the intervening substring otherwise has to pass opposing tests. These failure probabilities are unconditional, even though the estimator uses preceding counts. Encoding a failure flag and then the true count or its offset from the estimate gives

$$
 H(\mathbf K\mid Y)
 \le 3[1+\log(2T+1)+\tfrac1{16}\log(5n+1)]
 \le 3(4+m/8).
$$

Here the chain rule gives the earlier counts for each estimate, and the last count is determined.

For $i\le3$, the maximum mass of $K_i$ is at most $1/(p(n+1))$ since $\sum_{j=t}^\infty\binom jt p^t(1-p)^{j-t}=1/p$. Its conditional entropy given $L_i$ is at most $m/2+3$ by adding independent uniform noise of width one and applying the Gaussian entropy bound at variance at most $5n/4+1/12$. Independence of the first three pairs gives

$$
 I(\mathbf L;\mathbf K)\ge3(m/2-\log(1/p)-3).
$$

The joined trace depends on the lengths only through $X$. The separate traces can be recovered from $Y,\mathbf K$. Hence

$$
 I(X;Y)\ge I(\mathbf L;\mathbf K)+I(X;Z'\mid\mathbf L)-H(\mathbf K\mid Y).
$$

By the $k$-block bound and conditional independence, the middle term plus expected joined reward is at least $20n A-7B-4$, including the three seams. Thus the joined score is at least
$20n A+9m/8-3\log(1/p)-7B-25$.
This exceeds $20n A+\log(20n+1)+B$ since $m/8>3\log(1/p)+8B+30$, contradicting Section 2. The theorem follows.

## 5. A fixed block size for recovery

Let $P$ be any input law of length $N\ge s$ whose score is within one bit of the maximum at that length. The stationary process of independently concatenated blocks with uniform phase has rewarded value at least
$A-[\log(N+1)+2B+1]/N$
by the proof in Section 2, applying the stationary maximizer for the finite lower bound. Compute $L_*$ for tolerance $\epsilon/2$. Choose $N\ge\max(r,s)$ with

$$
 [\log(N+1)+2B+1]/N\le1/L_*,\qquad (r-1)/N\le\epsilon/2.
$$

Then the expected internal frequency of **every** $r$-word in $P$ differs from the stationary maximizing probability by less than $\epsilon$. Indeed only a fraction $(r-1)/N$ of windows cross a seam. One may take $N$ by doubling with an integer upper bound for the logarithm. A one-bit approximate finite optimizer is obtainable by enumerating rational input laws and bounding the finite objective by continuity of entropy. For example, on an alphabet of size $m'$ the entropy change at total variation distance $\delta\le1/2$ is at most $h_2(\delta)+\delta\log m'$ by coupling and revealing the mismatch indicator. The output alphabet size is below $2^{N+1}$ and both conditional entropy and reward are linear in the input law. This supplies a mesh size before optimization. The block length bound is independent of any observed convergence or optimizer gap.

For the same $s$, a perturbation of the reward by at most $1/(2L_*)$ in sup norm changes the maximizing $r$-word probabilities by less than $\epsilon$, by evaluating the new optimum under the old objective. This is an explicit modulus for every bounded family of finite-window rewards.
