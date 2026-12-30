# Unique answers and counting

Write **unique evaluation** for a deterministic polynomial-time verifier with exactly one accepting (answer, proof) pair of polynomial length on each valid input, with the right answer. For absolute error $2^{-b}$ with $b$ unary, one dyadic and its proof must be unique even if several dyadics are accurate. For one-sided verification a true assertion has one proof and a false assertion has none. Fix canonical encodings, query order and padding.

## Three equivalences

1. Unique evaluation of GI is equivalent to $\mathrm{GI}\in\mathrm{UP}\cap\mathrm{coUP}$. One-sided unique verification of **nonisomorphism** suffices. Guess the least isomorphism in vertex order. At each step certify nonisomorphism for all smaller unused images with earlier images fixed by matched colors. A first difference proves this necessary and sufficient. Encode color $j$ by three private paths of lengths $1,2,3+j$, using consecutive ranks. Old vertices have degree at least three and extensions are unique.
2. Unique evaluation of an NP-complete decision problem is equivalent to $\mathrm{NP}=\mathrm{UP}=\mathrm{coUP}$. This also applies to a polynomial-bit optimum whose thresholds are in NP and NP-hard, by binary search.
3. Unique evaluation of all $\mathrm{\#P}$ functions is equivalent to $\mathrm{PP}=\mathrm{UP}$. With unique counts, compare to the majority threshold. Conversely thresholds of a count are in PP by padding accepting paths to implement a shifted majority. The complementary comparison is also in PP by counting rejecting paths. Binary search recovers the exact count. A unique accepting path itself gives a PP test by shifting the threshold to one. Explicitly, for a count $a$ on $2^m$ words and $1\le k\le 2^m$, use a disjoint second block of $2^m$ words with $2^m-k+1$ accepted. Strict majority on the union is $a\ge k$.

All reductions use deterministic polynomial-time oracle calls on valid inputs. If the called tasks have unique evaluation, include exactly the ordered transcript of their answer-proof pairs. The first different pair would have the same query, an impossibility. A counting lower bound and an upper bound by unique counts give an **equivalence of certificate assertions** even for tasks whose answers are not counts.

We use [Valiant's theorem for binary permanents](https://www.sciencedirect.com/science/article/pii/0304397579900446). Counting independent sets is also sufficient. Make a Boolean circuit for any polynomial-time witness predicate, with one block of possible local assignments per gate, one per input and an output constraint. Make each block a clique, joining inconsistent assignments across blocks. Independent sets with one choice in every block correspond bijectively to accepted witnesses. Counts by size follow from total counts by replacing each vertex by $r$ mutually nonadjacent twins with all original cross adjacencies. A chosen vertex has $2^r-1$ nonempty replacements. Interpolate the independence polynomial using $r=1,\ldots,n+1$. Complements give clique counts, and the existence versions give NP-hardness at a prescribed size.

Interpolation here uses polynomial dimension and polynomial-bit entries. Clearing denominators and bounding determinants of size $s$ and entry bound $H$ by $s!H^s$ gives polynomial bit complexity. Moments through order $M$ of an inventory on $0,\ldots,M$ determine it by Vandermonde inversion. Order zero may be a known total.

## Closure

Assume $\mathrm{PP}=\mathrm{UP}$. Suppose a polynomial-bit integer $a(x,y)$ has unique evaluation for every relevant string $y$ of polynomial length. Then $\sum_y a(x,y)$ has unique evaluation. For each sign, guess $y$, the unique answer-proof pair and an integer between one and the corresponding nonnegative part. The path count gives that part of the sum. Subtract. This handles polynomial-bit common denominators by clearing them.

Existence and universal quantification over such strings work by counting, so any fixed number of these operations is allowed. For real summands request guard bits covering the logarithm of the number of terms and the bit lengths of multipliers, then round deterministically to a common binary grid. This gives one certified approximation.

## Laurent circuits with cancellation

Take any division-free circuit over integer constants, variables and inverse variables. Only the **result** is promised to have absolute exponent sum at most $D$ per monomial and coefficient mass at most $B$, with $D$ unary and $B$ binary. There are $m$ explicitly indexed variables.

Set $q=2D+1$ for $D\ge1$, and use the ring

$$
(\mathbb Z/2^k\mathbb Z)[Z]/(\Phi_q(Z)),\qquad 2^k>2B.
$$

Form the cyclotomic polynomial by exact divisions of $Z^j-1$ by the earlier factors for proper divisors of $j$, up to $q$. Its coefficient sizes follow by expansion over unit roots. Each ring operation costs polynomial time and $Z^{-1}=Z^{q-1}$. For $a\in[-D,D]^m$ sum the constant coordinates in the power basis of

$$
Z^{-a\cdot u}P(Z^{u_1},\ldots,Z^{u_m}), \qquad u\in\{0,\ldots,q-1\}^m.
$$

Orthogonality holds first at a complex primitive root, hence as an identity modulo the monic cyclotomic polynomial over the integers, then after reduction modulo $2^k$. The result is $q^m c_a$ modulo $2^k$ since no exponents in the box alias. Sum nonnegative residue representatives by counting and invert the odd factor. Centering gives $c_a$ exactly. Using the full quotient by $Z^q-1$ would include the root one and spoil the argument.

Thus fixed-depth sums of polynomial-bit weights on polynomial-length tuples of coefficients admit unique evaluation under the counting hypothesis. Intermediate circuit sizes in bits and recovery of the original factors are irrelevant.

## Rational circuits

The same hypothesis gives unique decisions of variable-permutation equivalence for rational division-free circuits, including proportionality and comparison of squared coefficients in unary-bounded degree.

Represent rational gates by pairs of integer circuits with positive constant denominators, cross multiplying for addition. Degree and coefficient **bit length** are at most $2^{\mathrm{poly}(s)}$ by the sum and product estimates for coefficient mass at input length $s$. For identity testing a nonzero cleared polynomial has a nonzero value on a grid of degree plus one integers in each variable by the root bound. These integers have polynomially many bits. That value has at most exponentially many bits and cannot vanish modulo every prime of polynomial bit length, taking a sufficiently large fixed polynomial by the prime number theorem. A grid point and modulus giving a nonzero residue suffice. Primality is unnecessary for checking such a witness. For proportionality of nonzero polynomials compare $F(x)G(y)$ with $F(y)G(x)$ in independent variables. Treat zeros separately.

For squared coefficients clear to a common scale. At unary degree $d\ge1$ use the cyclotomic sum above with $q=2d+1$, this time modulo a polynomial-bit prime not dividing $q$. A mismatch of squares survives some such prime by the same bound. We may search all polynomial-bit moduli coprime to $q$. Quantify over coefficients and permutations by closure. In a normalized boson state with fixed vacuum amplitude one before normalization, dividing by the vacuum probability gives the multi-index factorial times the squared coefficient. For homogeneous forms of equal degree, equality of differential annihilator ideals is proportionality for nonzero forms. In top degree the annihilator is the kernel of the functional extracting coefficients times factorials. Equal kernels force proportionality, which suffices in every degree. The zero form has the whole ideal.

In particular refuting even one of these certificate assertions would separate P from PSPACE, since $\mathrm P=\mathrm{PSPACE}$ implies $\mathrm P=\mathrm{PP}=\mathrm{UP}$ by enumeration in polynomial space.
