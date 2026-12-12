# Positive existential recovery from a recurrence with a polynomial term and oscillating roots

**Unconditional written theorem.** Suppose an integer-valued sequence is given for $n\ge0$ by
$$
f(n)=P(n)+\sum_{\lambda} P_\lambda(n)\lambda^n
$$
with algebraic data, nonconstant $P\in\mathbb Q[X]$, nonzero amplitudes and distinct nonzero bases different from one. Include $1$ in the root list and assume the following.

* No quotient of two distinct roots is a root of unity.
* There is a unique root of maximal modulus, a positive real $B>1$.
* No root equals $B^{-a}$ for a positive integer $a$.

In the additive integers with $0,1$ and just the range of $f$ named, every fixed length of ordered consecutive blocks has an effective **positive existential** definition. If $\deg P\ge2$, one fixed conjunction of additive equations and positive range tests with existential variables suffices for a computably enumerable complete set of inputs. For example this applies to $n^2+2^n$ and to
$$
n^2+3^n+(1+i)^n+(1-i)^n .
$$

The [unordered block argument](../RecoveringConsecutiveTermsFromAnUnorderedRecurrenceRange/) uses disequalities and integer bases. Here a nonzero constant on the right of the recurrence eliminates long constant blocks. A compactness argument on vectors of consecutive values handles complex roots. The [five-term test](../ASparseOrderFourRecurrenceDefinesMultiplication/) gives shorter explicit formulas in its range of bases.

## The recurrence to impose

Put $a=\deg P$. Use
$$
p(X)=(X-1)^a \prod_{\lambda}(X-\lambda)^{1+\deg P_\lambda},\qquad d=\deg p.
$$
It has rational coefficients by uniqueness of exponential-polynomial expressions and Galois invariance of the sequence. The same uniqueness explains why $P$ is rational. For the shift $E$ the equation $p(E)f=c$ has a fixed **nonzero** rational right side, by applying the $a$th difference to the polynomial term. All equations can be cleared of denominators. Both endpoint coefficients are nonzero. In any block obeying this equation, $d$ consecutive entries determine the rest wherever propagation is required. There cannot be $d+1$ identical consecutive entries because $p(1)=0$.

## A discrete limit lemma

Consider a one-sided real sequence $y_j$ starting with $y_0=1$, satisfying the homogeneous recurrence with roots of $p$ or with their reciprocals, and taking values in
$$
D=\{0\}\cup\{B^{-e}\mid e\ge0\}.
$$
Assume there is no run of $d+1$ equal positive values. We claim the original direction is impossible and the reciprocal direction gives exactly $y_j=B^{-j}$.

Write the exponential-polynomial solution over the complex numbers. Let $\rho$ be the largest modulus occurring and $h$ the highest polynomial degree at this modulus. Let the terms of that modulus and degree have leading coefficients $c_\nu$ and roots $\rho u_\nu$, with $|u_\nu|=1$. For $j\to\infty$ the vector $V_j=(y_j,\ldots,y_{j+d-1})$ satisfies
$$
\frac{V_j}{j^h\rho^j}=F(u^j)+o(1),\qquad
F(z)_k=\sum_\nu c_\nu z_\nu(\rho u_\nu)^k,\quad 0\le k<d .
$$
The Vandermonde columns are independent. Consequently $F$ never vanishes on the compact torus of phases, with norm bounded away from zero. Boundedness implies $\rho\le1$ and $h=0$ if $\rho=1$.

Let $G$ be the closure of the phase powers. It is a compact subgroup of a finite torus, a finite union of translates of its connected identity component. This follows also from the character description of a closed subgroup and Smith reduction on its annihilator. Every point of $G$ is a limit along unbounded indices by recurrence of powers in a compact group. Since $V_j/\|V_j\|_\infty$ belongs to the closed countable set $D^d$, the continuous map $F/\|F\|_\infty$ on $G$ takes values in this same set. It is constant on the identity component, since a connected subset of a countable subset of Euclidean space is a singleton. There $F(z)$ is a positive real multiple of $F(1)$. Independence of the columns forces every $z_\nu$ to equal that multiple, hence to equal one. Thus $G$ is finite.

The phases are therefore roots of unity. The no-quotient hypothesis permits only one dominant term, and reality and eventual nonnegativity force its phase to be $+1$. If $\rho=1$, the sequence tends to a positive constant and is eventually constant by discreteness away from zero, impossible. Otherwise $y_j$ is eventually positive and $y_{j+1}/y_j\to\rho$. Ratios are powers of $B$ with integer exponents, so $\rho=B^{-e}$ for some $e\ge1$ and the ratio is eventually exact. The hypotheses exclude this in the original direction and force $e=1$ in the reciprocal direction. Backward uniqueness and $y_0=1$ finish the lemma.

## An effective test by closed intervals

For increasing integers $K\ge d$ consider blocks of length $2K+1$, with each position labeled by an integer $0,\ldots,K$ or a star. Here labels may repeat. Require some label zero and forbid $d+1$ equal consecutive numerical labels. Set the entries at label zero to one. At numerical label $e>0$ allow the interval of radius $B^{-K}$ around $B^{-e}$. At stars allow $[-2B^{-K},2B^{-K}]$. Test feasibility of the homogeneous recurrence on these intervals by linear inequalities over real algebraic numbers.

Stop when every feasible labeling has $d$ consecutive numerical labels decreasing by one. Otherwise take failures with $K$ tending to infinity, center at a label zero and read along a side of length at least $K$, fixing the direction along a subsequence. Extract a pointwise limit by compactness. It lies in $D$, starts at one and satisfies the homogeneous recurrence in that direction. A positive limit forces its numerical label eventually, so no run of $d+1$ equal positive entries is possible. The lemma forces the backward direction with initial labels $0,1,\ldots,d-1$ eventually, contradicting failure in the original reading order.

For the actual inhomogeneous blocks one further finite step is essential. For this successful $K$, allow a common variable right side $z$ in the original direction at every recurrence position. For each failing labeling the feasible set of $z$ is compact and misses zero. Compute a rational $\delta>0$ excluding all such labelings for $|z|\le\delta$ by interval feasibility, using the same right side throughout. There are only finitely many labelings.

## From a large entry to an exact suffix

For a desired length $l$ choose $N>K+l+d$ so large that for $M\ge N$ the ratios $f(M-e)/f(M)$ satisfy the indicated intervals for $0\le e\le K$, every earlier index below $M-K$ satisfies the star interval after division by $f(M)$, and $|c/f(M)|\le\delta$. This is effective by the unique dominant positive base. Indeed $f(n)$ is asymptotic to its leading term $C n^h B^n$ with computably bounded lower terms. It has eventually increasing absolute value tending to infinity. For earlier indices use the bound at gap $K$ and the finite prefix.

Choose $L\ge\max(2K+1,l)$ with $L-d+1>N^d$. In any length-$L$ block of range elements satisfying $p(E)x=c$, choose representing indices. Some index must be at least $N$. Otherwise a state of $d$ entries repeats, giving a periodic solution by cycling between repetitions. Summing the equations over a period gives zero on the left and a nonzero multiple of $c$ on the right.

Take a window of length $2K+1$ containing a largest index $M$. Label by gaps from $M$, using stars beyond $K$. No forbidden numerical run occurs by the nonzero right side. Dividing by $f(M)$ makes this a feasible block at right side $c/f(M)$. Hence $d$ consecutive terms have consecutive increasing indices starting at least at $M-K$. Propagate the inhomogeneous equation to the right and, if needed, at most $l$ positions left to identify the last $l$ entries. All needed indices stay nonnegative. The suffix starts at an index at least $N-K-l$.

Conversely every length-$l$ block starting at index at least $L$ occurs as such a suffix by choosing an actual consecutive block before it. For the full relation add the finitely many true blocks of starting indices below $L$ by disjunction.

## Extracting multiplication without disjunction

Use an output block of length $d+1$. By the invertible confluent Vandermonde system for the full recurrence, the coefficients of $P(n+j)$ in powers of $j$ are fixed linear combinations of the block entries. They have rational linear extraction maps by Galois invariance, since the root one is distinguished. Triangular elimination starting at the leading coefficient recovers $n$ and, when $a\ge2$, $n^2$. Take $l=d+1$ when choosing $N,L$.

Let $I$ be the set of indices furnished by the suffix test alone, with no finite disjunction. It is contained in the nonnegative integers and contains every index at least $L$. Its finite initial segment is computable. For each proposed starting index the suffix is fixed and the preceding entries are uniquely determined by backward recurrence, so test each for integrality and range membership by eventual growth.

Let $m$ be the least start of a run of $L+1$ consecutive indices in $I$. Such a run exists and reaches at least $L$, so all larger starts also work. Require $u+m+j\in I$ for every $0\le j\le L$. This is exactly $u\ge0$. Use the square at $u+m$ to recover $u^2$ by linear correction. This defines the full square graph by conjunctions. Finally use the square of a sum and [MRDP](https://www.logicmatters.net/resources/pdfs/MRDP.pdf) as in the [explicit sparse example](../ASparseOrderFourRecurrenceDefinesMultiplication/).
