# Collisions of independent factors

A partial matching can leave most points uncovered. Counting deviations from perfect coverage then loses the signal. We measure repeated incidences instead.

## The criterion

In the fan-in-two monotone model of the [partition principle](Principle.md), let variables represent sets of $r$ distinct points among at most $Bn$ points. Different labels may represent the same set. A nonzero homogeneous polynomial $P$ of degree $n$ with nonnegative coefficients defines a distribution on edge multisets by coefficient sampling at one. Write $u_v$ for incidence counts with multiplicity. Assume one of two conditions on all target monomials.

* For partial matchings, $u_v\le1$. Set $b_v=0$.
* For fixed demands, $u_v=b_v$ for prescribed integers in $[0,D]$.

Here $r,B,D$ are constants. For every small constant $\tau>0$ suppose some $0<\beta<1$ and $\lambda>0$ work as follows. For any list of at most $8/\beta$ sets of at most $r\beta n/\tau$ points each, let $W$ contain the edge labels lying wholly inside at least one listed set. Require for large $n$
$$
\Pr_P(\text{at least }n/8\text{ occurrences in }W)\le e^{-\lambda n}. \tag{1}
$$

**Theorem.** For $0<h\le1$, uniform factor $K$ approximation on the log box by a circuit of size $s$ forces
$$
\log K\ge cnh^2 \quad\text{or}\quad \log(s+n)\ge cnh.
$$
With polynomially many variables this gives minimum factor-two size $\exp(\Theta(nh))$ for $A/\sqrt n\le h\le1$ with sufficiently large $A$, by the [sampling upper bound](Dense.md).

## Proof

Otherwise along a sequence tending to infinity both log quantities are little-oh of the corresponding scales. Normalize at one. The circuit distribution $Q$ satisfies $\mathbb E_Q x^a\le K^2\mathbb E_P x^a$ for exponent vectors $a$. The two constant endpoint inputs give
$$
\Pr_Q(|d-n|>\epsilon n)\le 2K^2 e^{-\epsilon nh}=o(1)
$$
for degree $d$ and fixed small $\epsilon>0$, since $nh/\log n\to\infty$.

Fix $\tau$ small and choose $\beta$ from (1). By Section 2 of the [partition principle](Principle.md), the components in degrees $[n/2,2n]$ split into $(s+n)^{O_\beta(1)}$ or fewer products of at most $8/\beta$ independent homogeneous factors of degree at most $\beta n$. Products of mass below $e^{-\eta nh}$ collectively have mass $o(1)$ for any fixed $\eta>0$. Retain the others with $|d-n|\le\epsilon n$.

In a retained product let $\mu_{iv}$ be factor $i$'s mean incidence at $v$. List the sets $S_i=\{v\mid \mu_{iv}>\tau\}$ of size at most $r\beta n/\tau$. Set log weights to $t=h\min(1,\lambda/2)$ on their $W$ and zero elsewhere. By (1) the normalized target is at most $2e^{tn/8}$. Jensen bounds the product's expected number in $W$ by
$$
n/8+(\log 2+2\log K+\eta nh)/t\le n/4
$$
for sufficiently small $\eta$ and large $n$. Each occurrence outside $W$ has a light endpoint for its own factor. Hence
$$
\ell_v=\sum_{i\mid \mu_{iv}\le\tau}\mu_{iv},\qquad \sum_v\ell_v\ge d-n/4\ge n/2.
$$

Use independent fair signs $\sigma_v$ and log weights $z\sum_{v\in e}\sigma_v$ with $z=ah/r$ for a small constant $a>0$. Multiply by $\exp(-z\sum_v b_v\sigma_v)$ and average. With $f(y)=\log\cosh(zy)$, Jensen gives
$$
\mathbb E_Q\sum_v f(u_v-b_v)\le 2\log K+L,
$$
where $L=n f(1)$ for matchings and zero for fixed demands.

At one point in the product round each independent count's mean independently to adjacent integers preserving its expectation. This replacement of the original counts only decreases the expected convex function of their centered sum. Condition on the other counts and use the line through the two adjacent values, which lies below the function at every integer. The rounded sum $Y$ has mean $m_v=\sum_i\mu_{iv}$ and variance at least $(1-\tau)\ell_v$. Also
$$
\mathbb E Y^2\ge m_v+\ell_v^2-\tau\ell_v,
$$
since $Y(Y-1)$ counts ordered pairs and distinct light factors contribute at least $\ell_v^2-\tau\ell_v$.

For fixed small $\xi>0$ choose $a$ sufficiently small and set $H=(1-\xi)z^2/2$. The original product expectations satisfy
$$
\begin{aligned}
\mathbb E f(u_v)&\ge H[m_v+\min(\ell_v^2,\ell_v)-\tau\ell_v] &&\text{(matchings)},\\
\mathbb E f(u_v-b_v)&\ge H(1-\tau)\ell_v &&\text{(fixed demands)}.
\end{aligned}
$$
Indeed for $m_v\le M=4D+10$ (take $D=1$ for matchings), $Y\le M+8/\beta$, so uniform Taylor expansion gives these bounds. For larger means use Jensen and $f(m_v-b_v)\ge 2Hm_v$, true at $M$ by Taylor expansion and thereafter by convexity since $f(y-b_v)/y$ is nondecreasing for $y\ge M$.

By Cauchy–Schwarz,
$$
\sum_v\min(\ell_v^2,\ell_v)\ge\sum_v\frac{\ell_v^2}{1+\ell_v}\ge n/[4(B+2r)].
$$
Since $\sum_v m_v=rd$, the matching lower bound summed over points is at least
$$
Hn[r(1-\epsilon)+1/(4(B+2r))-2r\tau].
$$
Choose $\epsilon,\tau,\xi$ sufficiently small in terms of $B,r$. This exceeds $L\le nz^2/2$ by $\Omega(nz^2)$. For fixed demands the light incidence bound gives that surplus directly. Retained mass is $1-o(1)$ and all other contributions are nonnegative. Since $L=O(nz^2)$ this contradicts $\log K=o(nh^2)$ even when $nh^2$ tends to zero. $\square$
