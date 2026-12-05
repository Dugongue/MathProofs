# Restricted multisets and necklaces by weight and residue

Let $n\ge1$ and $q\ge2$. Write $S(n,q;k,r)$ for the number of words
$(w_0,\ldots,w_{n-1})$ with $0\le w_i<q$, weight $\sum_i w_i=k$, and
$\sum_i i w_i\equiv r\pmod n$. Write $N(n,q;k,r)$ for the number of rotation
orbits of words of weight $k$ whose co-period divides $r$. The co-period is
the number of rotations fixing the word, and every positive integer divides
zero. Both counts are zero outside $0\le k\le n(q-1)$.

Dougherty-Bliss and Elizalde ask for the $q$-ary comparison in Problem 5.6 of
[Necklaces, subset sums, and cyclic permutations](https://arxiv.org/abs/2603.15830).
The following formula gives an exact arithmetic test for equality at every
parameter tuple. It yields a closed classification for prime lengths and
further equality regimes at composite lengths.

For a positive divisor $d$ of $n$, let $m_d=n/d$, $g_d=\gcd(d,q)$, and put
$$
c_d(r)=\sum_{e\mid\gcd(d,r)} e\mu(d/e).
$$
For positive $m,a,b$ and a nonnegative integer $j$, define
$$
 B(m,a,b;j)=\sum_{0\le i\le\min(b,\lfloor j/a\rfloor)}
    (-1)^i\binom bi\binom{m+j-ai-1}{m-1}.
$$
Then
$$
 n(S-N)=
 \sum_{d\mid\gcd(n,k)} c_d(r)
 \left(B(m_d,q/g_d,g_dm_d;k/d)-B(m_d,q,m_d;k/d)\right).     \tag{1}
$$

In particular, the two counts agree for every residue $r$ if
$\gcd(q,\gcd(n,k))=1$ or $k<q$. At weight $k=q$ the difference is
$$
 S-N=1-\gcd(n,q)\,\mathbf{1}_{\gcd(n,q)\mid r}.                 \tag{2}
$$
Consequently, for a fixed pair $(n,q)$, the counts agree for all weights
and residues if and only if $\gcd(n,q)=1$. If the pair is not coprime,
the first failing weight is $q$, and equality fails there at every
residue. The weight $q$ lies within the allowed range in this case.

If $n=p$ is prime and $0\le k\le p(q-1)$, the two counts agree
precisely when at least one of the following holds, independently of $r$.

- $p\nmid q$ or $p\nmid k$.
- $k<q$.
- $p$ is odd and $k\ge(p-1)q$.

## Proof of the counting formula

Fix $d\mid n$. The words fixed by rotation through $n/d$ positions
consist of $d$ copies of a block of length $m_d$. Their weight
generating polynomial is
$$
 F_d(X)=\left(1+X^d+\cdots+X^{(q-1)d}\right)^{m_d}.
$$
A word with co-period $s$ is included in this polynomial exactly for
the divisors $d$ of $s$. The factor by which it is weighted in
$\sum_{d\mid n}c_d(r)F_d(X)$ is therefore
$$
 \sum_{d\mid s}c_d(r)
 =\sum_{e\mid\gcd(s,r)} e\sum_{f\mid s/e}\mu(f)
 = s\,\mathbf{1}_{s\mid r}.
$$
The word belongs to an orbit of size $n/s$. Dividing by $n$ gives each
eligible orbit weight one. This proves
$nN=[X^k]\sum_{d\mid n}c_d(r)F_d(X)$.

For the multiset count, let $\zeta$ be a primitive $n$-th root of
unity. Orthogonality of its powers gives
$$
 nS=[X^k]\sum_{t=0}^{n-1}\zeta^{-tr}
       \prod_{i=0}^{n-1}\left(\sum_{h=0}^{q-1}(X\zeta^{ti})^h\right).
$$
If $\zeta^t$ has order $d$, the factors use each $d$-th root $m_d$
times. Raising the $d$-th roots to the $q$-th power gives each
$(d/g_d)$-th root $g_d$ times. The product is thus
$$
 G_d(X)=\frac{(1-X^{qd/g_d})^{g_dm_d}}{(1-X^d)^{m_d}}.
$$
The sum of $\zeta^{-tr}$ over the $t$ of order $d$ equals $c_d(r)$.
Indeed, the indicator that a $d$-th root is primitive is the sum of
$\mu(d/e)$ over the divisors $e$ of $d$ for which the root is an $e$-th
root. The sum of the $(-r)$-th powers of all $e$-th roots is $e$ when
$e\mid r$ and zero otherwise. Consequently
$nS=[X^k]\sum_{d\mid n}c_d(r)G_d(X)$. The binomial expansion of the
numerators and the negative binomial expansion of the denominators
give (1). This proof uses the same cyclic character filter as Chan's
[unrefined comparison](https://arxiv.org/abs/1802.03507).

## Equality and the first failing weight

Only divisors of $k$ contribute. If $\gcd(q,\gcd(n,k))=1$, every
contributing divisor has $g_d=1$ and gives $G_d=F_d$. When $k<q$,
both numerators start with $1$ and have no other term of degree at
most $k$, since $qd/g_d\ge q$ and $qd\ge q$. Thus the coefficients
agree in this range for all $q,n,r$.

At $k=q$ every contributing divisor divides $q$, so $g_d=d$. The
$d=1$ term cancels. For every $d>1$ that contributes, the numerator of
$F_d$ has no term of degree $q$, while that of $G_d$ has coefficient
$-g_dm_d=-n$ at degree $q$. The constant term of the common
denominator inverse is one. Dividing by $n$ and using the divisor-sum
identity for $c_d(r)$ gives (2). If $g=\gcd(n,q)>1$ then $g$ divides
both integers, so $n(q-1)\ge q$.

## Prime lengths

For $n=p$ prime, only $d=p$ can contribute a difference. If $p\nmid q$
or $p\nmid k$, it contributes zero. Otherwise write $q=pa$, $k=pj$,
where $0\le j<q$. The coefficient in $F_p$ is one. The coefficient in
$G_p$ is the coefficient of $Y^j$ in $(1-Y^a)^p/(1-Y)$, namely
$$
 \sum_{i=0}^{\lfloor j/a\rfloor}(-1)^i\binom pi
 =(-1)^t\binom{p-1}{t},\qquad t=\lfloor j/a\rfloor.
$$
The last equality follows by telescoping Pascal's identity. Here
$0\le t\le p-1$, so this coefficient equals one exactly when $t=0$ or
$t=p-1$ with $p$ odd. The factor $c_p(r)$ is $p-1$ if $p\mid r$
and $-1$ otherwise, and in particular it is nonzero. The two values
of $t$ corresponding to equality give the stated cutoffs.

## An odd prime alphabet at composite lengths

Let $q=p$ be an odd prime, $D=\gcd(n,k)$ be odd, and
$0<k<n(p-1)$. Then for every residue $r$,
$$
 S(n,p;k,r)=N(n,p;k,r)\quad\Longleftrightarrow\quad p\nmid D.     \tag{3}
$$

Only the case $p\mid D$ needs proof. Set $n'=n/p$ and $k'=k/p$.
Every contributing divisor $d$ is odd. For those divisible by $p$,
write $d=pe$, $m=n'/e$ and $j=k'/e$. The coefficients of $G_d$ and
$F_d$ at weight $k$ are $(-1)^j\binom{(p-1)m}{j}$ and the number of
length-$m$ words of weight $j$ over $\{0,\ldots,p-1\}$. Replace each
digit $b$ by the first $b$ elements of $\{1,\ldots,p-1\}$. These
prefix subsets are a weight-preserving copy of the digits inside
the alphabet of all subsets, whose weight is subset size. For even
$k$, the coefficient difference counts words over all subsets with
at least one nonprefix letter. For odd $k$, the difference is minus
the sum of the counts over the full and prefix alphabets. The sign is
consistent because $j$ has the parity of $k$.

Regard these counts, after removing the common sign, as fixed-word
counts on words of length $n'$ and weight $k'$ under rotation through
$n'/e$ positions. For odd $k$, take the disjoint union of the full and
prefix word spaces. For even $k$, take the rotation-invariant space
of words with a nonprefix letter. In both cases there is a primitive
word in this space. Choose one nonprefix letter of weight
$b\in[1,p-2]$ and use prefix letters at all other positions. Such a
choice is possible because $1\le k'\le n'(p-1)-1$, so the intersection
of $[1,p-2]$ with $[k'-(n'-1)(p-1),k']$ is nonempty. The unique
nonprefix position rules out a nontrivial rotation fixing the word.

For an orbit in this space with co-period $s$, let $s_0$ be the
largest divisor of $s$ coprime to $p$. The sum per word after removing
the common sign is
$$
 \sum_{e\mid s}c_{pe}(r)
 =\sum_{d\mid ps}c_d(r)-\sum_{d\mid s_0}c_d(r)
 =ps\,\mathbf{1}_{ps\mid r}-s_0\,\mathbf{1}_{s_0\mid r}.
$$
There are $n'/s$ words in the orbit and (1) divides their aggregate
by $n=pn'$. Thus the signed contribution of the orbit is
$$
 \mathbf{1}_{ps\mid r}
 -p^{-1-\nu_p(s)}\mathbf{1}_{s_0\mid r}.
$$
If $p\nmid r$ all contributions are nonpositive and the primitive
orbit contributes $-1/p$.

Suppose $p\mid r$. Each negative orbit must have $p\mid s$ and
$s_0\mid r$ and has absolute contribution at most $1/p^2$. We map
these negative orbits to positive orbits with at most two preimages
per positive orbit, as follows.

Take one representative $w$ of a negative orbit. The translation
of indices by $n'/p$ has fibers of size $p$ and $w$ is constant on
each of them. If some letter has size strictly between $0$ and
$p-1$, change one occurrence to a different subset of the same
size. If every letter has size $0$ or $p-1$, both sizes occur
because the weight is interior. Change one empty letter and one
full letter to letters of sizes $1$ and $p-2$, respectively. In
this second case the two changes lie in distinct fibers. The
new word $w'$ has the same weight and is a word over the full
subset alphabet. For even $k$, if a nonprefix letter was changed,
its other copies in its fiber remain nonprefix, so $w'$ belongs
to the required space. For odd $k$ take $w'$ in the full-alphabet
component.

The original word is recovered by taking the strict majority
letter in each fiber of translation by $n'/p$, since each fiber
has at most one change and $p\ge3$. This recovery commutes with
rotation, hence the co-period $s'$ of $w'$ divides $s$. The changed
fiber is no longer constant, so $p\nmid s'$ and $s'\mid s_0$.
Because $p\mid r$ and $s_0\mid r$, the contribution of this new
orbit is $1-1/p$. Majority recovery recovers the original orbit
uniquely for even $k$. For odd $k$, it recovers the underlying
orbit and leaves at most the two choices of alphabet component.

Since $1-1/p>2/p^2$ for $p\ge3$, assigning each negative orbit to
its image gives a strictly positive total whenever there is a
negative orbit. If there is no negative orbit, the primitive one
still contributes $1-1/p$. This proves (3). At the endpoint weights
$0$ and $n(p-1)$ both counts are one if $n\mid r$ and zero
otherwise. The upper endpoint uses the fact that $p-1$ is even.
