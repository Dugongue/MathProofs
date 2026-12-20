# Polynomial versus exponential periods in integer convolution

Fix a rectangular matrix $F$ of finitely supported integer convolution kernels on $\mathbb Z^d$. Call a target or solution $N$-periodic if it is invariant under $N\mathbb Z^d$. Integers of either sign are allowed.

**Theorem.** For each $N\ge1$ there is a single multiple $M$ of $N$ such that every $N$-periodic target admitting a bounded integer solution admits an $M$-periodic integer solution. For constants depending only on the fixed matrix and dimension one can take

* $M\le\exp(C N^d)$ in general,
* $M\le C N^C$ for one unknown, with any finite number of equations.

Already two unknowns and one fixed equation in the plane can force every period to be divisible by $2^N-1$, even for binary targets.

Consequently, for **each fixed scalar-column system**, existence of bounded integer solutions is decidable in polynomial time for targets given by their full period tables in binary. This is a fixed-system complexity statement. The proof does not compute a uniform polynomial exponent from a variable kernel.

## An exponential period

Use two shifts $x,y$ in the positive coordinate directions and the equation

$$
(2-x)a+(1-y)b=g,\qquad g(i,j)=\mathbf 1_{N\mid i}.
$$

For any common positive period $M$, summing over $M$ consecutive values of $j$ gives $(2-x)A=M g$ where $A(i)$ is the sum of $a$ in that column. Multiplication by $\sum_{k=0}^{N-1}2^{N-1-k}x^k$ gives $(2^N-x^N)A$ on the left. The bounded solution of $(2-x)A=M g$ is unique since a bounded solution of the homogeneous recurrence is zero. Hence $A$ is $N$-periodic. At $i=1$ the sum on the right is $M$, so $2^N-1$ divides $M$.

Conversely take $M=N(2^N-1)$. The formula above gives an integral $N$-periodic $A$ with $(2-x)A=M g$. Put $a(i,j)=A(i)$ for $j=0$ modulo $M$, zero otherwise. The residual $g-(2-x)a$ sums to zero in each column over one period, so taking successive differences backwards gives an integral periodic $b$. This proves the example.

## The integral modules

Use $R=\mathbb Z[x_1^{\pm1},\ldots,x_d^{\pm1}]$, with shifts acting by addition so convolution kernels have symbols $\sum_v f(v)x^{-v}$. Write $I_N=(x_i^N-1\mid1\le i\le d)$.

We use the following periodicity fact and recall its proof to specify exactly the modules involved. For $n$ unknowns set

$$
J=\{P\in R^n\mid P(z)\in\operatorname{rowspan} F(z)
\text{ at every torsion point of the complex torus}\}.
$$

There is a fixed injection $A=R^n/J\hookrightarrow B$ into a finite direct sum of rings $\mathbb Z[\zeta][t_1^{\pm1},\ldots,t_s^{\pm1}]$ regarded as finite $R$-modules by torsion coset parametrizations. Here $\zeta$ is a root of unity. Each parametrization after unimodular monomial coordinate change fixes some coordinates at roots of unity and leaves the rest free.

Indeed for each rank bound $r<n$ take the Zariski closure of the torsion points of the rank-at-most-$r$ locus. By Laurent's torsion coset theorem this is a finite union of torsion cosets. On each such coset use as tests all minors of size $r+1$ obtained by appending $P$ to $r$ rows of $F$. They are linear in $P$ and have values in the indicated rings. Their common kernel is $J$ by density of torsion points in each coset and by testing at the actual rank of each torsion point. For one unknown these are just the restrictions to the cosets in the common zero locus of the symbols.

Given a bounded integer solution, averaging over translations by $N\mathbb Z^d$ in growing boxes gives a real $N$-periodic solution along a pointwise convergent subsequence. Hence a rational one $b$ exists. Then the additive character defined on monomials by $x^v e_j\mapsto-b_j(v)$ modulo one descends to $A/I_N A$.

Here are details of this last assertion. Clear denominators by $D$, take $h=D(a-b)$ and put a shift-invariant probability measure on its finite-alphabet orbit closure by averaging translates over boxes. Let $H$ be the vector of coordinate evaluations at zero and $U$ the commuting unitary shifts. We have $F(U)H=0$. For any $P\in J$, the scalar observable $Y=P(U)H$ is bounded and integral.

The Zariski closure of the spectral support of $Y$ is a finite union of torsion cosets. Indeed its vanishing ideal consists of the Laurent polynomials $L$ with $L(U)Y=0$. On each fixed finite monomial set these relations are kernels of finite integer matrices, by listing the finitely many simultaneous values of the translates having positive probability. Thus finitely many integral generators suffice by Noetherianity. Choose $q$ divisible by every prime at most the maximum of $\|L\|_1\|Y\|_\infty$ over these generators. Each generator also satisfies $L(U^{1+kq})Y=0$ for every nonnegative integer $k$. For a prime factor $p$ of $1+kq$, the step from $u$ to $up$ follows from $L(U^{up})\equiv L(U^u)^p$ modulo $p$ and the strict bound by $p$ on the resulting absolute values. At any spectral support point $\alpha$, group the terms of $L$ by equal values of $\alpha^{qv}$ for exponents $v$. Vandermonde inversion in $k$ forces each group to vanish separately. Fixing all within-group monomial ratios to their values at $\alpha$ imposes equations with $q$-th roots of unity, hence cuts out torsion cosets by Smith normal form. These lie in the common zero locus and cover the support using only finitely many choices.

If $Y$ were nonzero, take an irreducible coset component of that closure. On it $P$ lies generically in the row space of $F$ by torsion density. Multiplying by a generically nonzero minor gives a Laurent row combination of $F$ there, by the adjugate formula, using the empty minor in rank zero. Project the spectral identity onto this component on the unit torus. The spectral measure of $Y$ there is supported on the zero set of the minor by $F(U)H=0$. This would remove a dense open of the component from the support closure, a contradiction. Thus $P(U)H=0$. Choose one configuration satisfying these identities simultaneously by countability. On this configuration $z$, the function $z/D$ is congruent modulo integers to a single translate of $-b$, since the possible phases form a finite union of closed sets. Reducing the identities divided by $D$ modulo one therefore gives the claimed character on $A$, as monomials act bijectively on $J$. Periodicity gives the descent modulo $I_N A$.

## A quantitative lifting lemma

Replace $N$ at the outset by a fixed multiple so that all torsion constants used in $B$ have orders dividing $N$. Then $B/I_N B$ is free abelian of finite rank. Indeed unimodular coordinate changes preserve $I_N$, and only $t_j^N=1$ remains on each summand.

Let $E\ge1$ annihilate the torsion subgroup of $A/I_N A$. There is an integer $l\ge1$ depending only on the inclusion $A\subseteq B$ such that

$$
M=N\,l!\, E^l
$$

works. To see this, apply Huneke's uniform Artin–Rees theorem, as stated in [Huneke and Raicu, Theorem 23(iii)](https://library.slmath.org/books/Book67/files/150123-Huneke.pdf#page=18). The Laurent ring is of finite type over $\mathbb Z$ and the modules are finite. Thus for every ideal $I$ one has $A\cap I^l B\subseteq IA$ with the same $l$.

Use $I=I_N+(E)$. We have $I_M\subseteq I^l$ by expanding $(1+(x_i^N-1))^{M/N}-1$. For $1\le j<l$, the coefficient $\binom{M/N}{j}$ is divisible by $E^l$ by the identity with factor $(M/N)/j$. Thus any member of $A\cap I_M B$ has class in $E(A/I_N A)$. The class is also torsion. Indeed the natural map

$$
A/I_N A\longrightarrow B/I_N B
$$

is injective after tensoring with $\mathbb Q$. Over $\mathbb C$ this follows in the present construction because at each $N$-torsion point the kernel of the evaluated tests equals the row space of $F$, and the rows of $F$ already belong to $J$. More explicitly, a representative row in $R^n$ mapping to zero modulo $I_N B$ passes all the tests at every $N$-torsion point, including all free-coordinate values of order dividing $N$. Finite Fourier decomposition then puts it in the complex span of the rows and their translates modulo $I_N$. Rational descent gives the assertion.

The intersection of the torsion subgroup with $E(A/I_N A)$ is zero, by the choice of $E$. Hence $A\cap I_M B\subseteq I_N A$. The character therefore extends to $B/I_M B$ with values in $\mathbb Q/\mathbb Z$ by divisibility. Lift its values on a free abelian basis to rationals, yielding a functional on $B$ killing $I_M B$. Applying it to the images of $x^v e_j$ gives an $M$-periodic correction to $b$ making every entry integral. The correction solves the homogeneous system since all rows of $F$ lie in $J$.

## Bounding the torsion

In general fix a finite generating set of $J$. The relations presenting $A/I_N A$ are all its translates on the finite torus. Each has Euclidean norm bounded by a fixed constant, by the coefficient sum bound even when terms coalesce. A nonzero maximal-rank minor thus has absolute value at most $\exp(O(N^d))$ by Hadamard's inequality. This kills the torsion by Smith normal form, using one in rank zero.

For one unknown let there be $s$ cosets. Extend scalars to the cyclotomic integer ring containing all their constants. For a coset $C$ fixing coordinates $y_1,\ldots,y_c$ in adapted monomial coordinates to $\eta_1,\ldots,\eta_c$, set

$$
p_C=\prod_{j=1}^c\sum_{u=0}^{N-1}(y_j/\eta_j)^u .
$$

This polynomial equals $N^c$ on $C$ and on the finite $N$-torsion grid it is zero outside $C$. Form $L=\prod_C(N^{c(C)}-p_C)$. It vanishes identically on every coset and is $N^{\sum c(C)}$ at every grid point outside their union. Sum $L$ over the Galois group of the cyclotomic field. The coset union is Galois stable by its definition, so the resulting integral Laurent polynomial belongs to $J$ and takes the value $E=[K : \mathbb Q]N^{\sum c(C)}$ off the union on the grid, where $K$ is the cyclotomic field.

Any representative of a torsion class vanishes at grid points in the union, by evaluating a nonzero integer multiple lying in $J+I_N$. Thus multiplication by the summed polynomial agrees with multiplication by $E$ on that representative modulo $I_N$, by finite Fourier inversion and torsion freeness of $R/I_N$. This proves the polynomial torsion bound and hence the claimed period estimates.

For fixed one-column data, test all multiples of the original period up to the fixed polynomial bound by polynomial-time integer linear system algorithms. With full input tables and fixed dimension the number and sizes of the systems are polynomial in the input length. This concludes the proof.

