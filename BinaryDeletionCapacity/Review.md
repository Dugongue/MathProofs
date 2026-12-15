# Adversarial checks for the stationary-source argument

This review follows [the stationary-source proof](Source.md) section by section. The review concerns the deletion channel with independently retained bits, probability $0<p<1$, average decoding error, no side information, and a stationary input objective. The optimizer claim is about probability laws. It does not assert a unique sequence of codes, uniqueness of an arbitrary nonstationary process or a uniform mixing rate.

## 1. Stationary and operational comparisons

* **Extreme points.** Upper semicontinuity alone would not make the maximizing set a face. For a finite mixture label $A$, the exact discrepancy between the mixed block information and the average of the component informations is $I(A;Y)$ by $A-X-Y$. Its bound $H(A)$ is independent of block length. This proves affinity after division by length. Conditioning on an invariant event splits a nonergodic probability law into two distinct stationary laws. In particular extreme maximizers are ergodic. No continuity of the infinite information rate is needed.
* **Stationarization.** In a length-$t$ interval of a uniformly phased concatenation of independent length-$n$ blocks, the full-block count can depend on the phase. It differs from $t/n$ by at most two uniformly over phases, so the two edge fragments and finite phase entropy disappear at fixed $n$ as $t$ grows. The revealed lengths cost at most the sum of their entropies. Each partial length is binomial for fewer trials and therefore has entropy no larger than $H_n$, by adjoining independent trials and conditioning on them.
* **Coding.** A false codeword is independent of the entire actual output, even though the output pieces for a guessed split need not have product law. The mean-one calculation averages the ratio over the false codeword with the split string fixed. A true split with vanishing denominator has probability zero. Padding a partial final block need only introduce a choice of where to discard its suffix. The converse uses $H(M\mid Y)\le 1+P_e\log|\mathcal M|$ and does not assume a uniform source on all binary strings.

## 2. Why deletion does not merge the two phases

* **Palm law.** Stationarity at a typical survivor differs from a uniformly chosen input position in a fixed realized gap. The conditioning in the original argument is on retention at position zero. Its input marginal is unbiased by independence. Moving to the next retained site preserves the distribution because geometric spacings are independent and the input law is invariant under every deterministic shift. No size-biased gap straddling an arbitrary origin is introduced.
* **Identification.** A sum of $h$ independent positive geometric variables has mass $\binom{j-1}{h-1}p^h(1-p)^{j-h}$ at $j\ge h$. These factors match the differentiated powers in the generating function in every coordinate, including the factorials. All derivatives at $(1-p,\ldots,1-p)$ are known, even though a single Taylor series there may fail to reach zero. Equality on the entire polydisc follows by analytic uniqueness. The separate inverse proof gives an alternative that never evaluates this Taylor series outside its convergence domain.
* **What would fail.** At $p=0$ the transform gives no information, and every stationary input has zero information rate. In a subsequent substitution channel with identical rows the outputs likewise do not distinguish sources. Neither degeneracy satisfies the hypotheses.

## 3. The location estimate

* **No conditional typicality assumption.** Generate the infinite input and mask first on each segment, independently of all lengths. Given fixed input lengths, extend each segment beyond both ends and count forward from the right segment's start and backward from the left segment's end. The empirical words to the left are counted in their original order. Equivalently one can test reversed words in a reversed sample. The two-sided ergodic theorem bounds the probability of any violation over every window length at least $T$ at once. The bound is uniform over deterministic input endpoints by stationarity, hence also holds after averaging over the input lengths. Intersect with the survivor-count event by a union bound. There is no claim of ergodicity conditional on that event.
* **Two competing cuts.** Their separation is at most $2pn$, hence as an integer it is at most $\lfloor3pn\rfloor$. At separation $\ge T$, the same substring must pass the right test for the earlier cut and the left test for the later cut, an impossibility. At the true cut the two tested substrings stay within the appropriate adjacent segments. The test can ignore arbitrary later text.
* **Order of limits.** For each fixed $\epsilon$, one first fixes $T$, then sends $n$ to infinity. The entropy of the estimate's bounded offset divided by $\log n$ vanishes. Only then send $\epsilon$ to zero. This proves $o(\log n)$, not bounded entropy. No decay rate for the ergodic averages is implicit.
* **Conditioning on earlier cuts.** Let $Y_i$ be the true suffix beginning at segment $i$. It is determined by $(Y,K_{<i})$, so $H(K_i\mid Y,K_{<i})\le H(K_i\mid Y_i)$. The right-hand side is an unconditional suffix experiment. Correlation with previous lengths does not invalidate its typicality estimate.

## 4. Information and rewards at the switches

* **No input delimiter.** The cut vector $L$ need not be recoverable from $X$. The identity $I(L,X;Y)=I(X;Y)$ follows because deletion given $X$ has the same law for every compatible $L$. This identity would be wrong for the separated trace $Z$. The proof first pays $H(K\mid Y)$ to reveal that split, and only then applies the chain rule to $Z$.
* **Information gain.** The three leading pairs $(L_i,K_i)$ are independent even with the compensating fourth length, since the independent masks can be generated separately after choosing all lengths. The largest atom bound follows by the negative-binomial sum, including $k=0$. For an integer variable $K_i$, adding independent uniform noise on $[0,1)$ converts Shannon entropy to differential entropy with variance increment $1/12$. Thus the conditional entropy bound has coefficient $1/2$. The three gains total at least $(3/2)\log n-O(1)$, exceeding the coarse upper overhead $\log(20n+1)$ after the cut cost is subtracted.
* **Seams.** For $r$ fixed and all four lengths eventually at least $r$, internal rewards lose at most $4(r-1)\|f\|_\infty$ against the four stationary values. The three joins contain exactly $3(r-1)$ additional terms bounded below by $-\|f\|_\infty$. Thus the charged $7B$ also covers signed rewards. Dependence of the fourth length on the other three does not affect conditional independence of the four source samples given $L$.

## 5. Evaluating the optimum

The update has strictly positive input weights at every finite step. Divergence contraction applies to its proposed next distribution and the current one through the same channel. The potential decrease telescopes from initial divergence at most $n$ over $n$ steps, producing one bit of total block error, or $1/n$ per bit. This normalization agrees with the $n^{-2}$ factor in the reported mean log normalizer. For $h=2^{-j}$ and $n\ge 2^{2j}$ at the stated choice of $n$, the value-bracket error divided by $h$ is $O(j2^{-j})$ for fixed reward. Round rational enclosures outward. Exact rounding of an unknown real at a grid point is unnecessary. Differentiability supplies termination in that argument. The [finite-scale proof](Uniform.md) separately supplies an explicit rate. Integrating the price derivative uses the independent entropy upper bound to prove the endpoint at infinity.

## 6. Random copy counts

The maximizer proof needs the mean number of copies to be positive and the input-independent counts bounded. The expected visits to a count level are at most the mean geometric waiting time $1/\Pr(D>0)$ even when levels can be skipped. For a fixed output word, counting its starts per input site weights a site by its number of copies. Division by the mean count is therefore essential and is present in the formula. For a selected tuple from distinct input sites, each skipped site contributes its copy generating function in one gap and each selected site contributes its two adjacent powers. Repeated origins group consecutively, require fewer input sites, and are removed by induction. Two distinct stochastic rows are linearly independent. Applying a right inverse to distributions is legitimate even if some entries of that inverse are negative. These facts support the stated extension without requiring independence of the emitted letters before substitution.

## 7. Codeword statistics

For fixed block size the optimal reference output distribution covers every attainable output. Introducing missing mass at a previously impossible reference output yields a positive infinite entropy derivative, which no bounded linear reward cancels. The information-density summands for a fixed codeword are independent across revealed blocks and bounded on their support, with bounds uniform over the finitely many input blocks. A partial last block costs at most its input length against the uniform-input reference. The signed-indicator perturbation gives a strict gap before applying the concentration estimate. The conclusion is exponential decay of the joint probability of atypical local frequencies and correct decoding. Atypical messages alone can still have probability as large as the average error plus that exponential term. Finally, a linear segment of the fixed-density rate curve would provide two distinct maximizing laws for one finite price, contradicting uniqueness. This argument does not imply strict concavity of the information-rate functional on the full convex set of stationary inputs, where it is affine.

No step above requires uniqueness to establish its own premise. The finite checks concern arithmetic identities and estimates. They do not certify the infinite proofs.


## 8. Direct check of the information budget

With $Z$ the separated traces and $K$ their length vector, the exact slack is

$$
 I(X;Y)-I(L;K)-I(X;Z\mid L)+H(K\mid Y)
 =I(L;Z\mid K)+H(K\mid L,X,Y).
$$

This follows by inserting $I(L,X;Z)$, using the Markov identity for $Y$ and the two-way relation between $Z$ and $(Y,K)$. Both terms on the right are nonnegative. This identity checks the sign of the boundary charge even when the source labels cannot be inferred from the input. The [finite calculations](Checks.md) test the identity and its underlying joint mass factorizations on three compensated-switch experiments. They use short words and test no asymptotic typicality assumption.
