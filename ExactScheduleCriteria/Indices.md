# The index complexity of Shah's realization problem

Use the standard enumeration of computably enumerable sets of pairs of nonnegative integers, and independently the standard formal descriptions of primitive recursive membership predicates. Call a set realizable if it is exactly the original-length attainment set in [Shah's Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17), with finite connected graphs and integer base $K\ge2$.

**Theorem.** The set of enumerable indices giving realizable sets is $\Sigma^0_3$-complete. For primitive recursive descriptions the corresponding set is $\Sigma^0_2$-complete. Both hardness assertions hold just on monoids of the form
$$
 M_A=\{0\}\cup\{(x,1): x\in A\}\cup\{(x,y): y\ge2\}.
$$
Here $0$ denotes the zero vector. All these monoids become identical after allowing repetition. Even an oracle deciding semilinearity for given finite graph pairs with a given integer base cannot decide the first index problem, by [the upper bound for that test](../ArithmeticSchedules/Semilinearity.md) and strictness of the arithmetical hierarchy.

**Upper bounds.** Use the [packing criterion](Packing.md). Guess finite families and prices. Equality of the input with the resulting decidable tie set is $\Pi^0_2$ for enumerable inputs and $\Pi^0_1$ for primitive recursive inputs. Require in addition that the tie set contain zero and be additive, a universal decidable test. This proves both upper bounds, without a promise on the input.

For hardness list all triples of graphs and integer bases by a primitive recursive decoding, allowing repetitions and defaults. Let $D_i(x)$ say that the pair at index $i$ has independence number exactly the proposed base to power $x+1$ at $(x,1)$. This is uniformly primitive recursive by bounded enumeration of subsets of the product. Include even triples failing the capacity promise.

**Primitive recursive descriptions.** Given any $\Sigma^0_2$ predicate $\exists j\,\forall t\,R(e,j,t)$ in primitive recursive normal form, let $k_s$ be the least $j\le s$ passing all tests through $s$, or $s+1$ if none does. The sequence is nondecreasing. It is bounded for a true predicate and unbounded otherwise. At each strict increase, taking the initial previous value to be $-1$, put $s$ in $A$ precisely when $D_i(s)$ is false, where $i$ counts earlier increases. Leave all other numbers out. This defines a primitive recursive predicate uniformly. In the true case $A$ is finite, hence $M_A$ is semilinear and realizable by [semilinear realization](../ExactScheduleRealization/SimultaneousReading.md). In the false case every triple has a permanent disagreement. This proves the second hardness claim.

**Enumerable indices.** Write an arbitrary $\Sigma^0_3$ predicate as $\exists j\,\forall t\,\exists z\, R(e,j,t,z)$ with decidable matrix. At stage $s$ for each $j\le s$ take the greatest $\ell\le s$ for which all $t<\ell$ have witnesses $z\le s$. This progress for $j$ increases infinitely often precisely when its universal condition holds. Use zero before the first stage of a column.

Maintain one reserved number for each requirement $i\le s$. At stage $s$, cancel all existing reservations with $i\ge j$ for any $j$ whose progress increased, enumerating their numbers into $A$. Give every unassigned $i\le s$ a distinct fresh number $x>s$ greater than any previously assigned number. Enumerate it immediately if $D_i(x)$ is false. Keep the reservation either way. Finally enumerate all numbers through $s$ except those currently reserved.

If some column $j$ makes infinite progress, every reservation of index at least $j$ is eventually canceled, so at most $j$ numbers can stay out forever. Indeed any permanently omitted number must be reserved by its own stage and never released. Thus $A$ is cofinite and $M_A$ is semilinear. Otherwise each requirement suffers finitely many cancellations because only finitely many columns can affect it. Its final number disagrees with the corresponding triple forever. This proves the first hardness claim.

## The same complexity on an irrational boundary

Both reductions still hold with the entire variable section moved to
$$
     1\le y-\sqrt[3]{2}\,x<2.
$$
Keep zero, accept everything with difference at least two, and reject all other points outside the section. For each $x$ the unique $y$ in the section is primitive recursively determined by searching up to $2x+2$ using cubing. Test $D_i$ at that pair with exponent $x+y$. The same diagonal arguments apply. In the positive cases finite or cofinite choice on $x$ is realizable by [hidden marks](../ArithmeticSchedules/HiddenMarks.md). Additivity holds because two nonzero members sum above or on the fully accepted boundary. Every resulting monoid has exactly the same directions after repetition, and the variation is confined to a band of fixed width.

