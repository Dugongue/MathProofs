# Exact square-root tensor search in polynomial space with one fixed string per dimension

**Research draft.** Fix a finite field $k=\mathbb F_q$ and let $M=(q^n-1)/(q-1)$. Consider the following problems.

* Isomorphism of ordinary three-tensors of side $n$ under independent changes in the distinguished modes.
* Equivalence of homogeneous cubic polynomials, symmetric trilinear forms or alternating trilinear forms on $k^n$ under one change of variables. Polynomial equality means equality of coefficients.
* Left-right equivalence of $n$-dimensional subspaces of $M_n(k)$.

**Theorem.** There are strings $a_{n,q}$ of $O_q(n^3)$ bits, independent of the inputs, and a deterministic algorithm with this advice that lists **all** transporters exactly on **every** pair, without duplicates. The output is streamed. Working space is polynomial in $n$, and bit time satisfies
$$
   \mathbb E_A\max_{A'\simeq A,\ B}T(A',B;a_{n,q})
                   \le \sqrt M\,\operatorname{poly}_q(n).
   \tag{1}
$$
The source is uniform in the indicated space. The maximum permits arbitrary presentations and arbitrary targets. The same advice works simultaneously for the displayed problems. One can check whether a string meets sufficient conditions, and construct such a string deterministically, in polynomial space and $q^{O_q(n^3)}$ time. This preprocessing is excluded from (1).

A separate **uniform** algorithm, without advice, decides and returns a witness exactly on all pairs, using polynomial space. It satisfies the bound (1) in expected time over its coins when the maximum is restricted to **isomorphic** presentations. On those pairs it lists the entire transporter under the additional promise that every automorphism belongs to the known ineffective scalar subgroup. Its time bound for arbitrary negative targets can be much larger.

The first assertion removes all error by nonuniformity. The second removes all error for witness recovery by allowing a slower negative case. Neither gives the uniform all-target exact square-root bound with polynomial space.

## 1. Ingredients and a single bounded trial

We use the [polynomial-space walk and deterministic completion, §§1–4](../TensorSpaceAndWidth/LowSpaceSearch.md). We recall the properties needed to make the change of quantifiers precise. Work first with the tensor and form problems. At each of the $M$ projective points one can compute success or failure and, on success, a canonical key in polynomial time. Successful keys agree along every transporter. A matching pair yields verified maps, and all maps realizing that pointed match can be obtained in polynomial time. For ordinary tensors the point is taken in the first label space. A projective point is fixed by every scalar automorphism. The scalar subgroup consists of scalar triples with product one for ordinary tensors, and scalar maps with cube one for forms, with the zero object handled by completion. At any successful source these are exactly the scalar automorphisms.

Write $\rho(A)$ for the successful fraction and choose a sufficiently small fixed rational $\delta>0$ as in the cited proof. Except for an invariant event of probability $q^{-n+O_q(\log(n+1))}$ one has $\rho(A)\ge4\delta$ and only scalar automorphisms. The deterministic completion is exact with polynomial space. Its scan costs at most $q^{n+o(n)}$ per call, uniformly over presentations and targets. Its subsequent simultaneous endomorphism stage has negligible unconditional mean including the event of reaching it, even if completion is called on every pair. These are the density, stabilizer and exceptional-time estimates of §§3–4 there.

For each pair $(A,B)$ a trial computes the following outputs from one uniform seed.

1. An estimate of $\rho(A)$, accurate to $\delta$ with probability at least $1-\epsilon$.
2. A verified nonscalar automorphism of $A$, or no discovery. If $\rho(A)\ge\delta$ and such a map exists, discovery has probability at least $1-\epsilon$.
3. A verified transporter from $A$ to $B$, or no discovery. If $\rho(A)\ge\delta$ and $A\simeq B$, discovery has probability at least $1-\epsilon$.

Here $\epsilon$ can be any fixed positive constant. The cost on **every seed**, including unlucky ones, is $\sqrt M\,\operatorname{poly}_q(n)$ time and polynomial space. The estimate uses constantly many independent probes of a power-of-two padding with rescaling. The two discoveries use constantly many independent capped collision walks, from §§1–2 of the cited proof using the [Lyu–Zhu reachability estimates](https://arxiv.org/pdf/2210.07534#page=14). In the automorphism test use two copies of the source. A repeated key on different points gives a nonscalar map, and a key of multiplicity one forces every automorphism to fix the corresponding point. In the latter case the pointed list reveals any nonscalar automorphisms. This deals even with sources having many symmetries. All spurious hash matches are discarded by verification.

The trial uses $O_q(n^3)$ independent random bits. In detail, the padded walk length parameter $L$ is within a constant factor of $M$. All original keys, tagged private symbols and padding symbols can be encoded as distinct binary strings of one polynomial length $b(n)$, treating equal keys as the same symbol. For the preliminary compression, view the bits as coefficients of a polynomial and evaluate at a uniform element of a binary extension of size at least $b(n)L^4$. Choose the extension degree a power of two by rounding up. The root bound and a union bound over pairs give probability $O(L^{-2})$ of any accidental collision, using $O_q(n)$ bits for the evaluation point. This replaces the preliminary random matrix in the cited proof. Conditional on injectivity the list has the required alphabet size $L^{O_q(1)}$. Each of $O(\log L)$ walk levels now uses $O(\log L)$ independent coefficients over a binary extension of degree $O_q(\log L)$ for its limited-independence hash. Uniform starting positions and all padding probes use $O(\log L)$ bits each. Fixed rational thresholds, fixed caps and power-of-two sampling avoid any unbounded seed demand. We handle bounded dimensions by exhaustive search.

## 2. One advice string for every input pair

Already independent repetition a sufficiently large multiple of $n^3$ times gives polynomial advice by a union bound. We give the shorter, cubic-length version.

Pad the trial seed length to an even number $s=O_q(n^3)$. Use the graph on pairs modulo $2^{s/2}$ with the four moves
$$
 (x,y)\mapsto(x+2y,y),\quad (x+2y+1,y),\quad (x,y+2x),\quad (x,y+2x+1)
$$
and their inverses, counting multiplicities. By the [Margulis–Gabber–Galil spectral bound, Theorem 8.2](https://disco.ethz.ch/courses/fs11/seminar/paper/stephan-3.pdf#page=65), its normalized second eigenvalue is at most $5\sqrt2/8$. Make the transition lazy with holding probability one half, and take a fixed power so that the operator $P$ of this step differs from uniform averaging by at most $1/128$ in operator norm. Such a power exists by symmetry and laziness. It uses only constantly many bits, and the same norm bound holds for every positive power of $P$.

Fix an input pair. Call a trial bad if the estimate is inaccurate or a required discovery fails. The bad seed set has density at most $3\epsilon\le1/128$ by choice of $\epsilon$. For the projection $Q$ onto functions supported there we have
$$
                    \|QP^jQ\|\le 1/64\quad(j\ge1).
$$
Indeed uniform averaging compressed by $Q$ has norm equal to that density. Start from a uniform seed and make $R-1$ steps for odd $R$. At any $u$ specified times the probability of seeing only bad seeds is at most $(1/128)(1/64)^{u-1}$ by multiplying the compressed operators between the two indicator functions in the uniform inner product. Thus the probability of a bad majority is at most
$$
               2^R (1/64)^{(R-1)/2}\le 8\cdot 4^{-R}.
$$
There are at most $4q^{2n^3}$ ordered pairs over the tensor and form problems, including every presentation. Choose $R=O_q(n^3)$ large enough to make the union bound less than $q^{-n^3}$. The initial seed and step bits together have length $O_q(n^3)$. A single such string therefore supplies a good majority at every pair. No independence between different input pairs is assumed.

## 3. Exactness and mean time

Use the median estimate. Below $2\delta$ call deterministic completion. Otherwise $\rho(A)\ge\delta$, so if a nonscalar automorphism exists at least one trial finds it. On such a discovery call completion. If none is found, the known scalar subgroup is the full automorphism group. On an isomorphic pair some trial finds a verified transporter, and composition with the scalar subgroup gives the entire list. On a nonisomorphic pair no verified pair can be found. Keep only the first witness and stream its scalar translates. This procedure is exact on every pair for every string satisfying the simultaneous majority condition.

On the invariant event of density at least $4\delta$ and only scalar automorphisms, completion is never called. On the complement the scan costs in mean at most $q^{o(n)}$ by §1. The last stage has the same unconditional upper bound as there. All $R$ capped trials together fit (1), and the seed positions can be generated sequentially.

For matrix spaces take any injective pencil presentation and omit the unique induced label map in the output. A uniform pencil conditioned on injectivity has uniform image, with conditioning probability bounded away from zero. Thus (1) follows also for matrix spaces, with no additional advice.

To verify the sufficient condition enumerate all tensor and form pairs, count successful points by streaming them, and determine the two existence conditions by exhaustive enumeration of changes of basis. Replay the trials to test the majority property. This takes $q^{2n^3+O_q(n^2)}$ time and polynomial space for a given string. Enumerating all candidate strings in order and taking the first passing one costs $q^{O_q(n^3)}$ time and polynomial space. Alternatively, sampling and verifying strings until one passes has expected cost $q^{2n^3+O_q(n^2)}$, since the failure probability per sampled string is at most $q^{-n^3}$.

## 4. A uniform zero-error witness algorithm

Run $C_q n$ independent bounded cross-input trials, stopping on the first verified transporter. On failure use deterministic completion to decide and return one map if any exists. This is correct on every pair, whatever the random bits. On an isomorphic pair of density at least $\delta$ the chance of reaching completion is at most $q^{-3n}$ for large enough $C_q$. Sparse sources cost $q^{-n+O_q(\log(n+1))}$ in probability. Either event pays for the scan, and the last stage again has the unconditional bound of §1. Thus
$$
 \mathbb E_A \max_{A'\simeq A,\ B\simeq A}
              \mathbb E_{\rm coins} T(A',B)
         \le \sqrt M\,\operatorname{poly}_q(n).
$$
If the scalar-only promise is supplied, compose the witness with that group to obtain every transporter. With no promise, the algorithm makes no uniqueness assertion. A failed search does not certify inequivalence, which is why the negative case can require the full scan.

## 5. A uniform exact test for even projective automorphism order

There is a further conclusion for **ordinary** tensors and the corresponding matrix spaces. Write $\Gamma(A)$ for the automorphism group modulo its scalar subgroup. For nonzero tensors the subgroup consists of scalar triples with product one.

**Theorem.** There is a uniform randomized algorithm with zero error and polynomial working space that decides whether $|\Gamma(A)|$ is even. On every yes instance it also lists **all** automorphisms without duplicates. The same algorithm lists all automorphisms under the promise that $\Gamma(A)$ is trivial or has even order. Its cost satisfies
$$
 \mathbb E_A\max_{A'\simeq A}\mathbb E_{\rm coins} T(A')
                 \le \sqrt M\,\operatorname{poly}_q(n).
$$
Consequently on isomorphic pairs the witness algorithm of §4 can list the entire transporter under this larger promise, with the same mean and working space. Without the promise, an odd-order certificate alone cannot rule out odd-order symmetries.

### Detecting involutions with three point scans

Use the richer [pointed records with polynomial mean cost, §§1–2](../TensorIntrinsicSubspaces/Overhead.md) in each of the three orientations. At every covered point a fixed source occurrence, compared with all occurrences of that same point, yields every automorphism fixing the projective point. Let $d=\lfloor n/2\rfloor+1$. In each mode choose a uniform $d$-space of labels. One can generate a basis sequentially by rejecting dependent draws. Scan all projective points of each space by streaming. If a point is uncovered or a nonscalar automorphism is found, go to full listing below. Otherwise certify odd order.

Indeed if $\Gamma(A)$ has even order, it contains an involution. For a lift of this element its three matrices satisfy $F_i^2=a_i I$ with $a_1a_2a_3=1$. In odd characteristic at least one $a_i$ is a square, since the product of three nonsquares cannot be one. In that mode the operator is diagonalizable with at most two eigenvalues. In characteristic two each $a_i$ has a square root $b_i$ and $(F_i-b_iI)^2=0$. Either way some mode has a rational eigenspace of dimension at least $\lceil n/2\rceil$. Dualizing or taking inverses preserves this conclusion. The corresponding scanned subspace must meet this eigenspace nontrivially. If the point is covered the test discovers a nonscalar automorphism. Thus the odd verdict is always sound. The zero tensor can be handled separately by enumerating its group, with negligible contribution to the mean.

### Full listing in polynomial space

On a call to full listing, scan for one covered point of the first mode. If found, keep one fixed occurrence there. Compare it with all occurrences over the whole first mode, verifying maps and retaining the first local realization of each. A given map determines the target point, so a rescan of earlier occurrences there suffices for duplicate removal. This lists every automorphism. If no point is covered use the deterministic completion of §1 on the pair $(A,A)$. Count the maps as they are generated, then divide by the size of the scalar subgroup to compute the parity. If output is requested only for even order, run the full listing again after the count. On the stated promise a direct odd verdict allows output of just the scalar subgroup.

### Charging the exceptional calls

Let $F$ be the sum over the three modes of the numbers of uncovered projective points. Let $W$ be the sum of the weights at all their projective points, including the covered points. By the cited pointed proof $\mathbb E F\le\operatorname{poly}_q(n)$, $W\le q^{n+O_q(\sqrt n)}$ deterministically, and
$$
 \Pr[W>C_q q^n]\le q^{-3n/4}
 \tag{2}
$$
for some fixed $C_q$ and large $n$. For the stronger tail in (2), use the same degree moments in §2 of that proof. Each global corank moment average exceeds its constant threshold with probability $O_q(q^{-n})$ by pairwise independence. The global corank cap fails with probability at most $12q^{-3n}$. For invertible points use [the empirical hull law, Theorem 1](../ExactAverageTensorSearch/GramConsequences.md) at tolerance $q^{-n/10}$ instead of $q^{-n/4}$. The exceptional probability is $q^{-4n/5+O_q(\log n)}$ and the weighted error is at most $2q^{10\lceil2\sqrt n\rceil-n/10}$. The untruncated hull cap at every point is unnecessary for this global estimate, since the algorithm uses the capped weight. This gives (2) by a union bound over modes.

Each point test including local rescans costs at most a polynomial times its weight. Indeed at hull dimension $h$ within the cap there are at most $q^{2h}$ pairs in the large hull branch, with weight at least $q^{10h}$. At singular points the number of independent prefixes bounds both generation and each rescan up to polynomial factors, while its cube is charged in the weight. At a fixed source occurrence the recovery matrices are kept and never require regeneration of the source list. Thus the streamed full comparison costs at most $\operatorname{poly}_q(n) W$ when some first-mode point is covered.

A point is in its random subspace with probability $(q^d-1)/(q^n-1)$. The expected scan cost is bounded by this ratio times $\operatorname{poly}_q(n)\mathbb E W$. The probability of full listing is at most
$$
 \frac{q^d-1}{q^n-1}\mathbb E F + \Pr[\Gamma(A)\ne1]
             \le q^{-n/2}\operatorname{poly}_q(n)
$$
by the stabilizer estimate. On the good event of (2) this probability pays for full comparison. Its complement pays even for the maximum possible weight. Absence of all first-mode records has probability at most $\mathbb E F/M$, so also pays for the deterministic completion scan. The final endomorphism stage already has a negligible unconditional contribution. All charges are invariant under presentations, and choosing fresh uniform subspaces after the presentation is fixed preserves the displayed bounds under the maximum. This proves the theorem.

For matrix spaces condition on an injective pencil as in §3. Forgetting the uniquely determined label map identifies the automorphism groups and their scalar quotients. For isomorphic pairs, first recover one transporter by §4 and then compose with the source list. If the promise is absent, the parity algorithm still certifies exactly when even order holds and supplies the full list in that case. $\square$
