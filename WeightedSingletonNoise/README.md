# The exact price of singleton questions with lies and erasures

There are $n\ge2$ candidates and exactly one is hidden. Asking whether it is candidate $i$ costs $c_i$. Sort the nonnegative integer prices so $c_1\le\cdots\le c_n$. Repetitions are allowed. Among all replies, at most $k$ are lies and at most $e$ others are marked erasures. We require certain identification at finite worst-case price.

This is a restricted question family in the tradition of the Ulam–Rényi game. For a broader discussion of lies in twenty questions see [Dagan, Filmus, Kane and Moran](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITCS.2021.1). The following direct proof covers arbitrary prices and both error allowances. No priority or Lean verification is claimed.

## Formula

Put $S=\sum_{j<n} c_j$ and $D=2k+e+1$. The optimal **adaptive** price is

$$
S+e c_{n-1}
 +k\max_{1\le i<n}\left(c_i+\sum_{j=i}^{n-1}c_j\right).
$$

The optimal price of a **fixed list** of questions is

$$
\min\{ D S,\ \lceil D/2\rceil S+\lfloor D/2\rfloor c_n\}.
$$

For unit prices these become $n-1+e+nk$ and $(n-1)\lceil D/2\rceil+\lfloor D/2\rfloor$. In particular with no erasures and unit prices adaptivity saves nothing. With prices $(1,2,10,99)$ and four lies, adaptivity cuts the cost from $117$ to $93$. Each additional erasure costs ten on the adaptive side.

The [solver](Source.md) computes both values in sorting time plus a linear number of integer operations. It returns a certificate and includes an online strategy. There is no iteration over possible lie budgets in the pricing algorithm.

## Strategy

Ignore erasures and repeat an erased question. The most expensive candidate will never be queried. For the current list of $m$ candidates and remaining lie allowance $l$, ask about the second most expensive until either answer has occurred $l+1$ times. If yes wins, return this candidate. Otherwise remove it and subtract the number of yes replies from $l$. This is valid since every yes reply on that block was a lie. With one candidate left, return it.

Let $a=c_{m-1}$ and write $B+lH$ for the inductive upper bound on the smaller game, initially $B=H=0$ at one candidate. If no wins with $y$ yes replies, the cost excluding erasures is bounded by

$$
(l+1+y)a+B+(l-y)H.
$$

A yes win costs at most $(2l+1)a$. The first bound is affine in $0\le y\le l$. Its endpoints also cover a yes win. Thus update $B$ to $B+a$ and $H$ to $\max(H+a,2a)$. Iterating in increasing order of $a$ yields exactly the displayed maximum. Erasures add at most $e c_{n-1}$.

## Matching adversary for every suffix

Fix $i<n$. Call $i,\ldots,n$ the expensive candidates. Set $r=k+1$. A candidate remains possible until its discrepancy count reaches $r$. Each no increases just the queried candidate's count. Each yes increases every count except that candidate's.

First, erase the first $e$ questions about either of the last two candidates, whenever they occur. In describing the other replies, ignore these erasures. Answer no until only two expensive candidates remain possible. If there were only two to begin with, skip this phase. Each eliminated expensive candidate has cost at least $r$ times its price. The last two survivors in this suffix have prices $p\le q$ and counts $u,v\le k$. Their queries so far have cost at least $(u+v)p$.

Next raise both survivor counts to $k$ without eliminating either. Answer no to other questions. On a survivor query answer no if its count is below $k$ and yes otherwise. This takes $2k-u-v$ survivor questions. At most $k$ yes replies occur, since they start only when one count has reached $k$ and thereafter raise the other count. Thus every cheaper candidate below the suffix that has never been queried is still possible. While these phases are unfinished, at least two candidates remain possible. A finite correct tree cannot stop early.

The erasure provision is fully spent before any yes reply or, if no yes is used, before termination. Indeed, until a first nonerased question about one of the last two, those two remain possible with zero discrepancies on the all-no history. If the survivor phase would call for a yes on some other candidate, there would have to be only two expensive survivors including that other candidate, which is impossible. When $k=0$ the final all-no phase also forces such a question. Hence erasures cost at least $e c_{n-1}$.

Finally answer no until at most one candidate remains. Among the two survivors and the never-queried cheaper candidates, all but at most one must be queried now. This costs at least $p$ plus the sum of those cheaper prices, since $q$ is largest in that set. Previously queried cheaper candidates have already cost at least their prices. Every transcript used up to stopping is consistent with a single fixed candidate and the allowed errors, since any remaining candidate explains that entire transcript.

Excluding erasures and cheaper prices, we have forced at least

$$
r\left(\sum_{j=i}^n c_j-p-q\right)+(2k+1)p
= r\left(\sum_{j=i}^n c_j-q\right)+kp
\ \ge\ r\sum_{j=i}^{n-1}c_j+kc_i .
$$

Taking the largest bound over $i$ proves the claim.

## Fixed lists

If $m_i$ copies of each question are bought, truthful transcripts of candidates $i,j$ have Hamming distance $m_i+m_j$. Every pair must have distance at least $D$. Otherwise erase up to $e$ differing places and split the remaining differences between the two hypotheses, using at most $k$ lies on either account. Conversely a surviving distance above $2k$ makes nearest-word decoding unique. The implementation maximizes the excess of yes over no among copies of each question, which minimizes distance after dropping erasures.

Exchanging counts places the smallest count $m$ at the highest price. For $m\le\lfloor D/2\rfloor$ all other counts must be at least $D-m$, and equality works. The cost is affine in $m$, giving the two endpoints in the formula. If every count is larger than $\lfloor D/2\rfloor$, the second endpoint costs no more. This completes both optimizations.

