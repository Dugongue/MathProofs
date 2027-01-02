# Exact postselection for answers and stabilizer orders

**Theorem.** Fix a constant number of adaptive batches of polynomially many observations. Each observation is graph isomorphism, ordinary or special-linear dense finite-field tensor isomorphism, or a factored source stabilizer order in these models. A later batch may depend on the full earlier answers and orders. Let $Y$ be any polynomial-time function of the true observations with $\ell$ output bits. Given any positive polynomially bounded precision $r$, a polynomial-time fair-bit test has a power of two surviving words and, conditional on survival, outputs the law

$$
 (1-2^{-r})\delta_Y+2^{-r}\operatorname{Unif}(\{0,1\}^{\ell}).
$$

In particular for a bit and $r=1$ either decision is in $\mathcal D\cap\mathcal O$ of [Exact postselection](Classes.md). The entire transcript can be the output. The theorem extends to $Y$ sampled using additional independent fair coins.

## Inputs and dependencies

Use the finite-field format of [Targets, Section 3](../IsomorphismAndRestrictedCounts/Targets.md). A field is given by a binary prime and dense monic irreducible polynomial. Charge dimensions, slot lists and dense tables explicitly. Simultaneous arrays, repeated and dual slots and equations on products of determinants with signed binary exponents and nonzero prescribed values are allowed. Use homogeneous equations on the source stabilizer. The fields may vary between queries. Trivial groups and invalid comparisons can be treated directly with fixed reports. For valid sources write $N$ for the ambient group order before determinant restrictions, $h$ for the homogeneous stabilizer order and $b$ for the comparison bit. A nonempty comparison set has size $h$ by translation.

We need exactly two ingredients for each comparison.

1. A positive row test as in [Rows](Rows.md), except that all rows are empty if $b=0$. If $b=1$ the top row is at a specified score $j(h)$, has computable mass $D$, and every top word reports the factored value $h$.
2. For each proposed score and order there is a gap equal to the indicator that $b=1$ and the pair is correct. The positive and negative counts of this gap are separately empty if $b=0$.

For graphs take $D=1$ and $j(h)=\lfloor\log_2 h\rfloor$. As in [Unique scores](../UniqueScoresAndIsomorphism/structure.md), guess a canonical stabilizer-chain table for a subgroup of the source automorphisms and the least comparison in a right coset of that subgroup. Verify the subgroup and recompute the table and least representative by permutation group algorithms. A proper subgroup has at most half the order. The full subgroup gives one table and one coset. For counts $c_i$ and their subcounts $c_i(d)$ reporting $d$, use the gap $c_i(d)\prod_{k>i}(1-c_k)$.

For tensors the inputs are the [signed source-order proof](../FiniteFieldTensorEPAudit/counting.md) and [positive prime records](../FiniteFieldTensorEPAudit/matrix.md) as combined in [Targets](../IsomorphismAndRestrictedCounts/Targets.md). To spell out the interface, the source proof gives the gap $S(g)=g(h)$ for polynomial-time weights of the factored order. The unsigned prime rows $b_{p,k}$ are empty on negatives. On positives they end at $k=v_p(h)$ with mass $(h/p^k)^2$. Use all primes dividing $N$ and also 2, without duplication. Factorizations use a unique sorted transcript verified by multiplication and primality.

Write $l$ for the number of primes and $s$ for the bit length of $N$. Guess one record per prime, retain $d=\prod p^{k_p}$ dividing $N$, and use score $\Omega(d)=\sum k_p$. At maximum $d=h$, and the product count is $h^{2(l-1)}$. Multiply by $D/d^{2(l-1)}$ tags with $D=N^{2s}$, integral since $l-1\le s$. This gives the first ingredient. For the second, let $z_p(d)$ be polynomial-bit Bézout coefficients for $(d/p^{v_p(d)})^2$ over the prime list. Their gcd is one since each prime divisor is omitted in its own term. For the indicator $G(d)$ of the proposed pair $(\Omega(d),d)$ use

$$
 \sum_{p,k} b_{p,k}\,
 S\big(d\mapsto G(d)[v_p(d)=k]z_p(d)\big).
$$

The source evaluation leaves exactly the terms needed for the Bézout sum on positives, and every term contains an empty factor on negatives. The older signed decision result alone would not supply these ingredients. No unique tensor maximizer is assumed.

## Total observations and their distribution

Include the self-comparison of the source under homogeneous conditions with tag 0, and the requested comparison with tag 1. Add the tag to the original score and include it in the report. The unique highest **report** is $(b,h)$ at score $j(h)+b$ with mass $D$. Indeed the self-comparison always ends at $j(h)$, and a successful comparison ends there too before the shift. For the total gap selector, the tag 1 case uses the comparison selector. For tag 0 use the self selector times one minus the sum of all comparison selectors. Check the reported score with the shift. Both selectors therefore have the required gap values.

For each batch take products of tests, sum the scores and keep all reports. The maximum requires all component maxima. Its mass is the product of their known masses. Multiply selectors, checking the score sum. This supplies the total systems of [Rows](Rows.md), with one empty tuple of mass one for an empty batch. Invalid histories are padded with fixed observations so the rules are defined everywhere.

Number score vectors in lexicographic order from zero by $i$. There are polynomially many at fixed depth. Guess an output string $y$ and apply the weighted count theorem with target

$$
 2^{K(i+1)}\big(1+(2^r-1)2^\ell [y=Y]\big).
$$

Choose a common polynomial $K$ larger than the required length bounds plus $r+\ell+3$. For each proposed history one can evaluate the bracket from that history. The bit-length intervals are uniform over histories and strings. At the true vector with index $i$ the counts sum over all $y$ to $2^{K(i+1)+\ell+r}$. Normalizing gives exactly the asserted law. Guessing a fixed-length random tape for an additional output circuit preserves uniformity of that tape because the total is independent of it.

For a bit the trajectory selector summed against the bit also gives its characteristic gap. Thus [Theorem 1](Classes.md) supplies the odd test as well. The exponent of the dyadic total can depend on hidden scores. This argument gives neither a polynomial lower bound on survival probability nor a polynomial-time procedure to print that exponent.
