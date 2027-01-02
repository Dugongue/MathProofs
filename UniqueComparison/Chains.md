# Exact conditional output from a partial order of transcripts

We address the score requirement in [positive adaptive access](../IsomorphismAndExactPostselection/Positive.md). A polynomial height bound on a verifiable partial order suffices for exact conditional output and arbitrary prescribed residues, without a numerical score. If only polynomially many **longest chains of transcripts** exist, the dyadic and odd-list restrictions and the prime-exponent Mersenne conclusion also follow. The latter bound concerns transcripts, independently of how many witnesses occur inside them.

## 1. Lowered histories

Consider a polynomial-time adaptive program querying actual numbers of graph or dense finite-field tensor comparisons, with their factorizations. The model includes special-linear comparisons and the geometric conversions of [Orders](../TripleCounts/Orders.md). A lowered answer is zero or a positive divisor of the true count at that query, with only zero allowed if the true count is zero. Use canonical syntax, cache repeated questions, and clock all histories. We consider either of these conventions.

* For total observation use all lowered transcripts, including rejecting ones.
* For positive verification keep just accepting lowered transcripts. Require that rejection of the truthful run imply rejection of all lowered runs.

Write $\mathcal P$ for the resulting set. Whenever nonempty it contains the truthful transcript $\tau_*$. Assume a polynomial-time comparison of transcripts induces a strict partial order on $\mathcal P$ with greatest element $\tau_*$ and with chains of at most $h$ elements for a known polynomial bound $h$. No test for membership in $\mathcal P$ is assumed.

For each proposed transcript $z$ take the product of the signed report tests of [Orders, §2](../TripleCounts/Orders.md), checking syntax, deterministic replay and the appropriate final condition. Denote the positive and negative word counts by $A_z,B_z$. Then
$$
A_z-B_z=[z=\tau_*]
$$
when $\mathcal P$ is nonempty. Both signs vanish separately outside $\mathcal P$. Indeed the first untruthful reply has zero signed value, and each individual word certifies a lowering. To use a converted count with a known scale one can sum raw selectors over all raw reports mapped to the specified report by the increasing conversion. This still selects exactly the true converted answer and preserves the support property. The tensor application uses the previous signed source-order and unsigned prime-record arguments. No unique tensor maximum is needed in §§1–3.

## 2. Positive integer weights on chains

Let $y$ range over polynomial-length output strings and let $t(z,y)$ be any polynomial-time positive integer weight, bounded by $U$ of polynomial bit length, with $U$ given or chosen by the construction. Let $M\ge2$ be an arbitrary supplied polynomial-bit modulus.

**Theorem 1.** There is a polynomial verifier with no accepting words when $\mathcal P$ is empty. Otherwise the number outputting each $y$ is
$$
R\,t(\tau_*,y),\qquad R>0,\qquad R\equiv1\pmod M,
$$
with a single common $R$. It need not be computed. In particular the conditional distribution is exactly the prescribed normalized law.

Use two kinds of decorations of a transcript. A plain decoration is a positive word or a negative word with one of $M-1$ tags. Put
$$
w_z=A_z+(M-1)B_z.
$$
A signed decoration is an untagged word of either sign, with sign $\sigma$. It has a distinguished copy among the plain decorations, using the first tag on negative words. Choose $L$ a positive multiple of $M$ greater than $U$. For each nonempty chain $C=(z_1<\cdots<z_j)$ put
$$
W(C)=L^{j-1}\prod_{a=1}^{j} w_{z_a},\qquad
R=\sum_C W(C).
$$
The one-element chains sum to one modulo $M$ on success. All longer chains contribute zero modulo $M$. This proves the claims on $R$.

For each fixed label the basic contribution of $C$ is $W(C)t(z_j,y)$. Implement it by choosing one plain decoration per element and an index below $L^{j-1}t(z_j,y)$. When $j\ge2$ and the last decoration is a distinguished copy, change this index bound to
$$
L^{j-1}t(z_j,y)+
L^{j-2}\sigma\big(t(z_j,y)-t(z_{j-1},y)\big).
$$
It is positive since $L>U$. Thus the correction is ordinary unsigned acceptance. All words are polynomial in length because the chain bound is polynomial. Check all pairwise comparisons and all decorations. Use one encoding per chain, word, label and index with unique padding.

Group the **changes** by the nonempty chain $C$ before the last element was appended. With last element $z$ of $C$ they sum to
$$
W(C)\sum_{v>z}(A_v-B_v)\big(t(v,y)-t(z,y)\big).
$$
For $z\ne\tau_*$ with $W(C)>0$ the sum inside is $t(\tau_*,y)-t(z,y)$ because the true transcript strictly extends the chain. At height $h$ a contributing chain must already end at the greatest element. For $z=\tau_*$ the required change is zero. Every basic term has now become $W(C)t(\tau_*,y)$, proving the theorem.

This construction compares only pairs of transcripts and never needs their heights. Even when many lowered transcripts have witnesses of both signs, a single extra chain element corrects the conditional law.


## 3. Residues and output error

For any polynomial-time statistic $Y$ of length $\ell$ on the true transcript and any polynomial precision $r\ge1$, take
$$
t(z,y)=1+(2^r-1)2^\ell[y=Y(z)].
$$
Conditional on survival this gives exactly
$$
(1-2^{-r})\delta_{Y(\tau_*)}+2^{-r}\operatorname{Unif}(\{0,1\}^{\ell}).
$$
The total is $2^{r+\ell}R$. If instead it is important to read the correct output from multiplicities modulo $M$, use
$$
t(z,y)=M+C[y=Y(z)],\qquad C=1+2^{r+\ell}M .
$$
Now exactly the correct label has multiplicity congruent to one, all others have multiplicity divisible by $M$, and the fraction of incorrect labels among accepting words is less than $2^{-r}$. The same statement holds for the entire trajectory as output. These tests permit arbitrary mixtures of fields along the path and polynomially many successive queries.

In the total convention this gives a PostBPP procedure with an exact error law. For a decision use $\ell=1$ and $r=1$ in the first construction. A characteristic gap is already supplied by summing the signed selectors over the appropriate transcripts. The extra factor $R$ is uncontrolled in size beyond polynomial bit length. In particular the general chain argument gives no dyadic or polynomial-list normalization and no unambiguous verification merely from the congruence.

## 4. Restoring restricted totals from longest chains

Assume additionally that whenever $\mathcal P$ is nonempty the number of chains of **maximum cardinality** is bounded by a known polynomial $b$. A singleton greatest element can have many shorter chains below it. No bound on their number is required.

**Theorem 2.** Under this extra condition:

* In the total convention any polynomial-time Boolean function of the truthful transcript belongs to $\mathcal D\cap\mathcal O=\mathcal D\cap\mathsf{SPP}$ of [Classes](../IsomorphismAndExactPostselection/Classes.md). The string law in §3 can use a power-of-two total.
* In the positive convention there are no words on negatives. On positives the total can be a prime-exponent Mersenne number, with the fraction of incorrect output words at most $2^{-r}$. Alternatively the exact string law can use a power-of-two total.
* With the full-order uniqueness result of [TensorUniqueMaxima](../TensorUniqueMaxima/FullOrder.md) for tensor calls, the positive convention gives a unique highest-scoring word in polynomial range. The total convention gives a unique highest-scoring word carrying the true output on every input.

**Proof.** Guess a sorted tuple of $k$ distinct chains of a common length $j$, with $1\le k\le b$ and $1\le j\le h$. Compare them as strings of transcripts, ignoring any certificates. Check syntax, chain comparisons and the chosen final condition on every entry. Demand that each proposed reply be below the actual count at its own query. Once all transcripts are guessed this is one polynomial batch of increasing predicates, even if different transcripts visit completely different fields. In particular a proposed positive $d$ requires nonzero actual count divisible by $d$. A proposed zero needs no comparison. The sorted factorization data on proposed answers are checked uniquely.

For this batch use [Orders, §§2–3](../TripleCounts/Orders.md). On valid tuples its unsigned system has a highest occupied row of known mass $D$ with a common report of the true batch counts, and a supported signed selector of that row. On invalid tuples both systems are separately empty. Rank the tuples lexicographically by $(j,k)$, using a polynomial range. On a positive instance the unique highest **eligible tuple** consists of all longest chains. Each ends at the greatest element, since otherwise it could be extended.

Use [Choices, §§2–3](../TripleCounts/Choices.md) to realize any sufficiently separated targets indexed by the outer rank and local row. We detail the dependence on the tuple. For fixed $y$, every tuple at the same rank uses the same intervals of target lengths, but the actual target within an interval can depend on that tuple, in particular on the last transcript of its first chain. The local construction is run with the tuple fixed and reserves $2^a p$ words for the positive part $p$ of its supported unit gap $p-q$, where $a$ is the old test length. With $F$ old successes this gives a new count
$$
F+\sum_{\text{tuples at this rank}}(A-pF+qF)
$$
by rejecting the old successes in that reserve. At the best rank the sole eligible tuple resets the count to its own local $A$. Larger ranks add nothing. Uniform spacings and polynomial length follow from the same length estimates in Choices. Thus different mass normalizations at different tuples cause no problem.

For the dyadic law multiply the first weight of §3 by a sufficiently separated power of two indexed by the combined rank. For the Mersenne version choose sufficiently separated $T_i=2^{p_i}-1$ with prime $p_i$ as in [Targets, §5](../IsomorphismAndRestrictedCounts/Targets.md). At index $i$ give each label $B_i=\lfloor T_i/2^{r+\ell}\rfloor$ and the chosen label an additional $T_i-2^\ell B_i$. Increase the initial lengths and gaps by $r+\ell+3$ to allow all labels. These totals and the stated error follow by summation. A Boolean statistic in the total case has a characteristic gap by §1, so the intersection theorem in Classes applies to the dyadic test.

For the final assertion replace the local batch tests by full-order records. On each query permit report zero with a single default word, and positive reports from its comparison verifier. Every positive report divides the actual count. There is one word at the true report, including in the empty case. Use the sum of the report ranks from Orders as the last priority after $(j,k)$, filtering by the proposed divisibilities. On each eligible tuple the true reports uniquely maximize the sum. The graph version uses just the subgroup tables of Orders. For a metric transfer one scores the raw reports before the increasing conversion. All three priorities have polynomial range. This proves the assertion and gives a second proof of the output statements under these extra inputs by [Rows](../IsomorphismAndExactPostselection/Rows.md) with unit top mass.

The greatest row need not be recognizable by the verifier. If the **length** of a longest chain is supplied, that alone still need not certify either the completeness of the tuple or the truth of the underlying batch records. The distinction matters when passing from exact postselection to $\mathsf{UP}$.

