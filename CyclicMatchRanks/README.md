# A graphic-rank series for the Chvátal–Sankoff constant

We give an exact value in absolutely convergent series form for the constant in [ProofAtlas entry 424](https://www.proofatlas.ai/open-problems/#problem-exact-value-of-the-chvatal-sankoff-constant-for-the-longest-common-subsequence-of-random-strings). All the polynomials in the series are independent of the alphabet. They are specified by ranks of bipartite graphs and lengths of cycles on finite tori. Their definition uses no random strings, longest common subsequence scores or limiting constants.

## The formula

Let $n\ge 1$. On $\mathbb Z/n\mathbb Z$ write $d(i,i')$ for the unique member of $\{1,\ldots,n\}$ congruent to $i'-i$. In particular a return costs $n$. Take all nonempty directed simple cycles of pairs of residues, including loops. Thus a cycle $C$ is a list of distinct pairs $(i_k,j_k)$ up to cyclic rotation, with indices taken modulo the list length $r$. Put

$$
 s(C)=\frac{2r}{\sum_{k=1}^r[d(i_k,i_{k+1})+d(j_k,j_{k+1})]}.
$$

For a nonempty set $\mathcal F$ of these cycles form a bipartite graph on two disjoint copies of $\mathbb Z/n\mathbb Z$. Its edges are all pairs appearing in the lists in $\mathcal F$, ignoring repetitions. Write $R(\mathcal F)$ for $2n$ minus the number of connected components, counting isolated vertices. Define the polynomial

$$
 P_n(z)=\sum_{\mathcal F\ne\varnothing}(-1)^{|\mathcal F|+1}
       \left(\min_{C\in\mathcal F}s(C)\right)z^{R(\mathcal F)} .
$$

It has rational coefficients and degree at most $2n-1$, and $P_1(z)=z$. For every integer alphabet size $\sigma\ge 1$ the answer is

$$
 \boxed{\displaystyle
 \gamma_\sigma=\frac1\sigma+
 \sum_{j=0}^{\infty}
 \left(P_{16^{j+1}}(1/\sigma)-P_{16^j}(1/\sigma)\right).}
$$

After the initial term and $J$ differences the error is at most $7\cdot 2^{-J}$, uniformly in $\sigma$. The series converges absolutely with each polynomial evaluated as a finite sum. No rearrangement of individual monomials across levels is asserted. The sizes of the finite sums make this expression unsuitable for numerical precision records.

More generally, for independent strings with a common iid letter law $p$ on a finite or countable alphabet, set $m_k=\sum_i p_i^k$. In $P_n$ replace $z^{R(\mathcal F)}$ by

$$
                  \prod_{B,\ |B|\ge2} m_{|B|},
$$

over the nontrivial components of the graph. Denote the resulting expression by $P_n[p]$. Use $P_1[p]=m_2$ as the initial term. The same formula and error hold. In particular, if two laws agree on $m_2,\ldots,m_{2n}$ their constants differ by at most twice the error in (1) below. This estimate involves no alphabet size.

## Proof

Write $L(a,b)$ for the longest common subsequence length of two independent words of lengths $a,b$ with letter law $p$, and $\ell(a,b)$ for its expectation. Put $a_n=\ell(n,n)$. Concatenation makes $a_n$ superadditive, so $a_n/n$ converges to $\gamma(p)=\sup_n a_n/n$. For $a+b=n$, concatenate an $(a,b)$ pair and a $(b,a)$ pair. Symmetry gives $2\ell(a,b)\le a_n$.

We prove, with natural logarithms,

$$
 -\frac2n-\sqrt{\frac{2\log(n+1)}n}
 \le P_n[p]-\gamma(p)
 \le \frac2n+\sqrt{\frac{2\log(n^2(n+1))}n}.                 \tag{1}
$$

### From cycles to a random variable

Give the $2n$ vertices independent labels of law $p$. Call a cycle present if the endpoints of each of its bipartite edges have equal labels. The probability that all cycles of $\mathcal F$ are present is the product over components above, since each component must be monochromatic. For the uniform law this is $\sigma^{-R(\mathcal F)}$.

Let $S$ be the largest speed of a present cycle, or zero if there are none. For $0<t\le1$, the event $S\ge t$ is the union of the presence events over cycles of speed at least $t$. Inclusion-exclusion and integration over $t$ give $\mathbb E S=P_n[p]$. This is where the minimum in the polynomial enters.

Read each set of labels once in residue order. Any nonempty common subsequence gives strictly increasing lists of positions in both words. Close the list of position pairs cyclically. Each coordinate advances exactly $n$ in total, also for a single match. Consequently $S\ge L(n,n)/n$ for these words. A cycle with several windings can use the labels quite differently from a subsequence of the two words read once.

### Two block estimates

We use the following elementary bound. For $M\ge2$ scores each depending on at most $h$ independent inputs and changing by at most one under a single input change,

$$
 \mathbb E\max_i (X_i-\mathbb E X_i)\le\sqrt{h\log M/2}.
$$

The scores need not be independent. Expose the inputs of one score in sequence. Each increment of its conditional expectation has conditional mean zero and lies in an interval of length at most one by coupling the remaining inputs identically. Its conditional log moment generating function at $t$ is at most $t^2/8$, since the second derivative is a variance under exponential tilting and is at most $1/4$. Thus the expectation of the exponential of the centered score is at most $\exp(ht^2/8)$. Bound the exponential of the maximum by the sum, apply Jensen's inequality, and minimize $(\log M)/t+ht/8$ over positive $t$.

For the upper estimate repeat each word periodically in both directions. Consider all pairs of windows with starting residues chosen independently and lengths $a,b\ge0$ with $a+b=n$. Let $W$ be the largest common subsequence length in these windows. Each score uses $n$ independent letters because each window has length at most one period and the words are independent. Changing a letter costs at most one match. Therefore

$$
             \mathbb E W\le a_n/2+\sqrt{n\log(n^2(n+1))/2}.
$$

Lift any present cycle to increasing integer coordinates, using the positive advances in its definition. Travel from each pair to the next by unit horizontal and vertical steps ending with one matched diagonal step, which is possible because both advances are positive. Count a diagonal as two consecutive unit steps, one in each direction, marked as a single reward. The total number of units in a circuit is a multiple of $n$ because both coordinates return modulo $n$. Cut into blocks of $n$ units. Each cut can split at most one reward. The intact rewards in a block form a common subsequence of the two windows consumed by that block. Thus there are at most $W+1$ rewards per block on average and $S\le2(W+1)/n$. This gives the upper bound in (1).

For the lower estimate take two fresh words of length $N$, with $N$ a multiple of $n$. An optimal common subsequence is represented by a path from $(0,0)$ to $(N,N)$ with unit horizontal and vertical steps and rewarded diagonals. Split and cut as before into $k=2N/n$ blocks. The list of horizontal counts of the blocks has at most $(n+1)^k$ possibilities. For each feasible list the windows are fixed, and the sum of their optimal scores has expectation at most $ka_n/2$. The sum changes by at most one when any of the $2N$ letters is changed, since the windows partition each word. At most $k$ rewards are lost at cuts. Taking the maximum over lists and applying the elementary bound gives

$$
 a_N\le k+ka_n/2+\sqrt{Nk\log(n+1)} .
$$

Divide by $N$ and pass to the limit. Since $P_n[p]\ge a_n/n$, this proves the lower bound in (1).

For $n=16^J$, the larger error in (1) is at most $(2+5\sqrt{J+1})4^{-J}\le7\cdot2^{-J}$. This proves the formula by summing successive differences, and bounds their absolute values by a summable sequence. For a uniform law the probability factor specializes as claimed. The assertion for laws with equal moments follows directly from their identical polynomials at level $n$.

## Context

The classical definition and the convergence of finite word means predate this formula. For the partition and concentration method see [Lember, Matzinger and Torres](https://arxiv.org/abs/1011.2688), who discuss Alexander's rate and more general alignment scores. Periodic comparison is studied in [Doubly-Periodic String Comparison](https://doi.org/10.4230/LIPIcs.CPM.2025.13). For periodic versus random strings see [Periodic words, common subsequences and frogs](https://arxiv.org/abs/1912.03510). For finite-state lower bounds see [Frazier](https://hexagonmath.org/2612.00653v1).

The proposed contribution is the explicit series of graph polynomials and its uniform error estimate, including the extension to collision moments. The formula does not give an elementary closed form or improve published decimal bounds. This is an informal proof pending independent review.
