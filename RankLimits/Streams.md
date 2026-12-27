# Noncomputable constant terms of ordinary fractional Haemers bounds

Write $h_k$ for the fractional Haemers bound over a field $k$.

**Theorem.** Given a decreasing rational approximation to any $x\in[0,1]$, there are positive integers $a,b$ and an effective nested sequence of ordinary finite simple graphs $G_n$ with $O(n^2)$ vertices such that, over every field of characteristic different from two,
$$
 d_n=an+b-h_k(G_n)\ \downarrow\ x.
$$
Here nested means induced subgraphs. The graphs use a fixed finite list of types with affine integer multiplicities and a layer index. The rule for $G_n$ uses only fixed parameters and $n$.

There is a single such family for which **every total computable schedule fails eventually**. Over $\mathbb Q$, for every total computable $f: \mathbb N\to\mathbb N_{\ge1}$,
$$
 d_{f(j)}-x>2^{-j}\qquad\text{for all sufficiently large }j.
$$
In particular the least graph index achieving error at most $2^{-j}$ eventually exceeds every computable function of $j$. This comparison concerns the exact mathematical values, even with unlimited block dimension at every stage.

Equivalently every left-c.e. $y\in[0,1]$ occurs as the limiting additive correction in $h_k(G_n)=an+(b-1)+y-o(1)$ by using $x=1-y$. There is no assertion that one finite $G_n$ has a noncomputable bound.

## Input and construction

For a finite graph $H$ let $R$ denote the closed packing region, the closure of the vectors of ranks divided by ambient dimension of idempotents annihilating each other in both orders on every edge. Write $\sigma(w)=\max_{r\in R}w\cdot r$. This is the rate region of the complementary side-information graph by the factorization in [the cutoff proof](Cone.md).

We use Theorem A and the support value formula of D. Ganz, *Universal optimal rate sets by changing one receiver price* (unrefereed manuscript, using [Chen, Corollary 8](https://arxiv.org/abs/2612.24922)). Here is the precise specialization. For one fixed $H$ and one vertex $v$, take an index $m\ge2$ for the closed interval $[0,x/2]$, specified by enumerating rational open boxes in its complement. The decreasing approximation provides this index. At the rational midpoint of $(2/m,2/(m-1))$ the supporting price vector is positive rational and its maximum is known rational. On its maximizing face the $v$-coordinate ranges over $2[0,x/2]/(B(m+1))$ for a fixed positive integer $B$. Thus after clearing the price and value denominators there are positive integers $W_i,S,C$ with
$$
 \sigma(W)=S,\qquad \max_{r\in R,\ W\cdot r=S} C r_v=x,\qquad C=B(m+1).
$$
Only the prices and the value are scaled in clearing denominators. These data work simultaneously in the indicated fields.

Replace each vertex $i$ of $H$ by $nW_i+C\,\mathbf1_{i=v}$ independent twins, obtaining $H_n$ on $N_n=n\sum_i W_i+C$ vertices. Its maximum packing sum equals $\sigma(nW+C e_v)$. Indeed one may repeat an idempotent or select the highest-rank twin at each position. Take $G_n$ to be the complement of the layer graph on $H_n$ with $N_n$ anchors and $N_n$ layers, as in [the cutoff proof](Cone.md), omitting $F$ and all test vertices. Keeping old copies, layers and anchors gives the induced inclusions.

The layer formula of D. Ganz, *One finite graph distinguishes every field characteristic* (unrefereed manuscript), yields
$$
 h_k(G_n)=2N_n-\sigma(nW+C e_v).
$$
Indeed the private summand construction in the cutoff proof adds the sum of rank shortfalls to the anchors. Conversely, with anchor rank $s$ and extra dimension $g$, its row elimination recovers some layer of rank sum at least $N_ns-g$, so $g/s\ge N_n-\sigma(nW+C e_v)$. Neither direction requires a test vertex.

With $a=2\sum W_i-S$ and $b=2C$ this gives
$$
 d_n=\max_{r\in R}\{C r_v-n(S-W\cdot r)\}.
$$
The expression decreases weakly and is bounded below by $x$. At maximizers $r_n$ the slack is at most $C/n$. Compactness gives a subsequential limit in the maximizing face, along which $\lim d_n\le\lim C(r_n)_v\le x$. This proves the first conclusion. Equivalently $x$ is the right derivative of $t\mapsto\sigma(W+tC e_v)$ at zero by the secant formula with $t=1/n$.

## A lower bound against every schedule

Use $x=1-\Omega$, where $\Omega$ is the halting probability of a universal prefix-free machine. Recall [Chaitin's incompressibility argument](https://arxiv.org/abs/math/0611740). Given the first $j$ bits of $\Omega$, enumerate halting weights until the sum exceeds the binary truncation. The remaining weight is less than $2^{-j}$, deciding halting for all programs of length at most $j$. The probability cannot be dyadic since a computable value likewise decides halting by waiting for a certified small remainder. From those bits one can therefore output a string missed by every program of length at most $j$, proving the bits have prefix complexity at least $j-O(1)$. The same holds for $x$ by bit complementation.

Over $\mathbb Q$ the numbers $d_n$ are uniformly lower semicomputable by enumerating rational fitting matrices of all block sizes and taking successive improvements in normalized rank. Given $j$, approximate $d_{f(j)}$ from below by $l$ and $x$ from above by $u$ until $u-l<2^{-j}$. This terminates since $d_{f(j)}\ge x$. Whenever $d_{f(j)}-x\le2^{-j}$, we then have
$$
 l-2^{-j}\le x\le u<l+2^{-j}.
$$
The first $j$ bits are consequently described by a self-delimiting encoding of $j$, the fixed procedure including $f$, and a bounded number of bits selecting one of the possible dyadic cells. This costs $O(\log(j+2))$ bits, impossible for all sufficiently large $j$. Monotonicity now gives the asserted lower bound on the least index.

The argument uses opposite directions of semicomputability. No uniform method to approximate the finite graph bounds from below is assumed.

