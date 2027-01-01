# Missing Fibonacci residues and the loss of abelian complexity

We answer [Yubo Ding, §7, Question 3](https://arxiv.org/pdf/2612.29266#page=15) for the arithmetic-progression balanced family. We distinguish a missing block difference from a missing letter-count vector. These phenomena can occur at different lengths.

Let $m\ge2$, $G=\mathbb Z/m\mathbb Z$, $F_0=0,F_1=1,F_{i+2}=F_{i+1}+F_i$. Write $T=\{F_i\bmod m:i\ge0\}$ and $H=G\setminus T$. The aligned block at index $k=\sum k_i m^i$ runs once around $G$ in order starting at $B(k)=\sum k_i F_i\bmod m$. Put

$$
\Delta(q)=\{B(k+q)-B(k):k\ge0\}.
$$

**Theorem.** Some positive offset has incomplete coverage exactly when $H$ is nonempty. The moduli with full coverage at every positive offset are precisely

$$
m=5^u v,\quad u\ge0,\qquad
v\in\{1,2,4,6,7,14\}\cup\{3^j:j\ge1\}.
$$

Each defective modulus has infinitely many defective offsets, but these have density zero with a power saving.

## The exact difference set

For $q=\sum_{i=0}^e d_i m^i$ with $d_e>0$, let $C(q)$ consist of the sums $\sum_{j=1}^e c_j F_j$ in $G$ with binary $c_j$, $c_0=0$, subject to

$$
d_i=0\ \Longrightarrow\ c_{i+1}\le c_i,\qquad
d_i=m-1\ \Longrightarrow\ c_{i+1}\ge c_i\qquad(0\le i<e).
$$

Then, using set addition,

$$
\Delta(q)=B(q)-F_{e+2}+T+C(q).
$$

Indeed the $c_i$ are incoming carries in $k+q$. The constraints are exactly those needed to choose the successive digits of $k$. Outgoing carries drop out modulo $m$ at their own positions, so the difference is $B(q)+\sum_{j\ge1} c_jF_j$. The top nonzero digit of $q$ can always launch or continue a carry. Above it one may have any positive length $s$ of consecutive incoming ones before stopping. Their sum is $F_{e+s+2}-F_{e+2}$. The Fibonacci pair is purely periodic modulo $m$ by invertibility of the recurrence. Thus this tail gives exactly $T-F_{e+2}$, which already includes the contribution from zero length.

In particular $0\in C(q)$, so a translate of $T$ is always present. For $q=cm^e$, $1\le c<m$, we have $C(q)=\{0\}$ and the exact missing set is $H+cF_e-F_{e+2}$. This proves the equivalence, and the displayed list is [S. A. Burr's Fibonacci completeness theorem](https://www.fq.math.ca/Scanned/9-5/burr.pdf), also [recalled by Avila and Chen](https://www.fq.math.ca/Papers1/51-2/AvilaChen.pdf).

In fact every translate of $H$ occurs infinitely often as an exact missing set. For exponents congruent to 1 modulo the Pisano period the shifts $c-2$ cover everything except $-2$. Exponents congruent to 2 with $c=1$ give $-2$.

## Which remainders can lose a vector?

The abelian complexity counts distinct vectors of letter multiplicities of factors of a specified length. For length $qm+r$, $q\ge1$, $0\le r<m$, compare this count with the full-coverage value in [Ding's Theorem 1](https://arxiv.org/pdf/2612.29266#page=5), where both difference sets are unrestricted. Put

$$
h=m-r,\quad I_0=\{1,\ldots,h-1\},\quad I_1=\{h+1,\ldots,m-1\},
\quad \tau(t)=[-r-t]_m.
$$

Here brackets take least residues. The involution $\tau$ preserves each interval.

**Remainder criterion.** At a given remainder $r$, a loss occurs for some $q\ge1$ if and only if

$$
\tau(t)-t\in H-H\qquad\text{for some }t\in I_0\cup I_1.
$$

Whenever possible it occurs infinitely often. For instance if $H\ne\varnothing$ and $h$ is even, take $t=h/2$. In particular every defective modulus loses complexity at some remainder by taking $r=m-2$.

To prove this, let a factor begin at offset $s$ of block $k$, $0\le s<m$, and write $x=B(k)$, $\epsilon=\mathbf1_{s\ge h}$, $y=B(k+q+\epsilon)$. Let $I(x,l)$ denote the indicator of the cyclic interval of length $l$ starting at $x$. After subtracting $q\mathbf1$, the factor's count vector is

$$
V=\epsilon\mathbf1-I(x,s)+I(y,s+r-\epsilon m).
$$

Any $x$ and any difference $y-x\in\Delta(q+\epsilon)$ are jointly realizable. Starting with a witness to the difference, add a digit sufficiently far above both indices at a position of Fibonacci weight 1 modulo $m$. This translates both starts by an arbitrary common amount.

The cyclic differences $V_j-V_{j-1}$ have positive and negative positions before cancellation given by the multisets

$$
A=\{y,x+s\},\qquad D=\{x,y+s+r\}.
$$

These differences and the coordinate sum $r$ determine $V$. After any cancellation the result is an interval indicator of length $r$ or the zero vector for $r=0$, since the directed distance from the remaining start to the end is $r$ modulo $m$. All such vectors occur with $s=0$.

Otherwise $A,D$ are disjoint and $\sum D-\sum A=r$ in $G$. Conversely any two disjoint two-element multisets satisfying this congruence occur under full coverage. Choose $x$ from $D$ and $y$ from $A$, and take $s$ to be the other element of $A$ minus $x$ modulo $m$. The other end is then $y+s+r$. Disjointness excludes 0 and $-r$ for both $s$ and $t=[y-x]_m$. The four choices of labels give the pairs

$$
(t,s),\quad(s,t),\quad(\tau(s),\tau(t)),\quad(\tau(t),\tau(s)).
$$

The first coordinate is the required difference and the second is the starting offset. Write $S_i=G\setminus\Delta(q+i)$. For $t\in I_i$, $s\in I_j$ the vector is therefore lost exactly when

$$
t,\tau(t)\in S_j,\qquad s,\tau(s)\in S_i.
$$

Since each missing set is contained in a translate of $H$, the criterion is necessary. Conversely, take a translate containing $t,\tau(t)$ with $t\in I_i$. Realize it as $S_i$ by choosing $q+i$ among the arbitrarily large single-digit offsets above. Take $s=t$, $x=0$, $y=t$. The starts $t,t$ and ends $0,2t+r$ are disjoint, and every labeling fails. This proves sufficiency.

## Exact loss and rarity

Set $D_{ij}=\{t\in I_i:t,\tau(t)\in S_j\}$, $N_{ij}=|D_{ij}|$, and $f_i=|\{t\in D_{ii}:t=\tau(t)\}|$. The loss is

$$
\frac m4\left(\sum_{i,j=0}^1 N_{ij}N_{ji}
+2\sum_{i=0}^1 N_{ii}+\sum_{i=0}^1 f_i\right).
$$

Indeed choose $x$ freely and $t\in D_{ij},s\in D_{ji}$. The four labelings yield half as many distinct choices for repeated starts ($t=s$) and again half for repeated ends ($t=\tau(s)$). Weight each choice by $(1+\mathbf1_{t=s})(1+\mathbf1_{t=\tau(s)})/4$ and sum, using invariance under $\tau$. For $q=0$ and positive length the same reasoning applies with $S_0=G\setminus\{0\}$, subtracting the expression with this same $S_0$ and $S_1=\varnothing$ because the short-length baseline retains $\Delta(0)=\{0\}$.

Finally let $L$ be the Pisano period and $A_0=m^L-(m-1)m^{L-2}$. Then

$$
\#\{1\le q<X\mid \Delta(q)\ne G\}
=O_m\left(X^{\log_{m^L} A_0}(1+\log X)^{m-2}\right).
$$

Partition the base-$m$ digits padded to a multiple of $L$ into blocks from the low end. In any block beginning with a nonzero digit and then a zero, one can independently launch a carry and stop it immediately, or do neither. Its contribution is $F_{i+1}=1\bmod m$ for $i\equiv0\bmod L$. With $m-1$ such blocks these choices alone give full coverage. Otherwise at most $m-2$ blocks are of this type, and each other block has $A_0$ choices. Counting their positions proves the bound. Its exponent is below 1, and the same estimate for losses follows by considering $q$ and $q+1$.
