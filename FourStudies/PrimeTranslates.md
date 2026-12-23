# Exceptional dimensions for prime translates of real powers

For $y>1$ and a set $I$ of positive integers put

$$
S(y,I)=\{p+\lfloor y^n\rfloor : p\text{ prime},\ n\in I\}.
$$

Write $\underline d$ and $\overline d$ for lower and upper asymptotic density. [Erdős problem 244](https://www.erdosproblems.com/244) asks for positive lower density when all exponents are allowed, for every real base. Ding [1] proved positivity for almost every base. We give a dimension bound allowing the exponent set to depend on the base.

**Theorem.** For $0<\alpha\le1$, let $E_\alpha$ consist of all bases $y>1$ for which **some** $I$ with $\underline d(I)\ge\alpha$ has $\underline d(S(y,I))=0$. Then

$$
\dim_{\mathrm H} E_\alpha\le 1-\alpha.
$$

If instead we require $\overline d(S(y,I))=0$, the resulting set has packing dimension at most $1-\alpha$.

In particular the exceptional set in the original lower-density problem has Hausdorff dimension zero. This conclusion also holds when an arbitrary zero-density set of exponents can be discarded separately for each base. A zero-dimensional set may contain individual bases, so the theorem leaves the every-base assertion open.

## 1. Removing frequent residues

Fix $1<A<B$ and work on $[A,B]$. Write $a_n=\lfloor y^n\rfloor$. Fix a large integer $H$ and put $P=B^H$. For a large integer $N$, consider any set $J\subseteq[1,N]$ of integer indices on which the $a_n$ are distinct.

Whenever some prime $P\le q\le N^2$ and some residue $r\bmod q$ satisfy $a_n\equiv r\bmod q$ for more than $N/(\log q)^3$ remaining indices, record $(q,r)$ and remove all those indices. Stop when there is no such pair, leaving a set $T$. In the range $B^h\le q<B^{h+1}$ there are at most $((h+1)\log B)^3$ recorded pairs, since the removals are disjoint. In particular there are only $O_B((\log N)^4)$ records.

For a nonzero integer $d$ put $W(d)=\prod_{q\mid d}(1+1/q)$, with products over primes. We claim

$$
\sum_{\substack{i,j\in T\\ i\ne j}} W(a_i-a_j)\ll_{B,H} N^2.
$$

Indeed $0<|d|\le B^N$ for the differences in this sum. Primes above $N^2$ contribute a bounded factor since there are at most $N\log B/\log 2$ prime factors. The factors below $P$ have bounded product for fixed $H,B$. Multiplying the remaining factors in increasing order, the increase at a prime $q$ is at most $O((\log q)/q)$ by Mertens' product estimate. For fixed $i\in T$ at most $N/(\log q)^3$ choices of $j\in T$ contribute at $q$. Thus the sum for that $i$ is

$$
\ll_{B,H} N+N\sum_{q\ge P}\frac{1}{q(\log q)^2}\ll_{B,H} N,
$$

as claimed.

## 2. A large remainder gives many prime translates

For a large real $X$ put $N=\lfloor\log_B(X/4)\rfloor$. Choose a fixed $n_0$ so that $A^n(A-1)>1$ for $n\ge n_0$. Use $J=I\cap[n_0,N]$ in Section 1. Its shifts are distinct and at most $X/4$.

Suppose $|T|\ge N/H$. Count representations $m=p+a_i$ with $i\in T$ and $X/2<p\le 3X/4$, writing $R(m)$ for their multiplicity. The prime number theorem gives $\sum_{m\le X}R(m)\gg_{B,H} X$. The uniform prime-pair upper bound from the Selberg sieve [1, §2, equation (2.1) and the discussion following it] gives, for $0<|d|\le X/4$,

$$
\#\{p\le X : p,\ p+d\text{ both prime}\}
\ll \frac{X}{(\log X)^2} W(d).
$$

Hence the diagonal terms and Section 1 give

$$
\sum_{m\le X}R(m)^2
\ll \frac{NX}{\log X}+\frac{X}{(\log X)^2}
\sum_{\substack{i,j\in T\\i\ne j}}W(a_i-a_j)
\ll_{B,H} X.
$$

Cauchy–Schwarz gives $|S(y,I)\cap[1,X]|\gg_{B,H} X$. All constants are independent of $I$ and $y$ in the given interval.

Thus for $y\in E_\alpha$, taking a witnessing $I$, there are arbitrarily large $N$ for which at least $(\alpha-2/H)N$ indices in $[1,N]$ satisfy one of the recorded congruences. Indeed $|J|\ge(\alpha-1/H)N$ eventually and the remainder must have size below $N/H$ along a sequence where the density tends to zero. In the upper-density version this holds for every sufficiently large $N$, by taking $X=4B^N$.

## 3. Covering bases from the recorded congruences

Let $F_N$ be the set of bases in $[A,B]$ admitting such a list of records with at least $(\alpha-2/H)N$ covered indices and the bounds in Section 1. No choice of $I$ is included in these data. There are at most $\exp(O_B((\log N)^5))$ possible lists, since each entry has at most $N^4$ choices. Fix one list. Call an index covered if it satisfies any of its congruences.

Read indices backwards from $N$. At a covered endpoint $n$, choose a matching record $(q,r)$ and put $h=\lfloor\log_B q\rfloor$. If $n-h\ge1$, take the block of $h$ indices ending at $n$, label it with the record and resume at $n-h$. Otherwise stop and leave the entire prefix free. At an uncovered endpoint leave that index free and continue one index earlier. Always leave index 1 free. Merge adjacent free indices into runs.

There are at most $N/H$ labeled blocks and at most $N/H+1$ free runs. The total free length $L$ satisfies

$$
L\le (1-\alpha+2/H)N+O_B(\log N),
$$

since only the final short prefix can contribute covered indices to the free runs. A long block needs just its endpoint congruence, regardless of how many covered indices lie inside.

For fixed $H$ and $N\to\infty$, the number of possible partitions and labels for this list is at most

$$
\exp\left(O_B\left(N\frac{\log H}{H}\right)+o(N)\right).
$$

Indeed the cuts are chosen from $N-1$ positions with at most $2N/H+1$ cuts, giving this bound by the binomial estimate, even allowing two types per piece. For a block of length $h$ the list supplies at most $O_B((h+1)^3)$ labels. The sum of their logarithmic costs is $O_B(N\log H/H)$ because $\log(h+1)/h$ decreases and block lengths sum to at most $N$.

Fix a partition with labels. Work forwards, keeping intervals on which the floor at the last endpoint $m$ is fixed. Start with the bounded number of possibilities for $\lfloor y\rfloor$. On any such interval the variation of $y^n$ at the next endpoint $n>m$ is at most

$$
\frac{n}{m} B^{n-m}
$$

by applying the mean value theorem to $u^{n/m}$ with $u=y^m$. For a free run there are at most $3(n/m)B^{n-m}$ possible new floors. For a labeled block the new floor belongs to one residue modulo $q\ge B^{n-m}$, so there are at most $3n/m$ possibilities. Each possibility cuts out an interval by monotonicity. The ratios $n/m$ telescope to $N$. Thus at most $O_B(1)N\,3^{2N/H+2} B^L$ intervals suffice, and each has length at most $1/(NA^{N-1})$ by the derivative of $y^N$.

Combining the counts, $F_N$ has a cover by intervals of length at most $A^{-N}$ for large $N$, of cardinality at most

$$
\exp\left(N\left[(1-\alpha)\log B+O_B\left(\frac{\log H}{H}\right)\right]+o(N)\right).
$$

## 4. Passing to dimensions

For every fixed sufficiently large $H$, the lower-density exceptional set in $[A,B]$ lies in $\limsup_N F_N$. Summing the powers of the covering lengths gives a convergent geometric majorant for any exponent strictly larger than

$$
\frac{(1-\alpha)\log B+O_B((\log H)/H)}{\log A}.
$$

For the upper-density version use $\bigcup_M\bigcap_{N\ge M}F_N$. Each intersection has upper box dimension at most the same bound, since the covers are available at all sufficiently small geometric scales. Countable stability of packing dimension and its upper bound by upper box dimension give the assertion on this interval.

Let $H$ tend to infinity. Finally for each $\epsilon>0$ cover $(1,\infty)$ by countably many compact intervals with $\log B/\log A\le1+\epsilon$. Countable stability and then $\epsilon\downarrow0$ prove both assertions.

## Reference

1. Yuchen Ding, [On two Romanoff type problems of Erdős](https://arxiv.org/abs/2503.22700), Theorem 1.1 and Section 2.
