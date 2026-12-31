# Short advice and actual path counts for isomorphism

Let $N$ count input bits. A verifier with advice has one string for the whole length. Its ambiguity counts **complete accepting words**, including auxiliary records, with unique padding. The bound holds on the chosen advice sequence, as in the nondeterministic circuit convention. For an output problem all accepting words must give the right output, and at least one must exist. Testing either value of a decision bit then gives the corresponding one-sided verifier. We write $[P]=\{1,\ldots,P\}$, $\log$ for binary logarithms and $\ln$ for natural ones.

**Theorem 1.** On inputs of length $N$, let a fixed deterministic polynomial-time procedure make adaptive graph isomorphism queries on graphs with at most $v=v(N)$ vertices each. A known polynomial bound on $v$ suffices. The entire true transcript and output admit a polynomial-time verifier with

$$
\begin{aligned}
\text{advice bits} &\quad O\big(N\log(N+2)+v\log(v+2)\big),\\
\text{accepting words} &\quad 1\ \text{through}\ e(\ln 2)N-\tfrac12\ln(N+2)+O(1).
\end{aligned}
$$

The advice bound uses the maximum vertex count of a query, with no factor for the number of queries. In particular GI and its complement are both in $\mathsf{FewP}(O(N))/O(N\log(N+2))$ in adjacency encoding. The same applies to computations making polynomially many queries with $v=O(N)$.

For direct GI on two $v$-vertex graphs there is the smaller **positive** ambiguity bound

$$
e\ln\!\left(2^{\binom v2}/v!\right)-\tfrac12\ln\!\left(1+\ln(2^{\binom v2}/v!)\right)+O(1)
$$

for sufficiently large $v$, with $O(v^2\log(v+2))$ advice bits. On negatives the direct verifier has zero accepting words for every seed. We also give a version in terms of an upper bound on the number of orbits, a relative counting version and a separate result for universal families of targets.

The argument refines [the two-hash simulation](../RefinementAndTensorStabilizers/Scores.md). Three operations matter. First reduce the number of distinct images to polynomial size **before** taking a high power. Then remove incorrect orders by testing tuples of the surviving images. Finally combine the correct records in a balanced tree, recycling randomness across a level. This controls both total advice and multiplicity. The construction uses [gradually increasing independence of Celis, Reingold, Segev and Wieder](https://doi.org/10.1137/120871626) and [almost independence of Alon, Goldreich, Håstad and Peralta](https://doi.org/10.1002/rsa.3240030308). We give the sampling details since ordinary maximum-load bounds alone do not give the estimates needed here.

## 1. A filter for large sets of long words

Throughout the proof $s$ is an integer tending to infinity. All strings, integer bit lengths and numbers of operations are polynomial in $s$, with fixed polynomial bounds. Constants in the proofs may depend on these bounds. Small exceptional sizes can be treated directly. A filter tests an individual word without enumerating the set it comes from.

**Almost independence.** On words of length at most $L$ one can generate $r$-bit values whose joint law on any $k$ distinct words is within total variation $2^{-H}$ of independent uniform values, using

$$
O(\log(L+2)+kr+H)
$$

seed bits for $r,k,H\ge1$. Pad the words injectively. Evaluate the polynomial of their bits as coefficients at a shared uniform field element in a binary field with $m$ bits, where $m=O(\log(L+2)+\log(k+1)+H)$ makes the collision probability on the specified words below $2^{-H-1}$ by the polynomial root bound. Use these fingerprints as addresses. To supply $r$ bits per address, index the bits by distinct integers $0\le j<r2^m$. Take independent uniform $u,v$ in a binary field of dimension
$w\ge m+\lceil\log r\rceil+kr+H+2$ and return the binary inner product of $v$ with the coordinate vector of $u^j$.

Every nonempty parity of the addressed bits has absolute bias at most $r2^m/2^w$. Indeed its conditional bias vanishes unless a nonzero polynomial in $u$ vanishes. By binary Fourier inversion, the probability of any specified assignment on at most $kr$ distinct bits differs from uniform by at most this bias. Summing and adding the fingerprint collision bound proves the assertion. The integers $j$ have short encodings and exponentiation is by squaring. For uniform field construction round dimensions up to powers of two. Starting with $c=1$ in the binary field, adjoin a root $u$ of $u^2+u=c$ whenever $c$ has absolute trace one. This is irreducible because every $v^2+v$ has trace zero. The next trace-one element is $cu$, by relative trace. Arithmetic in the tower has polynomial cost by recursive quadratic multiplication.

**Lemma 2.** Fix a desired inverse-polynomial relative error $\delta=s^{-A}$ with $A\ge1$. Choose a large constant $C$ and a power of two $P$ between $s^C$ and $2s^C$. For an integer nominal size $D\ge P$, write $h=\lceil\log(D/P)\rceil$ and suppose $h\le R$ for a known polynomial bound $R$. There is a filter with seed length

$$
O(R+s\log(s+2))
$$

having both properties below.

* Each fixed word passes with probability at most $2P/D$.
* For every fixed set of size $F\in[D/2,2D]$, its surviving size is within relative error $\delta$ of $FP/D$ except with probability at most $2^{-10s}$.

The same string can serve arbitrary lists of different nominal sizes under the bound $R$, with the guarantees per fixed test. If all sizes are polynomial in $s$, the seed length drops to $O(s)$.

**Proof.** For the second property, use successive stages, with fresh randomness per stage. The current nominal size $D_j$ starts at $D$. If $h_j=\lceil\log(D_j/P)\rceil\ge2$, retain a word when $\lfloor h_j/2\rfloor$ hash bits vanish and divide the nominal size by the corresponding power of two. Thus $h_{j+1}=\lceil h_j/2\rceil$. No integrality of intermediate nominal sizes is required. At $h_j\le1$, make a final test with desired probability $P/D_j\in[1/2,1]$, rounding down on a grid of $2^r$ values with $r=O_A(\log s)$ chosen to give relative loss at most $s^{-A-3}$. Use $D_{j+1}=P$ for that last stage. Write $p$ for the actual dyadic probability under independent uniform hash outputs at a stage.

Here are quantitative choices. Put $a=\log P+h_{j+1}$, using $h_{j+1}=0$ at the final stage. Use the almost independent construction with

$$
k=2\lceil 60s/a\rceil,\qquad H=\lceil 1000(s+a)\rceil
$$

and the requisite output width. Condition on the earlier stages keeping the actual population between one quarter and four times the current nominal size. For a current population $F_j$ let $\mu=p F_j$. Then $\mu\ge2^{a-4}$ and $\log F_j\le 2a+3$. Put $\rho=s^{-A-3}$. For fully independent hashing and $\mu\ge k$, the centered $k$th moment divided by $(\rho\mu)^k$ is at most

$$
2(2 e k/(\rho^2\mu))^{k/2}.
$$

Indeed for $0\le t\le1$ the two exponential moments of the centered count at $\pm t$ are at most $\exp(\mu t^2)$ by the Bernoulli generating function. Use $|x|^k\le k!t^{-k}(e^{tx}+e^{-tx})$, $t=\sqrt{k/(2\mu)}$ and $k!\le k^k$. Taking $C$ large in terms of $A$ ensures $2 e k/(\rho^2\mu)\le2^{-a/2}$. Almost independence increases the normalized moment by at most

$$
2F_j^k 2^{-H}/(\rho\mu)^k,
$$

by expanding into ordered products of centered indicator variables. This is at most $2^{-20s}$ for large $s$, since $k\le120s/a+2$, $\log F_j\le2a+3$ and $\rho\mu\ge1$. Markov's inequality gives failure probability below $2^{-15s}$ per stage for sufficiently large $s$.

There are $O(\log(s+2))$ stages. On success their relative errors and the final rounding loss compound to less than $\delta$. This justifies the intermediate population bounds by induction, starting from $F/D\in[1/2,2]$. For the marginal bound, each fixed word has per-stage probability at most $p+2^{-H}$, and the product of the factors $1+2^{-H}/p$ is at most two. The desired dyadic probabilities multiply to at most $P/D$.

At each stage the number of output bits is $O(a)$ and the seed length is $O(s+a)$. At stage $j$ numbered from zero, $a\le\log P+R/2^j+2$. Assigning a common maximum seed length for each stage and using the needed prefix gives the stated total bound. For polynomial $D$ one may instead use a single cutoff with $O(\log s)$ bits and the same moment proof with $a=\log P$, taking $H=O(s)$ large enough for the fixed polynomial bound on $D$. $\square$

## 2. Final reduction to few witnesses

The next estimate keeps the leading constant in the ambiguity bound. It is separate from the high-precision filter of Lemma 2. For integers $b\ge2$ put

$$
\lambda_b=b/e+\ln(b)/(2e),\qquad
\tau_b=\exp(-b/e)b^{-1/(2e)}.
$$

**Lemma 3.** For $b=\Theta(s)$ there is a filter using $O(s\log(s+2))$ bits that takes any fixed set of size $P(1\pm s^{-2})$ to between one and $b-1$ words except with probability $O(\tau_b)$. Here $P$ is as in Lemma 2 with $C\ge5$.

**Proof.** Use a dyadic cutoff of probability $\lambda_b/P+O(1/P)$ with $O(\log s)$ output bits. Under independence the mean $\mu$ is $\lambda_b+O(1)$. If $X$ is the surviving count, then

$$
\Pr(X=0)\le e^{-\mu}=O(\tau_b),\qquad
\Pr(X=b)\le e^{-\mu+O(b^2/P)}\mu^b/b!=O(\tau_b).
$$

The first inequality in the second estimate follows from the binomial formula using $\binom{F}{b}\le F^b/b!$ for initial size $F$. For the last, Stirling's formula gives $b\ln(e\mu/b)=\tfrac12\ln b+O(1)$. The ratio of successive masses above $b$ is at most $1/2$ for large $b$.

We transfer these estimates by truncated inclusion-exclusion. Set $d=16b$. For $0\le j<b$, approximate $\mathbf1[X=j]$ by

$$
\sum_{i=j}^{d-1}(-1)^{i-j}\binom ij\binom Xi .
$$

The absolute error is at most $\binom dj\binom Xd$ by the partial binomial sum identity after extracting $\binom Xj$. Summed over $j<b$, the expected error in the independent model is at most $2^d\mu^d/d!\le(2e\mu/d)^d=o(\tau_b)$. Use almost independence of degree $d$ and error $2^{-H}$ as in Section 1. Every binomial moment through $d$ changes by at most $F^d 2^{-H}$. Including both the approximation and the remainder bound, the total change is at most $2^{d+2}F^d2^{-H}=o(\tau_b)$ with $H$ a sufficiently large constant times $s\log(s+2)$. This controls both $\Pr(X=0)$ and $\Pr(X<b)$, giving the result. $\square$

Thus for at most $2^s$ sets one may take

$$
b=e(\ln 2)s-\tfrac12\ln(s+2)+O(1)
\tag{1}
$$

with the additive constant large enough that the total failure probability is below $1/4$. Indeed $2^s\tau_b$ is then bounded by a constant times the exponential of minus the additive constant divided by $e$. All parameters only need bounded additive rounding, for example by evaluating $\ln$ after reduction to $[1,2]$ with the series in $(x-1)/(x+1)$ and using the exponential series for $e$. A cutoff or integer parameter rounded with bounded slack avoids any exact real comparison.

## 3. Filtering every proposed subgroup at once

Let $G$ be an explicitly generated permutation group of polynomial degree acting efficiently on polynomial-length words. Write $z$ for a point, $h=|G_z|$, $K=|G|/h$. We use the usual polynomial-time permutation group algorithms for orbits, point stabilizers, membership and orders, as in [Arvind and Kurur](https://eccc.weizmann.ac.il/report/2002/037/). A subgroup of $G_z$ has a canonical generating table in the given point order. At each point record the lexicographically first transporter to each possible image under the subgroup fixing previous points. To minimize in a coset $gH$ greedily minimize each successive image using the orbit under the pointwise stabilizer of the preceding domain points. The remaining choices again form a coset of the next stabilizer. Thus the table can be reconstructed from generators. Conversely its entries generate by successively matching the point images. Check a guessed table by testing its entries for membership and stabilization, generating their group and recomputing the whole table.

If the guessed subgroup has order $M$, set $K'=|G|/M$. Then $K'=K$ for the one correct table, and $K'\ge2K$ for every other valid table. An image $y$ can be certified by a group element $g$ with $gz=y$ required to be least in its coset modulo the proposed subgroup. At the correct table this is a unique witness. Before correctness has been forced we will apply all filters to the **images** and explicit indices alone.

Fix an error $\delta=s^{-A}$ for a large integer $A$ to be specified. Suppose $\log|G|\le R$ with $R$ polynomial in $s$. We construct a verifier with $O(R+s\log(s+2))$ random bits. Except with probability $2^{-5s}$ for each fixed point, it rejects every incorrect table and supplies

$$
P(1\pm O(s\delta))
\tag{2}
$$

accepting words for the correct one. This count and the good event can be chosen to depend only on the orbit and ambient action, independently of the labeling of $z$.

**First filter.** Round $K'$ upwards to an integer $Q$ with $K'\le Q\le(1+\delta)K'$, keeping just $O_A(\log s)$ leading bits. For example round up to the next multiple of $2^{\max(0,\lfloor\log K'\rfloor-\lceil\log(1/\delta)\rceil)}$, allowing equality. There are polynomially many possible $Q$ even if there are exponentially many possible subgroups. On

$$
[P]\times Gz
$$

apply Lemma 2 at nominal size $PQ$. Write $U_Q$ for the distinct surviving indexed images. With probability at least $1-2^{-10s}$ at the correct $Q$, one has $|U_Q|=P(1\pm 2\delta)$. For a proper proposal $K\le Q/2$. Enlarge the set for the analysis to exactly $PQ/2$ points, using disjoint dummy encodings if necessary. Lemma 2 then gives $|U_Q|\le 0.6P$ with the same probability bound. The actual filter never accepts dummy encodings. All required extra bit lengths are polynomial.

**Second filter.** With independent randomness, apply Lemma 2 to $U_Q^m$ at nominal size $P^m$, where $m=64s$. This costs $O(s\log(s+2))$ bits because $\log P=O(\log s)$. On success of the first filter the correct size before this test is $P^m(1\pm O(s\delta))$, so the resulting size satisfies (2) except with probability $2^{-10s}$. For a proper proposal the expected number of distinct survivors is at most

$$
2P(0.6)^m
$$

by the marginal bound, which applies even far below nominal size. Thus with high probability there is no surviving image tuple whatsoever. The union bound over the polynomially many $Q$ gives the stated failure probability for sufficiently large $s$. In particular the cost has no dependence on the number of subgroups beyond the stated parameters. At the correct table, certify each surviving image by the unique coset representative above, so the number in (2) is the number of complete words.

This proof does not require computing $K$. The check uses only the proposed order. The analysis may group tests by the external value $K$.

## 4. Adaptive transcripts

Fix at most $2^s$ input records and a deterministic procedure with at most $q=q(s)$ adaptive stabilizer requests on each, for polynomial $q$. Allow the canonical table itself as an answer. On genuine computations each action satisfies the hypotheses of Section 3. Polynomial bit bounds and clocks are imposed even along guessed transcripts. The estimates below apply also to a promise restricted to the genuine queries, since the first incorrect answer already prevents acceptance. A shared seed of Section 3, reused across all requests, is good on every genuine request except with probability at most $2^s q\,2^{-5s}$. No union over unrealized answer sequences is needed.

Simulate the procedure using guesses certified by Section 3. Apart from these certificates, the transcript has one encoding. On success of the shared seed only the true transcript can survive, by induction on the first differing answer. There remain several independent **choices of witness** for each true answer. Multiplying their counts naively would give too many paths.

Pad the witness sets along each true transcript to a power-of-two number of leaves $l$ between $\max(1,q)$ and $2\max(1,q)$, adding dummy sets $[P]$. At each internal node filter the product of the two surviving child sets by Lemma 2 at nominal size $P^2$. Each parent word is the ordered pair of its child words with no alternative encodings. One seed of length $O(s)$ suffices per tree height, shared across all nodes and inputs, with fresh seeds for successive heights. Conditional on the earlier heights the sets tested are fixed. Except for a union of failure events the count at each node divided by $P$ is the product of the two corresponding child ratios times a factor in $[1-\delta,1+\delta]$. Thus each ratio at any node is within

$$
\exp(O(ls\delta))-1
$$

of one, by (2) and summing the logarithmic errors at the leaves and internal nodes below it. Taking $A$ large enough that $ls\delta=o(s^{-2})$ justifies inductively every factor-two hypothesis of Lemma 2. The union bound costs at most $2^s l\,2^{-10s}$. The tree has polynomial size, so the verification of one proposed word remains polynomial time.

Apply Lemma 3 to the root using fresh bits and (1). A seed succeeds simultaneously everywhere with positive probability. Fixing it gives the advertised advice bound. To reduce GI to the stabilizer requests, use $S_v$ on labeled graphs, querying the stabilizer orders at $x$ and $y$, and $S_v^2\rtimes S_2$ on $(x,y)$ with block interchange. The last stabilizer order is the product of the first two doubled exactly when interchange is possible, equivalently when $x$ and $y$ are isomorphic. These are permutation groups of degree at most $2v$ with $\log |G|=O(v\log(v+2))$. Treat malformed inputs, empty graphs and unequal sizes directly. With $s=N$ this proves the adaptive assertion in Theorem 1.

**Relative counting version.** If the original machine also has at most $a$ ordinary choice bits, use $s=N+a+2$ and include the uniquely padded choices in each record. Replace the final test by Lemma 2 with extra precision in the earlier stages, or simply omit the last reduction to few words. For example the omitted reduction gives $P(1\pm s^{-2})$ copies per original accepting path. Any inverse-polynomial relative error follows by increasing $A,C$. No false path has any copies. For any polynomial-time output test, dividing its new advised unsigned count by $P$ gives that relative approximation to the corresponding original count, with zeros preserved.

One can also impose scale $O(s/\eta^2)$ for requested inverse-polynomial relative error $\eta\le1/2$. Make the root error at most $\eta/8$ and take a final dyadic filter of mean $T=\lceil 2^{16}s/\eta^2\rceil$ at nominal size $P$, with $P$ large enough and rounding loss at most one in the mean. Use almost independence of degree $8s$ with $H=O(s\log s)$ large enough that the normalized moment error is below $2^{-5s}$. The bound of Lemma 2 with $\rho=\eta/4$, $\mu\ge T/2$ and $k=8s$ gives failure below $2^{-3s}$, including the moment error. The final count is within $\eta T$ of $T$ on success. This version gives exponentially high simultaneous probability before advice is fixed.

### Direct comparisons, with one seed per size

Suppose there are at most $2^s$ graph orbits of interest and the parameters meet the polynomial size conditions above. The two filters of Section 3 work simultaneously on these orbits by a union bound. Apply Lemma 3 to their distinct surviving **indexed image tuples**, independently of the first two filters. These sets depend only on the orbit. After the final test, certify the individual images and require one more least representative taking the first input to the second, modulo the proposed subgroup. For good advice this adds exactly one choice on every positive pair, regardless of labeling. On negatives the additional map cannot exist. Thus the count in (1) applies using just the number of orbits of the first input.

For graphs on $v$ vertices let $E=\binom v2$. The number of orbits is $(1+o(1))2^E/v!$. Indeed the orbit-counting average has identity contribution $2^E/v!$. A permutation moving $j$ vertices moves at least $j(v-j)+\binom j2-j/2$ unordered pairs, since among the pairs entirely in its support only transpositions can give fixed pairs. Each moved orbit loses at least half its size in free bits. Thus the ratio of all remaining contributions to the identity term is bounded by

$$
\sum_{j=2}^v v^j 2^{-j(v-2)/4}=o(1).
$$

Take $s=\lceil\log(2^{E+1}/v!)\rceil$ for large $v$. This proves the last assertion of Theorem 1. More generally the cost is $O(s\log(s+2)+v\log(v+2))$ for any suitable orbit bound $2^s$, with ambiguity $O(s)$. For nonisomorphism on such a family one can use the three stabilizer orders, indexing the final sets by pairs of orbits. To keep these sets independent of labeling, carry out the tree filters on the tuples of indexed images alone. At true orders, the tables and least representatives are uniquely determined for each labeling, so the same analysis works with $2s$ in place of $s$.

### Actions without canonical coset representatives

Here is a more general version with a precise additional hypothesis. The group has unique polynomial-length element encodings and efficient validity and action tests, and $|G|$ is computable. Suppose a polynomial-time check of a self-comparison record at $z$ can return only positive divisors of $h=|G_z|$. At the true value $h$ require the following structure.

* All full records agree on a common header, which may include additional answers. All its auxiliary verification data outside the fibers have exactly one legal encoding, possibly via polynomial-time unambiguous computation. A proposed header need not certify fullness by itself.
* Conditional on that header, the full records are exactly a Cartesian product of polynomially many finite nonempty sets of words. Their individual sizes $D_j$ are supplied in or computed from the header and are correct at full order. A deterministic check on complete words verifies the record. It need not enumerate the word sets.

Take $R$ to bound both $\log|G|$ and the **largest individual** $\log D_j$ over genuine requests. In particular a single fiber of known size works. The empty product is one. No assumption about canonical witnesses for transport between different points is needed.

**Theorem 4.** On a list of at most $2^s$ original input records, with polynomially many adaptive requests for stabilizer orders, the simulation and relative counting conclusions of Section 4, including correct additional answers in the header, hold with advice $O(R+s\log(s+2))$. This statement assumes the preceding self-comparison hypothesis. For a decision using orders, the deterministic procedure for obtaining the answer from them must also be supplied.

**Proof.** Use the first two filters of Section 3 unchanged. Each surviving image is now certified by a raw group element. Since improper orders were excluded at the image level, only correct orders need multiplicity control. At a genuine query, there are $P(1\pm O(s\delta))$ surviving image tuples, and each tuple has one fiber of size $h$ for each of its $m$ positions, as well as the self-record fibers of sizes $D_j$. For a fiber of predicted size $f$ augment its entries by an index in $[P]$ and apply Lemma 2 at nominal size $Pf$, using the proposed header to obtain $f$. On the correct transcript each resulting fiber size is $P(1\pm\delta)$. An independent shared seed for this step works by a union bound. Conditional on the image filters only polynomially many fibers per genuine request are relevant.

For each image tuple separately combine all these fibers by the tree of Section 4. With $w$ a polynomial bound on the number of fibers including the $m$ group positions, the result has size $P(1\pm O(w\delta))$ per tuple. Since the tuple itself is part of the word, the union over tuples has size $P^2(1\pm O(w\delta))$. One more filter at nominal size $P^2$ returns $P(1\pm O(w\delta))$ words. Increase $A$ to absorb $w$ when applying the transcript tree. A record whose header is correct but whose fiber word fails the record test is rejected in every case. The common header need be checked just once. Different tree heights use independent seeds. At any height the number of sets tested across all inputs is bounded by $2^s$ times a polynomial in $s$, and the sets are fixed conditional on earlier heights. The same union bounds, transcript tree and final filter therefore apply. The extra cost for the long fibers is $O(R+s\log(s+2))$ just once. $\square$

**Tensor interface.** In the [order count by normalizers](Orders.md), at a true order $h$ the prime decomposition is uniquely determined. Separate the records by prime. For each prime the independently chosen subgroup code and normalizing element form a single fiber of size $h$, including all unique verification data specific to that choice. For an exchange query with two true orders $a,b$ and answer bit $e$, use the two lists of fibers of sizes $a$ and $b$ and, if $e=1$, a transporter fiber of size $a$. At the true exchange order $2^e ab$ all three values are forced. The unique common data include any shared prime factorizations. Thus the logarithm of the ambient exchange group order already bounds every individual fiber logarithm. This application uses the subgroup coding input specified in that chapter. The argument below for known orders is independent of it.

### Unconditional consequences on specified tensor strata

For a group action with known **exact** stabilizer orders for the two points, unequal orders settle nonisomorphism. At equal order $h$, use the stabilizer in the action on ordered pairs under the two-copy wreath product. Its order is either $h^2$ or $2h^2$. Use a record for $h^2$ with one dummy word, and a record for $2h^2$ for each actual transporter between the two points. On nonisomorphic pairs exactly one record attains the true order. On isomorphic pairs exactly $h$ do. These are valid self records for Theorem 4, with $h$ part of the supplied instance. This needs no subgroup algorithms in the ambient group.

In particular ordinary and special-linear tensor comparisons and their complements, of any fixed order over explicit finite fields, have the above **actual path** bounds on known-order promises. This includes the promise that both stabilizers are the scalar kernel. In the ordinary case its size is $(q-1)^{d-1}$ for order $d$. In the special-linear case it is the size of the kernel of multiplication from the product of the subgroups of roots of unity of respective orders $g_i=\gcd(n_i,q-1)$, hence $\prod_i g_i/\operatorname{lcm}_i g_i$ by cyclicity. That only scalar tuples act trivially on the full tensor space follows by testing all nonzero simple tensors, which forces each factor to preserve every line, and the multipliers to have product one. The ambient orders are products of $\prod_{j=0}^{n_i-1}(q^{n_i}-q^j)$, divided by $(q-1)^d$ for the special-linear action. For input length $N$ one can use $s=N$ and

$$
R=O\!\left(1+\left(\sum_i n_i^2\right)\log q\right).
$$

This works for rectangular formats without requiring $\sum_i n_i^2=O(\prod_i n_i)$. If only $\lfloor\log h\rfloor=k$ for the source is promised, positive comparison alone has the same asymptotic $O(s)$ ambiguity and advice bounds. Filter the actual transporters, augmented by $[P]$, at nominal size $P2^k$. On positives the resulting size lies between $0.9P$ and $2.1P$ with high probability. A final dyadic hash with probability approximately $2^{12}s/P$ gives $O(s)$ words and at least one simultaneously by the moment proof of Lemma 2, taking degree $8s$, relative tolerance $1/2$ and $H$ sufficiently large of order $s\log s$. On negatives there are no transporters.

Here and throughout, a bound expressed using a format is for that family or for any prescribed upper envelope at each length. For one advice sequence covering many formats of the same length take the maximum $R$ there. A known-order promise can use supplied order fields or orders computable from the parameters. The assertion for mixed arbitrary linear actions in Theorem 4 retains its hypothesis.

## 5. What can be sharp for universal targets

There is a different quantifier order in the following question. A family of targets $T\subseteq U$ must be fixed before a partition of a universe of size $MK$ into $M$ blocks of size $K$ is specified. **Every** such partition must admit a target meeting each block between one and $B$ times. Write $a_*$ for the minimum ceiling of the binary logarithm of the family size. This measures index bits, with no charge for describing the family or computing membership in a target.

**Theorem 5.** Let $M\ge2$, $b=B+1\ge2$ and $K\ge2b^2$. Then

$$
a_*=\Theta\!\left(\log(MK)+ M\,b^{-1/(2e)}e^{-b/e}\right).
\tag{3}
$$

The same index estimate holds if the count in each block is the sum of counts for a positive number of targets or the product of counts for a positive number of targets, allowing one target as a special case.

**Probability estimate.** For one block and a Bernoulli target of inclusion probability $p=\lambda_b/K$, the failure probability is at most $C_1\tau_b$ with an absolute constant. The calculation is the independent case of Lemma 3, now using $b^2/K\le1/2$ and adjusting constants for bounded $b$. The success probability is at least $\exp(-C_2\tau_b)$, by increasing the constant if needed for small $b$. Indeed for bounded $b$ the probability of exactly one hit is bounded below uniformly by a positive constant. Here and below $\tau_b=b^{-1/(2e)}e^{-b/e}$.

For the reverse estimate, consider a fixed target and expose a uniform ordered partition one block at a time. While $J\ge b^2$ blocks remain, conditional on every past exposure the failure probability for the next block is at least $c\tau_b$. To see this, let $m$ be the remaining number of targets among $JK$ positions. The number of hits on the next block is hypergeometric and stochastically increasing with $m$, by adding targets.

It suffices to treat $m_0=\lceil\lambda_b J\rceil$ and bound both the zero mass and the mass at $b$ from below there. Use the former when $m\le m_0$ and the latter as a lower bound on the upper tail when $m\ge m_0$. Write $u=m_0/J=\lambda_b+O(1/J)$. The zero mass is

$$
p_0=\prod_{i=0}^{K-1}\left(1-\frac{m_0}{JK-i}\right)
\ge \exp(-u-O(u/J+u^2/K))\ge c_1 e^{-\lambda_b}.
$$

For the first inequality the sum of the fractions lies between $u$ and $uJ/(J-1)$, and the sum of squares is $O(u^2/K)$. The fractions are uniformly bounded away from one. For the mass $p_b$ the ratio is

$$
\frac{p_b}{p_0}
=\frac{(m_0)_b (K)_b}
{b!\prod_{i=1}^b(JK-m_0-K+i)}
\ \ge\ c_2\frac{u^b}{b!}\ \ge\ c_3.
$$

Here $(t)_b=t(t-1)\cdots(t-b+1)$. Both $K$ and $m_0$ are at least of order $b^2$, with $m_0\ge b$ for the stated range. Thus the falling factorials lose only a bounded factor by taking logarithms, and the last step follows by Stirling as in Lemma 3. This proves the conditional estimate.

**Lower bound.** If $M\ge2b^2$, the first $\lfloor M/2\rfloor$ exposures alone bound a fixed target's success probability by $\exp(-c_4M\tau_b)$. A union bound yields $a_*\ge c_5 M\tau_b$. If $M<2b^2$, the latter quantity is bounded by an absolute constant and $a_*\ge1$ suffices.

There are two further elementary costs. A family of fewer than $M$ targets can be defeated by dedicating one disjoint block to each target, entirely inside it or entirely outside it, possible while at least $2K$ points remain. Also, a useful target has size at most $MB$. The union of the useful targets must omit fewer than $K$ points, or an omitted block defeats all of them. Thus the family size is at least $(M-1)K/(MB)$. Together these bounds imply $a_*=\Omega(\log(MK))$ since $B<\sqrt K$.

**Upper bound.** For a fixed partition, independence across blocks gives success probability at least $\exp(-C_2M\tau_b)$. Choose independently

$$
\left\lceil e^{C_2M\tau_b}\big(1+MK\ln M\big)\right\rceil
$$

targets. The probability of missing even one partition is below one by the union bound over at most $M^{MK}$ ordered partitions. Taking the logarithm proves (3). For the sum variant take the union of the targets for each index. For the product take the first target. Each replacement preserves success with the same bound. Conversely a single target is allowed in both variants. $\square$

When $M/a$ grows, the lower term in (3) gives

$$
B\ge e\ln(M/a)-\tfrac12\ln\ln(M/a)-O(1).
$$

For $a$ at least a sufficiently large constant times $\log(MK)$, the upper term gives the matching expression up to $O(1)$ in the regime $K\ge2(B+1)^2$ for the resulting choice. This follows by substitution since the logarithm of $1/\tau_b$ is $b/e+(\ln b)/(2e)$.

A graph action gives one particular partition. Even a very large number of equal-size orbits does not force the universal quantifier. For a fixed partition an unrestricted target may simply contain one representative per block. For a concrete efficiently testable example, the translations on the second coordinate of $[M]\times\mathbb Z/K$ have $M$ orbits and the test “second coordinate zero” always picks exactly one member. Theorem 5 gives **no** lower bound on GI ambiguity or on advice in ordinary complexity classes. Conversely a uniformly random target is generally expensive to describe. The proof of (3) by random families does not itself give a verifier with short advice.

## 6. Efficient membership in a universal target

One can repair bad blocks without knowing a block identifier on input. Here is an explicit counterpart of (3). It also explains how an exception list can remain a **single** target on the original universe.

**Theorem 6.** Keep the hypotheses of Theorem 5, put $s=\lceil\log M\rceil+2$, and suppose $\log K$ is polynomially bounded in $s$. Identify the universe with $[MK]$. There is a target family with a uniform membership test using

$$
O\big(\log K+s\log(s+2)+b M\tau_b\big)
\tag{4}
$$

index bits. The test takes polynomial time in $s$ with random access to the index. In the polynomial-advice regime ordinary sequential access also suffices. This gives matching orders of index length for constant multiplicity. At multiplicity (1) it uses $O(\log K+s\log(s+2))$ bits.

**Proof.** It suffices to treat $2\le b\le 4s$ since larger budgets can be met using $b=\lfloor4s\rfloor$ with $b M\tau_b=O(1)$ at that choice. Finite small cases can be absorbed by changing constants.

First find a common filtered domain $V$. If $K<P$ take the full domain and $P_0=K$. Otherwise apply Lemma 2 with $\delta=s^{-4}$ and $D=K$ to every block, taking $P_0=P$. Some seed works for all blocks, so each retained size is within relative error $s^{-4}$ of $P_0$. Fix this seed. We can use $O(s)$-bit keys on $V$ injectively. Indeed $|V|\le2MP$ and a polynomial fingerprint as in Section 1 with $O(s)$ seed and output bits separates the entire set with positive probability, since the original key length is polynomial in $s$. Always check membership in $V$ before using such a key.

Next select an initial target $T_0\subseteq V$ by the final filter of Section 2 at probability $\lambda_b/P_0$ up to a sufficiently small absolute rounding error, say at most $s^{-4}/P_0$. For each block, writing $X$ for its count,

$$
\Pr(X=0)+\mathbb E[(X-B)_+]=O(\tau_b).
\tag{5}
$$

Here are details for the wider range of $b$. In the independent model the mean is $\lambda_b+O(1)$, $P_0\ge 2b^2$ and the upper tail above $b$ has geometrically decreasing masses for large $b$, as in Lemma 3. Thus even its excess expectation is $O(\tau_b)$. For bounded $b$ use the bounded mean. Transfer the estimate by the identity

$$
\mathbb E[(X-B)_+]=\mathbb E X-B+\sum_{j=0}^{B-1}(B-j)\Pr(X=j).
$$

The same degree $16b$ truncation in Lemma 3 works, since multiplying the exponentially small truncation bound by $b$ still gives $o(\tau_b)$ for growing $b$. The seed length is $O(s\log(s+2))$ since $P_0$ is polynomial in $s$. For bounded $b$ the marginal estimate on the mean suffices. This proves (5).

Choose one seed with the total number of empty blocks plus the total excess bounded by $C_0 M\tau_b$ for an absolute constant $C_0$. In particular $|T_0|=O(Mb)$. We need only delete the excess elements and add one element per empty block. For $b\ge s$ use a sorted list of the changed keys, costing $O(b M\tau_b)$ bits. Membership in the original partition is never queried. For $b<s$, $M\tau_b$ is exponentially large in $s$, so a polynomial additive cost is harmless. The next construction avoids spending $s$ bits per correction.

**Subset storage.** For a given set $W$ of $t$ distinct $O(s)$-bit keys, an arbitrary $r$-element subset $D$ has a dictionary correct on $W$ with cost

$$
O\big(r(1+\log(t/r))+s^2\big).
$$

The empty subset needs only a flag. Hash into a power-of-two array with between $4r$ and $8r$ entries and set the bits at the images of $D$. A pairwise independent hash with $O(s)$ seed bits suffices, by affine hashing over a binary field and taking a prefix. A fixed outside key has false-positive probability at most $1/4$. Use $\lceil\log(t/r)\rceil+1$ independent arrays and accept provisionally on agreement of all. Some choice leaves at most $r/4$ false positives. To remove them, recursively store the false positives among the provisionally accepted keys, negating that recursive answer there. After the first step one array per level suffices. If $r_i$ is the number required at level $i$, the candidates outside the required set at the next level number exactly $r_i$, so $r_{i+2}\le r_i/4$ is attainable. Thus all further array lengths sum to $O(r)$, and the seed and addressing information costs $O(s^2)$ over $O(s)$ levels. This proves the claim, including polynomial membership time with random access.

Use such a dictionary for deletions within $T_0$. To supply additions, consider the remaining empty blocks. At each step choose a backup set $T_i\subseteq V$ of size at most $C_1 M$ meeting a fixed positive fraction of the remaining blocks. To see existence use pairwise independent hashing on keys at a dyadic probability between $1/(2P_0)$ and $1/P_0$. Each retained block has hit count with mean bounded above and below by positive constants and second moment at most the mean plus its square. Cauchy–Schwarz gives a constant lower bound $c$ on meeting that block. The expected size is at most $2M$. The probability of size exceeding $C_1M$ is at most $2/C_1<c/2$ for large $C_1$. Removing these choices still leaves expected coverage of at least a $c/2$ fraction, counting discarded choices as zero. Fix a successful choice, select one point from each newly covered block and store these points as a subset of $T_i$. After $O(s)$ steps all blocks are covered.

To evaluate the resulting single target, retain points of $T_0$ outside the deletion dictionary and include points of each $T_i$ in its addition dictionary. Call a dictionary only inside its own key set. Each change involves an individual point. At stage $i\ge1$ the number of changes is at most $C_0 M\tau_b(1-c/2)^{i-1}$. Summing the dictionary bounds gives

$$
O\big(M\tau_b(1+\log(b/\tau_b))+s^3\big)=O(bM\tau_b)
$$

in this range. Indeed $r\ln(e t/r)$ is increasing up to $t$, and substitution of the geometric upper bounds costs the sum of a geometric sequence times a linear function of the index. Constants can enlarge the common upper bound $t=O(Mb)$ to dominate the first geometric term. This completes (4). $\square$

The random-access qualification in this theorem concerns potentially exponential index lengths in the abstract partition problem. The graph and adaptive action verifiers above use polynomial-length advice throughout.

## 7. Short public randomness at inverse-polynomial error

For the simulation of Theorem 4 on a single $N$-bit input one can also dispense with advice, using only

$$
O\big(R+\log^2(N+2)\big)
$$

public random bits for the following guarantee. For any fixed $a>0$ the count of successful words, with their deterministic answers and output, has total variation distance at most $N^{-a}$ from a Poisson count of mean one with only correct answers and output. In particular, seeing exactly one successful word and the correct transcript has probability at least $e^{-1}-N^{-a}$. This version does not specify a law on transporter choices. See [the isolation argument](Isolation.md) for the stronger distributional requirements.

**Proof.** We detail the change of parameters because the polynomial bounds in Section 1 originally referred to $s$. Take $\delta=N^{-A}$, with $A$ large enough for the accumulated error of all trees to be $o(N^{-a-1})$. Choose $P$ a power of two between $N^C$ and $2N^C$ for sufficiently large fixed $C$ in terms of $A,a$. Use $s=\lceil c\log(N+2)\rceil$, with $c$ a sufficiently large constant chosen **after** $C$ and the polynomial clocks.

Lemma 2 applies with its error tolerance $\rho$ in the moment argument replaced by $N^{-A-3}$. In that proof the logarithmic population parameter $\log P+h_{j+1}$ is at least $C\log N$, so the stated exponential estimate on the normalized moment still holds with $k=O(s)$ and this new tolerance for large $N$. Fingerprinting costs an extra $O(\log N)$ bits since words have polynomial length in $N$. There are $O(\log N)$ stages and the sum of the seed costs is $O(R+\log^2(N+2))$. For nominal sizes polynomial in $N$ the one-stage variant costs only $O(\log N)$ bits. The failure probability is still at most $2^{-10s}$ per fixed test. Choose $c$ so that the number of proposed rounded scales, true requests, surviving image tuples on the good event, fiber tests and tree nodes to be considered in the union bounds is below $2^s$, and $P\le2^s$. This is possible since these counts grow only polynomially in $N$, with exponents independent of $c$. The bound $2P(0.6)^{64s}$ still excludes all incorrect orders at the first error. Consequently except with probability $o(N^{-a-1})$ the root consists of $F=P(1+o(N^{-a-1}))$ words, all correct.

Independently filter this root at probability $1/P$ using almost independence of degree $d=\lceil (a+4)\log(N+2)\rceil$ and error $2^{-H}$ for a sufficiently large $H=O(\log^2(N+2))$. Conditional on the root, the total variation distance of its filtered count from $\operatorname{Bin}(F,1/P)$ is $o(N^{-a-1})$. Indeed the total mass discrepancy below $d$ is bounded by the truncated inclusion-exclusion proof of Lemma 3 by

$$
2^{d+1}(F/P)^d/d!+2^{d+2} F^d 2^{-H}.
$$

The two upper tails are bounded by their $d$th binomial moments and satisfy the same asymptotic estimate. Finally the distance from the binomial law to $\operatorname{Poisson}(F/P)$ is $O(F/P^2)$ by coupling each Bernoulli variable to an independent Poisson variable of the same mean. The discrepancy per pair is $O(1/P^2)$ by expansion at zero. Adding an independent Poisson variable of mean $|1-F/P|$ to the smaller-mean law bounds the final distance to mean one by this difference. These errors sum to less than $N^{-a}$ for large $N$. Bounded lengths can use direct evaluation and a finite dyadic approximation to the Poisson law. $\square$
