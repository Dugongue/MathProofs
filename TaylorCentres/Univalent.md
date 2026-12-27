# A univalent function with just one centre of absolute Taylor convergence

Write $\phi_w(z)=(z-w)/(1-\bar w z)$ for $w$ in the open unit disc $\mathbb D$. Let $\|g\|_A$ be the absolute sum of Taylor coefficients at zero, allowing infinity.

**Theorem.** There exists an analytic $f$ with $\Re f'>0$ throughout the disc and

$$
\{w\in\mathbb D : \|f\circ\phi_w\|_A<\infty\}=\{0\}.
$$

This answers the univalent part of Hayman and Lingham's Problem 5.21 negatively. Indeed the divided difference between any two distinct points is the average of the derivative along their segment, so it has positive real part.

## Building blocks

Fix an annulus $D=\{w:a\le |w|\le b\}$ with $0<a<b<1$. Let $p\ge2$ be an integer and $\zeta$ range over the $p$th roots of unity. For $0<r<1$ use the logarithms vanishing at zero in

$$
F(z)=-\frac1p\sum_\zeta\zeta\log(1-rz/\zeta).
$$

Then $F'(z)=r/(1-(rz)^p)$ has positive real part. Root orthogonality gives

$$
\|F\|_A=\sum_{k\ge0}\frac{r^{kp+1}}{kp+1}\le1+\frac1p\log\frac1{1-r}.
$$

For $n\ge1$ the coefficient of $z^n$ in $F\circ\phi_w$ is

$$
\frac1{pn}\sum_\zeta\zeta\left(\frac{\bar w+r/\zeta}{1+rw/\zeta}\right)^n.
$$

Indeed factor the numerator and denominator inside the logarithm and use $\sum_\zeta\zeta=0$. The base in parentheses has modulus at most one and differs by $O_D(1-r)$ from $u_\zeta=(1+\bar w\zeta)/(\zeta+w)$ of modulus one. For $N=\lfloor(1-r)^{-1/2}\rfloor$ and $X_n=\sum_\zeta\zeta u_\zeta^n$, telescoping the powers therefore gives

$$
\sum_{n=1}^N |[z^n] (F\circ\phi_w)|\ge
\frac1p\sum_{n=1}^N\frac{|X_n|}{n}-O_D(N(1-r)).
\tag{1}
$$

## Counting equal sums

For $y_1<\cdots<y_m$ with strictly increasing successive gaps, the number of ordered solutions to $y_i+y_j=y_k+y_l$ is $O(m^{5/2})$.

Write $r_s$ for the number of ordered representations of $s$. In order of increasing first index the second indices decrease. If $r_s\ge R\ge4$, at least $R/4$ consecutive transitions have both jumps at most $4m/R$, since each index has total variation at most $m$. Such a transition from $(i,j)$ to $(i+h,j-k)$ satisfies

$$
y_{i+h}-y_i=y_j-y_{j-k}.
$$

For fixed $i,h,k$ this determines $j$ uniquely by strict increase of the gaps, and hence determines $s$. Thus at most $O(m^3/R^3)$ sums have $r_s\ge R$. The contribution to $\sum_s r_s^2$ below $\sqrt m$ is at most $m^{5/2}$ since $\sum_s r_s=m^2$. On dyadic ranges $R\le r_s<2R$ above this threshold the contributions are $O(m^3/R)$, with the same total bound. Bounded $m$ is immediate.

## Uniform growth after composition

Use probability weights $1/(nH_N)$ for $1\le n\le N$, with $H_N=\sum_{n=1}^N1/n$. Write $\|\cdot\|_q$ for the associated norms. For sufficiently large $p$ and then all sufficiently large $N$ depending on $p,D$ we claim

$$
\|X\|_1\ge c_D p^{1/4}\qquad(w\in D).
\tag{2}
$$

The $u_\zeta$ are conjugates of $\phi_{-w}(\zeta)$. The increasing lift of the angle of $\phi_{-w}(e^{it})$ has derivative $(1-|w|^2)/|1+\bar w e^{it}|^2$. This derivative increases strictly on a short interval about $\arg w+\pi/2$. Its upper bound depends only on $D$, so we may use a fixed positive interval length small enough that the image has length less than $\pi$. A consecutive group $I$ of at least $c_Dp$ roots therefore gives lifted image angles with strictly increasing gaps. Equality of products of two corresponding $u$'s is exactly equality of angle sums since the sums range over less than $2\pi$. Thus at most $C p^{5/2}$ ordered quadruples in $I$ give equal products.

Put $Y_n=\sum_{\zeta\in I}\zeta u_\zeta^n$. Logarithmic averages of $v^n$ for $|v|=1$ tend to zero unless $v=1$, by summation by parts. Distinct roots have distinct images. Hence at fixed $p,w$,

$$
\|X\|_2^2\longrightarrow p,\qquad
\mathbb E(X\overline Y)\longrightarrow |I|,\qquad
\limsup\|Y\|_4^4\le C p^{5/2}.
$$

For the fourth moment expand and bound each surviving term by one. With a factor of two of slack these bounds hold uniformly for large $N$, with $I$ chosen suitably for each $w$. Indeed around any $w_0$ keep its $I$ fixed. The finitely many phases different from one at $w_0$ stay separated from one on a neighborhood, so their averages tend uniformly to zero there. The fourth moment terms resonant at $w_0$ are bounded by one throughout and the second moment diagonal terms are constant. Take a finite cover of $D$.

By Hölder and interpolation,

$$
c_Dp\le|\mathbb E(X\overline Y)|
\le\|X\|_1^{1/2}\|X\|_2^{1/2}\|Y\|_4
\le C\|X\|_1^{1/2}p^{1/4+5/8}.
$$

This gives (2). As $r$ tends to one, $H_N$ is asymptotic to half of $\log(1/(1-r))$. By (1) and (2) the ratio of the transformed partial absolute sum to $\|F\|_A$ is at least $c'_D p^{1/4}$ uniformly on $D$ for $r$ sufficiently close to one after $p$ is fixed.

## Passing to one function

Take $D_j=\{1/(j+2)\le |w|\le1-1/(j+2)\}$ for $j\ge1$. At stage $j$ choose a positive multiple $B_j$ of a building block with $\|B_j\|_A=\epsilon_j$, starting at $\epsilon_1=1/2$. The preceding ratio can be arbitrarily large, so we can ensure for some $N_j$ that

$$
\sum_{n=1}^{N_j}|[z^n] (B_j\circ\phi_w)|
> j+1+\sum_{i<j}\|B_i\circ\phi_w\|_A
\qquad(w\in D_j).
$$

The right side is bounded on this annulus because the finitely many earlier blocks extend analytically across the closed disc and their compositions extend to a common larger disc by compactness. Take $\epsilon_{j+1}=\min(\epsilon_j/2,1/(4N_j))$.

The series $f=\sum_j B_j$ converges in absolute Taylor norm. Locally uniform convergence of derivatives gives $\Re f'>0$ since every summand has derivative with positive real part. After composition at any centre the tail after stage $j$ has supremum norm at most $2\epsilon_{j+1}$. By Cauchy's estimate its first $N_j$ positive frequencies cost at most $1/2$ in absolute sum. Subtracting the earlier terms as well, the corresponding sum for $f\circ\phi_w$ exceeds $j$ throughout $D_j$. Each nonzero centre belongs to all sufficiently late annuli. This proves the theorem.

## Source

W. K. Hayman and E. F. Lingham, *Research Problems in Function Theory*, arXiv:1809.07200, Problem 5.21. The question was identified through *Solved conjectures*, issue 3349, “Möbius changes of centre and absolutely convergent Taylor series”. This is a written proof without formal verification or a priority claim.
