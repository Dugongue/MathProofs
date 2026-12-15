# Which decisions can diagonal tensor measurements settle?

We study a finite observation problem motivated by the matrix example in OpenAI, [Simultaneous adelic comparison and arithmetic tensor geometry, §1.3](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf). All the proofs below use elementary integer and finite decision arguments. The general adelic comparison theorem is unnecessary here. We make no priority claim.

## 1. Input and measurement

Fix $d\ge1$, an integer $B_2\ge0$ and a finite set $P$ of rational primes. The hidden matrix is either zero or $\operatorname{diag}(x_1,\ldots,x_d)$ with all entries nonzero integers and $\sum_i x_i^2\le B_2$. The zero matrix is one distinguished world. Partial zeros are outside this model. Write $v_{pi}=v_p(x_i)$ for the nonnegative exponent of $p$ in $|x_i|$.

At two sites of distance one, the direct sum rule gives geometric value $\log d$ and local value $\log\sum_i p^{-a v_{pi}}$ at scale $a>0$. This follows by combining the singleton values $0$ and $-a v_{pi}\log p$, respectively, by log-sum-exp. Hence the exponential of the negative loss is

$$
s_{p,a}=\frac1d\sum_i p^{-a v_{pi}}.
$$

Assign the zero matrix score zero by convention. This avoids subtracting two infinite values. A question is a finite conjunction of comparisons $s_{p,a}\mathrel{\diamond}u$, with $p\in P$, positive integer $a$, rational $u$ and $\diamond$ any of $<,\le,=,\ne,\ge,>$. Each question has a nonnegative integer cost. One can use exact fractions without computing logarithms or sampling any local functional.

Let a nonempty finite alphabet of answers be given. Each ordered valuation profile and the zero world have specified sets of acceptable answers, possibly empty. This includes decisions, witnesses chosen from a finite list and partial information requests. Dependence on signs or unobserved unit parts would need an additional argument.

## 2. Exact finite reduction

**Proposition 1.** The nonzero worlds reduce exactly to the nonnegative integer arrays with

$$
C(v)=\sum_{i=1}^d\left(\prod_{p\in P}p^{v_{pi}}\right)^2\le B_2.
$$

The reduction preserves the least worst-case cost of every allowed contract. It also preserves impossibility of a correct finite tree.

**Proof.** Each product divides the corresponding absolute entry. Conversely the positive products themselves realize precisely those valuations and attain the minimum squared norm. The array list is finite since each $p^{2v_{pi}}\le B_2$ for an admissible array. If $P$ is empty the cost in squared norm is $d$. If $B_2<d$ there are no nonzero worlds. The assigned answers and all question replies factor through these arrays and the separate zero symbol. Every such symbol has a representative. Thus a tree is correct on the original matrices exactly when it is correct on these finite data. Its branch costs are unchanged. $\square$

Group the data by the complete word of replies to the offered questions. In each reachable word intersect the sets of acceptable answers over its entire fiber. A solution exists exactly when all such intersections are nonempty. Indeed identical replies force identical paths and one may always read the whole word. An empty intersection can involve more than two worlds.

For a set $U$ of remaining words let $D(U)=0$ when one common answer is valid throughout, including $U=\varnothing$. Otherwise

$$
D(U)=\min_{q\ {\rm splitting}\ U}\left(c_q+\max_{b\in\{0,1\}}D(U_{q,b})\right).
$$

Here $U_{q,b}$ keeps only words answering $b$ to $q$ and an empty minimum is infinite. A redundant first query can be deleted. Each splitting query strictly decreases the number of possible words on both branches. Taking optimal subtrees proves the upper bound and analyzing the first useful query proves the converse by induction. This cost excludes the work of enumerating worlds and optimizing the tree.

## 3. An exact price for distinguishing zero

Consider now the contract of recognizing the zero matrix. Complement the reply to any question if necessary so that zero always answers yes. For a selection $J$ of questions let $M(J)$ be the minimum of $C(v)$ over profiles matching zero on $J$, with infinity for an empty feasible set. To test $M(J)>B_2$ it suffices to search the bounded arrays of Proposition 1.

**Proposition 2.** The minimum worst-case query cost is

$$
\min_{J\mid M(J)>B_2}\sum_{q\in J}c_q.
$$

**Proof.** Any correct tree on the zero input must collect a set of questions excluding every feasible nonzero profile. The price of that branch dominates the cost of this set. Conversely a qualifying set can be scanned in any order, returning nonzero at the first disagreement and zero at the end. $\square$

This argument is specific to separating one distinguished reply word from all alternatives. A general answer contract can benefit from adaptation.

For the upper tests $s_{p,a}\le u$ with $u\ge0$, retain the smallest threshold at each common pair $(p,a)$ among selected conjuncts. For each prime enumerate nonnegative exponent columns satisfying all its tests and the coordinate bounds. From the initial vector of $d$ ones, multiply componentwise by $p^{v_{pi}}$ for each allowed column at $p$. Retain every resulting vector of squared norm at most $B_2$. A discarded vector can never become smaller. After the last prime a surviving vector exists exactly when the selected questions fail to distinguish zero. For this symmetric objective one may sort each state provided every relative permutation of the next column is allowed. For ordered output contracts such sorting may be unsound.

**A numerical filter.** For one positive threshold $u_p$ at scale $a_p$ per prime, the arithmetic-geometric mean inequality gives

$$
-\log u_p\le \frac{a_p\log p}{d}\sum_i v_{pi},
\qquad C(v)\ge d\prod_p u_p^{-2/a_p}.
$$

Indeed the first bound compares the geometric mean of the local terms with their arithmetic mean. Apply the same inequality to the squared integer products for the second. The bound can reject a branch early but passing it does not certify feasibility.

**Example.** Set $d=2$ and use one question per prime, with $a=1$ and $u_p=(1+1/p)/2$. A nonzero input passes exactly when at least one entry is divisible by $p$. For primes 2 and 3 the numerical filter requires only $B_2\ge8$. Yet the smallest compatible pair is $(2,3)$ with squared norm 13. Assigning both primes to one entry costs at least $1+6^2=37$. At $B_2=12$ each separate test admits a nonzero example, while together they distinguish zero. Costs 2 and 3 give exact worst-case price 5. At $B_2=13$ no strategy using these two tests works.

For two fixed prime columns the least squared norm pairs one sorted column with the other in reverse order. Interchanging two aligned factors improves the sum by $(A'-A)(B'-B)\ge0$ for the corresponding squared factors $A\le A'$ and $B\le B'$. Repeating removes all aligned pairs. Applying this rule greedily across more primes fails. Add the test for 5. It suffices to assign each prime once to one of the two entries, as every other occurrence can be removed. The four unordered possibilities have squared norms $1+900$, $4+225$, $9+100$ and $25+36$. Pairing 2 and 3 oppositely first forces at least 109. The optimum 61 comes from $(5,6)$.

## 4. What all scales can recover

**Proposition 3.** At a fixed prime and integer scale, put $b=p^a$. The single exact score recovers the entire unordered multiset of $d$ valuations for every norm cap if and only if $d\le b$. Here recovery means injectivity on nonzero inputs modulo that multiset. A sufficiently small cap can restore injectivity when $d>b$.

**Proof.** The number $d s_{p,a}$ is a finite sum $\sum_{j\ge0}n_j b^{-j}$ where $n_j$ counts occurrences of $j$ and $\sum_j n_j=d$. If all digits are less than $b$, uniqueness follows by multiplying by a common power of $b$ and using ordinary integer base expansion. For $d=b$, the only remaining case has all $b$ entries at one level $j$. Carrying gives a single digit one at level $j-1$, allowing the next place to the left of the units digit in base $b$ if $j=0$. This cannot equal a canonical expansion with digit sum $b$ and determines $j$ uniquely. If $d=b+1$, taking every valuation equal to one gives the same sum as one zero and $b$ twos, namely $1+1/b$. Append the same zeros for larger $d$. Both examples are realized by powers of $p$ for a sufficiently large common cap. $\square$

Since the profile list at fixed budget is finite, a finite family of rational threshold questions can separate the possible exact scores. The price of learning a score this way must be counted separately.

**Corollary.** If every comparison above is available, two nonzero inputs are indistinguishable exactly when their valuation multisets coincide separately at every tested prime. The forward implication uses a scale with $p^a\ge d$ at each prime and a threshold between any two different rational scores. The reverse implication holds term by term. If $P$ is nonempty, zero is separately recognizable with a zero threshold.

Even infinitely many such scales cannot recover the pairing of columns across primes. At cap 37, $(2,3)$ and $(1,6)$ have identical scores for every prime at every scale. The question whether one coordinate is divisible by 6 has opposite answers. Thus a complete set of these local measurements can still leave a global contract impossible. One additional binary test asking directly for that common coordinate property resolves this particular ambiguity.
