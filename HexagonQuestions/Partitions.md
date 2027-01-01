# All minimizers for bounded partitions in the first block above the square

Let $\ell\ge2$, $0\le r\le\ell-2$ and $k=\ell^2+r$. Write $b(n)$ for the number of expansions of $n$ in powers of $\ell$ with digits in $\{0,\ldots,k\}$, and put $b(n)=0$ for $n<0$.

**Theorem.** For every $m\ge2$ the complete set of minimizers of $b$ on the integers in $[\ell^m,\ell^{m+1})$ is

$$
\{\ell^m+r+1,\ldots,\ell^m+\ell-1\}.
$$

These are also the only minimizers on the whole tail $n\ge\ell^m$. This proves [Conjecture 8.8 of *Growth Exponents of Bounded $\ell$-ary Partition Functions*, Hexagon 2612.07617v2](https://hexagonmath.org/pdf/2612.07617v2#page=38). The argument combines the recurrence at powers of the base with a comparison of sliding sums. Single coefficients can decrease when a digit passes $r$, which makes the sums useful.

## The two adjacent sums at a power

Set $S(t)=\sum_{j=0}^{\ell-1} b(t-j)$. Counting choices of the units digit gives, for $0\le e<\ell$,

$$
b(\ell t+e)=S(t)+\mathbf 1_{e\le r}\,b(t-\ell). \tag{1}
$$

Thus with $a=\min(e+1,r+1)$ we have

$$
S(\ell t+e)=(e+1)S(t)+(\ell-1-e)S(t-1)
+a b(t-\ell)+(r+1-a)b(t-\ell-1). \tag{2}
$$

Indeed the last $\ell$ arguments use each residue once, with $e+1$ of them in the block starting at $\ell t$.

At level $j\ge0$, put $N=\ell^j$ and define

$$
P_j=S(N),\quad Q_j=S(N-1),\quad D_j=P_j-Q_j,
\quad R_j=b(N-\ell),\quad C_j=b(N-\ell-1).
$$

Write $B_j=b(\ell^{j-1}-1)$ for $j\ge1$, so $B_1=1$. At level zero $P_0=2$, $Q_0=1$, $R_0=C_0=0$. For $j\ge1$, writing $M=\ell^{j-1}$, (1) gives

$$
B_{j+1}=Q_{j-1},\qquad R_j=Q_{j-1}+C_{j-1},\qquad
C_j=S(M-2)=Q_{j-1}-B_j+C_{j-1}.
$$

In particular $B_{j+1}-C_j=B_j-C_{j-1}=1$ and $R_j-C_j=B_j$. Also

$$
Q_j=\ell Q_{j-1}+(r+1)C_{j-1},\qquad
D_j=b(N)-R_j=b(M)-C_{j-1}.
$$

The first identity sums (1) over the preceding full block. The last uses $b(N)=b(M)+Q_{j-1}$. Consequently

$$
\begin{aligned}
&B_1=B_2=1,\qquad B_{j+2}=\ell B_{j+1}+(r+1)(B_j-1),\\
&D_1=1,\qquad D_{j+1}=D_j+B_j\qquad(j\ge1).
\end{aligned} \tag{3}
$$

For the second recursion, subtract $b(M)-C_{j-1}$ from $b(N)-C_j$. In particular $D_j>0$.

We will need the following estimates for $E_j=D_{j+1}-\ell D_j=B_j-(\ell-1)D_j$, $j\ge1$.

$$
E_j<(r+1)D_{j-1},\qquad
2E_j\le\ell D_j,\qquad D_{j+1}\le(\ell+1)D_j. \tag{4}
$$

Indeed $E_1=2-\ell$, $E_2=E_3=3-2\ell$. For $j\ge2$,
$E_{j+1}-E_j=(r+1)(B_{j-1}-1)$, giving the first bound by (3). For $\ell\ge3$ and $j\ge4$ we have $D_j\ge2D_{j-1}$, since $B_3=\ell$ and $D_3=3$ give this at $j=4$, and $B_{i+1}\ge\ell B_i$ for $i\ge2$ propagates $B_i\ge D_i$. For $\ell=2$ the second bound follows already from $E_j<D_{j-1}\le D_j$. This proves the second estimate in all cases. For the third, $B_j\le\ell D_j$ follows for $j\ge3$ from (3) and $B_{j-1}+B_{j-2}\le D_j$, with the initial cases immediate.

## A strict minimum for the sliding sum

We prove simultaneously at every level $j\ge1$ that

$$
S(t)>P_j\quad(t>N),\qquad
S(t)\ge P_j+D_j/3\quad(t>N,\ r\ge1). \tag{5}
$$

At level zero $S(t)\ge P_0=2$ for $t\ge1$, since every nonnegative integer has an ordinary expansion. For $r\ge1$ we have $\ell\ge3$, so $S(t)\ge3$ for $t>1$. At level one $P_1=\ell+1$ and $D_1=1$. All values $b(t)$ for $t\ge\ell$ are at least two by (1). For $t>\ell$ at least two such values occur in $S(t)$, giving the base case.

Suppose (5) holds through $j$. We record some consequences at level $j$, using $N=\ell^j$, $M=N/\ell$ as above.

* For $z\ge N-\ell$, (1) gives $b(z)\ge Q_{j-1}=C_j+1$, since the quotient is $M-1$ or at least $M$. For $z\ge N$ this improves to $b(z)\ge P_{j-1}=C_j+1+D_{j-1}$.
* For $1\le i<\ell$, (2) gives the exact local formula

$$
S(N+i)-P_j=iD_{j-1}+\min(i,r)(R_{j-1}-C_{j-1}). \tag{6}
$$

In particular for $r\ge1$ this difference is at least $D_j$, by (3) or directly at level one.

For $r\ge1$ the same lower bound $D_j$ holds throughout $1\le i\le2\ell$. It remains to justify this for $j\ge2$ and $\ell\le i\le2\ell$. Write $i=\ell+h$, $0\le h<\ell$. In (2) use $t=M+1$, $e=h$. Both last coefficients $b(M+1-\ell)$ and $b(M-\ell)$ equal $R_{j-1}$ by (1), since $r\ge1$. Also $S(M+1)\ge P_{j-1}+D_{j-1}$ by (6). Subtracting (2) at $t=M,e=0$ gives a difference at least

$$
(\ell+h)D_{j-1}+rB_{j-1}\ge D_j.
$$

For $i=2\ell$ use $t=M+2,e=0$. Now $S(M+2)\ge P_{j-1}$ and the term with coefficient $\ell-1$ uses $S(M+1)\ge P_{j-1}+D_{j-1}$. The last two terms have sum at least $C_{j-1}+rR_{j-1}$ by the first bullet at level $j-1$ for $b(M+2-\ell)$ and the preceding equality $b(M+1-\ell)=R_{j-1}$. The difference is at least

$$
2(\ell-1)D_{j-1}+(r-1)B_{j-1}\ge D_j
$$

by (4), as $\ell\ge3$. For $j=1$ the bound throughout this range was proved in the base case.

We now pass to level $j+1$. Formula (6) there handles the first $\ell-1$ offsets independently of the induction claim at the new level. For the rest write the argument as $\ell t+e$ with $t>N$. Define $g(t)=S(t)-P_j$. Subtract (2) at $N,0$ from (2) at $t,e$. The result is

$$
\begin{aligned}
S(\ell t+e)-P_{j+1}
={}&(e+1)g(t)+(\ell-1-e)g(t-1)-E_j\\
&+a(b(t-\ell)-C_j)+(r+1-a)(b(t-\ell-1)-C_j).
\end{aligned} \tag{7}
$$

Both differences in the second line are nonnegative by the first bullet.

If $r=0$, then $a=1$. For $N<t<N+\ell$ we have $g(t)\ge D_{j-1}$ by (6). For $t\ge N+\ell$ we have $b(t-\ell)-C_j\ge D_{j-1}$. Either gain strictly exceeds $E_j$ by (4).

Suppose $r\ge1$. If $t=N+1$, both coefficients in the second line of (7) multiply $B_j$. Since $g(t)\ge D_j$, the gain is at least $\ell D_j+rB_j\ge D_{j+1}$. If $N+2\le t\le N+2\ell$, both sliding sums have gain at least $D_j$ by the local bounds. Thus (7) is at least

$$
\ell D_j-E_j\ge D_{j+1}/3
$$

by (4). Finally if $t\ge N+2\ell+1$, the quotients of $t-\ell$ and $t-\ell-1$ on division by $\ell$ are both at least $M+1$. By (1) and (5) at level $j-1$, both coefficients $b$ are at least $P_{j-1}+D_{j-1}/3$. Thus (7) is at least

$$
\ell D_j/3-E_j+\tfrac43(r+1)D_{j-1}\ge D_{j+1}/3
$$

by (4). This proves (5).

## Return to the digit counts

For $n\ge\ell^m$, its quotient $t$ by $\ell$ is at least $\ell^{m-1}$. By (1) and (5) the only possible minimizing quotient is exactly $\ell^{m-1}$, where every digit $e>r$ gives $P_{m-1}$. Every digit $e\le r$ adds $b(\ell^{m-1}-\ell)>0$. This proves the assertion, with minimum $P_{m-1}=Q_{m-1}+D_{m-1}$ given by the recursions above.
