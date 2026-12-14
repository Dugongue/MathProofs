# The unrestricted tail for integral zeros of random plane curves

This argument uses the classical quantitative Subspace Theorem. It assumes no height conjecture. It is an informal research proof for independent review.

## 1. Statement

Fix $d\ge 3$, let $N=\binom{d+2}2$, and write

$$
 f(X,Y)=\sum_{j=0}^d F_j(X,Y)
$$

with each $F_j$ homogeneous of degree $j$. All $N$ coefficients are independent uniform integers in $[-H,H]$, with $H\ge2$ integral. Put $b(x,y)=\max(1,|x|,|y|)$.

**Tail theorem.** For some fixed positive integer $K_d$,

$$
 \Pr\big(\exists (x,y)\in\mathbb Z^2:\ f(x,y)=0,\ b(x,y)\ge H^{K_d}\big)
 \ll_d H^{-1}.
$$

**Consequence.** Together with the fixed polynomial range of the companion note on integral zeros of random plane curves (Sections 1–8), this gives

$$
 \Pr\big(f \text{ has an integral zero}\big)\ll_d H^{-1}
$$

for every fixed $d\ge3$. Only the fixed cutoff $H^{K_d}$ is needed from that note.

The key uniformity is across different equations. For $d\ge4$, keep $F_d,F_{d-1},F_{d-2},F_{d-3}$ fixed. For $d=3$, keep $F_3,F_2,F_1$ fixed, leaving the constant free. In each retained family the number of **distinct** integral points above the threshold, summed as a union over all retained members of the family, is $O_d(1)$. Each such point belongs to at most one member. The cubic argument uses the value of the cubic without its constant term as an extra bounded integer coordinate.

All constants below depend only on $d$. The notation $H^{O(1)}$ means a bound by a fixed power of $H$. In the proof we increase $K_d$ finitely many times, always by an amount depending only on $d$. None of the intermediate powers implicit in $H^{O(1)}$ depend on $K_d$.

## 2. Exceptional coefficients, expansions and uniqueness

Discard singular projective closures. Their probability is $O_d(H^{-1})$ by the grid bound for the nonzero discriminant polynomial. A smooth closure is geometrically irreducible by Bézout. Also discard the zero and reducible binary leading forms over $\mathbb Q$. A factor of degree $e\le d/2$ and exact coefficient height $m$ has $O_d(m^e)$ choices. By Gauss's lemma and compactness of the coefficient unit spheres (a product of nonzero polynomials is nonzero), the complementary integral factor has height $\ll_d H/m$, and $m\ll_d H$. Thus the number of bad leading forms is at most

$$
 1+O_d\left(\sum_{1\le e\le d/2} H^{d-e+1}\sum_{m\ll_d H}m^{2e-d-1}\right)=O_d(H^d).
$$

The logarithm for $2e=d$ is absorbed because then $e\ge2$. These exclusions cost $O_d(H^{-1})$ in total.

Consider first $|y|\ge |x|$ and set $B=|y|\ge H^{K_d}$. The other chart interchanges $X,Y$. Write

$$
 A(T)=F_d(T,1),\quad G(T)=F_{d-1}(T,1),\quad J(T)=F_{d-2}(T,1),\quad U(T)=F_{d-3}(T,1).
$$

The polynomial $A$ has degree $d$ and is irreducible. Every point under consideration has a real root $\alpha$ of $A$ with

$$
 x=\alpha y+\beta+\gamma/y+\eta/y^2+O(H^{O(1)}B^{-3}),                                      \tag{1}
$$

where, with evaluation at $\alpha$ understood,

$$
 \begin{aligned}
 \beta&=-G/A',\\
 \gamma&=-(A''\beta^2/2+G'\beta+J)/A',\\
 \eta&=-(A''\beta\gamma+A'''\beta^3/6+G'\gamma+G''\beta^2/2+J'\beta+U)/A'.
 \end{aligned}
$$

Here are uniformity details. Roots have absolute multiplicative height $H^{O(1)}$, for example by the Cauchy root bound and the leading coefficient. Each fixed rational expression above has height $H^{O(1)}$ by the elementary product, sum and reciprocal height inequalities, and belongs to $\mathbb Q(\alpha)$. A nonzero such number has absolute value between $H^{-O(1)}$ and $H^{O(1)}$, also for any conjugate. The same reasoning in degree at most $d^2$ bounds nonzero root separations from below. At a zero, $|A(x/y)|\ll_d H/B$. Factorization first gives distance $O_d((H/B)^{1/d})$ to some root, hence the root is real and separated from the others for $K_d$ large. Factoring again gives distance $H^{O(1)}/B$. At this distance from $\alpha$ the derivative in $T$ of $y^{-d}f(yT,y)$ differs from $A'(\alpha)$ by $O(H^{O(1)}/B)$. Substitution of $\alpha+\beta/y+\gamma/y^2+\eta/y^3$ cancels terms through order three in $1/y$. The mean value theorem now gives (1).

Discard any case where $\gamma=0$ for a root in either chart. Conditional on $F_d,F_{d-1}$ and the other coefficients of $F_{d-2}$, there is at most one choice of the coefficient of $Y^{d-2}$ per root in the displayed chart. This costs $O_d(H^{-1})$ by a union bound. Thus $|\gamma|^{-1}\le H^{O(1)}$. In the cubic case put

$$
 g=F_3+F_2+F_1,\qquad t=g(x,y)=-F_0\in[-H,H]\cap\mathbb Z.
$$

Then $\eta=\eta_0+\eta_1 t$ with $\eta_1=1/A'(\alpha)$ and $\eta_0$ fixed by the top three forms.

We use the following elementary elimination bound. If coprime homogeneous integral forms of positive degrees $e,l$ and coefficient heights $M_1,M_2$ vanish at $[x:y:1]$, then

$$
 b(x,y)\ll_{e,l}M_1^l M_2^e.                                                        \tag{2}
$$

Indeed their projective intersection has at most $el$ points. Choose two distinct integers $s$ in $[0,el+1]$ with $[-s:1:0]$ outside the intersection. Substitution $X=T Z-sY$ gives a nonzero binary Sylvester resultant in $T$ since the generic line misses the finite intersection. Its coefficient height is $\ll_{e,l} M_1^l M_2^e$ by expansion, and $T=x+sy$ is a root. Apply the integer polynomial root bound for the two choices and invert the two linear equations. In particular two distinct smooth equations sharing $F_d$ cannot both vanish at a point of height $\ge H^{K_d}$, by applying (2) to their first equation and their nonzero lower-degree difference, homogenized to their own degrees. A nonzero constant difference cannot vanish.

## 3. A bounded number of exceptional conics

Fix the indicated leading pieces, chart and root. Let

$$
 V(x,y)=(y^2,y,1,x,x^2,xy),\qquad w=x-\alpha y-\beta .
$$

Use the six linear forms on $V$ displayed below.

$$
 y^2,\quad y,\quad 1,\quad w,\quad w^2,\quad yw-\gamma.                               \tag{3}
$$

Their coefficient determinant is $1$ by triangularity after interchanging the last two input coordinates and the last two output forms. The coefficients have absolute multiplicative heights $H^{O(1)}$ and degrees at most $d$. Their values have respective bounds $H^{O(1)} B^a$ for

$$
 a=(2,1,0,-1,-2,-1).
$$

In particular these forms do not depend on $\eta$ or $t$.

Apply [J.-H. Evertse, *On the quantitative Subspace Theorem*, Theorem B, equations (2.3)–(2.4)](https://arxiv.org/pdf/1008.2268#page=6). Take the ground field $\mathbb Q$, $S=\{\infty\}$, $n=R=6$, coefficient degree bound $d$, coefficient height bound $H_0=H^{O(1)}$, $C_\infty=1$ and $\delta=1/4$. The vector height there is $B^2$. Use exponent $1$ for the first form and $a_i/2+1/20$ for each of the other five. These exponents have maximum one and sum $-1/4$. When working with a dyadic shell later, this application still takes $B=|y|$ at each individual point. The first inequality holds exactly, and the other five absorb the factors $H^{O(1)}$ when $K_d$ is large. The large-height condition $B^2>\max(2H_0,6^{12/\delta})$ holds as well. Thus the vectors lie in $O_d(1)$ proper rational linear subspaces, uniformly in the chosen pieces.

A rational linear equation for each subspace gives a nonzero integral polynomial of degree at most two in $x,y$. These polynomials may have arbitrarily large coefficient heights. There is no appeal to a bound for those heights from the Subspace Theorem.

## 4. Every line contributes boundedly many points

The following holds for any line in a fixed chart and for a fixed root, with no height bound on its coefficients. If it contains two distinct integral points it is rational. On a horizontal line $y$ is fixed and (1) allows at most one integer $x$ at large height. Otherwise write

$$
 qx=py+a,\quad q>0,\quad \gcd(p,q)=1,\qquad u=p/q-\alpha,\quad v=a/q-\beta .
$$

Equation (1) implies

$$
 u y^2+v y=\gamma+\eta/y+O(H^{O(1)}|y|^{-2}).
$$

In particular $|\gamma|/2\le |uy^2+vy|\le 2|\gamma|$. This meets only $O(1)$ dyadic shells $B\le |y|<2B$, since either the magnitudes of the two terms are comparable within factor two, forcing $|y|\asymp|v/u|$, or the dominant one has magnitude comparable to $|\gamma|$. The second alternative includes a zero term.

On such a shell write $s=y/B$, $L(s)=a_2s^2+a_1s$ with $a_2=uB^2$, $a_1=vB$. Treat $[1,2]$ and $[-2,-1]$ separately. Suppose the shell has at least two retained points on the line. Subtracting the two expansions (1) gives

$$
 |q\alpha-p|\le H^{O(1)}/B
$$

because the two $y$ coordinates differ by a nonzero multiple of $q$. In particular $p/q$ is bounded by a power of $H$. By irreducibility of $A$ and the mean value theorem,

$$
 1\le |F_d(p,q)|\le H^{O(1)}q^d |u|,
 \qquad q\ge H^{-O(1)}B^{1/(d-1)}.                                                \tag{4}
$$

All $y$ coordinates on the line belong to one residue class modulo $q$.

First use $|L(s)-\gamma|\le H^{O(1)}/B$. If $|a_2|\le|\gamma|/16$ or $|a_2|\ge 4|\gamma|$, then $|L'(s)|=|L(s)/s+a_2s|\gg|\gamma|$ throughout the band. Each monotone branch contributes an interval in $y$ of length at most $H^{O(1)}$, less than $q$ by (4). Thus there are $O(1)$ points.

Otherwise $|a_2|\asymp|\gamma|$. For $d\ge4$ the value of $\eta$ is fixed, so use

$$
 |L(s)-\gamma-\eta/(Bs)|\le H^{O(1)}/B^2.
$$

The second derivative has absolute value $\gg|\gamma|$. The band has at most two intervals on each side of zero, each of $s$-length $\le H^{O(1)}/B$. Indeed for a function with second derivative of constant sign and magnitude at least $m$, on any interval where its values lie in a band of width $h$, midpoint convexity after subtracting a quadratic gives length at most $\sqrt{8h/m}$. The resulting $y$ lengths are again smaller than $q$.

For $d=3$ the first band still gives $y$ lengths at most $H^{O(1)}\sqrt B$ by the same curvature argument. Now $|u|\le H^{O(1)}/B^2$ gives the stronger $q\ge H^{-O(1)}B^{2/3}$ by the first part of (4). This exceeds the interval lengths. The line bound follows.

## 5. Local height intervals on an irreducible conic

A reducible conic is covered by its two lines over the algebraic closure. If a line carries at least two integral points, Section 4 applies. We need only a geometrically irreducible conic $Q(x,y)=0$, primitive integral of coefficient height $M$, among those from Section 3. Put $m=1$ if $d\ge4$ and $m=4$ if $d=3$. For each point use the row of $6m$ integers

$$
 W(x,y)=\big(V(x,y),\,t V(x,y),\,\ldots,\,t^{m-1}V(x,y)\big).
$$

For $m=1$ this simply means $V$, without defining $t$.

**Rank on the conic.** More than $2(3(m-1)+2)$ distinct points on the conic give a matrix of rank $5m$. Its kernel is spanned by the $m$ coefficient vectors of $Q$, each supported in a separate block. Indeed a linear relation is a polynomial

$$
 \sum_{j=0}^{m-1} g^j P_j,\qquad \deg P_j\le2
$$

with the sole term $P_0$ if $m=1$. By Bézout this polynomial is divisible by $Q$. This proves the assertion immediately when $m=1$. In the cubic case, let $Q_2$ be the degree-two homogeneous part and let $j$ be the largest index with $P_j\ne0$. The highest homogeneous part of the sum is $F_3^j$ times the highest homogeneous part of $P_j$, because all earlier terms have degree at most $3j-1$. Over $\mathbb Q$ we have $\gcd(F_3,Q_2)=1$ by irreducibility of $F_3$. Thus $P_j$ has degree two with leading form a scalar multiple of $Q_2$. Subtract this multiple of $Q$ from $P_j$. A nonzero remainder would give the same contradiction in degree below two. Continuing proves the kernel assertion over $\mathbb Q$, which suffices for the integer matrix.

**Lower bound for the minors.** If the rank is $5m$, choose $5m$ independent rows. One of their $5m$-column minors has absolute value at least $M^m$. To see this, the signed maximal minors are proportional over $\mathbb Q$ to the complementary minors of a kernel basis, by exterior duality or row reduction. For the disjoint basis above, the nonzero complementary minors are products of $m$ nonzero coefficients of $Q$ with independent choices, up to sign. Their gcd is one by primitivity, forcing the proportionality factor to be a nonzero integer. The largest product has magnitude $M^m$.

**Upper bound in a short interval of logarithmic heights.** Fix $\varepsilon=1/(100d)$ and suppose the points have $B\le |y|\le B^{1+\varepsilon}$ with $B\ge H^{K_d}$. Change columns first by (3) on each block. In the one-block case replace the last column by

$$
 yw-\gamma-(\eta/\gamma)w.
$$

This is $O(H^{O(1)}|y|^{-2})$ by (1). With four blocks, apply this same improvement in blocks $j=0,1,2$ after multiplication by $t^j$. It is a legitimate column operation, because

$$
 t^j\big(yw-\gamma-(\eta/\gamma)w\big)
 =t^j(yw-\gamma)-(\eta_0/\gamma)t^jw-(\eta_1/\gamma)t^{j+1}w.
$$

Keep the final block unchanged. All transformations and their inverses have entries $\le H^{O(1)}$ in absolute value. They are independent of the points within this family.

The column bounds are $H^{O(1)}|y|^a$ with exponents

$$
 (2,1,0,-1,-2,-2)
$$

in each improved block. The unmodified last block in the cubic case has exponents $(2,1,0,-1,-2,-1)$. The factors $t^j$ cost at most $H^3$. The sum of the largest $5m$ exponents is zero for $m=1$ and one for $m=4$ (the sum of all 24 is $-7$, with four exponents $-2$ to omit). Positive exponents have total $3m$. Thus every $5m$-row, $5m$-column minor has absolute value at most

$$
 H^{O(1)} B^{\mathbf 1_{d=3}+3m\varepsilon}.
$$

The same bound applies before the transformation by Cauchy–Binet using the inverse.

If there were enough points for rank $5m$, then

$$
 M^m\le H^{O(1)}B^{\mathbf 1_{d=3}+3m\varepsilon}.
$$

But (2) applied to the smooth equation of any one of these points and $Q$ gives $B\ll_d H^2 M^d$. They are coprime by irreducibility and the difference in degrees. Consequently

$$
 B\le H^{O(1)} B^{(d/m)\mathbf 1_{d=3}+3d\varepsilon},
$$

where the exponent of $B$ on the right is at most $3/4+3/100<1$. This is impossible for large enough $K_d$. We have therefore bounded the number of points on each conic in such an interval by four for $d\ge4$ and 22 for $d=3$.

## 6. Removing the height cutoff

Fix one irreducible conic $Q$ as above. If it carries fewer than five points we are done. Otherwise take five of smallest $|y|$, breaking ties arbitrarily, and let $B_0$ denote the largest of those five heights. The five ordinary rows $V$ have rank five, since two independent quadratics through the five points would contradict Bézout. Their maximal minors give coefficients of $Q$ up to an integer factor. Thus $M\ll B_0^{10}$, and by (2) every remaining point satisfies

$$
 B_0\le |y|\ll_d H^2 B_0^{10d}\le B_0^{10d+3}
$$

for large $H$. This range is covered by $O_d(1)$ intervals of Section 5 by iterating $B\mapsto B^{1+\varepsilon}$. Hence the conic contributes $O_d(1)$ points over all heights. This step bounds counts without requiring an effective absolute height for the first five points.

There are boundedly many exceptional conics, roots and charts per fixed list of leading pieces. By uniqueness in Section 2, there are at most $O_d(1)$ retained equations admitting an integral point above the threshold for each such list. There are $O(H^9)$ lists for cubics, with $N=10$. For $d\ge4$ there are $O_d(H^{4d-2})$ lists and $N-(4d-2)=(d-2)(d-3)/2\ge1$. Dividing by the box size and adding the discarded probability gives the claimed $O_d(H^{-1})$. $\square$
