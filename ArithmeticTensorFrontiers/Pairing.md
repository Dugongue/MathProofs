# Which joint divisibility tests recover the pairing of primes?

*Written proofs for review. No formal verification or priority claim.*

## 1. Problem and relation to earlier results

An integer diagonal can have identical valuation multisets at every prime to those of another diagonal without permitting one common permutation of the entries. The pairs $(2,3)$ and $(1,6)$ already show the problem. We ask which joint divisibility tests restore the missing information under an explicit squared norm cap. We determine the unique smallest fixed set of binary tests, the exact arity needed even for adaptive testing, and a polynomial adaptive reconstruction method attaining that arity.

Fix $d\ge1$, a finite set $P$ of primes, and an integer $B\ge d$. The input consists of $d$ nonzero integers $x_i$ with $\sum_i x_i^2\le B$. The target is the **multiset** of positive integers

$$
y_i=\prod_{p\in P}p^{v_p(x_i)}.
$$

Thus sign, order and factors outside $P$ are irrelevant. This is exactly the joint valuation profile up to a common permutation. Each $y_i$ divides $|x_i|$, and every admissible tuple of such positive products realizes itself. All arguments may therefore use $y_i$ as inputs. A separate zero symbol, if present, is assumed previously distinguished.

The two-site rule in [Simultaneous adelic comparison and arithmetic tensor geometry, §1](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf) gives the normalized reading $d^{-1}\sum_i p^{-a v_p(x_i)}$ at positive integer scale $a$. For $p^a>d$, the base-$p^a$ digits of the unnormalized sum recover the valuation counts without carries. Thus exact readings permit the single-prime information. A joint test is an **additional observation**. Multiplying marginal means would incorrectly mix indices.

For every $n>1$ with prime factors in $P$, write $H(n)=\#\{i:n\mid y_i\}$. The permitted binary questions are

$$
Q(n,t)=[H(n)\ge t],\qquad 1\le t\le d.
$$

Their arity is the number of distinct prime factors of $n$. The focus is coverage of every admissible input. One can always ask all counts up to $\lfloor\sqrt{B-d+1}\rfloor$ and recover multiplicities by descending subtraction. Our question is which tests can be omitted.

The unweighted minimum volume $2^j$ of a nontrivial design trade of strength $j$ is classical, see [H. L. Hwang, On the structure of (v,k,t) trades](https://doi.org/10.1016/0378-3758(86)90131-X). The parity construction below is related to that result. Our cutoff uses the actual prime powers, squared norm and threshold of each binary question. We treat this as a solution to the stated observation problem, without claiming resolution of an external design conjecture.

## 2. The precise fixed family

Let $S$ be the prime support of $n$, $s=|S|$, $h=2^{s-1}$, and $R=\prod_{p\in S}p$. Put

$$
E(n)=\sum_{\substack{A\subseteq S\\ |A|\ {\rm even}}}
\left(\frac{n}{\prod_{p\in A}p}\right)^2
=\frac{(n/R)^2}{2}\left(\prod_{p\in S}(p^2+1)+\prod_{p\in S}(p^2-1)\right).
$$

The identity follows by adding the even and odd generating expansions with opposite signs on omitted primes. In particular $E(n)$ exceeds the analogous odd sum by $(n/R)^2\prod_{p\in S}(p^2-1)>0$.

**Theorem 1.** Call a question essential when both inequalities hold,

$$
t-1+h\le d,\qquad
d-h+E(n)+(t-1)(n^2-1)\le B .
$$

A fixed family of questions suffices for recovery if and only if it contains every essential question. Each essential question has a pair of admissible inputs distinguished by that question alone among **all** permitted questions.

**Proof of necessity.** For each $A\subseteq S$, put $z_A=n/\prod_{p\in A}p$. Make one input from the even $A$ and the other from the odd $A$. Pad both with $t-1$ copies of $n$ and $d-h-t+1$ copies of one. The larger squared norm equals the left side of the second inequality. The first inequality makes padding possible. For a divisor $m$ of $n$, the subsets with $m\mid z_A$ are precisely all subsets of the primes whose exponents in $m$ are smaller than in $n$. Unless $m=n$, their alternating sum vanishes. For $m$ not dividing $n$, none qualify. The only count that changes is $H(n)$, from $t-1$ to $t$. This proves the assertion.

**Proof of sufficiency.** Two distinct inputs as multisets differ in some count by descending subtraction. Take the smallest $n$ with unequal counts. Let $c+\delta$ and $c$ be the two counts, with $\delta>0$. Every proper divisor has the same count, including $H(1)=d$.

For each $A\subseteq S$, count entries with valuation exactly $v_p(n)-1$ at primes in $A$ and at least $v_p(n)$ on $S\setminus A$. These are disjoint cells. Inclusion-exclusion gives the cell count as

$$
\sum_{J\subseteq A}(-1)^{|J|} H\left(n/\prod_{p\in A\setminus J}p\right).
$$

Thus the signed difference between the two cell counts is $(-1)^{|A|}\delta$. The first input has at least $\delta$ entries in each even cell and $c$ additional entries in the empty-subset cell. In the $A$ cell the least possible entry is $z_A$. Consequently

$$
d\ge h\delta+c,\qquad B\ge d+\delta(E(n)-h)+c(n^2-1).
$$

Take $t=c+1$. The two inequalities for essentiality follow from $\delta\ge1$ and $E(n)\ge h$. The inputs disagree there, proving sufficiency. In fact $E(n)-h\ge n^2-1$, so all thresholds between the two counts are essential. $\square$

**Prices and errors.** For nonnegative question prices the exact minimum fixed price is the sum of the prices of the essential questions. Each has $n^2\le B-d+1$. If some questions are unavailable the missing essential ones are the unique minimal repair within this language. If arbitrary batches of questions are sold together, fixed coverage is exactly covering the essential questions by batches.

In a fixed schedule allowing repeats, with at most $b$ flipped replies and $e$ marked erasures, recovery is possible exactly when every essential question is asked at least $2b+e+1$ times. Majority among surviving replies suffices. For necessity use its private pair. If there are at most $2b+e$ differing positions, erase up to $e$ to leave at most $2b$, then split the remaining disagreements between the two inputs to produce the same received word.

**Numerical boundaries.** For $d=2$, $Q(6,1)$ becomes essential at $B=37$. For $Q(12,1)$ the threshold is $148$, witnessed by $(12,2)$ and $(6,4)$. At $d=4$, $Q(30,1)$ enters at $938$ via $(30,5,3,2)$ and $(15,10,6,1)$. At $B=937$ all three-prime questions can be omitted when $P=\{2,3,5\}$.

## 3. Exact arity and full marginal queries

A full marginal query on $U\subseteq P$ reports the multiset of joint valuation vectors restricted to $U$. It determines all divisor counts supported in $U$ and conversely, by the same descending subtraction. Define

$$
r=\max\left(\{0\}\cup\left\{s\ge1:
s\le |P|,\ 2^{s-1}\le d,\ d-2^{s-1}+E(p_1\cdots p_s)\le B\right\}\right),
$$

where the primes of $P$ are listed in increasing order.

**Corollary 2.** The least possible maximum arity for recovery is $r$, even for adaptive procedures. A fixed menu of full marginals suffices exactly when every support of an essential question is contained in a menu member.

**Proof.** With a fixed support, reducing exponents to one and taking $t=1$ minimizes the two requirements. For squarefree products of $s$ primes, the even sum is nondecreasing in each prime, so the $s$ smallest are cheapest. Hence $r$ is the maximum essential arity. Theorem 1 proves sufficiency. For necessity, the private pair for an essential question agrees on every marginal missing any one of its primes. If a procedure never covers its support, the pair takes the same path through that procedure. $\square$

In particular $r\le 1+\lfloor\log_2 d\rfloor$, with equality for enough primes and a sufficient cap. The arity can be found by scanning the prime list and evaluating products. It does not require listing the hidden inputs.

## 4. Reconstruction in polynomially many binary questions

**Theorem 3.** An adaptive procedure recovers the target using only arity at most $r$ and at most

$$
O\left(d^3 |P| (1+\log d)^2 (1+\log\log(B+2))\right)
$$

binary questions. Its computation is polynomial in $d$, the bit lengths of the primes and $\log(B+2)$. It does not assert minimum adaptive cost.

**Step 1. Simulate intersections of few predicates.** Put $L=1+\lfloor\log_2 d\rfloor$. For any list of at most $L$ distinct prime powers on different primes, consider their divisibility indicators. We can obtain the number of entries satisfying all of them. For each subset $A$ of the list of size at most $r$, ask for the intersection count by binary search in $[0,d]$ using the product divisor, taking the empty count as $d$.

Proceed in increasing size for the subsets $A$ of size greater than $r$. Write $z$ for the missing count, and denote the individual prime powers in $A$ by $q_j$. Each binary pattern count on $A$ is affine in $z$ with coefficient $+1$ or $-1$ by inclusion-exclusion. Impose nonnegativity of all these counts and the bound

$$
\sum_{D\subseteq A}\#\{\text{entries with exactly the successes in }D\}
\prod_{j\in D} q_j^2\le B.
$$

This is a system of linear inequalities in one unknown. An actual input gives at least one integer solution. If two integers worked, take the larger. Its binary table would have at least one entry in each cell with an even number of failures. Those cells require at least $2^{|A|-1}$ entries and total squared norm, including unit costs for all remaining entries, at least $d-2^{|A|-1}+E(\prod_{j\in A}p_j)$, since $q_j\ge p_j$. This contradicts $|A|>r$. Thus the solution is unique and computed by interval arithmetic. At most $2^L\le2d$ direct count searches are needed in this simulation. Even enumerating all inclusion-exclusion terms on all subsets costs at most a constant to the power $L$, polynomial in $d$.

**Step 2. Isolate an entry.** Work with the residual multiset after subtracting entries already recovered. Begin with the entire nonempty residual multiset. A cell is defined by the yes and no outcomes of at most $\lfloor\log_2 d\rfloor$ prime-power divisibility tests. To count the cell, or the cell intersected with one additional positive test, expand the negative conditions by inclusion-exclusion. Merge simultaneous divisibility constraints by least common multiple. This requires at most $d$ calls to Step 1, followed by subtraction of known entries satisfying the cell.

At each prime find the minimum valuation in the cell by binary search, asking when every entry in the cell is divisible by the given power. An upper endpoint larger than all valuations is the binary bit length of $B$. Also test one level above the minimum. If the latter splits the cell, retain a smaller nonempty side, possibly the side of failures. Restart the scan on this smaller cell. Each such split at least halves the size, so the path uses at most $\lfloor\log_2 d\rfloor$ tests defining its cell. A scan without a split determines one common valuation vector across the cell. Output the corresponding product as many times as the cell size, remove those entries from the residual multiset and start again. If $P$ is empty all entries are one.

There are at most $d$ restarts from the residual multiset, at most $L$ scans per restart, and $O(1+\log\log(B+2))$ cell counts per prime in each scan. Each cell count uses $O(d^2(1+\log d))$ binary questions. Products and counts in these operations have polynomial bit lengths. This proves the stated bound. $\square$

## 5. An exact adaptive advantage

Suppose $d=2$, there are $m\ge2$ primes, and $B\ge1+(\prod_{p\in P}p)^2$. Single-prime valuation multisets are given initially. An additional observation supplies a full marginal on at most $q$ primes, with $2\le q\le m$.

**Proposition 4.** The optimal adaptive worst-case number of additional observations is $\lceil (m-1)/(q-1)\rceil$. The fixed schedule optimum is the minimum number of subsets of size $q$ covering all pairs of primes. For $q=2$ these values are $m-1$ and $\binom m2$.

**Proof.** A prime is active if the two valuations differ. Choose any active prime as reference, with the smaller valuation marking the first entry. Read batches containing that prime and at most $q-1$ other active primes. Inactive primes need no pairing. If none are active there is nothing to read.

For the lower bound consider the common initial data $\{0,1\}$ at every prime. All $2^{m-1}$ assignments modulo exchanging the entries are feasible. Indeed a split into products $a,b$ has $a^2+b^2\le1+a^2 b^2$. Each observation has at most $2^{q-1}$ outcomes on these worlds. Counting leaves gives the adaptive lower bound. The fixed lower bound uses the private pair for each two-prime question at threshold one. Covering every pair suffices by comparison to the reference prime. $\square$

The fixed schedule is chosen before even the free marginal data are inspected. Choosing the reference based on those data is the source of the adaptive advantage. The proposition identifies a covering-design parameter and does not evaluate all such numbers.

## 6. Finite checks

With primes 2, 3, 5, the seven parameter pairs $(d,B)$ tested were $(2,36),(2,37),(2,147),(2,148),(3,200),(4,937),(4,938)$. Across 6,250 admissible multiset instances counted with repetition across caps, reconstruction agreed with enumeration. For 217 candidate questions counted across the seven runs, the least cap of a private pair when within range agreed with the formula, and essential replies separated all admissible multisets. Independent small decision-tree checks gave adaptive pair prices 1, 2 and 3 for 2, 3 and 4 active primes. The proofs above do not rely on the checks.
