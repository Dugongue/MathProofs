# Counting in a polynomial height range

**Proposition.** Fix an integer $d\ge 3$ and a positive constant $K$. Write $N=\binom{d+2}2$ and take the coefficients of $f\in\mathbb Z[X,Y]$ of total degree at most $d$ independently and uniformly in $[-H,H]\cap\mathbb Z$. For $P=(x,y)\in\mathbb Z^2$ let $b(P)=\max(1,|x|,|y|)$. Then

$$
 \Pr\big(\exists P\colon f(P)=0,\ b(P)\le H^K\big)\ll_{d,K} H^{-1}.
$$

Here and below $H\ge2$ is integral and tends to infinity. Constants may depend on $d,K$.

## 1. Setup

Height of a polynomial is coefficient sup norm. Homogenize in $Z$ to degree $d$. Discard singular projective closures at probability cost $O_d(H^{-1})$ by the nonzero discriminant polynomial and the grid zero bound. The Fermat form shows this discriminant is nonzero. A smooth plane curve is geometrically irreducible by Bézout, since distinct components intersect and repeated components are singular. This also rules out a degree drop, which would give a factor $Z$.

First count using the point's lattice of vanishing forms. In the second range we fix the top **two** homogeneous parts and count possible integer points in thin curved strips. Keeping the two parts fixed permits a switch between the two counts at $C_d H^{2d-2}$. Averages over the leading coefficients control forms with nearby roots.

## 2. Restricting a linear system to a line

Write $S_e$ for the space of homogeneous forms of degree $e$ in three variables over $\mathbb Q$. We first recall an elementary fact for binary forms over any characteristic zero field. For a nonzero $u$-dimensional space $A$ of forms of a fixed degree in $U,V$, put $A^+=UA+VA$. Then

$$
 \dim A^+\ge u+1,
$$

with equality only if $A$ consists of a fixed factor times all binary forms of degree $u-1$. Indeed dehomogenize by $V=1$, write $t=U/V$, and note that multiplication by $t$ increases the maximal degree. If growth is one and $u>1$, then $A'=\{a\in A:ta\in A\}$ has dimension $u-1$ and $A'+tA'=A$. Induction, followed by homogenization, proves the assertion. In particular a system with no common geometric zero grows by at least two at each step until it is the full space in its degree. Multiplication preserves absence of common zeros.

**Restriction lemma.** Suppose $W\subset S_d$ has dimension $r\ge2$ with no common curve component over the algebraic closure. Let $k$ be the dimension of its restrictions to a generic projective line. Then $2\le k\le d+1$, and

$$
 k\le d \quad\Longrightarrow\quad r\le 1+\frac{k(k-1)}2. \tag{1}
$$

*Proof.* A generic line misses the finite base locus, so the restrictions have no common zero and cannot have dimension one. Work over the field of rational functions in $s,t$ and take $\ell=X+sY-tZ$. Filter $W$ after scalar extension by divisibility by $\ell^j$. Let $A_j$ be the image on that line of the elements divisible by $\ell^j$, after dividing by $\ell^j$. These are binary forms in $Y,Z$ of degree $d-j$, and

$$
 r=\sum_{j=0}^d\dim A_j,\qquad \dim A_0=k.
$$

If $\ell^j G\in W$ over the function field, differentiation with respect to $s,t$ keeps the result in the extended space since $W$ has a constant basis. Dividing the derivatives by $\ell^{j-1}$ and restricting gives $jYG$ and $-jZG$ on the line. Thus $A_j^+\subset A_{j-1}$ for $j\ge1$. For $k\le d$, equality $\dim A_1=k-1$ would force $A_0=A_1^+$ to have a common factor of degree $d-k+1>0$, impossible. Consequently $\dim A_1\le k-2$. Subsequent positive dimensions decrease by at least one, and a zero forces all later terms to vanish. Summing gives (1). $\square$

**Elimination lemma.** Suppose $W$ as above has an integral basis over $\mathbb Q$ in the sense of linearly independent integer forms $G_1,\ldots,G_r$ spanning $W$, with heights $1\le h_1\le\cdots\le h_r\le H$. Suppose all vanish at $[x:y:1]$. Set $n=2d+2-k$, $D=\prod_{i=1}^r h_i$. Then

$$
 b(P)\ll H^n,\qquad b(P)\ll D H^{n-k},\qquad b(P)\ll h_1 H^{n-1}. \tag{2}
$$

*Proof.* Choose an integer $s$ bounded in terms of $d$ alone so that on $X=tZ-sY$ the restriction has dimension $k$ over $\mathbb Q(t)$, has no common zero, and $|x+sy|\gg b(P)$ when $P\ne (0,0)$. To see uniformity, a nonzero $k$-minor of the generic coefficient matrix is a polynomial of bounded degree in $s,t$. It vanishes identically in $t$ at only boundedly many slopes. The moving line for a fixed slope can contain a constant base point for generic $t$ only at $[-s:1:0]$. The finite base locus has at most $d^2$ points by intersecting one nonzero member with a generic combination avoiding its factors. Thus two distinct good slopes can be chosen in a bounded integer interval. The larger of their two absolute projections controls $\max(|x|,|y|)$ by inversion of the two linear equations.

Multiply the restricted binary forms by all monomials in $Y,Z$ of degree $a=d+1-k$. By the growth assertion the span is full in degree $d+a$, of dimension $n=d+a+1$. Indeed each step before fullness decreases codimension by at least one. First take $k$ independent rows multiplied by $Z^a$, including $G_1$, whose generic restriction is nonzero since substitution with variable $t$ is injective on homogeneous forms of degree $d$. Complete to $n$ independent rows among all the products.

Their determinant is a nonzero integer polynomial in $t$. Its height is bounded by a constant times the product of the $n$ row heights before substitution, counting repeats, by direct expansion in bounded degree. At $t=x+sy$ all rows vanish on $[Y:Z]=[y:1]$, so this determinant vanishes. Cauchy's root bound gives all three estimates, since the first $k$ original rows are distinct and all heights are at least one. The origin satisfies the estimates trivially. $\square$

We will also use the two-form variant. Coprime integer forms of degrees $e,l\ge1$ and heights $A,C$ through $[x:y:1]$ give

$$
 b(P)\ll A^l C^e. \tag{3}
$$

Use the same projection avoiding the common points at infinity and the binary Sylvester determinant with $l$ rows from the first form and $e$ from the second. The determinant is nonzero over the function field because the moving line misses the finite intersection, and it vanishes at the required specialization.

## 3. The incidence lattice

For fixed $P$, let $\Lambda_P\subset\mathbb Z^N$ be the coefficient lattice of degree-$d$ forms vanishing at $[x:y:1]$. It is the kernel of dot product with the degree-$d$ Veronese vector, primitive because one entry is $1$. Hence it has rank $N-1$ and Euclidean covolume $\asymp b(P)^d$. Indeed a kernel basis completed by a vector pairing to one has volume one, with normal height reciprocal to the length of the Veronese vector.

Let $W$ be the rational span of $\Lambda_P\cap[-H,H]^N$, of dimension $r$. Choose successive independent forms $G_i$ realizing the first $r$ successive minima $h_i$ in sup norm, and put $D=\prod h_i$. Then

$$
 \#(\Lambda_P\cap[-H,H]^N)\ll H^r/D. \tag{4}
$$

For example the lattice $\Lambda_P\cap W$ in its real span has covolume $\asymp D$ by Minkowski's second theorem and norm equivalence. Its covering radius is $O(H)$ by rounding in the basis of the sublattice generated by the $G_i$. Disjoint translates, up to boundary, of its Voronoi region around all counted points fit in a ball of radius $O(H)$, proving (4).

We need only $P$ for which $W$ includes an actual smooth form from the box. If $r\ge2$, irreducibility of that form and independence of a second member give the no-common-component hypothesis of Section 2.

Partition by $B\le b(P)<2B$ for dyadic $B\ge1$. At fixed $r,k$ with $r\ge2$, the probability contribution of incidences on a shell is bounded by

$$
 \ll H^{-(N-r)} B^2 / D_{\min}, \tag{5}
$$

where $D_{\min}$ is any uniform lower bound for $D$ on that class. We use the union bound, so repeated counting of a curve at several points causes no problem. For $r\ge2$ there are only $O(\log(2H))$ possible shells by (2).

## 4. Full restrictions

Assume $k=d+1$. Write $m=N-1-r$. Then $B\ll H^{d+1}$, $D\gg B$ by (2). If $m\ge d+1$, (5) is $O(B/H^{m+1})=O(H^{-1})$.

For the other cases use the lattice of integral linear forms vanishing at $[x:y:1]$, of rank two and covolume $\asymp B$. Write $L$ for its first minimum in sup norm. Its second is $\ll B/L$ by Minkowski, so $L\ll\sqrt B$. Two independent such linear forms multiplied by degree-$(d-1)$ monomials span $\Lambda_P$ rationally, since the ideal of the point is generated by the two forms. Thus we can complete $G_1,\ldots,G_r$ by $m$ such products of height $\ll B/L$. Their combined volume is at least the covolume of $\Lambda_P$. Hadamard's bound gives

$$
 D\gg B^{d-m}L^m. \tag{6}
$$

If $m\le d-2$, (5) is now $O(H^{-m-1}B^{2-d+m})=O(H^{-1})$.

For $m=d-1,d$ partition further by dyadic $M\le L<2M$. There are $O(BM^2)$ points on the shell in this class. In fact a shortest linear form $aX+bY+cZ$ is primitive, and since $ax+by=-c$, necessarily $\gcd(a,b)=1$. For $q=\max(|a|,|b|)\ge1$ there are $O(q)$ choices of the pair, $O(M)$ choices of $c$, and $O(1+B/q)$ solutions on each line by the step vector $(b,-a)$. Summing over $q\le2M$ gives the claim using $M\ll\sqrt B$. Replacing $B^2$ in (5) by $BM^2$ gives

$$
 \ll H^{-m-1}B^{1-d+m}M^{2-m}.
$$

For $m=d-1$ this is at most a constant times $H^{-d}$. For $m=d$ apply (3) to the shortest line and a smooth form from the box to obtain $B\ll HM^d$. Thus the bound becomes

$$
 \ll H^{-d-1}B(B/H)^{(2-d)/d}
 \ll H^{2-d},
$$

using $B\ll H^{d+1}$. The last calculation also bounds the sum over $M$, by geometric summation of $M^{2-d}$ from $M\gg (B/H)^{1/d}$. The remaining power of $B$ is $2/d>0$, so summing dyadic $B$ costs a constant times the final bound. For $m\ge d+1$ sum $B/H^{m+1}$ geometrically, and for $m=0$ sum $H^{-1}B^{2-d}$ geometrically. The remaining cases have at least two powers of $H$ in the denominator after dropping the nonpositive powers of $B,M$, so two logarithms are harmless. Thus the full-restriction contribution is $O_d(H^{-1})$ without a point height cutoff.

## 5. Averaging the leading form

Write $f_i$ for the homogeneous part of degree $i$ and put $\Delta=N-3d=(d-1)(d-2)/2$. Also discard equations such that $f(X,0)$ or $f(0,Y)$ has a rational root, at probability cost $O(H^{-1})$. To see this, homogenize either restriction as a binary form of degree $d$. The zero form is negligible. A nonzero form with a rational projective root has a primitive integer linear factor of height $L$, and by Gauss's lemma its complementary integral factor has height $\ll H/L$. This follows by compactness since products of forms of sup norm one have their norms bounded away from zero in fixed degrees. Thus $L\ll H$ and the number of such binary forms is

$$
 \ll \sum_{1\le L\ll H} L(H/L)^d \ll H^d
$$

by counting the $O(L)$ linear factors of exact height $L$. We make the same exclusion on $f(j,Y)$ and $f(X,j)$ for all integers $0\le j\le100$. The cost is still $O_d(1/H)$. For example, conditional on coefficients outside $f(0,Y)$, the list for $f(j,Y)$ lies in a translate of its coefficient box, without multiplicity, inside a box of height $O_d(H)$. The same count applies. All exclusions are made once before summing shells.

Write $a(t)=f_d(1,t)/H$. Define

$$
 \tau=\min\left(1,\ \min_{-2\le t\le 2}\max\{|a(t)|^{1/2},|a'(t)|\}\right),
$$

taking the smaller of the two values given by this chart and its coordinate swap. Uniformly for $H^{-1/2}\le v\le1$,

$$
 \Pr(\tau\le v)\ll_d v^2.
 \tag{A}
$$

For $v<1$, at a point witnessing this event the value has magnitude at most $v^2$ and the derivative has magnitude at most $v$. On a grid of mesh at most $v$ and $O(1/v)$ nodes, some node has value $O_d(v^2)$ and derivative $O_d(v)$ by Taylor's formula, since the second derivative is uniformly bounded. Conditional on all coefficients except the linear and constant ones, the derivative condition restricts the linear coefficient to $O_d(1+Hv)$ choices. For each such choice the value condition allows $O_d(1+Hv^2)$ constant coefficients. The union bound gives (A). The endpoint $v=1$ is immediate.

Discard $\tau<H^{-1/2}$, at cost $O_d(H^{-1})$. Dyadic summation of (A) gives

$$
 \mathbb E[\tau^{-1}\mathbf{1}_{\tau\ge H^{-1/2}}]\ll_d 1.
 \tag{B}
$$

We apply this to the full distribution of the leading form, bounding the retained counts by the same sums.

In a dyadic shell $B\le b(P)<2B$, work first with $|x|\ge|y|$, $x\ne0$. For $t=y/x$ the equation implies $|a(t)|\ll_d 1/B$. If $B>C_d H$, this forces $|a'(t)|\ge\tau$, on taking $C_d$ sufficiently large. Subdivide $[-1,1]$ into the $O_d(1)$ intervals of monotonicity of $a$. On each interval the sublevel set $|a(t)|\le C'_d/B$ has length $O_d(1/(B\tau))$ by the derivative bound. Thus for each integer $x$ there are $O_d(1/\tau)$ choices of $y$ and at most $O_d(B/\tau)$ points per leading form. Summing by (B) and including the opposite chart yields the bound below for the union of candidate points.

$$
 \#\{\text{candidate points in the shell}\}\ll_d\min(B^2,H^{d+1}B).
 \tag{C}
$$

For $B\le C_d H$ this follows from the trivial $O(B^2)$ count, including the origin.

## 6. Moderate heights

Take $B\le C_d H^{2d-2}$, where $C_d$ will be chosen sufficiently large. The full-restriction estimate in Section 4 contributes $O_d(H^{-1})$. For deficient restrictions of rank $r\ge2$, put $n=2d+2-k$. Combining (2) and (5) gives the shell bound

$$
 \ll_d H^{-(N-r)} B H^{n-k}\ll_d H^{-(N-r)+2n-k}. \tag{7}
$$

In the first bound one can also multiply by $\min(1,H^{d+1}/B)$ up to a constant by (C), since the count (4) at each candidate point bounds all equations there.

**Degrees at least five.** If $d\ge5$, (7) already gives $O_d(H^{-1})$ per shell. The saving exponent $N-1-k(k-1)/2-(4d+4-3k)$ is concave in $k$ and is at least one at both endpoints $2,d$.

**Quartics.** If $d=4$, at $k=3,4$ the ranks are at most $4,7$ respectively. The first bound in (7) with (C) is $O_d(H^{-(N-r)+n-k+5})$, which is $O_d(H^{-2})$ except possibly for $k=4,r=7$. In that case $B\ll_d DH$. Indeed, if the first five forms have no common component, their generic restriction rank is four by (1) and inclusion in the original system. Estimate (2) with height cap $h_5$ gives $B\ll_d h_1\cdots h_5 h_5^2\le D$. Otherwise the first form is reducible over $\mathbb Q$ by independence and descent of the common divisor. Choose a primitive rationally irreducible factor through $P$, of degree $e\le3$ and height $O_d(h_1)$. If $e\le2$, there is a coprime member of the full basis, so (3) gives $B\ll_d h_1^4 h_7^2\le DH$. If $e=3$, one of the first five is coprime to that factor, since its quartic multiples have dimension three. Now $B\ll_d h_1^4 h_5^3\le D$. The factor height bound follows from the compactness argument of Section 5. Thus (5) costs $O_d(B/H^7)$ in the exceptional rank case.

**Cubics.** For $d=3,k=3,r=3$, (7) gives $O_d(B/H^5)=O_d(H^{-1})$. If $r=4$, we claim $B\ll_d D H$. When the first three successive-minima forms have no common component, their own generic restriction rank is three by (1). Apply (2) to these three forms with their own height bound $h_3$. This gives

$$
 B\ll_d h_1h_2h_3^3\le DH,
$$

since $h_3^2\le h_4H$. Otherwise $G_1$ is reducible over $\mathbb Q$, because a common geometric component gives a nonconstant rational gcd and the three forms are independent. A primitive irreducible factor $Q$ of $G_1$ through $P$ has degree at most two and height $O_d(h_1)$, by Gauss's lemma and compactness of the unit coefficient spheres. Some $G_i$ is coprime to $Q$ by absence of a common component in the full system. Equation (3) gives $B\ll_d h_1^3 h_4^2\le DH$. In either case (5) is $O_d(B/H^5)$.

**Pencils.** For $k=2$ the rank is two, so (3) gives $D\gg_d B^{1/d}$. In degree three (5) is $O_d(B^{5/3}H^{-8})=O_d(H^{-4/3})$. In degree four the corresponding estimate is $O_d(B^{7/4}H^{-13})=O_d(H^{-5/2})$.

In summing these bounds, retain the positive powers of $B$ for any term that only saves one power of $H$ at its endpoint. For $d\ge5$ this means summing the first expression in (7) to $O_d(H^n)$ by (2). In the low degrees sum the terms $B/H^5$ and $B/H^7$ up to $O_d(H^4)$ and $O_d(H^6)$ respectively. The estimates with extra powers saved absorb the shell logarithm.

Finally at rank one the primitive equation is determined up to sign by the point within the box. Summing (C) to the chosen cutoff gives $O_d(H^{3d-1})$ possible signed primitive equations. For content $j$ the primitive equation also has height at most $H/j$, giving $O_d((H/j)^N)$ possibilities. Splitting at $j=H^{(\Delta+1)/N}$ bounds the probability by

$$
 \ll_d H^{-N}\sum_{j=1}^H\min(H^{3d-1},(H/j)^N)
 \ll_d H^{-(\Delta+1)(1-1/N)}.
$$

The moderate range thus costs $O_d(H^{-1})$ in total.

## 7. Higher polynomial heights

Let $C_dH^{2d-2}<B\le H^K$. Once the top **two** pieces $f_d,f_{d-1}$ and $P$ are fixed, at most one retained equation is possible. Indeed two distinct such equations through $P$ would have a nonzero difference of degree $1\le e\le d-2$ and height at most $2H$, coprime to the first by irreducibility. By (3) this implies $b(P)\ll_d H^e(2H)^d$, impossible by the choice of $C_d$.

On the same chart as before put $g(t)=f_{d-1}(1,t)/H$. A zero satisfies

$$
 a(t)+g(t)/x=O_d(B^{-2}).
$$

There is a root $\alpha\in[-2,2]$ of $a$ with $|t-\alpha|\ll_d 1/(B\tau)$. Indeed $|a'(t)|\ge \tau$ and the derivative stays of the same sign and magnitude at least $\tau/2$ on a neighborhood of radius $c_d\tau$. This suffices by the intermediate value theorem since $B\gg_d \tau^{-2}$ with ample margin. At the root $|a'(\alpha)|\ge\tau$. Set

$$
 \beta=-g(\alpha)/a'(\alpha),\qquad
 \gamma_0=-\big(a''(\alpha)\beta^2/2+g'(\alpha)\beta\big)/a'(\alpha).
$$

Both depend only on the specified pair of pieces, and $|\beta|\ll_d\tau^{-1},\ |\gamma_0|\ll_d\tau^{-3}$. Substituting $t_0=\alpha+\beta/x+\gamma_0/x^2$ into $a(t_0)+g(t_0)/x$ cancels the first two orders, leaving $O_d(\tau^{-4}/B^3)$. In detail the quadratic cross term has size $O_d(|\beta\gamma_0|/B^3)$, the quadratic remainder $O_d(\gamma_0^2/B^4)$, and the other Taylor terms have size $O_d((\tau^{-3}+\tau^{-2})/B^3)$. Since $B\gg_d H^4\ge \tau^{-4}$, the residual is $O_d(B^{-2})$. The derivative of $a+g/x$ between $t,t_0$ has magnitude at least $\tau/2$ for large $H$. Hence

$$
 |y-\alpha x-\beta-\gamma_0/x|\ll_d 1/(B\tau).
$$

Subdivide each of $[B,2B]$ and $[-2B,-B]$ into $O_d(1/\tau)$ intervals of length at most $c_d\tau B$ with $0<c_d\le1$ small. On such an interval the graph of $\alpha x+\beta+\gamma_0/x$ differs from its tangent at the midpoint by $O_d(\tau^{-3} B^{-3}(\tau B)^2)=O_d(1/(B\tau))$. Thus all candidate points there lie in a linear strip of that width. The twice-area determinant of any three is an integer of absolute value at most $C'_d c_d<1$ by subtracting the tangent and choosing $c_d$ sufficiently small. Consequently all candidates are collinear. The strips are specified before the remaining coefficients are chosen.

A singleton gives at most one equation by uniqueness. Otherwise the line through two candidates has equation $qy=px+a_0$ with $q\ne0$, $|q|,|p|\ll B$ and $|a_0|\ll B^2$ by integer coordinate differences. The width is less than one, so distinct candidates have different first coordinates. Then $x$ divides the constant term of $q^d f(X,(pX+a_0)/q)$, namely

$$
 M=q^d f(0,a_0/q)\ne0,\qquad |M|\ll_d HB^{2d},
$$

by the axis exclusion. Fixing the $d-1$ remaining coefficients of $f(0,Y)$ specifies $M$. There are at most $H^{o(1)}$ choices of signed divisor $x$, uniformly for this fixed polynomial height range by the elementary divisor bound below. Each gives at most one $y$ and hence one retained equation. The other chart is identical after swapping the variables.

Averaging the $O_d(1/\tau)$ intervals over all top pairs using (B) and summing $O_K(\log H)$ shells, the probability for these higher points is at most

$$
 H^{2d+1+d-1-N+o(1)}=H^{-\Delta+o(1)}.
$$

For clarity, in the next bound alone $\tau(m)$ denotes the number of positive divisors of $m$. For $X$ sufficiently large the elementary bound

$$
 \log\max_{m\le X}\tau(m)\le 3\,\frac{\log X}{\log\log X}
$$

suffices. Indeed primes at most $\sqrt{\log X}$ contribute $O(\sqrt{\log X}\log\log X)$ to the logarithm by bounding each exponent by $\log X/\log 2$. Larger primes occur with total multiplicity at most $2\log X/\log\log X$, and $a+1\le2^a$ for each exponent $a$.

Taking $X=C_d H^{1+2dK}$ proves the required uniform divisor bound. Since $\Delta\ge3$ for $d\ge4$, the proposition follows in these degrees. For $d=3$ this gives the weaker $H^{-1+o(1)}$ bound. We remove that loss next.

## 8. Removing the cubic loss

### A divisor lemma in a large residue class

We give the counting argument for the one-quarter threshold in [H. W. Lenstra, Jr., *Divisors in Residue Classes*](https://www.ams.org/mcom/1984-42-165/S0025-5718-1984-0726007-1/S0025-5718-1984-0726007-1.pdf).

For fixed $a>1/4$, an integer $m\ge1$, and an integer $Q\ge m^a$, the number of positive divisors of $m$ in any one invertible residue class modulo $Q$ is $O_a(1)$. It suffices to treat $m\ge2$. Fix $0<\epsilon<a-1/4$ and group divisors by $t=\epsilon\lfloor\log(D)/(\epsilon\log m)\rfloor$. There are $O_\epsilon(1)$ ranges $[m^t,m^{t+\epsilon})$. Suppose one range contains the distinct divisors $D_1,\ldots,D_s$ in the chosen class. If $i\ne j$, then $\gcd(D_i,D_j)$ is coprime to $Q$ and divides $D_i-D_j$, hence divides $(D_i-D_j)/Q$. Thus it is at most $m^{t+\epsilon-a}$. On the other hand with $n_{p,k}=\#\{i:p^k\mid D_i\}$, weighted Cauchy–Schwarz gives

$$
 \sum_{i,j}\log\gcd(D_i,D_j)
 =\sum_{p^k\mid m,\ k\ge1} n_{p,k}^2\log p
 \ge\frac{(\sum_i\log D_i)^2}{\log m}
 \ge s^2t^2\log m.
$$

The weights sum to $\log m$ by unique factorization. Comparing the diagonal and off-diagonal upper bounds shows $s^2(t^2-t-\epsilon+a)\le sa$. Since $t^2-t\ge-1/4$, this bounds $s$. Signed divisors are covered by treating the two signs separately.

### Counting all cubic far shells

Let $C_3 H^4<B\le H^K$. Use the same normalized leading form and parameter $\tau$ as in (A). We use the shifted-axis exclusions of Section 5 for $j=0,\ldots,99$.

By (A) the contribution to (B) from $H^{-1/2}\le\tau<H^{-1/100}$ is $O(H^{-1/100})$, by summing dyadic ranges. Applying the previous divisor estimate just to these top pairs already gives $O_K(H^{-1-1/100+o(1)})$, so assume $\tau\ge H^{-1/100}$.

Fix the top pair, chart and root. Use the same curved strips and collinear pieces as in Section 7, taking as candidates all lattice points satisfying the curved strip inequality in each piece. A piece with at most $H^{1/2}$ candidates contributes at most that many equations. Averaging the piece count $O(1/\tau)$, summing $O_K(\log H)$ shells and allowing the $O(H^7)$ top pairs costs only $O_K(H^{7+1/2-10}\log H)$ in probability.

On every other piece write its primitive line as $qy=px+a_0$, $q>0$, $\gcd(p,q)=1$. The bounds for candidates in the strip give

$$
 |y-\alpha x-\beta|\ll \tau^{-3}/B,
$$

since $|\gamma_0|\ll\tau^{-3}$ and the vertical error around the curved graph is $O(1/(B\tau))$. The first and last candidate, ordered by $x$, differ by $k(q,p)$ with $|k|\ge H^{1/2}-1$. Subtraction gives

$$
 q\ll B/H^{1/2},\qquad |q\alpha-p|\ll\tau^{-3}/(BH^{1/2})\ll H^{-97/100}/q,\qquad
 |a_0-q\beta|\ll\tau^{-3}/H^{1/2}.
$$

The last estimate follows by substituting any one candidate. The intercept $a_0$ is therefore unique for this slope across all such pieces, since the right side tends to zero. Two distinct slopes with $q'\ge q$ satisfy

$$
 1\le |pq'-p'q|\ll H^{-97/100}(q'/q+q/q').
$$

Consequently there are $O_K(1)$ slopes over the entire range, since all denominators are $O(H^K)$. We count points on each resulting line just once, irrespective of its shells.

We also exclude reducible binary cubics $f_3$ at cost $O(1/H)$, by the linear-factor estimate. For all remaining forms, irreducibility gives $1\le |f_3(q,p)|\ll H q^2|q\alpha-p|$, by the mean value theorem applied to $f_3(1,t)$ since $p/q$ is bounded and $\alpha$ is a root. Hence

$$
 q^2\gg B H^{-1/2}\tau^3\gg H^{347/100},
$$

using $B\gg H^4$ and $\tau^{-3}\le H^{3/100}$. In particular $q\ge H^{3/2}$ for large $H$. Moreover $|a_0|\ll q H^{1/100}$ by the bound for the intercept together with $|\beta|\ll\tau^{-1}$.

Choose $j\in\{0,\ldots,99\}$ so that $g=\gcd(a_0+pj,q)\le q^{1/50}$. Indeed writing $g_i=\gcd(a_0+pi,q)$, the common divisor $\gcd(g_i,g_j)$ divides $i-j$ since $p$ is coprime to $q$. For positive integers the product divides their least common multiple times the product of all pairwise gcds, as is seen prime by prime by pairing each exponent except a maximum with that maximum. Thus

$$
 \prod_{i=0}^{99}g_i\le q\prod_{0\le i<j\le99}(j-i).
$$

Their minimum is less than $q^{1/50}$ for large $q$.

For every zero on this line in the chosen range,

$$
 x-j\ \mid\ M_j=q^3 f(j,(pj+a_0)/q),\qquad
 1\le |M_j|\ll H^{1+3/100}q^3\le q^{19/5}.
$$

Indeed $q^3f(j+T,(p(j+T)+a_0)/q)$ is an integral polynomial with root $T=x-j\ne0$ and constant term $M_j$. This integer is nonzero by the shifted-axis exclusion. The upper bound uses $|(pj+a_0)/q|\ll H^{1/100}$ and $q\ge H^{3/2}$, so that $H^{1+3/100}=o(q^{4/5})$.

The congruence $p(x-j)\equiv-(pj+a_0)\pmod q$ implies $\gcd(x-j,q)=g$. Therefore $(x-j)/g$ is a signed divisor of $M_j$ in one invertible class modulo $Q=q/g$, the unique solution to $pT\equiv-(pj+a_0)/g\pmod{Q}$. In particular

$$
 Q\ge q^{49/50}\ge |M_j|^{51/200},
 \qquad 51/200>1/4.
$$

The divisor lemma gives only boundedly many first coordinates per fixed $M_j$. The coefficients of $Y^3,Y^2$ in $f(j,Y)$ are fixed by the top pair and $j$. The remaining two coefficients of $f(j,Y)$ are $O(H)$ integers. Thus only $O(H^2)$ such integers $M_j$ occur, and each first coordinate gives a unique point and at most one retained equation by the fixed-pair uniqueness argument.

There are $O(H^7)$ top pairs, each giving $O_K(1)$ lines from these pieces. The resulting count is $O_K(H^9)$, as required. $\square$
