# Deterministic recovery over arbitrary fields by refining a coarse repair

## Main result
Let $A$ be a symmetric matrix of order $n$ over an arbitrary field. A compatible explanation consists of a symmetric matrix $L$ of rank at most $r\ge1$ and at most $p$ corrupted sites. On the remaining principal square the off-diagonal discrepancy graph is $d$-degenerate. Every diagonal entry and every entry touching a corrupted site can be changed arbitrarily. All bounds are supplied. On inputs with no explanation the algorithm may return zero if the search fails. Reject a refined branch if its coarse invocation fails or exceeds the stated rank bound.

**Theorem 1.** With $b=p+r(4d+1)$ there is a deterministic algorithm taking $f(b)(n+1)^{O(1)}$ field operations, field equality tests and elementary discrete operations. Its symmetric output agrees with every compatible $L$ on a principal square missing $O(b)$ sites, including the corrupted sites. The deleted set can depend on the explanation. The bound on operations is independent of field size. We make no claim of permutation equivariance for the output, or of polynomial bit cost for arithmetic in infinite fields.
We first obtain a much coarser deterministic guarantee. Applying it again on the current active set compresses the pivot search into an explicit small-dimensional space. The exact pivot needed can be an unobserved row.

## 1. The search and its certificate
Write $t=4d+1$. Use two variants with an insertion error allowance $a\ge t$ and discard budget $B=p+ra$. An active domain $W$ starts full. Permit $r$ insertions of vectors written on their insertion domains, restricting them as the domain shrinks. Write $U$ for the current span. Each step is as follows.

1. Finish if $|W|\le4p$.

2. Peel simultaneously all rows of $A[W,W]$ within Hamming distance $t$ of $U$ if there are any. For each peeled row store any fit of that quality on $W$.

3. Otherwise branch on inserting a candidate specified below or discarding one eligible site. Enforce both budgets. Fail if no permitted choice remains.
For discards list for each current row all inclusion-minimal discrepancy sets of size at most $B+t$ for exact fitting outside the set. To do so, in the equations for at most $r$ coefficients, branch on dropping one equation from an inconsistent subsystem of at most $r+1$ equations. Such a subsystem is found by linear elimination. Stop at consistency or budget exhaustion. Every minimal solution can be followed by dropping equations in it. Keep only minimal sets, suppressing duplicates. There are at most $(r+1)^{B+t}$ sets per row. The same test with limit $t$ implements peeling.
A site is eligible if at least $|W|/(8B)$ listed occurrences contain it. There are at most $8B(B+t)(r+1)^{B+t}$ eligible sites. The returned matrix predicts zero on pairs touching discards or leftovers. For other pairs use the fit at the earlier peeled endpoint evaluated at the other endpoint, breaking simultaneous ties by the input order, and copy symmetrically.

**Lemma 2 (soundness).** Every successful path agrees with any compatible explanation outside at most

$$
Z(a)=5p+B+4r(t+4(2d+1)+1)
$$


sites, including its corruptions, regardless of how candidates were obtained.

*Proof.* Fix the explanation, extend inserted vectors by zero and take their span together with the row space of $L$. Its dimension is at most $2r$. Put $c=2d+1$ and $D=t+4c+1$. Process uncorrupted sites in reverse disappearance order, so every uncorrupted active domain is a prefix. Maintain $D$ independent lists of coordinate functionals on this space. Put a coordinate in the first list where it increases rank, otherwise skip it. The retained set $S$ has size at most $2rD$. Every skipped functional lies in the span of each list at that time. A vector nonzero at a skipped position therefore has at least $D$ nonzero sampled coordinates in any active domain containing that position.
At most $|S|/3$ uncorrupted rows have more than $4c$ errors on $S$, since on a rectangle of uncorrupted sets $X,Y$ there are at most $c(|X|+|Y|)$ errors by counting induced edges twice and allowing the diagonal. Delete these rows, $S$, corruptions, discards and leftovers. Every surviving peeled fit differs from its ideal on at most $t+4c$ sampled active coordinates. The difference extends to an element of the specified span, so it vanishes on all surviving active coordinates. This proves the claim, including the diagonal. $\square$

**Lemma 3 (tracking).** At a branching node fix one explanation. Track independent full rows or linear combinations of rows of $L$ whose restrictions agree with the corresponding insertions off a set $E$. Initially $E$ consists of the corruptions. At each insertion add at most $a$ new sites to $E$. Only discard sites in $E$. Call a row light if uncorrupted with at most $t$ errors on the current uncorrupted domain. There are more than $3|W|/8$ light rows. If at least $|W|/8$ light rows have full ideal rows in the tracked span, an eligible discard inside $E$ exists. Otherwise more than $|W|/4$ light rows have full ideal rows outside that span.

*Proof.* At least half the active uncorrupted vertices have induced discrepancy degree at most $4d$ and the diagonal costs at most one. There are more than $3|W|/4$ active uncorrupted vertices. Each dependent light row fits off its errors and $E$. A listed minimal set inside that union must hit $E$ or peeling was possible. The threshold follows by counting, since $|E|\le B$. No site can be discarded twice. If there is a new active site of $E$ available, the total discard budget has not been exhausted. $\square$
Thus it suffices in the second case to list one vector within $a$ errors, off the corruptions, of the restriction of **some** full ideal combination outside the tracked span. This consumes at most one dimension, and taking such a branch preserves tracking. Finiteness then gives a successful branch. Only the proof selects branches according to an explanation.

## 2. A coarse deterministic search
Set

$$
T=128(r+1)^2(d+1),\qquad a_0=r(p+(r+2)T).
$$



**Lemma 4.** The search with $a=a_0$ has a deterministic candidate list of size bounded by a function of $b$, constructed in $f_0(b)(n+1)^{O(1)}$ operations. In particular a coarse repair with exception bound $z=Z(a_0)$ is available on every principal submatrix.

*Proof.* Put $m=|W|$. If $m\le128(r+1)^2(p+1)$ list all observed active rows. Otherwise at most

$$
H=\lfloor m/(32(r+1)^2)\rfloor
$$


rows are either corrupted or have more than $T$ errors on the uncorrupted active columns. Indeed the latter contribute at least $T$ off-diagonal errors each, and there are at most $2dm$ such errors. Call the remaining rows regular.
Scan the rows retaining pivots. If the current row is within distance

$$
u=p+(r+1)T
$$


of the span of the observed pivots, record such a fit. Otherwise insert it as a pivot. At $r+1$ pivots remove these pivot **indices from the scan pool only**, and restart the entire scan on the remaining pool, still using every active column. Each removed batch includes an irregular row. Otherwise the full ideal rows of the batch would be dependent. At the first dependent one, a combination of the preceding observed rows would fit outside the corruptions and their combined error sets, contradicting insertion. Thus at most $(r+1)H$ indices are removed before a scan finishes with at most $r$ pivots. Use the pivots themselves as their fits. The fitting test uses the small inconsistent subsystems above with limit $u$.
We have vectors $v_i$ in a common space of dimension at most $r$ approximating the remaining observations. We need a large pool in which the regular fitted vectors span all fitted vectors. Obtain it without testing regularity. In the current pool extract disjoint bases of its vector span, taking a basis from the remaining indices whenever they still span the original space. If $H+1$ bases are obtained, stop. At least one is wholly regular. Otherwise remove the at most $rH$ indices used by these bases. The span dimension strictly drops. Repeat, stopping also if the span is zero. At most $r^2H$ more indices are removed. The final span is generated by regular fitted vectors, including in the zero case.
List zero and any basis of the final span as candidates. Suppose the second case of Lemma 3 holds. Fewer than $m/4$ indices in total were removed, so some light row with full ideal outside the tracked span remains. Its fitted vector may be zero. If zero, track that ideal row, which differs from zero on at most $u+T$ good-domain coordinates. Otherwise extend this fitted vector to a basis using regular fitted vectors. Match those basis elements linearly to their full ideal rows. Each basis element is within $u+T$ of its ideal off corruptions. Some member of the algorithm's chosen basis must map outside the tracked span. It is within $r(u+T)$ of that full combination on the uncorrupted active domain. $\square$

## 3. Small samples for differences of subspaces

**Lemma 5.** Given $m\ge1$ vectors with repetitions in dimension at most $R$ and an integer $K\ge1$, one can deterministically select a list of $f_1(R,K)\log^{O(1)}(m+2)$ of them hitting every single subspace and every difference of nested linear subspaces containing at least a $1/K$ fraction of the list. The time is $f_2(R,K)(m+1)^{O(1)}$ independently of the field.

*Proof.* Put $h=\lceil\log_2(m+2)\rceil$, $\eta=1/(4Kh)$ and $s=(100(R+1)Kh)^6$. Use a balanced binary tree on the occurrences. A leaf stores $s$ copies of its vector. At a parent mix the two empirical child distributions in proportion to their original numbers of leaves. Replace this distribution by $s$ equal-weight draws with additive error at most $\eta$ on all linear subspaces.
Indeed there are at most $(2s+1)^{R+1}$ distinct traces of subspaces on the two child lists. Each trace is cut out by the span of at most $R$ of its vectors, taking the empty span when needed. Enumerate these spans by elimination. In independent draws the expected number of bad traces is bounded by

$$
2(2s+1)^{R+1}\exp(-2s\eta^2)<1
$$


by the elementary Bernoulli tail inequality. The inequality follows directly from the chosen power, for example using $\log(2s+1)\le 3s^{1/3}$. Fix each draw without increasing the conditional expectation. The remaining count in each trace is binomial with rational parameter, so exact discrete arithmetic suffices.
Weighted averaging and induction give root error at most $h\eta$ on every subspace, hence at most $1/(2K)$ on each difference. This proves hitting. At each node $s^{O(R+1)}$ times polynomial work suffices. Powers of $\log(m+2)$ with parameter-dependent exponent are absorbed into a parameter factor times $m+2$ by maximizing $x^j e^{-x}$. This also covers the rational bit lengths. $\square$

## 4. Reducing the allowance to the true scale
Run the original search with $a=t$. At any branching node use Lemma 4 afresh on the current principal submatrix. Denote its coarse answer by $M$. It agrees with the restriction of the fixed ideal outside some unknown set $Z$ of size at most $z$ containing the active corruptions. Thus $\operatorname{rank}M\le r+2z$. This invocation uses only the coarse algorithm, with no recursive call to the refined procedure.
When $m=|W|\le64z$ list every row of the active observation. Otherwise mark every column on which $A$ and $M$ disagree in at least $m/(64z)$ rows. Write $J$ for the marked set. There are at most

$$
j_0=64z(2d+1+2z)
$$


marked columns since at most $(2d+1+2z)m$ entries disagree. Form the hybrid array $Y$ by using the columns of $A$ on $J$ and those of $M$ elsewhere. Its row dimension is at most $R=r+2z+j_0$.
Suppose the second case of Lemma 3 holds. Among its more than $m/4$ light rows whose full ideals lie outside the tracked span, omit the indices of $Z$ and those disagreeing between $A$ and $M$ on any column in $Z\setminus J$. Fewer than or equal to $m/32$ indices are lost. For a remaining index, on columns outside $Z\cup J$ the hybrid row is already ideal. On $Z\setminus J$ it equals the observed row by this omission. On $J$ it also equals the observed row. It therefore matches its own ideal off the corruptions except at at most $t$ columns of $Z\cup J$.
By pigeonholing, at least a fraction $1/K$ of all rows, for $K=8\cdot 2^{z+j_0}$, admit one common set of at most $t$ such exceptions. For this analysis delete those columns and the corrupted columns by a projection $\pi$. Let $V$ denote the full row space of $L$ and $V_0$ the tracked span. Write $\rho$ for restriction to $W$.
The key point is to hit a vector $y$ admitting a lift in $V\setminus V_0$ with $\pi y=\pi\rho v$. If $\ker(\pi\rho|_V)$ is contained in $V_0$, the eligible vectors in the row span of $Y$ form the difference of the inverse images of $\pi\rho V$ and $\pi\rho V_0$. Otherwise every vector in the first inverse image qualifies by adding a kernel vector when necessary. This second case is a single subspace, so we also use the single-subspace guarantee in the proof of Lemma 5. Both inverse images are taken under $\pi$ on the row span of $Y$.
Apply Lemma 5 in coordinates of that row span and list the sampled **hybrid** rows as candidates. Neither the exceptional sets nor either ideal subspace enters this calculation. The preceding fraction ensures that some listed row has the required lift, proving the tracking step with allowance $t$.
The refined search has at most $B+r$ branch choices on each path. The candidate factor raised to that power is a function of $b$ times a fixed polynomial in $n+1$ by the same logarithmic absorption as in Lemma 5. The coarser invocations have fixed polynomial exponent too. Lemma 2 with $a=t$ now proves Theorem 1. $\square$
