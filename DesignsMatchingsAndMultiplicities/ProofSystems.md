# Saturation of projection degrees in polynomial ideals and their cosets

This answers the saturation questions in [Grochow and Pitassi, General Question 7.4](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=41) for polynomial ideals over every field and for arbitrary cosets over infinite fields. A finite-field extension covers IPS certificates and, over fields with more than two elements, all multiplicatively closed cosets as in their Question 7.5.

Use [their p-projection convention](https://arxiv.org/pdf/1404.3820#page=39). A projection assigns each variable a variable or a field constant, allowing identifications. We have $f\le_p g$ if $f_n$ is a projection of $g_{t(n)}$ eventually, with $n^{1/a}\le t(n)\le n^a$ for some fixed positive integer $a$. We compare p-families, with polynomially bounded arities and degrees and no circuit size bound. Degrees in the order are equivalence classes for mutual reducibility. A degree is represented if some family in it belongs to the prescribed sets at every index. A represented degree is saturated if every degree above it is represented.

## Criterion

Let $K$ be a field, $R_m=K[x_1,\ldots,x_{v_m}]$ with polynomially bounded $v_m$, and
$$
\mathcal A_m=b_m+I_m,\qquad I_m\triangleleft R_m.
$$
Assume some degree is represented. When $K$ is finite impose the following hypothesis. There is a fixed finite set $E\subset\overline K$ missing at least one element of $K$, such that whenever $I_m$ is proper there is a point $\xi_m$ over $\overline K$ annihilating $I_m$ with $b_m(\xi_m)\in E$.

**Theorem.** The following are equivalent.

1. Some represented degree is saturated.
2. Every represented degree is saturated.
3. There is an injection $n\mapsto m(n)$ on all sufficiently large integers and a fixed integer $a\ge1$ with
$$
n^{1/a}\le m(n)\le n^a,\qquad
v_{m(n)}\ge n,\qquad I_{m(n)}=R_{m(n)}.
\tag{1}
$$

If (1) fails then above **each** represented degree there is a copy of the order of subsets of the positive integers modulo finite differences, all of whose degrees are missing. The order on these subsets is $A\subseteq^* B$ if $A\setminus B$ is finite.

Every family of ideals satisfies the hypotheses by taking $b_m=0$ and $E=\{0\}$, using the weak Nullstellensatz. For multiplicatively closed cosets we have $b_m^2-b_m\in I_m$. Thus $E=\{0,1\}$ works over finite fields of size greater than two. In an IPS certificate coset every member vanishes at the origin, since setting all placeholders to zero gives zero. The coset is proper and we can use $\xi_m=0$, $E=\{0\}$ over any finite field. Consequently **no represented IPS p-degree is saturated**, with no bound required on the degrees of the equations. The same conclusion applies to any subclass admitting a representative, including Hilbert-like certificates, since missing degrees for the full class are still missing.

For sufficiency let $f$ represent a degree and $f\le_p g$. If $g_n$ has at most $n^b$ variables eventually, put a renamed copy of $g_n$ at index $m(n^b)$ and use $f$ everywhere else. This family belongs to the cosets and projects to $g$. It is itself a p-projection of $g$ by reading the corresponding index on inserted copies and using the reduction of $f$ elsewhere. All index bounds remain polynomial in both directions. Thus 3 implies 2, and 2 implies 1 by the existence assumption.

## Two auxiliary families

Fix any representative $f$. We construct polynomials $P_{n,0},P_{n,1}$ of polynomially bounded degree in $n$ variables. Write $T_n=\lfloor 2^{\sqrt n}\rfloor$. For all sufficiently large $n$ require the following for each $P_{n,i}$.

* All $n$ variables occur.
* It is not a projection of any $f_t$ with $t\le T_n$, nor of any $P_{t,j}$ with $t\le T_n$ and $(t,j)\ne(n,i)$.
* For each $m\le T_n$ with $I_m$ proper, no injective renaming of its variables into the variables of $R_m$ gives a member of $\mathcal A_m$.

We include the existence proof, since it matters here that a reduction can choose any polynomially related source index.

### Infinite fields

Use arbitrary multilinear polynomials with $L_n=2^n$ coefficients. For the last requirement fix a common zero $\xi_m$ of each proper $I_m$ over the algebraic closure. Each prohibited renaming would force equality to $b_m(\xi_m)$ there, a proper affine equation on the coefficients, as the constant term is free. Missing a variable is also a proper closed condition.

For a proposed projection from another polynomial, fix the pattern of target variables and constant slots. Regard all constants in the slots as parameters. There are at most $2^{O(\sqrt n)}<L_n$ such parameters for large $n$ by the arity bounds. The squarefree target coefficients are polynomial functions of those parameters. Even allowing the source coefficient list of length $L_t$ to vary for a source $P_{t,j}$, the combined list of source and target coefficients is algebraically dependent, since it is polynomial in fewer than $L_t+L_n$ parameters. For a fixed source $f_t$ just use the target list. Thus each forbidden relation is contained in the zero set of a nonzero polynomial in the relevant lists.

Impose the requirements from a sufficiently large initial index. Relations with $t<n$ for sources $P_{t,j}$ can be omitted because such sources have too few variables once the first requirement holds. Every coefficient list now occurs in only finitely many constraints, since as a source it need only be considered for $n\le t$, and at each target index there are finitely many sources and patterns. Choose the lists successively over $K$, preserving nonvanishing of each constraint polynomial as a polynomial in the lists still unchosen. At a step it suffices to keep one currently nonzero coefficient of each affected polynomial nonzero. This is possible by infinitude of $K$, even for polynomials with coefficients in its algebraic closure. Every constraint is eventually settled.

### A finite-field avoidance lemma

Suppose $K$ has $q$ elements and $E$ satisfies the hypothesis. For all large $n$ there is a nonconstant $D_n\in K[u]$ of degree at most $n^4$ such that
$$
D_n(\alpha)\notin E\quad\text{if}\quad [K(\alpha):K]<n^2.
\tag{2}
$$

To see this, take a uniform polynomial of degree at most $n^4$, allowing leading zero coefficients. For each monic irreducible of degree $d<n^2$ let the bad event be that the value at some root belongs to $E$. Enlarge $E$ first by its finitely many Frobenius conjugates. This preserves the missing ground-field element, and now one root suffices to test the event. The probability $p$ is at most $|E|q^{-d}$ and is strictly below one by the missing element. The Chinese remainder theorem gives joint independence on any collection of at most $n$ distinct irreducibles, since their degrees sum to less than $n^4$. Indeed reduction to the product of their residue fields is a surjective linear map on the coefficient space.

There are at most $q^d/d$ irreducibles of degree $d$, by counting their distinct roots in the field of $q^d$ elements. Thus $\mu=\sum p=O_E(\log n)$ and $\prod(1-p)\ge n^{-O_{K,E}(1)}$, using $\log(1-p)\ge-2p$ for $p\le 1/2$ and treating the finitely many smaller degrees separately. By the odd Bonferroni lower bound through the largest odd $k\le n$, the probability of avoiding all events is at least
$$
\prod(1-p)-\sum_{j>k}\frac{\mu^j}{j!}.
$$
Indeed the terms through $k$ agree with the independent expansion, and its degree-$j$ elementary symmetric sum is at most $\mu^j/j!$. The tail is smaller than every inverse polynomial by the factorial bound $j!\ge(j/e)^j$. The probability of a constant polynomial is $q^{-n^4}$. This proves (2).

### Finite fields

Take $P_{n,i}=D_n(H_{n,i})$ with the $H_{n,i}$ independent uniform polynomials of total degree at most $n^2$ in $n$ variables. Use arbitrary polynomials at finitely many initial indices where needed. The dimension $L$ of the coefficient space of $H_{n,i}$ is at least $2^n$, by the squarefree monomials.

The chance that a prescribed variable is absent from $H_{n,i}$ is at most $q^{-2^{n-1}}$. A variable occurring there persists under the nonconstant univariate composition by taking its leading power. For any fixed proposed output, at most $\deg D_n$ values of the whole polynomial $H_{n,i}$ can give it, by the univariate root bound in the rational function field. Condition on a distinct source when testing one projection. Thus the probability of equality is at most $n^4 q^{-L}$. There are at most
$$
3T_n(n+q)^{2^{O(\sqrt n)}}
$$
source and projection choices, since the arities are polynomially bounded in the index. The total failure probability from these tests is summable in $n$.

Finally fix a renaming at $m$ in the last requirement and let $\eta$ be the tuple of the corresponding coordinates of $\xi_m$. If $[K(\eta):K]<n^2$, (2) prevents membership. Otherwise the image of evaluation $H\mapsto H(\eta)$ has dimension at least $n^2$ over $K$. Indeed the spans of the monomials of degrees at most $0,1,2,\ldots$ start in dimension one and grow strictly until they fill $K(\eta)$. Equality at two consecutive stages makes the span stable under each coordinate, hence equal to $K[\eta]=K(\eta)$. The value is uniform on the image, and at most $n^4$ values can give $D_n(H(\eta))=b_m(\xi_m)$. The probability is at most $n^4 q^{-n^2}$. There are at most
$$
T_n\max_{m\le T_n}(1+v_m)^n=2^{O(n^{3/2})}
$$
choices of index and renaming, so this error too is summable. The probability of any failure beyond index $N$ tends to zero by summing the tails. This proves the simultaneous requirements.

## Forcing the indices

For a subset $A$ of the positive integers define a family $G^A$ on triples of consecutive indices. At indices $3n,3n+1,3n+2$ use respectively
$$
f_n,\quad P_{n,0},\quad
\begin{cases}
P_{n,1}&n\in A,\\
f_n&n\notin A .
\end{cases}
$$
Ignore the finite initial gap. Then $f\le_p G^A$ and
$$
G^A\le_p G^B\quad\Longleftrightarrow\quad A\subseteq^* B.
$$
Inclusion modulo finitely many indices gives the obvious projections. In the reverse direction each $P_{n,1}$ at a sufficiently large $n\in A$ must come from the very same polynomial, since all polynomial index bounds eventually lie below $T_n$. Thus $n\in B$.

Suppose a representative $h$ in the cosets is equivalent to $G^A$. For every sufficiently large $n$ the two reductions give projections
$$
G^A_{t(m)}\ \longrightarrow\ h_m\ \longrightarrow\ P_{n,0}
$$
for $m=m(n)$ polynomially related to $n$. The composed projection forces the first polynomial to be $P_{n,0}$ at index $3n+1$. In particular $m(n)$ is injective, since $t$ is a fixed function. As every variable of $P_{n,0}$ occurs, no variable can be identified or specialized at the first arrow. Thus $h_m$ is an injective renaming of $P_{n,0}$, and $v_m\ge n$. The final requirement on the auxiliary polynomials forces $I_m=R_m$. This is precisely (1).

If (1) fails, none of the degrees of $G^A$ is represented, so each is strictly above the degree of $f$. This proves both the necessity and the order assertion.

## Why the finite-field qualification matters

Over a finite field every ideal in the sequence can be proper while every represented degree is saturated. Write $K=\{a_1,\ldots,a_q\}$ and at index $m=q(n-1)+i$ use $n$ variables and the coset of polynomials with constant term $a_i$. The periodic family $f_m=a_i$ is a least representative, by setting all variables to zero.

In fact the represented degrees are exactly the degrees above this one. For any $f\le_p g$, choose a positive integer $b$ with $g_j$ having at most $j^b$ variables eventually. Insert $g_j$ at the index with $n=j^b$ and $a_i=g_j(0)$ for every sufficiently large $j$, retaining $f$ elsewhere. This realizes the degree of $g$ by the same two projections as in the sufficiency argument. A family constantly equal to just one value cannot project to $f$, so the represented degrees form a proper upper set. Over the two-element field these cosets are even multiplicatively closed.
