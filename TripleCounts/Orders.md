# Testing actual isomorphism counts with prescribed accepting counts

## 1. The theorem

Take a polynomial list of comparisons. Use graph isomorphism and dense tensor comparison over explicitly given finite fields, including the simultaneous determinant conditions in [Targets, §3](../IsomorphismAndRestrictedCounts/Targets.md). This allows named spaces, primal and dual slots and multiple tensors. Charge dimensions and slot lists explicitly. Let $x_i$ be the **actual number of witnesses** for comparison $i$, counted as group elements. In particular $x_i=0$ on failure. If positive it is the order of the homogeneous source stabilizer.

On reports put
$$
a\preceq b\quad\Longleftrightarrow\quad a=0\ \text{or}\ (a,b>0\text{ and }a\mid b).
$$
Each positive report must divide the known ambient group order $N_i$. A list of reports need not be jointly realizable by an actual input.

**Theorem 1.** Let $B$ be a uniform polynomial-time predicate on the input and the report vector, increasing in this order on the full product of report domains. The decision $B(x)$ belongs to $\mathrm{RC}_T$ for every target set with the spacing property of [Targets](../IsomorphismAndRestrictedCounts/Targets.md). In particular it belongs to $\mathrm{EP}\cap\mathrm{MNP}$ and permits prime-exponent Mersenne counts. The predicate may use the sorted prime factorizations of the ambient orders and reports as additional data, with a separate symbol for zero.

Examples include binary lower thresholds on actual comparison counts, nonvanishing together with divisibility by a given integer, and thresholds on sums of products of counts with nonnegative weights and polynomial evaluation cost. The restricted count is the number of accepting words of a new verifier. The actual counts need no short list of possible values.

The graph proof uses canonical permutation group tables. The tensor result depends on two earlier matrix-group proofs, specified below. It uses a divisibility property **at lower scores** stronger than the interface needed in Targets. The reductions here do not independently certify those inputs.

## 2. A positive count and a signed count for each report

For one comparison of actual count $x$ construct uniform families indexed by reports $d$. A count means the number of accepted binary words of a polynomial-length test. A signed count is a difference of two counts.

* The unsigned count $U(x)$ at the true report is exactly $D$ for a known positive integer $D$ of polynomial bit length independent of $x$.
* The signed count $V(d)$ has value $[d=x]$.
* Every word of $U(d)$ or of either sign of $V(d)$ requires $d\preceq x$.

Use canonical padding, weights via signs and bounded tags, and independent words for products. Sorted factorizations can be guessed uniquely and checked by multiplication and primality as in Targets. This adds no multiplicity and needs no factoring algorithm. Trivial groups can be treated directly.

### Graphs

Use one word of report zero and, for each verified subgroup $K$ of the source automorphism group, its canonical table and an isomorphism least in its right coset under $K$. Report $|K|$. These are the polynomial tests of [Targets, §3](../IsomorphismAndRestrictedCounts/Targets.md), using [the permutation proof](../UniqueScoresAndIsomorphism/structure.md). The full group on success gives one word. Every other positive report is a proper divisor of $x$. Thus $D=1$.

Give zero rank zero and each positive $d$ rank $1+\lfloor\log_2 d\rfloor$. Write $U_r$ for the total unsigned count at rank $r$. Take
$$
V(d)=U(d)\prod_{r>\operatorname{rank}(d)}(1-U_r).
$$
All ranges are polynomial. A lower nonempty report is killed by the true row, since a proper divisor is at most half. All signed words still require a word of the indicated report.


### Tensors

Let $H$ be the homogeneous source stabilizer of order $h$ and $N$ the order of the ambient product of general linear groups. The actual count is either $0$ or $h$. Put $s$ equal to the binary length of $N$, and take the list $P$ of its distinct prime divisors with 2 adjoined if absent. Put $l=|P|$.

We use the following precise inputs.

* [The source proof, §7](../FiniteFieldTensorEPAudit/counting.md) has polynomially many ordered signed rows. The highest occupied row has signed sum one and reports $h$ throughout. Crucially **every accepted record reports a divisor of $h$**. Indeed the reported product there divides $|P_0|\,|\mathcal N|$ in the notation of that proof, writing $P_0$ for its subgroup. This divides the order of the intersection of $H$ with the proposed flag stabilizer and hence divides $h$. Divisibility by $N$ alone would not give this conclusion.
* [The positive prime records, §2](../FiniteFieldTensorEPAudit/matrix.md) give counts $b_{\ell,j}$ for $\ell\in P$. These are empty at every index if $x=0$. Otherwise no word occurs above $j=v_\ell(h)$ and the count at that index is $(h/\ell^j)^2$.

For $U(0)$ use $D=N^{2s}$ words. For positive reports take one prime record for each $\ell$, report $d=\prod_\ell \ell^{j_\ell}$, require $d\mid N$, and give the tuple $D/d^{2(l-1)}$ tags. These are integral since $l-1\le s$. Any positive report with a word divides $h$ and requires a comparison. At $d=h$ on success the untagged product count is $h^{2(l-1)}$, as required.

For the signed source rows let $u_r(d)$ be their signed counts at a given report, $u_r$ their totals. Set
$$
L(d)=\sum_r u_r(d)\prod_{t>r}(1-u_t).
$$
Then $L(d)=[d=h]$ by the highest occupied row. Every signed word here reports a divisor of $h$, even when there is no comparison.

For each positive report obtain integer coefficients $z_\ell(d)$ by the Euclidean algorithm such that
$$
\sum_{\ell\in P} z_\ell(d)(d/\ell^{v_\ell(d)})^2=1 .
$$
The gcd is one because each prime factor of $d$ is absent from one term. Successive two-integer identities have polynomial total coefficient bit length, since at each of polynomially many steps the bit length increases by at most a constant times the length of $N$. Now take
$$
V(d)= L(d)\sum_{\ell\in P} z_\ell(d)b_{\ell,v_\ell(d)}
\quad(d>0),\qquad
V(0)=1-\sum_{d>0}V(d).
$$
The sum uses one guessed polynomial-bit report, without enumerating the divisors. On success the only nonzero positive-index value occurs at $h$ and is one. Every term at a positive report needs a prime record and a source record for that report. Thus it requires actual success and divisibility by the reported number. At zero the support requirement is automatic. This proves all three properties.

## 3. Aggregation

Use the rank from the graph argument for every coordinate, adding these ranks to get a polynomially bounded score $r(d)$ for report vectors. In row $a$ use the two tests
$$
\sum_{B(d)=1,\ r(d)=a}\prod_i U_i(d_i),
\qquad
\sum_{B(d)=1,\ r(d)=a}\prod_i V_i(d_i).
$$
Guess one report vector per term, with the uniquely checked auxiliary data. On negatives no unsigned or signed word survives, since every reported vector lies below the true one. On positives the highest unsigned row has score $r(x)$ and count $\prod_i D_i$, computable without factoring. Only the full report can reach that score. The signed sum gives $[a=r(x)]$ because the signed factors evaluate to exact report selectors.

These are exactly the two hypotheses of [Targets, §§1–2](../IsomorphismAndRestrictedCounts/Targets.md). Thus for any deterministic polynomial-time printable list of positive integers of polynomial bit length with sufficiently large polynomial initial length and successive bit-length gaps, one obtains **the list entry indexed by $r(x)$** on positives and zero on negatives. In particular a set $T$ suffices if, given unary $u,v$, one can print $u$ members in polynomial time starting at bit length at least $v$ and increasing in bit length by at least $v$ at each step. This proves Theorem 1. The same proof works with any polynomial-range polynomial-time score strictly increasing under strict report increases.

## 4. Recovering the actual count in parallel

**Theorem 2.** There is one language satisfying Theorem 1 from which every bit of the actual counts and their full prime factorizations can be recovered in polynomial time by a single batch of nonadaptive queries. For each admissible $T$ the language has its own $\mathrm{RC}_T$ verifier. The queries ask ordinary membership questions and never request the number of accepting words of those verifiers.

Indeed for an ambient order of binary length $s$, ask whether $x>0$. For each $1\le i,j\le s$ also ask whether $x>0$ and the $i$th distinct prime of $N$ in increasing order exists and has valuation at least $j$ in $x$. Use additional queries for the bits of the $i$th prime of $N$, returning false at missing positions. These latter tests depend only on uniquely checked ambient data and are constant in the report. All query types together define one increasing predicate with a type field. The answers give exactly the sorted primes and the required exponents. There is no initial step of deterministically factoring $N$. Use the result of the positivity query to distinguish zero from the empty product.

In particular, even when only one yes/no answer is available per query, there is no adaptive binary search for the stabilizer size. A nonmonotone final statistic of the count is allowed in this parallel reduction. Its direct membership in the restricted classes does not follow merely from this fact.


## 5. Support three and geometric comparisons

There are two useful ways to transport the theorem to actual counts on completions.

* For a linear triple list with arbitrary coefficients over an explicit finite field, [Symmetries](Symmetries.md) expresses the number of projective comparisons sending a permitted number of axes to triples as $C x$, with $C$ a known nonnegative integer and $x$ the size of a coset of a permutation group, or zero. Membership in the group and coset is checked by ratio propagation. The graph argument of §2 uses only these membership tests and the permutation group algorithms on guessed generators, so applies directly with ambient order $m!$. Multiplication by $C$ preserves $\preceq$, including at zero. This case needs no signed matrix-group theorem, even when the field size is given in binary.
* For arbitrary lists over a prime field the short reverse construction in [Fibers, §4](Fibers.md) gives a tensor comparison whose count $x$ is a known positive multiple $C$ of the number of projective witnesses. Handle unequal dimensions and unequal square-span dimensions by the constant zero. For the general reduction on reports use
$$
d\longmapsto
\begin{cases}
d/C & d>0,\ C\mid d,\\
0 & \text{otherwise}.
\end{cases}
$$
This map is increasing for $\preceq$ on **all** reports, and gives the desired number at the true report. For the factorization of the quotient use the checked prime list of $d$. In the preceding multiplication case one can adjoin the uniquely checked factorization of $C$ if positive.

For the first construction an ambient bound divisible by all positive resulting reports is $C m!$ when $C>0$. For the second one may keep the original tensor ambient order. Consequently both constructions allow Theorems 1 and 2, also in a mixed list. This includes actual homeomorphisms modulo isotopy under the finite presentation of [Completion, §1](../CurvatureComplexity/Completion.md) in McCormick's weighted setting. It also gives the graph tests for the number of admissible site permutations on the explicit graph families of [Networks](../IsomorphismAndRestrictedCounts/Networks.md) by its bijection. No count of all continuous or local linear transformations is intended.

For a binary lower threshold alone, the equivalences are particularly direct. Over a fixed prime or a prime given in binary, the support-three path restriction and ordinary trilinear tensor comparison have many-one equivalent threshold problems. In either direction multiply the requested positive threshold by the corresponding factor of [Fibers](Fibers.md). In the linear case over a fixed or unary-sized field the analogous equivalence to the graph threshold problem is parsimonious by [Symmetries, §5](Symmetries.md). Thus the degree statements extend from existence to thresholds without requiring that the thresholds be small.

