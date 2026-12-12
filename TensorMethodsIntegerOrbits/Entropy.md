# How many independent integer windings can one source carry?

The [balanced construction](../TensorMethodsExtensions/Entropy.md) uses one level of marginal entropies. Allow all deterministic observations of the same finite source, equivalently all partitions of its atoms. We give an exact integer test and reduce the support needed for $s$ independent shifts to $\log_2 s+O(1)$ atoms.

## Exact classification

Fix $m\ge2$ positive rational atom masses summing to one. Give each atom an affine dependence on $t$ with rational slopes summing to zero. Assume that all nonempty proper subset masses $p_A(t)$ are nonconstant with distinct roots. These conditions exclude finitely many proper hyperplanes on the slope space. For distinct subsets, equality of the normalized slopes would be an identity there only if their normalized indicator vectors differed by a constant vector. That constant would have weighted mean zero, hence would be zero, forcing identical subsets. For uniform atoms use slopes $1,b,\ldots,b^{m-2}$ and their negative sum with $b=2m+1$, since cross-multiplying subset averages on the first $m-1$ atoms gives digits bounded by $m$. The remaining subsets have negative slopes and their complements give the same digit argument.

Write $p_A(0)=u_A/v_A$ in lowest terms. Consider integer combinations of natural-log partition entropies that vanish at zero on their real starting branches. The attainable integer coefficient rows $c$ for their return increments, measured in units of $-2\pi i$, are exactly

$$
c_A=u_A x_A,\quad x_A\in\mathbb Z,\qquad
\sum_{A\ni i}v_A x_A\ \text{independent of }i,\qquad
\sum_A c_A\operatorname{ord}_p(u_A/v_A)=0\quad\text{for all primes }p.
$$

Only primes in the listed fractions matter. Indeed, let $b_A$ count the signed multiplicity of block $A$. Ignore the one-block partition of entropy zero. Each partition covers every atom once, and conversely every integer block vector with constant coverage is realizable. For each nonsingleton $A$, use $b_A$ copies of the partition with block $A$ and singleton remainder. Correct all remaining singleton multiplicities by the same number of copies of the discrete partition. Each separate root gives a loop with coefficient $b_Au_A/v_A$, so integrality means $b_A=v_A x_A$. Vanishing at zero is the stated prime test by unique factorization.

Let $C$ be a matrix whose rows form an integer lattice basis of those $c$. With $w$ the vector of root windings, returns are $-2\pi i Cw$. Counterclockwise based circuits alone suffice. Indeed $C$ annihilates the strictly positive real vector $(-\log p_A(0))_A$. Its rational kernel points are dense in its real kernel by rational elimination. Clear denominators of a nearby positive rational point and add a sufficiently large multiple of this positive integer kernel vector to any $w$.

The maximum number $R$ of observables returning **exactly** the full lattice $(2\pi i)\mathbb Z^R$ is the number of unit invariant factors of $C$. [Smith normal form](https://math.mit.edu/~rstan/papers/snf_survey.pdf) realizes these rows by integer basis changes on both sides. Conversely $R$ cannot exceed the rank modulo any prime, and the minimum such rank counts the units by divisibility of successive factors. An integer kernel basis for the equations on $x$ followed by column scaling by $u_A$ computes $C$. The input matrix is exponential in the atom count.

## Uniform support bound

For uniform masses let $N=2^m-2$, $u_A=|A|/\gcd(|A|,m)$ and

$$
B=\min_{p\ {\rm prime}}\#\{A \mid p\nmid u_A\}.
$$

Then $B-(m-1)-\pi(m)\le R\le B$, where $\pi(m)$ counts primes at most $m$. Before column scaling, the integer solution lattice has rank at least $N-(m-1)-\pi(m)$ by the equation count. Its reduction modulo every prime retains this rank, since it is the integer kernel of homogeneous integer equations and hence a direct summand. Scaling can remove at most the number of columns divisible by that prime, proving both bounds.

Pair subsets by toggling a fixed atom. For each prime, at least one cardinality per pair is indivisible by that prime. Thus $B\ge2^{m-1}-2$ after excluding the empty and full sets. Taking $m=\lceil\log_2 s\rceil+2$ therefore suffices for all sufficiently large $s$, whereas $2^m-2\ge s$ is necessary by the number of columns. The change from one marginal level to all partitions is essential to the scope of this upper bound. The argument makes no minimality claim for individual undecidability constructions.

**Scope.** The linear algebra is classical. The proposed transfer identifies exactly which lattice to compute from atom weights, partition coverage, and centering. Priority remains unverified.
