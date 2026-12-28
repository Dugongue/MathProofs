# The central range with the bisection retained

Write $B_t=\binom t{\lfloor t/2\rfloor}$ and $h=\lfloor n/2\rfloor$. A supported alternating group acts trivially elsewhere. We derive the estimates independently using Bochert's primitive bound from [Dixon and Mortimer, Permutation Groups, §3.3](https://doi.org/10.1007/978-1-4612-0731-3). A primitive group missing $A_t$ has index at least $\lfloor(t+1)/2\rfloor!$ in $S_t$.

## Preliminary test

A transitive imprimitive group on $t=aq$ letters with $q$ blocks of size $a\ge2$ has index at least $t!/((a!)^q q!)$. For $q=2$ this is $B_t/2$. For $q\ge3$ it is at least $\exp(t\log 3-o(t))$ uniformly. For bounded $q$ use Stirling, and for $q$ tending to infinity bound the logarithm below by $(t-q)\log q-t$.

For sufficiently large $n$, if $H\le A_n$ has index below $\binom nk$, $1\le k\le h$, it preserves a set of size $j<k$ with the complementary alternating group supported in $H$, except possibly for a transitive group preserving a bisection. Indeed if all orbits have size at most $h$, their factorial product is at most $h!(n-h)!$ by moving units to larger parts. Parity halves the order of the ambient product unless all points are fixed, which is immediate separately. Otherwise let $t=n-j>n/2$ be the largest orbit and $P$ its projection. Then
$$
[A_n:H]\ge \binom nj [S_t:P]/2.
$$
If $P$ is primitive missing $A_t$, Bochert suffices. If imprimitive use the wreath bound, dropping the divisor two since the wreath product contains odd elements. For $j\ge1$, $\binom nj/2^j\ge n/2$ eventually by log concavity on $[1,h]$, and $B_n\le 2^j B_t$ by Pascal. This excludes even two blocks. For $j=0$ only bisection survives. Finally if $P\ge A_t$, the subgroup fixing the remaining letters pointwise projects onto at least $A_t$ by normality, simplicity and $t!/2>j!$. The set stabilizer bound forces $j<k$. The unordered bisection stabilizer in $A_n$ really has index $B_n/2$ for even $n$.

## A cut through the middle

Suppose $[A_n:H]\le M=2^{n+o(n)}$ and $b=h-o(n)$. If the largest orbit has size $t>n-b+1$, the primitive argument gives a supported alternating group of degree $t$, unless the projection is imprimitive. Three or more blocks are impossible since $\log\binom nt+t\log 3-o(n)$ exceeds $n\log2$ by a linear margin by concavity and the endpoints $n/2,n$. In the bisection case pass to the subgroup fixing both halves individually. It has index at most two in $H$ and all orbits have size at most $h$.

Thus outside the large supported case we have $J\le H$ of index at most two with largest orbit $t\le n-b+1$ (redefining $t$). Write $u=\min(t,n-t)$. For $t\le h-d$ with $1\le d=o(n)$, concentrating at the cap $h-d$ bounds the orbit factorial product by $(h-d)!^2(n-2h+2d)!$, giving
$$
 [A_n:J]/B_n\ge \exp(2d\log(n/d)-O(d))
$$
by cancellation. The same factorial cap with a sufficiently small fixed fractional deficit gives an exponential excess by Stirling, so $t\ge h-o(n)$.

Partition into this orbit and its complement. In the product of the two symmetric groups the index of $J$ is at most $Q=4M/\binom nu$. Intersecting with either alternating factor gives index at most $Q$ there. Whenever $Q<\binom u{r+1}$ with $r=o(n)$, the preliminary test gives two supported alternating blocks losing at most $r$ letters each. These blocks are preserved by $J$ since the intersections are normal in $J$ and their largest orbits unique. Thus for losses $i,j$ respectively we also have $\binom ti\binom{n-t}j\le Q$.

1. For $M\le C2^n$ and $h-\sqrt{n\log n}/5\le b\le h$, the factorial bound excludes $t<h$ at $d=1$. Stirling gives $\binom nu\ge 2^n n^{-3/4}$ uniformly since $u\ge b-1$. Thus $r=0$. Both blocks have size at least $b$, or the sizes are $b-1,n-b+1$. In the latter case no bisection passage occurred since then $t\le h$.
2. Put $T=\sqrt{n\log n}$, $M/B_n=n^{a+o(1)}$, $a\ge0$ fixed, and $x=(h-b)/T$ in a compact interval avoiding $a+2x^2\in\mathbb Z$. For $t<h$ the factorial bound gives $h-t=O(1)$. Stirling gives $Q\le n^{a+2x^2+o(1)}$. Take $r=\lfloor a+2x^2\rfloor$. Then $i+j\le r$. When $t<h$, the complementary block has size $n-t-j\le t$ since it lies in an orbit, so $t-i\ge h-i-j$. Both blocks always have size at least $b-1-r$.
3. If $\log n\le L=o(n)$, $M\le 2B_n e^L$ and $h-b\le\sqrt{nL}$, the factorial bound gives $h-t\le R=\lceil K L/\log(n/L)\rceil$ for a sufficiently large absolute $K$. Indeed $R\log(n/R)\ge KL/2$ eventually. Then $R=o(\sqrt{nL})$, $\log Q=O(L)$ with constant independent of fixed $K$ eventually, and $\binom u{R+1}>Q$ on increasing $K$. Both blocks have size at least $b-1-2R$.

## Far from the middle

For $H\le S_b$ let $p$ be the largest degree of a supported alternating subgroup of degree at least five, or one if absent. Then
$$
\log [S_b:H]\ge (b/2)\log(b/p)-O(b).
$$
In each nonsingleton orbit choose a system of smallest nonsingleton blocks, allowing the whole orbit. Each block stabilizer acts primitively there since any finer invariant partition transports across the orbit. Write $a_j$ for all block sizes including fixed points. Permuting blocks costs at most $\sum_j (a_j/2)\log(b/a_j)$ in log order since an orbit of $q$ blocks of size $a\ge2$ costs at most $q\log q$. In the block kernel first project onto blocks of size below five or whose primitive group misses the alternating group. By Bochert these cost at most $\sum_{\rm bad}(a_j/2)\log a_j+O(b)$. Kill the remaining signs at cost at most $b\log 2$. The resulting group is normal in $H$, so on each remaining block it projects trivially or onto the alternating group by simplicity.

A subdirect product of nonabelian simple groups is a product of diagonals up to automorphisms. Induct by dropping the last coordinate. The kernel there is full or trivial, and in the trivial case a surjection from the earlier product onto a simple group factors through one factor because the images commute and are normal. Thus nonsingleton diagonals cost at most half the sum of the log orders of their factors. Singleton diagonals are supported and have degree at most $p$. Altogether $\log |H|\le (b/2)\log b+(b/2)\log p+O(b)$, as required.
