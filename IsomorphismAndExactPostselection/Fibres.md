# Equal multiplicities for genuine isomorphisms

For a comparison let $X$ be its actual set of isomorphisms. A verifier must have no accepting word when $X$ is empty. Otherwise it must accept, and each accepted word must produce in polynomial time an element of $X$. Require every element to have **the same number of preimages**. The count restriction below concerns the total number of accepting words. Equivalently, a uniform accepting word induces a uniform actual isomorphism. This does not imply efficient unconditional sampling.

**Theorem.** For any promise family of the comparisons in [Observations](Observations.md), the following criteria are necessary and sufficient. All bounds are uniform polynomials in input length and only concern positive instances, where $h=|X|$.

| Allowed positive totals | Exact criterion |
| --- | --- |
| Factorials | Every prime divisor of $h$ is polynomially bounded. |
| Powers of a fixed integer $b\ge2$ | Every prime divisor of $h$ divides $b$. |
| Mersenne numbers $2^k-1$, $k\ge1$ | $h$ is odd and the multiplicative order of 2 modulo $h$ is polynomially bounded. |

Use order 1 for modulus 1. The last line allows arbitrary exponents. The verifier can depend on a polynomial promise bound. The unrestricted graph and tensor decision results with prime exponents in [Targets](../IsomorphismAndRestrictedCounts/Targets.md) impose no equal-multiplicity condition.

**Necessity.** The total is divisible by $h$ and has polynomial bit length. Thus the factorial index is polynomial, since $k!\ge 2^{k-1}$ for $k\ge1$. In the second case use prime divisibility. In the third case $h$ is odd and its order divides the polynomially bounded exponent.

**Sufficiency.** Apply the [weighted count lemma](Rows.md) to the homogeneous source self-comparison alone. Its top report is the true $h$ at some score $j$, even when the requested comparison fails. Guess and check separately one actual comparison in canonical encoding. This gives exactly $h$ equally weighted choices on positives and none on negatives. We only have to implement a per-map count $t_j(h)$.

For a reported positive divisor $d$ of the ambient order $N$, set the target equal to the desired total divided by $d$ when the following rules allow it. Use a fallback on all other reports. Write $n_0$ for the bit length of $N$.

* For factorials let $P$ bound the promised prime factors. Choose $k_0\ge P n_0$ large enough for the initial length. Each prime occurs in $h$ to exponent at most $n_0$, so $h\mid k_0!$. Use $t_i(d)=k_i!/d$ when $d\mid k_0!$ and $k_i!$ otherwise. Take increasing indices spaced by the required bit gap plus $n_0+3$. Every added factor is at least two.
* For powers choose $k_0\ge n_0$ sufficiently large and use $b^{k_i}/d$ when $d\mid b^{k_0}$ and $b^{k_i}$ otherwise. Every promised $h$ divides $b^{k_0}$. Use the same spacing rule.
* Let $L$ bound the order in the last line. Test exponents from 1 through $L$ for the first $a$ satisfying $2^a\equiv1\bmod d$. On success take the least multiple $k$ of $a$ at least $E_i$ and use $(2^k-1)/d$. Otherwise use $2^{E_i}$. Here $E_0$ is sufficiently large and successive $E_i$ differ by the required gap plus $L+n_0+4$.

In each case all lengths lie in computable intervals. In the first two cases division loses at most $n_0$ bits relative to the undivided total, and in the third the lengths lie between $E_i-n_0$ and $E_i+L+1$. The initial length and all gaps can therefore meet the lemma with polynomial-size parameters. No fallback is used at the true report on a promised positive input. Multiplying by the number of map choices proves the theorem.

Without promises one can always take $t_i(d)=2^{K(i+1)}N/d$ for sufficiently large polynomial $K$, with fallback for invalid reports. Thus the uniform total can always lie on a polynomial-size input-dependent list $N2^{K(i+1)}$.

## Graphs versus tensors

Graphs on $n$ vertices have $h\mid n!$, so factorial totals with uniform fibres always exist. For arbitrary binary characteristics take the self-comparison of $e_1\otimes e_1\otimes e_1$ in dimension two in each slot over $\mathbb F_p$. A determinant-one shear fixing the first vector in the first slot supplies a subgroup of order $p$. Input length is $O(\log p)$, so even these rank-one examples rule out uniform factorial totals for the unrestricted tensor families.

For fixed field size $q$, uniform factorial totals on all dense three-tensor comparisons are equivalent to a polynomial bound in $n$ on the largest prime factor of $q^n-1$ for all $n\ge2$. Indeed the general linear order formula suffices in one direction. In the other, use the same rank-one tensor with an extra unused block of dimension $n$ in one slot. Its stabilizer contains $\mathrm{SL}_n(q)$ whose order contains the factor $q^n-1$. The input length is polynomial in $n$. This equivalence applies to both ordinary and special-linear changes of basis and leaves the arithmetic assertion open here.

## Optimal rounding for graphs

Even for totals indivisible by $h$, graphs admit the best possible integer rounding. Take any list $T_i$ of polynomial-time specified positive integers with sufficiently large polynomial initial bit length and gaps. For each actual map $g$ run the graph **source** subgroup test with score $\lfloor\log_2|K|\rfloor$ on the reported subgroup $K$. There is one highest record for the full group $H$. Give a report the target

$$
 \left\lfloor T_i/|K|\right\rfloor+
 [\operatorname{rank}_{gK}(g)<T_i\bmod |K|].
$$

Rank is zero-based in lexicographic order. To compute it, follow the prescribed images of $g$ in vertex order. At each step the attainable next images come from the orbit of the next vertex under the pointwise stabilizer of previous vertices, transported by $g$. Each smaller attainable image contributes the size of the next stabilizer. These orbits and orders are obtained by polynomial-time stabilizer chains as in [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002). Invalid records get a fallback $T_i$. Allow the bit length of $n!$ plus two extra bits in each spacing bound for division and rounding.

Apply the lemma with $g$ fixed, then guess $g$ itself. At the top $gH=X$, so the total is exactly $T_j$. With $r=T_j\bmod h$, exactly $r$ maps have one extra word. Total variation distance from uniform is $r(h-r)/(hT_j)$. Transferring one unit from a largest to a smallest fibre whenever they differ by at least two cannot increase the sum of absolute deviations from the mean. Thus the distance is minimal among all assignments of that total. In particular the prime-exponent Mersenne lists of [Targets](../IsomorphismAndRestrictedCounts/Targets.md) work after increasing the spacings.
