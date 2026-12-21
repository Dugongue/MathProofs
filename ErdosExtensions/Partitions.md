# Counting reciprocal-sum partitions with a lower cutoff

Fix a positive rational $\alpha$. Put $b=e^\alpha$, $C=(b^2-1)/2$ and $\beta_*=1/\sqrt C$. Let $P(n,\beta)$ count finite sets of distinct positive integers with sum $n$, reciprocal sum $\alpha$ and minimum at least $\beta\sqrt n$.

**Theorem.** For fixed $\beta>0$ and all sufficiently large integers $n$,

* below $\beta_*$, $P(n,\beta)=\exp(\Theta(\sqrt n))$,
* at $\beta_*$, $P(n,\beta)\le\exp(O(n^{1/4}))$,
* above $\beta_*$, $P(n,\beta)=0$.

At equality we make no existence assertion. This concerns the linear sum in [Erdős 283](https://erdosproblems.ai/wiki/problems/unit_fractions/E0283). By [van Doorn, Theorem 3](https://arxiv.org/abs/2502.02200), every integer above a threshold $n_{\alpha,m}=(C+o(1))m^2$ has such a partition with parts at least $m$.

## Cost of moving parts

For such a partition $A$ of $N$ put $I=[m,bm]\cap\mathbb Z$. Since $x-b^2m^2/x$ changes sign at $bm$,

$$
\sum_{x\in A\triangle I}|x-b^2m^2/x|
=N-\sum_{x\in I}x-b^2m^2\left(\alpha-\sum_{x\in I}1/x\right)
=N-Cm^2+O(m).
$$

Integral comparison gives errors $O(m)$ and $O(1/m)$ respectively. Each summand equals $|x-bm|(1+bm/x)$.

Take $N=n$ and $m=\lceil\beta\sqrt n\rceil$. Above the cutoff this contradicts nonnegativity. At equality the total distance is $O(m)$. Encode missing points by $\lfloor bm\rfloor-x$ and extra points by $x-\lceil bm\rceil$. These are two sets of distinct nonnegative integers of total sum $O(m)$. For $L\ge1$ the number of single sets with sum at most $L$ is at most

$$
2e^{\sqrt L}\prod_{j\ge1}(1+e^{-j/\sqrt L})\le 2e^{2\sqrt L},
$$

by weighting each set by the exponential of minus its sum divided by $\sqrt L$ and bounding the geometric series by its integral. This proves the critical estimate and, with $L=n$, the general upper bound.

## Independent exchanges at a fixed total

Suppose $\beta<\beta_*$. Choose $\max(1,2b/3)<u<v<b$ and $\delta>0$ with $4\delta<v-u$ and $D=C+10\delta(u+v)<\beta^{-2}$. Put

$$
m=\lfloor\sqrt{n/D}\rfloor,\quad T=\lceil um\rceil+\lfloor vm\rfloor,\quad
k=\left\lfloor\frac{n-n_{\alpha,m}-1}{10T}\right\rfloor .
$$

Then $m\ge\beta\sqrt n$ eventually, $k=(\delta+o(1))m$ and $N=n-10Tk$ exceeds the threshold by at most $10T+1$. Choose a base partition $A$ of $N$ by van Doorn. Its total cost is $o(m^2)$.

For all but $o(m)$ integers $t$ in $J=[um,vm]$, we have $t\in A$ and $2t,3t,6t\notin A$. Each exception costs at least a constant times $m$ since $J,2J,3J,6J$ are pairwise disjoint and separated from $bm$ by distances proportional to $m$. Each offending point identifies its original $t$ uniquely.

Reflection $t\mapsto T-t$ gives at least $((v-u)/2-o(1))m$ disjoint good pairs, discarding any fixed point. For any $k$ pairs replace each of their two entries $s$ by $2s,3s,6s$. Reciprocals are preserved since $1/2+1/3+1/6=1$. The total increases by $10T$ per pair. Disjointness prevents collisions, and the removed entries in $J$ recover the choices. Thus at least $\binom{2k}{k}\ge2^k$ partitions have exactly the required sum and cutoff.

Informal proof. No priority claim.
