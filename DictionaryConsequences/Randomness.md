# One fixed trace against many random choices

Use the notation and hypotheses of [the continuation theorems](Frontier.md). A block starts logically empty, uses at most $N$ distinct insertions and $N$ lookups and may then clear the set by deleting the inserted keys. Clearing need not restore the same representation. Costs below exclude clearing, so an upper bound including it suffices.

We consider two guarantees. Write $W$ for the charged work and $L$ for the rate.

| Requirement for success | $W$ | $L$ |
|---|---|---|
| Correct answers, every lookup uses at most $d$ probes | Insertion changes | $T$ |
| Correct answers | All probes | $\min(T,d+1)$ |

A reported failure counts as unsuccessful. Costs, errors and excessive lookup depths refer to operations actually executed. A phase allotted $n$ insertions can force failure or $W\ge Ln$ from an arbitrary current configuration, using at most $n$ lookups, by Lemma 4 or Theorem 1 with $Q=n$. In both cases $N/\beta\le n\le N-|X_0|$ is required. This use of an arbitrary starting set is essential.

## 1. Oblivious inputs and lists of guesses

The algorithm reads a private sequential binary tape as needed. Previously consumed bits, buffered bits and any observable absolute position needed later must be represented in its persistent state. A hidden read head merely supplies the next bit. Random preprocessing is charged either to the starting state or to the bits drawn. Assume terminating operations and a deterministic procedure once the configuration and future bits are fixed. Fixing a finite prefix of length $r$ and padding by zeros uses only $\lceil\log(r+1)\rceil$ extra free bits for a saturated cursor. Include these and all other free control in $B$. All prefix lengths used below must fit this allowance. Polynomial lengths easily fit when the other control is small.

**Theorem 5 (simultaneous witnesses).** Specify a list of block-entry configurations and future tape prefixes, with one integer allowance $n_j\ge N/\beta$ for each pair and $\sum_j n_j\le N$. There exists a single fixed block such that every run starting at a listed configuration with the corresponding prefix of length $r_j$ satisfies at least one of

* failure,
* more than $r_j$ fresh bits drawn,
* work $W\ge L n_j$.

The same statement holds for a list of deterministic procedures, omitting the bit alternative.

**Proof.** Construct the input offline. For pair $j$, simulate its padded tape from the start of the block through the operations already fixed. If failure, exhaustion or the desired work has occurred, skip the pair. Otherwise apply the phase result at this simulated configuration and append its witness to the common input. The remaining capacity covers $n_j$. A real execution agreeing on those first $r_j$ bits follows the simulation until requesting the next bit. Every certified event persists as more operations are appended. The constructed input never observes the actual run. $\square$

Take $a\ge1$ and $k=\lfloor L/(2a)\rfloor\ge1$. For each of $k$ targets use $n=\lfloor N/k\rfloor\ge N/(2k)\ge N/\beta$. Say a block is bad if unsuccessful or $W\ge aN$. If every fixed block has bad probability at most $\delta$, **the sum of the $k$ largest atom masses of an initial random choice of deterministic procedures is at most $\delta$**, with missing atoms assigned zero mass. For uniform support of size $s$ and $\delta<1$, this forces $s\ge k/\delta$ when $\delta>0$. With a publicly observed signal before input selection, the expected conditional mass of the best $k$ guesses obeys the same bound if the guarantee holds for all input policies based on that signal. Apply the construction separately at each signal value and average.

With a known start and independent fair tape bits, suppose also $\Pr(R>r)\le\tau$ on every fixed block, where $R$ counts fresh bits. Target $\min(k,2^r)$ distinct prefixes. Then

$$
\min(1,k2^{-r})\le\delta+\tau .
$$

Thus when $0<\delta+\tau<1$ the bit budget obeys $r\ge\log k+\log(1/(\delta+\tau))$. For fixed lookup deadline $d$, fixed $C,a$, quadratic universe and $\beta=\lfloor N^{1/(2A_d)}\rfloor$, the first term is $(\log N)/(2A_d)-O_{d,a}(1)$. The probability here is for the entire block. A per-operation guarantee requires separate conversion.

With $q$ blocks and deletions between them, one may target $qk$ initial deterministic choices or length-$r$ prefixes of the **whole** tape. Simulate each target through all preceding blocks before its phase. This gives the same inequality with $qk$ if bad means that any block is bad and the bit budget covers the whole run. The operation count is at most $3qN$.

## 2. Stored entropy, fresh bits and global work

A list at a single length gives a tail bound. Allocating phases at several lengths on the same input yields an inequality on each successful execution.

**Theorem 6.** Let $p_s$ be any probability masses on possible entry states, and let $b\ge1$. There is a fixed block on which every successful execution starting at $s$ with $p_s>0$ satisfies

$$
R+\frac{W}{bN}+\log(1/p_s)\ \ge\ \log(L/b)-3 .
$$

The bits can be correlated with the entry state and with one another.

**Proof.** Set $h_s=\max(0,\lfloor\log(Lp_s/(4b))\rfloor)$. For each $r=0,\ldots,h_s-1$ target all $2^r$ prefixes from state $s$, giving each the allowance

$$
n_{s,r}=\lceil b(h_s-r)N/L\rceil.
$$

Each unrounded quantity is at least $N/\beta\ge1$, so rounding at most doubles it. The total is at most

$$
\frac{2bN}{L}\sum_{s:h_s>0}2^{h_s}
\sum_{j\ge1} j2^{-j}
\ \le\ \frac{4bN}{L}\sum_s \frac{Lp_s}{4b}=N.
$$

If $R<h_s$, the listed prefix of length exactly $R$ forces $W\ge b(h_s-R)N$ by Theorem 5. Otherwise $R$ itself suffices. In both cases $R+W/(bN)\ge h_s$, proving the claim. $\square$

**Corollary 7.** Over $q$ blocks let $S_i$ be the persistent configuration at entry, and use totals $R,W$. For some fixed sequence,

$$
\mathbb E R+\sum_{i=1}^q \mathcal H(S_i)+\frac{\mathbb E W}{bN}
\ \ge\ (1-\delta)q\big(\log(L/b)-3\big)
$$

if the whole sequence succeeds with probability at least $1-\delta$ and the right side is nonnegative. Here $\mathcal H$ is binary Shannon entropy.

Choose the prior for each block to be its actual entry law induced by the already fixed input. This determines the whole input without observing a run. On successful executions sum Theorem 6. The nonnegative terms on the left can be averaged over all executions. If a failure aborts the procedure, give it a fixed absorbing configuration thereafter. The expected surprise at each entry is precisely its entropy.

In particular, for always successful runs with $\mathbb E W\le aqN$ on every input, take $b=1+a$. For fixed $d,C$ and the quadratic universe in the deadline model this gives

$$
\mathbb E R+\sum_i\mathcal H(S_i)
\ge q\left(\frac{\log N}{2A_d}-\log(1+a)-O_d(1)\right).
$$

For a canonical empty configuration and constant $a$, this forces $\Omega(q\log N)$ expected fresh bits. If there are at most $M$ possible entry configurations, a uniform prior instead gives the pathwise lower bound $R+W/(bN)\ge q(\log(L/(bM))-3)$ on every successful run. In the fully amortized model choose the parameters of Theorem 3. For the quadratic universe $\log L=\log\log\log\log N+O(1)$. This weaker rate needs no lookup deadline. Retained entropy is charged at each entry, even if the same information is reused.

## 3. A lower tail for adaptive consumption

**Theorem 8.** Suppose each entry has at most $M$ possible configurations on surviving runs given the preceding input operations alone. Their correct answers are fixed. The schedule has no access to timings or private signals. Use $k$ and the bad-block criterion of Section 1. Fix a nonnegative integer bit budget $F$ whose cursor fits. There is a deterministic schedule of $q$ blocks such that

$$
\Pr(\text{no bad block and }R\le F)
\le \Pr(G_1+\cdots+G_q\le F),
\qquad
\Pr(G_i>r)=\min(1,k/(M2^r))\quad(0\le r\le F),
$$

where the $G_i$ are independent nonnegative integers truncated at $F+1$.

**Proof.** First randomize the schedule independently of the run. At each entry index the possible configurations in $M$ slots, padding as needed. Divide $[0,1)$ into $M$ equal intervals, each further divided by the first $F$ binary digits of the relative position. Choose $k$ equally spaced points with one uniform random shift modulo one. Use Theorem 5 for the resulting configuration and length-$F$ pairs, ignoring duplicates and empty slots.

Condition on the entire actual tape, initial state and all prior schedule choices. For each $r\le F$ the interval for the current state and its next $r$ bits has length $1/(M2^r)$. The shifted grid intersects it with probability $\min(1,k/(M2^r))$, by projection modulo $1/k$. On intersection a good block must draw more than $r$ bits. Indeed the corresponding targeted simulation follows those bits, and if the run ends the block within them it agrees for the entire block.

Assign infinite length to a bad block. Its conditional length distribution thus has cumulative probabilities at most those of $G_i$ through $F$. Induct on remaining blocks with budget $f\le F$. The chance for the remaining independent sum to fit in $f-\ell$ is decreasing in the current length $\ell$ and zero above $f$. The cumulative bounds therefore give the required comparison by summation over lengths. Average over the private run, then fix a schedule with probability no larger than the average. $\square$

For $k/M=2^j$ with integer $j\ge0$, the comparison variable before truncation is $j$ plus the number of fair flips through the first head. The bound becomes $\Pr(\operatorname{Binomial}(F-qj,1/2)\ge q)$, interpreted as zero for negative trial count. The schedule may depend on $F$. This argument allows bits to be requested during the block in response to the input.
