# Three simultaneous sieves for planar difference sets

**ProofAtlas 487.** Let $F(X)$ count orders $2\le n\le X$ admitting an abelian planar difference set with **noncyclic numerical Sylow 3-subgroup**. I obtain

$$
F(X)\ll X^{1/3}.
$$

This removes the logarithm in the [December 2026 counting argument of OpenAI Codex for Cinna Davis](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/counting/). It counts orders, irrespective of the abelian group. The prime-power conjecture remains open. Even the count here leaves infinitely many possible exceptions. The argument below is a research proof for review.

## Reduction and local test

Put $V(m)=m^2+m+1$. Use the linked counting proof through its iteration step. Orders for which one of the three smaller planes fails cyclicity at three contribute $O(X^{2/7+o(1)})$. In the remaining case we have three planar orders $a,b,c\ge2$ with $c$ smallest,

$$
V(n)=V(a)V(b)V(c)/g^2,\qquad
(a-c)(b-c)=V(c)-g,\qquad g\in\{1,3\}.
$$

In particular $abc\le3(X+1)$, $\max(a,b,c)\le\sqrt X$, and each triple and $g$ determine at most one $n$. Square axes cost $O(X^{1/4+o(1)})$. For fixed $c$ count divisors of $V(c)-g$. For fixed $a$ use $a-c\mid V(a)-g$, and likewise for $b$.

For each remaining order $m=a,b,c$ we have the test

$$
p\mid m,\quad q\mid V(m),\quad q>3
\quad\Longrightarrow\quad (p/q)=1
$$

for primes $p,q$, with the Legendre symbol on the right. Indeed $p$ is a numerical multiplier by [Gordon, Theorem 2](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v1i1r6/pdf/). The numerical group has odd order, since an involution forces a square planar order by the fixed-group argument in the linked counting proof. Thus $p$ has odd order modulo $q$, since the exponent of the abelian point group is divisible by $q$. Necessarily $q\equiv1\bmod3$.

Here is a direct check of the classical multiplier step. Write $D$ for the group-ring sum of the difference set, $J$ for the sum of the whole group and a bar for inversion. Thus $D\bar D=m+J$. Put $B=D^{(p)}\bar D$, where the superscript denotes powering the group elements, an automorphism since $p$ is coprime to $V(m)$. Modulo $p$ we have $B\equiv D^{p-1}J\equiv J$. Hence every coefficient of $B$ is at least one. The nonnegative coefficients of $B-J$ sum to $m$, and their squares sum to $m^2$ since $B\bar B=(m+J)^2$ gives $(B-J)\overline{(B-J)}=m^2$. Thus $B=J+mu$ for one group element $u$. Multiplying by $D$ gives $D^{(p)}=uD$.

## From factorizations to progressions

Write $h=(g-1)/2$. Split $a-c=uv$ with $u\mid c-h$ and $v\mid c+g-h$. This is possible prime by prime even with common divisors. Then for positive integers $r,s$,

$$
c=h+ur,\quad c+g-h=vs,\quad vs-ur=g,\quad
a=c+uv,\quad b=c+rs.
$$

Interchanging $(u,s)$ with $(r,v)$ swaps $a,b$. Take $us\le rv$. On dyadic boxes $c\asymp Y,u\asymp U,s\asymp S$ put $H=Y/(US)$, bounded below by an absolute positive constant. Fix $u,s$. The other column ranges over at most an interval of length $O(H+1)$ with step $(s,u)/\gcd(u,s)$ in $(r,v)$ since $\gcd(u,s)\mid g$. The three orders are affine in that progression parameter. In terms of $T=c$ and $x=u/s$ they are

$$
L_c=T,\qquad L_a=T+x(T+g-h),\qquad L_b=T+(T-h)/x.
$$

We prove the following bound per fixed column for $H$ sufficiently large, with absolute constants:

$$
\#\text{ admissible parameters }\ll B(u,s)H(\log H)^{-1.02},
\qquad B(u,s)=\prod_{p\mid R(u,s)}(1+C/p).
$$

Here $R$ is a fixed nonzero homogeneous integer polynomial nonvanishing for positive coordinates. Remove primes below 17 and primes dividing $R$ from every sieve. Include in $R$ the factors $us(u+s)$ and the homogenized numerators of the pairwise resultants of the six polynomials $L_i,V(L_i)$ except for the pair $L_c,L_b$. These factors are nonzero for positive $x$. The linear roots are $0,-x(g-h)/(1+x),h/(1+x)$, distinct except for the allowed pair. The quadratic roots are nonreal and their imaginary magnitudes equal $\sqrt3/2$ divided by the corresponding slope. Only $L_a,L_b$ can have equal slopes for $x>0$, and then their offsets differ. Thus outside the removed primes all root sets are disjoint apart from the allowed pair, and the change to $T$ is invertible.

## The sieve on a column

Use primes through $z=H^\eta$ for sufficiently small fixed $\eta>0$. For each $i$ consider the retained primes $q\le W_i=\exp((\log H)^{\beta_i})$ dividing $V(L_i)$, where

$$
\beta_a=0.42,\qquad \beta_b=\beta_c=0.31.
$$

If there are at least three, select any three and call the index rich. Otherwise select all of them. Fix these selections and impose the corresponding congruences first. All selected primes are distinct, by disjointness. Their product $Q$ is $H^{o(1)}$ and there are at most $2^9$ residue classes modulo $Q$. Exclude selected primes from further sieving.

* For an index that is not rich, forbid every remaining root of $V(L_i)$ up to $W_i$. There are two at primes congruent to one modulo three and zero elsewhere. By Mertens' theorem for this fixed progression the reciprocal sum of forbidden classes is at least $\beta_i\log\log H-O(1)-O(\sum_{p\mid R}1/p)$.
* For a rich index forbid the root of $L_i$ at each retained prime $p\le z$ where at least one of the three symbols $(p/q)$ is negative. The reciprocal sum is at least
$$
\tfrac78(1-\beta_i)\log\log H-O(1)-O(\sum_{p\mid R}1/p).
$$
Indeed off the selected primes the indicator of three positive symbols is the product of the three factors $(1+(p/q))/2$. Each of the seven nonconstant terms involves a nonprincipal real character modulo $d\le W_i^3$. Uniformly,
$$
\sum_{p\le z}\chi(p)/p\le\log\log(3d)+O(1).
$$
To see this take $\sigma=1+1/\log z$. Replacing the truncated sum by the full sum with weights $p^{-\sigma}$ costs $O(1)$ by the Chebyshev prime bound and partial summation on both sides of $z$. The full sum is $\log L(\sigma,\chi)+O(1)$ by the Euler product. The initial $d$ terms of the Dirichlet series have magnitude $O(\log(3d))$ in total, and the tail is bounded by periodic cancellation and partial summation. This proves the estimate without a uniform prime number theorem in growing moduli.

If both $b,c$ are rich, keep the linear sieve from just one. Otherwise keep both prescriptions. Their combined coefficient is at least $\min(2\cdot0.31,7\cdot0.69/8)=0.60375$. The independent contribution for $a$ is at least $0.42$. The sum exceeds $1.023$. This strict margin pays for the choices of selected primes.

For clarity, the upper sieve used here is the [Selberg upper bound](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/). In an interval of length $N\asymp H/Q$ after imposing one residue class, let $\nu(p)\le6$ count forbidden classes. The bound is
$$
\ll N\exp(-\sum_{p\le z}\nu(p)/p)+N^{1/2}.
$$
Indeed take level $D=N^{1/20}$ for the Selberg weights. In the usual quadratic minimization the denominator is the sum over squarefree $d\le D$ supported on sieve primes of $\prod_{p\mid d}\nu(p)/(p-\nu(p))$. Without the cutoff this is the reciprocal Euler product $\prod(1-\nu(p)/p)^{-1}$. In its normalized distribution the expectation of $\log d$ is $\sum \nu(p)\log p/p\le 6\log z+O(1)$, below $\frac12\log D$ for small enough $\eta$. Thus at least half the mass survives. The minimizing weights are bounded by $\prod_{p\mid d}(1-\nu(p)/p)^{-1}\le d$. Counting residues for a pair of weights costs error at most their least common multiple, so the total error is $O(D^6)$. Shorter intervals may be enlarged.

Summing $1/Q$ over all selections costs $O((1+\log\log H)^9)$ by the prime harmonic sum. The total number of selections is $H^{o(1)}$, so the error is harmless. The lost primes dividing $R$ are covered by $B$ with a sufficiently large constant. This proves the column bound.

## Averaging and summation

The average of $B$ over the box is bounded. Remove pure powers of the variables from $R$ and handle their prime products separately by Hölder's inequality, which only enlarges the constant in each product. For the remaining homogeneous polynomial, let $M=\max(U,S)$ and fix the smaller coordinate. As a polynomial in the larger coordinate its leading coefficient is a nonzero constant. Omit the finitely many primes dividing that coefficient at bounded cost. Primes above $\epsilon\log M$ give a bounded factor since the polynomial value is nonzero of size $M^{O(1)}$ at most. For fixed small $\epsilon$ the product of primes up to $\epsilon\log M$ is at most $M$ by Chebyshev's bound. Average over a full period at bounded cost. The Chinese remainder theorem bounds this mean by $\prod_p(1+O(1/p^2))$ using the degree bound on roots. The same argument in one variable treats the pure coordinate factors. Bounded $M$ is immediate.

Each box therefore contributes $O(Y/(1+\log^+ H)^{1.02})$, using trivial counting for bounded $H$. Since $a\asymp Y(1+U/S)$ and $b\asymp Y(1+S/U)$, there are $O(1+\log^+(X/Y^3))$ possible dyadic ratios and $Y\ll X^{1/3}$. At each fixed ratio the sum over products $US$ converges uniformly because $1.02>1$. Finally summing $Y(1+\log^+(X/Y^3))$ over dyadic $Y$ proves the claim.

## Executable projection

With the arithmetic module on the Python path, call
~~~python
import planes
planes.solve(dict(g=1,u=2,s=3,r=1,v=1,lo=0,hi=70,primes=[3,5,7,13]))
~~~
The integer parameter runs over the closed interval with the step above. Use distinct odd primes. Each cut $[j,p,q,t]$ forbids a residue $t$ modulo $pq$ on axis $j$ in order $c,a,b$ when the axis is nonsquare. The engine certifies whether any parameter avoids every cut before restoring square exceptions. The returned survivor rows include those exceptions and give the parameter and three orders. These are necessary local tests only. The implementation is for small projections, since residue enumeration and integer elimination can be expensive. The tests compare against direct square tables. They do not certify the analytic argument.
