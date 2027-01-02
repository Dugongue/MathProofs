# Positive adaptive access and sparse projections

Call a deterministic oracle computation positive at its actual oracle if rejection implies rejection after replacing the yes set by any subset. The usual global monotonicity condition suffices. Clocks apply to all histories. Repeated queries can be answered from the transcript. Compare [positive Turing reductions](https://arxiv.org/abs/cs/9906028) and the [earlier bounded-round EP result](../PowerCountsAndWitnessSeparation/structure.md).

## Unrestricted rounds with sparse positive labels

Write $A=\mathrm{EP}\cap\mathrm{MNP}$. EP uses zero accepting words on negatives and a power of two on positives. MNP uses zero and a positive Mersenne number. By [Intersection](../IsomorphismAndRestrictedCounts/Intersection.md), membership in $A$ is equivalent to EP together with a supported unit gap, meaning a difference of counts equal to the language bit with both counts separately empty on negatives.

**Theorem 1.** Suppose $B(x,y)$ and $H(x,S)$ are in $A$, with polynomial-length labels and sorted lists of distinct labels of size at most a polynomial $p$. Write $R=\{y:B(x,y)\}$. Accept if some $S\subseteq R$ of size at most $p$ satisfies $H(x,S)$. Suppose on accepted inputs $|R|\le p$ and $H(x,R)$ holds. Then this language is in $A$. There is no bound on $|R|$ on rejected inputs.

For EP, guess $S$, attaching EP words for $H$ and every selected label. Score by $|S|$. On positives the highest row has just the list $R$ with a product of powers of two, and on negatives all rows are empty. The [highest-row EP theorem](../PowerCountsAndWitnessSeparation/counting.md) applies. For the supported unit gap use

$$
 \sum_{S\subseteq T,\ |T|\le p}(-1)^{|T|-|S|}
 \chi_H(x,S)\prod_{y\in T}\chi_B(x,y).
$$

Use supported gaps for the factors. On negatives each summand has a false factor and hence no words of either sign. On positives restrict to $T\subseteq R$ and sum first over $T$ containing a fixed $S$. Only $S=R$ remains. This proves the theorem.

Consequences include the following.

* One can test polynomial thresholds on the number of true labels in exponentially indexed families of graph and tensor comparisons when the number is polynomially bounded on accepted inputs. Count labels, regardless of how many actual isomorphisms each has.
* For arbitrary polynomially adaptive positive calls to an oracle in $A$, suppose all possible queries belong to a polynomial-time recognizable universe with only polynomially many true members on accepted inputs. Use those true members as $R$ and simulate the computation on $S$ for $H$. Positivity gives the required implication.
* Alternatively assume only polynomially many consistent accepting transcripts on accepted inputs in which every claimed yes is true, allowing false no answers. Use such transcripts as labels. Their test lies in $A$ by conjunction and deterministic replay. Positivity excludes these labels on negatives because replay with precisely the claimed yes set succeeds. Use the nonempty-list predicate for $H$.

These results include mixed graph and finite-field tensor calls by [Targets](../IsomorphismAndRestrictedCounts/Targets.md).

## Adaptive counts with an output on every surviving word

The decision-only conclusions for bounded best choices are related to [Choices](../TripleCounts/Choices.md). In particular Theorem 1 also follows there by scoring an eligible list by its cardinality. We now control the **individual output multiplicities** using [the divisibility of reports](../TripleCounts/Orders.md). This permits an auxiliary test to carry accurate information even when the accepting decision ignores most of the transcript.

A deterministic polynomial-time program asks for actual comparison counts, including factorizations, and can branch on the results. Zero means no isomorphism. The homogeneous self-comparison gives the source order. A lowered run may answer any query by zero or a positive divisor of its true count at that history. The program caches repeated queries. Require two properties.

1. If the truthful run rejects, every lowered run rejects.
2. A polynomial-time integer score in $0,\ldots,s$ with polynomial $s$ makes the truthful accepting transcript the unique highest among accepting lowered runs on every positive input.

**Theorem 2.** Use any polynomial-length output label $y$ and a polynomial-time rule assigning a positive polynomial-bit multiplicity $t_i(\tau,y)$ to each syntactically valid accepting transcript $\tau$ of score $i$. Require sufficiently large initial bit length and sufficiently separated length intervals in score order, uniform over transcripts and labels as in [Rows](Rows.md). There is a polynomial-time verifier that on rejection has no accepting words and on truthful acceptance has **exactly** $t_j(\tau_*,y)$ words outputting each $y$, where $\tau_*$ is the true transcript of score $j$. There is no bound on the number of lowered runs beyond the polynomial clock.

**Proof.** For each proposed transcript $\tau$ multiply the unsigned tests $U$ and separately the signed tests $V$ in [Orders, Section 2](../TripleCounts/Orders.md) for all reported counts, using unique sorted factorizations. Denote the products by $u$ and $v$. Their properties are as follows.

* Any word of $u$ or either sign of $v$ forces a lowered run. In particular both signs vanish separately outside the allowed report order.
* On the truthful transcript $u=D$ for a known positive integer computed from the queries on that transcript, and $v=1$. Indeed $D$ is the product of ambient normalizations. It can vary with $\tau$.

For graphs these are the subgroup records. For tensors this step uses the stronger fact from [the signed source proof, Section 7](../FiniteFieldTensorEPAudit/counting.md) that even lower signed records report divisors of the true stabilizer order, as explained in Orders. The earlier prime-record input is also required.

Fix $y$. Begin with a zero count and process scores in increasing order. At a score let $F$ be the preceding count on a domain of $2^b$ words. Keep one copy of $F$. For each guessed accepting transcript of this score add the following unsigned test. Write $t=t_i(\tau,y)$ and $r=t\bmod D$. Form the gap

$$
 a_+-a_-=v(r-F).
$$

Since $r$ has bit length bounded by that of $D$, the two domains need at most $b+P$ bits for a uniform polynomial $P$ independent of target lengths. On a path the old verifier is called at most once. Take $C=2^{b+P}$. The added count is

$$
 a_+ +(D-1)a_- +u(C-a_-)+u\left(\lfloor t/D\rfloor-C\right).
$$

Use complementary testing for $C-a_-$, and choose the spacings to ensure $\lfloor t/D\rfloor\ge C$. All four parts are empty outside lowered runs. At the true transcript substitution gives $r-F+D\lfloor t/D\rfloor=t-F$. At the highest accepting score there is exactly one possible contributing transcript, so this addition resets the count to $t$. Higher rows add nothing. On a rejecting input no row adds any words.

For explicit bounds take $P$ also to bound the lengths of the transcript, the unsigned test and $D$. If $L_i,U_i$ are the current lower and upper lengths, $L_i\ge b+2P+3$ suffices. A disjoint tag, transcript and the displayed domains need at most $U_i+4P+8$ bits for the new test. Thus initial length and successive gaps at least $6P+12$ suffice starting at width zero. The row loop makes at most one previous call per path. Guess $y$ once outside the loop with common padding. This proves the theorem.

**Fixed batches.** In a fixed number of adaptive batches sum the ranks of the reported counts in each batch, using rank zero for zero and $1+\lfloor\log_2 d\rfloor$ for a positive $d$. Score by the resulting vector in lexicographic order, encoded in polynomial range. At the first deviation all queries in that batch are fixed, and every strict lowering loses rank. Thus the score condition is automatic. The rejection condition holds for positive access to comparison bits by replay with the subset of yes answers asserted on the path. It also holds for any procedure accepting only upwards under replacement of its lowered reports by truthful ones.

For a single output label one obtains on positives any target set satisfying the printing condition in [Targets](../IsomorphismAndRestrictedCounts/Targets.md). This includes $2^p-1$ for prime $p$ and factorials. For multiple outputs one can combine two restrictions. Let $Y$ be any $\ell$-bit statistic computable in polynomial time from the true transcript and require an exponentially small fraction of incorrect outputs among accepting words, **while keeping a prime-exponent Mersenne total and empty negatives**. For polynomial precision $r\ge1$, choose sufficiently separated $T_i=2^{p_i}-1$ with prime $p_i$. At each label use

$$
 B_i=\left\lfloor T_i/2^{\ell+r}\right\rfloor,\qquad
 t_i(\tau,y)=B_i+(T_i-2^\ell B_i)[y=Y(\tau)] .
$$

Require the first length and successive gaps to exceed the theorem's bounds by $\ell+r+2$. This is possible by the prime number theorem as in Targets. The lengths now qualify and the total is exactly $T_j$. The fraction of incorrect words is $(2^\ell-1)B_j/T_j\le 2^{-r}$. All reported bits can be recovered together in this sense. Exponentially unlikely survival remains possible.
