# Rational tensor comparisons from local weights and a common list of primes

**Scope.** We give two results for trilinear forms over $\mathbb Q$.

* A real equality and bounds on the motion of integral lattices give a deterministic polynomial-time reduction of special-linear comparison to **ordinary TI over $\mathbb Q$** on an explicit class. The lattice hypothesis is a promise.
* On geometrically rigid tensors we give a uniform arithmetic comparison. Under the extended Riemann hypothesis (ERH) for Dedekind zeta functions, one random polynomial list of primes works simultaneously for all inputs of bounded bit length, with high probability. The tests here are **special-linear comparisons over varying prime fields**. A possible defect at 2 is described exactly. There is no defect when at most one side is divisible by eight, or under the stated dyadic balance condition.

The second result changes fields and keeps the determinant restriction. It does not settle [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). Both results are written proofs.

The choice of a common set of places for many tests is motivated by OpenAI's [Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) and [Adelic comparison for tensors and Hodge filtrations](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). We use elementary local measurements on the tensor itself. The Galois action below is on finite sets of roots. In particular, the connected period-orbit theorem in [Monodromy and algebraic relations among periods](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/paper.pdf) does not provide the needed finite-orbit assertion. We explicitly retain ERH as a hypothesis, without assuming an independent verification of the [December manuscript, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf).

## 1. A same-field reduction from local weights

Write $B(gx,hy,lz)=A(x,y,z)$, and use $A,B$ integral after multiplying both by the same nonzero integer. Let $\|A\|$ be the real Euclidean coefficient norm. Call a triple of integer weights $\lambda,\mu,\nu$ centered if the sum within **each** mode is zero. Put $w_{ijk}=\lambda_i+\mu_j+\nu_k$.

For each rational prime $p$ and a positive integer $D$ impose the following condition on the source. In **every** triple of $\mathbb Z_p$-bases, for each centered weight triple with any individual weight less than $-v_p(D)$, some coefficient $a_{ijk}$ in those bases satisfies
$$
 v_p(a_{ijk}) < w_{ijk}. \tag{1}
$$
Use $v_p(0)=+\infty$. For $D=1$ it suffices that in every triple of bases modulo $p$, every nonzero centered weight triple takes a positive value somewhere on the support. Call this latter property strict balance modulo $p$.

**Theorem 1.** Suppose $D$ is bounded by a fixed constant, (1) holds at all primes, the three real flattenings $M$ of each of $A,B$ have $MM^t$ scalar, and the only traceless symmetric infinitesimal stabilizer triple of $A$ is zero. Then special-linear comparison of $A$ and $B$ reduces in deterministic polynomial time to ordinary rational TI, with a witness on success. The real conditions are tests by linear algebra. For a geometrically rigid source the infinitesimal condition is automatic in characteristic zero.

**Proof.** Reject a smaller target norm. Indeed, for a special-linear transport write $B$ in terms of $A$ and the inverse maps. Use singular value decompositions of these real maps. In appropriate orthogonal bases the squared norm of the result is
$$
 f(1),\qquad f(t)=\sum_{ijk}|a_{ijk}|^2
 \exp(2t(\alpha_i+\beta_j+\gamma_k)),
$$
where each list of logarithms of singular values has sum zero. The scalar flattening condition gives $f'(0)=0$. Convexity gives $f(1)\ge f(0)$. Equality forces every occupied exponent to vanish, by the formula for $f''$. The three diagonal logarithm matrices, in the orthogonal bases on the $A$ side, then give a traceless symmetric infinitesimal stabilizer. They must vanish. Thus in the equality case every special-linear comparison is orthogonal.

Reversing the convexity argument using the scalar flattenings of $B$ gives the reverse inequality whenever a special-linear comparison exists. Thus reject unequal norms. If equality is promised or checked directly, the scalar-flattening condition on $B$ may be dropped.

It remains to find the determinant signs of rational orthogonal comparisons. For such a comparison use the Smith decompositions over $\mathbb Q_p$, with integral unimodular basis changes at both ends. The three sets of Smith exponents are centered, since the determinants are $\pm1$. In the resulting bases
$$
 a_{ijk}=p^{w_{ijk}} b_{ijk}.
$$
Integrality of the target gives $v_p(a_{ijk})\ge w_{ijk}$ everywhere. By (1) every exponent is at least $-v_p(D)$. Hence $Dg,Dh,Dl$ are integral at every prime, and therefore over $\mathbb Z$.

Each image of a standard basis vector is $u/D$ with $u$ an integer vector of squared length $D^2$. At most $D^2$ coordinates are nonzero, each of magnitude at most $D$, so all possibilities can be listed in polynomial time. Impose the three dot products along with the tensor in ordinary TI queries. Pin basis images one by one. The number of possible next images is polynomial, and one greedy completion per feasible image of the next vector in the source stabilizer chain suffices to generate the orthogonal source group. The same denominator bound applies to this group using $B=A$. Recover one target comparison if it exists. Its determinant tuple times the generated source sign subgroup gives precisely all attained tuples. Store one word per element of this subgroup of size at most eight to produce witnesses. Pins and dot products are linear and bilinear data. The constant-system conversion in [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) applies, bundling a list of prescribed vector images as a single map from a space with fixed basis. A first basis vector and a forward shift fix that entire basis. $\square$

One explicit way to bound exceptional denominators in (1) is to have, for every choice of bases and nonzero centered weights, a coefficient of valuation at most $c_p$ and weight at least $\eta_p$ times the maximum absolute individual weight, where $\eta_p>0$. Then $v_p(D)=\lfloor c_p/\eta_p\rfloor$ suffices. Strict balance modulo $p$ suffices with $v_p(D)=0$. The theorem is a promise result. It does not test infinitely many primes.

## 2. The special-linear charge over the rationals

Hereafter $A$ is geometrically rigid, meaning its full ordinary stabilizer over $\overline{\mathbb Q}$ is the scalar triples of product one. The dimensions are $m,n,r\ge1$. No real or lattice conditions of Section 1 are needed.

If an ordinary geometric comparison exists, normalize a nonzero entry of its first matrix and one of its second matrix to one by the two free scalars. This determines the comparison uniquely for those positions. Galois invariance makes it rational. Write its determinant triple as $d$. The whole determinant set is
$$
 d\cdot\{(x^m,y^n,(xy)^{-r}):x,y\in\mathbb Q^\times\}.
$$
Take integer Smith form of the matrix with rows $(m,0),(0,n),(-r,-r)$. The two invariant factors are
$$
 b_1=\gcd(m,n,r),\qquad b_2=\gcd(mn,mr,nr)/b_1 .
$$
The unimodular target change converts $d$ into monomials $c_1,c_2,c_3$. The test is $c_3=1$ and $c_i\in(\mathbb Q^\times)^{b_i}$ for $i=1,2$. This same calculation works over any field on which the comparison exists and geometric rigidity persists. Each power condition splits into its prime-power divisors by Bézout, or by the cyclic decomposition of the quotient by powers. Exponents in the Smith changes have polynomial bit length by [Kannan and Bachem](https://doi.org/10.1137/0208040).

## 3. The finite Galois test and its exact exception

For $c\in\mathbb Q^\times$ and a prime power $b>1$, let $L=\mathbb Q(\zeta_b,c^{1/b})$. Its degree is at most $b^2$. If $c$ is not a rational $b$-th power there is an element of $\operatorname{Gal}(L/\mathbb Q)$ fixing none of the $b$ roots, with exactly the following exception:
$$
 b=2^h,\quad h\ge3,\qquad c=2^{b/2}u^b\quad(u\in\mathbb Q^\times). \tag{2}
$$

To prove this, if $L$ properly contains $\mathbb Q(\zeta_b)$, a nonidentity element fixing the latter acts by a nontrivial translation of the roots. Otherwise if the cyclotomic group is cyclic, a generator cannot fix any root without making it rational. This covers odd prime powers, two and four. For the remaining powers of two, negative $c$ is detected by complex conjugation. For positive $c$ let $\alpha$ be its positive real $b$-th root, in the cyclotomic field. Every conjugate of $\alpha$ is real because complex conjugation is central. Thus $\alpha^2$ is rational. The only real quadratic subfield is $\mathbb Q(\sqrt2)$, since the real cyclotomic quotient is cyclic of order $2^{h-2}$ and contains $\sqrt2$. Therefore $\alpha=u\sqrt2$, proving (2). Conversely at an odd prime away from $u$, if 2 is a square a root is immediate. If 2 is a nonsquare then $p\equiv3,5\bmod8$, so $\gcd(b,p-1)\le4$ divides $b/2$. The power condition again holds. This is the usual exceptional case of the Grunwald–Wang phenomenon.

There is a simple sufficient condition excluding (2) for **every** transformed determinant. Assume $A,B$ are integral at 2, $A$ is strictly balanced modulo 2 and $B$ is weakly balanced there, meaning a nonnegative support value always exists for centered weights. For a rational ordinary comparison use the Smith exponents at 2, now possibly uncentered. Let $a$ be the sum of their three means. Subtract the individual means and multiply by a common denominator to use balance. If some list is nonconstant, the source support modulo 2 has a weight strictly greater than $a$, while the target support has one at most $a$ by weak balance applied to the negative centered weights. But $a_{ijk}=2^{w_{ijk}}b_{ijk}$ forces source support weights at most zero and target support weights at least zero. This is impossible. Thus each list is constant. The valuations of $d$ belong to the lattice generated by the two columns of the exponent matrix, since the three constant exponents sum to zero whenever both tensors have a unit coefficient. Smith form gives $b_i\mid v_2(c_i)$, ruling out (2).

For example a cube whose nonzero contractions in every mode are invertible modulo 2 is strictly balanced there. In any nonconstant list of centered weights take its maximum. The corresponding slice has a permutation of nonzero entries, and along this permutation the other two lists average to zero. This gives a positive weight. A fixed multiplication table for a finite field over $\mathbb F_2$, paired with a nondegenerate trace, gives such a reduction. Checking congruence to this table suffices. This observation makes no claim of geometric rigidity of the table itself.

## 4. Uniform height and bad-prime bounds

Let $N$ bound the bit length of the two explicitly written forms, with positive dimensions. There is a fixed polynomial $P$ such that the following quantities are bounded by $2^{P(N)}$.

* The number of primes to be excluded so that a geometrically impossible ordinary comparison remains impossible, or, in the possible case, so that the chosen rational comparison reduces to an invertible comparison and the source remains geometrically rigid.
* The bit lengths of the rational numbers $c_i$ and the number of further primes dividing their numerators, denominators, the nonzero difference $c_3-1$ when applicable, or the exponents.
* The logarithmic discriminants of all fields $L$ used in Section 3.

Here and below the counts are upper bounds. The algorithm will never construct the exceptional list or the rational comparison.

For the first assertion use equations for the three matrices, inverse matrices and tensor equality. The degrees are at most three. To rule out a nonscalar stabilizer use one system for each off-diagonal entry and each difference of diagonal entries within a matrix, requiring the chosen expression $v$ to be nonzero by adjoining $zv=1$. Scalar matrices preserving a nonzero tensor automatically have scalar product one. Exclude primes killing the tensor. For every inconsistent system the [effective Nullstellensatz](https://mate.dm.uba.ar/~krick/SLP2.pdf#page=9) gives a certificate of degree at most $3^{O(t)}$ with $t$ the number of variables. It suffices here to use any singly exponential degree bound. Equating coefficients is linear algebra on a matrix of dimensions at most $2^{\operatorname{poly}(N)}$ with polynomial-bit integer entries after clearing input denominators. Choosing a nonsingular minor for a basis of columns and using Cramer's rule gives an integral identity with a nonzero integer on the right, of bit length at most $2^{\operatorname{poly}(N)}$. Outside its prime divisors the system remains inconsistent.

For the normalized comparison of Section 2, fix one coordinate $u$ and adjoin $u-t_0=0$ with $t_0$ an indeterminate. The system is inconsistent over $\overline{\mathbb Q(t_0)}$ since the normalized solution is unique and rational. The same argument gives a nonzero polynomial in $t_0$ on the right, with degree and coefficient bit length bounded by $2^{\operatorname{poly}(N)}$. Indeed entries of the certificate matrix now have degree at most one in the parameter, and clearing the chosen minor gives polynomial identities. The actual coordinate is a root, so the rational root bound applies after removing powers of $t_0$, with a zero coordinate treated separately. Excluding denominators for the matrices and their inverses keeps the comparison invertible. Determinants and the Smith monomials still have singly exponential bit lengths.

Finally if $c=u/v$ in lowest terms, $v c^{1/b}$ is an algebraic integer with $b$-th power $uv^{b-1}$. Products of its powers and powers of $\zeta_b$, with both exponents below $b$, span $L$ over $\mathbb Q$. Choose a basis from these products. Their conjugates have logarithmic size bounded by $2^{\operatorname{poly}(N)}$. The discriminant of this integral lattice is a multiple of the field discriminant and satisfies the same logarithmic bound by the determinant expansion, since $[L: \mathbb Q]\le b^2\le N^4$. This proves the assertions.

## 5. A common random list for all rigid inputs of a given size

**Theorem 2, assuming ERH.** There is a polynomial-time randomized procedure on $1^N$ producing polynomially many primes of polynomial bit length. With probability at least $1-2^{-N}$ the following equivalence holds **simultaneously** for all geometrically rigid rational source pairs of total length at most $N$:

* All reductions in the list admit special-linear comparisons.
* There is a geometric ordinary comparison, $c_3=1$, and every prime-power test of Section 2 either passes over $\mathbb Q$ or has the exceptional form (2).

Consequently the conjunction is exactly rational special-linear comparison on all these pairs when $8\nmid b_2$, or when the dyadic condition in Section 3 holds. Since the 2-adic valuation of $b_2$ is the median of the three side valuations, the first case is equivalent to at most one side divisible by eight. The geometric rigidity assumption is on the source only.

**Proof.** All exceptional primes for a fixed input in Section 4 number at most $2^{P(N)}$ after increasing $P$. Outside them the reductions are governed by the very same scalar equations. A comparison failing geometrically, or failing $c_3=1$, is rejected there. The exceptional form (2) always passes there, as does a genuine rational power. If some remaining power condition fails, Section 3 provides a fixed-point-free conjugacy class in a Galois group of order at most $N^4$. Away from the excluded primes, a root modulo the prime is equivalent to a fixed root of Frobenius, by reduction of the distinct roots. Include the ramified primes in the excluded count, using Section 4.

For $X=2^{Q(N)}$ with $Q$ a sufficiently large fixed polynomial, the [Lagarias–Odlyzko effective Chebotarev estimate under ERH, as recalled in Section 1.1 here](https://arxiv.org/pdf/2001.05428#page=2) gives at least a constant times
$$
 X/(N^4\log X)
$$
rejecting primes in $[X,2X)$ for each such input. In fact the main term has at least this size. The error is bounded by $\sqrt X$ times a fixed polynomial in $N,\log X$ and the logarithmic discriminant. By Section 4 choosing $Q$ sufficiently larger than $P$ absorbs both that error and the number of excluded primes. For a geometric failure or unequal $c_3$ use the trivial extension. These estimates are uniform, with absolute effective constants.

Sample $M=\lceil C(N+1)^6\log X\rceil$ independent uniform integers in this interval and keep the primes by deterministic primality testing. The probability of missing the rejecting primes for any fixed negative input is at most $\exp(-c M/(N^4\log X))$ for an absolute $c>0$. The probability that any sampled integer meets the excluded list for any input at all is bounded by
$$
 2^{N+1}M\,2^{P(N)}/X
$$
because there are fewer than $2^{N+1}$ binary strings. A union bound over those strings for the first error, and an increase of $C$ and the constant term and growth of $Q$, give the stated probability. Every reduction and every prime encoding has polynomial size. The proof uses the same primes on all inputs, including inputs selected after the primes are revealed. $\square$

The distinction between the two results is important. Theorem 1 uses the original field and ordinary TI. Theorem 2 applies to all geometrically rigid inputs in the indicated formats but needs finite-field **special-linear** decision with prime size growing with the input. It is a truth-table reduction across fields. Even an algorithm for every fixed prime with an arbitrary prime-dependent time bound would not justify using it uniformly here.
