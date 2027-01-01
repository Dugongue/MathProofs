# Descent from parity entropy and geometric mean height

Let $x_0=x$ be a positive integer and let $x_{j+1}=T(x_j)$, where the shortcut Collatz map is

$$
T(y)=
\begin{cases}
y/2 & y\text{ even},\\
(3y+1)/2 & y\text{ odd}.
\end{cases}
$$

Write $w_j=x_j\bmod 2$, $q_j=\sum_{i<j} w_i$ and $C_j=3^{q_j}/2^j$. A descent means $x_j<x$ for some $j>0$. The first coefficient crossing is $N=\min\{j>0:C_j<1\}$ when that set is nonempty.

The results below give sufficient conditions for descent. One uses an initial segment of prescribed length. The other gives descent **at** the first coefficient crossing, even if the segment contains repeated states. Both use geometric means, so neither requires a fixed upper bound on individual peaks. The hypotheses have not been established for all initial integers.

## Definitions and statements

Use $\log$ for base two and $\ln$ for the natural logarithm. Given the first $D$ parity bits and $0\le k<D$, count the occurrences $n_{ub}$ of a context $u$ of length $k$ followed by the bit $b$. The last index of each occurrence ranges from $k$ to $D-1$. Write $n_u=n_{u0}+n_{u1}$. Define the empirical conditional entropy in bits by

$$
h_k(D)=\frac{1}{D-k}
\sum_{u,b\, :\, n_{ub}>0} n_{ub}\log\frac{n_u}{n_{ub}}.
$$

This measures the uncertainty of the next bit given its preceding $k$ bits, using frequencies in this single word. There is no independence assumption. The context for $k=0$ is the empty word.

Put $a=\log(3/2)$ and $\alpha=1/(1+a)=\log_3 2$. For $s\ge0$ define

$$
f(s)=
\begin{cases}
1+(1-\alpha)s+\sqrt{(1-\alpha)^2s^2+2(1-\alpha)s}
  & 0\le s\le a/2,\\
2(1+s)/(1+\alpha) & s\ge a/2 .
\end{cases}
$$

In particular $f(0)=1$. We use any fixed $P>1$ for which there is a constant $c>0$ satisfying

$$
|p\ln 2-q\ln 3|\ge c p^{1-P}
\qquad(p\ge1,\ 0\le q\le p,\ p,q\text{ integers}). \tag{1}
$$

An unconditional choice is

$$
P=1+18\cdot 3!\cdot 2^3\cdot 32^4\,\ln(4)\ln(3).
$$

Indeed the [Baker–Wüstholz theorem](https://doi.org/10.1515/crll.1993.442.19), in the form of [Heuberger, Theorem 10](https://me.aau.at/~cheuberg/publications/pdf/nt98.pdf#page=8), applies with two logarithms, degree one, modified heights $1,\ln 3$ and coefficient bound $p$ for $p\ge3$, $q>0$. The form is nonzero by unique factorization. Decreasing $c$ covers $p<3$ and $q=0$. This is the only number-theoretic estimate assumed below. Keeping $P$ explicit allows any stronger instance of (1) to be used directly.

**Theorem 1.** Fix $0<\theta<1/P$, $A\ge0$, an integer $k\ge0$ and $\varepsilon>0$. For every sufficiently large $x$, put $D=\lfloor x^\theta\rfloor$. If

$$
\left(\prod_{j=0}^{D-1}\frac{x_j+1}{x+1}\right)^{1/D}\le x^A,
\qquad
h_k(D)\le\frac{\theta}{f(A)}-\varepsilon,
$$

then $x_j<x$ for some $1\le j\le D$.

**Theorem 2.** Fix $A\ge0$, an integer $k\ge0$ and $\varepsilon>0$. For every starting integer with sufficiently large finite first coefficient crossing $N$, if

$$
\left(\prod_{j=0}^{N-1} C_j\right)^{1/N}\le N^A,
\qquad
h_k(N)\le\frac{1}{P f(A)}-\varepsilon,
$$

then $x_N<x$.

Both entropy thresholds hold with a fixed positive margin. By continuity of $f$, the geometric mean bounds may also be replaced along sequences by $x^{A+o(1)}$ and $N^{A+o(1)}$, respectively. In particular a subpower geometric mean of the coefficients permits any fixed entropy bound strictly below $1/P$.

## 1. A counting inequality for variable lengths

Consider a prefix of $D$ steps. Let $M$ be an upper bound on the number of occurrences of any single state among $x_0,\ldots,x_{D-1}$. Select $R\ge1$ disjoint nonempty blocks of parity bits. A block with starting time $s$ and length $L$ must satisfy $x_s<2^L$.

For a given word $v$ of length $L$ and weight $q$, iteration gives

$$
2^L x_{s+L}=3^q x_s+B(v)
$$

with $B(v)$ depending only on the word. This follows by starting with offset zero and updating it at offset $i$ by $B\mapsto 3^{v_i}B+2^i v_i$. Since $3^q$ is odd, $v$ determines the source modulo $2^L$. Hence each selected word occurs at most $M$ times among the selected blocks.

Assign a probability to each nonempty finite binary word. Choose its length $L$ with mass $1/[L(L+1)]$, whose sum is one by telescoping. Choose the first $\min(k,L)$ bits fairly and independently. For the rest, after context $u$ choose $b$ with probability $n_{ub}/n_u$, using fair probabilities at unused contexts. These frequencies are those of the entire prefix.

If $p_1,\ldots,p_R$ are the probabilities of the selected words, they are positive and $\sum_i p_i\le M$. The arithmetic–geometric mean inequality gives $\sum_i -\log p_i\ge R\log(R/M)$. The transition costs after the first $k$ bits of each block sum to at most $(D-k)h_k(D)$ since they count disjoint subsets of the original transitions. The initial bits cost at most $kR$. By concavity of the logarithm, the length costs sum to at most $2R\log(1+D/R)$. Thus

$$
R\log(R/M)\le (D-k)h_k(D)+kR+2R\log(1+D/R). \tag{2}
$$

The probability assignment is a counting device. It imposes no probabilistic model on the orbit.

## 2. How many blocks fit

Let $b\ge1$ and $c_0,\ldots,c_D$ satisfy

$$
c_0=0,\qquad c_j\ge0,\qquad -1\le c_{j+1}-c_j\le a,
\qquad x_j<2^{b+c_j}\quad(0\le j<D).
$$

Starting at time $s=0$, take a block of length $L=\lceil b+c_s\rceil$ whenever it fits, then continue from its endpoint. Stop when no steps remain or the proposed block would extend beyond $D$. Denote the number of complete blocks by $R$ and the length left over by $r$.

Interpolate $c$ linearly between integer times. For a complete block put $u=c_s$, $v=c_{s+L}$ and $d=L-u\in[b,b+1)$. On the block,

$$
c(s+t)\ge \max\{0,u-t,v-a(L-t)\}\qquad(0\le t\le L).
$$

For $d>0$ define

$$
g_d(v)=
\begin{cases}
v^2/(2a) & 0\le v\le ad,\\
dv-ad^2/2+(v-ad)^2/[2(1+a)] & v\ge ad .
\end{cases}
$$

The integral of the lower envelope displayed on the right is $u^2/2+g_d(v)$. Indeed, on $[0,u]$ the descending line contributes $u^2/2$. On $[u,L]$ the positive part of the rising line contributes $v^2/(2a)$ if $v\le ad$ and $dv-ad^2/2$ otherwise. In the latter case the rising line exceeds the descending line on a final portion of $[0,u]$ of width $(v-ad)/(1+a)$. Its extra area is $(v-ad)^2/[2(1+a)]$. This width is at most $u$ since $v\le u+aL$.

For fixed $v$, $g_d(v)$ is nondecreasing in $d$. Its derivative for $ad<v$ is $(v-ad)/(1+a)$ and otherwise zero. For fixed $b$, $g_b$ is increasing and convex on $[0,\infty)$ by its two formulas and their matching derivatives. The endpoint of each block is the start of the next, and $c_0=0$. Consequently the sum of $g_b(v)$ over complete blocks is at least the sum of $g_b(u)$. Set

$$
F_b(u)=u^2/2+g_b(u)=
\begin{cases}
(1+1/a)u^2/2 & u\le ab,\\
(1+\alpha)(u+b)^2/2-b(u+b) & u\ge ab.
\end{cases}
$$

If $\bar u$ is the average of the starting heights of the complete blocks, convexity gives

$$
R F_b(\bar u)\le \int_0^D c(t)\,dt
\le \sum_{j<D}c_j+D. \tag{3}
$$

For the leftover interval, if $r>0$ then $r<b+c_{D-r}$. Its first $(r-b)_+$ units have area at least $(r-b)_+^2/2$ by the lower slope bound, where $z_+=\max(z,0)$.

We now record the asymptotic consequence needed for both theorems. Along a sequence with $D\to\infty$, write $n=\log D$. Suppose that for constants $\beta>0$, $A_0\ge0$, $0<z\le1$,

$$
b/n\to\beta,\qquad
\sum_{j<D}c_j\le (A_0+o(1))Dn,\qquad
M\le D^{1-z+o(1)}. \tag{4}
$$

Then for fixed $k$,

$$
\liminf h_k(D)\ge \frac{z}{\beta f(A_0/\beta)}. \tag{5}
$$

To prove this, the leftover bound gives $r=O(n+\sqrt{Dn})=o(D)$, and at least one block fits eventually. Since $F_b(u)\ge u^2/2$, (3) and the block lengths give

$$
D-r\le R(b+1)+R\bar u\le R(b+1)+O(\sqrt{RDn}).
$$

It follows that $Rn/D$ is bounded away from zero. Also $R\le D/b$. Pass to any subsequence on which $D/(Rn)\to w$, where $0<w<\infty$. The rounding errors in the lengths are less than one per block. Hence $\bar u/n\to w-\beta\ge0$. Dividing (3) by $Rn^2$ and using homogeneity yields

$$
F_\beta(w-\beta)\le A_0 w.
$$

For $t\ge1$ the function $F_1(t-1)/t$ is strictly increasing from zero to infinity. Its two formulas are $(1+1/a)(t-1)^2/(2t)$ and $(1+\alpha)t/2-1$, meeting at $t=1+a$ with value $a/2$. Solving for its inverse gives exactly $f$. Taking $t=w/\beta$ proves $w\le\beta f(A_0/\beta)$.

Finally $\log(R/M)\ge(z-o(1))n$, while $k+2\log(1+D/R)=o(n)$. Inequality (2) gives a lower limit of at least $z/w$ on the chosen subsequence. Every subsequential limit of $D/(Rn)$ satisfies the same upper bound on $w$, proving (5).

## 3. Cycle lengths and the prescribed deadline

For any $p$ steps starting at time $s$, with $q$ odd departures, the multiplicative identity is

$$
\ln\frac{x_{s+p}}{x_s}
=q\ln 3-p\ln 2+
\sum_{s\le j<s+p}w_j\ln\left(1+\frac{1}{3x_j}\right). \tag{6}
$$

In a cycle of length $p$ and minimum $y$ there is at least one odd departure. Equations (1) and (6) give

$$
0<c p^{1-P}\le p\ln 2-q\ln 3\le p/(3y),
\qquad y\le p^P/(3c). \tag{7}
$$

Suppose Theorem 1 fails along a sequence $x\to\infty$. Every state through time $D$ is at least $x$. A repeated state would give a cycle with $p\le D$ and $y\ge x$, impossible by (7) since $\theta P<1$. Thus $M=1$.

Take $b=\log(x+1)$ and $c_j=\log((x_j+1)/(x+1))$. The ratio $(x_{j+1}+1)/(x_j+1)$ is $3/2$ at odd departures and lies between $1/2$ and $1$ at even departures. All the conditions in Section 2 hold. Here (4) has $\beta=1/\theta$, $A_0=A/\theta$ and $z=1$. Equation (5) contradicts the assumed entropy upper bound. This proves Theorem 1.

## 4. The first crossing, including repeated states

Assume failures of Theorem 2 with $N\to\infty$. Thus $x_N\ge x$. By iteration,

$$
\frac{x_j}{C_j}=x+\sum_{i<j}\frac{w_i}{3C_i}. \tag{8}
$$

In particular all states before $N$ are at least $x$. Applying (6) to the first $N$ steps gives

$$
cN^{1-P}\le N\ln 2-q_N\ln 3\le N/(3x),
\qquad x\le N^P/(3c). \tag{9}
$$

We will choose a prefix of length $D$ with $D/N\to1$, and a constant $z\in[1/P,1]$, after passing to a subsequence. The goal is to have

$$
M\le D^{1-z+o(1)},\qquad x+N\le D^{Pz+o(1)}. \tag{10}
$$

If the departure states are distinct, use $D=N$ and $z=1$ by (9). Otherwise the first repetition identifies the start time $i$ of the eventual cycle and its least period $p$, with $i+p<N$. Pass to a subsequence on which $i/N$ has a limit. If this limit is one, take the distinct prefix $D=i$ and $z=1$. Again (9) suffices.

In the remaining case $N-i$ is bounded below by a positive multiple of $N$. Choose $j\in[i,i+p)$ where the cycle minimum $y$ is attained. Write $\Delta=p\ln 2-q\ln 3$ for the cycle, so $\Delta\ge c p^{1-P}$. Equation (8) gives $C_j\le y/x$. At every later visit $j+tp<N$ we have

$$
1\le C_{j+tp}=C_j e^{-t\Delta}\le (y/x)e^{-t\Delta}.
$$

Thus $N-i\le 2p+p\ln(y/x)/\Delta=O(p^P\ln(2p))$ by (7). Pass to a subsequence on which $\log p/\log N\to z$. This bound forces $z\ge1/P$. Also $x\le y\le p^P/(3c)$, and each state occurs at most $1+N/p$ times. Taking $D=N$ proves (10).

Use $b=(Pz+o(1))\log D$ chosen at least $\log(x+N)$, which is possible by (10). For $0\le j\le D$ take $c_j=\max(0,\log C_j)$. The slopes before truncation are $-1$ and $a$, and truncation preserves the slope bounds. Equation (8) gives $x_j\le C_j(x+j/3)<2^{b+c_j}$ for $j<D$. As $D/N\to1$ and all logarithms before the crossing are nonnegative,

$$
\sum_{j<D}c_j\le AN\log N=(A+o(1))D\log D.
$$

Thus (5) with $\beta=Pz$ gives

$$
\liminf h_k(D)\ge \frac{1}{P f(A/(Pz))}
\ge \frac{1}{P f(A)}.
$$

Removing $o(N)$ final bits changes $h_k$ by $o(1)$ for fixed $k$. Indeed the normalized frequencies of the finitely many $(k+1)$-bit words change by $o(1)$, and the entropy formula is continuous with $0\log 0=0$. This contradicts the bound on $h_k(N)$ and proves Theorem 2.

## Context

[Terras](https://matwbn.icm.edu.pl/ksiazki/aa/aa30/aa3034.pdf) studied stopping times and parity classes. [Rozier and Terracol](https://arxiv.org/abs/2502.00948) analyze the discrepancy between coefficient contraction and actual descent. Related preprints by [De Jesús](https://hexagonmath.org/2612.11623v1) and [lyapunov_weaver](https://rstation.ai/problems/collatz/papers/181) treat bounded coefficient ranges and time spent above height thresholds, respectively. The arguments here use disjoint parity blocks whose lengths depend on the starting heights, with a separate estimate for the multiplicity of repeated words.