# Counts depending on a hidden report

## One batch

A row system has scores $0,\ldots,s$ and an $m$-bit witness test per score, with polynomial bounds. Each successful word reports a polynomial-length string. There is always an occupied row. At the highest occupied row $j$ the number of words is a positive polynomial-time computable integer $D$ fixed **before** reading the witnesses. They all give the same report $y$. Lower rows may behave arbitrarily.

Require also a gap selector. For each proposed pair $(i,z)$ a uniform GapP test has value one at $(j,y)$ and zero elsewhere. Equivalently one can sum any polynomial-time polynomial-bit integer weight of the pair against this selector and obtain its true value as a gap. Guessing a report uses a unique padded representation.

**Weighted count lemma.** For all sufficiently separated lists of positive polynomial-bit integers $t_i(z)$ given by a polynomial-time rule, there is a #P count equal to $t_j(y)$. It suffices to specify uniform computable bit-length intervals $[L_i,U_i]$ covering the targets at row $i$, with $L_0$ and every $L_{i+1}-U_i$ sufficiently large polynomially bounded quantities. The required lower bounds depend only on the row and selector machines and their size bounds. The witness length can be taken at most $U_s$ plus a polynomial independent of target lengths.

This extends the fixed-target argument in [Prescribing the accepting counts](../IsomorphismAndRestrictedCounts/Targets.md). All logs are binary. Invalid reports can be assigned fallback values within the intervals.

**Proof for multiples.** Put $Q=D^{s+1}$. First let $w_i(z)$ be multiples of $Q$ in the indicated intervals. Start with zero count $F_{-1}$ on a one-word domain. For $0\le i\le s$ use

$$
 F_i=D F_{i-1}+
 \sum_{r\text{ successful at }i}
 \left(\frac{w_i(z_r)}{D^{s+1-i}}-F_{i-1}\right).
$$

For each successful word $r$, embed the previous domain in the indicated interval of integers starting at zero and reject just its former successes. This is an ordinary test. There is one previous call on a path. With domain size $B_{-1}=1$ we can take $B_i=D B_{i-1}+2^m 2^{U_i}$. Then $B_i\le 2^{U_i+m+1}$ and there is room for each embedding by induction, for example with initial length and gaps at least $m+\lceil\log Q\rceil+5$. At row $j$ the $D$ subtractions cancel the first term. Later rows just multiply by $D$, giving $F_s=w_j(y)$.

**Arbitrary targets.** The same recurrence gives a count $f=f_j$ for $f_i=Q2^{(m+2)(i+1)}$. For these values the interval per row word is $D^i2^{(m+2)(i+1)}$. Each next interval is $D2^{m+2}$ times the previous, more than enough to hold the previous domain, whose size is at most $(D+2^m)$ times the previous interval. Put $K=f_s$. The selector gives a gap $z=K/f_j$ using weight $K/f_i$. Write $r_i(z')=t_i(z')\bmod K$. The selected remainder is a gap $a_+-a_-$ and we may write $za_-=u-v$ with counts $u,v$. Choose $C$ a positive multiple of $K$ covering the whole domain for $u$. This size can be set independently of target lengths, since the weight tag only needs the bit length of $K$. Reading the target involves deterministic work.

The nonnegative construction

$$
 a_++(K-1)a_-+f(C-u+v)
$$

has value $r_j(y)+Cf_j$ because $fz=K$. The complement for $C-u$ uses the entire domain of $u$. Subtract $r_i(z')+Cf_i$ from every target on paper. The resulting $w_i(z')$ are multiples of $Q$ and lose at most one bit if the initial length is large enough that $t_0(z')\ge2(K+CK)$ for every report. Apply the first part with one extra bit of separation and add the two counts. The domain bound follows by a disjoint tag.

## A fixed number of adaptive batches

Let successive systems be chosen by deterministic polynomial-time rules from earlier scores and reports, with uniform bounds over all histories. Pad each level to a common score range with empty high rows. At any history the current $D$ is computable, but different histories can give unrelated integers. The true trajectory follows the highest row and its common report each time. There is a gap selector for the entire trajectory by multiplying the selectors on the proposed history. The first incorrect step has zero value.

**Theorem.** The weighted count lemma holds with scores ordered lexicographically by the full vector of scores, reports given by the full history, and intervals uniform over reports at each vector. The depth is any fixed constant. The result concerns a positive target everywhere.

**Proof.** Induct on depth. At depth zero count indices below the supplied target directly. At the first level make the arbitrary-target correction as above. Use the first-level $f_i,K$ and the full selector for $r$, which now depends on the entire history. The resulting residual targets $w$ are again divisible by $Q$, lose at most one bit, and may vary over the remaining levels.

For first score $i$ and row word reporting $z$, the desired summand in the recurrence is now $w/D^{s+1-i}-F_{i-1}$ with $w$ evaluated on the true continuation from $(i,z)$. Let $B$ be an explicit upper bound on the preceding domain size. Generate by the induction hypothesis the count for the suffix target

$$
 w/D^{s+1-i}-B .
$$

Separately add $B-F_{i-1}$ by complementing the old test in that domain. This implements the summand for every successful first word. At the true first score all $D$ continuations are identical as inputs to this procedure, so cancellation gives precisely the residual target after later row multiplications. Add the first correction.

Here are details ensuring that the bit budgets are uniform. Suppose the induction hypothesis requires initial lengths and gaps at least $H$ and uses at most the last upper length plus $h$ bits, with common polynomial bounds over all first reports. Let $U_i^*$ end the block of suffix intervals at first score $i$. For the previous domain use $B=1$ initially and then $2^{U_{i-1}^*+h+m+4}$. Put $q=\lceil\log Q\rceil$. If all initial lengths and gaps exceed $H+h+m+q+12$ and also the first correction requirement, division and subtraction above cost at most $q+2$ bits in total relative to the original target. Indeed the quotient after removing the correction is at least twice $B$. Thus each suffix interval can keep its original upper endpoint and lower its bottom by $q+2$. The suffix verifier needs at most $U_i^*+h$ bits. Use a tag to choose the $D$ copies of the previous test, the row word and suffix test, or the row word and complement. The domain uses at most $U_i^*+h+m+4$ bits. This proves the inductive domain estimate, allowing another tag for the correction. Take common polynomial majorants before choosing targets. No maximization over exponentially many reports is needed.

In the row loop each path enters at most one earlier-row call at a time. It enters a suffix verifier only on a branch that does not also execute that previous test. The suffix uses its domain bound as a number. It never calls the old verifier to evaluate its target. Thus unrolling gives polynomial time at fixed depth. This argument avoids a common multiple over all possible second-batch fields.
