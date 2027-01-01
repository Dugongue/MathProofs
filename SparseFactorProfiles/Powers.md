# Which products stay polynomially sparse?

Let $\tau(P)$ count the nonzero monomials of $P$. Fix a field $K$ and $k\ge1$. Consider a sequence of squarefree inputs

$$
 F_t=\prod_{j=1}^k G_{jt},\qquad s_t=\tau(F_t)\longrightarrow\infty,
$$

where the displayed factors are pairwise nonassociate and absolutely irreducible. For $a\in\mathbb N^k$ (including zero) write $G_t^a=\prod_j G_{jt}^{a_j}$. Define

$$
 M=\{a: \tau(G_t^a)\le s_t^{O_a(1)}\},\qquad
 M^{\rm sat}=\{a:qa\in M\text{ for some integer }q\ge1\}.
$$

All powers and polynomial exponents in these tests are fixed independently of $t$.

**Classification.** The possible $M^{\rm sat}$ are exactly the additive submonoids $C\subseteq\mathbb N^k$ containing the all-ones vector and saturated in the ambient orthant, meaning $qa\in C$ implies $a\in C$. Every such $C$ occurs with $M=C$, even for homogeneous inputs over any prescribed field. One can ensure that for every $a\notin C$,

$$
 \limsup_t\frac{\log\tau(G_t^a)}{n_t\log(d_t+1)}>0,\qquad
 \log s_t=o(n_t\log(d_t+1)),
$$

where $n_t,d_t$ count variables and maximum individual degree of the input. In fact, the ratio $\log\tau(G_t^a)/\log s_t$ can be made to **tend to infinity** for every excluded $a$.

Thus the classification also holds with input table length in place of $s_t$ for rationals and fixed finite fields in the usual binary encoding. We prove the length assertion below. No effectiveness assumption on an arbitrary $C$ is needed.

## Why saturation appears

The inequality $\tau(PQ)\le\tau(P)\tau(Q)$ gives additivity of membership in $M$. Clearing denominators gives $M^{\rm sat}=\operatorname{cone}_{\mathbb Q_{\ge0}}(M)\cap\mathbb N^k$. The product itself supplies the ones vector. We do not assert that every $M$ is saturated.

## A finite list of tests

Fix integer rows $w_i$ for $1\le i\le l$ satisfying $w_i\cdot\mathbf1\le0$. Use disjoint blocks of $m_i$ variables. In block $i$ put

$$
 H_i=\prod_x (1+x+\cdots+x^{D-1}),\qquad B_i=\prod_x(1-x).
$$

Here $D\ge2$ is common to the blocks. For each $j$ put

$$
 P_j=\prod_i H_i^{(w_{ij})_+},\qquad
 Q_j=\prod_i B_i^{(-w_{ij})_+}.
$$

For every variable $x$ whose linear factor occurs in $Q_j$, let $Q_{jx}$ omit its **entire** power. Use distinct new variables for all labels and form

$$
 G_j=Y_jP_jQ_j+T_j Q_j+\sum_x U_{jx} Q_{jx}.
$$

We shall multiply the coefficient of $T_1$ by $R=\prod_{b=1}^m(1+z_b+\cdots+z_b^{L-1})$ in fresh variables, with $m=\sum_i m_i$. Here $L\ge2$ is independent of $D$ for fixed rows. Each linear form is primitive over the algebraic closure. Indeed the full coefficient and the $T_j$ coefficient have gcd $Q_j$, and every prime in that gcd is omitted somewhere. Gauss's lemma and the private labels give the required irreducibles. Homogenize each polynomial to its own total degree using one common new variable. No homogenized form is divisible by that variable, so irreducibility and nonassociation persist by dehomogenization. Homogenization commutes with products and preserves all term counts.

The coefficient obtained by choosing only $T_j$ in $F$ has at least $L^m$ terms. For any fixed $a$ the coefficient of the pure $Y$ choice in $G^a$ is exactly $\prod_j(P_j Q_j)^{a_j}$. It occurs with coefficient multiplier one, even in positive characteristic.

On a single variable of block $i$ this choice gives $H(x)^A(1-x)^B$, with $H(x)=1+\cdots+x^{D-1}$ and $A-B=w_i\cdot a$. When $A>B$ this is

$$
 (1-x^D)^A(1-x)^{-(A-B)}.
$$

Below degree $D$ every coefficient is nonzero in characteristic zero. In characteristic $p$, take the least power $q$ of $p$ with $q\ge A-B$. Write $(1-x)^{-(A-B)}=(1-x)^{q-(A-B)}/(1-x^q)$. Every multiple of $q$ below $D$ has coefficient one. Consequently a violated row gives at least $(D/q)^{m_i}$ terms, with $q=1$ allowed in characteristic zero.

Conversely let $w_i\cdot a\le0$ for every row. Put $b=\sum_j a_j$ and $W=\max(1,\max |w_{ij}|)$. In any label choice the positive exponents can only decrease. Negative exponents are fully present except at at most $b$ variables. At an intact variable the expression is

$$
 (1-x^D)^{A'}(1-x)^{B-A'},\qquad 0\le A'\le B\le bW.
$$

It has at most $(1+bW)^2$ terms. The exceptional variables have at most $1+2bWD$ terms apiece by degree. The padding has at most $(1+bL)^m$ terms. Thus

$$
 \tau(G^a)\le (m+2)^b (1+bW)^{2m}(1+2bWD)^b(1+bL)^m. \tag{1}
$$

This estimate ignores cancellation, so it also applies to repeated factors in small characteristic.

## Arbitrary monoids, including nonclosed cones

For each stage $t$ take the members of $C$ in $[0,t]^k$, including $\mathbf1$. For each excluded point of the box separate it strictly from the rational polyhedral cone of those members by an integral row, nonpositive on the members. Separation is possible by saturation and denominator clearing. Index the excluded points once in order of increasing box size, keeping each index $i$ fixed even though its row may change. Include a dummy zero row. Choose block lengths with $m_i/m\ge 2^{-i-1}$ for every real row, assigning the leftover variables to the dummy. This is possible for arbitrarily large $m$ by rounding up. Take $L=2+W$.

Choose $D$ so large that $\log D\ge t^2(1+\log L+\log(t+1))$ and that all the finitely many positive-characteristic $q$ needed in the box are at most $\sqrt D$. Take $m$ of order $(t+1)^2(1+\log D)^2$ or larger, increasing $D$ first if required for rounding the block lengths. We may and do take $\log m=o(\log D)$, since the row count is at most $(t+1)^k+1$. The constants here may depend on fixed $k$.

For each fixed member, (1) is at most $L^{O_a(m)}$, hence polynomial in $s_t$. In particular $\log s_t=\Theta_k(m\log L)$. Each excluded point eventually has its own block at every stage and contributes at least $2^{-i-2}m\log D$ to the logarithm of support. The gap therefore holds even with a positive liminf in the first display of normalized bounds. The number of variables is $O_k(m)$ and $d_t\le O_k(m(WD+L+1))$ by total degree. These are the claimed normalizations. For the binary length assertion, the integral coefficient norm of each product is bounded using the product of the sums of absolute coefficients of its factors. This gives coefficient bit length $O_k(m(W+1)\log(2DL)+\log(m+2))$ before any reduction. The logarithm of the entire input bit length is $O_k(m\log L)$, as required.

## Exact consequence for divisors

Identify a subset $S$ with its incidence vector. A family $\mathcal Z$ of subsets occurs as the divisors for which **some fixed positive power** has polynomially many terms exactly when it contains the empty and full sets and is closed under the following operation. If a nonnegative rational combination of its incidence vectors is another incidence vector, include that set too. Necessity follows from saturation. For sufficiency take the integer points of the rational cone generated by the family. In these examples the first power alone already gives the prescribed answer. With finitely many tests the rows can be kept fixed.

For example, impose $a_i\le a_j$ for each implication $i\to j$ to obtain precisely the forward-closed sets of any directed graph. The inequality $a_1+a_2\le a_3+a_4$ allows both $\{1,3\}$ and $\{2,3\}$ but excludes their union. These examples illustrate why reachability alone would miss some profiles.

The construction starts from the geometric-series cancellation used in the sparse factor examples of von zur Gathen and Kaltofen and [Ye, §5](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper). The weights, the primitive linear forms and the simultaneous separation argument allow arbitrary saturated profiles.
