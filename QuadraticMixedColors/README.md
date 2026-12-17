# Mixed colors for a bounded quadratic equation

Research note, December 2026. The results are proof arguments for review. **P versus NP remains open.** Sections 1–3 prove unconditional lower bounds for restricted descriptions of colors. Section 4 concerns arbitrary polynomial-time maps and identifies its separation hypothesis explicitly.

For natural numbers $\beta,\nu$, let $K(\beta,\nu)$ assert

$$\exists x,z\in\mathbb N\qquad x^2+\beta z=\nu.$$

Here zero is allowed. We call a member positive and a nonmember negative. We use NP-completeness under ordinary polynomial-time many-one reductions as stated in [1, Theorem 3.23(2)]. For precision, encode each pair by the two fields padded to the same width $m$, the maximum of 1 and the two binary lengths. Reject noncanonical encodings. This changes standard pair encodings by polynomial-time conversions. A color is the output of a function on pairs. A mixed color occurs on both signs at the same encoded length.

## 1. A dense grid on which congruence alone gives no answer

Let $P=2^m$ be sufficiently large. Rows are the $M$ primes $p$ with $P/2<p<P$. Columns are the $N=P^2/64$ consecutive integers in $J=[N,2N)$. All rows have the same bit length, as do all columns. By the prime number theorem $M=\Theta(P/\log P)$.

Put $s=P/32$. Define a periodic row $w_p(v)$ with period $p$ by

* $+1$ at squares modulo $p$ of the integers $1,\ldots,s$,
* $-1$ at squares modulo $p$ of the integers $6s+1,\ldots,7s$,
* zero elsewhere.

All these roots are below $p/2$, so the indicated residues are distinct and the mean over a period is zero. Let $W_{p,v}=w_p(v)$ for $v\in J$, and let $D$ be the support of $W$.

**Sign check.** Each supported input has a nonzero square residue modulo its row prime. The designated root is the least nonnegative root. For the first group it is at most $P/32<\sqrt v$. For the second it exceeds $3P/16>\sqrt v$ since $v<P^2/32$. Thus on $D$ the sign of $W$ agrees exactly with membership. The positive witnesses have $x,z>0$. Each sign occurs at least $s\lfloor N/p\rfloor\ge N/64$ times per row. In particular $|D|\ge MN/32$. The possible range of $z$ has size $\Theta(P)$, exponential in the bit length.

### A spectral estimate

We prove

$$\|W\|_{2\to 2}^2\le P^2+4\pi N=C N,\qquad C=64+4\pi.$$

This is an elementary instance of the additive large sieve [2]. Write $e(t)=\exp(2\pi i t)$ and let $S(t)=\sum_{j=0}^{N-1}u_j e(jt)$. The reduced fractions $a/p$ for the row primes and $1\le a<p$ have circular spacing at least $P^{-2}$. For each such fraction $t$ take a centered interval $I_t$ of that length on the unit circle. Averaging the fundamental theorem of calculus on this interval gives

$$|S(t)|^2\le P^2\int_{I_t}|S|^2+2\int_{I_t}|S'||S|.$$

The intervals have disjoint interiors. Cauchy–Schwarz and Parseval, with $\|S'\|_2\le2\pi N\|S\|_2$, give the bound $(P^2+4\pi N)\sum_j|u_j|^2$ for the sum of the sampled squared values. Expand $w_p$ in its normalized finite Fourier series. The constant coefficient vanishes, and the sum of squared coefficient magnitudes is $2s/p\le1$. The column offset contributes only unit phases. Cauchy–Schwarz on each row bounds $|(Wu)_p|^2$ by $\sum_{a=1}^{p-1}|S(a/p)|^2$. Summing proves the estimate.

### Consequences for arbitrary colorings

For each color $c$ let $a_c,b_c$ count its positive and negative occurrences on $D$. Label each color by its majority sign on $D$, choosing either sign at a tie. Write $A$ for this sign prediction on the **whole** grid, including the cells outside $D$. Then

$$\langle W,A\rangle=\sum_c|a_c-b_c|=|D|-2\sum_c\min(a_c,b_c).$$

If $A$ has real rank $r$, singular value decomposition and Cauchy–Schwarz give

$$|\langle W,A\rangle|\le\|W\|_{2\to2}\sqrt r\,\|A\|_F\le\sqrt{CNr}\sqrt{MN}.$$

Consequently a coloring with $q$ attained colors has a single color with at least

$$\frac{|D|-\sqrt{CNr}\sqrt{MN}}{2q}$$

occurrences **of each sign** on $D$. In particular $r=o(M)$ gives $\Omega(MN/q)$ of each sign. A sufficient condition is that the sum of the real ranks of the color indicator matrices be $o(M)$. The prediction rank can be smaller than this sum. Conversely a pure coloring forces $r\ge M/(1024C)$.

An approximate version holds as well. If $A$ is within $\eta\sqrt{MN}$ in Frobenius norm of a real rank-$r$ matrix, divide the correlation by $MN$ to obtain the upper bound

$$\eta+(1+\eta)\sqrt{Cr/M}.$$

Indeed the error pairs with $W$ at cost at most $\eta MN$, and the approximant has norm at most $(1+\eta)\sqrt{MN}$. For example $\eta<1/64$ and $r=o(M)$ still force the stated order of mixed multiplicity.

## 2. Randomized communication on the same support

Give the row to one party and the column to the other, allow arbitrary local computation, and use the uniform distribution on $D$. For any fixed $\epsilon>0$, a protocol predicting the sign with average success at least $1/2+\epsilon$ and worst-case cost $d$ bits satisfies

$$d\ge \log_2 M-O_\epsilon(1)=m-\log_2 m-O_\epsilon(1).$$

Fix the random coins to preserve at least the average success. Append the output bit if needed. Every leaf is a rectangle with a constant prediction, so the resulting sign matrix has real rank at most $2^{d+1}$. Its correlation with $W$ is at least $2\epsilon|D|$. Apply the spectral bound of Section 1, which holds for any sign matrix. The protocol can be truncated at the promised cost and completed arbitrarily off the support. Sending the row index uses $\lceil\log_2 M\rceil$ bits, so this bound is tight up to an additive constant for fixed advantage.

For a deterministic protocol producing a color known to one party, that party may decode its majority sign locally. Hence $2^d=o(M)$ forces $\Omega(MN/q)$ occurrences of each sign in a common color. A polynomial range in the input length gives exponentially many of both signs. This conclusion is distributional on a support of constant density and allows arbitrary interaction.

## 3. Two other restrictions with elementary proofs

### Overlapping rectangle covers in the interior

Let $B=2^{m-1}$, take the largest power $u$ of three with $u^2\le B/4$, and put $h=u^2>B/36$. Let $S$ consist of integers congruent to 2 modulo 3 in $[B,B+B/64)$. Use rows $b\in S$ and columns $c+h$ for $c\in S$. Throughout the grid $b<c+h<2b$ and both coordinates have $m$ bits. Since $c+h$ is a nonsquare modulo 3 for large $m$, every solution has $z=1$. The diagonal $b=c$ is positive. If both crossings for distinct $b,c$ were positive, we would have

$$x^2+y^2=2u^2.$$

Reduction modulo three forces both roots to be divisible by three until division by the full power $u$ leaves a sum of two squares equal to 2. Thus $x=y=u$, forcing $b=c$, a contradiction.

If each of $q$ color classes is covered exactly by at most $R$ rectangles, one rectangle captures at least $t=\lceil |S|/(qR)\rceil$ diagonal entries. Its color contains at least $t$ positives and $\binom t2$ negatives. Covers may overlap. This argument applies in particular to pure colors, for which $qR\ge |S|$. Here the restricted language has a simple polynomial-time test, since it suffices to check whether the difference is a square. This gives an explicit warning about the reach of rectangle lower bounds.

### Support rank over any field

Take a power of two $T$ and $U=16T^2$. For each $0\le b<4T$ use rows $v$ in $[U+bT,U+(b+1)T)$. For each integer $2T\le a<3T$, use columns $v+a^2$ indexed by the same rows, deleting the corresponding row and column whenever $v+a^2$ is square. At most one index is lost per block by square spacing. All coordinates lie in $[U,2U)$. Since $z=1$ is forced, the only possible square difference in a block is $a^2$, so each block is an identity matrix. The $H=4T^2$ blocks are disjoint as sets of cells by the row intervals and the gaps between successive offsets.

Suppose each color class is exactly the nonzero support of a matrix of rank at most $r$ over a field, with arbitrary nonzero weights. One color captures $L\ge H(T-1)/q$ diagonal positives. Within a block with $t$ such diagonal indices, connect two indices if at least one crossing has this color. An independent set gives a nonsingular diagonal minor, so its size is at most $r$. If the graph has $e$ edges, a random ordering selects an independent set by retaining vertices earlier than all their neighbors. Its expected size is $\sum_v1/(1+\deg v)\ge t^2/(t+2e)$. Thus $e\ge(t^2/r-t)/2$ for $t>0$. Every edge supplies a distinct negative of that color. Summing over blocks and applying Cauchy–Schwarz yields at least

$$\frac12\left(\frac{L^2}{Hr}-L\right)$$

negatives. If $qr=o(T)$ the same color has $\Omega(U^{3/2}/q)$ positives and $\Omega(U^2/(q^2r))$ negatives. This bound uses only the support pattern, without restrictions on cancellations in a rank decomposition.

## 4. Unrestricted polynomial-time maps and arithmetic scaling

Here the hypothesis changes. Let $F$ be any uniform polynomial-time map with polynomially many colors per length. We prove a conditional strengthening of mixed multiplicity and identify exactly where the assumption enters.

For a positive-coordinate parent $(\beta,\nu)$, choose integers $i,j\ge1$, let $p=p_i$ be the $i$th prime not dividing $\beta$, and form

$$G_{i,j}(\beta,\nu)=(p j^2\beta,\ p^2j^2\nu).$$

This preserves the answer in both directions. A solution $(x,z)$ gives $(pjx,pz)$. Conversely, $j^2$ divides the square of the new root, so divide the root by $j$ and the equation by $j^2$. Writing the resulting root as $y$, we have $y^2+p\beta z'=p^2\nu$. Since $p=p_i$ is prime, $p_i\mid y$ follows by reduction modulo $p_i$. Writing $y=p_i x$ gives $p_i(\nu-x^2)=\beta z'$, so $\beta$ divides $\nu-x^2$ and the quotient is nonnegative. With this choice $G_{i,j}$ has the stated equivalence. Varying $i$ gives distinct slopes $p_i\nu/\beta$, and varying $j$ gives distinct points along each ray.

**Theorem 5.** Assuming P differs from NP, for every fixed integer $r\ge1$ there exists a fixed $t$ such that at arbitrarily large parent lengths $n$ two opposite positive-coordinate parents have a common output length and color on their respective grids $1\le i,j\le n^t$. On each grid this same joint value occurs on more than $n^r$ rays, with more than $n^r$ points per such ray.

**Proof.** At most $n$ primes divide a positive $n$-bit coordinate. The first $n^t+n$ primes are polynomially bounded for fixed $t$ and can be listed in polynomial time by trial division. Output lengths are at most $n+O_t(\log n)$, hence eventually at most $2n$. There is a polynomial bound $D(n)$ independent of $t$ on the total number of joint values (encoded length, color) over lengths up to $2n$. Choose $t$ so that $n^t/D(n)>n^r$ eventually.

For each parent take a most frequent joint value on each ray, with deterministic tie breaking, then a most frequent value among these winners. Its multiplicity meets both requirements. This is a uniform polynomial-time coloring of parents. If opposite parents never shared a winner for all sufficiently large lengths, the set of positive winners prefixed by the unary parent length and a delimiter would be sparse. The prefix bounds the possible parent lengths for each query length. The parent map would reduce $K$ many-one to this set, handling finitely many exceptions, malformed inputs and zero coordinates by reserved tags. In the last case membership is immediate for $\nu=0$ and a square test for $\beta=0$. Mahaney's theorem [3] would give P = NP. This is the only separation step. Conversely if P = NP the membership color defeats the assertion.

**An exponential version with a stronger hypothesis.** Assume NP is not contained in P/poly. Use the first $2^n$ primes, indexed independently of the parent, and $1\le j\le2^n$. Ignore rows with $p_i\mid\beta$. The fraction discarded is at most $n/2^n$. All images have length $O(n)$. Let $D(n)$ bound the number of joint values over those lengths. A value is heavy for a parent if valid occurrences cover at least $1/(4D(n))$ of the entire grid.

If heavy values were never shared across signs at all sufficiently large lengths, a length-dependent table of polynomial size could label all heavy values by their parent sign. This table stores the actual outputs, each of polynomial length. For each parent, the probability of a valid heavy value under a uniform grid sample is at least $3/4-n/2^n$. By a Chernoff bound, a sufficiently large constant times $n$ independent samples give a strict majority of valid heavy hits simultaneously for every positive-coordinate parent of length $n$ with positive probability, by the union bound over at most $2^n$ strings. Store the sampled primes and indices as advice, so no uniform prime enumeration at this scale is needed. The table and samples imply polynomial-size circuits for $K$, a contradiction. Thus at infinitely many lengths two opposite parents share a heavy value. On either grid at least a $1/(8D(n))$ fraction of rows have at least a $1/(8D(n))$ fraction of their points carrying that value on valid rows, by averaging. Both multiplicities are exponential. This stronger conclusion uses the nonuniform separation hypothesis.

## 5. Limits of the argument

The spectral theorem controls how the two coordinates interact across a communication split. Even a polynomial-time bit can have high real rank. For example, on equal-width fields the matrix of equality is an identity matrix. The interior grid in Section 3 gives a stronger warning specific to this language, since a polynomial-time bit separates that entire grid despite its rectangle lower bound.

The scaling proof applies to unrestricted polynomial-time maps, but the selection of a frequent color does not force opposite parents to select the same one without a separation hypothesis. Establishing even one mixed pair for every such map on the whole language would settle P versus NP. This note does not prove that step.

## Finite checks

Direct enumeration checked the signs of every supported cell at $P=128,256,512$. The respective support sizes were 286, 2,055 and 15,331. The interior crossing test passed at $B=1024,4096,16384$. The identity-block and disjointness checks passed at $T=2,4,8,16$. Scaling preserved membership for $1\le\beta\le24$, $1\le\nu\le39$, $1\le j\le4$ and primes up to 11 coprime to $\beta$. These checks address the arithmetic constructions only. The asymptotic results depend on the arguments above.

## References

1. [NP = D with polynomial witnesses, arXiv:2612.01309v1](https://arxiv.org/abs/2612.01309v1), Theorem 3.23(2).
2. H. L. Montgomery and R. C. Vaughan, [Multiplicative Number Theory II, chapter 19, The Large Sieve](https://personal.science.psu.edu/rcv4/Vol2/Vol2.pdf#page=172). Section 1 gives the sampling estimate used here directly.
3. J. A. Grochow, [NP-hard sets are not sparse unless P = NP](https://arxiv.org/abs/1610.05825), exposition of Mahaney's theorem.
