# Exact sets of indices for nonlinear questions

The most useful part of a zero test for an observation game is the **whole set of indices**. A single witness does not tell us which other replies can occur at the same input. We describe two ways of computing complete sets, including a finite certificate for recurrences whose roots need not be real.

## What the released Skolem proof contributes

The [original archives](https://math.mit.edu/~drew/alpoge-anon-claude/source/index.html) contain project 03 in parts 4 and 5. In its `src/Statements/SkolemProblemProved.lean` the definitional equalities identify the public objects with their internal names. The following references are to `src/P` in that project.

1. `M43828.lean` proves uniqueness of an exponential polynomial from sufficiently many initial zeros. Its induction uses a shift minus a selected base to lower the sum of polynomial degrees plus the number of terms. See `w634522` and the argument preceding it. The interface is `M75280.lean`, lines 28–32.
2. In `M75280.lean`, lines 81–121, restricting the index to $Lm+r$ kills torsion in ratios of bases. Equal resulting bases coalesce. The condition in `M44426.lean`, lines 88–99, bounds a zero of a nondegenerate sum at which a coefficient polynomial is nonzero. When all coefficients vanish, ordinary root bounds apply to any surviving polynomial. Thus a sufficiently late zero forces the entire residual sum on the class to vanish. A zero trailing recurrence coefficient is handled by dropping one order and shifting once. `M37253.lean` combines the implications and `M85133.lean` supplies the lemmas.
3. `M44661.lean`, theorem `w695144`, promotes the bound to the advertised explicit cutoff. The periodicity hypothesis uses **strictly greater** indices. Separately `M96593.lean`, starting at line 52, constructs the zero list through the cutoff and the rays starting in the next full period. `M59839.lean` uses a computable bound in this route. A finite existence bound alone would not justify the rays.

These are source references to the work of Levent Alpöge, an anonymous collaborator and Claude. [Andrew Sutherland reports the upstream verification](https://math.mit.edu/~drew/alpoge-anon-claude/). The algorithms below have independent written proofs. None evaluates the release's general tower bound.

## Theorem 1. Sign intervals by descending differences

Let $F(n)=\sum_b P_b(n)b^n$, with arbitrary integer bases and integer polynomials. There is an exact algorithm for every sign set, returning truncated arithmetic progressions of step at most two, including infinite rays. It can skip arbitrarily long intervals.

**Proof.** Evaluate index zero separately with $0^0=1$. On $n=2k+r$, $r=1,2$, discard zero bases and collect coefficients $b^rP_b(2k+r)$ at the common positive base $b^2$. Remove zero polynomials. For the resulting sequence $f$ choose its smallest base $c$ and form
$$
 g(k)=f(k+1)-cf(k).
$$
At base $b$ the new polynomial is $bP_b(k+1)-cP_b(k)$. At $b=c$ the degree drops by one or the term disappears. The other degrees cannot increase. Hence the integer weight $\sum_b(1+\deg P_b)$ over surviving terms strictly decreases. An empty sum is identically zero.

Inductively partition $k\ge0$ into constant-sign runs of $g$. On a half-open run $[l,u)$, the normalized values $f(k)/c^k$ have successive differences $g(k)/c^{k+1}$. They are constant or strictly monotone there. For a constant run, one evaluation suffices. For a decreasing run negate $f$ temporarily. On an increasing run the signs are negative until the first nonnegative value, possibly zero once, then positive. On a finite run inspect the last point. On an infinite run the eventual sign of $f$ is that of the leading coefficient at the largest surviving base, since any polynomial times a strictly smaller exponential ratio tends to zero. This decides whether a nonnegative point exists. If needed, double the search distance until one is reached and bisect using integer signs. Merge adjacent equal runs. Every point is assigned once, including the left endpoint of a new run.

**Size bound.** There are at most $2w-1$ runs for a nonempty sum of weight $w$ on a positive-base branch. Extend it to real arguments by $b^x=\exp(x\log b)$. It has at most $w-1$ distinct real zeros. Indeed divide by $c^x$ and differentiate. At $c$ the polynomial becomes its derivative. At $b\ne c$ the polynomial becomes $P'_b+\log(b/c)P_b$, preserving degree, with new base $b/c$. For $w>1$ this is a nonempty sum of weight $w-1$, nonzero by dominance at infinity. Rolle's theorem gives the inductive bound, starting from a single nonzero constant times an exponential. Each transition between nonzero opposite signs uses a distinct root inside an open unit interval. Each sampled zero accounts for at most two adjacent transitions. This gives the claimed run bound, attained by a polynomial with $w-1$ distinct positive even roots. For a linear polynomial with root $10^{30}$ the discrete algorithm needs only logarithmically many probes. The bit cost of exact evaluations can still be large.

## Theorem 2. A finite zero certificate without splitting the characteristic polynomial

Write $a_n=uA^nv$ with integer data of dimension $d>0$. Choose an odd prime $p$ and $t>0$ with $A^t\equiv I\bmod p$. Put $B=A^t-I$. In residue $0\le r<t$ compute
$$
 c_j=uB^j A^rv,\qquad a_{r+tk}=\sum_{j=0}^k c_j {k\choose j}.
$$
If the first $d$ coefficients vanish, the entire ray vanishes by Cayley–Hamilton applied to $B$. Otherwise define
$$
 D=\max\operatorname*{argmin}_{j:c_j\ne0}
      \big(v_p(c_j)-v_p(j!)\big).
$$
There are at most $D$ distinct nonnegative zeros on this ray. Thus exhibiting $D$ of them certifies the complete set. This is a finite divided-difference version of the coefficient argument behind Strassmann's theorem.

**Proof.** Since $B$ is entrywise divisible by $p$, every score is at least $j-\sum_{s\ge1}\lfloor j/p^s\rfloor\ge j/2$. Once a score $h$ is known we may stop before the first remaining $j>2h$. The maximum among minimizing indices matters.

Suppose $D+1$ distinct nonnegative zeros $k_0,\ldots,k_D$ exist. Truncate the binomial polynomial at $J=\max k_i\ge D$. Its values there are still zero. Take the order $D$ divided difference on these nodes. On $X^m$ this functional gives zero for $m<D$, one for $m=D$ and an integer for $m>D$. Indeed it takes the coefficient of $X^D$ in the remainder after division by the monic integer polynomial $\prod_i(X-k_i)$. The term $j=D$ contributes exactly $c_D/D!$. For $j>D$ the falling factorial has integer coefficients, so each contribution has strictly larger valuation. A unique term at minimum valuation cannot sum to zero. This is a contradiction.

For $a_0=0,a_1=1,a_{n+2}=3a_{n+1}-5a_n$, take $p=3,t=2$. The state matrix squared is the identity modulo three. On even indices $c_0=0,c_1=3$ and $c_2$ is divisible by nine. The score bound gives $D=1$. Index zero fills the quota. On odd indices $c_0=1$ gives $D=0$. The characteristic roots are nonreal, yet one observed zero settles every index.

## Theorem 3. Composing recurrences at unbounded indices

Call a subset of the nonnegative integers periodic after a cutoff if it is a finite union of singletons and rays. Such sets are closed under inverse images by $n\mapsto a_n^2$ for **any integer linear recurrence**, effectively assuming the general zero-set conclusion from project 03. They are also closed under inverse images by $n\mapsto |a_n|$ whenever the signs have effective descriptions of this type. The second conclusion is unconditional for the sums in Theorem 1.

**Proof.** For the singleton $h$ under squaring, discard nonsquares and test the two recurrences $a_n-\sqrt h$ and $a_n+\sqrt h$ for zero on squares. A constant sequence has a one-dimensional representation and a block sum gives the difference or sum. Cayley–Hamilton gives integer recurrence coefficients. For a ray $h+t\mathbb N$ first test $a_n^2\equiv h\pmod t$ by following the recurrence state modulo $t$ until it repeats. Remove the inverse images of $0,\ldots,h-1$. Boolean operations preserve eventual periodicity by taking a common cutoff and period.

For absolute values, separate the signs, testing $a_n\equiv h$ on the nonnegative part and $a_n\equiv-h$ on the negative part. The finite exceptions use $a_n=\pm j$. This sign distinction is essential. Testing both residues without the sign can accept $-h$ on the wrong branch.

For an exponential polynomial the implementation avoids enumerating the finite exceptions. Pull a truncated progression $[l,u)\cap(l+t\mathbb Z)$ back through $|F|$ by imposing $l\le sF<u$ and $sF\equiv l\pmod t$ for each $s=\pm1$. Omit the upper test for an infinite endpoint. Use Theorem 1 on each shifted sum. For the modular test, retain the state consisting of the index modulo $t$ and every base power modulo $t$. It advances deterministically on a finite set. Intersect the resulting truncated progressions by the generalized Chinese remainder theorem. If two starts disagree modulo the gcd the intersection is empty. Otherwise take the least common solution above or equal to both starts, the smaller upper endpoint and the lcm step. Repeat from the outer function inward. In particular $2^{2^x}$ can select the depth of a polynomial equation without materializing that integer.
