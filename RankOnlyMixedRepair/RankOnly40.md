# Simultaneous mixed repair in the rank parameter alone

Let $A$ be a symmetric bilinear form on a direct sum of explicitly based spaces indexed by $n$ sites over any field. An explanation consists of a symmetric form $L$ of rank at most $r\ge1$ whose nonzero row combinations have site support at least $\Delta$, and a trusted set $H$ missing at most $p$ sites. On $H\times H$ at most $a$ blocks of each row site can be wrong. A block can be changed arbitrarily. All entries off this trusted square are unrestricted. Assume $1\le\Delta\le n$.

**Theorem 1.** Put $s=r+1$. For any fixed rational $0<\eta\le1$, suppose
$$
 \Delta>\max\{(3+\eta)p,\ 3p+2a,\ 2p+2sa\}.
$$
In deterministic $f(r,1/\eta)N^{O(1)}$ operations, where $N$ is the explicit input length, one can construct a single symmetric matrix of the true rank agreeing with **every** explanation on its entire trusted square. It commutes with site permutations and independent local changes of basis.

In particular it suffices to assume
$$
 \Delta>\max\{(3+1/r)p,\ 2p+2(r+1)a\}
$$
for deterministic time parameterized solely by rank. Indeed if $p\ge 2ra$ then $p/r\ge2a$, and otherwise the second bound implies the middle one. Neither corruption budget, field size nor site dimension is in the parameter factor. This approaches the universal threshold $\max\{3p,2p+2(r+1)a\}$ of [Mixed Corruption Threshold](../MixedCorruptionThreshold/MixedThreshold35.md). The exact threshold with the site budget also parameterized is covered by [Rank and Site Recovery](../RankAndSiteRecovery/RankSite36.md).

The proof has two distinct selection problems. We must guess a good basis despite unbounded exceptional sites, and then certify a candidate without knowing which basis was good. For the latter we partition a bounded multiple of the support scale into small samples preserving all linear supports. On each sample we measure the cost of hitting all acceptable bases. The sum of these costs is an unconditional certificate against every possible hidden exceptional set.

## 1. Guessing with arbitrary local spaces

We record a variant of [Deterministic Hidden Span, Theorem 1](../DeterministicHiddenSpan/HiddenSpan39.md). Good sites carry hidden subspaces spanning a space of dimension at most $r$. Bad sites form a fixed set $B$. For any proper subspace $V$ of the total span let $F_V$ be the good sites whose subspaces are not contained in $V$. Assume $|B|\le 2|F_V|$. A test on a prefix of good sites with successive strict increases in span must return a set between $F_V$ and $F_V\cup B$, for $V$ their current span. Other answers can be arbitrary. One can deterministically list prefixes including a spanning good one in $(r+2)^{O(r^2)}N^{O(1)}$ tests and operations.

Here are the details of the modifications. Use the same binary Toeplitz orders with $m=\lceil\log_2(64n)\rceil$ bits per value, and the same seed graph with normalized spectral bound $1/4$ and degree $O(\log(2n))$. For fixed proper $V$ take a bin of the first $\lceil 2^m/(16|F_V|)\rceil$ values. The expected count $\mu$ of $F_V$ in it lies between $1/16$ and $1/8$. By pairwise independence the probability that some member of $F_V$ and no bad member occurs is at least
$$
 \mu-\mu^2/2-2\mu^2>1/32.
$$
Indeed subtract the expected number of good pairs within $F_V$ and the expected number of mixed pairs. At every such seed the first index of $F_V\cup B$ is good and is obtained from any test of that span.

For each seed give it the first good subspace so obtained if successful, and zero otherwise. At each center consider the sum of $V$ and these spaces in the ball of radius $l$. The value $V$ occurs on less than $31/32$ of centers. If no value has proportion at least $31/32$, the differing-edge bound of the cited proof gives mean dimension growth at least $(3/4)(1/32)/2$ on increasing the radius by one. Hence within radius $128r$ a common strict enlargement occurs on at least $31/32$ of the centers. Iterating gives a chain to the full span. A single root within distance $r$ of every corresponding center set exists by the ball bound $16^{-r}$ and a union bound over at most $r$ steps. For each step choose a subfamily of the successful sites realizing its enlargement, greedily adding only strict increases. The number needed in all steps is at most $r$. As before enumerate roots, lengths, segmentations and assigned seeds within radius $129r$, keeping each test answer frozen over a segment. This lists the required prefix. The empty prefix is included.

### Solving whole-site linear fits

Suppose a matrix of predictors has $j\le r$ columns, with rows grouped in sites. A target matrix can have arbitrarily many columns. To find coefficients giving a proposed prediction, list prefixes using as the test all sites whose predictor row spans are not contained in the current span. Solve on each listed full-rank prefix and check on the full domain. This lists every fit with the following property. On some set of correct sites, nonzero coefficient vectors give predictions of weight at least $v>0$, and at most $2v$ sites lie outside the set. Indeed apply the preceding argument with that set as the good sites. For any proper span a functional vanishing there witnesses at least $v$ escaping sites. The procedure is the same for every fit and needs no knowledge of the good set or $v$. For $j=0$ test zero directly. We use the transposed form freely.

## 2. Generating candidates

Fix one explanation of rank $k$. Our goal here is only to have one candidate $T$ of rank $k$ exact on $H\times H$.

Use the prefix procedure with hidden subspaces the ideal row images of sites in $H$. These span the row space, since any functional killing them but nonzero on that space would give a column combination of weight at most $p$, contradicting symmetry. Likewise at least $\Delta-p$ good sites escape each proper span.

For the test, scan scalar rows of the prefix to collect independent pivots, and mark a site as escaping if any of its scalar rows fails a fit to those pivots. Use the observed rows, with tolerance $p+sa$ and the whole-site linear fit procedure. During the scan add a pivot exactly on failure. Abort an invalid scan if rank would exceed $r$.

On a good independent pivot collection any additional trusted scalar row in their ideal span has its true fit outside at most $p+sa$ sites, on whose complement the prediction weights are at least $\Delta-p-sa>p+sa$. The fit is therefore listed. Any passing relation for a trusted row is true in the ideal since its discrepancy there has weight at most $2p+2sa$. This proves the scan and test correct on the good prefixes required in Section 1.

For each listed prefix assemble all row coefficients into $C$ using identity pivot rows and zero on failure. Fit the observed pivot columns to $C$ with tolerance $p+a$ per scalar column. Collect the coefficients into a square matrix $J$, skipping failures and singular or nonsymmetric choices. Use the candidate $T=CJC^{\mathsf T}$. The empty case gives zero.

For the good spanning prefix the coefficients on $H$ are true. Hence the design on $H$ has minimum nonzero prediction weight at least $\Delta-p$, since the ideal pivot rows have full row rank and the true coefficient matrix spans the column space of $L$. For a pivot column the correct positions on $H$ retain weight at least $\Delta-p-a>p+a$, so the true fit is listed. An alternative has discrepancy against the true prediction on $H$ of at most $p+2a<\Delta-p$. The unique fits give the ideal principal pivot matrix, nonsingular by symmetry and rank. This proves the required candidate exists.

## 3. A partition retaining every linear support

Set $\epsilon=\eta/(8192r)$. For a list of $u$ subspaces in dimension at most $r$, a range is the set of sites on which a given linear functional does not vanish identically.

**Lemma 2.** There is a deterministic partition into equal samples of bounded size $M=M(r,1/\eta)$ after padding by zero sites to length $U$. If $u>M$ then $U\le512u$. In every sample the proportion of each range differs from its proportion on the padded list by at most $\epsilon$. If $u\le M$ simply use the whole list unpadded. The time is $f(r,1/\eta)N^{O(1)}$.

Take $M=\lceil(2^{20}(r+1)/\epsilon)^8\rceil$ and let $M_l$ be $M$ times the least power of two at least $(l+1)^8$. For $u>M$ take the least $h$ with $U=2^h M_h\ge u$. Adjacent $M_l$ grow by a factor at most $256$, giving the padding bound. Arrange $2^h$ samples of size $M_h$ as leaves of a binary tree. At each node of depth $l$ pair samples from opposite children in any bijection. Repartition each pair into $K=2M_{l+1}/M_l\le512$ samples of size $M_l$. Require all new range proportions to differ from their proportion on that pair by at most
$$
 \delta_l=\epsilon/(4(l+1)^2).
$$
This gives the conclusion by induction, since both children cover equal sizes, all paired samples have equal sizes and $\sum_l\delta_l<\epsilon$.

To implement one repartition put $b=2M_{l+1}$. Enumerate complements of the sites contained in the sum of any at most $r$ listed subspaces. This includes every range, by taking a spanning subfamily of all its zero sites. There are at most $(b+1)^{r+1}$ tests. In a uniform random partition a given sample misses a prescribed proportion by more than $\delta_l$ with probability at most
$$
 2\exp(-M_l\delta_l^2/2).
$$
Indeed reveal the sample successively without replacement and consider the conditional expectation of the final count. Each increment has conditional mean zero and absolute value at most one, since the two possible updated forecasts differ by at most one. By convexity its exponential moment at parameter $t$ is at most $\cosh t\le\exp(t^2/2)$. Iteration and the exponential Markov bound with $t=\pm\delta_l$ give both tails.

The expected total number of violations is below one. To check the constants, the negative exponent has magnitude at least $M\epsilon^2(l+1)^4/32$, whereas the logarithm of the prefactor is at most
$$
 \log(1024)+(r+1)(\log(5M)+8\log(l+2)).
$$
The displayed choice of $M$ suffices, for example using $\log(5M)\le 5\sqrt M$ and $\log(l+2)\le l+1$. Expose a permutation slot by slot minimizing this conditional expected number, evaluating each remaining probability exactly by counting draws without replacement. Thus no violation remains. The local size $b$ is at most a parameter factor times $\log^8(2N)$, so enumeration and all rational operations cost the claimed time, absorbing parameter-dependent logarithmic powers into a polynomial and a parameter factor. This proves Lemma 2.

## 4. A transversal certificate

For a candidate $T$ of rank $j$ take a full factorization $PJP^{\mathsf T}$ with $J$ nonsingular symmetric. Use $W$ for all sites with at most $p+a$ discrepant blocks against $A$ in their whole row. Require $|W|\ge n-p$. At rank zero this suffices, since on $W\cap H$ every ideal row has full-domain support at most $2p+2a$ (compare against $A$ on $H$). These ideal rows vanish and span, so $k=0$.

For positive rank, a basis will mean a set $B$ of at most $j$ sites whose $P$ rows span the full coefficient space. Define $I_B$ to be the sites $i\in W$ for which the union of discrepant column neighborhoods of all sites in $B\cup\{i\}$ has size at most $p+sa$. Call a basis valid if $|I_B|\ge n-p$.

Select a pool of at most $r(\Delta-p)$ sites by repeatedly taking a site basis of the remaining span of $P$, removing the selected sites each time, for $\Delta-p$ rounds or until the span is zero. Use at most $j$ sites per round even when the remaining span has dropped. If the original minimum nonzero weight was at least $\Delta-p$, every nonzero prediction still has at least $\Delta-p$ sites in the pool. A functional either sees some chosen site each round, or has already exhausted all its support.

Apply Lemma 2 to this pool with the local row spans of $P$. In each resulting sample take the minimum number of sites hitting every valid basis contained in the sample. Zero padding is ignored in bases. These numbers can be found by exhaustive subsets of a bounded sample, checking validity on the full array. Require their **sum** to exceed $p$.

### Completeness

The genuine candidate from Section 2 has $H\subseteq W$, and every basis inside $H$ is valid since all exceptional column sites need be charged only once. Its minimum nonzero weight is at least $\Delta-p$ already on $H$. In each sample let $m'$ denote the minimum number of sites seen by a nonzero functional. Any hitting set for valid bases, together with the real sites outside $H$ in the sample, must leave a nonspanning set. Otherwise a surviving basis inside $H$ is valid. Thus the sum of hitting costs is at least
$$
 \sum m'-p \ \ge\ \Delta-2p-\epsilon U
$$
in the padded case. Since $U\le512r\Delta$ and $\Delta-3p>\eta\Delta/(3+\eta)$ this exceeds $p$. Without padding the loss term can be omitted. The candidate passes.

### Soundness at ranks at most the truth

Take any passing candidate with $0<j\le k$. Because the samples are disjoint and $H$ misses at most $p$ real sites, some valid basis $B$ lies inside $H$. We do not need to know it.

Put $G=I_B\cap H$. At most $2p$ sites are missing, so $L$ still has rank $k$ on $G\times G$. Choose $j$ scalar pivot rows from $B$ forming a basis for the rows of $T$. For each scalar row of a site in $G$, its expression in these pivot rows holds also for the full ideal rows. Indeed on $H$ the discrepancy of the relation is supported on at most $p+sa+sa$ sites by validity and the ordinary errors on the participating sites. Off $H$ add at most $p$ sites, still strictly below $\Delta$ in total. Consequently $k\le j$ and hence $j=k$. In a factorization $L=QKQ^{\mathsf T}$ choose the frame so that $Q=P$ on the scalar pivot rows. The expressions give $Q=P$ on $G$ too.

For any site $i\in W\cap H$ compare a scalar column of $T$ and $L$ there on the rows of $G$. Their difference lies in the common column design $Q_G$ and has weight at most $p+2a$. The minimum nonzero weight there is at least $\Delta-2p>p+2a$. Thus the columns agree there. Since $G\subseteq W\cap H$, this first forces $J=K$ by full rank of $Q_G$, then $P_i=Q_i$ for every $i\in W\cap H$.

Choosing a passing candidate of least rank therefore gives the true rank and this alignment for every explanation.

## 5. Recovering all trusted sites equivariantly

Return zero at rank zero. Otherwise use the chosen $W,P,J$. For each site fit its whole observed row on $W$ to $xJP_W^{\mathsf T}$ with at most $p+a$ discrepant sites, by Section 1. Use any passing label or zero if none, forming labels $X$. Each site in $H$ has its true label $Q_i$ returned. Indeed the good correct sites in $W\cap H$ retain weight at least $\Delta-2p-a>p+a$, and the number of other sites of $W$ is at most $p+a$. An alternative on $W\cap H$ would give a difference of weight at most $p+2a<\Delta-2p$.

Now list fits for each whole site against $X$ on all sites at tolerance $2p+a$. Use the Section 1 list procedure. In particular every label missing at most $p+a$ matches against $Q_H$ is listed. Such a label meets the full tolerance and its correct positions in $H$ retain weight at least $\Delta-2p-a>p+a$, with at most $2p+a$ other sites. At each site of $H$ the only listed label is its true one, since any alternative there has discrepancy against truth on $H$ of at most $2p+2a<\Delta-p$.

Prune labels, deleting any $x$ at site $i$ with fewer than $n-p-a$ matching sites. A site $j$ counts once if some live label $y$ there satisfies $A_{ij}=xJy^{\mathsf T}$. Include the diagonal. The process stabilizes at the greatest qualifying system, by monotonicity. The true labels on $H$ survive. Every surviving label misses at most $p+a$ matches on $H$, so is unique at its site since $\Delta-p>2(p+a)$.

For independence of choices, imagine starting directly with the conceptual labels missing at most $p+a$ matches on $H$ against $Q_H$. They all occur in the actual lists, and the actual final labels are all conceptual. Thus the greatest qualifying systems coincide. The conceptual rule is invariant under permutations and transforms by the corresponding coordinate changes under local basis changes. The common factor frame cancels in the products. Use the surviving labels and zero elsewhere, returning their product with pairing $J$. This is intrinsic, agrees on every trusted square and has rank $k$ by the restriction to $H$. The repeated fitting and pruning have the claimed time bound, completing the proof. $\square$
