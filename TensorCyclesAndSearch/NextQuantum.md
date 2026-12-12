# Quantum tensor isomorphism with polynomially many qubits

**Research draft.** We give a gate bound for finding the entire set of isomorphisms of a random three-tensor against an arbitrary target. The classical controller stores a list and reads it sequentially. The main algorithm needs no quantum random access memory.

## 1. Result

Let $k=\mathbb F_q$, and let $A,B$ be trilinear forms on three copies of $k^n$. Write
$$
 \mathcal I(A,B)=\{(f,g,h)\in\mathrm{GL}_n(k)^3:
            A(x,y,z)=B(fx,gy,hz)\ \text{for all }x,y,z\}.
$$
Write $A'\simeq A$ for equivalence under this action. Set $M=(q^n-1)/(q-1)$, the number of projective points in the first space. We use standard finite-field coordinates. In time and space bounds, $P$ denotes a polynomial in $n,\log q$ that may vary from line to line.

**Theorem 1.** For $1\le S\le M^{1/5}$ there is an algorithm listing $\mathcal I(A,B)$ with probability at least $2/3$ on **every** pair. Every triple it prints is genuine, even on failure. It uses $P$ qubits and $SP$ classical work bits, excluding streamed output. For uniform $A$ the total number $T$ of classical bit operations and elementary quantum gates satisfies
$$
   \mathbb E_A\max_{A'\simeq A,\,B}\mathbb E_{\rm alg}T(A',B)
       \ \le\ P\sqrt{M/S}.
   \tag{1}
$$
The bound holds uniformly for sufficiently large $n$, including growing $q$. Below any required absolute dimension cutoff use exhaustive search with streamed output. In particular $S=\lfloor M^{1/5}\rfloor$ gives $M^{2/5}P$ asymptotic work. A controller can build the circuit in stages using classical outcomes of measurements. Every sweep of the list incurs its full cost.

The exponents $2/5$ and $1/5$ come from [Chailloux, Naya-Plasencia and Schrottenloher's quantum collision search](https://eprint.iacr.org/2017/847.pdf). Here the functions being compared have substantial structure. We use provable properties of pointed tensor records and randomize a filter on their keys. We show why this works against any target, including when the isomorphisms have exceptional symmetries. We also account for the cost of handling every source on which the filter fails.

## 2. Inputs to the proof

We recall three results about uniform cubes. All probabilities in this section refer to the first input alone.

**Pointed records.** By [the empirical Gram law, §§1, 4–5](../ExactAverageTensorSearch/GramConsequences.md), there is a deterministic polynomial-time procedure giving each first-mode projective point either a rejection or a key with auxiliary data. Every isomorphism bijects accepted points and preserves their keys. For two accepted points with the same key the auxiliary data recover a triple $u=(f,g,h)$ carrying one point to the other. All triples realizing this match are exactly
$$
               K u,\qquad
 K=\{(aI,bI,(ab)^{-1}I):a,b\in k^\times\}.
 \tag{2}
$$
Indeed at a point $[x]$ the construction uses the space of slices normalized on the left by the inverse slice at $x$. It requires an injective pencil, a nonsingular trace Gram matrix and a canonical generating pair for the full matrix algebra. A conjugator carrying this pair to another is unique up to scalar, and choosing the image of $x$ on the target line gives the other scalar. This proves (2) even for a tensor with a large stabilizer. Equality of two cosets in (2) is tested by matrix proportionality and the product of the three proportionality constants.

**Typical sources.** Except with probability $q^{-n+O(1)}$, at least $\eta M$ points are accepted for some absolute $\eta>0$. Also, except with probability $q^{-\Omega(n^2)}$, the stabilizer equals $K$. Both statements are invariant under all changes of bases. Call a source satisfying both properties typical. Its accepted keys are pairwise distinct, since equal keys at distinct points would give an automorphism moving one of them.

**Exact completion.** We use just the last two stages of [exact average-time comparison, §§4–6](../ExactAverageTensorSearch/ExactAverage.md), with the [uniform field estimates](UniformSearch.md). They give a deterministic exact procedure requiring polynomial work space with streamed output. The first of those stages costs at most $P q^{n+o(n)}$ in every presentation. The additional cost of the last stage, charged only when the first finds no usable singular point, has mean at most $P q^{O(1)}$, even maximizing over presentations and targets. In particular the last stage can be charged unconditionally to this mean, regardless of how a call to exact completion was selected.

Here are details relevant to space and output. Search the singular paths in depth-first order, keeping only one successful source occurrence. Enumerate target occurrences in the same manner. Each match gives one triple by matching the ordered bases. To suppress repetitions print a triple only if the target occurrence is the precise transport of the fixed source data, including the path, chosen vector scalings and combination coefficients. This test is polynomial and each transporter determines one such occurrence. The last stage selects the minimizing source tuple with a running minimum, then streams the target tuples and solutions of the linear systems. Each triple determines unique target images and matrix entries. No list of previously printed triples is needed.

## 3. A filtered state

Round $S$ down to a power of two at a loss of at most a constant factor. Index the points by normalizing their first nonzero coordinate to one. Pad to a power of two $L$ with $M\le L<2M$, treating extra indices as rejected. Fix a uniformly random affine binary map $H$ from fixed-length key encodings to $2\log_2 S$ bits. A point passes the filter if it is accepted and $H$ sends its key to zero. Write $p$ for the fraction of the $L$ indices that pass on the source. For any isomorphic target this fraction is exactly the same for the same $H$.

For either tensor, let $U$ prepare the uniform state on $L$ indices and apply $j=\lfloor S/16\rfloor$ ordinary Grover steps for the filter. This uses $SP$ gates and $P$ qubits. In fact the record, hash and index computations are deterministic polynomial-size circuits. They can be run reversibly with scratch bits uncomputed at each step. Only Hadamards, reversible Boolean operations and sign changes are needed.

When $0<p\le 4/S^2$, each passing source point has amplitude of magnitude at least
$$
                   \frac{S}{32\sqrt L}.
                   \tag{3}
$$
For $S<16$ this follows directly from uniform preparation. Otherwise write $\sin^2\theta=p$, $0<\theta\le\pi/2$. The amplitude is $\sin((2j+1)\theta)/\sqrt{Lp}$. Since $\theta\le(\pi/2)\sqrt p$ and $2j+1\le S/8+1$, the angle stays below $\pi/2$. Now use $\sin t\ge2t/\pi$ on that interval, $\theta\ge\sqrt p$ and $2j+1\ge S/16$. The same estimate holds on an isomorphic target. It needs no lower bound on $p$ beyond positivity.

### Choosing the list

Perform up to $C\log(2M)$ independent trials, each with a new $H$. In each trial estimate $p$ by sampling $C' S^2\log(2M)$ uniform classical indices, rounded up. Reject the trial if the observed fraction exceeds $3/S^2$. For a sufficiently large absolute $C'$, except with probability at most $(2M)^{-5}$ per trial this test passes if $p\le2/S^2$ and rejects if $p>4/S^2$. This follows from multiplicative binomial tail bounds at the two endpoints and monotonicity. Thresholds exceeding one impose no extra test.

On passing this check, measure fresh preparations of $U$ on the source, retaining distinct passing points with their keys and recovery data. Stop at $S$ points or after $C''S\log(2M)$ preparations, rounded up. Discard incomplete lists. Keep the first full list, with its hash. If no trial succeeds, invoke exact completion.

The classical list costs $SP$ bits. Checking distinctness by linear scans, all measurements and all density tests together cost at most $S^2 P$ operations. There are two separate guarantees.

* **Every source.** With probability at least $1-1/30$, if a list is used then its true density is at most $4/S^2$. Apply the union bound over trials, increasing $C'$ if necessary. Positivity follows from the actual points stored.
* **Every typical source.** The probability of obtaining no list is at most $M^{-3}$ for large $n$. Indeed, for $m\ge\eta M$ distinct accepted keys the number passing has mean $m/S^2$ and variance at most $m/S^2$. The hash values on any two distinct binary strings are independent uniform, by the random linear part on their difference and the independent translation. Thus with probability tending uniformly to one the count is between half and twice its mean, since $M/S^2\ge M^{3/5}$. On this event $\eta/(4S^2)\le p\le 2/S^2$. The density check passes with high probability. By (3) each new preparation has constant probability of yielding a passing point, uniform among those passing. As $S^3/M=o(1)$, even after retaining fewer than $S$ points the conditional probability of a new one is bounded below by a positive absolute constant. A binomial lower-tail bound, or a union bound on the waiting time for each new point, gives a full list with probability at least $1/2$ per trial for large enough $C''$. Independent repetition gives the asserted bound.

## 4. Two searches for the entire transporter

First mark a target point if it passes the filter and matches any stored occurrence. Once a match has been obtained, recover one triple $u$ and perform a second search, now requiring a match giving a coset different from $Ku$. Recheck every measured candidate classically. If the first search fails, report the empty list. If only the second fails, print $Ku$. If both succeed, invoke exact completion.

Each marking circuit evaluates the target data once and sweeps through the stored classical list. For each entry reversibly test equality, recover and verify a triple if equal, and apply the coset condition when present. Increment a counter on success and uncompute that entry's scratch. Change sign for nonzero count and reverse the sweep. The count uses $O(\log(2S))$ qubits. The controller reads the entries in fixed order, then in reverse order, supplying classical constants to gates. This costs $SP$ operations and $P$ qubits with no memory addressed in superposition. Repeated occurrences of a key do not cancel.

Suppose a requested triple exists, meaning any isomorphism in the first search or one outside the specified coset in the second search. Its images of the $S$ stored points are distinct, pass the same filter and are marked by (2). On the good density event, applying $U$ on the target therefore puts probability at least
$$
                         w=S^3/(1024L)
$$
on marked points. If no requested triple exists, verification prevents any spurious match.

Use [amplitude amplification](https://arxiv.org/abs/quant-ph/0005055) with initial preparation $U$. Reflection about its output uses $U$, the sign change at zero, and $U^{-1}$. For unknown marked probability $v\ge w$, direct measurement suffices with constant probability when $v\ge1/4$. For smaller $v=\sin^2\phi$, choose a uniform number of amplification steps from $0$ through $J-1$, with $J$ a power of two of order $1/\sqrt w$ and a sufficiently large constant. Averaging $\sin^2((2i+1)\phi)$ gives a deviation from $1/2$ of at most $1/(2J|\sin 2\phi|)$ by the geometric sum. Trying both methods a constant number of times gives failure at most $1/30$ per search. The second search uses fresh measurements and the bound holds for every verified first result.

Consequently, outside the density and search errors, the output is complete on every pair. The two searches cost at most $SP\sqrt{L/S^3}=P\sqrt{M/S}$ up to constants. This dominates list construction since $S^5\le M$. Printing a single scalar coset costs $q^2 P$, also absorbed for sufficiently large $n$. On a typical source the second search can never find a different coset, by verification and the stabilizer property. Thus the probability of invoking exact completion on a typical source is at most $M^{-3}$ for every presentation and every target.

The contribution of the singular-point stage of exact completion to (1) is bounded by
$$
  P q^{n+o(n)}\left(q^{-n+O(1)}+M^{-3}\right)
               \le P q^{o(n)}.
$$
This is absorbed by $P M^{2/5}$ uniformly in $q$ for sufficiently large $n$. The last stage has the unconditional mean bound recalled in §2. This proves Theorem 1. $\square$

## 5. Faster lookup and classical sampling

**Theorem 2.** With the same input, output, error and expectation conventions there are also the following bounds.

| Model | Range | Mean work | Storage excluding output |
| --- | --- | --- | --- |
| Quantum with coherent reads of a classical table | $1\le S\le M^{1/3}$ | $P\sqrt{M/S}$ | $SP$ table bits and $P$ additional qubits |
| Randomized classical | $1\le S\le M^{1/2}$ | $PM/S$ | $SP$ bits |

The first model charges polynomial cost per coherently addressed word as in [the coherent-table algorithm](../ExactAverageTensorSearch/QuantumSearch.md). The second uses ordinary classical random access. At their endpoints the exponents of $M$ are $1/3$ and $1/2$, with polynomial overhead in both cases.

**Proof.** Omit the hash. Draw $O(S\log(2M))$ independent uniform padded source indices, retaining $S$ distinct accepted points if possible. Sort by point to remove repetitions and by key for lookup. The list takes $SP$ work and bits. On typical inputs the probability that a fresh index supplies a new accepted point before completion is at least $(\eta M-S)/L$, bounded away from zero for large $n$. As in §3, choose the implied constant so failure has probability at most $M^{-3}$. On failure use exact completion.

Use the two searches of §4 with ordinary acceptance in place of passing the filter. A target point is checked by binary search for its key in the sorted table, using just the first two stored occurrences of that key if available. In fact two distinct source points mapping to the same target point give distinct cosets in (2), since each coset induces a single permutation of projective points. At most one of these cosets can equal the excluded coset. Hence keeping two occurrences suffices even when many records agree.

Whenever a requested triple exists, at least $S$ target points are marked. In the coherent model the binary search and its reversal have polynomial cost, so §4 with uniform initial preparation and $w=S/L$ gives the quantum bound. In the classical model take $O(L/S)$ uniform samples in each search to make each failure probability at most $1/30$. Initialization is absorbed in both cases. The same argument as in §4 bounds the mean cost of exact completion, since its use on a typical source again requires failure to obtain the initial list. $\square$

All three algorithms also apply to a uniform $n$-dimensional matrix subspace of $M_n(k)$ against an arbitrary such subspace, allowing adversarial bases in both ambient spaces and in the subspace. Condition the random pencil on injectivity, an event of probability at least $1-q^{n-n^2}$. Its image is uniform by counting bases. Each left-right equivalence then determines a unique label map by injectivity. Concretely, writing $A(x),B(x)$ for matrices of slices from the second space to the dual of the third, the equality is $h^{-\mathsf T} A(x)=B(fx)g$. Dropping the label map after this conversion therefore lists precisely the left-right equivalences.

These are asymptotic average bounds for uniform sources. In particular neither theorem guarantees a comparable running time on each source, and the $2/5$ exponent in Theorem 1 still uses exponentially many classical bits at the fastest point of the tradeoff.
