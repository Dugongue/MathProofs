# An exponential converse for the empirical memory of deletion codes

What must a **single successfully decoded word** look like? For the binary deletion channel, a finite family of substring counts detects every fixed rank budget near capacity, except on an event of exponentially small probability. The encoder can be nonstationary. The rank approximation can be chosen separately for every word. The constants work throughout any compact interval of interior deletion probabilities.

The first two results identify the exact rate available to codes with prescribed empirical laws. Only the rank application uses the external infinite-memory theorem.

## Empirical laws

Use base-two logarithms. Let $W_{d,m}$ independently delete each of $m$ bits with probability $d$ and return the surviving subsequence without positions. Write $I_d(p)$ for mutual information under an input distribution $p$ of the indicated length. Let $\mathcal S$ be the stationary binary laws with coordinatewise convergence on cylinders. Their coordinates are nonnegative numbers indexed by finite words satisfying

$$
\mu(\emptyset)=1,\qquad \sum_{b=0}^1\mu(bw)=\mu(w)=\sum_{b=0}^1\mu(wb).
$$

This is a compact metrizable space by closedness in a countable product of unit intervals. Write $\mu_m$ for the length-$m$ marginal. For a length-$n$ word $x$, let $\hat\mu_x$ be the law of its periodic extension with uniform random phase. Its coordinates are cyclic substring frequencies with exactly $n$ starting positions.

Define

$$
J_m(d,\mu)=I_d(\mu_m)/m,\quad
J(d,\mu)=\inf_{m\ge1}J_m(d,\mu),\quad
C(d)=\max_{\mu\in\mathcal S}J(d,\mu).
$$

Revealing a boundary between two input blocks can only increase information. The separated outputs are conditionally independent given the inputs and their joint entropy is at most the sum of their entropies. Thus $mJ_m$ is subadditive in $m$, giving $J_m\to J$. Each $J_m$ is jointly continuous by finite-alphabet entropy continuity. Thus $J$ is upper semicontinuous and the maximum is attained.

For $B_m(d)=\max_p I_d(p)$ over all length-$m$ distributions,

$$
\frac{B_m(d)-\log(m+1)}{m}\le C(d)\le B_m(d)/m. \tag{1}
$$

For the lower bound use independent maximizing blocks of length $m$ with uniform random phase. Condition on the phase in a long input interval. Given the separate traces, information is at least the number of full blocks times $B_m(d)$ by independence. Removing the component trace lengths costs at most $\log(m+1)$ per block including the two possible fragments. Removing the phase costs at most $\log m$ more. Divide by the interval length and pass to the limit. The upper bound follows by definition. Hence $C$ is continuous by uniform convergence. Its operational interpretation follows below.

## Theorem 1. Uniform exponential converse

Let $D=[a,b]\subset(0,1)$, let $F\subset D\times\mathcal S$ be closed and let $T$ be continuous on $D$. Suppose $J(d,\mu)<T(d)$ everywhere on $F$. There exist $\eta,c>0$ and $n_0$ such that for every $d\in D$, $n\ge n_0$ and every code with $M$ equiprobable messages and $\log M\ge n(T(d)-\eta)$,

$$
\Pr\{\text{correct decoding and }(d,\hat\mu_X)\in F\}\le 2^{-cn}. \tag{2}
$$

Here $X$ is the transmitted word. Randomized encoders and decoders are allowed without feedback. Independent common randomness may be fixed and then averaged.

**Proof.** The empty case is immediate. By compactness and upper semicontinuity choose $\eta>0$ with $J<T-6\eta$ on $F$. The sets $J_k<T-5\eta$ cover $F$. Take a finite subcover and a common multiple $m$ of its indices. Subadditivity gives

$$
J_m(d,\mu)<T(d)-5\eta\qquad ((d,\mu)\in F). \tag{3}
$$

Fix a word $x$ in the event. Put $p=(\hat\mu_x)_m$, $W=W_{d,m}$, and let $U$ be uniform on length-$m$ inputs. Use the auxiliary trace distribution

$$
Q=(1-\rho)pW+\rho UW,\qquad 0<\rho<1,\qquad -\log(1-\rho)\le m\eta.
$$

The average relative entropy in bits of $W(\cdot|u)$ against $Q$ over the $n$ cyclic blocks $u$ equals

$$
I_d(p)+D_{\rm KL}(pW\Vert Q)\le I_d(p)+m\eta.
$$

Discard wraparound starts, then group the remaining starts by residue modulo $m$. Divergences are nonnegative, so some residue has sum at most $n(J_m(d,\hat\mu_x)+\eta)$. Its disjoint blocks leave fewer than $2m$ boundary bits uncovered for $n\ge2m$.

Give the decoder the separate full-block traces and the uncovered bits in the clear. It can simulate the original decoder by independently deleting boundary bits and concatenating in order. Use the product reference with factor $Q$ on each block and independent fair bits on the boundaries. Under transmission of $x$, the log likelihood ratio $Z$ against this reference equals the boundary bit count plus a sum of independent terms. For $2m\le n\eta$, (3) gives $\mathbb E Z\le n(T(d)-3\eta)$. Every random term on its support belongs to

$$
[m\log\min(a,1-b),\ m+\log(1/\rho)].
$$

One compatible deletion pattern supplies the lower bound, and $Q$ includes the uniform component. For interval width $H$, Hoeffding's inequality with at most $n/m$ summands gives

$$
\Pr_x\{Z>n(T(d)-2\eta)\}\le\exp(-2nm\eta^2/H^2).
$$

On the complementary event the probability of decoding to message $i$ is bounded by $2^{n(T(d)-2\eta)}$ times the reference probability of decoding to $i$. The reference and simulated decoder are common to each group with fixed $p$ and residue. Their decoding probabilities sum to at most one over messages. For a stochastic encoder the conditional weight of words in each group for each message is at most one, so the same summation bound holds. There are at most $m(n+1)^{2^m}$ groups. Dividing by $M$ gives the bound

$$
\exp(-2nm\eta^2/H^2)+m(n+1)^{2^m}2^{-n\eta}.
$$

This implies (2). The residue may depend on the word because the summation charges every possible residue. $\square$

## Theorem 2. Exact rate at a prescribed empirical law

For fixed $d\in(0,1)$ and **every** $\mu\in\mathcal S$, the supremal asymptotic rate of reliable deterministic codes for which all codewords' cyclic frequencies approach $\mu$ uniformly over the codebook on each fixed cylinder is $J(d,\mu)$. Maximal error may be required to vanish. Ergodicity is unnecessary.

**Proof.** For $T>J(d,\mu)$, upper semicontinuity gives a closed neighborhood of $\mu$ on which $J<T$. Theorem 1 for a singleton interval rules out rate at least $T$ even on a subsequence with success bounded away from zero.

For achievability fix $0<R<J(d,\mu)$ and finitely many cylinder tolerances. Choose $m$ large enough that

$$
mR+\log(m+1)<s<I_d(\mu_m)
$$

for some $s$, and that the fraction of occurrences crossing block boundaries for each tested word is smaller than half its tolerance. Draw each codeword independently from $k=\lfloor n/m\rfloor$ independent $\mu_m$ blocks followed by a fixed zero suffix of length less than $m$. Use $\lfloor 2^{nR}\rfloor$ messages. For each tested word the internal frequencies concentrate by the law of large numbers applied to independent block counts. Every internal position has the target probability by stationarity. The boundary fraction is at most $(|w|-1)/m+O(m/n)$ for nonempty $w$. Thus a random word meets all tolerances with probability tending to one.

Try every split of the trace into $k$ pieces of length at most $m$ and a possible trailing trace of padded bits. Accept a candidate message if some split satisfies

$$
\sum_{j=1}^k\log\frac{W_{d,m}(y_j|x_j)}{(\mu_m W_{d,m})(y_j)}>ks,
$$

rejecting splits with zero denominator or numerator. Decode a unique accepted message. The true split passes with probability tending to one by independence and the mean information. For each wrong message and fixed split, condition on the trace. The likelihood product has expectation one for positive denominators, so its passing probability is at most $2^{-ks}$. The union bound is at most $2^{nR}(m+1)^{k+1}2^{-ks}\to0$. Select a code with vanishing sum of average error and fraction of atypical words. Expurgating atypical words and those with error above the square root of this sum leaves a fraction tending to one and vanishing maximal error.

Use increasingly many cylinders, decreasing tolerances, and rates increasing to $J(d,\mu)$ on successive sufficiently long ranges of lengths. When $J=0$ the frequency argument supplies one-message codes. Taking a maximizing law and applying Theorem 1 on all laws with $T>C(d)$ identifies $C(d)$ with operational capacity. $\square$

**Corollary for unknown deletion probability.** With a single encoder and decoder required to work at every $d\in[a,b]\subset(0,1)$ and the same prescribed empirical law, the exact rate is $J(b,\mu)$, even for maximal error uniform in $d$.

**Proof.** The converse follows by taking $d=b$. For a positive target rate below $J(b,\mu)$ choose $m,s$ at $b$ in the preceding construction. Each within-block likelihood ratio is independent of $d$. Indeed a trace $y$ has transition probability equal to the number of its embeddings in the input times $(1-d)^{|y|}d^{m-|y|}$, and the common factor cancels. The support is constant throughout the interval. Furthermore $I_d(\mu_m)\ge I_b(\mu_m)$ by independently deleting each survivor with probability $(b-d)/(1-d)$ and applying data processing.

For fixed $m$, the true split has independent bounded information densities on a finite support, with means uniformly greater than $s$. Hoeffding's inequality and the same wrong-message bound give exponentially small expected average error uniformly in $d$. On a grid of mesh at most $n^{-2}$ with $O(n^2)$ points, the expected sum of average errors still vanishes. Select and expurgate as before using the sum of grid errors per message and the fraction of atypical words. The remaining maximal error vanishes simultaneously at all grid points. Coupling each deletion decision to the same uniform random number at two probabilities gives a chance at most $n|d-d'|$ of any differing decision. Thus moving from the nearest grid point costs at most $1/n$ in error for each message with the same decoder. Diagonalization gives the desired rate, with the zero-rate case as before. $\square$

## Theorem 3. Exponential exclusion of approximate low rank

Fix $D$ as above, a raw binary marker $z$ (possibly empty), a mass floor $\tau>0$ and an integer $r\ge0$. There exist $N\ge1$, $\delta,\eta,c>0$ and $n_0$ with the following property. At every $d\in D$ and $n\ge n_0$, every code of rate at least $C(d)-\eta$ satisfies

$$
\Pr\{\text{correct},\ \hat\mu_X(z)\ge\tau,\quad
   \operatorname{dist}_\infty(H_N(\hat\mu_X),\mathcal R_r)\le\delta\}
\le 2^{-cn}, \tag{4}
$$

where $H_N(\mu)_{x,y}=\mu(xzy)$ for all $|x|,|y|\le N$ and $\mathcal R_r$ is the set of real matrices of rank at most $r$. Distance uses maximum absolute entry. No sign, size, normalization or common-factor restrictions are imposed. For $z$ empty take $\tau=1$.

**Proof.** The external input is the optimal-marker theorem in *Binary Deletion Channel Capacity: Sharp All-Rate Bounds, High-Deletion Limits, and Infinite Memory of Optimal Inputs*, anonymous manuscript, revision 58f8126baba668a02b5b0f0b219582420eab58aa, formal statement DeletionCapacity.Structural.marker_minors in Part1Theorem.lean. It asserts that every maximizing stationary law at an interior deletion probability has a nonzero marker minor of every order at each positive-mass marker.

The set of maximizing pairs with $\mu(z)\ge\tau$ is compact by upper semicontinuity of $J$ and continuity of $C$. At each such pair, a nonzero minor of size $r+1$ occurs in some $H_N$. The rank constraint is closed by determinants. Thus the distance is continuous and strictly positive there for that $N$. It is nondecreasing in $N$ by restriction. The increasing open sets where the distance exceeds $1/N$ therefore cover the compact set, so one $N$ suffices. Take $\delta=1/N$. The event's pair constraints define a closed set containing no maximizing pair. Theorem 1 with $T=C$ proves (4). $\square$

**Fixed windows.** For every $L,R\ge N$ consider the single rectangular table $P_{u,v}=\mu(uzv)$ with $|u|=L$, $|v|=R$. Sum rows ending with $x$ and columns beginning with $y$. The resulting entry is $\mu(xzy)$ by stationarity. These operations multiply by two fixed incidence matrices and preserve the rank upper bound. If $H_N$ has distance greater than $\delta$, every rank-$r$ replacement of $P$ must err by more than $\delta$ on one such rectangle. In particular, when $z$ is empty, its total variation distance to every rank-$r$ probability table exceeds $\delta$. The same event controls all $L,R$ simultaneously.

This also excludes approximation by any table $\operatorname{tr}(S_u E_v)$ with Hermitian $h$-dimensional states and effects when $h^2\le r$. The real dimension of Hermitian matrices is $h^2$ by counting diagonal entries and pairs of off-diagonal coordinates. Expanding the trace pairing in a real basis gives the required factorization. This conclusion concerns the empirical law at a random phase. It places no restriction on a generator told the phase for free.

**Effective constants.** For rational $a,b,\tau$, a terminating search can certify choices of $N,m,\delta,\eta$. Enumerate candidates with $m\ge2N+|z|$ and positive rational margins. Over $d\in D$ and length-$m$ laws $p$ with equal prefix and suffix marginals of length $m-1$, test that the marker and distance constraints of (4), read on marginals of $p$, imply

$$
I_d(p)/m+5\eta < \big(B_k(d)-\log(k+1)\big)/k
$$

for some common enumerated $k$. Each such $p$ extends to a stationary law by using length-$(m-1)$ words as states with the prescribed edge masses, choosing arbitrary consistent outgoing edges at zero-mass states. Therefore (3), enlargement of $m$ by multiples, a reduction of $\eta$ and (1) ensure a strict uniform margin for some candidate. The right side uses a maximum over a finite simplex and may be expressed by an existentially quantified law. Rank distance at most $\delta$ is also existential by closedness and finite-dimensional attainment.

For a rational polynomial test, approximate each entropy summand $-t\log t$ on $[0,1]$ by $t\sum_{j=1}^q(1-t)^j/(j\ln 2)$. The omitted tail is at most $1/((q+1)\ln 2)$ by geometric summation, including the zero endpoint by continuity. Enclose the constant coefficients and $\log(k+1)$ by rational intervals. The channel probabilities are polynomial in $d$. With outward errors the resulting sufficient inequality is decidable by quantifier elimination over the reals. Dovetail the precision with the candidates. The strict uniform margin guarantees eventual certification. The explicit estimate in Theorem 1 then yields an exponential bound. This gives a termination proof without a feasible runtime or numerical claim.

## Scope and attribution

The split decoder in Theorem 2 follows the proof of the Block bound lemma in the anonymous manuscript cited in Theorem 3. The operational and effective arguments above are written proofs. The companion Lean file proves the fixed-parameter stationary transfer from explicit compactness, minor and marginal hypotheses. It does not formalize the coding argument, compute the constants, or reverify the upstream infinite-rank theorem. No numerical capacity interval is sharpened.

The empirical-law question is related to Shamai and Verdú, *The Empirical Distribution of Good Codes*, and [Polyanskiy and Verdú, *Empirical Distribution of Good Channel Codes With Nonvanishing Error Probability*](https://arxiv.org/abs/1309.0141). The synchronization-channel setting goes back to Dobrushin, *Shannon's Theorems for Channels with Synchronization Errors* (1967). The all-minors formulation follows the finite-realization perspective of Berstel and Reutenauer, *Noncommutative Rational Series with Applications* (2011). These references supply context. The only specialized external theorem needed for (4) is identified in its proof.
