# A single smooth quadrature for the square-lattice site threshold

Let $p_c$ be the critical probability for independent nearest-neighbour site percolation on the square lattice. We give one proper integral with a smooth integrand. Point evaluation takes a fixed number of arithmetic operations, exponentials, logarithms, floors and comparisons in exact real arithmetic. All constants can be taken rational. The intermediate integers are enormous.

[Zhang and Yang](https://aixiv.online/abs/2612.05013) already give an absolutely convergent series based on finite animals. Here the integrand uses one square crossing calculation expressed by fixed arithmetic. Every truncation comes with computable upper and lower bounds. We claim neither priority for convergent expressions nor a numerical improvement over [Xu's bounds](https://hexagonmath.org/pdf/2611.01212v4). Algebraicity remains undetermined.

Set $a_0=0$. Sections 3 and 4 give the arithmetic expression for $a_j$. For $0<z<1$ put

$$
D(z)=\frac{\exp(1/z-1/(1-z))}{(1+\exp(1/z-1/(1-z)))^2}
\left(z^{-2}+(1-z)^{-2}\right).
$$

**Theorem.** With $j=\lfloor1/t\rfloor$ and $z=1/t-j$ for $0<t\le1$,

$$
\boxed{p_c=\int_0^1 \frac{D(z)}{t^2}(a_j-a_{j-1})\,dt.}
$$

The integrand is zero at $t=0$ and at $z=0$. Every derivative vanishes there. The integral from $1/(J+1)$ to 1 is $a_J$, with error at most $\max(|a_J-l_J|,|u_J-a_J|)$.

## 1. Finite bounds

For $j\ge1$ put $Q=2^j$, $n=Q-1$, $N=Q^2$, $d=Q^N$ and $T=512Q^2$. Let $H_n(p)$ be the occupied horizontal crossing probability of the vertex square $[0,n]^2$. The integers $C_k=dH_n(k/Q)$ for $0\le k<Q$ count assignments of labels from $0,\ldots,Q-1$ to all sites, with labels below $k$ occupied. The quantities computed below have the following meaning.

$$
a_j=1-\frac{\sum_k C_k}{Qd},\quad
l_j=\frac{\max(0,\#\{k:T C_k<d\}-1)}{Q},\quad
u_j=\frac{\#\{k:T(d-C_k)\ge d\}}{Q}.
$$

We prove $l_j\le p_c\le u_j$. For either the square graph or its eight-neighbour matching graph let $f_m$ be the probability of an occupied path from the origin to sup-norm radius $m$, and $H_m$ its square crossing probability. For $m\ge1$,

$$
f_m\le8(m+1)H_m,\qquad
f_{3m+1}\le8(2m+1)f_m^2.
$$

Suppose the first hit of radius $m$ is on the right side. Keep the path from its last visit to abscissa zero. It stays in $[0,m]\times[-m,m]$. If its vertical span is at most $m$ it crosses one of $m+1$ translated squares horizontally. Otherwise a subpath crosses one of them vertically. Sum over directions. For the second inequality a path hits a vertex of radius $2m+1$ and must then reach distance $m$ from that vertex. The two radius-$m$ boxes are disjoint, giving the bound by independence.

Consequently $g_m=64(m+1)f_m$ satisfies $g_{3m+1}\le(3/4)g_m^2$. Thus $H_n<1/T$ precludes percolation. The complement of a horizontal crossing is a vertical crossing by vacant matching sites. The two critical probabilities sum to one by the matching theorem, as recalled in [Zeng, Remarks 2.4 and 2.5](https://arxiv.org/pdf/1309.2273#page=2). Therefore $1-H_n<1/T$ implies $p\ge p_c$. Monotonicity and the extremal qualifying grid points give the bounds, including the empty cases.

## 2. Convergence and regularity

At criticality square crossing probabilities in each graph are bounded away from zero and one. Long crossings at fixed aspect ratio have a uniform positive lower bound. We use [site RSW for this matching pair](https://arxiv.org/pdf/1309.2273), in particular Theorems 3.1 and 4.1. The annulus argument gives $f_m(p_c)\le C m^{-\eta}$ in the square graph and the same bound at $1-p_c$ in the matching graph for common $C>0$, $0<\eta<1$. Indeed surround the radius-$r$ box by four strips of width $r$ along the sides of the radius-$2r$ box. Long crossings of the opposite colour in the strips form a barrier since adjacent crossings intersect in corner squares. Crossed diagonals of matching paths also join within a face. Positive association gives a uniform positive probability and radii growing by a factor of four give independent trials.

For $p\le p_c$ choose a column uniformly and explore all occupied clusters meeting it inside the square, including neighbours needed to delimit them. This determines the crossing event. A vertex at horizontal distance $s\ge2$ can be read only if a neighbour has an occupied arm of radius at least $s-1$. Maximum revealment is therefore at most

$$
\frac{3+16\sum_{i=1}^{n} C i^{-\eta}}{n+1}\le K n^{-\eta}.
$$

For $p\ge p_c$ explore vacant matching clusters meeting a uniformly chosen row. This determines the complement with the same bound. The factor 16 allows eight neighbours and two offsets. By the [OSSS decision tree inequality](https://arxiv.org/abs/2005.02899) and Russo's formula,

$$
H_n(1-H_n)\le K n^{-\eta}H_n'(p).
$$

Each resampling influence is at most the pivotal probability. The pivotal probabilities sum to the derivative. Integrating the log odds from criticality and using the critical crossing bounds gives a constant $A$ such that

$$
\begin{aligned}
H_n(p)&\le A\exp(-n^\eta(p_c-p)/K) &&(p\le p_c),\\
1-H_n(p)&\le A\exp(-n^\eta(p-p_c)/K)&&(p\ge p_c).
\end{aligned}
$$

Integration and monotone Riemann sums give $|a_j-p_c|=O(2^{-j\eta})$. Only a window of radius $K n^{-\eta}\log(2AT)$ plus mesh error can escape the two finite tests. Hence $u_j-l_j=O(j2^{-j\eta})$. The constants are existential. The finite interval itself requires no such constants.

The function $D$ is the derivative of $1/(1+\exp(1/z-1/(1-z)))$ and extends flatly by zero at both ends. Its integral is one. On the $j$th piece the integral is therefore $a_j-a_{j-1}$. Each derivative of fixed order is bounded there by a polynomial in $j$ times $|a_j-a_{j-1}|$. This proves flatness also at zero and justifies the quadrature by telescoping.

## 3. Arithmetic formula

Use $X\div Y=\lfloor X/Y\rfloor$ and $X\bmod Y=X-Y(X\div Y)$. The operations $\land,\lor,\oplus$ are bitwise AND, OR and exclusive OR. Section 4 eliminates them. Put

$$
G(b,r)=\frac{b^r-1}{b-1},\qquad
J(b,r)=\frac{(r-1)b^{r+1}-rb^r+b}{(b-1)^2}.
$$

These have respective base-$b$ coefficients $1$ and $i$ at positions $0\le i<r$ whenever $b>r$. Reset the local notation $A,C$ and set

$$
w=2Q,\quad F=w^N,\quad A=F^N,\quad P=FA,\quad B=(32PQ)^4,\quad Z=B/2.
$$

A base-$B$ digit holds one independent record. Set $R=G(B,PQ)$ and $X=J(B,PQ)$. Extract the three fields

$$
k=(X\div P)\land((Q-1)R),\quad
u=(X\div A)\land((F-1)R),\quad h=X\land((A-1)R).
$$

Here $k,u,h$ are packed integers. Each record encodes its own index $kP+uA+h$ in its three fields. The word $u$ stores $N$ base-$w$ site labels in row order. The field $h$ guesses $N$ successive boards of reachable sites. All bases are powers of two, so the masks discard bits from the next record introduced by division.

Define

$$
\begin{aligned}
U&=G(w,N), & L&=G(F,N-1),\\
E&=G(w^Q,Q), & W&=w^{Q-1}E,\\
Y&=G(w,Q), & V&=w^{N-Q}Y,\\
b&=u\land(QU R), & c&=u\land((Q-1)U R),\\
o&=\left(((k+(Q-1)R)U-c)\land(QU R)\right)\div Q.
\end{aligned}
$$

A nonzero $b$ in a record means an invalid label. In a valid record, the bit $Q$ of $k+Q-1-c_i$ detects $c_i<k$ separately in each site digit. The low bits $c$ guarantee no borrowing even in invalid records. The board $o$ therefore records occupancy. The boundary masks $E,W,Y,V$ describe first and last columns and first and last rows.

Put $m=h\land(ULR)$. The following union moves the first $N-1$ boards one step or stays put, masking before every shift.

$$
\begin{aligned}
s={}&m\lor w(m\land((U-W)LR))\lor ((m\land((U-E)LR))\div w)\\
&\lor w^Q(m\land((U-V)LR))\lor ((m\land((U-Y)LR))\div w^Q),\\
h'={}&(o\land(ER))+F(s\land(oL)),\\
e={}& b\lor(h\oplus h'),\qquad y=(h\div F^{N-1})\land(WR),\\
\chi(x)={}&((x+(Z-1)R)\land(ZR))\div Z,\\
v={}&\chi(y)\land(R-\chi(e)).
\end{aligned}
$$

The equality $h=h'$ forces the initial occupied left column and all later boards, including zero for every unused high bit. Every valid input has exactly one such history. At step $N-1$ every reachable site has been found because a simple path has at most $N-1$ edges. The flag $\chi$ tests nonzero in each record. The digit of $v$ is one exactly for a valid history hitting the right column. Before flagging, all fields and shifted boards fit within $P$ and hence below $Z$. Divisions are followed by masks or shift words with their discarded low bits already zero.

Collect the counts and define a threshold function by

$$
\begin{aligned}
I&=G(B^P,Q),\\
C&=((vG(B,P))\div B^{P-1})\land((B-1)I),\\
M(r)&=\left(((C+(Z-r)I)\land(ZI))\div Z\right)\bmod(B-1).
\end{aligned}
$$

The product sums windows of length $P$ without carries. The retained digits at multiples of $P$ are exactly $C_k$. Reduction modulo $B-1$ sums digits. Thus $M(r)$ counts $C_k\ge r$ for the thresholds below. Finally

$$
\begin{aligned}
a_j &=1-\frac{C\bmod(B-1)}{Qd},\qquad r=1+((d-1)\div T),\\
l_j &=\frac{\max(0,Q-M(r)-1)}{Q},\qquad
u_j =1-\frac{M(d-r+1)}{Q}.
\end{aligned}
$$

This uses a fixed number of integer operations. Even at small sizes the packed integers are far beyond direct numerical use.

## 4. Eliminating the bit operations

For completeness we specialize the arithmetic counting method of [Prunescu and Sauras-Altuzarra](https://arxiv.org/abs/2407.12928). OR and exclusive OR equal $x+y-(x\land y)$ and $x+y-2(x\land y)$. For AND put $t=x+y+2$, $D_0=2^t$. Count the following solutions with $0\le i<t$ and each other variable between $0$ and $D_0-1$.

$$
\begin{aligned}
x&=(2a+1)2^i+r, & r+r'&=2^i-1,\\
y&=(2b+1)2^i+s, & s+s'&=2^i-1,\\
v+v'&=2^i-1.
\end{aligned}
$$

The first two rows uniquely test that both bits are set. The last gives exactly $2^i$ choices. The count is $x\land y$.

Let $P_0$ be the sum of the five squared residuals. Put $h_0=8t+10$, so $0\le P_0<2^{h_0}$ by the stated ranges. Give each tuple its zero-based mixed-radix index $e$, in order $i,a,r,r',b,s,s',v,v'$ starting with the least significant coordinate. Put

$$
S=\sum_{\rm tuples} P_0\,2^{2h_0 e}.
$$

This displayed sum abbreviates a fixed arithmetic expression. Expand the five squares once. For a coordinate $z$ with radix $m$ and stride $c$ (the product of earlier radices), a factor $z^d 2^{fz}$ in a monomial contributes

$$
\left[(X\,d/dX)^d G(X,m)\right]_{X=2^{2h_0c+f}},\qquad d=0,1,2.
$$

Take products across the nine coordinates and add with the signed coefficients of the fixed expansion. Absent factors use $d=f=0$. There are only two possible differentiations and these are formal differentiations of the displayed quotient for $G$, using the ordinary power rule. No summation length in this prescription depends on the inputs.

With $\operatorname{wt}$ the number of one bits, the count is

$$
tD_0^8-\frac{\operatorname{wt}((2^{h_0}-1)S)}{h_0}.
$$

Indeed every nonzero residual sum $p$ contributes the two complementary words $p-1$ and $2^{h_0}-p$. Zero contributes nothing, and the slots are disjoint.

Finally $\operatorname{wt}(0)=0$. For $m>0$ take $b=2^{2m+1}$ and $c=((1+b)^{2m}\div b^m)\bmod b$. The binomial theorem gives $c=\binom{2m}{m}$, so

$$
\operatorname{wt}(m)=\log_2\gcd(2^{2m},c)
$$

by the factorial valuation formula $\nu_2(m!)=m-\operatorname{wt}(m)$, obtained by counting multiples of powers of two. For $a,b>0$ and $R=2^{ab+1}$,

$$
\gcd(a,b)=\left((G(R^b,a)G(R^a,b))\div R^{(a-1)b}\right)\bmod R.
$$

The selected coefficient counts $bi+aj=(a-1)b$ for $0\le i<a$, $0\le j<b$, equivalently $a-1-i$ is a multiple of $a/\gcd(a,b)$ in $[0,a-1]$. There are no carries. This finishes the fixed arithmetic expansion.

## Checks and limits

Independent enumeration by joining adjacent occupied vertices gives $a_1=25/32$ and $a_2=5920225439/8589934592$. The corresponding enclosures are still $[0,1]$. The Python supplement checks the packing on a complete one-site toy example, 896 sampled or enumerated history records including deliberately corrupted inputs, small grouped counts and component arithmetic identities. It uses native bit operations. The complete large packed words and their floor expansions are justified algebraically.

The companion frontier transfer sweeps one column at a time. It keeps the connectivity partition on the current boundary, wiring together all sites connected to the left side. Vacant sites clear their position. Occupied sites join the upper and previous-column neighbours when present. A state losing the wired component after the first column cannot cross. Each state stores its occupation polynomial in base $2^{N+1}$, which exceeds the number of all configurations. This reproduces the first two truncations and gives the third, with bounds $[1/8,1]$.

[Back to overview](README.md)
