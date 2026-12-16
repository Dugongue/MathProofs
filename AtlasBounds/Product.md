# An arithmetic product for the square-lattice connective constant

We give an absolutely convergent product with an explicit truncation bound. Its factors use a fixed expression in integer arithmetic, powers, floor division and bitwise intersection. No coefficients from walk tables, optimization problems or implicitly defined roots are needed. The arithmetic packs exponentially many paths into the bits of an integer. The product is an exact representation of $\mu$. It leaves open a simpler evaluation such as the [honeycomb lattice value of Duminil-Copin and Smirnov](https://arxiv.org/abs/1007.0575).

For $n\ge1$ let $A(n)$ be the integer expression in Section 2. Write $s=i+j$. Then

$$
\boxed{\displaystyle\mu=4\prod_{i,j\ge1}
\left(\frac{A(i+j)}{A(i)A(j)}\right)^{2/((s-1)s(s+1))}.}
$$

For the partial product $P_N$ including the factor four and all $s\le N$, we have

$$
0\le\log(P_N/\mu)\le
\frac{2}{N+1}\left(\log(16(N+1))+4\sqrt{N+2}\right).
$$

Thus truncation at $N=4^k$ gives error $O(2^{-k})$ without unknown constants. The two-root method in [the spatial decomposition](Walks.md) gives a different certificate that also controls strip approximations.

## 1. Why these exponents work

We show below that $A(n)$ counts all self-avoiding walks from zero of length $n$. The ratio in each factor is the probability that two independently sampled uniform walks join without a collision, by translating the second to the end of the first. These probabilities are at most one. For $1\le l\le N$ the coefficient of $\log A(l)$ in $\log P_N$ is

$$
\frac{2}{l(l+1)}
-\sum_{s=l+1}^N\frac4{(s-1)s(s+1)}
=\frac{2}{N(N+1)}.
$$

For $l=1$ the initial factor supplies the first term. Thus the logarithm is a weighted mean of $\log A(l)/l$ with weights proportional to $l$. Submultiplicativity gives the limit and the lower bound. Since the logarithms of all factors after four are nonpositive, their series converges absolutely.

For completeness use the classical Hammersley–Welsh unfolding as reviewed in [Lu, Section 1](https://arxiv.org/pdf/2612.12470v2). For a walk starting strictly below all other vertices, split at the last highest point, then the last lowest point of the remaining walk and so on. The positive spans decrease strictly since each preceding extreme is visited for the last time. Reflect descending pieces vertically to obtain a bridge, keeping horizontal coordinates. Each new piece lies strictly above its starting level after its first vertex. Thus the result is self-avoiding and the spans recover the cuts as last visits to the partial sums. Bridge counts at length $l$ are at most $\mu^l$ by concatenation with fixed length.

The number of possible lists is at most

$$
e^{t l}\prod_{a\ge1}(1+e^{-ta})\le\exp(t l+1/t)=\exp(2\sqrt l)
$$

at $t=1/\sqrt l$, using the geometric series. Split a general $l$-step walk at its first lowest vertex, reverse the prefix and prepend a step from one level below to each part. The two strict walks and the original split time recover the input up to translation. Consequently

$$
A(l)\le(l+1)\mu^{l+2}\exp(4\sqrt{l+2}).
$$

Using $\mu\le4$ and summing the logarithmic excess with coefficient $2/(N(N+1))$ proves the error bound.

## 2. A formula with no variable-length sums

Write $\land$ for bitwise AND and $\div$ for floor division. Remainders use ordinary nonnegative residues. Put

$$
G(b,r)=\frac{b^r-1}{b-1},\qquad
J(b,r)=\frac{(r-1)b^{r+1}-rb^r+b}{(b-1)^2}.
$$

Their coefficients in powers $b^i$ are one and $i$ respectively for $0\le i<r$. Define

$$
\begin{aligned}
m&=n+1,\quad l=n+2,\quad f=4^n,\quad B=2^{2n+5},\quad H=B^{l^2+1},\\
R&=G(H,f),\quad X=J(H,f),\quad G_0=G(B,m),\quad G_1=G(B^l,m),\\
D&=(B/2)G_0G_1 R.
\end{aligned}
$$

For $s=0,n$ put

$$
\begin{aligned}
x_s&=(X\div 2^s)\land((2^n-1)R),\\
y_s&=(x_s G(B/2,n))\land(G(B,n)R),\\
w_s&=(B y_s G_0)\land((B-1)G_0 R),\\
p_s&=2w_s+(nG_0-J(B,m))R.
\end{aligned}
$$

For $p=p_s$ define

$$
\begin{aligned}
u&=pG_1,\qquad
v=\left((pG(B^{l-1},m))\land((B-1)G_1R)\right)G_0,\\
E(p)&=((D+u-v)\land(D+v-u)\land D)\div(B/2).
\end{aligned}
$$

Finally set

$$
\begin{aligned}
Y&=E(p_0)\land E(p_n),\\
S&=\left((Y G(B,l^2))\div B^{l^2-1}\right)\land((B-1)R),\\
A(n)&=f-\left(\left(((S+(B/2-m-1)R)\land((B/2)R))\div(B/2)\right)\bmod(H-1)\right).
\end{aligned}
$$

## 3. Decoding

Each base-$H$ digit of $X$ contains its own index $0,\ldots,f-1$. The two halves of that index specify signs in the two coordinates $x+y,x-y$ of the walk. Each step independently chooses one of the four pairs of signs. The transformation is invertible on these walks. A one bit means a positive step.

For each sign word $x_s$, multiplication by $G(B/2,n)$ puts its bit $i$ at the units position of the $i$th base-$B$ digit, together with other bits that the mask deletes. Copies have bit spacing $2n+4$ and width $n$, so they do not interfere. Multiplying by $BG_0$ and retaining the first $m$ digits forms the successive counts of positive signs, starting at zero. Thus digit $i$ of $p_s$ stores $n$ plus the corresponding rotated coordinate after $i$ steps.

At digit $i+lj$ with $0\le i,j<m$, the two words $u,v$ give coordinates at times $i,j$. Indeed the filter defining $v$ keeps exponents $i+(l-1)j$ divisible by $l$, which forces $i=j$. The guard value $B/2$ exceeds any absolute difference. The two guarded comparisons therefore give a common high bit exactly at equality. Taking the intersection for both directions detects repeated positions.

The geometric multiplier defining $S$ sums the flags into digit $l^2-1$ of each record before alignment. The sum is at most $m^2<B/2$ and includes all $m$ diagonal pairs. Disjoint records have spacing $l^2+1$, so no foreign flag enters that window. The final threshold counts records with at least $m+1$ equal ordered pairs. Reduction modulo $H-1$ adds these flags without wraparound since $f<H-1$. Subtraction from $f$ counts precisely the self-avoiding walks.

All packed words have $O(4^n n^3)$ bits. The fixed operation count uses unbounded integers and says nothing about constant running time. The accompanying program checks the formula by independent generation through length eight, giving $4,12,36,100,284,780,2172,5916$. A separate finite-domain elimination checks lengths two through five.

[Back to overview](README.md)
