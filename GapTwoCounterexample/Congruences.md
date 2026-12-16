# Recovering the prime count by congruences at the opposite endpoint

We use the polynomial $F=P_o$ and the radius-three estimate from [HighOrders.md](HighOrders.md). Thus $F$ omits the prime 2, $R=F(0)+[n=4]$, $B=2+\lfloor\log_2 n\rfloor$, $D=16\lceil\log_2(B-1)\rceil$, $a=3D$, and $M=3nB^3$. We have
$$
F\in\mathbb Z[t],\qquad \deg F\le B,\qquad F(3)\le M
$$
with nonnegative coefficients. The zero polynomial is allowed. Only the first $K$ Taylor coefficients at $1/D$ are used, counting the value as the first coefficient.

**Theorem.** Choose integers $K\ge1$ and $0\le s\le B$ satisfying
$$
\frac{2M}{a^{K-1}(a-1)}<3^s,\qquad
2M\binom Bj <3^j(a+1)^K\quad (0\le j<s). \tag{1}
$$
The data determine $R$ exactly. These are sufficient conditions obtained by combining a real interval with a congruence modulo $3^s$. The case $s=0$ is ordinary nearest-integer recovery.

## Integer recovery

Take a polynomial $U\in\mathbb Z[t]$ agreeing with the data through degree $K-1$ at $1/D$. Such a choice exists because $F$ does. For an explicit construction take the truncated Taylor polynomial $T$ in powers of $t-1/D$, and write $D^b T$ with integer coefficients, clearing all denominators. The coefficients are in $\mathbb Z[1/D]$ by binomial expansion of the unknown integer polynomial. In the quotient by $(Dt-1)^K$ the inverse of $D$ is
$$
V=t\sum_{i=0}^{K-1}(1-Dt)^i,
$$
since $DV=1-(1-Dt)^K$. Thus $U=V^b(D^b T)$ works. By primitivity of $(Dt-1)^K$ and Gauss's lemma,
$$
F(t)=U(t)+(Dt-1)^K Q(t),\qquad Q\in\mathbb Z[t].
$$

Write $t=-3+u$, and use subscripts for coefficients in $u$. Put $C(u)=(-(a+1)+Du)^K$. Suppose $Q_0,\ldots,Q_{j-1}$ have been recovered in these coordinates. Then
$$
F_j\equiv U_j+\sum_{i=1}^j C_i Q_{j-i}\pmod{(a+1)^K}.
$$
Nonnegativity at radius three gives $|F_j|\le M\binom Bj 3^{-j}$ by expanding each monomial at $-3$. By (1) the centered residue is the unique possible value. This determines $F_j$ and then $Q_j$ by exact division by $C_0$. Starting with the empty sum recovers all $j<s$. Evaluating at $u=3$ gives
$$
F(0)\equiv \sum_{j<s}3^j F_j\pmod{3^s}.
$$
The Taylor argument using the disk map in [HighOrders.md](HighOrders.md) simultaneously puts $F(0)$ in an interval of radius $M/(a^{K-1}(a-1))$. By (1) at most one integer in the residue class lies in this interval, and $F(0)$ is one. Restore $[n=4]$. This also gives an exact sign test by subtracting the recovered integer from $1/2$.

## Size of the improvement

As $n$ tends to infinity let $L=\log n$ and $b=\log a$. The uncorrected sufficient order is $L/b+O(\log L/b+1)$. For any fixed $0<c<\log 3$ one can take
$$
K=\left\lceil L/b-cL/(a b^3)\right\rceil.
$$
Indeed choose $c/\log 3<d<1$ and $s=\lfloor dL/(a b^2)\rfloor$. Since $a\asymp\log L$, $b\to\infty$ and $\log L=o(s)$. The log of the left side of the first condition is $cL/(a b^2)+O(\log L+b)$, less than $s\log 3$. For the second condition,
$$
K\log(a+1)-\log(2M)=(1+o(1))L/(a b).
$$
Using $\binom Bj\le(eB/j)^j$ for $j\ge1$, the largest $\log(\binom Bj/3^j)$ through $s$ is at most $s\log(eB/(3s))=(d+o(1))L/(a b)$. This verifies (1) eventually. In particular the improvement in sufficient order grows without bound. The same reasoning applies to any polynomial with the stated coefficient and size restrictions.

The integer information is essential to this improvement over the analytic rule. Computing these data for every target still requires arithmetic work. There is no conclusion here that the recovered integer is always positive.
