# Recovering capacity from consecutive independence numbers

Let $F$ be a finite nonempty graph of order $v$. Write $a_i=\alpha(F^{\boxtimes i})$, with $a_0=1$. Its Shannon capacity in multiplicative units is $\lambda=\lim_i a_i^{1/i}=\sup_{i\ge1}a_i^{1/i}$ by concatenation and repetition of fixed blocks. For $m\ge1$ let $E_m$ be the independent graph on $m$ vertices and put

$$
b_n(m)=\alpha\big((F\sqcup E_m)^{\boxtimes n}\big)
=\sum_{i=0}^n\binom ni m^{n-i}a_i.
$$

The identity follows by separating component patterns in the strong power. We prove that adjoining just one isolated vertex already permits recovery from consecutive terms,

$$
\boxed{\quad \lambda=\lim_{n\to\infty}\left(\frac{b_{n+1}(1)}{b_n(1)}-1\right).\quad}
$$

This yields a test for algebraicity by a linear relation valid even on a single unbounded subsequence. We give a more general version with an explicit error estimate.

## Polynomial smoothing

For a nonzero polynomial $P(X)=\sum_{j=0}^k c_jX^j$ with nonnegative integer coefficients, write $P(F)$ for the disjoint union of $c_j$ copies of the $j$th strong power of $F$ for every $j$. A zeroth power means one vertex. Set

$$
B_n=\alpha\big(P(F)^{\boxtimes n}\big),\qquad T=P(\lambda),\qquad W=P(v).
$$

**Theorem 1.** If $c_0>0$ then for all $n\ge1$,

$$
\left|\frac{B_n}{B_{n-1}}-T\right|
\le \frac{TW}{c_0}
\sqrt{\frac{\log(T^n/B_n)}{2n}}.
$$

In particular $B_n/B_{n-1}\to T$. The bound depends on the unknown $T$ and supplies no effective general convergence rate.

**Proof.** First $B_n=\sum_i [X^i]P(X)^n\,a_i$ by expanding the product. Hence $B_n\le T^n$ and for each $0<t<\lambda$ one has $B_n\ge C_t P(t)^n$, using $a_i\ge C_t t^i$ for all $i$ with $C_t>0$. In particular $B_n^{1/n}\to T$.

Draw independent exponents $J_1,\ldots,J_n$ with common probabilities $p_j=c_j\lambda^j/T$, omitting zero probabilities. Write $\mu$ for this product law and $S=\sum_i J_i$. Give each outcome new probability according to

$$
\nu=\mu\,\frac{a_S}{\lambda^S}\frac{T^n}{B_n}.
$$

The expansion shows this is a probability measure. Its relative entropy from $\mu$ is

$$
D(\nu\Vert\mu)=\sum_\omega\nu(\omega)\log\!\frac{\nu(\omega)}{\mu(\omega)}
\le\log(T^n/B_n)
$$

since $a_S\le\lambda^S$. Under $\nu$ the marginal probability of a zero exponent in any given position is $q=c_0 B_{n-1}/B_n$, by deleting that position in the sum. Under $\mu$ it is $p=c_0/T$.

If $P$ is constant the result is immediate. Otherwise compare $\nu$ to the product law $\mu'$ in which the zero probability is changed to $q$ and the nonzero probabilities rescaled proportionately. From $\log x\le x-1$ one has $D(\nu\Vert\mu')\ge0$. Consequently

$$
D(\nu\Vert\mu)\ge
n\left(q\log(q/p)+(1-q)\log((1-q)/(1-p))\right)
\ge 2n(q-p)^2.
$$

The first inequality follows by subtracting the two entropies. For the second the expression in parentheses as a function of $q$ vanishes with its first derivative at $p$ and has second derivative $1/(q(1-q))\ge4$. Finally, grouping a code by its last letter gives $B_n/B_{n-1}\le W$. Thus

$$
\left|B_n/B_{n-1}-T\right|=(B_n/B_{n-1})\,T\,|q-p|/c_0,
$$

which proves the estimate. $\square$

The same argument covers a polynomial in several graphs whose mixed strong products all have capacity equal to the product of their capacities. The [polynomial evaluation argument](Counting.md) gives $B_n^{1/n}\to T$ in this case. Use exponent vectors and replace $a_S$ by the independence number of the corresponding mixed product. This is at most its capacity, the product of the respective powers. The deletion of the zero vector is unchanged.

## An exact criterion by approximate recurrences

For the rest of this section put $b_n=b_n(1)$ and $x=1+\lambda$. Let $p_0,\ldots,p_k\in\mathbb Q[Y]$ be polynomials, at least one nonzero. Define

$$
d=\max_j\deg p_j,\quad c_j=[Y^d]p_j,\quad
C(X)=\sum_{j=0}^k c_j X^j,\quad C_+(X)=\sum_{j=0}^k |c_j| X^j.
$$

**Theorem 2.** One has the limit

$$
\lim_{n\to\infty}
\frac{\sum_j p_j(n)b_{n+j}}{\sum_j |p_j(n)| b_{n+j}}
=\frac{C(x)}{C_+(x)}.
$$

In particular, the following conditions are equivalent.

1. $\lambda$ is algebraic over $\mathbb Q$.
2. Some nonzero constant-coefficient linear recurrence over $\mathbb Q$ has relative residual tending to zero for the sequence $b_n$.
3. Some nonzero polynomial-coefficient linear recurrence over $\mathbb Q$ has relative residual tending to zero on an unbounded subsequence of indices for $b_n$.

If these hold, the least possible order in either recurrence condition equals the degree of $\lambda$.

**Proof.** For fixed $j$, Theorem 1 gives $b_{n+j}/b_n\to x^j$ by telescoping. Divide both numerator and denominator by $n^d b_n$. Since $x>0$ and $C\ne0$, the limiting denominator is positive. Thus condition 3 forces $C(x)=0$ and the degree of $x$ is at most $k$. Translation by one preserves degree. Conversely the minimal polynomial of $x$ supplies constant coefficients in condition 2. Condition 2 implies condition 3. $\square$

There is a nonlinear version. Let $H(Y,Z_0,\ldots,Z_k)$ be a nonzero rational polynomial. Take its highest total degree $m$ in the $Z$ variables and within that part its highest degree $d$ in $Y$. Write $H_0(Z)$ for the corresponding coefficient of $Y^d$, homogeneous of degree $m$. Then

$$
\lim_{n\to\infty}
\frac{H(n,b_n,\ldots,b_{n+k})}{n^d b_n^m}
=H_0(1,x,\ldots,x^k).
$$

This follows by the same division since $b_n\ge2^n$ by using one letter of $F$ and the isolated vertex. If the polynomial $H_0(1,X,\ldots,X^k)$ is nonzero, a transcendental $\lambda$ precludes vanishing of the normalized residual even on a single unbounded subsequence. The qualification matters. For example $Z_0Z_2-Z_1^2$ vanishes on every geometric progression.

## Many sequences independent at once

**Theorem 3.** Suppose $\lambda$ is transcendental. Let $P_1,\ldots,P_s$ be nonzero polynomials with nonnegative integer coefficients such that different exponent vectors $e\in\mathbb Z_{\ge0}^s$ give distinct polynomials $\prod_i P_i^{e_i}$. This holds in particular for distinct $P_i(X)=X+m_i$ with nonnegative integers $m_i$. Put

$$
B_{i,n}=\alpha\big(P_i(F)^{\boxtimes n}\big).
$$

For every nonzero $R\in\mathbb Q(Y)[Z_1,\ldots,Z_s]$, the values

$$
R(n,B_{1,n},\ldots,B_{s,n})
$$

are eventually nonzero and have constant sign. Thus the sequences are algebraically independent over $\mathbb Q(n)$ even after restriction to any common infinite set of indices, where sequence equality means equality for all sufficiently large retained indices.

**Proof.** Each monomial $\prod_i B_{i,n}^{e_i}$ has $n$th root tending to $\prod_i P_i(\lambda)^{e_i}$. The root limit argument at the start of Theorem 1 did not require a constant term. All these limits are positive and pairwise different by transcendence and the polynomial assumption. Multiplication by a nonzero rational function of $n$ preserves the absolute root limit and has eventually fixed sign. Therefore the term of largest root limit dominates all the others by an exponential factor. $\square$

For example, for every $s\ge1$ the integer determinant

$$
\det\!\left[b_n(i+j+1)\right]_{0\le i,j<s}
$$

has eventually the sign $(-1)^{s(s-1)/2}$ for transcendental $\lambda$. Indeed the reverse permutation gives the unique largest root limit, since the positive factors $\lambda+i+\sigma(i)+1$ have fixed sum and their product is maximal exactly when they are equal. This particular sign conclusion holds for every $\lambda$ by the same reasoning. Theorem 3 gives the more general obstruction, including determinants whose monomial growth order depends on $\lambda$.

Theorem 2 is a two-sided test. Theorem 3 gives a necessary condition for transcendence. Neither asserts that a graph passing the transcendence test exists.
