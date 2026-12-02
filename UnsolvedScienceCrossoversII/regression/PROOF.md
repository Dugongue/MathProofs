# Exact ambiguity and recovery in unlinked regression with independent predictor blocks

The ARXM-30195 submission gives a dimension-two counterexample to the signed-permutation claim in Balabdaoui, Slawski, and Steffani's §5. Its two predictor blocks have latent shapes of lengths one and two. We use the submission's latent-weight recovery, the MathProofs conditional-fiber method for sampled ODEs, and the gap principle used in the portfolio's rank-two completion reductions. The results are sharp factorial ambiguity, generic fiber classification, an adaptive identifying observation, NP-completeness from exact population moments, and polynomial-time counting at fixed length-type count. [Pinned submission](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/ARXM-30195/artifacts/aghilliotti-two-predictor-unlinked/SOLUTION.md) · [Original paper](https://arxiv.org/html/2507.14986v1) · [Conditional fibers](https://github.com/Dugongue/MathProofs/blob/main/MemoryInvariantTransfers/SampledODE.md) · [Rank-two completion](https://github.com/Dugongue/MathProofs/blob/main/ManinAIFrontiers/completion/PROOF.md)

Fix $m$ independent predictors

$$X_j=\sum_{a=1}^{\ell_j} b_{ja}Z_{ja},\qquad b_{ja}>0,\qquad \sum_a b_{ja}^2=1.$$

The $Z_{ja}$ are independent copies of one known centered symmetric variance-one random variable $Z$. Put $N=\sum_j\ell_j$. Assume $Z$ has moments through order $2N$ and nonzero even cumulants through that order. For a coefficient vector $\beta$, write $Y_\beta=\sum_j\beta_j X_j$. Minimality means that this law has no representation omitting any one of the $m$ predictors.

## The latent multiset

For $k=1,\ldots,N$, the normalized cumulants of $Y_\beta$ give

$$s_k=\kappa_{2k}(Y_\beta)/\kappa_{2k}(Z)=\sum_{j,a}(\beta_j b_{ja})^{2k}.$$

Independence makes cumulants additive and rescaling multiplies the cumulant of order $2k$ by the $2k$th power. Newton's identities recover the monic polynomial with roots $(\beta_j b_{ja})^2$, including zeros and repetitions. Thus the first $N$ even cumulants determine the multiset $W=\{\lvert\beta_j\rvert b_{ja}\}_{j,a}$. Conversely any permutation of this multiset, and any signs on the latent terms, leave the response law unchanged because the primitives are symmetric and identically distributed. Equality of the indicated moments is therefore equivalent to equality of laws on the model.

Both a uniform sign $R$ and $(R+G)/\sqrt{2}$ for independent standard Gaussian $G$ satisfy the cumulant hypothesis at all orders. The odd-power Taylor coefficients of $\tan t$ are all positive, by $\tan'(t)=1+\tan^2(t)$ and induction. Since $(\log\cos t)'=-\tan t$, the log characteristic function of $R$ has nonzero Taylor coefficients at every positive even order. For the Gaussian mixture, variance stays one and each higher even cumulant is the corresponding nonzero cumulant of $R$ times $2^{-k}$. The latter primitive has an everywhere-positive analytic density, as does each nonzero predictor formed from independent copies.

## 1. Sharp factorial ambiguity

**Theorem.** A minimal response law has at most $m!$ distinct ordered coefficient magnitude vectors and at most $2^m m!$ signed vectors. For every $m\ge1$, both bounds are attained with independent variance-one predictors and all predictors essential. The $m!$ magnitude vectors can be made pairwise inequivalent even under arbitrary permutation of coefficient coordinates. Attainment holds for signs and for the analytic-density primitive above.

**Proof.** In a minimal fiber all $\beta_j$ are nonzero. Consider the partition of $W$ into labeled scaled predictor shapes $\lvert\beta_j\rvert\{b_{ja}\}_a$. Starting with $W$, pick a block that contains the smallest remaining weight, breaking a tie by the least label. That weight is the minimum of the chosen block and determines its scale by division by $\min_a b_{ja}$. Remove its full multiset and repeat. The resulting permutation of the $m$ labels specifies the magnitude vector uniquely: the same process reconstructs each scale from the observed residual. There are at most $m!$ orderings. Signs are independent.

For attainment, choose distinct positive lengths $\ell_j=j$ and start from the unnormalized shape $(1,2,\ldots,2^{\ell_j-1})$, with Euclidean norm $c_j$. Take $W=\{2^0,\ldots,2^{N-1}\}$. Any ordering of the blocks partitions these exponents into consecutive intervals of the required lengths. A block beginning at exponent $s$ has magnitude $2^s c_j$. Each ordering gives a different vector, and the bound proves there are no further vectors. Every latent weight is positive, so recovery of the multiset excludes any representation with a missing predictor. The squared coefficient of one block is $\sum_{a=0}^{\ell_j-1} 4^{s+a}$, whose base-four expansion determines its interval. Consequently the unordered squared coefficient multiset recovers the whole interval partition with its labels, since the lengths are distinct. Different orderings survive the quotient by signed permutations.

## 2. Generic fiber classification

**Theorem.** Away from a finite union of proper linear hyperplanes in the strictly positive magnitude orthant, the entire magnitude fiber consists of permutations of coefficient coordinates among predictors whose normalized shape multisets $\{b_{ja}\}_a$ agree. In particular pairwise distinct normalized shapes are sufficient for generic recovery of the ordered magnitudes.

**Proof.** For every pair $i\ne j$ exclude the hyperplanes

$$\frac{\lvert\beta_i\rvert}{\lvert\beta_j\rvert}=
\frac{b_{jv}b_{\ell a}}{b_{iu}b_{\ell b}}$$

for all allowed within-block indices and labels $\ell$. Each is proper, and there are finitely many. Suppose $\gamma$ has the same law, and match occurrences of its latent weights to occurrences of those of $\beta$. No block of $\gamma$ can use weights from two different blocks of $\beta$. Such a match would yield precisely the displayed ratio by dividing its two equalities. Every block of $\beta$ is used, so the map from $m$ candidate blocks to $m$ source blocks is surjective, hence bijective. Each match now compares two entire scaled shapes. Their Euclidean norms identify the scale because the shapes were normalized. Their normalized multisets must therefore agree. All of those permutations preserve $W$ and hence preserve the law.

## 3. Exact recovery with a single adaptive variance

**Theorem.** The first $N$ even cumulants of $Y_\beta$ and the variance after one adaptively chosen rescaling determine $\lvert\beta\rvert$ for every $\beta$, including zeros and collisions. The intervention uses positive integer multipliers and requires no enumeration of the coefficient fiber. It also permits an explicit absolute error tolerance on the additional variance.

**Proof.** Pin $W$ using the initial readout. For each $j$, every possible $\beta_j^2$ lies in

$$A_j=\{0\}\cup\{(w/\min_a b_{ja})^2:w\in W\}.$$

If $W$ consists of zero weights, the vector is zero. Otherwise let $B$ be the largest value in the union of these finite sets, and let $\delta>0$ be the smallest nonzero difference between two values within any one $A_j$. Choose a perfect square integer $q$ with $q-1>2B/\delta$. In the additional observation use the law of $\sum_j q^{(j-1)/2}\beta_j X_j$. Centering, variance one, and independence give the variance

$$V=\sum_{j=1}^m q^{j-1}\beta_j^2.$$

For a digit at index $j$, the lower-index contribution is between $0$ and $L_j=B(q^{j-1}-1)/(q-1)$. Suppose the observed variance has error at most $\varepsilon<\delta/4$. For each candidate $u\in A_j$, the interval for the remaining variance is $[q^{j-1}u-\varepsilon,q^{j-1}u+L_j+\varepsilon]$. These intervals are pairwise disjoint because $L_j+2\varepsilon<q^{j-1}\delta$. Begin at $j=m$, find the unique interval containing the observed value, subtract the identified contribution, and continue downward. This uses at most $N+1$ candidates at each coordinate. The candidate lists and gap depend only on the initial law and the known shapes. The signs remain unobservable in every such experiment by symmetry.

## 4. NP-completeness of exact population fit from moments

**Theorem.** Consider Rademacher-block predictors with the normalized shapes $(1,2,\ldots,2^{\ell_j-1})/c_j$, where lengths are input in unary. Given $N$ rational normalized even cumulants, deciding if they arise from a real coefficient vector with $N$ positive distinct latent magnitudes is NP-complete. The reduction gives target laws with $2^N$ distinct atoms and makes every predictor essential in every realizing vector.

**Proof of membership in NP.** Compute the degree-$N$ polynomial $P$ for the squared latent weights using Newton's identities. This uses polynomial-bit arithmetic. More explicitly, if $D$ is a common denominator of the input power sums, the $k$th elementary symmetric function has denominator dividing $k!D^k$ by the Newton recurrence and a numerator of polynomial bit length by the same recurrence. Reject if $P$ lacks $N$ distinct positive real roots. The latter is a polynomial-bit check by real-root isolation for rational univariate polynomials. Guess one root index $i_j$ for each block's smallest squared weight. For each $0\le a<\ell_j$, test whether $4^a$ times the root at index $i_j$ is also a root of $P$, then check that the expansions use every root exactly once. These tests take polynomial bit time. For example, isolate and order the roots of the squarefree part of $P(t)4^{aN}P(t/4^a)$ and use a polynomial gcd to identify common roots. The factor $4^a$ is positive, so the order of its rescaled root list is preserved. This matches the two index sets exactly. The certified starts yield real coefficient magnitudes $c_j\sqrt{x_{i_j}}$, where $x_i$ is the $i$th ordered root of $P$. Conversely any solution supplies the guessed starts. Equality of moments and laws follows from the latent multiset result. [Sagraloff and Mehlhorn on real-root isolation](https://arxiv.org/abs/1308.4088)

**Proof of hardness.** Take a strongly NP-complete instance of 3-PARTITION with $3h$ positive integers $\ell_j$ of total $hB$, satisfying $B/4<\ell_j<B/2$. Use its restriction where $B$ is polynomially bounded in the input length. Choose the target exponents

$$E=\bigcup_{i=0}^{h-1}\{i(B+1),\,i(B+1)+1,\,\ldots,\,i(B+1)+B-1\}.$$

Set $N=hB$, and give the target normalized even cumulants $s_k=\sum_{e\in E}4^{ke}$ for $1\le k\le N$. These integers have polynomial bit length in the bounded 3-PARTITION input. They come from a Rademacher sum with distinct latent weights $2^e$. This sum has $2^N$ distinct signed outcomes: at the largest exponent where two sign choices differ, its power exceeds the sum of all smaller distinct powers of two. Hence each such outcome has probability $2^{-N}$.

Inside any fitted block, the smallest weight is some $2^e$, and the other weights must follow consecutively through exponent $e+\ell_j-1$. A block cannot cross the gap between two successive runs of $E$. Therefore every fit tiles each run with labeled intervals of total length $B$. Every run contains exactly three blocks by the strict size bounds. This gives a 3-partition. Conversely any 3-partition tiles the runs by ordering its triples and taking each block coefficient to be its normalization constant times the power of two at its start. All latent weights in the target are positive, so no representation can omit a predictor. This proves NP-hardness in the explicitly defined population-moment input model. [Garey and Johnson, *Computers and Intractability*, §4.2 and SP15](https://perso.limos.fr/~palafour/PAPERS/PDF/Garey-Johnson79.pdf)

## 5. Exact fiber counting when few block lengths occur

**Theorem.** In the population-moment input model above, if the number $g$ of distinct predictor block lengths is fixed, there is a deterministic polynomial-bit-time algorithm that decides fit and gives the exact number of magnitude vectors. It takes arbitrary rational moment inputs and accepts only fits with positive distinct latent weights.

**Proof.** Recover the squared weights as above, rejecting invalid data. Connect a squared weight $x$ to $4x$ whenever both occur. Exact algebraic comparisons make this graph computable in polynomial bit time. It is a disjoint union of directed paths. All vertices are positive, every edge strictly increases the weight, and there is at most one incoming and one outgoing edge per vertex. Every fitted block is a consecutive segment on one of these paths. Conversely a tiling by the labeled lengths produces a unique magnitude vector by using each segment's initial weight. Thus if the paths have $B_1,\ldots,B_h$ vertices, the exact magnitude-fiber count is $\sum_{(S_1,\ldots,S_h)}\prod_i |S_i|!$, with the sum over ordered partitions of predictor labels satisfying $\sum_{j\in S_i}\ell_j=B_i$.

To compute it, group labels by length and let the distinct lengths be $L_1,\ldots,L_g$. At the next path, a state $r=(r_1,\ldots,r_g)$ gives how many labels of each type remain. Enumerate the count vectors $c$ with $0\le c_i\le r_i$ and $\sum_i c_iL_i=B_j$ for the current path $j$. For each such vector, multiply the number of completions at state $r-c$ on the next path by $\prod_i\binom{r_i}{c_i}\,(\sum_i c_i)!$. The binomials select the labels and the factorial orders them along the directed path. At the final state accept an empty remainder with count one and all others with count zero. Counts depend only on the remaining counts because labels of the same type are exchangeable for feasibility. There are at most $(m+1)^g$ count states and as many choices per transition. The count at any state is at most $m!$ by the smallest-weight decoding argument, so all arithmetic has polynomial bit length. The full signed fiber has an additional factor $2^m$.

## Scope

These are written proofs for exact population observations with the predictor shapes and the primitive law known. The intervention changes the generator coefficients and retains their unknown magnitudes. The original paper treats factorial-size fibers from permutations in scale families and discusses conditional bounds in low dimensions. The bound here holds in all dimensions in the block model and is attained by different predictor shapes, with inequivalence even after coefficient permutation. Earlier NP-hardness results for unlinked or permuted regression include finite-design permutation or likelihood problems. The decision problem above uses independent known population marginals and exact rational moments as its input. The upstream work covers the dimension-two example and its continuous extension. Related centered-Gamma constructions use a different allocation rule. Priority for these extensions is unverified. [Balabdaoui–Slawski–Steffani, §4](https://arxiv.org/html/2507.14986v1#S4) · [Centered-Gamma precedent](https://doi.org/10.5281/zenodo.22858495)
