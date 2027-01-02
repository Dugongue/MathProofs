# A square-root transition for one batch of quantum threshold queries

[NuShen, *Alternation rank in adaptive NP-oracle computation*, Appendix C](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Computer-Science/Alternation-Rank/paper.pdf) obtains a finite Fourier optimization for every width, the asymptotic advantage for one query, and an exact zero-error threshold. Here we determine the order of the advantage uniformly in both parameters and its leading constant on both sides of a transition at the square root of the alternation degree.

## 1. Result

Take a finite poset with bottom and a Boolean target. A query can read any monotone Boolean predicate of the hidden point. Allow one coherent batch of $m$ queries with unrestricted input-independent operations. Write $A>0$ for the maximum number of target changes along a chain from the bottom, $L=2\lceil A/2\rceil$, and $\gamma$ for the optimal worst-case success probability minus $1/2$. In particular this includes the ordered problem of recovering $x\bmod 2$ from thresholds on $x\in\{0,\ldots,A\}$.

**Theorem.** For integers $1\le m\le L/2$, with absolute implied constants,

$$
\begin{array}{ll}
 m\le\sqrt L:&
 \displaystyle \gamma=\frac{C_m}{\pi L}\log\frac{L}{m^2}
       +O(m^{3/2}/L),\qquad
 \gamma\asymp\frac{m^{3/2}}{L}\left(1+\log\frac{L}{m^2}\right),\\[5pt]
 m\ge\sqrt L:&
 \displaystyle \gamma\asymp\sqrt{m/L},\qquad
 \gamma=\sqrt{\frac mL(1-\frac mL)}
        \big(1+O(\sqrt L/m)\big),
\end{array}
$$
where $C_m=m^2/\sqrt{m-1}$ for even $m$, and $C_m=(m+1)\sqrt m$ for odd $m$.

In particular for every fixed $0<\epsilon<1/2$, the minimum width for error at most $\epsilon$ is
$$
 \big(\tfrac12-\sqrt{\epsilon(1-\epsilon)}\big)L+O_\epsilon(\sqrt L).
$$
Indeed the limiting curve has positive derivative at the indicated fraction. For $m\ge L/2$ success is one by the paired-threshold algorithm of NuShen's Theorem C.1. At $m=1$ the sparse formula recovers the leading term of Corollary C.3 there.

## 2. The spectrum and two charges for the same jumps

Restrict to a maximizing chain. All queries become thresholds. Conversely the maximum alternation from the bottom up to a point is monotone and its parity determines the target, by appending that point to a longest chain if necessary. Thus it suffices to study ordered parity.

For clarity we give the spectral argument from NuShen's Theorem C.2. Set $\sigma=(-1)^m$ and use frequencies
$$
 j\in\mathbb Z+(m\bmod2)/2\pmod L,\qquad \theta_j=2\pi j/L .
$$
For a real sign word $s_0,\ldots,s_{L-1}$ extend by $s_{t+L}=\sigma s_t$. Allow at most $m$ changes around this twisted cycle. In the phase basis a batch produces precisely sign words with at most $m$ internal changes up to constant signs, by querying their change points. Closing the cycle costs a change only when the internal count has parity opposite to $m$, so costs at most $m$ in all. If $A=L$, append $\sigma s_0$ at position $L$, giving the same state up to common phase and the same desired answer as at zero.

Take arbitrary probability mixtures of words and set
$$
 p_j=L^{-2}\mathbb E\left|\sum_{t=0}^{L-1}s_t e^{-i\theta_j t}\right|^2,
 \qquad j'=j+L/2.
$$
Then
$$
 \gamma=\max \frac12\sum_j\sqrt{p_jp_{j'}}. \tag{1}
$$
Indeed post-query states have Gram matrix $\mathbb E ss^*$, with the mixture realized by orthogonal query sectors. Average over all twisted shifts, retaining the shifts in workspace and swapping answer labels for odd shifts. This makes the uniform-prior optimum achievable at every position. The averaged Gram matrix $G$ is diagonal in the indicated frequencies with eigenvalues $Lp_j$. Represent the states by the columns of $\sqrt G$. The optimal binary measurement projects onto the positive part of $\sqrt G\,\operatorname{diag}((-1)^t)\sqrt G$, adding its positive trace divided by $L$ to $1/2$. The middle matrix exchanges paired modes, giving (1).

Let $d_t=(s_t-s_{t-1})/2$, extended with twist $\sigma$. Nonzero jumps have alternating signs. Put
$$
 w_j=\mathbb E\left|\sum_{t=0}^{L-1}d_t e^{-i\theta_j t}\right|^2
 =L^2\sin^2(\pi j/L)p_j.
$$
Define $D=m-1$ for even $m$ and $D=m$ for odd $m$. Let $B_j=Dw_j+w_{j'}$ and $M=m(D+1)$. Thus $M/\sqrt D=C_m$.

For $h\in[1,L]$ integral, consider any window of $h$ consecutive jumps and let $u$ count its nonzero entries. Let $a$ be their sum and $b$ their sum weighted by $(-1)^t$. Then
$$
 D|a|^2+|b|^2\le (D+1)u. \tag{2}
$$
For even $u$ this follows from $a=0$, $|b|\le u\le D+1$. For odd $u$ we have $|a|=1$ and $1\le u\le D$, so the slack using $|b|\le u$ is $(u-1)(D-u)$. This simultaneous charge is what fixes the leading constant.

Sum (2) over window starts modulo $L$, using Parseval for both sequences (the alternating multiplier preserves the twist). With $H_h(j)=\sum_{a=0}^{h-1}e^{i\theta_j a}$ we get
$$
 \frac1L\sum_j B_j |H_h(j)|^2\le Mh. \tag{3}
$$
Also $\sum_j w_j\le Lm$. Use representatives $-L/2\le j<L/2$ and let the low half be $-L/4\le j<L/4$, one per pair. For $1\le J\le L/4$,
$$
 \sum_{|j|\le J} B_j\lesssim M J. \tag{4}
$$
Indeed take $h=\lfloor L/(2J)\rfloor$ in (3), so $|H_h(j)|\ge 2h/\pi$ there. The same bound up to $J=L$ follows by total mass.

## 3. Sharp upper estimate at sparse widths

Use $m^2\le L$. Sum (3) with weight $1/h^2$ for $m\le h\le L/m$. The result is bounded by $M(\log(L/m^2)+O(1))$. For $0<|j|\le L/4$, setting $x=|j|/L$, the full kernel is
$$
 \frac1L\sum_{h\ge1}\frac{|H_h(j)|^2}{h^2}
 =\frac{\pi^2 x(1-x)}{2L\sin^2(\pi x)}
 \ge\frac1{2|j|}-\frac1{2L}.
$$
The identity follows by Parseval on the unit circle for the indicator of an interval of length $x$ after subtracting its mean. Removing the short and long windows costs at most $O(m/L+m/j^2)$ respectively by $|H_h|\le\min(h,L/(2|j|))$.

Let $I$ be the low-half frequencies with $m\le|j|\le L/m$. Summing the kernel errors against $B_j$ costs $O(M)$ on $I$, by (4) up to $L/m$ and geometric summation on ranges $2^a m\le |j|<2^{a+1}m$ for the inverse-square term. Consequently
$$
 \sum_{j\in I}\frac{B_j}{2|j|}\le M\log(L/m^2)+O(M).
$$
The paired term in (1), counted once, is
$$
 \sqrt{p_jp_{j'}}=
 \frac{\sqrt{w_j w_{j'}}}{L^2|\sin(\pi j/L)\cos(\pi j/L)|}
 \le\frac{B_j}{2\sqrt D}\left(\frac1{\pi L|j|}+O(L^{-2})\right).
$$
Since $\sum_j B_j\le ML$, this gives the asserted leading upper term.

For $|j|<m$ in the low half, $p_{j'}\le2m^2/L^2$ by the pointwise jump bound. Cauchy–Schwarz with $\sum p_j=1$ gives contribution $O(m^{3/2}/L)$. On the remaining low-half tail $|j|>L/m$ the mass of $p_j$ is $O(m^2/L)$ by (4) and dyadic summation using $p_j\lesssim B_j/(D j^2)$. The paired high mass is at most $2m/L$ by total jump energy. Cauchy–Schwarz finishes the upper bound.

## 4. Matching the sparse coefficient

Every prescription of $m$ distinct jump positions on the twisted cycle is legal. Mix two such designs.

* Spread the jumps by partitioning the cycle into $m$ consecutive cells of lengths differing by at most one. Choose one position independently and uniformly per cell. In the linear order the jump signs alternate, up to overall sign. For $j\in I$ the variance of each phase is at least $1-O(m^2/j^2)$ by the geometric series estimate for its mean. Independence gives $w_j\ge m(1-O(m^2/j^2))$.
* Cluster the jumps at $0,\ldots,m-1$. At the paired frequency the alternating signs cancel the alternating multiplier, so $w_{j'}\ge m^2(1-O(m^2j^2/L^2))$ by the geometric sum. For odd $m$ also $w_j=\cos^2(\pi mj/L)/\cos^2(\pi j/L)\ge1-O(m^2j^2/L^2)$.

Use spread probability $m/(2(m-1))$ for even $m$ and $1/2$ for odd $m$. The resulting lower bounds for $w_j,w_{j'}$ have leading terms $M/(2D), M/2$ respectively, each with relative loss at most $O(m^2/j^2+m^2j^2/L^2)$. These estimates remain valid when their lower sides are negative. Their geometric mean is at least $C_m/2$ times one minus that same order of loss. In (1) use $|\sin(\pi j/L)\cos(\pi j/L)|\le\pi |j|/L$. Over $I$ the reciprocal sum is $2\log(L/m^2)+O(1)$, and the reciprocal sum weighted by the loss is bounded by an absolute constant. This proves the lower asymptotic with the stated additive error. To control the transition where that error could dominate, we give a different construction.

## 5. Matching the dense curve

For any neighboring pair the post-query overlap has absolute value at most $2\sqrt{1/4-\gamma^2}$ by Cauchy–Schwarz in the two answer sectors. The same bound holds at the closing edge since $L$ is even. The overlap up to sign is one minus twice the probability of a change. Summing over edges gives $m/L\ge1/2-\sqrt{1/4-\gamma^2}$ as in NuShen's Theorem C.1, thus $\gamma\le\sqrt{(m/L)(1-m/L)}$.

For sufficiently large $L$ take $h=\lceil\sqrt L\rceil$, $N=\lfloor L/h\rfloor$. Partition into $N$ full blocks of length $h$ and a possible remainder. Use independent uniform signs, one per block including a remainder. In $a$ full blocks multiply that sign by $(-1)^t$, and in the others keep it constant. There are at most $ah+N+1$ changes including the boundary. Set $a=\lfloor(m-N-1)/h\rfloor$ for $m\ge 5\sqrt L$. Then $a\ge1$, $a\le N$, and
$$
 p_j\ge L^{-2}\left((N-a)|H_h(j)|^2+a|H_h(j')|^2\right).
$$
The geometric mean with the paired spectrum is at least $L^{-2}\sqrt{a(N-a)}(|H_h(j)|^2+|H_h(j')|^2)$ by squaring. Parseval in (1) gives
$$
 \gamma\ge (h/L)\sqrt{a(N-a)}.
$$
Here $ah=m-O(\sqrt L)$ and $(N-a)h=L-m+O(\sqrt L)$, proving the relative estimate and the two-sided order for $m\ge5\sqrt L$.

For completeness choose a fixed sufficiently small $\eta>0$ so the sparse lower estimate is at least half its leading term for $m\le\eta\sqrt L$. Monotonicity in width then gives $\gamma\gtrsim L^{-1/4}$ throughout $\eta\sqrt L\le m\le5\sqrt L$ by using $\lfloor\eta\sqrt L\rfloor$ queries. The dense upper bound supplies the reverse estimate. Bounded $L$ is absorbed in the constants since one query has positive advantage. This finishes both regimes.

## 6. Two consequences

At $m\asymp\sqrt L$ coherent advantage is of order $L^{-1/4}$, while classical randomized advantage is of order $L^{-1/2}$ by NuShen's Theorem B.2. Their ratio has order $L^{1/4}$, optimal up to constants among all $1\le m\le L/2$ by the two formulas and boundedness of $\sqrt x(1+\log(1/x^2))$ for $0<x\le1$.

Both estimates also apply in NuShen's hidden-witness model of Theorem D.2 for $L=2^q$, $4q$-bit marks, polynomial branch-test bound and at most $(m+1)\operatorname{poly}(q)$ direct tests. Indeed the additive replacement loss from that theorem is at most $O((m+1)\operatorname{poly}(q)/L^2)$, absorbed in the displayed error terms. The model permits unrestricted input-independent gates. This does not imply uniform efficient implementation of all optimal measurements.

For independently addressed copies, [the pooled budget theorem](ChainsRates.md) gives the exact success exponent when multiple batches and a prescribed fraction of errors are allowed.
