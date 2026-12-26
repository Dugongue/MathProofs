# Many missed rows for independently rearranged copies

For any sequence of distinct real numbers one can exclude a translate of its dilate for almost every dilation by deleting a small open set. We consider an adversary who can rearrange the indices separately in many columns, perturb every entry by an unrelated fixed offset, translate each column after seeing the parameter, and finally select one entry in each row. We bound the number of entire rows the adversary still misses.

## 1. Statement

Let $(\Omega,\mu)$ be a probability space. For each positive integer $i$ prescribe a real measurable function $f_i$ on it. Suppose the distribution of $f_i-f_j$ has no atoms for each $i\ne j$. No independence, smoothness or rate of decay is assumed.

**Theorem 1.** Given $0<\eta<1$, there exists a compact $E\subset[0,1]$ of length greater than $1-\eta$ with the following property. For each sufficiently large $N$, choose $K$ columns, with

$$
1\le K\le c\,\frac{\log N}{\log(2+\log^* N)},
$$

where $c>0$ is absolute and $\log^* N$ counts iterations of the natural logarithm until the result is at most one. All logs are natural. In each column $j$ choose an injection $\pi_j$ of $[N]$ into $[\lfloor\exp(N^{1/32})\rfloor]$, and arbitrary real offsets $z_{ij}$. Outside a set of $\mu$-probability at most $N^{-1/4}$, **for every** $b_1,\ldots,b_K\in\mathbb R$, at least $N^{3/4}$ rows $i$ satisfy

$$
 z_{ij}+f_{\pi_j(i)}(\omega)+b_j\notin E
 \qquad (1\le j\le K). \tag{1}
$$

The choices of indices and offsets are made before $\omega$, but may depend on $E$ and $N$. The exceptional set may depend on these choices. For a single infinite array with $\pi_j(i)=i$ the conclusions hold eventually almost surely for all $N$ and all allowed $K$ at once. The same holds when the infinite injections respect the catalogue bound at each sufficiently large prefix for all the columns in use.

One $E$ works for any prescribed countable list of such problems. For any prescribed $g(N)=o(\log N)$ we may also allow $K\le g(N)$ on a common infinite subsequence, with the same probability and missed-row bounds.

For instance take $f_i(t)=t a_i$ for *any* sequence of distinct reals and *any* prescribed atomless law of $t$. Taking equal columns without offsets gives a lower bound for the number of translates required even after dropping fewer than $N^{3/4}$ entries. With different columns, the selection of which entry to keep can depend on the entire outcome. The distributional hypothesis also covers nonlinear motions, for instance distinct real analytic functions modulo constants on an interval with absolutely continuous parameter law. The exceptional parameter set cannot be discarded in seeking a solution of the unrestricted Erdős similarity problem.

We also give a version for uncountably many symbolic laws in Section 4. For context see [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) on exceptional parameters, Yi Yu on [offsets](https://aixiv.online/abs/2612.00235) and [growing covers](https://aixiv.online/abs/2612.00808), and *Translate covering numbers for slopes from positive-entropy processes* for a bound with a common motion per row. The argument here uses a single random set of circle cells. A large exceptional set would supply many samples whose cell tests use almost disjoint resources, even though their translations depend on the deleted cells. This avoids paying separately for a different periodic mask in each column.

## 2. The finite estimate

Fix $0<\alpha\le1/2$. Take large $N$, $0<p<1/20$, and
$$
1\le K\le \frac{\alpha\log N}{4\log(1/p)},\qquad
M=N^{20},\qquad L=\lceil N^\alpha\rceil .
$$
Use a catalogue of size at most $\exp(N^{\alpha/8})$. We will delete an open set of length at most $8p$ in the unit interval. For any choices as above, the probability of failure to get at least $N^{1-\alpha/2}$ missed rows, for all translations, will be at most $N^{-\alpha}$. All size estimates below are for sufficiently large $N$ depending only on $\alpha$.

Choose a frequency $\lambda>1/p$ so that for every pair of different catalogue indices the distribution of
$$
 \lambda(f_i-f_j)\pmod1
$$
assigns mass at most $3/M$ to each of the $M$ equal half-open grid cells. In fact for any atomless real law $\nu$ and any nonzero integer $k$, the mean over $\lambda\in[R,2R]$ of $|\widehat\nu(k\lambda)|^2$ tends to zero. Expand the square and integrate the exponential first. Distinct points give limit zero and the diagonal has product measure zero. For each cell majorize its indicator by a continuous periodic function of integral below $2/M$ and approximate uniformly by a trigonometric polynomial to within $1/(4M)$. Since there are only finitely many laws and coefficients, the mean-square estimate and a union bound give the required common frequency. Every arc of length $r/M$ thus has probability at most $3(r+2)/M$ for integer $r\ge1$.

Independently mark each grid point on the circle with probability $p$. Delete $y$ if $\lambda y$ modulo one lies within distance strictly less than $7/(4M)$ of a mark. If at most $2pM$ points are marked, the circle cost is at most $7p$ and the interval cost at most $7p+1/\lambda<8p$. The mark count condition fails with probability at most $1/2$.

Round each phase $\lambda z_{ij}$ to a nearest grid point $d_{ij}$ and each translation phase $\lambda b_j$ to a nearest grid point $e_j$, all modulo one. Test the grid point nearest to
$$
 \lambda f_{\pi_j(i)}(\omega)+d_{ij}+e_j
$$
with ties resolved by a fixed translation-equivariant convention. The total error is at most $3/(2M)$. If all points in a row test marked, that row satisfies (1). We work with failure of this finite test, allowing every grid translation vector. Its event is measurable.

**Sampling failures.** Fix the injections and rounded offsets. Suppose a marking makes the finite failure event have probability greater than $\varepsilon=N^{-\alpha}$. Draw $L$ independent samples from $\mu$. At a failing sample choose the first failing translation vector in a fixed order. We ask that within each new column the tested grid points be distinct, and that at most one of them belong to the set $P$ of points tested in previous samples. We call this requirement separation. Given the past, $|P|\le LNK$. If separation fails, then for some two entries $i,i'$ of the same new column,
$$
 \lambda(f_{\pi_j(i)}-f_{\pi_j(i')})+d_{ij}-d_{i'j}
$$
is within $1/M$ of a point of $(P-P)\cup\{0\}$. This is independent of the new translations. The conditional probability of this obstruction is at most
$$
 12K N^2(1+(LNK)^2)/M<\varepsilon/2 .
$$
Thus conditional on any such marking, the chance of $L$ separated failures is at least $(\varepsilon/2)^L$.

Conversely fix all $L$ samples and a grid translation vector per sample. If separation holds, discard at most $K$ rows per sample which touch an earlier sample. In each sample every grid point occurs in at most $K$ rows. Greedy selection therefore gives at least $N/(2K^2)$ rows with disjoint sets of tested points, also disjoint across samples. Each row succeeds with probability at least $p^K\ge N^{-\alpha/4}$. These are independent tests of the marks, with expected count per sample at least
$$
 m_0=N^{1-\alpha/4}/(2K^2)>2N^{1-\alpha/2}.
$$
By the lower-tail Chernoff bound, the probability of failure at all samples with these translations is at most $\exp(-Lm_0/8)$. We make no independence assumption after a translation has been chosen adaptively. A union bound over $M^{KL}$ choices and integration over samples show that the probability of a marking with failure mass above $\varepsilon$ is at most
$$
 (2/\varepsilon)^L M^{KL}\exp(-Lm_0/8).
$$

There are at most $(M\exp(N^{\alpha/8}))^{NK}$ choices of rounded offsets and injections. Even after multiplying by this number the bound tends to zero, since $Lm_0\ge N^{1+3\alpha/4}/(2K^2)$ and $K=O(\log N)$. Thus one marking works for all choices and meets the budget.

**Finite tables instead of a probability law.** Let the catalogue be the motions $t\mapsto t a_i$ for $N$ distinct reals, and prescribe a finite set $F$ of at most $N^D$ distinct parameters, with $D\ge1$ fixed. We can arrange that at most $N^{10}$ members of $F$ fail the same conclusion. In this variant take $M=\lceil N^{20+3D}\rceil$. Choose $\lambda>1/p$ with
$$
 \|\lambda(a_i-a_{i'})(t-t')\|_{\mathbb R/\mathbb Z}>4/M
$$
for every $i\ne i'$ and $t\ne t'$ in the table. Indeed the asymptotic bad proportion for each condition on $[R,2R]$ is $8/M$, and there are at most $N^{2+2D}$ conditions. Every arc used in checking separation can now forbid at most one table member. Since $K N^2(1+(LNK)^2)<N^{10}$, more than $N^{10}$ failing members would give a separated list greedily. The preceding upper probability bound applies with $(2/\varepsilon)^L$ replaced by $N^{DL}$ from listing the samples. We may freely add a different common slope to all table members in each column, since this changes only its offsets.

## 3. One set for all prefixes

A very fine grid lets one pay just once over an exponentially long range of lengths. Fix $\alpha=1/4$ and take a sufficiently large integer $R_1$. Set
$$
 R_{j+1}=\lceil\exp(R_j^{1/64})\rceil,\qquad p_j=\delta/(j+1)^2,
$$
with $\delta>0$ small. For $R_j\le N<R_{j+1}=S$ take $M=S^{100}$ and $p=p_j$. Choose the common frequency using the largest catalogue in the range. The separation error only decreases. Now $\log M=O(N^{1/64})$, still smaller than $N^{\alpha/8}=N^{1/32}$. In the final union estimate of Section 2 the positive terms in the exponent are at most $O(N^{1+1/32}\log N)$, while $Lm_0/8$ is at least a constant times $N^{1+3/16}/(\log N)^2$. Hence the bound apart from the mark count is at most $\exp(-N^{1+1/8})$ at each large $N,K$. Summing this over the whole stage and $K\le\log N$ still permits one marking. The table variant works with $M=\lceil S^{100+10D}\rceil$ with a separate table and a separate list of $N$ distinct reals for each $N$. Indeed at most $S^{3+2D}$ frequency separation conditions are needed, and the estimates on $\log M$ hold with constants depending on $D$.

Since $R_{j+2}\ge\exp(R_j)$ eventually, $j\le 2\log^* N+O(1)$ in this stage. Consequently $\log(1/p_j)\le 4\log(2+\log^* N)$ eventually, so $c=1/200$ works even with the factor two below. Section 2 gives at least $N^{7/8}$ missed rows except on mass at most $N^{-1/4}$. For the simultaneous almost sure claim on an infinite array we test on dyadic lengths $N=2^l$.

At length $N$ take the catalogue through $\lfloor\exp((2N)^{1/32})\rfloor$, and permit twice the stated column bound. Both fit the proof since the log catalogue size increases only by a constant factor and $2c<1/64$. For any array respecting the prefix hypothesis, consider the first $N$ rows for the maximum column count allowed anywhere in $[N,2N]$. They lie in the enlarged catalogue by using the prefix attaining that count. Smaller prefixes of columns only make it easier to miss entire rows. The dyadic failure bounds are summable and $N^{7/8}\ge(2N)^{3/4}$ eventually. Borel–Cantelli proves the assertion.

For the selected lengths take separate stages of the same budgets at common $N_j\ge R_j$ so large that $g(N_j)\le\log N_j/j^2$. The finite estimate applies and the failure probabilities are summable. Taking compact complements of all the relative open deletions gives the claimed set since the total budgets can be made smaller than $\eta$, even for countably many constructions.

## 4. Simultaneous singular laws

**Theorem 2.** Fix any sequence of distinct $a_i$ and a countable dictionary of affine contractions $x\mapsto r x+d$ with $0<|r|<1$. In Theorem 1 we can require the infinite-array almost sure assertion, with the same absolute $c$, for $f_i(t)=t a_i$ and every law described below, including the selected-length assertion. Here the injections must be the identity, but each column may instead use its own sequence of pairwise distinct coefficients from a fixed countable list of such sequences. The list of sequences used by the columns is fixed before constructing $E$. The offsets are still arbitrary. We do not assert a uniform rate of convergence in probability over these laws.

Choose a finite alphabet of $b\ge2$ dictionary maps. For a word $w$ of length $n$ let $F_w$ be their composition in written order, with the last acting first. Put
$$
 R(n)=\max_G\#\{w:|w|=n,\ F_w=G\},\qquad
 \kappa=\limsup_n n^{-1}\log R(n).
$$
Take any stationary ergodic process on this alphabet with entropy rate $h>\kappa$. The law in question is the distribution of $\lim_n F_{\omega_1\ldots\omega_n}(0)$, which exists by uniform contraction. This includes all positive-entropy ergodic invariant laws for multiplication modulo one by any integer $b\ge2$ when the dictionary includes the inverse branches. Indeed the half-open digit partition generates, and the length $n$ words have distinct affine maps.

**Proof.** In the finite table estimate allow a different list of $N$ coefficients in each column. The frequency selection then requires at most $K$ times as many conditions, which the stated power of $R$ permits. Use the first columns of the prescribed array of coefficients, simultaneously for all allowed $K$. For each alphabet and each positive integer $D$ use the stages of Section 3 with the table
$$
 \{F_w(0): |w|=n\},\qquad n=\lfloor D\log N/\log b\rfloor.
$$
Its size is at most $N^D$. These countably many constructions can share the original budget.

Condition on the tail after $n$ symbols. Its coded value is $y$. With a prescribed linear part $r_w=r$, the slope is $F_w(0)+ry$, and the term $ry$ is absorbed by the offsets. There are at most $(n+1)^b$ linear parts by counting letters. Thus, for every tail, at most
$$
 (n+1)^b N^{10}R(n)
$$
prefixes can fail. The conditional probability $P_n$ of the realized prefix given that tail satisfies $-n^{-1}\log P_n\to h$ almost surely. Indeed the reverse chain rule gives a sum of $n$ shifts of minus the log probability of the first letter given its whole future. Its expectation equals the entropy rate by convergence of conditional probabilities on increasing finite futures and continuity of finite-alphabet entropy. Apply the ergodic theorem.

Set $\xi=(h-\kappa)/4$. Failure together with $P_n\le\exp(-n(h-\xi))$ thus has probability at most $(n+1)^b N^{10}\exp(-n(h-\kappa)/2)$ for all large $n$. Choose $D$ so large that $D(h-\kappa)/(2\log b)>14$. This bound is summable even over all $N$ and allowed $K$. Since the information cutoff holds eventually almost surely, Borel–Cantelli proves the claim, also for the selected lengths. The entropy threshold affects which construction supplies the estimate but does not reduce the leading absolute constant. $\square$

