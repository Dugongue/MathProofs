# Higher powers and the number of terms at five Euclidean sites

This extends the finite-power results of [Xi-jia Shen, §§2–3 and 10](https://hexagonmath.org/pdf/2701.00087v1). The price formula proved there through power five fails at every sufficiently large power, even for nonnegative maps. We give a quantitative tradeoff between price and number of terms. The construction uses the cycle case of the shared-index distillation principle of [Vrana and Christandl](https://arxiv.org/abs/1603.03964). We give the combinatorial argument because the sign of the maps matters here.

## Model and theorem

Use binary logarithms. The five points are $a=(-1,0)$, $b=(1,0)$, $p=(0,3/4)$, $c=(0,9999/200)$ and $d=(0,-3/4)$. For $D=2^n$ prepare

$$
T_n=\sum_{i,\beta=1}^D
 e_i^a\otimes e_i^b\otimes e_i^p\otimes e_{i,\beta}^c\otimes e_\beta^d.
$$

A term begins with independent pair tensors $\sum_{\ell=1}^{w_{uv}}e_\ell^u\otimes e_\ell^v$ of positive integral widths on all unordered pairs. Each vertex applies a joint real linear map to its incident factors. The term price is $\sum_{uv}|u-v|\log w_{uv}$. In an exact sum the price is the largest term price. Let $F_s,F_{\rm supp},F_+$ be the minima with at most $2^r$ terms, respectively unrestricted, each supported on the target coordinates, or all maps entrywise nonnegative. In the last case nonnegativity forces the support condition.

For integers $0\le r\le 2n$, write $u=(n-r)_+$ and $v=2n-r-u$. Then

$$
51.25u+50.745v
\le F_{\rm supp}(n,r)\le F_+(n,r)
\le 51.25u+50.745v+O(\sqrt u).
$$

The error is uniform and vanishes when $u=0$. With one term all three classes have the same limiting price per power, $101.995$, since a single exact term has the target support. With two terms both support-constrained limits still equal $101.995$, and the signed limsup is at most this value. Hence all three prices eventually lie strictly below Shen's $51.745(n-1)+50.745n$. Whether signed cancellation improves the two-term optimum is separate.

## A simultaneous cut bound on a supported term

Some term has at least $m\ge 2^{2n-r}$ nonzero target entries, where $m$ denotes its support size. Let $I,J$ count its distinct first and second labels. Thus $m\le IJ$ and $I,J\le D$. For a cut the matrix rank across the cut is at most the product of the widths crossing it, by expansion in the crossing indices.

Use Shen's eight cut weights, divided by $200$,

| Side | $a$ | $b$ | $d$ | $c$ | $ad$ | $bd$ | $pd$ | $abd$ |
|---|---|---|---|---|---|---|---|---|
| Numerator | 51 | 51 | 1 | 9800 | 149 | 149 | 49 | 1 |

For each wire the sum of the weights separating its ends equals its length. For example $cp$ collects $9800+49$ in numerator units, and $cd$ collects $9800+1+149+149+49+1$. The ranks in table order are $I,I,J,m,m,m,m,m$. Indeed the $c$ index distinguishes every pair, and the opposite side in each of the last five cuts records both labels. The singleton readers and $d$ record just their respective labels, with disjoint supports for distinct rows.

Writing $z=\log m$, $x=\log I$, $y=\log J$, the price is at least

$$
\frac{10148z+102x+y}{200}
\ge \frac{10149z+101(z-n)_+}{200}
\ge 51.25u+50.745v.
$$

Here $x+y\ge z$ and $x\ge z-n$. Arbitrary signed sums can have off-target entries in individual terms, so the simultaneous rank argument uses the support hypothesis.

## A cycle with nonnegative maps

A four-cycle of equal widths $4M$ can distribute a single common label with at least $M^2 2^{-O(\sqrt{\log M})}$ values by maps with entries zero or one.

First choose $A\subseteq\{1,\ldots,M\}$ with $|A|\ge M2^{-O(\sqrt{\log M})}$ such that $x+y+z=3t$ in $A$ forces $x=y=z=t$. For large $M$ take $h=\lfloor\sqrt{\log M}\rfloor$ and $q=\lfloor M^{1/h}/3\rfloor$. Encode $h$ digits in $\{0,\ldots,q-1\}$ in base $3q$, and add one. Keep a most populous level of the sum of squared digits. It has at least $q^h/(1+h q^2)$ elements, enough since $q\ge M^{1/h}/6$. No carry is possible after cancelling the translation, and a mean of three equal-norm vectors can have the same norm only if they coincide.

Orient the cycle and label the wires by integers from one to $4M$. At three consecutive vertices require the outgoing label minus the incoming label to belong to $A$. At the fourth require it to be $-3t$ with $t\in A$. Closure forces the three increments to equal $t$. Thus the four wire labels in order are

$$
s,\quad s+t,\quad s+2t,\quad s+3t.
$$

Each adjacent pair determines $(s,t)$ locally. At every vertex output its basis vector for this pair when $1\le s\le M$ and the local rule holds, and zero otherwise. Each allowed pair has exactly one realization. Restricting the same list of outputs at all vertices therefore gives any smaller alphabet too. Taking $\log M=u/2+O(\sqrt u)$ with sufficiently large positive allowance gives $2^u$ labels for $u\ge1$. For $u=0$ use unit widths.

## Assembly

For $r\le n$ partition the first alphabet into $2^r$ blocks of size $2^u$ and keep all second labels. For $r>n$ take singleton first labels and split the second alphabet into $2^{r-n}$ blocks of size $2^v$. In each resulting rectangle send the first label by the cycle $c,p,a,b,c$, of total length

$$
49.245+1.25+2+50.005=102.5,
$$

and the second by the direct wire $cd$ of length $50.745$. At $c$ combine the two outputs. The rectangles partition the target and the maximum price gives the upper bound. In particular the large-power improvement requires no cancellation.
