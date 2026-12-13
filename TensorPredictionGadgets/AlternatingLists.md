# List decoding by restriction to random matrix spaces

**Research draft for review.** Work over the binary field. Let $V=Y\otimes Z$ be the space of $n$ by $n$ matrices. For $j\ge1$ let $\mathcal C_j$ consist of $j$-linear forms $F$ on $V$ such that
$$
       F(y_1\otimes z_1,\ldots,y_j\otimes z_j)
$$
is separately alternating in the two sets of vectors. Its table is indexed by two $j$-subsets of the coordinate indices. This is the class used in [Decoding binary tensor derivatives from a noisy matching bit](../TensorFrameDecisions/WeakParity.md). Write $c(P,F)=\mathbb E(-1)^{P+F}$ for correlation under uniform independent inputs, including any coins of the bit oracle $P$.

**List theorem.** Let $j$ be sufficiently large, $j\le\lfloor(\log_2 n)/100\rfloor$ and $1\ge\delta\ge2^{-j/2}$. Given $P$ on $V^j$, a randomized algorithm outputs at most $\lceil32/\delta^2\rceil$ elements of $\mathcal C_j$. For each $F\in\mathcal C_j$ with $c(P,F)\ge\delta$, its inclusion probability is at least $.999$. Its cost, with worst oracle time $T$, is at most
$$
             (1+T)\,n^{O(j)}2^{O(2^{27j})}.
$$
In particular the overhead is $2^{O(\sqrt n)}$, and at $j=O(\log\log n)$ it is quasipolynomial. One may use a dyadic lower bound as the threshold, or round down to a power of two at a constant loss in the estimates. The stated list bound uses the supplied threshold.

The advantage of using many free slices at once is that every nonzero difference contains a copy of the matching polynomial of side $j$. This changes the list size dramatically. At degree two the constant-zero oracle has correlation $1/16$ with exponentially many distinct forms. Indeed take a wedge of two coordinate functionals in $Y^*$ and the wedge of the first coordinate with any nonzero combination of the remaining coordinates in $Z^*$. Their product on rank-one arguments gives a bilinear form on matrices of rank four, so averaging the last input gives exactly this correlation. No comparable obstruction persists at the thresholds of the theorem.

## 1. Separation, including arbitrary translations

On a matrix space of any two side lengths at least $j$, consider sums of separately alternating forms over all subsets of the $j$ arguments, including a constant. Call the component using all arguments the top form. This class is closed under translating arguments independently, with the same top form. Contraction in fixed matrix slots preserves separate alternation in the other slots by expansion into rank-one summands.

Two such sums with different top forms have absolute sign correlation at most
$$
                 \beta_j=|\mathbb E (-1)^{D_j}|=O(2^{-2j}),       \tag{1}
$$
where $D_j$ is binary perfect matching parity on $j$ square matrices of side $j$. The last bound is the bias estimate in [Full flattening ranks of the characteristic-two determinant gradient](../TensorGradientRanks/Gradient.md).

Here is the reduction to that estimate. Choose a row set and a column set of size $j$ where the top difference has coefficient one. Restrict each argument to the resulting block after fixing the entries outside arbitrarily. The new top difference is exactly $D_j$, by the permutation expansion using the two alternating laws. The remaining terms separately have degree at most one in each matrix argument and each misses some argument. For any given argument write the difference as $L(x)+C$, with $L$ linear in this argument and $C$ independent of it. Averaging the sign over $x$ gives $(-1)^C{\bf1}_{L=0}$. Taking the absolute value of the full average therefore costs at most the average sign after deleting $C$. Repeat through all arguments. Only the top difference survives. This proves (1) uniformly in the fixed entries outside the block and hence also on the whole space.

Consequently the number of **distinct top forms** attained by sums with correlation at least $\delta/4$ with any fixed randomized oracle is at most $32/\delta^2$. Select one sign per top form. The squared norm of the sum of $l$ such signs is at most $l+l(l-1)\beta_j$. Its inner product with the conditional expected oracle sign is at least $l\delta/4$. Apply Cauchy–Schwarz and $\beta_j\le\delta^2/32$ for large $j$.

## 2. Recovering a list on a small rectangle

For $b=12j$ or $13j$, independently choose uniform $b$-dimensional spaces $U\le Y$ and $W\le Z$. Take independent uniform offsets $A_i\in V$ and restrict the inputs of $P$ and $F$ to
$$
                       A_i+U\otimes W\qquad(1\le i\le j).
$$
The true restricted function is a sum as in §1. Its correlation with this restricted oracle exceeds $\delta/2$ except with probability $O(2^{-b}\delta^{-2})$. Indeed apply Fourier orthogonality in the offsets to the sign product averaged over oracle coins. The constant coefficient is the global correlation, and the total squared Fourier mass is at most one. A nonzero character survives averaging over the rectangle only if one prescribed nonzero bilinear form vanishes on $U\times W$, by taking any nonzero component of its frequency. The probability that $U$ lies in its left kernel is at most $2^{-b}$ by sequential selection. Otherwise $W$ must lie in a proper hyperplane, again costing at most $2^{-b}$. The expected squared deviation is at most $2^{1-b}$, proving the claim by Chebyshev.

Use arbitrary bases of the rectangle and enumerate all sums from §1. There are at most $2^d$ candidates for
$$
         d=\sum_{i=0}^j {j\choose i}{b\choose i}^2
                           \le 2^{j+2b}\le 2^{27j}.
$$
Estimate correlations using independent uniform samples of the restricted oracle. With $O((d+j)\delta^{-2})$ samples, the bounded sample mean inequality and a union bound give simultaneous error at most $\delta/8$ except with probability $2^{-12j}$ by taking a sufficiently large constant. Keep distinct top forms whose estimated correlations for some completion are at least $3\delta/8$. Abort with the empty list if its size exceeds the theorem cap. Except with probability $O(2^{-11j})$ the list includes the restricted top form of $F$ and is contained in the intrinsic list from §1 at threshold $\delta/4$. The intrinsic list is a property of the spaces and the offsets, independent of their chosen bases. This last distinction will allow the same small rectangle to identify compatible answers from numerous extensions.

## 3. Distinguishing top forms by a common restriction

For a nonzero alternating $j$-form on any binary vector space, possibly with values in another vector space, restriction to a uniform $a$-space, $a\ge j$, is zero with probability at most $2^{j-a}$. For a proof, successively contract by random vectors, using a vector only when the contraction remains nonzero. At remaining degree $r$, the contraction map has rank at least $r$ by evaluating on any tuple with nonzero value and testing against the complementary tuples. Thus each independent uniform trial has conditional success probability at least $1-2^{-r}$. After $a$ trials the chance of failing to reach degree zero is bounded by the corresponding probability of failing to span a binary $j$-space with $a$ uniform vectors, since the latter process at deficiency $r$ has exactly these success probabilities. That failure costs at most $(2^j-1)2^{-a}$ by testing hyperplanes. Extend the span of the $a$ trial vectors uniformly to dimension $a$ to obtain the assertion by symmetry. Apply this result first to rows and then columns. A nonzero top form disappears on a random pair of $a$-spaces with probability at most $2^{1+j-a}$.

Choose a uniform pair of seed spaces $U_0,W_0$ of dimension $12j$ and compute their list once as in §2. To evaluate the true top form on an ordered tuple of rank-one arguments $y_i\otimes z_i$, extend the seed spaces by adjoining the respective $j$ vectors in each mode. If either resulting dimension differs from $13j$ report failure for that evaluation. Otherwise use §2 with fresh offsets and samples. For each seed candidate, use the unique extending top form in the larger list if it exists, returning its evaluation on the tuple. Treat absence or ambiguity as failure.

Suppose the vectors in this evaluation are independent uniform draws before the dimension check and independent of the seed spaces. Failure of the check costs $O(2^{13j-n})$. Conditional on full dimensions, the larger spaces are uniform and the seed spaces conditional on them are uniform subspaces of dimension $12j$. The new offsets are independent. Analyze the evaluation using the **true** seed restriction, regardless of whether it was listed at the initial step. Each incorrect top form in the intrinsic larger list agrees with this restriction with probability at most $2^{1-11j}$ by the preceding argument. This does not condition on any estimated list. By §2 and the list cap, the unconditional probability of error or failure is $O(2^{-10j})$.

## 4. Recovering all coefficients

Markov's inequality shows that except on seed spaces of probability $O(2^{-6j})$, the last evaluation procedure using the true seed restriction has error or failure at most $2^{-4j}$ on uniform tuples. Also, the initial seed list contains this restriction except with probability $O(2^{-11j})$.

Fix such successful seed data. For each desired coefficient one has a prescribed tuple of $2j$ coordinate vectors, in the two modes. Split each vector $v$ as $u+(v+u)$ with independently sampled uniform $u$. Expand by multilinearity in all $2j$ vectors. The $2^{2j}$ evaluations each have the required uniform marginal distribution conditional on the seed data. Use fresh procedure coins. For the true seed candidate the sum gives the correct coefficient except with probability at most $2^{-2j}$, counting any failed evaluation as an error. Repeat the splitting and evaluation independently $O(j\log n)$ times and take a majority, using a fixed bit on failure. With a sufficiently large constant the probability of any wrong coefficient among at most $n^{2j}$ is below $.0001$. Do this for each seed candidate, returning the corresponding tables. The seed list size bounds the output size. This proves the probability claim for large $j$.

Each table operation, including substitution and evaluation by the permutation formula, fits in $n^{O(j)}$ time per candidate sum. Enumeration and all repetitions therefore satisfy the stated bound. Select the seed spaces by drawing independent basis tuples and rejecting dependence, with constant probability of success in each mode. Cap the attempts at $O(j)$ for failure probability below $2^{-11j}$. This completes the proof.

**Scope.** The list theorem permits arbitrary oracle errors subject only to aggregate correlation. It is a local decoding result. Turning it into a fast algorithm for comparing unmarked tensors additionally requires an algorithm supplying informative predictions. The conclusion alone does not construct one.
