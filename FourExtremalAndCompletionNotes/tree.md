# Saturation and parity in extremal degree–eccentricity trees

For a tree of order $n$ and exact maximum degree $\Delta\ge3$, maximize
$\sum_v d(v)^a e(v)^b$, where $e$ denotes eccentricity, $a<0$ and $b>0$.
All three parameters are fixed. We refine the bounded-error diameter estimate of Bhaskar [2] to a discrete selection law. In the interior regime an incompletely filled branching vertex eventually costs more than rounding the optimum to a fully filled configuration. Two separate parity effects survive that rounding.

## Setup and main result

Put $N=n-1$, $m=\Delta-2$, $A=2^a$, $W_r=r+(2+r)^a-A$, $W=W_m$, $f(t)=t^b$, and

$$
\gamma=1+1/(2m),\quad y=\gamma x-1/(2m),\quad
P=W+A(1-2^{-b-1}),\qquad
F(x)=\frac{2}{b+1}(Px^{b+1}-Wy^{b+1}).
$$

Write $u=1/(m+1)$. On $[u,1]$, $F$ has a unique maximum $s$ since
$F'(x)/(2x^b)=P-\gamma W(y/x)^b$ strictly decreases and $y/x$ runs from $1/2$ to $1$.
Our principal case is $2^{-b}<P/(\gamma W)<1$, when

$$
s=(2m+1-2m(P/(\gamma W))^{1/b})^{-1}.
$$

For $i,j\in\{0,1\}$ define

$$
G(x)=(2-A)f(x)+(2m-W)(f(x)-f(y)),
$$

$$
H_{ij}(x)=\frac A6(f'(x)-f'(x/2))+\frac{iA}{4}f'(x/2)
+\frac W6(f'(x)-f'(y))-\frac{jW}{4}f'(y).
$$

**Theorem.** Suppose $F'(s)=0$, allowing equality at either endpoint. Set
$K=-F''(s)>0$, $t=Ns+G'(s)/K$. For all sufficiently large $n$, every optimal diameter satisfies
$D=N-mq$ with $1\le q\le\lfloor(N-1)/(m+1)\rfloor$ an integer. In the canonical maximizing tree all internal path degrees therefore belong to $\{2,\Delta\}$. Write $i=D\bmod 2$, $j=q\bmod 2$. The maximum equals

$$
N^{b+1}F(s)+N^bG(s)+N^{b-1}
\left(\frac{G'(s)^2}{2K}+\max_q\left\{H_{ij}(s)-\frac K2(D-t)^2\right\}\right)
+O(N^{b-2}).
$$

For each parity of $q$, retain the two allowed diameters bracketing $t$, or the nearest endpoint outside the range. These at most four candidates contain **all** exact optimizers for large $n$. Their exact scores are given below. The displayed approximation alone need not decide a near tie.

## Proof

We use the finite extremal theorem [2, Theorem 2.4], also [1, Theorem 4.6] for $b\ge1$. Its canonical candidates have diameter $D$ with $m\le N-D\le m(D-1)$. Write $N-D=mq+r$, $0\le r<m$. Fill the internal vertices of a diametral path in decreasing eccentricity order with $m$ extra leaves apiece, then $r$ on the next vertex if needed. With $e_k=D-\lceil k/2\rceil$ and $g(z)=f(z+1)-f(z)$ the exact score is

$$
U_D=2f(D)+A\sum_{k=1}^{D-1}f(e_k)
+W\sum_{k=1}^q f(e_k)+m\sum_{k=1}^q g(e_k)
+W_r f(e_{q+1})+r g(e_{q+1}),
$$

omitting the last two terms if $r=0$. This follows by adding the change at each parent and its new leaves.

Here are the summation details. For $z=D-l/2$, $p=l\bmod 2$, $0\le l\le D-1$,

$$
\sum_{k=1}^l f(e_k)=2\int_z^D f+f(z)-f(D)
+\frac{f'(D)-f'(z)}6-\frac p4 f'(z)+O(N^{b-2}),
$$

$$
\sum_{k=1}^l g(e_k)=2(f(D)-f(z))+O(N^{b-2}).
$$

For even $l$ the first identity follows from the trapezoid rule with endpoint derivative correction on each unit interval (Taylor remainder bounded by a constant times $\sup|f'''|=O(N^{b-3})$). The second telescopes. For odd $l$ average the even formulas at $l-1,l+1$, extending the paired sequence by one term if necessary. The symmetric half-step average of the integral term contributes $-f'(z)/4$ beyond its central value. All arguments are comparable to $N$. For the path sum use $l=D-1$ and expand at $D/2$, giving

$$
2\int_{D/2}^D f-f(D)+\frac{f'(D)-f'(D/2)}6+\frac i4 f'(D/2)+O(N^{b-2}).
$$

With $x=D/N$ we have $D-q/2=Ny+r/(2m)$. Hence uniformly

$$
U_D=N^{b+1}F(x)+N^b[G(x)-L_r f(y)]+O(N^{b-1}),
\qquad L_r=rW/m-W_r.
$$

Strict convexity of $v\mapsto (2+v)^a$ gives $L_r>0$ for $0<r<m$. For completeness, the expansion recovers the bounded-distance estimate of [2]. There is $c>0$ with $F(s)-F(x)\ge c(x-s)^2$ throughout the interval by uniqueness and either negative second derivative at stationarity or strict one-sided slope. Compare an optimizer to a feasible diameter with zero remainder within bounded distance of $Ns$. In the stationary case its leading loss is $O(N^{b-1})$. Dropping the optimizer's nonnegative penalty and using Lipschitz continuity of $G$ gives $c|D-Ns|^2\le C(1+|D-Ns|)$ for a fixed $C$. In the strict boundary case use instead $F(s)-F(x)\ge c|x-s|$ and comparison loss $O(N^b)$, again giving bounded distance.

When $F'(s)=0$, the derivative sign formula gives $K>0$. There is a feasible $r=0$ diameter within bounded distance of $Ns$, even at the endpoints. Its leading loss is only $O(N^{b-1})$ by stationarity. The positive $N^b$ penalty therefore excludes every nonzero remainder among the bounded-distance contenders.

For $r=0$ the summation identities give the next term $N^{b-1}H_{ij}(x)$ with error $O(N^{b-2})$. Taylor expansion for $D=Ns+O(1)$ and completion of the square give the theorem. Within each parity class the grid spacing is $2m$ and $i$ is fixed. Any point beyond the bracketing pair loses at least $K(2m)^2/2$ in the quadratic score against a nearer point on its side. This dominates the normalized error. Both parity classes have representatives a bounded distance from $Ns$, so the same expansion applies to their quadratic winners. $\square$

## Two consequences

**Strict boundary regimes.** If $F'(1)>0$, the unique winning diameter is eventually $N-m$. Indeed its remainder vanishes and every smaller contender loses at least $F'(1)N^b+O(N^{b-1})$. If $F'(u)<0$, set $D_0=\lceil(N+m)/(m+1)\rceil$. Eventually only $D_0,\ldots,D_0+m-1$ can win. Among them one may discard all except minimizers of

$$
-F'(u)(D-D_0)+L_{(N-D)\bmod m}f(u/2).
$$

This follows from the uniform expansion at bounded distance, since each additional step of $m$ preserves the penalty and decreases the score. The finite list of possible positive gaps in the displayed comparison is bounded away from zero whenever nonempty.

**Frequency of odd fills.** Suppose $s$ is interior and irrational. On the subsequence $N\equiv h\pmod 2$, put $B_j=H_{(h-mj)\bmod 2,j}(s)$. Then the limiting fraction of orders with an odd optimal $q$ is

$$
\max\left(0,\min\left(1,\frac12+\frac{B_1-B_0}{Km^2}\right)\right).
$$

Indeed $(N-t)/m$ is uniformly distributed modulo two on this subsequence by irrational rotation (each nonconstant Fourier average tends to zero by the geometric sum formula). Its distance $w$ to the even integers is uniform on $[0,1]$, and the odd distance is $1-w$. Odd wins when $B_1-B_0>Km^2(1/2-w)$ up to an error tending to zero. Arbitrarily small fixed neighborhoods of the threshold have arbitrarily small limiting frequency, so ties do not affect the answer.

## References

1. D. Rupnik Poklukar, [Extremal Trees for Degree-Eccentricity Indices](https://arxiv.org/abs/2612.16448v1), 2026.
2. A. Bhaskar, *Sharp bounds for the degree-eccentricity index of trees with prescribed maximum degree*, manuscript, revision of 21 December 2026, Sections 2 and 4.
