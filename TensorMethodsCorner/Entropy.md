# Sharp order of the loss in entropy winding capacity

Take $m\ge 2$ atoms with rational affine probabilities positive near zero. Use integer linear combinations of natural-log partition entropies vanishing at zero. Define $R_m$ to be the largest number of outputs, over all such paths and combinations, whose joint returns around loops based at zero are exactly $(2\pi i)\mathbb Z^{R_m}$. All atom weights may vary in this optimization. Allow collisions of branch points and constant probabilities.

**Theorem.** With $N=2^m-2$,

$$
2^{m/2-1}-1\ \le\ N-R_m\ \le\ 2^{\lceil(m-1)/2\rceil}
+2^{1+\lfloor(m-1)/2\rfloor}+3m .
$$

Thus $R_m=2^m-\Theta(2^{m/2})$. The same order holds with only positive based circuits. In particular, for all sufficiently large $s$, the minimum support for $s$ outputs is either $\lceil\log_2(s+2)\rceil$ or one more. The gap concerns integer linear realization with zero initial values. Rational coefficients or arbitrary additive constants change the problem.

## A constraint from complementary blocks

Suppose $R$ outputs work and put $E=N-R$. Index columns by nonempty proper subsets $A$. Write $p_A(0)=u_A/v_A$ in lowest terms. An entropy combination gives coefficients $c_A=b_Au_A/v_A$, where $b_A$ is the signed integer multiplicity of block $A$. Centering implies

$$\sum_A c_A\operatorname{ord}_p(p_A(0))=0$$

for every prime $p$, by unique factorization. The coefficient rows are independent over the rationals since summing entries in each group with the same affine root and dropping constants produces a matrix whose columns generate the full integer lattice. Thus the prime equations have rank at most $E$.

Let $h$ be the number of distinct roots. Then $h\ge R$. Call a column good if it has its own root with no collision. At most $2(N-h)\le2E$ columns are bad, since a collision of size $d\ge2$ loses $d-1$ roots. At a good column every $c_A$ is integral and divisible by $u_A$. For any prime $p$, at most $h-R\le E$ good columns can have $p\mid u_A$, since those winding columns vanish modulo $p$ and the others must span all $R$ coordinates.

Pair $A$ with $A^c$ and retain pairs with both columns good and unequal masses. At most $2^{m-1}$ subsets have mass $1/2$, by toggling one fixed positive atom. Thus at least $2^{m-2}-1-2E$ pairs remain. Subtract the two columns of each retained pair in the prime equations. The new entry is

$$\operatorname{ord}_p(u_A)-\operatorname{ord}_p(u_{A^c}),$$

since complementary fractions have the same reduced denominator. Every retained pair gives a nonzero column. Each row has at most $E$ nonzeros by the modular bound. At most $E$ original prime rows span the difference matrix, so the union of their supports covers at most $E^2$ pairs. This proves $(E+1)^2\ge2^{m-2}$, including for paths with collisions.

## Balancing prime losses and centering equations

For $m\ge3$ put $b=\lfloor(m-1)/2\rfloor$, $r=m-1-b$. Give the first $m-1$ atoms integer weights $1,2,\ldots,2^{b-1}$ (powers of two only) and $r$ additional copies of $1$. Their total is $K=2^b-1+r$. Set $D=2\operatorname{lcm}(1,\ldots,K)^2$, divide all weights by $D$, and assign the remaining probability to the last atom. Choose rational slopes with all subset roots distinct as in the [partition lattice criterion](../TensorMethodsIntegerOrbits/Entropy.md).

Each nonempty subset of the first atoms has mass $k/D$, $1\le k\le K$, with reduced numerator $1$. Its complement has numerator $D/k-1$. Every prime divisor of that numerator exceeds $K$, since $D/k$ is a multiple of every integer up to $K$. Such a prime singles out one value of $k$, since it divides $D-k$. Each $k$ has at most $2^r$ representations by fixing the extra ones and using unique binary expansion. Thus no prime kills more than $2^r$ columns.

There are at most $2K$ independent centering equations. Primes up to $K$ give at most $K$, and the larger primes give rows constant on each complementary mass class and zero elsewhere. Include $m-1$ coverage equations as in the partition criterion. The integer kernel before column scaling retains its rank modulo every prime, so after scaling at least $N-2K-(m-1)-2^r$ independent rows survive modulo every prime. Smith normal form produces that many full-lattice observables. The criterion also permits positive circuits only. Substituting $K$ proves the upper bound on the deficit. For $m=2$ that bound is immediate.

**Boundary.** The denominator can be very large. This optimizes the number of atoms, without a bit budget on their masses. The exact optimum at each $m$ and the leading constant in the deficit remain open here. The proof uses elementary counting and [Smith normal form](https://math.mit.edu/~rstan/papers/snf_survey.pdf). A targeted prior-art search found no matching statement and does not establish priority.
