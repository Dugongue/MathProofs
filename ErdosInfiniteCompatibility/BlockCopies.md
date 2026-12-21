# Simultaneous avoidance in arbitrary binary blocks

Let $k_i$ be positive integers with $k_{i+1}\ge\lambda k_i$ for some $\lambda>1$ and $A=\{2^{-k_i}:i\ge1\}$. Consider a set of reals in $[0,1)$ obtained by independently forbidding some words in each of a sequence of disjoint binary digit blocks. The forbidden words in a block can be chosen arbitrarily. The following is an embedding result for this class of hosts. It makes no assertion that a general positive-measure set contains a host of this form.

## Theorem

Write the blocks in order as $B_n=(d_n,e_n]\cap\mathbb Z$, with $d_n\ge0$, $e_n=d_n+L_n\le d_{n+1}$ and $L_n\ge1$. Let $F_n\subseteq\mathbb Z/2^{L_n}\mathbb Z$ be the forbidden block values, interpreted as integers in binary with the most significant bit first. Use the expansion ending in zeros for dyadic rationals. Let $E$ consist of those $x\in[0,1)$ passing every test. Delete empty tests and suppose $0<p_n=2^{-L_n}|F_n|<1$. Put
$$
 r(L)=1+\#\{i:k_i\le L\},\qquad r_n=r(L_n).
$$
Suppose
$$
 \sum_n p_n<\infty,\qquad p_n=O(2^{-\epsilon r_n})\quad\text{for some }\epsilon>0.
 \tag{1}
$$
Then for every sufficiently large integer $K$ the set
$$
 \{(x,t)\in E\times[1,2]:x+2^{-K}t A\subset E\}
 \tag{2}
$$
has Hausdorff dimension two.

In particular, if $p_n\le L_n^{-c}$ for a fixed $c>0$, only $\sum_n p_n<\infty$ is needed. This last sum is exactly the positive-measure condition for a product of nonempty allowed alphabets. It covers a bounded number of forbidden words in each block, with arbitrarily slow summable decay and no spacing condition beyond disjointness.

The proof uses the asymmetric Lovász local lemma. A single block may meet a very large number of rows. We prepare two possible choices for its digits of $x$. We require every row except one to be safe with both choices. The distinguished row is allowed to rule out one candidate and thereby determine the final choice. A second moment in the two candidates makes this last test inexpensive. To show that one distinguished row per block suffices, we count pairs of rows with unusually large interactions using the separation of the depths $k_i$.

## 1. Preparing the digit choices

If there are only finitely many blocks the assertion follows by using an interval. Otherwise $L_n\to\infty$. Work with a tail of the blocks, to be specified below. Choose and fix a prefix of length $d_N$ satisfying all earlier tests, where $N$ starts the tail. In the first tail block require its word to be in the lower half of the alphabet. This leaves room to increase $x$ by less than $2^{-d_N-1}$ without changing the fixed prefix. Take $K$ large enough that $2^{1-K-k_1}<2^{-d_N-1}$. No estimate below depends on further increasing $K$.

At one block omit subscripts, put $M=2^L$, and form
$$
 D=F-\{0,1,2\}\subseteq\mathbb Z/M\mathbb Z.
$$
There is a set of at least $3M/4$ words $u$ satisfying
$$
 u\notin D,\qquad
 \#\{0\le h<2^{r+1}:u+h\in D\}\le C p\,2^{r+1}\qquad(0\le r<L),
 \tag{3}
$$
where $C$ is absolute and the tail is chosen so $Cp<1$. Indeed, mark all starts of cyclic intervals of length at most $M$ having density of $D$ above $Cp$. Greedily select disjoint such intervals in decreasing length. Tripling each selected interval covers the starts of all discarded intervals. The total length of the selected intervals is at most $|D|/(Cp)$, giving the assertion for $C$ sufficiently large. The test on singletons removes $D$. Even with the lower-half requirement in the first block, at least $M/4$ words remain.

Write $t=1+U$, initially with uniform $U\in[0,1)$. Put
$$
 s_{n,i}=d_n-K-k_i,\qquad R_{n,i}=e_n-K-k_i.
$$
The row is active at this block if $R_{n,i}>0$. Its window of random bits is
$$
 W_{n,i}=(s_{n,i},R_{n,i}]\cap\mathbb Z_{\ge1}.
$$
When the row is inactive, the added amount in block units is less than $2$. The tail of $x$ after the block adds less than $1$, so (3) already ensures safety. For active rows the integer part of the increment in block units is
$$
 H_{n,i}=\lfloor 2^{R_{n,i}}(1+U)\rfloor\bmod 2^{L_n}.
$$
This depends only on the bits in $W_{n,i}$. For $s_{n,i}\ge0$ it is uniform on the alphabet. For $s_{n,i}<0$ it is uniform on the integers in $[2^{R_{n,i}},2^{R_{n,i}+1})$.

In each block we will distinguish at most one active row, using only window positions and the numbers $p_m$. Sample two candidates independently, uniformly from the words obtained in (3) with the lower-half restriction where applicable. In a distinguished row require **at least one** candidate $u$ to satisfy $u+H_{n,i}\notin D_n$. The probability over both candidates and $U$ that this fails is at most $(12p_n)^2$, since for fixed $U$ at most $3p_n 2^{L_n}$ words are bad. Condition the pair of candidates on the requirement that the failure probability over $U$ be at most $288p_n^2$. By Markov's inequality this conditioning retains at least half of the choices. Do this independently for each block. Without a distinguished row there is no conditioning. Each individual candidate now has probability at most $8\cdot 2^{-a}$ of any specified prefix of $a$ bits.

For fixed candidates let $A_{n,i}$ denote a failure of the distinguished requirement, and in all other active rows let the event mean that **either** candidate has $u+H_{n,i}\in D_n$. From (3) and the conditioning,
$$
 \Pr_U(A_{n,i})\le
 \begin{cases}
 C_0p_n^2 &\text{in a distinguished row},\\
 C_0p_n &\text{otherwise}
 \end{cases}
 \tag{4}
$$
for an absolute constant $C_0$. Avoiding the events permits a choice of words of $x$ that works for every row, since the possible carry from later digits was included in $D_n$. In particular the same choice works even if digits in later blocks are chosen adaptively.

## 2. Counting overlaps

All sums below are on the chosen tail. Define
$$
 B=\sum_n p_n,\qquad
 P_r=\sup\{p_n:r_n=r\},\quad r\ge1
$$
with empty supremum zero. By (1), $P_r\le C_\epsilon 2^{-\epsilon r}$. As the tail recedes $B\to0$ and $P_r\to0$ for each fixed $r$. We use $C_1,C_2,\ldots$ for constants depending only on $\lambda$.

For each bit $h\ge1$,
$$
 \sum_{m,j: \ h\in W_{m,j}} p_m
 \le B+C_1\sum_{r\ge1}rP_r=:P.
 \tag{5}
$$
Indeed $K+h+k_j\in B_m$, so each $j$ occurs with at most one $m$. For any $m$ admitting two or more $j$, the largest such $k_j$ is at most $\lambda L_m/(\lambda-1)$ by the gap to the second largest. In group $r_m=r$ we have $L_m<k_r$, so all these $j$ together have at most $r+O_\lambda(1)$ possible values. This proves (5), with $P\to0$ as the tail recedes.

For $a=(n,i)$ set
$$
 \beta_a=\sum_{(m,j)\ne a: \ R_{m,j}\in W_{n,i}}p_m .
$$
Every window meeting $W_{n,i}$ either ends inside it or contains $R_{n,i}$. Hence the sum of $p_m$ over other intersecting windows is at most $\beta_a+P$. Also,
$$
 \beta_a\le C_2rB\qquad (r_n=r),
 \tag{6}
$$
by counting depths in an interval of length $L_n$ for each $m$. Indeed, there are fewer than $r_n$ depths up to $L_n$, and gaps among the larger depths are at least $(\lambda-1)L_n$.

Fix a constant $0<\theta<1$. Call an event exceptional if $\beta_a>\theta$. In each block distinguish one exceptional event if there is one. We claim that when $B$ is sufficiently small in terms of $\lambda,\theta$, the number of **nondistinguished** exceptional events in group $r$ is at most
$$
 C_3\theta^{-2}r^4 B^2 .
 \tag{7}
$$
First consider two distinct exceptional events $a=(n,i)$ and $a'=(n,i')$ before distinguishing a row. Expand $\beta_a\beta_{a'}$ using indices $(m,j)$ and $(m',j')$. Choose a fixed positive integer $D$ with $\lambda^{-D}<(1-1/\lambda)/4$. Discard terms in which $j$ or $j'$ is within $D$ of $i$ or $i'$ or in which $|j-j'|\le D$. In each factor the sum at any prescribed depth index is at most $B$. The total discarded weight is therefore at most $C_D B(\beta_a+\beta_{a'})$, less than half of the product for the stated smallness of $B$.

For fixed $m,m'$, every remaining term requires
$$
 \left|k_i-k_{i'}-k_j+k_{j'}-(e_{m'}-e_m)\right|\le k_r .
 \tag{8}
$$
This follows by placing both $e_m+k_i-k_j$ and $e_{m'}+k_{i'}-k_{j'}$ in $(d_n,e_n]$. For any nonempty subset of the four signed terms, the absolute sum is at least $c_\lambda$ times the largest magnitude. Indeed only the terms with indices $i,i'$ can be close in index, and if the largest belongs to this pair the other is at most $1/\lambda$ times as large. All remaining terms are at most $\lambda^{-D}$ times as large. If the largest index is $j$ or $j'$, this latter bound holds for all the others.

Consequently (8) allows at most $C_4r^4$ ordered quadruples. To see this, consider a remaining target $T$ with tolerance $k_r$. If $|T|\le2k_r$, the largest remaining magnitude is at most $3k_r/c_\lambda$, with $O_\lambda(r)$ choices. Otherwise it is between $|T|/8$ and $2|T|/c_\lambda$, with $O_\lambda(1)$ choices. Select the largest magnitude and its position, subtract its signed value and repeat. Each quadruple fixes at most one $n$ since $e_m+k_i-k_j$ belongs to its block. Summing with weights $p_m p_{m'}$ bounds the number of ordered pairs of exceptional events in the same block by $2C_4\theta^{-2}r^4 B^2$. Every nondistinguished exceptional event belongs to such a pair. This proves (7).

## 3. The local lemma and the dimension estimate

Assign to each event $a=(n,i)$ the number
$$
 z_a=D_0 p_n^{1+\delta_a}\exp(4D_0\beta_a)
 \tag{9}
$$
where $\delta_a=1$ for a distinguished event and zero otherwise, with $D_0=4C_0$ enlarged if necessary so $D_0\ge1$. Take $\theta=(\log 2)/(4D_0)$, so $z_a\le2D_0 p_n$ outside the exceptional events. The same bound holds on all distinguished events for a sufficiently far tail since $\sup_r P_r\exp(4D_0 C_2rB)\to0$ by (1) and (6). Here the extra factor $p_n$ in (4) absorbs the exponential.

By (6) and (7), the sum of $z_a$ over all nondistinguished exceptional events is at most
$$
 Q=C_5 B^2\sum_{r\ge1}r^4 P_r\exp(4D_0 C_2rB).
 \tag{10}
$$
For a sufficiently far tail this converges and tends to zero by the exponential bound on $P_r$. Thus all $z_a<1/2$, and the sum of $z$ over the neighbors of $a$, with adjacency meaning intersecting windows, is at most $2D_0(\beta_a+P)+Q$. Consequently
$$
 z_a\prod_{a'\sim a}(1-z_{a'})
 \ \ge\ D_0 p_n^{1+\delta_a}\exp(-4D_0P-2Q)
 \ \ge\ C_0 p_n^{1+\delta_a}.
$$
This verifies the asymmetric local lemma for each finite subfamily.

We recall the short conditional-probability argument. For a finite set of avoided events $S$ not including $a$, split $S$ into neighbors and nonneighbors of $a$. Conditioning on avoidance of the nonneighbors leaves $\Pr(A_a)$ unchanged. Conditioning additionally on avoidance of the neighbors increases the upper bound by at most $\prod_{a'\sim a}(1-z_{a'})^{-1}$, by successively applying the inductive bound $\Pr(A_{a'}\mid\text{fewer avoidances})\le z_{a'}$. Starting with the empty conditioning set proves the bound and positivity of all finite avoidance events. The same argument for a cylinder $I$ specifying the first $s$ bits of $U$, under uniform measure conditioned on finite avoidance, gives
$$
 \Pr(U\in I\mid\text{avoidance})\le 2^{-s}
 \exp\left(2\!\sum_{a:W_a\cap[1,s]\ne\varnothing} z_a\right).
 \tag{11}
$$
The sum is $O(1+\log(1+s))$ uniformly. In fact for $L_n\le s$ the possible depths $k_i$ lie in an interval of length at most $2s$, so their contribution off the exceptional set is $O(B(1+\log(1+s)))$. For $L_n>s$ the interval has length at most $2L_n$ and the counting argument of (5) applies. The exceptional contribution is bounded by $Q$.

Take the first finitely many blocks of the tail, sample the lists, condition $U$ on avoidance as above, and then choose the words of $x$ using the distinguished condition. Use fair independent digits for the free positions past the fixed prefix, with further blocks beyond the truncation treated as free. For a specified prefix of $x$ within a touched block, conditional on the lists and $U$ the probability of success is at most twice the fraction of matching list entries. This bound no longer involves $U$, and its expectation over the list is at most $16$ times the uniform probability. Thus for a dyadic square of side $2^{-s}$ in $(x,U)$, applying (11) and then averaging over the independent lists and free digits gives an upper bound
$$
 C_6(1+s)^{C_7}2^{-2s}16^{\#\{n\ge N:d_n<s\}}=2^{-2s+o(s)}.
 \tag{12}
$$
Here the fixed prefix is absorbed into $C_6$, and the block count is $o(s)$ by disjointness and $L_n\to\infty$.

Pass to a weakly convergent subsequence of these laws on the compact square. Enlarging a dyadic square to the interior of a bounded union of neighbors preserves the bound in (12) up to an absolute factor, so the limit has Hausdorff dimension two in the sense that every Borel set of positive mass has dimension two. In particular all the lines where $U$, $x$ or any $x+2^{-K-k_i}(1+U)$ is dyadic carry zero mass. Off those lines any failure of a fixed block test lies in an open set eventually of zero mass. All the countably many tests therefore hold almost surely. The prefix margin ensures the additions are real additions inside $[0,1)$, completing the proof.

## An example with divergent marginal losses

Take $k_i=2^i$, $L_n=\lceil 2\log_2(n+1)\rceil+3$, forbid just the all-zero word, and take $d_n=2^{n^3}$. Then the summed forbidden fractions converge. Yet for any fixed $K$ and $x$, a uniform $t\in[1,2]$ makes the $n$th block uniform whenever $K+2^i\le d_n$. For each $i$ choose the least such $n$. The number of $i$ assigned to $n$ is of order $n^2$, while $p_n$ is of order $n^{-2}$. Consequently
$$
 \sum_i\Pr_t\{x+2^{-K-2^i}t\notin E\}=\infty.
$$
A point leaving $[0,1)$ counts as a failure here. Despite this divergence the parameters of exact simultaneous copies have full dimension. More generally the depths can be increased to exceed any specified finite row counts while keeping the same forbidden alphabets.
