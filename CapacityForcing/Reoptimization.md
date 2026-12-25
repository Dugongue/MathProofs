# A second optimization with the same answer for every first optimizer

Let $`K`$ be a computably enumerable set of nonnegative integers containing zero. There is a fixed connected graph $`G`$ of diameter two on **nine vertices**, independent of $`K`$, and a reversible rule $`R`$ depending on $`K`$, with the following properties. All logarithms are binary. Write $`G^n`$ for a strong power and $`\alpha`$ for independence number. A code is an independent set.

**Finite theorem.** For each $`n`$ let $`R_n`$ be the action of the rule on periodic strings of period dividing $`n`$, read as length-$`n`$ words. Choose **any maximum code** $`C_n`$ in $`G^n`$. Reoptimize by retaining the largest ordinary code in its image. Then

```math
\lim_{n\to\infty}
\alpha\big(G^n[R_n(C_n)]\big)^{1/n}=\lambda_K,\qquad
\sum_{e\ge0}(1+\mathbf1_{e\in K})\lambda_K^{-e-1}=1.
\tag{1}
```

Even before the limit the answer is independent of the choice of $`C_n`$. The base has exactly the Turing degree of $`K`$. The same result holds on an explicit graph on 1134 vertices for which no finite code attains ordinary capacity and no finite hidden Markov law maximizes the stationary formula. On the larger graph there are many first optimizers.

**Stationary theorem.** A stationary law $`\mu`$ on graph letters has value $`D_G(\mu)`$ equal to the least mutual information rate among jointly stationary copies required to be equal or adjacent at every site. Take any weak limit $`\mu`$ of stationary laws approaching the unrestricted supremum $`\log\Theta(G)`$. One can also use any weak limit of uniform codewords read cyclically with uniform origin, along codes whose lengths tend to infinity and normalized log sizes tend to $`\log\Theta(G)`$. In particular one may take any actual stationary maximizer. Put $`S=\operatorname{supp}(R_*\mu)`$. Then

```math
\max_{\nu\ \mathrm{stationary},\ \nu(S)=1}D_G(\nu)
=\lim_{n\to\infty}\frac1n\log\alpha(G^n[\mathcal L_n(S)])
=\log\lambda_K .
\tag{2}
```

Here $`\mathcal L_n`$ denotes all length-$`n`$ words occurring in the indicated closed shift space. All their probabilities may be changed in the optimization. The rule is a shift-equivariant involution and its reading radius has an exponential tail under every indicated limit law. It need not have bounded radius on the full shift.

For halting degree take $`K=\{0\}\cup\{i+1:i\text{ belongs to the halting set}\}`$. The first optimization is entirely unrestricted. The second retains the set of image words in (1) or the image support in (2). Removing that restriction gives the ordinary capacities $`4`$ and $`8\sqrt{63}`$ respectively. This distinction is essential.

## The graphs

Let $`F`$ be a nonempty finite graph. Use the following nine symbols, each carrying an additional letter $`y\in V(F)`$.

* Four input symbols $`A_{zx}`$ where $`z,x`$ are bits.
* Five output symbols $`B_{00}, B_{01}, B_{10}, B_{11}^-, B_{11}^+`$.

Erase the leading letter and the superscript to read the pair $`(z,x)`$ on either alphabet. On input symbols take four disjoint copies of $`F`$, indexed by $`(z,x)`$. Partition the output vertices into three cliques with no edges between them, using the labels

```math
B_{00},B_{01}\mapsto 0,\qquad
B_{10},B_{11}^-\mapsto 1,\qquad B_{11}^+\mapsto 2.
```

The cliques ignore $`y`$. Join every input vertex to every output vertex. This is $`G`$. For the small graph use a singleton $`F`$. For the larger graph use the 126-vertex graph in [the matching construction](Support.md), where the existence, capacity and memory properties needed below are proved.

Project all output cliques injectively by their three labels into any three of the four input copies, choosing a fixed vertex in each, and fix all inputs. This projection preserves every distinction, meaning a pair of distinct nonadjacent vertices. Consequently

```math
\alpha(G^n)=4^n\alpha(F^n),\qquad \Theta(G)=4\Theta(F).
\tag{3}
```

Indeed the projection is injective on codes, and in the input graph the different copy words are mutually distinguished, each allowing a full $`F^n`$ code.

After any such projection, a maximum code must use each copy word exactly $`\alpha(F^n)`$ times. If some coordinate used an output vertex, vary the image of its output clique to the unused fourth copy while keeping the other two images fixed. The frequency of the original copy at that coordinate would change, contradicting uniformity. Thus **every** finite maximum code is input-only and projects onto all pair words.

## The involution

Fix a decidable increasing family $`K_s`$ of finite sets exhausting $`K`$, starting with $`K_0=\varnothing`$. Only a bounded witness test is needed. For example, by the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.1070/IM1971v005n01ABEH001005) one may fix an integer polynomial $`P`$ and take $`e\in K_s`$ precisely when $`e<s`$ and $`P(e,u)=0`$ for some tuple of nonnegative integers with every entry below $`s`$.

At a site with $`z=1`$ let $`e`$ count the consecutive zeros of $`z`$ immediately before it, up to the preceding one. Let $`s`$ be the distance to the first strictly subsequent site with $`(z,x)=(0,1)`$. The switch is on if both readings exist and $`e\in K_s`$. A missing reading gives off. Swap the input and output symbols of the same pair at each site, keeping $`y`$ fixed. For pair $`(1,1)`$ swap $`A_{11}`$ with $`B_{11}^+`$ if on and with $`B_{11}^-`$ otherwise, leaving the third symbol fixed. For the other three pairs simply interchange their two symbols.

All readings use only the unchanged pair string. The rule is therefore a Borel involution commuting with shifts. On a periodic word both existence tests are settled by one circuit in either direction. On an independent uniform pair process the probability of needing radius greater than $`n`$ is at most $`2^{-n}+(3/4)^n`$. This includes the time needed in spatial coordinates to find the witnesses' bound, with no bound on the amount of arithmetic within the window.

## A weighted count

For clarity we give the exponential estimate in slightly greater generality. Let $`w_e`$ be positive weights bounded above and bounded away from zero. There is a unique $`\lambda>1`$ with $`\sum_{e\ge0}w_e\lambda^{-e-1}=1`$ by monotonicity and the endpoint limits. Let $`a_n`$ be the sum over ordered compositions of $`n`$ with weight $`w_e`$ for a part of length $`e+1`$, multiplying over parts, and $`a_0=1`$. Then $`a_n\le\lambda^n`$ by the first-part recurrence. If parts are restricted to $`1,\ldots,L`$ and the truncated root $`\lambda_L`$ exceeds one, the restricted sums are at least $`c_L\lambda_L^n`$ for some $`c_L>0`$. Take the minimum ratio at lengths below $`L`$ and use the recurrence thereafter. As $`L`$ grows the roots increase to $`\lambda`$, by testing the series at every smaller argument above one.

Equivalently each part spells $`0^e1`$. For cyclic binary words of length $`n`$ with at least one one, weight each one by $`w_e`$ using its preceding zero gap. The total weight lies between $`a_n`$ and $`na_n`$, by considering words ending in one and rotating to such a word. For linear words, if the first one gets at most a constant weight instead of its prescribed weight, and all later ones use the gap rule, the sum is at most a constant times $`1+\sum_{j=1}^n a_j`$, by splitting off terminal zeros. These estimates also allow a constant common weight per site by multiplying the sums by its $`n`$th power.

## Finite reoptimization

Any collection of output words has independence number equal to the number of different clique-label words it exhibits. All choices of the pair word occur in the input maximum code. Thus the maximum after the rule is independent of the original choice. The label distinguishes the value of $`z`$. At a zero it is fixed. At a one it has at most $`w_e=1+\mathbf1_{e\in K}`$ possibilities. This gives the upper bound in (1) by the cyclic count, including one extra possibility for the all-zero word.

For the lower bound fix a gap cutoff $`L`$. Choose a positive $`s_0`$ by which every member of $`K`$ below $`L`$ has entered. This is a finite choice with no claim of an effective modulus. Use a binary $`z`$ word beginning with a zero, followed by $`s_0`$ ones and then a concatenation of the parts of lengths at most $`L`$. Put $`x=1`$ at the first zero and $`x=0`$ at every other zero. Throughout the part region the distance to the next such marker could be short near the right end. Reserve a further suffix of $`s_0`$ ones there. Set $`x=0`$ on all the reserved ones. Now every part ending in a one has precisely its prescribed gap, with at least $`s_0`$ steps to the next marker. Choose its $`x`$ freely when that gap belongs to $`K`$, and set it to zero otherwise. All resulting label words are distinct, including between distinct compositions because the label recovers $`z`$. The lower estimate for restricted compositions applies at length $`n-1-2s_0`$. Let $`L`$ tend to infinity. This proves (1) along all lengths.

## Stationary reoptimization

We use the [block coupling bounds](Support.md). The finite minimum mutual information of a confusable self-coupling is at most log independence number, and the normalized finite minima tend to the stationary value. A distinction-preserving projection cannot decrease this value. Indeed a confusable coupling of projected blocks lifts by independent conditional sampling in each fiber, retaining mutual information.

On the input graph let $`T`$ be the process of copy indices. Sharing the index block and using the finite bound in each fiber gives

```math
D\le h(T)+\log\Theta(F).
```

For an asymptotically optimal sequence this forces the copy process after **each** projection above to converge to independent uniform symbols. Indeed the rate tends to two bits and every fixed normalized block entropy lies between that rate and two. The two projections varying just one output clique then force its mass to vanish in the limit. Hence every limit considered is input-only with independent uniform pairs.

For the cyclic code assertion, use any projected code of length $`n`$ with uniform choice of word and copy string $`Z`$. We have $`\log|C_n|\le H(Z)+n\log\Theta(F)`$ by counting within each fiber. Thus $`H(Z)=2n-o(n)`$. For each fixed $`k`$ the entropy of a cyclic length-$`k`$ window with uniform origin is at least $`kH(Z)/n`$. Indeed entropy is concave and the sum of all cyclic window entropies is at least $`kH(Z)`$ by applying the chain rule in the original coordinate order to each subset. This again gives the independent uniform limit and excludes output letters by the two projections. In both settings the rule is continuous at almost every point of the limit law, since every site has finite readings simultaneously almost surely. Thus weak convergence also holds after applying the rule, by the bounded almost-everywhere continuity criterion on each cylinder.

For every indicated limit $`\mu`$, the output support $`S`$ is output-only. In its label strings at every one except perhaps the first one of an observed block, the number of possible labels is bounded by $`w_e`$. A forbidden internal pattern would be a cylinder of zero measure. This gives the upper bound by the linear count. Conversely any concatenation of parts $`0^e1`$ with their allowed labels has positive probability as a label block. Prescribe a preceding one, choose the desired $`x`$ bits, and prescribe a sufficiently distant marker after the block with no intervening markers, including inside the block. This finite prescription on pair symbols has positive probability. Thus the projected support has word growth $`\lambda_K`$.

For any stationary law on the output alphabet its $`D`$ equals the entropy rate of its label process. At each length confusable copies must share the labels and independent conditional sampling attains exactly their entropy as mutual information. The maximum label entropy rate on $`S`$ is the logarithm of the word growth. Here is a direct proof of attainment. Take one point of $`S`$ for each length-$`n`$ label word and give these points uniform mass. Average its shifts by $`0,\ldots,n-1`$ and take a weak limit, which is stationary and supported on $`S`$. For each fixed $`k`$, the normalized entropy of its label $`k`$-block is at least $`\log\lambda_K`$. Indeed the length-$`n`$ word before averaging has entropy the log word count. Split it at each offset modulo $`k`$ into whole $`k`$-blocks and fewer than $`2k`$ leftover sites. Subadditivity, averaging offsets and concavity give the required bound with error at most $`2k\log(3)/n`$ before taking limits. The reverse bound is immediate by counting. This proves (2).

The small graph has an independent uniform input maximizer. For the large graph take independent uniform copy indices and an independent diagonal maximizer on $`F`$ from [the construction](Support.md). Sharing the indices is forced and the $`F`$ tracks must coincide, so the value is the full entropy. A finite hidden Markov maximizer is impossible on the large graph by the sign argument in that proof with two additional bits in each sign class.

## Reading back the set

Here $`\lambda_K>2`$ since the constant-one series at two sums to one and the zeroth term has an extra unit of weight. An oracle for $`K`$ gives arbitrary precision by the geometric tail on arguments at least two and strict bracketing. In the opposite direction subtract the constant-one series $`1/(\lambda_K-1)`$ from one and then subtract the previously decided terms. At index $`e`$ the remainder is at least $`\lambda_K^{-e-1}`$ if the bit is one, and at most $`\lambda_K^{-e-1}/(\lambda_K-1)`$ otherwise. The strict gap gives the required decision. This proves the degree claim.
