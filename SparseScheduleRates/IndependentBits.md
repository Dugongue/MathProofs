# Independent bits on sparse schedules

**Inspiration — deckard**

A schedule is a subset of the nonnegative integers. A stationary binary law on $\mathbb Z$ **matches** a schedule if the coordinates selected by the schedule are independent fair bits. Matching a family means matching each member separately. No independence between different tests is required. Rates are entropy rates in bits per site.

## Main result

There is one collection of infinite schedules with ordinary density zero. Even across the entire collection, the number of different length $n$ indicator words is polynomial in $n$. It has the following properties.

1. For every nonempty subfamily the least rate of a matching law is attained. It equals a uniform upper limit of the local rates used to write the schedules.
2. Among computable schedules in this collection the possible least rates are exactly the reals in $[0,1]$ with a $\Sigma^0_2$ strict rational upper cut. Zero-rate feasibility is $\Pi^0_3$-complete on a uniformly computable sequence in the collection.
3. There is a single effective continuous rule producing a schedule $M(e,x,c)$ from an integer and two binary streams. Write $L(\mu,M)$ for matching by a stationary law of rate zero. As sets of indices $e$, the following problems are complete under computable many-one reductions.

| Requirement | Complexity |
|---|---|
| $\forall x\ \exists c\ \exists\mu\ L(\mu,M(e,x,c))$ | $\Pi^1_2$ |
| $\exists\mu\ \forall x\ \exists c\ L(\mu,M(e,x,c))$ | $\Sigma^1_1$ |

There is no effectiveness or continuity requirement on the choices of witnesses or laws. The second line still lets the witness depend on the input. The same schedules give both classifications.

## A finite-dimensional construction of the optimal law

Here is the entropy fact we need, with a proof for fair bits. For any nonempty family let $\mathcal W_n$ be the set of selected subsets of $[0,n)$ seen in translated windows, padding the negative half-line with zeros. Put $a_n=\max_{W\in\mathcal W_n}|W|$. Suppose $\log_2|\mathcal W_n|=o(n)$. Then the minimum rate is
$$
d=\lim_n a_n/n=\inf_{n\ge1}a_n/n .
$$
The limit follows by subadditivity. Stationarity and independence give $H(X_0,\ldots,X_{n-1})\ge a_n$, proving the lower bound.

Start with block length $b=1$ and the full binary vector space $V$ on the block. Maintain surjectivity of projection onto every $W\in\mathcal W_b$. Enlarge to length $N$, a multiple of $b$ at least twice as large. The product space $U=V^{N/b}$ projects onto every $W\in\mathcal W_N$ since each piece belongs to the shorter window family. Choose
$$
m=a_N+\lceil\log_2|\mathcal W_N|\rceil+1
$$
independent uniform samples from $U$. For a fixed $W$ and a nonzero binary linear functional on its coordinates, the probability that every sample projects into the kernel is $2^{-m}$. Summing over all choices gives probability strictly less than one. Thus a span of dimension at most $m$ inside $U$ works as the next space. Repeat indefinitely.

At each level take independent uniform blocks from its space, with a uniform random phase. Uniform phase makes the law stationary. For each phase the selected bits in every finite window are uniform by surjectivity within blocks and independence across blocks. Take a weak limit along a subsequence, using compactness of binary sequence space and its space of probability laws. All required finite probabilities persist. For any earlier level of length $b$, every later law is supported on concatenations of its blocks up to phase. This finite union of closed sets retains full mass in the limit. Hence the length $n$ word count on that support is at most
$$
b\,2^{(\lceil n/b\rceil+1)\dim V}.
$$
The limit law has rate at most $\dim V/b$ at each level. Those bounds tend to $d$. This proves attainment, and also yields a supporting subshift of topological entropy $d$ since its word counts give the same upper bound.

## One collection for all rates

For $s\ge1$ put $A_s=2^{s^2+4}$. In the interval $[A_s,A_s+s)$ choose any rational slope $p_s\in[0,1]$. Select position $A_s+j$ for $0\le j<s$ when
$$
\lfloor(j+1)p_s\rfloor-\lfloor jp_s\rfloor=1.
$$
Also select $A_s$ unconditionally. These are all the selected sites. The forced marks ensure infinitude. Through the end of block $s$ there are at most $s(s+1)/2$ marks, so the ordinary density is zero. On any subinterval of a block the count differs from length times slope by at most two.

**Joint word count.** In a window of length $n$, blocks with $A_s\le 2n$ form an initial group of size $m=O(\sqrt{\log(n+2)})$. Across that group there are at most $\prod_{s\le m}(1+s(s+1)/2)$ possible patterns, since the floors change only at rational thresholds with denominator at most $s$. Its logarithm is $O(m\log(m+2))=O(\log(n+2))$. A window meeting these blocks has $O(n)$ possible start positions. The gaps separate this group from the next block by more than $n$, and any other window meets at most one block. A piece of length $\ell\le n$ in that block has unforced word given by consecutive differences of $\lfloor jp+\theta\rfloor$, $0\le j\le\ell$, with $0\le\theta<1$. The $O(n^2)$ lines $jp+\theta=k$ meeting the parameter rectangle cut it into $O(n^4)$ faces of all dimensions, by inserting one line at a time. Floors are constant on each relative interior. Choosing the piece endpoints in the window and allowing the first bit to be forced still gives a polynomial bound.

**Value.** For any nonempty set $B$ of slope sequences the joint minimum equals
$$
D(B)=\limsup_{s\to\infty}\ \sup_{p\in B}p_s.
$$
For the lower bound use a whole block at each stage, observing that $a_s/s$ converges. For the upper bound discard a fixed finite prefix of blocks so that all later slopes are at most $D(B)+\epsilon$. The number of blocks meeting any window of length $n$ is uniformly $o(n)$ because gaps tend to infinity. Indeed after any fixed gap threshold $K$ the count is at most $2+n/K$ plus the finite prefix. The summed errors therefore contribute $o(n)$ and the discarded sites cost only a constant. The entropy construction applies. In particular taking a supremum **after** the individual upper limits can give a wrong answer. A family with a single unit slope at a different stage in each member has individual minima zero and joint minimum one.

## Computable schedules

If a schedule in the collection is computable, $d<q$ holds exactly when for some $n\ge1$ every length $n$ window has count strictly below $nq$. The counts for each fixed $n$ take finitely many values. This proves the upper-cut restriction.

Conversely suppose that for rational $r\in[0,1]$ the predicate $r\le d$ has the form $\forall i\ \exists t\ R(r,i,t)$ with $R$ computable. Enumerate all rationals in $[0,1]$ as $r_0,r_1,\ldots$ without repetition, independently of $d$. For each $k\ge1$ and $j\le k$ search for the following finite list of witnesses
$$
\forall h\le k\ (r_h\le r_j\ \Longrightarrow\ \forall i\le k\ \exists t\ R(r_h,i,t)).
$$
At stage $s$ test all $k\le s$ with $t\le s$. Output as slope the largest $r_j$ of a pair passing for the first time, or zero when none passes. For every $r_j\le d$ there are infinitely many stages with $p_s\ge r_j$, since every larger budget $k$ eventually succeeds for this $j$ and each stage tests finitely many pairs. For $d<1$ and $\epsilon>0$, choose $d<r_h<d+\epsilon$ in the interval. Some $i$ has no witness for this rational. No $k\ge\max(h,i)$ can then pass with $r_j\ge r_h$. Only finitely many such outputs occur. This proves $\limsup p_s=d$, including the endpoints. The simultaneous tests for smaller rationals prevent spurious large values at fresh indices.

For the uniform index classification, zero rate has the $\Pi^0_3$ test $\forall k\ge1\ \exists n\ge1\ \forall a\in\mathbb Z$ that the window starting at $a$ has count below $n/k$. To reduce an arbitrary $\Pi^0_3$ predicate, take its form $\forall i\ \exists j\ \forall t\ R(e,i,j,t)$ with a fixed universal bounded-stage test. For row $i$ let
$$
b_i(s)=\min(\{j\le s\mid \forall t\le s\ R(e,i,j,t)\}\cup\{s+1\}).
$$
The values never decrease and stabilize exactly on successful rows. At stage $s\ge1$ use slope $1/(1+i)$ for the least $i\le s$ whose value just increased, and zero if there is no increase. If all rows succeed the slopes tend to zero. Otherwise, for the first failed row $i$, the minimum rate is exactly $1/(1+i)$. Earlier rows eventually stop moving and this row moves infinitely often. One universal test suffices by letting $e$ specify a machine enumerating refutations of candidate witnesses and testing for refutation within $t$ steps. This also explains why the rule is total on every index.

## Changing the order of choice

Let $C_e\subseteq 2^{\mathbb N}\times\mathbb N^{\mathbb N}$ be the effectively closed set obtained by enumerating forbidden pairs of finite prefixes with program $e$. Parse $c$ as successive strings of zeros terminated by ones. A completed string of length $y_i$ gives the integer $y_i$. At stage $s$ read the first $s$ bits of each stream and run the enumeration for $s$ steps. If a forbidden pair has been seen whose two prefixes agree with the available input and completed integers, set the slope to one. Otherwise set it to $1/(1+k_s)$ where $k_s$ is the number of completed strings. Rejection persists. To determine any single site only a bounded prefix and a bounded simulation are needed.

For fixed $(e,x,c)$ the minimum is zero exactly when $c$ codes an infinite sequence $y$ and $(x,y)\in C_e$. A finite parse leaves a positive limiting slope, and a rejected parse eventually has unit slope. Thus individual feasibility for every input is equivalent to
$$
\forall x\in 2^{\mathbb N}\ \exists y\in\mathbb N^{\mathbb N}\quad (x,y)\in C_e .
$$
This is the full projection normal form for $\Pi^1_2$. For clarity, a universal real variable can be a binary set coding a function, allowing invalid codes to pass by an arithmetic disjunction. In the remaining existential-real arithmetic predicate put the number quantifiers in prenex form. Include the existential real and all Skolem functions for existential number choices in a single sequence of naturals. The remaining universal number checks reject on finite information, including any invalid binary values in the witness. Enumerating those failures gives the required closed set uniformly. The displayed form itself gives the upper bound.

A **common** law exists exactly when
$$
\exists b\in\mathbb N^{\mathbb N}\ \forall x\in 2^{\mathbb N}\ \exists y\le b\quad (x,y)\in C_e ,
$$
where the bound is coordinatewise. Indeed, select one matching code per input for a common law. None rejects. The joint rate formula forces $k_s$ to tend to infinity uniformly over the selected codes. The stage by which all have supplied $i+1$ integers bounds $y_i$ for all inputs. Conversely the bound $b$ makes the first $i+1$ strings finish by $\sum_{j\le i}(b_j+1)$, so all these valid codes together have joint minimum zero.

For fixed $b$ the inner condition is arithmetic in $b$. At depth $m$ check every length $m$ binary input prefix for some length $m$ bounded integer prefix avoiding every forbidden pair detectable by time $m$ within those lengths. These finite tests are necessary. For any fixed input they leave a finitely branching tree with nodes at all depths, hence an infinite branch by König's lemma. Thus the condition is sufficient. This proves membership in $\Sigma^1_1$. Hardness follows by ignoring $x$ and asking for a path in an arbitrary recursive tree on the naturals. A single path bounds itself, and the same Skolem argument with no universal real shows completeness of that path problem.

The distinction is strict even in a simple example. Require $y_0$ to equal the position of the first one if the input contains one, with no restriction for the all-zero input. Violations are detected by finite prefixes. Every input has a witness, while no uniform bound on $y_0$ exists.

## What survives a change of clock?

A schedule can be read on a reversible clock. Keep $(e,x,c)$ fixed and increment a signed integer counter, with zero output at negative times. At nonnegative times use the bounded test above. Time reversal just decrements the counter. The two streams are parameters of the observation, and the clock alone performs no unbounded search in one step.

Here is an exact transfer to asynchronous observations. Let $\tau:\mathbb N\to\mathbb N$ be strictly increasing and computable, with
$$
\sup_{a\ge0}\big|(\tau(a+n)-\tau(a))/n-\lambda\big|\longrightarrow 0,
\qquad 1\le\lambda<\infty .
$$
Suppose the gap sequence has subexponential word count. Replace every selected time $t$ by $\tau(t)$. **For each nonempty subfamily the new minimum is the old minimum divided by $\lambda$.** In particular the two index classifications are unchanged.

To see this, the uniform estimate at any one sufficiently large length bounds every single gap by a constant. An image window of length $n$ pulls back to an interval of at most $n/\lambda+o(n)$ indices, uniformly in its position. This follows by applying the estimate to the span between its first and last indices, with bounded spans harmless. Thus the new maximal count divided by $n$ has upper limit at most $d/\lambda$. For the reverse bound send an original maximizing length $m$ window to a window of length $\lambda m+o(m)$ starting at the image of its left endpoint. One can take maximizing windows starting at nonnegative indices by moving any negatively padded window to zero. The density limit exists by subadditivity. Finally each image word is specified by its first clock position in the window if present, the original word on at most $n$ indices, and the corresponding gap word. The number of choices is subexponential, so the finite-dimensional argument applies again.

For example a periodic sequence of positive gaps gives the reciprocal mean-gap factor. In contrast the computable clock $\tau(t)=(t+1)^2$ makes even all the integer sites have upper window density zero. The indicator of the positive squares has polynomial word count since a sufficiently late length $n$ window contains at most one square and the earlier starts number $O(n^2)$. A positive time change alone can therefore erase a positive rate.
