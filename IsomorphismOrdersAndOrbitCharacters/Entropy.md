# Two directions of entropy comparison from one stabilizer estimate

Let a finite group $G$ act on objects of polynomial encoding length. Assume polynomial-time action and a known group order of polynomial bit length. For entropy arguments it suffices to have polynomial-size, uniformly constructible sampling circuits arbitrarily close to uniform within inverse polynomial statistical distance, with polynomial cost in the desired inverse error. Put $a=|G_X|$, $b=|G_Y|$, and let $d$ be one if the two inputs are equivalent and zero otherwise. All logarithms below are binary. Promises are on the input pair, and supplied estimates are part of the promise unless calculated deterministically.

## A stabilizer that accounts for exchange

Let $W$ be the order of the stabilizer of $(X,Y)$ in the wreath product $G^2\rtimes S_2$ acting by independent moves and optional exchange. Then

$$
W=2^d ab.
$$

The kernel on the two positions has size $ab$ and a swap lifts precisely for equivalent objects. For connected graphs this is the order of the automorphism group of the disjoint union. For nonzero concise indecomposable tensors it is the ordinary stabilizer order of the direct sum by [direct-sum uniqueness](Tensor.md). For an SL action use the abstract wreath product. The determinant constraints for a full direct sum need not agree with separate constraints on its summands.

**Theorem.** Suppose a positive polynomial-bit rational $u$ satisfies

$$
|\log u-\log W|\le 1/2-\delta
$$

for a specified inverse-polynomial lower bound $\delta>0$ on the slack. Then *both* equivalence and inequivalence are in $\mathsf{NISZK}$ on this promise. Only this one estimate is needed. Equivalently a known interval $L\le W\le U$ suffices if $\log(U/L)\le1-2\delta$, using the midpoint in log coordinates. This includes exact knowledge of $W$.

**Proof.** Let $P$ output the ordered pair of independent uniform translates, one of each object. Let $M$ output one uniform translate of a fair random choice of the two, hiding the choice. Write $M^2$ for two independent samples. The orbits are equal or disjoint and the orbit sizes are $|G|/a$ and $|G|/b$. The entropy chain rule gives

$$
\begin{aligned}
H(P)&=2\log|G|-\log W+d,\\
H(M^2)&=2\log|G|-\log W+2-d .
\end{aligned}
$$

Indeed each mixture sample adds $1-d$ to the mean component entropy. Set $B=2\log|G|-\log u$. Relative to $B+1/2$, the first distribution has entropy higher by at least $\delta$ on equivalent pairs and lower by at least $\delta$ on inequivalent ones. Relative to $B+3/2$, the second has the opposite behavior. Both are therefore instances of the high-entropy side of the [Goldreich–Sahai–Vadhan entropy approximation characterization](https://people.seas.harvard.edu/~salil/research/niszk-abs.html) with the desired polarity. No complement closure is used.

Here are details for bounded fair-coin circuits and integer thresholds. If distributions on $m$-bit outputs differ by variation distance $\epsilon$, couple them with disagreement probability $\epsilon$ by first matching their common mass. Conditioning on disagreement gives either conditional entropy bounded by $h_2(\epsilon)+\epsilon m$, so the entropy difference obeys the same bound, with $h_2$ binary entropy. Choose the sampling precision to make this less than $\delta/4$, using the sum of individual errors for independent samples. Approximate the threshold within $\delta/4$ by rational arithmetic. For example, scale a positive rational to $[1,2)$ by powers of two and use the geometrically convergent series for $\ln x=2\sum_{j\ge0}((x-1)/(x+1))^{2j+1}/(2j+1)$, also for $\ln 2$. Take $\lceil8/\delta\rceil$ independent copies and round the scaled threshold to a nearest integer. Both margins exceed one. If needed append independent fair bits and deterministic padding to place the threshold in the interior of the output-length range, shifting the threshold by the number of fair bits. This proves the reductions. $\square$

If only $\log(ab)$ is known to error at most $1-\delta$, then $H(M^2)=2\log|G|-\log(ab)+2(1-d)$ still gives **inequivalence** in NISZK. This includes unequal known orders and an approximate geometric mean. The exact one-bit ideal gap for a single sample at equal known orders is the special case of this calculation. A sampler by itself need not provide the numerical threshold, and a uniquely certified estimate alone is not necessarily a deterministic circuit input.

## Unambiguous recovery on the same promise

Suppose an interval $L\le W\le U$ with $U<2L$ is supplied. For the symmetric group on graphs, and for the tensor actions under the condition below, both answers have unique polynomial certificates. In fact the two exact stabilizer orders and a transporter or failure are computable in $\mathsf{FUP}$. Under the inverse-polynomial slack of the theorem, **both directions** are thus in $\mathsf{UP}\cap\mathsf{coUP}\cap\mathsf{NISZK}\cap\mathsf{coNISZK}$.

Here is the general proof. Guess certified subgroups $A\le G_X,B'\le G_Y$ with uniquely prescribed descriptions for the full groups. For a positive certificate require a transporter in a prescribed normal form modulo $A$, and

$$
2|A||B'|\ge L .
$$

For a negative certificate require simply $|A||B'|\ge L$. On a positive input no negative certificate passes, since $ab=W/2<L$. On a negative input a transporter is impossible. In either correct branch any proper subgroup would cost a factor at least two and fail the threshold. Thus the full groups are forced, and a unique normal form for their transporter coset suffices. For graphs the canonical tables in [the counting argument](Classes.md) give exactly these descriptions for arbitrary subgroup sizes. The table can be checked against the group generated by its entries and membership of the entries in the stabilizer. Greedy point images give the unique least transporter.

The interval version applies to the logarithmic hypothesis above by rounding the logarithmic endpoints outward with error smaller than the available slack and then approximating their powers of two outward by binary rationals. Equivalently one may locate dyadic mantissas by bisection using the logarithm bounds above and stop within the rounding tolerance. Only polynomially many bits are needed.

### Matrix stabilizers with unrestricted defining-characteristic part

For ordinary or special-linear tensors over $\mathbb F_q$ of characteristic $p$, assume on each input object that the prime-to-$p$ part of the order of its full stabilizer modulo the scalar kernel $Z$ is polynomially bounded by a specified bound. This condition concerns the whole object and allows exponential $p$-parts. No estimator on any amplified input is required. For SL take equal mode dimensions $n$, so $Z$ consists of scalar tuples of product one with entries in $\mu_n$. For fixed tensor order its cardinality is $\gcd(n,q-1)^{r-1}$, and a sorted list of all its elements is uniquely certified by membership, distinctness and this size. For GL use the full scalar kernel of size $(q-1)^{r-1}$.

We detail a verification issue that arises because the separate orders are unknown. The flag and pivot constructions of [the tensor chapter](Tensor.md) describe a triangular $p$-subgroup $V$ with ordered reduced generators $v_1,\ldots,v_t$. Guess the ordered reduced list and check the flag, triangularity and pivot conditions there. To certify the **actual** order $p^t$ without an ambient order certificate, check from the end of the list that

* $v_i^p$ belongs to the subgroup of later generators,
* conjugation by $v_i$ sends each later generator into that subgroup.

Membership in an already checked tail uses digit clearing with its pivots. Inductively the tail is normalized, by finiteness, and adjoining $v_i$ increases its order by exactly $p$ by the pivot digit and the power test. The products of successive powers with exponents from zero to $p-1$ are a complete normal form, so digit clearing is valid at the next step. The canonical list of any actual triangular subgroup passes, because the later pivots generate the subgroup vanishing through that pivot and the digit map is additive on the preceding subgroup.

Guess a sorted list of $b_0$ distinct reduced representatives $g_j$ of sets $g_j ZV$, with $p\nmid b_0$ and $b_0$ within the bound. Require that the identity coset occurs and that every $g_j$ and $v_i$ stabilizes the object in the specified action. Use the reduction in the tensor chapter for GL. For SL take the least of the unitriangular reductions after each of the explicitly listed scalars, omitting the unrestricted scalar normalization. Check that left multiplication by each $g_j$ and $v_i$ sends every listed representative into the union, using reduction. This proves that the union is exactly the subgroup generated together with $Z$. Indeed it contains the identity, is closed under left multiplication by the generators (the scalars are central), and lies in the generated subgroup. Its order is $b_0|Z|p^t$, so $V$ is Sylow in this subgroup.

Require the least reduced Sylow list among the conjugates by the representatives, as in the tensor chapter. Every conjugate occurs since $ZV$ normalizes $V$. Thus for a given full stabilizer the description is unique. Finally on a positive input verify a sorted list of $b_0$ distinct reduced transporters modulo the source $ZV$, using the same reduction. Once the orders force the full stabilizers this is the complete list, proving uniqueness. Return its first element. This proves the claim.

### Consequences for batching and rigidity

The theorem of [Keret, Rothblum and Vasudevan](https://eccc.weizmann.ac.il/report/2024/101/) now gives doubly efficient interactive statistical zero-knowledge batch verification **unconditionally on these interval promises**, separately for equivalence and inequivalence. For $k$ inputs of length $n$ the communication is polynomial in $n,\log k$, and the honest prover takes polynomial time in $n,k$ given the unique certificates. This application uses the same direction of the promise problem in both UP and NISZK.

For rigidity alone the situation differs. If the number of transporters on positive inputs is a known polynomially bounded integer, guessing the entire sorted list proves UP. This settles rigid SL tensors for every explicit finite field without a deterministic roots-of-unity algorithm. For ordinary tensors use instead one representative per scalar orbit, setting the first nonzero entry in each of the first $r-1$ matrices to one. This gives UP whenever the number of normalized transporters on positives is known and polynomially bounded, including rigidity. The same list argument applies to graphs. Known individual orders supply the inequivalence entropy reduction, but in general neither the swap order interval nor a UP verifier for inequivalence follows from those individual orders.

## Perfect simulation for equivalence

We use perfect zero knowledge with expected polynomial-time simulation against arbitrary polynomial-time verifiers. In the bounded-time convention allowing a distinguished simulator failure with exact conditional output, truncate independent simulation attempts and declare failure if necessary. Truncation alone without that convention gives statistical closeness.

For the symmetric group, GL and SL there is exact expected polynomial-time uniform sampling. Use successive uniform choices without replacement for permutations and successive uniform columns outside the current span for GL. Each column succeeds with probability at least $1/2$. Correct the first column by the inverse determinant for SL, a map with equally sized fibers. Finite integer choices use rejection of out-of-range binary strings. Thus fixed polynomial caps with negligible error give the entropy circuits above. Exact simulation may instead use the uncapped samplers.

For equivalent objects the prover commits to a uniform orbit element $Y'$ by a random translate of the first input, then on challenge $i\in\{0,1\}$ gives a uniformly random transporter from input $i$ to $Y'$. A fixed isomorphism suffices to convert the original random translating element into the other response by composition. The verifier checks the action equation. For inequivalent inputs at most one challenge can be answered, so independent sequential repetitions reduce soundness exponentially.

Fix the verifier tape and prior state. Guess a fair challenge, generate a uniform group element as the proposed answer and form the commitment by its action on the guessed input. Run the verifier from that state. Retain the trial precisely when the guess is right, treating a malformed challenge or termination as a fixed default challenge and following the protocol's abort rule in that event. On equivalent inputs the commitment distribution is independent of the guess. Thus retention has probability exactly one half conditional on each commitment, and the conditional answer is uniform in the correct transporter coset. Repeating from the saved state until retention simulates each round exactly, also for auxiliary input and adaptive verifiers. This is the orbit version of the [Goldreich–Micali–Wigderson graph protocol](https://doi.org/10.1145/116825.116852). It applies globally for equivalence, independent of the entropy and unambiguity promises.
