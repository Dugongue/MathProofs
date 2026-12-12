# Polynomial clocks with computable uniform densities and undecidable hitting

Let $t$ range over $\mathbb N^s$, $s\ge1$. Test a finite Boolean combination of the following local conditions.

* At infinity use semialgebraic conditions on an abelian variety point $Q+\sum_\alpha t^\alpha P_\alpha$, with real algebraic data.
* At each of finitely many fixed odd primes use semialgebraic conditions on entries of $M^{f(t)}$, allowing finitely many matrices and clocks. The rational matrices are diagonalizable over the local field with unit eigenvalues, $f$ is an integer polynomial, and local algebraic constants are given by isolating balls.

**Conditional written theorem.** The successful parameters have a computable density, uniformly over **all translates** of integer cubes in the orthant, with a computable modulus. Positivity is decidable. A positive answer gives a computable side length such that every cube of that size contains a success. This part uses only the [period orbit, 1-motive comparison and p-adic Schanuel inputs](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md) from the December 12 release, as in the [real orbit](../AbelianLogarithmsAndRealOrbitClosures/) and [local exponential](../PadicMultipleReachabilityAtArbitraryLogRank/) arguments. These are hypotheses, including results outside the listed formalization scope.

With the additional [effective Vojta input](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/383.md), zero density gives an explicit bound $C L^{s-1}$ on the number of successes in every cube of side $L$. For $s=1$ the zero-density set is effectively listable. With unrestricted $s$, even among zero-density instances, deciding whether there is a single success is unconditionally undecidable. This holds already for quadratic clocks and one fixed scalar matrix.

## Polynomial translates

Absorb constant terms into $Q$. Choose an integer $m$ divisible by the relevant $p-1$ and such that $mP_\alpha$ lies in the real identity component $H_\alpha$ of the connected algebraic subgroup generated up to finite index by $P_\alpha$. These groups and multiples are effective by the real orbit argument. Every positive multiple of $mP_\alpha$ generates a dense cyclic subgroup there. Use the trivial group for torsion.

Split $t=b+mu$ by residues. Let $D$ bound the real degree and set
$$
G_j=\sum_{|\alpha|\ge j} H_\alpha\qquad(1\le j\le D+1),
$$
using $D\ge1$ and including zero coefficients. They are compact connected semialgebraic groups. In the polynomial in $u$, the constant belongs to $Q_b+G_1$, with $Q_b$ its value at zero. For $|\alpha|=j>0$ the coefficient belongs to
$$
m^j P_\alpha+G_{j+1}.
$$
These same restrictions hold after **any** translation of $u$ by an integer vector. This follows by the binomial expansion, since all positive-degree coefficients arising from a term of degree $k$ are multiples of $mP_\beta$ for its original index $\beta$ of degree $k$.

Allow the constant and coefficients to range independently over these compact cosets. At each finite place also allow an arbitrary shift $z_p\in\mathbb Z_p^s$ in the parameter $u$. The local matrix expressions on that residue piece are analytic functions of $u+z_p$. Indeed split off the powers at $b$ and use restricted exponentials for the remaining powers of eigenvalues raised to $m$. These parameters include every actual translated block.

## Uniform distribution over the enlarged family

In the product of $Q_b+G_1$ and the local parameter spaces $\mathbb Z_p^s$, all these polynomial blocks tend uniformly in distribution to product Haar measure. Here the local coordinate is $u+z_p$ itself, before applying the matrix tests.

To see this, translate the real coset back to its group and test a character. A character of the finite-place factors contributes a linear phase of finite order. If the real character is trivial, the assertion follows by averaging that periodic phase. Otherwise let $j$ be the largest index for which the real character is nontrivial on $G_j$. All terms above degree $j$ disappear. The degree-$j$ coefficients of the phase are fixed modulo one, and at least one is irrational by density on the corresponding $H_\alpha$ and connectedness. Adding a rational linear phase preserves this property.

For completeness, such cube averages tend uniformly to zero with arbitrary lower coefficients. In degree one use the geometric sum in an irrational coordinate. Otherwise pick a variable occurring in an irrational top monomial. Average the exponential over $h=1,\ldots,R$ shifts in that variable before taking the cube average, with error $O(R/L)$ for side $L$. Cauchy–Schwarz bounds the square of the shifted average by the mean of the squared absolute shift averages. The diagonal contributes $1/R$. Each off-diagonal correlation has degree one less and an irrational top coefficient, since differentiating the chosen monomial in this variable has a unique contributing index and the shift difference is nonzero. Apply induction for fixed $R$, then let $R$ increase. Character approximation proves the distribution claim.

The test set in the product has null boundary. Use semialgebraic dimension in the real factor. After local quantifier elimination, on each finite factor the atoms off the zeros of finitely many restricted power series are locally constant, ignoring identically zero series. The zero set of a nonzero series is null by Strassmann and induction by slicing. Finite Boolean combinations preserve null boundary. Thus the success fraction tends uniformly to the measure of the test set, by continuous upper and lower approximation.

## Making the limit effective

For each side length compute the minimum and maximum success fractions over the enlarged family. As in the [linear counting argument](../MixedPlaceScheduleAsymptotics/), enumerate the finitely many truth tables on the block and decide their realizability separately in each local theory. Integer multiplication of abelian variety points for any fixed block uses only algebraic group operations. Combine realizable tables using the specified Boolean formula.

The extremes bracket the limit. Indeed translate a long actual block into disjoint blocks of that side and discard the negligible remainder. Search until the gap is below the desired error. The same tiling argument bounds the error on every larger cube by the gap plus $s$ times the small side divided by the larger side. The measure is positive precisely when the test set has nonempty relative interior, by null boundary and full support. Existence of a product neighborhood is first-order decidable by separating the finitely many local truth patterns, or by distributing quantifiers over finite unions of rectangular sets in disjoint sorts. For a positive answer search for a strictly positive block minimum.

Average the residue limits with equal weights. Explicitly, blocks of side $mL$ give exactly one side-$L$ cube per residue. Tiling by such blocks handles arbitrary side lengths with the same remainder bound. This proves all the first assertions.

## The exceptional sets

For a zero-density answer separate the tests into a finite disjunction of polynomial equalities and open conditions in each chart, separating zeros from nonzero power classes. By the [effective lattice-coset argument](../MixedPlaceScheduleGrowth/) using the additional hypothesis, the equalities on independent time coordinates are a finite union of lattice cosets. Here use the monomials and clocks as those independent coordinates, allowing signed exponents by invertibility. Restrict back to the polynomial times. Smith normal form makes each coset condition a conjunction of polynomial equalities and congruences in $t$. Refine the residue split so the congruences are constant.

On any remaining residue piece if all required equalities are polynomial identities, the open tests have no successes. Otherwise an actual success would give a nonempty relatively open set in the product above, hence positive density. So every successful piece is covered by the zero set of an explicitly known nonzero polynomial in the original variables. One of degree $d$ contains at most $dL^{s-1}$ points of a side-$L$ cube by the polynomial grid bound. Sum these degrees. In one variable list the integer roots and check the original tests.

Finally encode an arbitrary natural-number Diophantine equation by a finite circuit with auxiliary variables for intermediate values, moving negative terms to the other side. All gates impose equalities of nonnegative polynomial clocks of degree at most two. At $p=3$ test these equalities by comparing the corresponding powers of the scalar $2$. This is exact since $2$ has infinite order. Add a fresh parameter constrained to zero by the same test. Every instance now has density zero, yet a hit would decide the original [undecidable solvability problem](https://arxiv.org/abs/2003.04604).
