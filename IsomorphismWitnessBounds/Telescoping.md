# Isolation by a telescoping sum over possible orders

The [normalizer proof](Orders.md) obtains exponential accuracy for graph and tensor actions. At inverse-polynomial accuracy there is a more general result with **no subgroup coding hypothesis**.

**Theorem.** Let a deterministic polynomial-time computation use adaptive orbit-equivalence tests for finite group actions. Assume unique polynomial-length element encodings, polynomial-time recognition and action evaluation, and polynomial-time computable group orders. Groups and actions may vary between requests. For any positive rational $\lambda$ and $0<\epsilon\le1/2$, there is a public-coin verifier for the correct transcript and output, with time polynomial in the input length, the parameter encoding lengths, $1/\epsilon$ and $1+\lambda$. The law of its multiset of successful outputs has total variation distance at most $\epsilon$ from $\operatorname{Poisson}(\lambda)$ copies of the true transcript and output. One can additionally include independent uniform transporters for each positive answer in each ideal copy.

Thus both GI and the ordinary and special-linear versions of dense TI have probability at least $1/e-\epsilon$ of exactly one accepting word on positives with no acceptance on negatives, using just the elementary action description. For either answer to any such adaptive computation, ambiguity $O(\log(1/\epsilon))$ with error at most $\epsilon$ follows by increasing the mean as in [Isolation](Isolation.md). No exact order oracle is used or simulated here.

The idea is to use every integer scale $t$, although there may be exponentially many. Only one integer is written on a witness. When the hidden order is $h$, the desired contribution from a scale above it is proportional to $h/(t(t+1))$. Summing those contributions gives a normalization independent of $h$. An image test with a **shared** hash suppresses all scales sufficiently far below $h$ in a single event.

## An unknown common multiplicity

For a fixed proposed answer transcript, a record has a visible projection $z$. We will arrange the following properties.

* At the true transcript there are exactly $K$ projections with exactly $h$ records per projection. The value $K$ is known from the transcript.
* For a false transcript there are at most $2^{-r}K$ projections, for a chosen repetition parameter $r$.
* At the true transcript a second efficiently evaluated map on $N$ words has exactly $N/h$ images with $h$ preimages each. The value $N$ is known from the transcript.

All bit lengths are polynomial in the input length and $r$. For a query comparing $x,y$ under a group $G$ of order $g$, use the following factors. The full projection, full record and second map are products over queries.

For a proposed yes answer, the projection is a singleton symbol and the record is a transporter from $x$ to $y$. The second map is $u\mapsto ux$ on $G$. For a true yes, its fiber size agrees with the transporter count. A false yes has no records.

For a proposed no answer take $2r$ positions, exactly $r$ marked for each of $x,y$. At position $j$, choose a group element taking the indicated point to $y_j$, and an element $a_j$ fixing $y_j$. The projection consists just of the ordered pairs $(y_j,a_j)$. Set
$$
K_i=\binom{2r}{r}g^{2r}.
$$
For each source point with stabilizer size $b$, there are $(g/b)b=g$ choices for such a visible pair. If the orbits are disjoint the marks are determined, so there are exactly $K_i$ projections. For each projection the number of records is $(|G_x||G_y|)^r$. Use the product orbit map on $G^{2r}$ for the fixed source list with $r$ copies of $x$ followed by $r$ copies of $y$, with precisely this fiber size. If the orbits coincide the marks disappear from the projection, giving only $g^{2r}$ possibilities. This is at most $2^{-r}K_i$.

Thus the three properties hold by multiplication, as a false transcript has a first wrong answer. All true yes transporters are free components of the records at each true projection. Use the empty product convention and unique padding.

## A filter independent of the scale

Take an integer $s\ge10$ with $\xi=2^{-s}\le\epsilon/(100(1+\lambda))$, choosing the smallest such integer. Put $A=2^{4s}$. If there are at most $2^a$ possible answer transcripts, take $r=a+8s$. Use a pairwise independent uniform hash on the transcript, an index in $[A]$ and the projection $z$, with cutoff $1/K$. Round down at the precision specified below. By a union bound the chance that any false transcript passes is at most $2^a A2^{-r}=\xi^4$. For the true transcript let $C$ be the number of distinct passing indexed projections. It has expectation in $[A-1,A]$ and variance at most $A$. Except with probability $4\xi^2$,
$$
|C/A-1|\le \xi .
$$

## Filtering all integer scales

Take $m=\lceil 10s/\xi\rceil$. A word guesses an integer $1\le t\le N$, another index in $[A]$ and $m$ independent positions in the domain of the second map. Hash the transcript, this new index and the tuple of images, omitting $t$ and all other data. Use a fresh pairwise independent hash and cutoff $(t/N)^m$. For the true transcript write $C_t$ for the number of distinct indexed image tuples passing at $t$. Its expectation is at most
$$
D_t=A(t/h)^m
$$
and at least $D_t-1$. Its variance is at most $D_t$. For $t<(1-\xi)h$ the chance of any hit at **any** such scale is at most $A(1-\xi)^m\le\xi^4$. Indeed, use the largest integer in that range if it exists. All the tests use the same hash and nested cutoffs.

At each scale the raw number of true words before the final hash is $C C_t h^{m+1}$. Use the weights
$$
w_t=\frac1{t(t+1)}\quad(t<N),\qquad w_N=\frac1N .
$$
A final independent hash on the entire word uses cutoff
$$
p_t=\frac{\lambda w_t}{A^2 t^m}.
$$
These cutoffs are below one. Conditional on the first two hashes the nominal mean for scale $t$ is
$$
\mu_t=\lambda (C/A)(C_t/D_t) h w_t .
$$

For $t\ge h$ we have $D_t\ge A$ and
$$
\mathbb E\,|C_t/D_t-1|\le A^{-1/2}+A^{-1}\le2\xi^2,\qquad
\sum_{t=h}^N h w_t=1.
$$
Thus with $C$ fixed in its good interval the expected absolute error of the sum over $t\ge h$ from $\lambda$ is at most $\lambda(\xi+3\xi^2)$. This uses only the triangle inequality and independence from the first hash. For the boundary range $(1-\xi)h\le t<h$ the expected total mean is at most
$$
\lambda(1+\xi)\left(\frac{h}{\lceil(1-\xi)h\rceil}-1\right)\le 2\lambda\xi.
$$
The estimate uses the telescoping weights again. No simultaneous relative concentration over all integer scales is required.

## Controlling the complete distribution

Use the binary field hashes of [Isolation](Isolation.md). A polynomial bound on the number of bits of a complete padded word is known before the coins are chosen. Take a field dimension larger than this bound, and than every intermediate address length, by at least $10s$ bits, rounding up to a power of two. Thus rounding each cutoff down costs at most one in any of the preceding first-moment estimates for $C,C_t$, and at most $\xi^{10}$ in the final total mean. The input parameters of rational cutoffs may be computed by ordinary integer arithmetic. There is no enumeration over the $N$ possibilities.

For the distance estimate delete all false transcripts and far-below scales in the analysis, at total cost at most $2\xi^4$. Discard the exceptional first-hash event at cost at most $4\xi^2$. For each remaining first hash, the actual final mean $\mu$ on the retained true scales satisfies
$$
\mathbb E|\mu-\lambda|\le4(1+\lambda)\xi
$$
over the second hash. Hence the event $\mu>2(1+\lambda)$ costs at most $4\xi$ by Markov. On the other outcomes use independence degree $k=\lceil64(1+\lambda+s)\rceil$ for the final hash. Conditional on the previous hashes, truncated inclusion-exclusion as in [Isolation, Theorem 2](Isolation.md) bounds the distance of the entire selected subset from independent Bernoulli selection by
$$
(2^k+2)\mu^k/k!<\xi .
$$
The same proof applies to unequal probabilities because the sum of products over $k$-subsets is at most $\mu^k/k!$. The cost to replace the independent indicators by Poisson counts is at most $\sum p_i^2\le 2(1+\lambda)\lambda/A^2<\xi$, where $p_i$ are the rounded individual probabilities. Replacement of the resulting mean by $\lambda$ costs at most $|\mu-\lambda|$. The ideal marks are independent uniform transporters since at each scale they all have the same weight for each pair of passing projections. Average these bounds without conditioning the second hash on absence of far-below hits. Their sum is less than $\epsilon$ by the choice of $s$.

For direct positive testing require the actual transporter, eliminating false positives for every seed. The running time bound follows from $m=O(s/\xi)$ and the polynomial bit bounds above. In particular the use of $1/\epsilon$ is genuine in this proof. The order-record method removes this dependence for the actions covered there. $\square$
