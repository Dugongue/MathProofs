# A surface-order bound on the logarithm of a common period

Fix an integer matrix of finite convolution kernels on $\mathbb Z^d$, $d\ge1$. The entries of a solution may have either sign and are unrestricted integers. A period $N$ means invariance under $N\mathbb Z^d$.

**Theorem.** There is a constant $C$ depending only on the fixed system such that every input period $N$ admits a common output period

$$
M\le N\exp(CN^{d-1})\quad(d\ge2).
$$

Every $N$-periodic target with a bounded integer solution has an $M$-periodic integer solution. In dimension one a bound $C N^C$ holds. For $d=2$ the exponential order is sharp.

We prove a bound on the exponent of integral torsion rather than on the number of elements in the torsion group. The distinction allows the estimate to depend on a grid in one fewer dimension.

## A Laurent module lemma

Put $R=\mathbb Z[x_1^{\pm1},\ldots,x_d^{\pm1}]$, $I_N=(x_i^N-1\mid1\le i\le d)$, and let $F$ be the symbol matrix with $n$ columns, using $x^{-v}$ for a kernel term at $v$. Define
$$
J=\{P\in R^n\mid P(z)\in\operatorname{rowspan}_{\mathbb C}F(z)
\text{ at all torsion points }z\}.
$$

Let $H$ be a finite row generator matrix for $J$, which exists by Noetherianity. Put $A=R^n/J$. We will prove that the torsion of $A/I_N A$ is killed by some integer

$$
1\le E_N\le N^{O(1)}\exp(O(N^{d-1})).
$$

The constants may depend on the generator matrix. In rank zero this is immediate, so let $r>0$ be the generic rank of $H$.

### Divisors of the maximal minors

Take a greatest common divisor $g$ in $R$ of the nonzero $r$-minors of $H$. Apart from constants, units and multiplicities, its factors all divide some $x^u-1$ for $u\in\mathbb Z^d$ nonzero.

Indeed suppose an irreducible nonconstant factor $h$ does not divide any such binomial. By Laurent's theorem the torsion zeros of $h$ lie in a finite union of proper torsion cosets contained in its zero locus. Each such coset is killed by some nonzero binomial $x^u-1$, by taking a power of a character constant on the coset. Thus a product $T$ of such binomials kills every torsion zero of $h$ and is not divisible by $h$. Whenever $hP\in J$, we have $TP\in J$ by checking torsion points where $h$ vanishes and where it does not. Hence upon localizing at the height-one prime $(h)$ the quotient by the row module has no $h$-torsion. This follows by clearing denominators outside the prime and using invertibility of $T$ there.

The localized ring is a discrete valuation ring by unique factorization. Smith form there shows that some $r$-minor must be a unit, a contradiction. This proves the divisor assertion.

Consequently there are fixed $c\ge1$ and $b\ge0$ such that on the grid $\mu_N^d$ a nonzero $g(z)$ divides $c N^b$ in $\mathbb Z[\mu_N]$. To see this, if $h$ divides $x^u-1$ but $z^u=1$, one must take care not to divide by zero. In unimodular monomial coordinates $x^u=y^a$ for a positive integer $a$, and $h$ is associated to a cyclotomic factor of $y^a-1$. When $y(z)^a\ne1$, the nonzero difference divides $N$ by the geometric sum identity. When $y(z)^a=1$ but $h(z)\ne0$, its value up to a unit is one of a fixed finite list of nonzero algebraic integers. Each divides a fixed nonzero rational integer by its monic minimal polynomial. Combine these bounds with multiplicities.

### Elimination and the exceptional grid

Write the maximal minors as $g D_i$, ignoring zeros. The $D_i$ are relatively prime. Over the rational function field of the first $d-1$ variables they generate the unit ideal in the Laurent polynomial ring of the last variable by Gauss's lemma. Clearing denominators gives

$$
\sum_i U_i D_i=S(x_1,\ldots,x_{d-1})\ne0,\qquad U_i\in R
$$

with a fixed integer Laurent polynomial $S$.

On the grid where $g$ and $S$ are nonzero, the ideal of evaluated maximal minors in $\mathbb Z[\mu_N]$ therefore contains the positive integer

$$
c N^b\left|\prod_{\substack{w\in\mu_N^{d-1}\\S(w)\ne0}}S(w)\right|.
$$

The product is Galois invariant, integral and bounded in absolute value by $\exp(O(N^{d-1}))$ since $S$ is fixed. This uses the product over the smaller grid only once.

At most $O(N^{d-1})$ grid points are exceptional. Indeed a fixed nonzero polynomial on a product of finite sets of size $N$ has at most its total degree times $N^{d-1}$ zeros, by induction in the variables after clearing Laurent monomials. At each exceptional point choose the first nonzero minor of the actual rank in a fixed ordering, using one for rank zero. Their product over the exceptional set is again a nonzero rational integer, by Galois equivariance, of absolute value at most $\exp(O(N^{d-1}))$. Multiply its absolute value into the preceding bound to get $L_N$. At **every** grid point the ideal of minors of the actual rank now contains $L_N$.

### Returning to integral coefficients

If $P$ represents a torsion class, $P(z)$ lies in the row space of $H(z)$ at every grid point. Multiplying by any nonzero minor of the actual rank expresses this row as a combination of the corresponding rows with coefficients in $\mathbb Z[\mu_N]$, by the adjugate formula. Thus for each point we can solve

$$
L_N P(z)=v_z H(z),\qquad v_z\in\mathbb Z[\mu_N]^{\#\mathrm{rows}(H)} .
$$

The choices need not be compatible. Fourier interpolation on the grid after multiplication by $N^d$ gives Laurent coefficients in $\mathbb Z[\mu_N]$, since the usual inverse transform has only the denominator $N^d$. Thus $N^d L_N P$ belongs to the row module modulo $I_N$ over the cyclotomic integer ring. This descends integrally by projecting coefficients onto the first basis vector in the power basis starting with one. Hence $E_N=N^d L_N$ kills the torsion as claimed.

## From torsion to periods

We include the transfer for clarity. The Zariski closure of the torsion points on each rank-at-most-$s$ locus of $F$ for $s<n$ is a finite union of torsion cosets by Laurent's theorem. On these cosets take all $(s+1)$-minors with $s$ rows of $F$ and last row a variable test $P$. These are linear in the test and together have kernel $J$ by density and by testing at each point's actual rank. This embeds $A$ in a finite $R$-module $B$ which is a direct sum of Laurent rings over cyclotomic integer rings, one per test. The action comes from coordinates on the cosets, which after unimodular monomial changes fix some coordinates at roots of unity and leave the rest free. Replacing $N$ by a fixed multiple we assume it clears all those orders. Then $B/I_N B$ is free abelian, by taking the free coordinates modulo their $N$-th power relations. The map from $A/I_N A$ into this group has torsion kernel. Indeed over $\mathbb C$ the finite Fourier transform tests the grid point by point. A row going to zero passes the minors at each actual rank and therefore lies pointwise in the span of the rows of $F$, already included in $J$.

For a bounded integer solution take an $N$-periodic rational solution $b$ by averaging translates over growing boxes in $N\mathbb Z^d$, taking a pointwise subsequential limit and solving the resulting consistent rational linear system. The character $x^v e_j\mapsto-b_j(v)$ modulo one kills $J$. Here is a direct justification.

Clear denominators by $D$, and take a shift-invariant measure on the orbit closure of $D(a-b)$ by averaging translates over boxes. Write $X$ for the state at zero and $U$ for the commuting unitary shifts, so $F(U)X=0$. For $P\in J$ the bounded integer observable $Y=P(U)X$ has spectral support whose Zariski closure is a finite union of torsion cosets. Indeed the Laurent relations on $Y$ are the vanishing ideal of that support by the spectral theorem. For fixed monomials their coefficients solve a finite integer linear system from the joint values of the translates with positive probability. Thus finitely many integral generators suffice. For a common $q$ divisible by all primes at most the largest coefficient absolute sum of a generator times $\|Y\|_\infty$, each generator $L$ satisfies $L(U^{1+kq})Y=0$ for $k\ge0$. Iterate over prime factors using the freshman's dream modulo each prime and the strict bound on the absolute values. At a support point $\alpha$, Vandermonde inversion in $k$ forces each group of terms with equal $\alpha^{qv}$ to vanish separately. Fix all within-group ratios to their values at that point. These monomial equations with $q$-th roots of unity give torsion cosets in the common zero locus, with finitely many possibilities.

On any irreducible component of this closure the row $P$ lies generically in the row space of $F$ by torsion density. Multiply by a generically nonzero minor and use the adjugate formula, taking one in rank zero. Spectral projection onto the component and $F(U)X=0$ imply that the spectral measure of $Y$ on it is carried by the zero set of that minor. This contradicts density on the component unless the closure is empty. Hence $Y=0$. Countably many tests hold simultaneously almost surely, and every configuration divided by $D$ agrees modulo one with a common translate of $-b$ since only finitely many phases occur. As monomials preserve $J$ bijectively this proves the character assertion.

By [Huneke's uniform Artin–Rees theorem, Theorem 23(iii) in Huneke and Raicu](https://library.slmath.org/books/Book67/files/150123-Huneke.pdf#page=18) there is a fixed $l\ge1$ with $A\cap I^l B\subseteq IA$ for every ideal $I$ of the finite-type integer algebra $R$. Set $I=I_N+(E_N)$ and $M=N l! E_N^l$. The binomial expansion gives $I_M\subseteq I^l$, since $\binom{M/N}{j}$ is divisible by $E_N^l$ for $1\le j<l$. The class of every element of $A\cap I_M B$ in $A/I_N A$ is torsion by the kernel assertion and divisible by $E_N$ by uniform Artin–Rees. Such a class is zero. Consequently the character descends to the image of $A$ in $B/I_M B$. Extend it to this group by divisibility of $\mathbb Q/\mathbb Z$, then lift on a free abelian basis to rational values. The resulting functional applied to the images of $x^v e_j$ corrects $b$ to a periodic integral solution, since it cancels its fractional parts and kills all translates of the rows of $F$. This proves the bounds.

For sharpness in the plane use $(2-x)a+(1-y)b=\mathbf1_{N\mid i}$ in coordinates $(i,j)$ with positive shifts. Summing over any common period $M$ in the second direction gives $(2-x)A=M\mathbf1_{N\mid i}$. Its unique bounded solution is $N$-periodic and has $A(1)=M/(2^N-1)$ by iterating the recurrence. Hence $2^N-1$ divides $M$. For $M=N(2^N-1)$ this solution is integral throughout. Place it on one horizontal row per period and zero elsewhere for $a$. The residual sums to zero in each vertical period and can be integrated periodically for $b$. $\square$
