# Radial gaps among affine and polynomial copies

Let $A$ be an infinite bounded subset of the real line. Write
$$
 \mathcal P_A(E)=\{(x,t):t\ne0,\ x+tA\subset E\}.
$$
Use maximum distance on parameter spaces. A set $S$ has **radial gaps** here if, for every $P\in S$ and $C>1$, there are arbitrarily small $r>0$ for which
$$
 S\cap\{Q:r/C\le\|P-Q\|\le Cr\}=\varnothing .
\tag{1}
$$
We obtain gaps restricted to directions in joint parameter spaces, allowing both the translation and the slope to change.

**Theorem 1.** For any $\eta>0$ there is a compact $E\subset[0,1]$ of length greater than $1-\eta$ with all the following properties.

* For every accumulation point $a$ of $A$, $P=(x,t)\in\mathcal P_A(E)$, $C>1$ and $\epsilon>0$, there are arbitrarily small $r$ such that every $Q=(y,s)\in\mathcal P_A(E)$ with $r/C\le\|Q-P\|\le Cr$ satisfies
$$
 |(y-x)+a(s-t)|<\epsilon\|Q-P\|.
\tag{2}
$$
Thus at those radii surviving directions are confined to an arbitrarily narrow cone about the line of changes fixing the image of $a$.
* For each $d\ge1$ the analogous conclusion holds for coefficient vectors of all nonconstant real polynomials $P$ of degree at most $d$ taking $A$ into $E$. For the annulus corresponding to $P,a,C,\epsilon$, every such $Q$ satisfies
$$
 |Q(a)-P(a)|<\epsilon\|Q-P\| .
\tag{4}
$$
One compact set works for countably many prescribed patterns. The cone conclusions hold at every surviving parameter. The radii can depend on $a$.

In particular (2) gives radial gaps on every part of the parameter set on which $|(y-x)+a(s-t)|$ bounds the parameter distance from below by a fixed positive multiple. Examples include Lipschitz graphs of the slope over the position of the limiting point. The theorem does not show that the parameter sets are empty. The unrestricted Erdős similarity conjecture remains open here.

The construction uses the reciprocal-frequency method in the [two-summand problem](https://hexagonmath.org/pdf/2612.05234v1). Related arguments appear in *Radial gaps in all translation fibres of an infinite pattern* and *Independent compact choices in rows of the Erdős similarity problem*. The first of those results fixes the slope in each fibre. To vary it we allow an error proportional to the entire scale of each finite test, and use the uniform tolerance to handle changes in slope and higher coefficients.

## 1. One direction with errors

Fix $C\ge2$ and $0<p<1/8$. We give constants $M\in\mathbb N$, $\sigma,\lambda,\delta\in(0,1)$ depending only on $C,p$. Given scales $1\ge U_1>\cdots>U_M>0$ with $U_{i+1}\le\sigma U_i$, and **any** $0<R<\sigma U_M$, a measurable deletion from $[0,1]$ of length less than $4p$ leaves a set $S$ with the following property.

Suppose $x,w_i\in S$ and $U_i\le|w_i-x|\le C U_i$ for all $i$. Then there exists $r\in[\lambda R,R]$ such that for every $v$ with $r/C\le |v|\le Cr$ there is an $i$ for which
$$
 \operatorname{dist}(w_i+v,S)\ge\delta R.
\tag{3}
$$

**Proof.** Take $k=\lceil100/p\rceil$, $L=\lceil 4C^2k\rceil$, $m=L^k$, and $H$ large enough that $(1-(8C)^{-m})^H<p$. Put $M=Hm$. Choose $\sigma>0$ sufficiently small that $100MC\sigma<p$ and $\sigma<1/(10C)$. Order the rows as $(h,i)$ in lexicographic order with $1\le h\le H$, $1\le i\le m$.

At each row of scale $U$ take an independent uniform translate of the periodic union of half-open intervals of length $U/2$ and period $4CU$. Let $I_h(y)$ be the first position $i$ in group $h$ where the test misses $y$, or zero if none does. The expected length in $[0,1]$ of the set having no zero label is less than $p$. Choose translates making this length less than $p$ and delete that set. Also delete the collars of radius $3C\sigma U$ around the test boundaries, for each row. There are at most $10/U$ relevant boundaries, so the total additional cost is less than $p$.

If the stated points survive, take a group $h$ with $I_h(x)=0$. Then $I_h(w_{h,i})=i$ and $I_g(w_{h,i})=I_g(x)$ for $g<h$. Indeed the earlier cells persist by separation and the collars. On the row's own test the displacement exceeds an interval length and is smaller than the gap. Also all labels of any surviving point are stable under displacement of size at most $2CR$.

Choose $\tau\in(0,1/2)$ so small that $L H k\tau<1/10$. Assign radii $R,R\tau,\ldots,R\tau^{Hk-1}$ to the slots $(h,j)$ with $h=H,\ldots,1$ in **decreasing** order and $j=1,\ldots,k$ in increasing order inside a group. Denote them by $r_{hj}$, and put $\lambda=\tau^{Hk-1}$. Enumerate all vectors of $\{0,\ldots,L-1\}^k$ as $b_i$. Define
$$
 B_{h,0}=0,\qquad
 B_{h,i}=\sum_{j=1}^k\frac{b_{ij}}{C k r_{hj}},\qquad
 B(y)=\sum_g B_{g,I_g(y)}.
$$
The final deletion consists of the points with $\|B(y)y+\gamma\|_{\mathbb T}<p$, where the norm denotes distance to the nearest integer. Choose the phase $\gamma$ by averaging so this costs at most $2p$. Take $\delta>0$ so small that $\delta HL/(C\lambda)<1/k$ and $\delta<1$.

If (3) fails at every radius in group $h$, take $v_j$ with $r_{hj}/C\le |v_j|\le C r_{hj}$ for which every $w_i+v_j$ is within $\delta R$ of $S$. Put $D=\sum_{g<h} B_{g,I_g(x)}$. We can choose one row index $i$ such that
$$
 \|(D+B_{h,i})v_j-j/k\|_{\mathbb T}<2/k
 \quad(1\le j\le k).
$$
Choose digits from $j=k$ down to 1. For each digit the absolute step is between $1/(C^2 k)$ and $1/k$. The first $L$ nonnegative multiples of the signed step cover the circle to within $1/k$, since the multiples proceed at least one turn. Later digit choices perturb this by at most $Lk\tau/k<1/k$.

At $w=w_{h,i}$ the terms of $B(w)$ coming from $g>h$ add at most $LHk\tau/k<1/k$ in absolute phase at each $v_j$, by the reverse order of radii. Choose $j$ with $j/k$ within $1/(2k)$ modulo one of $-(B(w)w+\gamma)$. At any point $z$ of $S$ within $\delta R$ of $w+v_j$, all labels agree with those at $w$. As $|B(w)|\le HL/(C\lambda R)$,
$$
 \|B(z)z+\gamma\|_{\mathbb T}<5/k<p.
$$
This contradicts survival, proving (3). $\square$

## 2. Passing to parameters

Work first at a fixed accumulation point $a$, for polynomials of degree at most $d$. Stratify the nonconstant polynomials by an integer order $1\le l\le d$ and integers $J\ge2$ for which
$$
 J^{-1}|u-a|^l\le|P(u)-P(a)|\le J|u-a|^l
 \qquad(0<|u-a|<1/J).
\tag{5}
$$
The first nonzero derivative and Taylor expansion supply these bounds. No condition (5) is placed on the competing polynomial $Q$. Fix $C_0\ge2$ for the annulus and $\epsilon>0$. There is a constant $D_0\ge1$ bounding both $|H(u)|$ and $|H'(u)|$ by $D_0\|H\|$ on the unit neighborhood of $a$ for every polynomial $H$ of degree at most $d$, by the formula for the monomials.

Use Section 1 with
$$
 C\ge\max(2,J^2,D_0 C_0,C_0/\epsilon)
$$
and any small $p$. Choose $M$ points $u_i\in A$ approaching $a$ so that the scales $U_i=|u_i-a|^l/J$ meet the separation conditions there and
$$
 0<|u_i-a|<\min(1/J,\delta/(2D_0 C_0)).
$$
This choice is possible before fixing $R$, since the tolerance factor $\delta$ depends only on $p,C$. Take $R$ arbitrarily small subject to the lemma's constraint and perform its deletion.

If $P(A)$ survives and its limit $P(a)$ survives, use $x=P(a)$ and $w_i=P(u_i)$ to obtain $r$. If also $Q(A)$ survives, with $r/C_0\le\|Q-P\|\le C_0 r$ and $|Q(a)-P(a)|\ge\epsilon\|Q-P\|$, put $v=Q(a)-P(a)$. Then $r/C\le |v|\le Cr$, and
$$
 |Q(u_i)-P(u_i)-v|\le D_0 C_0 r|u_i-a|<\delta R
$$
at every row. This contradicts (3). In particular the construction allows a common arbitrarily late scale window $[\lambda R,R]$ for all $P$ in the chosen stratum, even though the radius within it can vary.

Use a countable dense subset of the accumulation points and repeat for all indicated integer data, integer $C_0$ and positive rational $\epsilon$, infinitely often with $R$ tending to zero. Sum the costs over these and the prescribed patterns with total below $\eta$, and take a compact subset of the remainder of length greater than $1-\eta$. Now $P(A)\subset E$ ensures $P(a)\in E$ by continuity and closedness. Increasing $C_0$ and decreasing $\epsilon$ give the arbitrary constants. The estimate extends to every accumulation point by choosing a tested point $a'$ sufficiently close that $|H(a)-H(a')|\le(\epsilon/2)\|H\|$ and applying its conclusion with half the tolerance. The affine case is $d=1$. $\square$

## 3. A consequence on curves

Suppose a differentiable curve of coefficient vectors $P_s$ is defined on an open interval, and whenever $P_s(A)\subset E$ the polynomial $P_s$ is nonconstant and the velocity polynomial $\dot P_s$ has nonzero value at some accumulation point of $A$. Then the set of parameters $s$ with $P_s(A)\subset E$ has radial gaps on the line. Indeed for each such $s$ choose an appropriate $a$. For small $h\ne0$, both $\|P_{s+h}-P_s\|$ and $|P_{s+h}(a)-P_s(a)|$ are between $c|h|$ and $C|h|$ for positive constants depending on $s$. Use (4) with tolerance below $c/C$ and enlarge the annulus ratio to absorb both constants. This excludes every sufficiently small increment in each of the resulting annuli.

In particular if $A$ has at least $d+1$ accumulation points, this applies to every differentiable curve of nonconstant polynomials of degree at most $d$ with nowhere zero velocity vector, since a nonzero polynomial of that degree cannot vanish at all those points. No surviving parameter subset on such a curve with at least two points can be uniformly perfect. Every such subset has lower Assouad dimension zero, by covering the ball out to the outer edge of each gap with one ball of the inner radius, and taking unbounded ratios.

