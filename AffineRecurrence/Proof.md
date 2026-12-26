# Uniform logarithmic bounds for all sets of translating centers

## 1. Statement

Let $v_i>0$ tend to zero at any rate. Fix integers $R\ge2$ and $K\ge1$. At index $i$ allow a nonempty list $C_i$ of at most $K$ real numbers with $1/R\le |c|\le R$. For a compact set $E\subset[0,1]$ put

$$
 T(E;v,C)=\{x\mid \text{for each }i\text{ some }c\in C_i\text{ satisfies }x+c v_i\in E\}.
$$

This is compact and contained in $E$ by taking limits. Write $N_r$ for the minimum number of closed intervals of length $r$ covering a set.

**Theorem.** For every $\eta>0$ there is one compact $E\subset[0,1]$ of length greater than $1-\eta$ such that

$$
 \sup_C N_r\big(T(E;v,C)\big)
 \ \le\ \log(1/r)\,(\log\log(1/r))^{O_{R,K}(1)}
 \quad (r\downarrow0). \tag{1}
$$

One $E$ works for every $R,K$ and for every sequence in a prescribed countable collection, including all their tails if desired. The threshold for $r$ may depend on these data. The lists may be chosen after $E$. They are common to all the centers being counted, but selections from the lists need not agree at any two centers.

In particular, given any infinite $A\subset\mathbb R$, the set of translating centers

$$
 T_t=\{y:y+tA\subset E\}
$$

has **upper box dimension zero for every nonzero dilation** $t$, with (1) uniform on compact bands away from zero. For bounded $A$, choose a sequence $a_*+\epsilon v_i\in A$ with $\epsilon\in\{1,-1\}$ fixed. Translate centers by $t a_*$ and apply (1) with $C_i=\{\epsilon t\}$. Unbounded patterns are immediate. We do not prove emptiness in general.

For background see [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) on exceptional affine parameters and [the two-summand theorem](https://hexagonmath.org/2612.05234v1) on reverse selection of frequencies. Compare *Independent centers and repeated intersections in the Erdős similarity problem* for small neighborhoods of center sets at selected resolutions, and *Independent compact choices in rows of the Erdős similarity problem* for a simultaneous circle test. Here the spatial resolution at which centers are counted can be prescribed **before** arbitrarily small probes are chosen. We assign one random frequency to each spatial interval. The number of phase parameters needed to bound the number of bad intervals does not depend on the gaps between the probes. We include all estimates.

## 2. Simultaneous circle test

Fix small $0<p<1/10$. There are an open $B$ in the unit circle of length less than $p$, an integer $N\le p^{-O_{R,K}(1)}$ and a nonempty subset $D$ of $\{0,\ldots,N-1\}$ with the following property. For every collection of $K$ phases $\gamma_l$ and $K$ speeds $1/R\le |c_l|\le R$, there is a digit $d\in D$ with

$$
 \operatorname{dist}\big(\gamma_l+d c_l/N,\ \mathbb T\setminus B\big)>1/N
 \quad(1\le l\le K). \tag{2}
$$

To see this for sufficiently small $p$, take $N=\lceil p^{-2K-2}\rceil$ and use as digits the multiples of $4R$ through $N/(4R)$. Mark the $N$ equal half-open circle cells independently with probability $p/40$ and take their open $3/N$ neighborhoods for $B$. The expected length is at most $7p/40$.

For fixed data each coordinate visits a given cell at most once, since the total displacement is at most $1/4$ with steps of magnitude at least $4/N$. Thus each digit uses at most $K$ cells and every cell occurs for at most $K$ digits. At least $|D|/K^2$ digits can be selected greedily with disjoint lists. The probability of no digit with all cells marked is at most $\exp(-|D|(p/40)^K/K^2)$. This tends to zero faster than any inverse power of $N$. Take nets of mesh $1/(10N)$ in the allowed variables, of cardinality polynomial in $N$. A union bound and Markov's inequality give success for all net data with cost less than $p$. Moving to arbitrary data changes positions by at most $1/(5N)$, giving (2).

## 3. The finite construction

Take a large integer $M$ and assume $N\le\log M$ and $N\ge2$. Set

$$
 J=\lceil 20 N\log M\rceil,\qquad
 H=\lceil 1000 K N J \log(100N^2 JR)\rceil .
$$

Divide $[0,1]$ into $M$ equal intervals. Choose $J$ indices successively with corresponding probe sizes $V_1,\ldots,V_J$, satisfying

$$
 V_1< p/(10RM),\qquad V_{j+1}<V_j/(100RNJ).
$$

Delete open collars of radius $2RV_1$ about all partition endpoints, at cost less than $p$. For each remaining center, all probes stay in its interval. In each interval $m$ independently choose digits $d_{m1},\ldots,d_{mJ}$ independently and uniformly in $D$, and put

$$
 F_m=\sum_{j=1}^J \frac{d_{mj}}{N V_j}.
$$

For fixed lists write $c_{jl}$ for the allowed speeds at probe $j$, repeating entries to length $K$. Call an interval good for these lists if **for every** phase $\gamma$ some $j$ satisfies

$$
 \gamma+c_{jl}V_j F_m\in B\quad (1\le l\le K).
$$

The same digits can be chosen so that for every choice of lists fewer than $H$ intervals are not good.

To prove this, first fix the lists and a phase. In the expression for $c_{jl}V_j F_m$ ignore the terms with digit index less than $j$. The error is at most $RJ/(100 RNJ)=1/(100N)$. Reveal digits in decreasing order. Given the later digits, at step $j$ the probability of success for the truncated phases with the margin in (2) is at least $1/N$. Indeed the previously revealed digits merely add to the phases. The conditional failure bound at each step therefore gives probability at most $e^{-J/N}$ of no such success. A phase net of size $20N$ with mesh $1/(20N)$ makes the failure probability at most $20N e^{-J/N}$ for the whole net.

For uniformity over lists, record the circle values

$$
 \frac{c_{jl} V_j}{N V_k}\pmod1
 \qquad (1\le j\le k\le J,\ 1\le l\le K).
$$

Bin each into arcs of length at most $1/(100N^2 J)$, using $100N^2J$ arcs, and take one realized list system per occupied record. There are at most $(100N^2J)^{KJ^2}$ representatives. Moving from a representative changes any truncated phase by at most $1/(100N)$, since each digit is below $N$. Thus net success for a representative guarantees goodness for all lists in its record after restoring the earlier terms and allowing arbitrary phases.

By independence between intervals the probability of $H$ or more failures for some representative is at most

$$
 (100N^2J)^{KJ^2} M^H\big(20N e^{-J/N}\big)^H <1
$$

for sufficiently large $M$. Indeed $\log(20N)+\log M\le J/(2N)$ and $HJ/(2N)>KJ^2\log(100N^2J)$. Fix successful digits.

Delete also the points $y$ in the interior of each interval $m$ satisfying $y F_m+\theta\bmod1\in B$, with a common shift $\theta$ chosen by averaging to make the total additional length less than $p$. The remainder is compact. If a center $x$ survives in a good interval $m$, take $\gamma=x F_m+\theta$. All alternatives of some probe are deleted. Hence the center set for every list system is covered by at most $H$ intervals of length $1/M$, at cost below $2p$.

## 4. All resolutions

For fixed $v,R,K$ use stages $n$ with $M=2^{2^n}$ and $p=\delta/(n+1)^2$ for a fixed sufficiently small $\delta>0$. Then $N$ grows at most polynomially in $n$, so the finite construction applies for all sufficiently large $n$. Its bound $H$ is at most $2^n n^{O_{R,K}(1)}$ eventually. Take the compact intersection over stages, dividing the measure budget over countably many choices of $v,R,K$. For the smallest late $n$ with $1/M\le r$, we have $2^n=O(\log(1/r))$ and $n=O(\log\log(1/r))$. This proves (1).

## 5. A recurrence criterion for eliminating every dilation

Here is a sufficient condition using just a finite number of near-identity translations at each stage. It makes explicit the distinction between small horizontal sections and empty ones.

Let $A$ be infinite, let $K_0\subset\mathbb R$ be compact of positive length, and for every integer $b\ge2$ suppose

$$
 N_r\{x:x+tA\subset K_0\}\le G_b(r)
 \quad(1/b\le |t|\le b)
$$

for all sufficiently small $r$, with $G_b(r)\ge1$. Suppose additionally that for each $b$ there exist arbitrarily small $r$ and finite $r$-separated sets $D$ with $|D|>G_b(r)$ such that

$$
 \sum_{d\in D}|K_0\setminus(K_0-d)|\longrightarrow0
$$

along those choices. Here take separation strictly greater than $r$, count elements in $D$ and use length for subsets of $K_0$. Then for every $\epsilon>0$ there is a compact subset of $K_0$ of length greater than $|K_0|-\epsilon$ containing no affine copy of $A$ with nonzero dilation.

Indeed choose one such $D_b$ per band with loss below $2^{-b}\epsilon$. Intersect $K_0$ with every $K_0-d$ for $d\in D_b$ over all $b$. A surviving copy $x+tA$ in the band would place $x+D_b$ in the corresponding center set, contrary to its interval bound.

For example put $\Omega(s)=\sup_{|d|\le s}|K_0\setminus(K_0-d)|$. It suffices that

$$
 \liminf_{r\downarrow0} G_b(r)\,\Omega(2rG_b(r))=0
$$

for each $b$, by taking the multiples of $2r$ starting at zero and ending at $2r\lfloor G_b(r)\rfloor$. Uniformly bounded cardinalities on each band would suffice by translation continuity. For the logarithmic bounds proved above, bare translation continuity gives no such rate. We have not proved this extra recurrence property for the constructed sets.

