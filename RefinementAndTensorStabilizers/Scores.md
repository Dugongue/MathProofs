# Exact query compression, advice lower bounds and orbit witnesses

All logarithms are binary unless indicated. Write $M_k$ for the languages defined by a polynomial-time witness test with scores $0,\ldots,k-1$, no valid words on negative inputs and exactly one word at the highest occupied score on positive inputs. Use unique padding and an explicit polynomial-time level bound when $k$ varies. Write $M$ for the union over polynomial bounds. The **values** are polynomially bounded. Allowing merely polynomial bit length would give NP by using the numerical witness itself. In advice classes the guarantees below need hold only on the chosen advice at each length.

We give exact query bounds for decisions, separate even small unions of UP languages from lower score levels with advice relative to an oracle, and give a sufficient condition for approximating every path multiplicity with a common scale factor. The last argument uses two independent hashes and requires no canonical descriptions of coset representatives.

## 1. Score levels and exact compression

One has $M_1=\mathsf{UP}$. A verifier with at most $k$ accepting words defines a language in $M_k$ by accepting nonempty sorted lists of valid words and scoring by list length minus one. More generally, exactly $k$ available levels correspond to a descending chain $A_0\supseteq\cdots\supseteq A_k=\emptyset$ of NP languages with $A_0$ the given language, and relations $R_j$ having zero witnesses outside $A_j$ and one on $A_j\setminus A_{j+1}$, for $0\le j<k$. Take thresholds and the corresponding exact-level relations in one direction, and use $(j,w)$ of score $j$ for $R_j(x,w)$ in the other. The families must be uniform in $j$ for growing $k$.

If $c_j$ counts the witnesses at level $j$, then

$$
1-\prod_{j=0}^{k-1}(1-c_j)
$$

is the exact characteristic function. This is a GapP representation for **all polynomial** $k$, since a signed machine can choose either the constant or a negatively weighted valid word at each level. In particular the parity test works throughout $M$. There is no need to enumerate subsets deterministically. See also [the total score characterization](../IsomorphismOrdersAndOrbitCharacters/Classes.md).

**Positive combinations.** For $m$ queries with level bounds $k_i$, an increasing Boolean test of the answer bits belongs to $M$. Suppose every accepting bit pattern has at least $h$ ones. Guess a subset $I$ of positions with one valid word of score $s_i$ at each selected position. Test the predicate on the indicator of $I$ and use score

$$
\sum_{i\in I}(1+s_i)-h.
$$

Every feasible subset lies inside the true positive set $J$. Whenever any subset passes, $J$ passes and its tuple of winners is the unique optimum. This uses at most $1+\sum_i k_i-h$ levels, including the bounds $k_1+k_2-1$ for conjunction and $k_1+k_2$ for disjunction. If the empty pattern passes the predicate is constantly true. All constructions apply to one fixed underlying $M$ language with uniformly encoded lists.

**Theorem 1.** Any deterministic polynomial-time decision using at most $m$ parallel queries to a language in $M$ can be made with at most $\lceil\log(m+1)\rceil$ adaptive queries to a language in $M$, for polynomial $m$. Conversely $b$ adaptive queries can be replaced by $2^b-1$ parallel queries when that many are polynomially bounded. More generally an output from a polynomial-size alphabet of size $c\ge2$ takes at most $\lceil\log(1+m(c-1))\rceil$ adaptive queries.

**Proof.** Write $P(I)$ for the requested output on answer pattern $I$. Relabel the output alphabet by residues modulo $c$, giving $P(\emptyset)$ residue zero. Set $F(\emptyset)=0$. For $|I|=j>0$ let $F(I)$ be the unique integer congruent to $P(I)$ in the closed interval

$$
[(j-1)(c-1),\,j(c-1)].
$$

These intervals have $c$ integers and touch only at successive endpoints. Thus $F$ is increasing under inclusion in the weak sense. The predicate $F(I)\ge t$ is an increasing polynomial-time predicate, so the preceding construction makes each threshold an $M$ question, uniformly in $t$. Implement it for all inputs by recomputing the original queries and using the clocked output computation on the guessed bit pattern. Binary search recovers $F(J)$ and hence the requested output. In the reverse direction generate the query at each internal node of the binary computation tree. $\square$

For $c=2$ the integer at cardinality $j$ is either $j-1$ or $j$. This absorbs the final evaluation query in a census algorithm. In particular

$$
\mathsf P^{M[\parallel]}=\mathsf P^{M[O(\log n)]}.
$$

For the **entire winning word** with an absence symbol, one can first determine the maximum by $\lceil\log(k+1)\rceil$ deterministic queries to a threshold language in $M$, counting absence as a separate score. Guess the winning word at that score unambiguously. For one-sided acceptance alone one can merge absence with score zero for the search, then guess an actual word. If guessing may precede the query, a single negative threshold answer verifies the guess, as in [unambiguous recovery](../GraphAndTensorIsomorphismRecovery/Recovery.md). For recovery of $W$ distinguishable values by binary questions, a depth-$b$ deterministic tree succeeds on at most $2^b$ values. Averaging gives worst-case success at most $\min(1,2^b/W)$ for randomized trees. This bound is attainable even with thresholds by choosing a uniform subset of $\min(W,2^b)$ values and searching within it. With $b$ parallel thresholds there are at most $b+1$ intervals, giving the analogous exact bound with $b+1$ in place of $2^b$.

### A matching decision lower bound with restricted oracles

**Theorem 2.** For every fixed positive polynomial-time computable, polynomially bounded query count $m(n)$ there is a recursive oracle $A$ and a language decidable with $m(n)$ parallel queries to a $\mathsf{UP}^A$ language that cannot be decided deterministically in polynomial time with $A$ and fewer than $\lceil\log(m(n)+1)\rceil$ adaptive queries to any $\mathsf{NP}^A$ language. A single oracle can serve all such bounds.

**Proof.** Reserve a disjoint block for each clocked bound and input length $n$. Each of its rows indexed by $1\le i\le m(n)$ has $2^n$ addresses and at most one mark. The language on $1^n$ asks for the parity of occupied rows, rejecting other words. Each row test is in $\mathsf{UP}^A$. Use fixed self-delimiting tags and unary $n$. Truncate candidate bound programs to a declared polynomial and enforce positivity.

At a fresh large length diagonalize against one clocked deterministic machine and one clocked NP verifier. Cap the number of auxiliary queries at $b=\lceil\log(m+1)\rceil-1$, where $m=m(n)$. Begin with all fresh rows empty. Expand all $2^b$ possible binary answer paths of the outer computation, recording every direct probe. For every auxiliary input at a node, preserve one accepting path if there is one. Add a mark to row one avoiding all recorded probes, then repeat this process for each successive row, avoiding all earlier recorded probes too. There are polynomially many probes over the whole construction, hence there is always room. Other accessible oracle bits are fixed throughout.

The outer tree, including leaf outputs, stays fixed because its direct probes are preserved. Each auxiliary answer can only increase along the chain of $m+1$ configurations. Every leaf therefore covers an interval of the chain, by intersecting the answer conditions along its path. The required parity alternates at every step. At least $m+1$ leaves would be necessary, contradicting $2^b<m+1$. Fix a failing configuration. Enumerate all candidate bounds and machines, freezing all oracle lengths reachable at each stage before taking a fresh length. Finite exhaustive choices in fixed order make the oracle recursive. $\square$

## 2. Score lower bounds with advice and many errors

**Theorem 3.** There is a recursive oracle $A$ with all of the following properties.

* For each $d\ge2$, a union of $d$ languages in $\mathsf{UP}^A$, itself in $\mathsf{FewP}^A(d)$, is outside $M_{d-1}^A/\mathrm{poly}$. More generally, testing at least $h$ positives among $d$ UP bits requires $d-h+1$ levels for $1\le h<d$ in this worst-case sense. The sum bound for conjunction is sharp as well.
* For every positive polynomial-time computable $d(n)\ge2$ eventually bounded by $\alpha n$ for some $\alpha<1/2$, an OR of $d(n)$ uniform $\mathsf{UP}^A$ queries is outside $M_{d(n)-1}^A/\mathrm{poly}$.
* A language in $M_2^A$ is outside $\mathsf{FewP}^A/\mathrm{poly}$. It can even defeat verifiers allowed $2^{Cn}$ accepting paths and $2^{(1-\epsilon)n}$ bits of advice for any fixed positive integer $C$ and $0<\epsilon<1$, when each path makes polynomially many probes. Here one may take random access to advice, with polynomial-time verification in the input length.

For the constant-level and fewness separations every candidate with its best advice violates the required conditions on a **positive fraction** of all inputs at infinitely many lengths. The same exponential advice bound as in the last assertion is available at every fixed level. All lower bounds concern relativized presentations and do not separate the ordinary classes.

### A product bound allowing cross-queries

At length $n$ reserve one independent random block for each of $M=2^n$ inputs. The correct answer at an input depends only on its own block. Fix a verifier, its advice and all other oracle positions. Count all probes made by validity and scoring together, at most $t\ge1$ per witness. An input is good if the claimed presentation is correct there, including its multiplicity or uniqueness condition. Suppose the following local bound holds.

> For a verifier with only one block varying and any fixed background, the probability of a bad input is at least $\delta>0$. This also holds for the verifier restricted by rejecting all paths probing specified other blocks.

Set $p=\delta/(4t)$, and independently retain each input with probability $p$ in a set $U$. We claim

$$
\Pr[\text{at most }\delta M/8\text{ bad inputs}]
\ \le\ \exp\!\left(-\frac{\delta^2 M}{16t}\right).
\tag{1}
$$

For a realized oracle select on each good positive input a winning path in the score case, or any accepting path in the fewness case. Draw edges to all other input blocks queried by these selected paths, ignoring loops. There are at most $Mt$ edges. Conditional on this oracle having at most $\delta M/8$ bad inputs, the probability that $U$ avoids all bad inputs and contains no edge is at least

$$
(1-p)^{\delta M/8}(1-p^2)^{Mt}.
$$

Indeed the individual avoidance events are decreasing in independent membership bits, so their intersection probability is at least the product. For completeness, two decreasing functions have nonnegative covariance by induction on the bits. Condition on the last bit, apply induction inside each fiber, and use nonnegative covariance of the two decreasing conditional means on a single bit. Apply this repeatedly to indicators.

On the avoidance event, at each input in $U$ the verifier restricted to paths avoiding other blocks of $U$ is still good. It keeps a selected successful path when one is needed, and restriction cannot introduce a competitor or increase a count. Conversely, hold $U$ fixed and condition on the entire background outside it. Restricted goodness now depends separately on each retained block. Its joint probability is at most $(1-\delta)^{|U|}$. Averaging gives at most $(1-p\delta)^M$. Divide by the preceding lower bound and use $\ln(1-u)\ge-2u$ for $0\le u\le1/2$. The exponent is at most

$$
-p\delta M+p\delta M/4+2p^2Mt=-p\delta M/4.
$$

This proves (1). Counting many errors here is useful because the verifier may access the entire oracle on any input.

### A deletion argument for the exact number of levels

Split $d$ rows into groups of sizes $d_1,\ldots,d_b$. In each row choose an independent uniform hidden address in $\{0,1\}^n$. Select a uniform subset $S$ of the $d$ rows and mark precisely their hidden addresses. The target requires at least $h_i$ occupied rows in each group $i$, with $1\le h_i\le d_i$. Put $H=\sum_i h_i$. An upper bound of $d-H+1$ levels follows from Section 1 by accepting subsets meeting the quotas with the corresponding marked addresses, and scoring by cardinality minus $H$.

Fix a putative verifier with at most $d-H$ levels, assuming $d>H$. For every subset $S$ separately select a highest accepting witness if one exists, breaking ties lexicographically. This choice depends only on the hidden addresses in $S$. Except with probability at most $2^d dt/2^n$ over the hidden addresses, none of the chosen paths for any subset ever reads the hidden address of an absent row. This is a union bound conditional for each $S$ on its actual marks.

Fix addresses with this property. If the verifier were good on all subsets, each selected path on a positive subset would read the marks in at least $h_i$ rows of every group $i$. Otherwise clearing all unread marks would leave an accepting path on a negative subset. Start with all rows occupied. While some group exceeds its quota, delete a mark read by the winner in that group. The new subset is positive. Its winner survives unchanged on the old subset because it does not read the deleted address. It is distinct from the old winner, which read that address. Thus the maximum score strictly decreases, by uniqueness at the old subset. This gives $d-H+1$ distinct scores, a contradiction.

Consequently $\delta=2^{-d-1}$ works whenever $2^d dt/2^n\le1/2$. For a single group this proves the claimed threshold lower bound. For conjunction take $h_i=1$ and $d_i=k_i$. Each group test is a union of $k_i$ UP predicates and has $k_i$ levels. The conjunction thus needs $1+\sum_i(k_i-1)$ levels. For growing $d$ the exponent in (1) is of order $2^{n-2d}/t$, enough to defeat any polynomial advice when $d\le\alpha n$ as stated.

### A two-level distribution against large ambiguity

Let $q$ be the allowed number of positive witnesses. Use two rows with $N$ possible addresses each. Choose $2q$ distinct uniform addresses in the lower row with a random ordering, and an independent uniform address in the upper row. With equal probabilities choose an empty block, a uniformly chosen single lower mark from the list, or all $2q$ lower marks and the upper mark. Nonemptiness belongs to $M_2^A$ by the row scores.

Consider each potential singleton separately and choose its first accepting witness if there is one. Except on an event of probability at most $(2q)^2t/(N-1)$, none of these paths probes any of the other proposed marks, by conditioning on its own singleton. Fix a list without this exception.

* If at least $q$ singleton choices lack a path, the error probability is at least $1/6$.
* If any chosen path misses its own mark, it accepts on the empty block, giving error at least $1/3$.
* Otherwise more than $q$ paths read their own marks and survive on the full block. They are distinct, since their preserved probe sets meet the chosen marks in different singletons. This gives error at least $1/3$.

Thus $\delta=1/12$ works when the exception probability is at most $1/2$. One may take $q=2^{Cn}$ and $N=2^{n^2}$ for every fixed $C$ at large enough lengths. The two-level presentation still uses polynomial witness length.

### Simultaneous choice

Tag the blocks by construction and parameters, using self-delimiting codes with unary input length. All tags for the two-level distribution can be replaced by a **single** tag independent of $C$ and the advice bound, since every possible setting has a unique highest mark when nonempty. At each stage select a candidate verifier and bounds, fixing its clock and witness length. Pad advice uniquely or count all strings up to the bound $r$ by $2^{r+1}$. For fixed $d$ or the two-level distribution, (1) times $2^{r+1}$ goes to zero even for $r=\lfloor 2^{(1-\epsilon)n}\rfloor$. Rational positive $\epsilon$ suffice by domination. For growing bounds enumerate clocked programs with a rational linear cap below $n/2$, allowing a finite exceptional prefix. Use polynomial advice in this case. All fixed backgrounds and restrictions in (1) obey the local proofs because their decisions still inspect at most $t$ addresses on the current path.

Choose a sufficiently large fresh length. A finite choice then exists beating every advice string there. Freeze all reachable lengths through the last address used, setting unused blocks empty. Use finite search in fixed order and repeat each requirement infinitely often. Untouched lengths have legal empty blocks. The oracle is recursive and the construction can be interleaved on disjoint tags with Theorem 2. This proves Theorem 3. $\square$

## 3. Two hashes for adaptive stabilizer queries

We now use additional structure that the preceding oracle examples lack. The [orbit-image argument](../IsomorphismWithFewWitnesses/Images.md) uses unique full-order records for each proposed image. Here it suffices to have controlled multiplicity for **self** records alone. We also obtain simultaneous relative control on the number of simulated paths, even when the original computation has exponentially many paths.

Consider finite actions $G\curvearrowright X$ with the following uniform capabilities.

* Group elements and points have unique polynomial-length encodings with polynomial-time validity and action tests. The ambient order is computable in polynomial time.
* A polynomial-time predicate on a point $z$ and a polynomial-length record returns a proposed positive divisor $M$ of $h=|G_z|$ on acceptance. Exactly $D(z,h)\ge1$ records return $h$, for a known polynomial-time positive integer function of the point and proposed order, with polynomial bit length. There is no bound apart from the word length on the number of records returning a proper divisor.

These conditions are required on all reached instances of the action family. One may require syntactically valid instances on every tentative transcript or reject invalid queries by a deterministic format check. We use the hypotheses on all queries of the surviving tentative transcripts. Querying the order means receiving $h$ in binary. One can include additional statistics such as a canonical table when every full record supplies them and agrees.

**Theorem 4.** Fix a polynomial-time machine with adaptive order queries, allowing nondeterministic choices and outputs. Write $n$ for its input length and $a$ for a polynomial bound on the number of ordinary choice bits. Let $0<\eta\le1/2$ be a positive rational constant or a rational precision computable from $1^n$ in polynomial time and bounded below by an inverse polynomial. There is a polynomial-length random string such that with probability at least $1-2^{-n}$ the following holds simultaneously for every $n$-bit input.

Every original accepting path has between $(1-\eta)T$ and $(1+\eta)T$ accepting simulations with its **exact** original answers and output, and no other simulations accept. Here $T$ is a known common integer of order $(n+a+1)/\eta^2$. The simulation uses polynomial-time verification and the shared string, without any order queries.

In particular fixing advice gives, for each polynomial-time output test, a $\#\mathsf P/\mathrm{poly}$ count divided by $T$ that approximates its original count to relative error $\eta$, preserving zero exactly. For deterministic computation and constant precision the ambiguity is linear in the original input length. The estimates hold for the original paths individually, so the output condition need not be chosen before the shared string.

### A concentration estimate

A hash of $L$-bit words to $L$ bits with $K$-wise independent uniform values is obtained by evaluating a random polynomial of degree below $K$ over $\mathbb F_{2^L}$. Interpolation proves independence. Choose $L$ a power of two with ample room for all padded encodings and bit lengths below. For a uniform construction start over $\mathbb F_2$ with $c=1$. From a trace-one element $c$ adjoin $u$ with $u^2+u=c$, irreducible since $v^2+v$ has absolute trace zero. The new element $cu$ has absolute trace one by relative trace. Repeated doubling uses polynomial-time arithmetic by recursive quadratic multiplication. A hash cutoff at $\lfloor 2^L p\rfloor$ gives a test of probability between $p-2^{-L}$ and $p$.

Let $X$ count successes among $K$-wise independent indicators, with mean $\mu\ge K$ and $K$ even. Then

$$
\Pr(|X-\mu|\ge u\mu)\le
2\left(\frac{2eK}{u^2\mu}\right)^{K/2}.
\tag{2}
$$

Indeed the centered $K$th moment equals that for full independence by expansion. In the independent model $\mathbb E e^{\pm\lambda(X-\mu)}\le e^{\mu\lambda^2}$ for $0\le\lambda\le1$, by $1+v\le e^v$ and $e^{\pm\lambda}-1\mp\lambda\le\lambda^2$. Bound $|x|^K$ by $K!\lambda^{-K}(e^{\lambda x}+e^{-\lambda x})$ and take $\lambda=\sqrt{K/(2\mu)}$. Using $K!\le K^K$ and Markov's inequality gives (2).

### First hash on images

Fix the input and the padded ordinary choices. Use $s=n+a+2$, $K=4s$, $u=\eta/8$ and

$$
T=\lceil 2^{14}K/\eta^2\rceil .
$$

Let $b$ bound the number of bits of a tentative transcript, including all proposed orders and any auxiliary answer fields, using unique padding. Enforce the machine clock. Use

$$
m=b+4s+\lceil\log T\rceil.
$$

For a proposed transcript the queried points $z_i$ and groups $G_i$ are fixed. Require a record returning the proposed $M_i$ for each. Write

$$
\mathcal I=[T]\times\left(\prod_i G_i z_i\right)^m,\qquad
B=T\left(\prod_i |G_i|/M_i\right)^m .
$$

Guess the padding index in $[T]$ and a group element for every position in every repetition. Compute their images. Apply the first hash to the index and image tuple alone with cutoff probability $T/B$, using canonical framing. This is polynomial because powers have polynomial exponents and polynomial bit lengths. The hash sees no records or individual group elements.

If any divisor is proper then $B\ge2^m|\mathcal I|$ by orbit-stabilizer. The probability of **any** hit is at most $T2^{-m}$. Union over at most $2^b$ tentative transcripts costs at most $2^{-4s}$. A first wrong answer requires a proper divisor.

For the true transcript with all divisors full, $B=|\mathcal I|$. The number $C$ of distinct image hits has mean in $[T-1,T]$, taking $2^L$ at least as large as the domain. By (2), except with probability at most $2\cdot 8^{-K/2}$, one has $|C-T|\le 2uT$. Here and below the same bound follows from $u^2\mu\ge128K$ whenever $\mu\ge T/2$, and $1\le uT$.

### Second hash on complete records

On every hit test the entire word, now including the index, group elements and order records, with an independent hash having cutoff probability $1/F$, where

$$
F=\left(\prod_i D(z_i,M_i)\right)\left(\prod_i M_i\right)^m.
$$

For the correct transcript each image hit has exactly $F$ preimages, because the group elements giving one image form a coset of size $h_i$ and the self records occur just once per query. Conditional on the first hash, the second count thus has mean in $[C-1,C]$ by choosing $2^L$ at least the maximum number of complete words. If $|C-T|\le2uT$, this mean is at least $T/2$. By (2), except with probability at most $2\cdot 8^{-K/2}$, the final count differs from $T$ by at most

$$
2uT+1+u(1+2u)T\le\eta T.
$$

Only simulations of originally accepting outcomes need be retained. Empty lists of queries use the same padding and empty products. The sum of both tail bounds and the improper-transcript bound, multiplied by $2^{n+a}$, is below $2^{-n}$. This proves Theorem 4. $\square$

**Extensions.** Divisibility in the theorem can be weakened to the guarantee $M_i=h_i$ or $0<M_i\le h_i/(1+\gamma)$ for a common positive inverse-polynomial $\gamma$. Increase $m$ so that $(1+\gamma)^m\ge2^{b+4s}T$. Rational cutoffs are computed by integer arithmetic. Also, when only an estimate $\widetilde F$ of the total fiber size is known, the second mean before rounding is $CF/\widetilde F$ on the true transcript. Thus within-factor-two estimates on the **total** fiber still suffice for a linear ambiguity bound at fixed precision by (2). No per-query constant factor may silently be multiplied across an unbounded list.

**Weighted records.** It is enough to have nonnegative rational polynomial-time weights on the records such that the total weight of the full records is a known positive $D(z,h)$ of polynomial bit length. This includes certificates in different formats whose multiplicities are normalized by different denominators. For a list of at most $b_0$ queries choose a common power of two $R$ so large that, on every reached instance, the number of possible records divided by $R$ is at most $\eta D(z,h)/(16(b_0+1))$. Polynomial bit bounds on lengths and denominators suffice. Give a record of weight $w$ exactly $\lfloor Rw\rfloor$ copies by guessing an index. Use $RD(z_i,M_i)$ in place of each $D(z_i,M_i)$ in the second cutoff. The actual full count per query lies between $(1-\eta/(16(b_0+1)))RD$ and $RD$, hence the ratio of actual to predicted total multiplicity lies in $[1-\eta/16,1]$. If necessary scale $R$ further so each proposed $RD$ is at least one. The first filter is unchanged. The second conditional mean now lies in $[(1-\eta/16)C-1,C]$, still at least $T/2$ on the good first event. In the last deviation bound add $\eta(1+2u)T/16$, which still leaves the sum below $\eta T$. This establishes the same conclusion without requiring the exact number of full records.

**Small counts.** If the original machine has at most $p(n)\ge1$ accepting paths for a known polynomial $p$, take $\eta=1/(4p(n))$. Rounding the normalized simulation count to the nearest integer recovers the exact original count, since the absolute error is at most $1/4$. With the same advice this holds for each polynomial-time selected subfamily of paths. This is a rounding reduction to an unsigned count, without an assertion that rounded division preserves the counting class.

### Queries promised only along correct computations

The same conclusion holds for a promise oracle when every oracle query on every original path meets the hypotheses but a false answer can lead outside the promise. Suppose the purported checks are polynomially clocked on arbitrary strings and malformed parameters causing undefined operations are rejected. Here is a modification for the exact multiplicity case.

Let $b_0\ge1$ bound the number of queries. Put $s'=s+\lceil\log(b_0+1)\rceil$, $K'=4s'$ and $\eta'=\eta/(16b_0)$. Use a separate first test for **each** query, with independent hashes of order $K'$, padding
$T'=\lceil 2^{14}K'/(\eta')^2\rceil$ and $m'=4s'+\lceil\log T'\rceil$ repetitions. Use the first cutoff with that query alone and the primed parameters. At each query on the true path, the probability that any proper divisor can have a hit is at most $T'2^{-m'}$. Indeed the domain of images is common to all such proposals and the cutoffs are nested, with the largest bounded by $T'2^{-m'}$ divided by the true domain size. Include only the query index and its image data in this test, independently of proposed answers. A first wrong answer is therefore excluded by a test on a promised input, irrespective of all later behavior.

On the correct transcript the number $C_i$ of image hits for each query lies in $(1\pm\eta'/4)T'$ except with probability at most $2\cdot 8^{-K'/2}$ per query by the same first-stage bound. For $j$ actual queries the ratio $\prod_i C_i/(T')^j$ then lies in $[1-\eta/32,1+\eta/32]$ by Bernoulli's inequality and $e^x\le1+2x$ for $0\le x\le1$. The final filter on complete words now uses cutoff probability

$$
\frac{T}{(T')^j\prod_i \left(D(z_i,M_i)M_i^{m'}\right)}
$$

with the original $K$, giving the target mean within $\eta T/32+1$ on this event. Handle zero queries by supplying $T$ indexed copies directly. Estimate (2) gives the required final accuracy. The sum of failure bounds per fixed input and choice string is at most
$b_0(2^{-4s'}+2\cdot8^{-K'/2})+2\cdot8^{-K/2}$, still enough for the same simultaneous conclusion. This keeps the final scale independent of the number of promise queries.

## 4. Applications and collapse statements

For permutation groups of polynomial degree acting efficiently on polynomial-length points the self records exist. Use the [canonical subgroup table](../GraphAndTensorIsomorphismRecovery/Recovery.md) of a subgroup of the point stabilizer. Verify its generators, reconstruct the generated group and its canonical table, and compare the entire record. The group order divides the full order and only the full table attains equality. The underlying permutation group algorithms use point stabilizers, orbits and group order, as in [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002). The table depends on the given order of the permutation domain.

Orbit comparison for these actions reduces to orders in permutation groups acting on points. Query the stabilizer orders of $x$ and $y$, then of $(x,y)$ under $G^2\rtimes S_2$ acting on two copies with interchange. The last order is the product of the first two, doubled exactly when interchange lifts, equivalently when $x$ and $y$ are equivalent. The wreath product is a permutation group of twice the degree for positive degree, and the associated action is efficient. In particular this covers graphs. Intersection of prescribed local permutation cosets $\tau_i H_i$ is the orbit question from the identity tuple to $(\tau_i)$ for the action

$$
(\sigma,(h_i))\cdot(f_i)=(\sigma f_i h_i^{-1})
$$

of $S_r\times\prod_i H_i$ on tuples of permutations of $r$ points. Indeed the transporter equations say $\sigma=\tau_i h_i$ for all $i$. The group acts faithfully as a permutation group on disjoint blocks. These constructions verify the premises for the entire adaptive computation.

Consequently deterministic polynomial-time adaptive computations with all these permutation-action oracles have advice verifiers with $O(n+1)$ witnesses giving the same correct output, where $n$ counts input **bits**. In particular both graph isomorphism and its complement on $v$ vertices have $O(v^2+1)$ witnesses with polynomial advice. Exact reproductions of the transcript give the full group table, order and least transporter when requested. For the latter, pin successive images in increasing order, keeping the first extendible choice via an orbit query with the corresponding marked points. Return an absence symbol when comparison fails. For a nondeterministic computation with polynomially many accepting paths, Theorem 4 preserves polynomial ambiguity with advice.

For linear actions a polynomial-degree faithful permutation model is not assumed. Theorem 4 applies whenever the **self-order** hypotheses are established, including the case of known large multiplicity. A decision based on orders additionally requires an order encoding of that decision. For example the [one-bit construction](../TensorIsomorphismOneCoefficient/Cubes.md) encodes ordinary three-tensor comparison in a stabilizer order. This encoding alone supplies no self-order certificates. [The kernel criterion](Kernels.md) supplies such certificates for a class with an arbitrary permutation image on the labels.

Finally, an advice verifier with a positive linear bound on ambiguity does not automatically give one accepting path. If a language and its complement both have unambiguous advice verifiers, assemble the two advice lists for all reachable query lengths. Guess each answer and verify the corresponding side. Induction on the adaptive transcript gives exactly one successful continuation at every step. Thus deterministic adaptive functions belong to total $\mathsf{FUP}/\mathrm{poly}$ and both decisions to $\mathsf{UP}/\mathrm{poly}$. For GI even $\mathrm{GNI}\in\mathsf{UP}/\mathrm{poly}$ alone suffices by the [one final negative query simulation](../GraphAndTensorIsomorphismRecovery/Recovery.md), using advice for all possible final lengths. A general hypothesis $M\subseteq\mathsf{UP}/\mathrm{poly}$ gives the corresponding one-sided inclusion for FewP and the adaptive-query compression of Section 1 with an unambiguous advice oracle. The two-sided transcript argument uses a separate certificate for negative answers.

## 5. Exact bounds for individual fixed Boolean functions

There is a common formulation for the extremal examples in Sections 1 and 2. Let $f$ be a fixed Boolean function of $d$ bits, identified with subsets of $[d]$. Here $d$ is fixed, and the $d$ input languages may be arbitrary uniform UP tests. The following worst-case lower bounds hold relative to a single recursive oracle, which may also be taken to witness Theorems 2 and 3. They give finite combinatorial formulas without assuming a complexity-class separation.

**Theorem 5.**

1. Let $a(f)$ be the maximum number of changes of $f$ on an increasing chain of subsets starting at $\emptyset$. Exactly $\lceil\log(a(f)+1)\rceil$ deterministic adaptive queries suffice in the worst case, using an $M$ language. The relativized lower bound holds even allowing the auxiliary language in $\mathsf{NP}^A$ and direct access to $A$.
2. For increasing $f$ define $r(f)$ as follows. Label some subsets $T\subseteq[d]$ with levels from $1$ through $r$. For every $S$, the labeled subsets contained in $S$ must be absent if $f(S)=0$, and must have a **unique** highest labeled member if $f(S)=1$. Minimize $r\ge1$ subject to these requirements. Then $r(f)$ is the exact worst-case number of $M$ levels, with the relativized lower bound valid against polynomial advice. For a decreasing step, meaning any $S\subset S'$ with $f(S)=1$ and $f(S')=0$, even $\mathsf{NP}^A/\mathrm{poly}$ can fail.

**Proof.** For part 1 let $a_S$ be the maximum number of changes on a chain from $\emptyset$ to $S$. Extension shows that $a_S$ is weakly increasing. Its parity is $f(S)\mathbin{\mathrm{xor}} f(\emptyset)$. All these numbers can be tabulated since $f$ is fixed. Binary search with the increasing predicates $a_S\ge j$ proves the upper bound by Section 1. For the lower bound take a chain attaining $a(f)$, keeping just the initial set and the steps at which the value changes. In Theorem 2 add the required fresh marks at each step in place of the single new mark there. The $a(f)+1$ alternating values force that many leaves. This includes the zero-query constant case.

For part 2 labeling every positive set by one plus its size shows existence for increasing $f$. Given an optimal labeling, guess $T$ and a successful UP witness for each bit it requires. Use its label as the score, shifted down by one. Each available term has exactly one encoding, proving the upper bound.

For necessity use the random hidden addresses in Section 2. Fix a local verifier and addresses such that none of its chosen highest paths ever probes the hidden address of an absent row, simultaneously over all subsets. Suppose the verifier is correct everywhere on this cube. For each positive $S$, take the winner and let $T$ consist of the addresses' row indices actually read with an affirmative answer in the varying block. The very same witness and score survive on **every** superset of $T$. Indeed its positive probes are preserved, and none of its negative probes can read a new mark. Give $T$ the corresponding label, keeping the largest label if it occurs several times.

Every term contained in $S$ now supplies a witness there. The actual winner contributes its own term, so the largest available label is correct. Two distinct terms at that label would supply different winning witnesses, since on this same setting a deterministic verifier on one fixed witness has only one set of affirmative probes. The labeling therefore meets the definition of $r(f)$. If $f$ has a decreasing step the survival argument alone contradicts correctness, using any accepting path on the smaller set even without a score constraint. Thus for fewer than $r(f)$ levels, or for an NP verifier in the latter case, at least one of $2^d$ settings fails whenever the hidden-address property holds. Apply (1) with $\delta=2^{-d-1}$ and enumerate the finite truth tables on separate tags. This proves the lower bounds. $\square$

For example a threshold at $h$ among $d$ bits needs only one adaptive question when $1\le h\le d$, yet its exact worst-case score count is $d-h+1$. By contrast parity uses the largest query bound in Theorem 1 and, for $d\ge2$, has a decreasing step. Thus the two optimizations measure different features of the same truth table.
