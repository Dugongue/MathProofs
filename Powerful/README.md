# Effective finiteness for powerful zero sums with overlapping prime factors

Let $n\ge3$. Take primitive integer tuples with $\sum_i a_i=0$ and no nonempty proper vanishing subsum. Write $H=\max_i |a_i|$. For a prime dividing the product let $k_p$ count the entries divisible by $p$, necessarily between $1$ and $n-2$. Define

$$
T=\binom{n-2}{2},\qquad q=\binom{n-1}{2},\qquad
B=\max(T,n-2),\qquad w_k=k-\frac{k(k-1)}{2(n-2)}.
$$

**Theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). Given $n$ and a finite set of primes $S$, one can list all such tuples satisfying

$$
\sum_{i=1}^n\frac{1}{m_i}<\frac1B,\qquad
\sum_{i=1}^n\frac{v_p(a_i)}{m_i}\ \ge\ w_{k_p}
\quad(p\mid {\textstyle\prod_i}a_i,\ p\notin S) \tag{1}
$$

for **some** positive integers $m_i$. A single finite list covers the unbounded range of exponents. In particular this applies when every nonzero valuation outside $S$ of each $a_i$ is at least $m_i$.

For four terms one may take all $m_i=9$. A prime hitting two entries only needs total valuation $14$. For five terms one may take all $m_i=16$. The required totals for primes hitting one, two or three entries are $16,27,32$, respectively. In particular the primitive nondegenerate signed sums of five perfect powers with exponents at least $16$ have an effectively listable finite set of **term tuples**. An entry of absolute value one can of course have infinitely many exponent descriptions.

Here is a quantitative form. Take nonnegative rational weights $t_i$ with $\sigma=\sum_i t_i<1/B$, and put

$$
\Delta(a)=\sum_{p\mid\prod_i a_i}
\max\left(0,1-\frac{\sum_i t_i v_p(a_i)}{w_{k_p}}\right)\log p,\qquad
C_*=\max\left(\frac{T}{1-T\sigma},\frac{q}{1-(n-2)\sigma}\right).
$$

For rational $c>C_*$ and rational $M>0$, one can compute every tuple with

$$
H\exp(-c\Delta(a))\ge M. \tag{2}
$$

Consequently the optimal multiplier of $\exp(c\Delta)$ and all its maximizers are computable, by starting with any example such as $(1,\ldots,1,1-n)$ and a positive rational lower bound for its ratio. The multiplier has a computable positive integer power in $\mathbb Q$. At $t_i=0$ this includes exact optimization for the ordinary radical at every rational exponent above $q$.

This is a written conditional argument. The context includes [Campana points on diagonal hypersurfaces](https://arxiv.org/abs/2302.08164) and [Abramovich and Várilly-Alvarado on Vojta and Campana points](https://arxiv.org/abs/1608.05651). Here the local overlap allowance comes from distinct rows in a determinant. To obtain finiteness we descend through every positive-dimensional exceptional component.

## A determinant in arbitrary dimension

Work in the projective zero-sum hyperplane with all proper subsum hyperplanes removed. For an integral projective stratum of dimension $b>0$ meeting this open set, work first over an algebraically closed field of characteristic zero. Let $X$ be a smooth projective resolution with simple normal crossings reduced inverse image $D$ of the coordinate boundary. Write $A$ for the pulled-back hyperplane bundle and $L=K_X+D$ in additive notation.

Put $f_i=X_i/X_n$ and let $C$ be the space of constant relations among these functions. Choose $b$ independent $d\log f_i$ with wedge $W$ and dual rational vector fields $\partial_j$. They exist since the ratios generate the function field. Let $E_d$ be the function-field span of the rows

$$
(u_i\partial_{j_1}\cdots\partial_{j_e}f_i)_i,\qquad u\in C,\quad 0\le e\le d.
$$

The ranks increase strictly to $n-1$. In fact all rows sum to zero. A plateau would make the space stable under all derivations. Derivatives of its reduced echelon basis have zero pivot entries and hence vanish, so that basis is constant. If its rank were below $n-1$, a constant annihilator $v$ with at least two distinct entries would exist. Its annihilation of $E_0$ makes $C$ stable under multiplication by $v$ coordinatewise. Interpolation on the entries of $v$, starting with the all-ones relation, would put a proper level-set indicator in $C$, which is excluded.

Start with $f$ and its $b$ independent first derivative rows from the all-ones relation. Complete to a basis of $E_1$ and extend in increasing orders to $n-1$ rows. The $j$th additional row has order at most $j+1$. Divide each column by $f_i$. The signed maximal minors represent $[f_i]$ by the kernel identity. Multiplication by $W^{\binom{n-b}{2}}$ makes them regular sections of the corresponding power of $L$.

Indeed, locally $W=w\omega$ in a logarithmic volume frame, and $w\partial_j$ are regular logarithmic vector fields by the adjugate formula. In the additional rows replace derivative words by words in these fields. This scales each order-$d$ row by $w^d$ modulo earlier rows, exactly for first-order rows. The normalized entries are regular since $vf_i/f_i$ is regular for each logarithmic field $v$, and $v(gf_i)/f_i=vg+g\,vf_i/f_i$. The minors of the initial $b$ normalized derivative rows are wedges of logarithmic forms divided by $W$, so one further factor of $w$ suffices by expansion. The total cost is at most $1+2+\cdots+(n-b-1)$. Dividing by a nonvanishing coordinate on each chart gives a nonzero section of

$$
\binom{n-b}{2}L-A. \tag{3}
$$

In particular the coefficient is at most $T$ if $b\ge2$.

## What a simultaneous zero costs on a curve

In dimension one use an increasing-order row basis starting with a full basis of $E_0$. Let $l$ be the sum of the $n-1$ row orders. The $j$th smallest order is at most $j-1$ by strict rank growth, so $1\le l\le q$. For each mark $P$ on the smooth curve let $d_{iP}$ be the order of the coordinate section of $A$, and $k(P)$ the number of positive orders. Write $e=\deg A$ and $g$ for the genus.

Use ordinary differentiation in a local parameter. Under change of parameter the derivative rows transform triangularly, so the normalized minors times the local differential to power $l$, divided by a nonvanishing coordinate, define a rational section of $lK_X-A$. This calculation allows any local nowhere-zero frame for $A$ in place of the common denominator $X_n$. A common rescaling of the $f_i$ only adds lower-order rows after normalization, by the product rule. In a regular frame entries from nonvanishing columns have no poles. Each vanishing column in an order-$d$ row costs at most $d$ in pole order. A determinant term uses distinct rows. Its pole order is thus at most

$$
R_P=\min\left(l,\sum_{j=1}^{k(P)}(n-1-j)\right)
=\min\left(l,(n-2)w_{k(P)}\right).
$$

It follows that $e\le l(2g-2)+\sum_P R_P$. Define the rational divisor

$$
J=\sum_P \tau_P P,\qquad
\tau_P=\min\left(1,\frac{\sum_i t_i d_{iP}}{w_{k(P)}}\right).
$$

Since $R_P=(1-\tau_P)R_P+\tau_P R_P\le(1-\tau_P)l+(n-2)\sum_i t_i d_{iP}$, summing and using $\sum_P d_{iP}=e$ gives

$$
\deg(L-J)\ \ge\ \frac{1-(n-2)\sigma}{l}e
\ \ge\ \frac{1-(n-2)\sigma}{q}e. \tag{4}
$$

The divisor $J$ descends over the field of the curve. At good primes the marks are disjoint in geometric reduction. If the lifted point meets a mark to order $a>0$, its primitive coordinate orders are $a d_{iP}$. Thus $a\tau_P$ plus the coefficient of $\log p$ in $\Delta$ is at least one. This remains true for nonsplit marks by passing locally to an unramified splitting extension.

## Effective height estimates

We give the constants argument because a qualitative bounded error alone would not justify the algorithm. Work over $\mathbb Q$. Suppose that $J$ is an effective rational divisor on $X$, $\alpha>0$ rational, and there is a nonzero section $s$ of

$$
m(L-\alpha A-J)
$$

for some positive integer $m$ clearing denominators. Then one can choose a presentation of $h_L$ and compute a constant $C_0$ and a finite set $S_0$ such that, away from the zeros of $s$ and $J$,

$$
h_L(x)\ \ge\ \alpha\log H+\sum_{p\notin S_0}\operatorname{ord}_p J(x)\log p-C_0. \tag{5}
$$

Here $\operatorname{ord}_p J(x)$ is model intersection multiplicity, extended linearly. To see this, choose a sufficiently high very ample twist $B_0$ with $B_0$ and $B_0+L$ globally generated. Use bases $u_j,v_j$ of their sections and take $h_L=h([v_j])-h([u_j])$. We can arrange that products of $m$ sections of $B_0+L$ span the sections of $m(B_0+L)$. Indeed apply Serre vanishing to the ideal of the small diagonal in $X^m$ twisted by the exterior product of $m$ copies of $B_0+L$, increasing the common ample twist. Surjectivity is testable by linear algebra.

Multiply $s$ by the canonical section of $mJ$, by each coordinate to power $m\alpha$ and by each $u_j^m$. Write the resulting sections as degree-$m$ polynomials in the $v_j$. Clear all denominators by a common integer. For a primitive integral vector representing $[v_j(x)]$, the resulting polynomial values are integers of maximum absolute value at most a computable constant times $\exp(m h([v_j]))$. Their projective logarithmic height is exactly $m\alpha\log H+m h([u_j])$. Outside an effective finite set of primes their gcd contains $p^{m\operatorname{ord}_p J(x)}$ by the section identity in an integral local frame and generation by the $v_j$. Comparison proves (5). All the model exclusions can be made by spreading out these finitely many charts, sections, generation identities and boundary factorizations, enlarging the inverted integer until the required equalities and disjointness hold. They are verifiable by polynomial ideal computations.

## Descent and enumeration

On each geometrically integral stratum over $\mathbb Q$ of dimension at least two use $J=0$, $\alpha=1/\binom{n-b}{2}$ in (5) by (3). For primitive coordinates, outside any finite set of primes the truncated count of contacts is at most

$$
\Delta(a)+\sigma\log H
$$

after removing bad model primes. Indeed $w_k\ge1$, and $\sum_p v_p(a_i)\log p=\log |a_i|\le\log H$. On curves choose rational $1/c<\alpha<(1-(n-2)\sigma)/q$. Equation (4) ensures that a suitable $m,s$ for (5) can be found by increasing the multiple and computing sections. Here the truncated count is bounded by $\Delta(a)$ plus the intersection sum in (5).

Use Theorem A with degree one, big bundle $A$ presented by the coordinates, and the indicated $h_L$. Exclude all bad primes in the contact count. Off a computable proper closed set it gives $h_L\le N^{(1)}+\eta\log H+C_1$ with computable $C_1$. Combining with (5), in dimension at least two we obtain

$$
(\alpha-\sigma-\eta)\log H\le\Delta(a)+C_0+C_1.
$$

On curves the same holds with $\alpha-\eta$ on the left. Choose positive rational $\eta$ so the left coefficient $\beta$ exceeds $1/c$ in either case. This is possible by the definition of $C_*$. At points satisfying (2) we then have

$$
(\beta-1/c)\log H\le C_0+C_1-(\log M)/c.
$$

This gives a computable integral height cutoff. One can always round outwards. The final test (2) is exact after clearing rational exponents.

Start with the whole hyperplane. Recurse on the proper exceptions, including the complement of the birational chart and the image of any excluded section zeros. Ignore components contained in forbidden hyperplanes. If an irreducible rational component splits geometrically, rational points lie in intersections of distinct conjugates, so descend there. Resolutions with normal crossings, decomposition, projection and section computations are effective in characteristic zero. Dimension decreases and zero-dimensional strata can be solved directly. Enumeration up to the resulting cutoffs and filtering the isolated points proves (2).

Finally, the signatures in (1) are covered by finitely many computable coordinatewise lower bounds which themselves satisfy the strict reciprocal-sum condition. Sort the exponents increasingly. At a prefix with positive remaining budget $d=1/B-\sum_{\rm prefix}1/m_i$ and $r$ entries still to choose, choose $L_0$ at least the preceding exponent and large enough that $r/L_0<d$. All continuations with next entry at least $L_0$ are covered by appending $r$ copies of $L_0$. For each smaller admissible next entry recurse, stopping at full length. Restore every permutation. Replacing the exponents by such lower bounds only makes the local tests easier. For each bound take $t_i=1/m_i$. Condition (1) forces $\Delta\le\sum_{p\in S}\log p$, so (2) with any integer $c>C_*$ and $M=(\prod_{p\in S}p)^{-c}$ suffices. Testing the finitely many covering signatures gives exactly the desired list.
