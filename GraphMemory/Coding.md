# Information across cuts in optimal graph codes

Let $`G`$ be a nonempty finite simple graph. Equal or adjacent letters are confusable. A code is a set of words with no two distinct members confusable in every coordinate. Its maximum size at length $`n`$ is $`\alpha(G^n)`$ for the strong power. Use binary logarithms and put $`C=\log\Theta(G)=\sup_n n^{-1}\log\alpha(G^n)`$, also the limit by concatenation.

For a stationary law $`\mu`$ write $`h`$ for its entropy rate and $`D_G(\mu)`$ for twice $`h`$ minus the maximum entropy rate of a stationary confusable self-coupling. The maximum exists by compactness and upper semicontinuity. We measure how much information needs to be shared to make successive blocks independent. This gives a memory lower bound at any optimizer, including ones without a finite-state presentation.

We prove three results.

* At every length the code deficit at a maximizing law is bounded by the shared information. Thus an effective upper rate of decay of the normalized cost at even one optimizer suffices for computable ordinary capacity.
* On one graph every optimizer requires order at least $`\sqrt n`$ bits per block. A mixing optimizer attains this order, and we determine its leading constant.
* On that same graph mixing optimizers can have sublinear cost with arbitrarily slow decay after normalization. The construction can be computable when the prescribed comparison sequence is effectively null.

## A block measure of common information

Fix $`n`$. Write $`X_1,\ldots,X_k`$ for consecutive blocks of $`n`$ letters under $`\mu`$. Set

```math
W_{n,k}=\inf_Z I(X_1,\ldots,X_k;Z)
```

over representations making these blocks conditionally independent given $`Z`$, without changing their joint law. This is the multiple-block analogue of [Wyner's common information](https://doi.org/10.1109/TIT.1975.1055346). Equivalently use a random list of $`k`$ probability vectors on the block alphabet, then draw each block independently from the corresponding vector. Indeed we can replace $`Z`$ by the conditional probability vectors preserving the conditional laws and cost.

The limit $`W_n=\lim_k W_{n,k}/k`$ exists. If $`B_k`$ is the maximum expected sum of entropies of the $`k`$ probability vectors in such a representation, then

```math
W_{n,k}=H(X_1,\dots,X_k)-B_k,\qquad
W_n=nh-\inf_k B_k/k.
```

Compactness gives the maximum, and restriction to two consecutive groups shows subadditivity of $`B_k`$. In fact the infimum of $`B_k/k`$ equals the **maximum** of $`\mathbb E H(P_0)`$ over stationary processes of probability vectors $`(P_j)_{j\in\mathbb Z}`$ whose conditionally independent draws have the specified stationary block law. Restriction gives one bound. For the converse concatenate independent optimal lists of length $`k`$ and randomize the origin modulo $`k`$. Any weak limit gives the required representation since each fixed window meets a boundary with probability tending to zero, and the output cylinder probabilities are integrals of continuous products. The expected one-site entropy converges by continuity.

### The finite bound and the variational identity

On a finite graph $`T`$ any law $`p`$ admits a confusable self-coupling of mutual information at most $`\log\alpha(T)`$. Delete null letters and let $`B`$ be the closed adjacency matrix. An entropy-maximizing coupling has the form $`Q_{ij}=u_i B_{ij}u_j`$ with $`u_i>0`$. Indeed there is a strictly positive coupling on the allowed entries, by putting small equal masses on each oriented edge and completing the diagonal. Thus the maximizer is positive there by the infinite entropy derivative at zero. The row and column multiplier equations give a product of two factors, and symmetry by uniqueness allows taking their geometric means. Consequently

```math
I_Q=2\sum_i p_i\log(u_i/p_i)\le 2\log\sum_i u_i\le \log\alpha(T).
```

For the last inequality $`u^\top Bu=1`$. Moving the combined mass on an adjacent pair to one endpoint can be done without increasing this quadratic form, since at fixed combined mass it is affine in the split. Continue to independent support and use Cauchy–Schwarz.

The least mutual information $`d_l`$ of confusable couplings on $`l`$ consecutive letters satisfies $`d_l/l\to D_G(\mu)`$. Indeed the largest joint entropy divided by $`l`$ dominates the optimum stationary joining entropy rate. Concatenating independent optimal paired words with a uniform random origin and taking a weak limit along a subsequence realizing the upper limit gives the opposite bound, by entropy upper semicontinuity and convergence of both marginals on fixed windows.

This proves $`D_G(\mu)\le C`$. Equality of the supremum with $`C`$ is immediate for complete graphs. Otherwise choose two nonconfusable letters. On the period $`N=L^2`$ put one at residues $`0,\ldots,L-1`$ and the other at $`L,2L,\ldots,(L-1)L`$. Their differences and negatives cover all nonzero residues, since the positive differences fill $`1,\ldots,L^2-L`$. Fill the $`(L-1)^2`$ remaining positions in each period with independent uniform choices from a maximum code of that length, and randomize the origin uniformly. Every two confusable sequences in the support have the same origin by the markers, then identical words by the code. The joining is diagonal, so $`D_G`$ equals the entropy rate $`\log\alpha(G^{(L-1)^2})/N`$. Send $`L`$ to infinity.

### The cut inequality

Let $`\mathcal P`$ be any partition of the block alphabet. Write $`J`$ for the part containing $`X_1`$, and $`a_j`$ for the maximum code size restricted to part $`j`$. Then

```math
nD_G(\mu)\le W_n+H(J)+\mathbb E\log a_J. \tag{1}
```

Share $`Z`$ on both sides of a length-$`kn`$ coupling. Given $`Z`$, couple each pair of blocks independently by first sharing its partition part and then applying the finite bound within that part. One may take a finite $`Z`$ by convex decomposition of the vector of joint probabilities together with the conditional entropy. The total mutual information is at most $`I(X_1,\ldots,X_k;Z)`$ plus the conditional mutual information between the two lists. The latter is bounded by $`k(H(J)+\mathbb E\log a_J)`$ by stationarity and conditioning reducing entropy. Divide by $`k`$ and pass to the limit.

In particular the trivial partition yields

```math
nD_G(\mu)\le W_n+\log\alpha(G^n). \tag{2}
```

Call $`\mu`$ maximizing when $`D_G(\mu)=C`$. If at such a law $`W_n/n`$ has any computable upper bound tending to zero, then $`C`$ is computable by (2) and the lower bound from finite code sizes. No procedure for the law itself is needed.


## A graph with a sharp minimum order of growth

Use the complementary pair of [Chen, Chen, Liang, Mao and Zuoning, Appendix B.2](https://arxiv.org/pdf/2612.24294#page=49). On the $`63`$ nonzero vectors of $`\mathbb F_2^6`$ use the nondegenerate alternating form

```math
B(x,y)=x\cdot y+\Big(\sum_i x_i\Big)\Big(\sum_i y_i\Big).
```

Its matrix squares to the identity. In $`P`$ distinct letters are distinguishable when $`B=1`$, in $`Q`$ when $`B=0`$. Let $`G=P\sqcup Q`$, recording membership by signs $`+1,-1`$. Put $`A=\frac12\log63`$ and $`t=A-\log7>0`$. For a fixed sign word with sum $`S_n`$, the maximum size restricted to that word is

```math
63^{(n-|S_n|)/2}7^{|S_n|}=2^{nA-t|S_n|}. \tag{3}
```

Here is a proof. The six unit vectors and their sum have pairwise form value one. The seven nonzero vectors spanned by $`e_1+e_2,e_3+e_4,e_5+e_6`$ have pairwise value zero. Each graph therefore has a seven-clique and a seven-code. Each is transitive since for $`B(x,y)=1`$ the isometry $`v\mapsto v+B(v,x+y)(x+y)`$ sends $`x`$ to $`y`$, and distinct orthogonal vectors admit an intermediate vector pairing to one with both by nondegeneracy. Restricting one position to a random automorphic image of a seven-clique retains an expected fraction $`1/9`$ of a code. That position can then be deleted without loss of separation.

On $`l`$ identical signs the code size is at most $`7^l`$ by taking tensor powers of a matrix with diagonal ones, zeros on distinguishable pairs, and rank at most seven. Indeed the code restriction of the tensor power is an identity matrix. For $`P`$ use the binary matrix $`1+B`$. For $`Q`$ identify $`x`$ with the even subset of eight positions having indicator $`(x,\sum_i x_i,0)`$ in binary. Complement the six-sets. All representatives remain distinct, with no complementary pair, and intersection parity is unchanged and agrees with $`B`$. For two-sets $`i<j`$ take $`2(e_i-e_j)`$ and for four-sets take $`2\mathbf 1_S-\mathbf 1`$. These real vectors have squared norm eight and lie in the zero-sum hyperplane. Distinct sets with even intersection give orthogonal vectors. For two four-sets this uses the exclusion of complementary pairs. Use their Gram matrix divided by eight.

Delete all minority signs by the clique estimate and apply the bound for the remaining signs. This gives (3) since $`9\cdot 7=63`$. Conversely pair opposite signs using equal labels in each pair, with all $`63`$ possibilities, and take seven-codes on all leftovers. Distinct sign words are separated. Summing (3) gives $`C=1+A`$ by the $`2^{n-o(n)}`$ words with $`|S_n|\le1`$.

For any stationary law let $`\sigma`$ be its sign process. Sharing the whole sign string in a finite coupling and applying the finite bound in each part gives

```math
d_n\le H(\sigma_1,\ldots,\sigma_n)+nA-t\mathbb E|S_n|.
```

Thus $`D_G\le h(\sigma)+A`$. Every maximizing law has independent fair signs by the equality case of the binary entropy bound. Applying (1) to the sign partition now gives, for **every** maximizer,

```math
W_n\ge t\mathbb E|S_n|=t\sqrt{2n/\pi}+O(1). \tag{4}
```

Here and below we use the elementary identity $`\mathbb E|S_n|=n2^{1-n}\binom{n-1}{\lfloor(n-1)/2\rfloor}`$, obtained by telescoping adjacent binomial coefficients, and Stirling's formula.

## Maximizers with long color transport

Take independent fair signs on the integer line. Pair each plus with the first subsequent minus at which the sum starting at that plus returns to zero. Recurrence of the simple symmetric walk in both directions gives a perfect matching almost surely. This is the ordinary last-in first-out stack matching.

Fix any sequence of nonnegative integers $`k_j`$ for $`j\ge0`$. Give each plus level $`j`$ if it is followed by exactly $`j`$ minuses before the next plus. A site is a plus of level $`j`$ with probability $`2^{-j-2}`$, and each level occurs infinitely often in both directions almost surely by independence on disjoint windows. Permute the pluses by sending each to the $`k_j`$-th subsequent plus of its level, leaving it fixed if $`k_j=0`$. Pair the original plus with the stack partner of its image. These new pairs still point strictly forward from plus to minus.

Given the signs, assign independent uniform labels from the $`63`$ vectors to the pairs, one common label per pair. This law is mixing as a shift-equivariant factor of independent signs and colors. For example place an independent color on each intermediate plus, meaning the image in the permutation, and use that color on both final endpoints. Each output site uses almost surely finite inspection. If the sequence $`k_j`$ is computable, then so is the law, since finite witnesses for each output cylinder and its complement can be enumerated and together have probability one.

In any stationary confusable self-coupling, the signs agree, hence so do the matchings. Changing a pair color would distinguish the two sequences at one of its two endpoints. Thus only the diagonal joining is possible. Reading the signs and the plus colors shows $`h\ge 1+A`$. Therefore $`D_G=h=C`$.


### The cost of transport

Let $`r_n`$ be the expected number of unmatched pushes after stack cancellation inside one block. By reversal this is the expectation of $`\max_{0\le i\le n} S_i`$, with $`S_0=0`$. Reflection after the first hit of $`m\ge1`$ gives

```math
\mathbb P(\max S_i\ge m)=\mathbb P(S_n\ge m)+\mathbb P(S_n>m),
\qquad
r_n=\mathbb E|S_n|-\mathbb P(S_n\ge1)=\sqrt{2n/\pi}+O(1).
```

Let $`N_{j,n}`$ count pluses of level $`j`$ in the block, using the full signs even beyond the block. Set $`g_n=\sum_j\mathbb E\min(k_j,N_{j,n})`$. We claim

```math
(\log63)\max(r_n,g_n)\ \le\ W_n\ \le\
(\log63)(r_n+g_n)+O(\log^2(n+1)). \tag{5}
```

**Lower bound.** Use a stationary optimal probability-vector representation as above and condition on the whole vector process. Further conditioning on the full sign process preserves conditional independence between blocks, since the extra observations are local to individual blocks. The local conditional law depends only on the vector process and the signs of that block. For each pair across two blocks, its two endpoint colors are then conditionally independent and equal almost surely, hence conditionally deterministic. Consequently the conditional entropy of a block given the vector process is at most $`n`$ bits of signs plus $`\log63`$ times the expected number of final pairs contained entirely inside it.

Subtract this bound from $`nh=n+\frac n2\log63`$. The difference equals $`\log63`$ times the expected number of pluses sent to external minuses. Every internal final pair uses a distinct internal stack pair, because the intermediate plus lies between its endpoints, possibly at the first endpoint. Thus the expected number sent outside is at least $`r_n`$. Moreover at each level the last $`\min(k_j,N_{j,n})`$ pluses are sent to intermediate pluses beyond the block, hence to external minuses. This proves the lower bound.

**Upper bound.** The private randomness of a block consists of its signs and one independent uniform intermediate color per plus in that block. These private variables are independent across blocks. Expose the following local sign summaries for all blocks.

* Give the lengths of the initial and final runs of minuses and the numbers of unmatched pushes and pops after internal stack cancellation.
* Give all counts by level of pluses except the last plus, so that these counts use only internal gaps.

These summaries have entropy $`O(\log^2(n+1))`$ per block. Indeed the first $`\lceil 2\log(n+1)\rceil`$ levels cost at most $`\log(n+1)`$ bits each. The remaining counts are determined by indicators at each possible site of each such level with the next plus internal. Their total entropy is bounded by $`n\sum_{j\ge\lceil 2\log(n+1)\rceil}h_2(2^{-j-2})=O(\log(n+1))`$, using binary entropy $`h_2`$.

From all summaries one knows every level count, including the last plus by looking ahead to the next nonempty block of pluses. One also knows which external ordinal indices correspond under both matchings. For the level permutation one counts forward at fixed level across blocks. For the stack one cancels the residual words of unmatched pops followed by unmatched pushes, in their stack order.

Each block now exposes two ordered lists of intermediate colors, one on the first $`\min(k_j,N_{j,n})`$ pluses of each level and one on all unmatched stack pushes. Their combined conditional entropy given all summaries is at most $`(r_n+g_n)\log63`$ on average since list lengths are known. Write $`Z`$ for all public summaries and lists. Given the summaries the private blocks are still independent. Each list is then a function of just one private block and the summaries, so independence persists given $`Z`$. Each visible block is a function of its own private block and $`Z`$. Indeed a plus whose intermediate site is external reads its color from a first list, and a minus whose stack source is external reads from a second list. Thus the visible blocks are conditionally independent.

Conversely a visible block and $`Z`$ recover its private randomness. A local intermediate color is read either at its internal stack minus or from its own block's second list. Hence the visible conditional entropy given $`Z`$ is at least the private conditional entropy. The latter starts from $`nh`$ bits and loses at most the entropy of the local summary and the indicated conditional cost of the two local lists. Other summaries are independent of the private block, and other lists give no further information once all summaries and the local lists are known. By the stationary representation formula this proves (5).

When all $`k_j=0`$ only the unmatched push and pop counts and the second list are needed. The resulting sharper conclusion is

```math
W_n=(\log63)\sqrt{2n/\pi}+O(\log(n+1)).
```

Thus (4) has sharp order across maximizers.

### Arbitrarily slow decay on the same graph

For every choice of shifts, $`g_n/n\to0`$ by dominated convergence since each fixed summand after normalization tends to zero and is bounded by $`2^{-j-2}`$. Thus $`W_n/n\to0`$. Given any nonnegative null sequence $`\varepsilon_n`$, choose strictly increasing $`k_i`$ so large that $`\varepsilon_n\le(\log63)2^{-i-3}`$ for every $`n>k_i`$. Whenever $`k_{j-1}<n\le k_j`$, the level $`j`$ term gives $`g_n/n\ge2^{-j-2}`$. Hence $`W_n/n\ge\varepsilon_n`$ eventually. The shifts can be chosen computably given a computable modulus of convergence.

This separates the cost of a particular maximizing law from the complexity of the graph's capacity. All the laws above maximize the same explicit computable capacity. The sufficient criterion (2) needs control of just one maximizing law.
