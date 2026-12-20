# A sharp transition in the finite-field analytic rank of rectangular permanents

Fix $d\ge3$, put $q=d-1$, and let $\mathbb F_Q$ have characteristic $p>q$. Consider the tensor

$$
E_{d,m}(x^1,\ldots,x^d)
=\sum_{i_1,\ldots,i_d\ \mathrm{distinct}}x^1_{i_1}\cdots x^d_{i_d},
\qquad x^j\in\mathbb F_Q^m.
$$

Write $Z_m$ for the set of choices of the first $q$ rows giving the zero linear form in the last row. Its density $|Z_m|/Q^{qm}$ is the bias of $E_{d,m}$ by character orthogonality. The analytic rank is the negative base-$Q$ logarithm of this density.

Define

$$
L=2^q-2,\quad D=2^q-q-1,\quad
s_Q=Q\big(1-(1-Q^{-1})^q\big),\quad
e=\mathbf 1_{p\mid(m-q)},\quad n=m-e.
$$

**Theorem.** Uniformly as $m\to\infty$, with the field allowed to vary arbitrarily subject to $p>q$,

$$
\frac{|Z_m|}{Q^{m(q-1)+e}}
=\big(q+1+Q^{-D}s_Q^{n+1}\big)(1+o_q(1)).
$$

In particular the relative error tends to zero also for fixed fields. Two consequences illustrate the different regimes.

* For fixed $Q$, the analytic rank divided by $m$ tends to $1-\log_Q s_Q$.
* If $Q\to\infty$ and $m/\log Q\to c\in(0,\infty)$, then
$$
n-\operatorname{arank}(E_{d,m})\ \longrightarrow\
\max\{0,c\log q-D\}.
$$
At the transition itself, if $(n+1)\log q-D\log Q\to u$ is finite, the normalized point count tends to $q+1+\exp(u)$.

The proof identifies two competing contributions to the bias. One comes from an irreducible column hypersurface and from individual zero rows. The other comes from complete factorization into coordinate hyperplanes. Every intermediate pattern is negligible even at the transition. For background on finite-field analytic and geometric rank, see [Kopparty, Moshkovitz and Zuiddam](https://discreteanalysisjournal.com/article/73322-geometric-rank-of-tensors-and-subrank-of-matrix-multiplication) and [Ganz](https://hexagonmath.org/2612.04195).

## A reduction and an exact finite sum

Each equation of $Z_m$ is the rectangular permanent of the first $q$ rows omitting one column. If $p\mid(m-q)$, these equations are unchanged by translating any row by a constant. Indeed the extra coefficient is a smaller rectangular permanent times the number $m-q$ of completions. Translate the final column to zero. The remaining equations are those of $Z_{m-1}$, since the full rectangular permanent on the other columns is already forced to be zero by summing their omitted-column equations, with multiplier $m-1-q=-1$ in the field. Thus $|Z_m|=Q^q|Z_{m-1}|$. It suffices throughout the proof to consider width $n$ with $p\nmid(n-q)$.

Write $z_i$ for a column and $z_J=\prod_{a\in J}z_a$ for a column vector $z$. Let $E_A$ be the rectangular permanent on the rows in $A\subseteq[q]$, with $E_\varnothing=1$, and write $E_A^{(i)}$ when omitting column $i$. By iterating
$E_A^{(i)}=E_A-\sum_{a\in A}(z_i)_a E_{A\setminus\{a\}}^{(i)}$ we have

$$
E_A^{(i)}=\sum_{J\subseteq A}(-1)^{|J|}|J|!\,(z_i)_J E_{A\setminus J}.
$$

Summing over $i$ gives the invertible triangular relations

$$
|A|E_A+\sum_{\varnothing\ne J\subseteq A}
(-1)^{|J|}|J|!\,M_J E_{A\setminus J}=0,\qquad
M_J=\sum_i(z_i)_J
$$

for all nonempty $A$. Both $|A|$ and $|A|!$ are units.

Use the polynomial

$$
F(z)=\sum_{J\subseteq[q]}(-1)^{|J|}|J|!\, E_{[q]\setminus J}z_J.
$$

Its evaluations on the columns are precisely the equations of $Z_n$. Their sum equals $(n-q)E_{[q]}$, so $F(0)=0$ on $Z_n$.

Conversely take any multiaffine $F$ with constant term zero and full monomial coefficient $(-1)^q q!$. Its coefficients prescribe all $E_A$ and hence the target moments. Denote by $b_F$ the $L$ target moments on nonempty proper subsets of $[q]$, and by $\phi$ the vector of their monomials. If the columns lie on $F=0$ and $\sum_i\phi(z_i)=b_F$, the full moment is automatic by summing $F(z_i)=0$ and using the triangular relation. Thus the columns recover this very $F$ and no tuple is counted twice.

Fix a nontrivial additive character $\psi$. For $g(z)=\lambda\cdot\phi(z)$ write

$$
A(F,\lambda)=Q^{1-q}\sum_{F(z)=0}\psi(g(z)).
$$

Orthogonality gives the exact identity

$$
\frac{|Z_n|}{Q^{n(q-1)}}=
Q^{-L}\sum_F\sum_{\lambda\in\mathbb F_Q^L}
\psi(-\lambda\cdot b_F)\,A(F,\lambda)^n. \tag{1}
$$

## Complete factorization

Every such $F$ is nonzero on at least $(Q-1)^q$ points. Equality holds exactly for a scalar times $\prod_i(z_i-c_i)$. Indeed write $F=z_q U+V$. Each point where $U\ne0$ gives $Q-1$ nonzero values, so induction gives the bound. Equality forces $U$ to be a product of shifted coordinates and $V$ to vanish whenever $U$ does. Consequently $V$ is divisible by each of those linear factors, since a multiaffine polynomial vanishing on the entire finite grid is zero. Thus $V$ is proportional to $U$.

The completely factored polynomials with constant term zero number $Q^q-(Q-1)^q=Q^{q-1}s_Q$. Their zero frequencies contribute exactly $Q^{-D}s_Q^{n+1}$ to (1). No other term has modulus $s_Q$ before taking powers. Indeed equality in the triangle inequality on such a union of coordinate hyperplanes would force $\psi(g)$ constant on every hyperplane. A multiaffine function on a full grid that is nonconstant takes all field values by varying one coordinate. Hence $g$ must itself be constant there, with the same constant on all hyperplanes. Subtracting that constant gives divisibility by the whole product, impossible for nonzero $\lambda$ because $g$ lacks a full monomial.

For each fixed $Q$, (1) is a finite sum, proving the theorem in that case since $s_Q>1$. We now consider $Q\to\infty$.

## Fourier estimates for factors

Normalize the geometric irreducible factors of $F$ to have leading coefficient one, keeping the overall scalar outside. They involve disjoint nonempty variable blocks partitioning $[q]$, by additivity of each variable degree. They are defined over $\mathbb F_Q$ because Frobenius fixes their variable sets and their normalization. Write their block sizes as $a_i$ and the number of blocks as $s$.

Each factor hypersurface has $Q^{q-1}+O_q(Q^{q-2})$ points. Solve for one occurring variable. The coefficient and constant part in that variable are coprime by irreducibility, so the exceptional locus where both vanish has codimension at least two in the other variables. The estimate follows from the degree bound on point counts, using Bézout and projection. Pairwise intersections of distinct factor hypersurfaces have $O_q(Q^{q-2})$ points as well.

If $g$ is not algebraically constant on one factor hypersurface, its character sum there is $O_q(Q^{q-3/2})$. Indeed on the solving chart the resulting rational function has numerator degree at most two and denominator degree at most one in each variable. It has a nonzero partial derivative since $p>2$ and a nonconstant univariate rational function of zero derivative has degree at least $p$. With all variables other than that differentiation variable fixed, the function is nonconstant except on $O_q(Q^{q-3})$ parameter choices, by nonvanishing of a coefficient of the derivative numerator and of the denominator. With no parameters there are no exceptions. Constant denominator gives the linear or quadratic Gauss bound. For linear denominator shift the pole to zero to obtain $ax+b+c/x$ on the nonzero elements. If $ac\ne0$ apply the [Weil bound for Kloosterman sums](https://www.renyi.hu/~gharcos/weil.pdf), giving at most $2\sqrt Q$ in absolute value. For $ac=0$ nonconstancy and orthogonality give absolute value one. Summing and including the chart complement gives the claimed estimate.

Let $I$ be the set of factors where $g$ is algebraically constant, put $r=|I|$ and $h=\sum_{i\in I}a_i$. When $r>0$ the constants are equal, say to $c$, because the hypersurfaces meet. Thus

$$
A(F,\lambda)=r\psi(c)+O_q(Q^{-1/2})
$$

with the leading term zero for $r=0$. For prescribed nonempty $I$ the frequencies constant on at least those factors form a vector space of dimension

$$
J=2^{q-h}-1.
$$

Indeed $g-c$ must be divisible by their product, with a multiaffine multiplier in the remaining variables. The multiplier has zero full monomial coefficient to exclude the full monomial in $g$, and $c$ is determined by $g(0)=0$.

For $n>C_q\log Q$ with a sufficiently large fixed $C_q$, all terms except complete factorizations at frequency zero together are negligible relative to $Q^{-D}s_Q^{n+1}$. In fact then $r\le q-1$ for the other terms, and even the bound $Q^L(q-1+O_q(Q^{-1/2}))^n$ suffices. Enlarge $C_q$ so that the term $q+1$ is negligible as well. We may now assume $n\le C_q\log Q$.

## Excluding intermediate contributions

The terms $r=0$ contribute $o(1)$ by the estimate $Q^L(O_q(Q^{-1/2}))^n$ and $n\to\infty$. For $r>0$ we can replace $A(F,\lambda)^n$ by $r^n\psi(nc)$ with error $o_q(r^n)$ uniformly, by the logarithmic bound on $n$.

For specified block pattern and $I$, set $P=\sum_i(2^{a_i}-1)$. There are $O_q(Q^{P-1})$ choices of $F$, since a constant term must vanish in one factor. Thus the absolute contribution is

$$
O_q\big(Q^{P-1+J-L}r^n\big).
$$

Concentrating all excess size in a single block of $I$, and merging any outside blocks, gives

$$
P-1+J-L
\le 2^{h-r+1}+r-3+2^{q-h+1}-2^q
\le -D_r,\qquad
D_r=2^q-2^{q-r+1}-r+1.
$$

The last bound is the common endpoint value at $h=r,q$ of a strictly convex function of $h$. We have $D_1=0$, $D_q=D$, and

$$
D_r>D\frac{\log r}{\log q}\qquad (1<r<q).
$$

Indeed the consecutive slopes $(2^{q-r}-1)/\log(1+1/r)$ strictly decrease. The numerators more than halve, while the logarithms decrease by less than a factor of two since $(1+1/(r+1))^2>1+1/r$. This proves the strict chord inequality.

It follows that each intermediate contribution is $o(1+Q^{-D}q^n)$ by writing $Q^{-D_r}r^n$ as a strictly negative power of $Q$ times $(Q^{-D}q^n)^{\log r/\log q}$. There are only boundedly many patterns, and $q^n/s_Q^n=1+o(1)$ in this range. For $r=q$ we have exactly the completely factored zero-frequency term already counted.

## The constant term in the asymptotic

For $r=1$ the only surviving patterns have $h=q$ or $h=1$, with any outside variables forming a single factor. In the first case $F$ is irreducible and the frequency is zero. There are $Q^L+O_q(Q^{L-1})$ such polynomials, since the reducible parameter families have strictly smaller dimension by the coefficient count. This contributes $1+o(1)$.

In the second case the chosen factor is $z_i-a$ and the other factor is irreducible on the remaining variables. Write $J=2^{q-1}-1$. We can sum the leading approximation $\psi(nc-\lambda\cdot b_F)$ over the entire $J$-dimensional space of frequencies constant on $z_i=a$. This adds only the zero frequency, with aggregate error $o(1)$ under the normalization $Q^{-L}$, since there are $O_q(Q^J)$ choices of $F$ in this pattern and $L=2J$.

By orthogonality this sum is zero unless every frequency in that space satisfies $nc=\lambda\cdot b_F$ in the field. Indeed the difference is a linear functional. Taking $g=z_i$ gives $na=M_{\{i\}}=qa$, the latter by comparing the coefficient of the monomial missing $i$ in $F$. Thus $a=0$.

When $a=0$ all prescribed moments involving $i$ vanish. This follows first for the $E_A$ containing $i$ by divisibility of $F$ by $z_i$, then for the $M_A$ by the triangular relations. Every frequency in the space is now divisible by $z_i$ and has $c=0$, so the sum is exactly $Q^J$. The other factor has $Q^J+O_q(Q^{J-1})$ possibilities because its constant term is unrestricted and reducible choices lose a parameter. Hence this case contributes $1+o(1)$ for each $i$, including when $q=2$ and the designated factor is distinguished by $I$.

This accounts for $q+1$ and completes the estimate in every unbounded-field regime. Together with the fixed-field argument this is uniform, since any sequence of bounded field sizes has a constant subsequence. Taking logarithms gives the stated consequences. $\square$
