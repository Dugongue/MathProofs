# One near-uniform entropy and a fixed return increment

Let $p_i(t)=a_i+s_it$ be rational affine probabilities positive near zero, with distinct finite roots. Continue the single entropy germ $H=-\sum_i p_i\log p_i$ from its real branch. Can a loop based at zero give the increment $-2\pi i/3$?

| Loop rule | Decision |
|---|---|
| Arbitrary signed windings | Polynomial time |
| Nonnegative windings | NP-complete |
| Simple counterclockwise loop | NP-complete |

In the last two cases counting successful winding vectors is #P-complete. All hardness results hold even when the $n$ initial probabilities satisfy $|na_i-1|<n^{-2}$ and the numerators and denominators of each input coefficient separately are polynomially bounded in $n$. The hard instances have a bijection between successful winding vectors and distinct returned analytic germs. The target specifies a single value increment, so the counting result does not count distinct values or parametrized loops.

## Return arithmetic

For winding numbers $w_i$, the increment as a germ is $-2\pi i\sum_i w_i p_i(t)$. At zero the target requires $\sum_i a_i w_i=1/3$. Signed windings give an integer linear equation after clearing denominators, solved by a gcd. Nonnegative windings have $w_i\le 1/(3a_i)$ and thus polynomial bit certificates. Simple positive loops give exactly the zero-one choices. Necessity follows from the Jordan curve theorem. For sufficiency, connect the selected real roots by vertical segments to a horizontal bar in the upper half-plane. Thicken that tree narrowly enough to miss all unselected roots and attach one more thin vertical strip ending at zero with zero on its bottom edge. The positively oriented polygonal boundary realizes the choice. A small circle passing through zero enclosing no root handles the empty set.

## A parsimonious construction

Start with exact cover by triples on $m$ elements, $3\mid m$, with $h$ triples. Use the [counting hardness of X3C](https://arxiv.org/abs/cs/9809017). Append disjoint forced triples on new elements until $m\ge h$ and $m\ge 3$. This preserves the number of covers. Set $n=4m$, $c=1/n$, $r=3m-h$, and let $d_j$ be the number of triples containing element $j$.

Choose mutually distinct primes $P_j,Q_j$ for $1\le j\le m$ and $R_i$ for $1\le i\le r$, all above $n^6$. Polynomially bounded such primes can be found by sieving, by the prime number theorem. Use cyclic indices for $Q,R$. The following are the $n$ masses:

* One for each triple $S$, given by $c+\sum_{j\in S}1/P_j$.
* One for each element $j$, given by $c-1/P_j+1/Q_j-1/Q_{j+1}$.
* $r$ reserve masses $c+1/R_i-1/R_{i+1}+e_i$, with $e_i=(1-d_i)/P_i$ for $i\le m$ and zero otherwise.

The prime terms sum to zero. Each mass differs from $c$ by at most $(n+2)/n^6$, and each uses at most three primes beyond $n$. Their common denominator can be exponential. The small-number assertion applies to each input fraction.

In any nonnegative solution the total winding is below $n$, since every mass exceeds $1/(2n)$. Multiply the target equation by the product of $3n$ and all primes and reduce modulo each prime. Every coefficient of a reciprocal prime must vanish as an integer, since its absolute value is at most $n(n+2)$.

The $R$ equations make all reserve windings equal. They must vanish, since even one copy of all $r\ge n/2$ reserves exceeds $1/3$ by the near-uniform bound. The $Q$ equations make all element windings equal to some $y$. Each $P_j$ equation now requires triple windings incident to $j$ to sum to $y$. Hence total triple winding is $my/3$. The constant part of the target gives

$$ c(my+my/3)=1/3,\qquad y=1. $$

Each triple winding is therefore zero or one, and the chosen triples form an exact cover. Every cover gives exactly one such solution. The same proof works with either loop restriction.

## Distinct germs

For slopes take $b_i=i$ for $1\le i<n$, $b_n=-n(n-1)/2$, then $s_i=b_i+1/T_i-1/T_{i+1}$ with another cycle of distinct primes above $n^6$. This sums to zero. Roots are distinct because for $1\le i<j<n$, $a_i s_j-a_j s_i$ differs from $(j-i)/n$ by less than $1/n$, using the displayed mass bound. The last root has the opposite sign. If two successful vectors gave the same derivative increment then reduction modulo the $T_i$ would make their differences constant across all indices. Equality of the value increments forces that constant to vanish.

**Context.** [Wojtczak](https://livrepository.liverpool.ac.uk/3052214/) establishes strong NP-hardness for rational subset sum and related problems. The proposed application combines prime encodings with one near-uniform probability vector, coincident binary and nonnegative solution sets, and distinct analytic germs. Priority is unverified.
