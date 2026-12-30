# Exact computational degrees of stationary entropy minimizers

A schedule is a set of sites in $\mathbb Z$. A stationary binary law **matches** a family of schedules if on each member separately the selected bits are independent and fair. Use base-two entropy. A degree computes a law if it can approximate its cylinder probabilities uniformly to any specified precision. Saying a law has **exact degree** $\mathbf a$ means this is possible with $\mathbf a$ and every oracle giving such approximations computes $\mathbf a$.

**Theorem A.** For each computable real $0\le d<1$ and each total lower semicomputable $g: \mathbb N\to\mathbb N$ there is an infinite computable schedule in the positive integers, of ordinary density zero and polynomial word complexity, with the following properties.

* The minimum entropy rate of matching stationary laws is $d$.
* A degree computes a minimizing law precisely when it computes a total function bounding $g$ pointwise. Every such degree occurs **exactly**, even for an ergodic minimizer whose support has topological entropy $d$.
* Every computable real $h\in(d,1)$ is attained by a computable ergodic matching law whose support has topological entropy $h$.

In particular, take $d=0$ and let $g(j)$ be zero if program $j$ never halts on empty input, otherwise its halting time. One computable schedule then forces **every** entropy minimizer to compute the halting set, even though computable laws match it at arbitrarily small positive entropies. The same construction realizes the upper cone of any computably enumerable degree, by using entry times in an enumeration. All the schedules in this theorem together have polynomial word complexity.

The proof combines the nested binary subspaces of *Independent bits on sparse schedules* with the independent child blocks of *Independent readings at minimum entropy*. The new ingredients are an exact oracle criterion, a way to encode information into affine choices without changing the rate, and schedules realizing arbitrary domination requirements. All construction details follow.

## 1. The full criterion

Let $\mathcal W_n$ be all indicator words of length $n$ from translated windows of a nonempty schedule family, and $a_n$ their maximum weight (number of selected sites). Assume a computable finite list $\mathcal E_n$ contains $\mathcal W_n$ and $\log|\mathcal E_n|=o(n)$. No effective convergence or decidability of the actual word language is required. Put
$$
                     d=\lim_n a_n/n=\inf_n a_n/n
$$
by subadditivity. A matched law has block entropy $H_n\ge a_n$, hence rate at least $d$.

**Theorem B.** For $0\le h<1$, an oracle computes a matching stationary law of rate $h$ if and only if it computes rationals $u_n$ satisfying
$$
                   u_n\ge\max(h,a_n/n),\qquad u_n\longrightarrow h .
$$
When feasible, the law may have the exact degree of that oracle, be ergodic, and have support of topological entropy $h$. Without computability constraints all rates from $d$ through one are attainable with the last two properties. At one the only law is the fair Bernoulli product, since every block entropy must be maximal.

Necessity follows by approximating $H_n/n$ from above within $1/n$ by rationals, using continuity with an effective modulus of $-x\log x$ on $[0,1]$ and subadditivity. For unrestricted existence at $h<1$ use any oracle coding sufficiently close rational upper approximations of $\max(h,a_n/n)$.

For sufficiency fix a binary oracle $A$ witnessing the condition. Keep in $\mathcal E_n$ only words each of whose contiguous subwords of length $b$ belongs to $\mathcal E_b$ and has weight at most $bu_b$, including $b=n$. These pruned lists retain all required words, are closed under restriction to subintervals and are computable from $A$.

## 2. A branching construction with exact finite marginals

Start with length one and the full binary space. At stage $j\ge1$ the previous block has length $b$ and its alphabet is an affine binary subspace $C$ of dimension $r$ with $r/b>h$. Uniform measure on $C$ projects to all fair bits on each pruned test of length $b$. Use public lengths $N=mb$, where $m=2^{2^{3b}}$, independent of the oracle. Put $K(b)=2b2^b$. Let $U=C^m$, of dimension $R=mr$. We need affine subspaces of $U$ projecting onto

1. the full binary cube of every pruned test of length $N$,
2. the full product $C^i$ on every $i\le K(b)$ distinct children.

The ambient $U$ has these properties by the restriction rule. The number of nonzero linear functionals on the target direction spaces, summed over tests and child selections, is bounded by
$$
           T=|\mathcal E_N|2^{\lfloor N u_N\rfloor}
                   +\sum_{i=1}^{K(b)} \binom mi 2^{ir}.
$$
Choose
$$
           l=\max(\lfloor Nu_N\rfloor+1,\lceil\log_2(T+1)\rceil).
$$
As $b$ grows we have $l/N\to h$, since the logarithm of the child term is at most $\log_2 K(b)+K(b)(\log_2 m+b)=o(N)$ and the test lists are subexponential. The logarithmic ceiling on an integer is decidable by comparing powers of two.

If $2^{R-l}<N^5$, use all of $U$ and call the stage idle (use the equivalent integer comparison $2^R<N^5 2^l$). Otherwise the stage is active.

In an active stage there is an $l$-dimensional direction subspace projecting onto every target direction space. Indeed sample $l$ independent uniform vectors from the direction space of $U$. Each nonzero functional just counted kills all images with probability $2^{-l}$. The union bound is below one. Enlarge the resulting span to dimension $l$ if needed. All its affine cosets in $U$ satisfy both requirements under uniform measure.

For a length $b$ affine alphabet $C$ let $\mu_C$ use independent uniform blocks with uniform phase. This stationary law is identified among all length $b$ affine alphabets by its words through length $K(b)$. In fact the state consisting of phase and current block has at most $b2^b$ possibilities. Word probabilities have the form $\pi M_{i_1}\cdots M_{i_t}\mathbf 1$ with transitions restricted to states whose current output is the specified bit. Subtracting two such representations by direct sum uses at most $K(b)$ dimensions. The span of rows reached by words of length at most $t$ stabilizes by $K(b)$, since equality at one step implies invariance under both matrices. This proves the assertion, with rational data.

**Coding at an active stage.** For any given ambient affine space $U$ and any given $l$-dimensional direction inside it, the stationary laws of its cosets have at least $2^{R-l}/N$ distinct values. Indeed if several cosets give the same law, fix any block in one of them. Its bi-infinite periodic repetition belongs to the support, so it admits a tiling by each of the cosets in some phase. A cyclic shift of the block must belong to each such coset. There are at most $N$ shifts, and the cosets are disjoint.

At each public length $N$ there is a computable two-coloring of the finite dictionary of distinct laws such that every pair of an ambient affine space and a direction as above with $2^{R-l}\ge N^5$ gives **both** colors among the corresponding coset laws. Indeed there are at most $2^{2N^2+N}$ pairs, by listing spanning vectors and a translate. With independent colors the failure probability per pair is at most $2^{1-N^4}$. The union bound is below one for our lengths, so the first valid coloring in a fixed finite ordering suffices.

At each active stage take the first suitable direction, then a coset giving a law different from the preceding law and carrying the next bit of $A$. To justify the exclusion, the preceding law is $\mu_U$ since grouping aligned independent blocks into longer blocks leaves the phase mixture unchanged. Its entropy rate is $R/N$, whereas every coset law has rate $l/N$. These block-rate formulas follow by conditioning on phase with bounded entropy cost and counting whole independent blocks. Thus no coset choice has to be discarded.

Stage rates remain strictly above $h$ and never increase. There are infinitely many active stages, since otherwise the rate would be fixed above $h$ while $l/N\to h$. Therefore the rates tend to $h$.

## 3. Limit and recovery

The new law agrees with its predecessor on every word through length $K(b)$, since at most $K(b)$ children are involved even across a block boundary and any such children are independent with the correct marginals. Thus the stationary limit exists and is computable from $A$. Every finite restriction of each required schedule has the correct uniform product law by the tests, for each phase separately at every stage.

Conversely any oracle approximating the limit probabilities identifies each stage law by comparison at length $K(N)$ with its finite rational dictionary (using all shorter lengths too). Successive equalities are the idle stages. At changes read the public colors. This recovers $A$ with no knowledge of the real $h$ or the sequence of bounds. All unbounded finite searches used here concern computability only.

The support of the limit lies in concatenations of the length $b$ blocks up to phase for every stage $b$, since these sets are closed. The number of length $t$ words there is at most $b\,2^{(\lceil t/b\rceil+1)r}$. Thus topological entropy is at most $h$. In the stationary law at that stage every length $b$ window has entropy at least $r$ since, given phase, it consists of complementary pieces of independent blocks and the two marginal entropies sum to at least the whole-block entropy. These marginals persist. Hence the limiting measure entropy is at least $h$ by convergence of normalized block entropies along the stage lengths.

For ergodicity fix a word of length $t$. In the law at length $N$ with preceding length $b\ge t$, average its indicator over $N$ consecutive starts. Conditional on phase, each indicator involves at most two children, so indicators using disjoint children are independent by the four-child property. At most $O(b)$ other starts per start can have intersecting children. The conditional variance is $O(b/N)$ and the conditional expectation is independent of phase because the average covers whole periods of child positions. These moments persist since $N+t\le K(N)$. The limiting variance therefore tends to zero along the public lengths. The mean ergodic theorem and density of cylinder functions imply ergodicity.

## 4. Prescribing the obstruction

Fix a computable $d<1$ as in Theorem A and a nondecreasing approximation $g_s(j)\uparrow g(j)$ by computable nonnegative integers, starting at zero and capped at $s$. Index stages $s\ge1$ so that for every $j$ infinitely many stages are assigned to $j$ (for instance by the exponent of two dividing $s$). Compare $g_s(j)$ at assigned stages to its last value at an assigned stage, with initial value zero. Each positive increase triggers a special block of length $g_s(j)$. At any stage without an increase, use a baseline block of length $s$. Ensure infinitely many baseline blocks by using only even stages for assignments and applying the indexing to $s/2$.

Choose rational $q_j\in(d,1)$ with
$$
           (1-d)2^{-j-2}< q_j-d < (1-d)2^{-j-1}.
$$
Special blocks have slope $q_j$, baseline blocks have computable rational slopes in $[0,d]$ tending to $d$. The latter can be chosen by taking the maximum of zero and rational lower approximations with known vanishing errors.

Place block $s$ at $2^{s^2+4}$. At offset $i$ from zero in a block of slope $q$ select the site precisely when $\lfloor(i+1)q\rfloor-\lfloor iq\rfloor=1$, also selecting its first site unconditionally. These instructions give an infinite computable schedule of density zero, since only $O(s^2)$ entries are used through stage $s$. Counts on subintervals differ from slope times length by at most two.

There is a single computable polynomial envelope for all such schedules. In length $n$ the sites of stages $s\le\lfloor\sqrt{\log_2 n}\rfloor$ have at most $O(\log(2n))$ available positions in total, hence polynomially many subsets and polynomially many relevant translates. Later stages have starting positions exceeding $n$ with successive gaps even after the blocks exceeding $n$, so at most one meets the window. Its fragment has polynomially many endpoints and possible mechanical words. Indeed these words are consecutive differences of $\lfloor u+iq\rfloor$ with $0\le u,q\le1$, $0\le i\le n$. All possibilities are computably covered by the faces of the arrangement of $O(n^2)$ rational lines $u+iq=l$ at integer thresholds, with boundary cases retained. Allow an extra forced first mark. Combining these lists proves the envelope assertion.

Let an oracle compute $f\ge g$. For each rational $\delta>0$, choose $J$ so $q_j\le d+\delta$ for $j\ge J$. Only one late-stage block enters any window as just described. Thus
$$
 a_n\le (d+\delta)n+2+\max(\{0\}\cup\{f(j):j<J\})+O(\log(2n))
$$
with effective constants, for example using $2\lceil\log_2(2n)\rceil$ for the last term. The arbitrarily long baseline blocks give $a_n/n\ge d$ by taking length $n$ pieces and averaging in a long block. Hence the minimum is $d$, and the oracle computes rational upper bounds converging to $d$ by taking running minima of the bounds for $\delta=1,1/2,\ldots,1/n$ at length $n$, replacing $d$ by a rational upper approximation within $1/n$.

For a computable $h>d$ below one it suffices to use a single $\delta<h-d$. Only finitely many values $g(j)$ are needed in the bound and may be fixed as constants, with no claim of uniform selection. Taking the maximum of this normalized bound and rational upper approximations to $h$ gives computable bounds tending to $h$. Apply Theorem B.

Finally a minimizing oracle computes $u_n$ from Theorem B. For input $j$, find $n$ with $u_n+2/n<q_j$. A special block for $j$ of length at least $n$ would have at least $nq_j-2$ selected bits on its first $n$ sites, impossible. But if $g(j)>0$ a final block of length $g(j)$ occurs because the assigned stages are cofinal. Thus $n$ bounds $g(j)$. This finishes Theorem A.

## 5. A converse for entire classes

For any computable schedule with a computable subexponential envelope and computable minimum $d<1$, the possible oracle degrees for minimization are **always** a domination class as in Theorem A. Indeed set
$$
 g(j)=\max\big(\{0\}\cup\{n\ge1:a_n/n>d+2^{-j}\}\big).
$$
These maxima are finite and lower semicomputable by scanning translated windows. A minimizing oracle can find $b$ with $u_b<d+2^{-j-1}$, giving $a_n/n\le u_b+b/n$ by cutting into length $b$ pieces. This bounds $g(j)$ effectively in that oracle. Conversely from a pointwise bound on $g$ use the smallest of the guarantees $d+2^{-j}$ for $0\le j\le n$ whose bounds are below $n$, including 1 as a fallback and rounding $d$ up within $1/n$. Theorem B gives the optimizer. Thus the examples exhaust the possible classes under these hypotheses.

