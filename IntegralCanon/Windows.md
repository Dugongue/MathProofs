# Capturing selected eigenspaces in one finite quotient

Let $`C`$ be a symmetric integral matrix on the vertices, transported by graph isomorphisms by simultaneous permutation of rows and columns. Examples include the adjacency matrix and Laplacian. For a fixed positive integer $`r`$ consider all eigenspaces of $`C`$ of dimension at most $`r`$.

**Theorem.** Using polynomial bit complexity one can choose a permutation-invariant integer $`m`$ and a characteristic direct summand $`Q`$ of
```math
\mathbb Z^n/(mI-C)\mathbb Z^n
```
so that every primary part of $`Q`$ has generator rank at most $`r`$. The images in $`Q`$ of two standard basis vectors agree if and only if their orthogonal projections onto all the indicated eigenspaces agree. The construction requires neither integer factorization nor a choice of eigenbases.

Consequently for an intrinsic ordered list of polynomially many such matrices with polynomial bit lengths, separation of vertices by the indicated projections taken jointly gives polynomial-time canonization for fixed $`r`$. The matrices themselves must be available in polynomial time for this conclusion. The list can be combined with the [critical group](Jacobian.md) and any other coordinates of the [simultaneous theorem](Coordinates.md). This is a different hypothesis from bounding the multiplicities of all eigenvalues, a setting in which [Arvind and Rattan](https://arxiv.org/abs/1408.3510) give a fixed-parameter isomorphism algorithm.

## Selecting the primes

Take $`n\ge2`$ and truncate $`r`$ at $`n`$. Let $`P`$ be the characteristic polynomial and $`f`$ its monic squarefree part. By the spectral theorem $`f`$ is the minimal polynomial. Let $`g`$ be the product of the distinct factors of $`f`$ whose roots have multiplicity at most $`r`$ in $`P`$. It can be obtained by dividing $`f`$ by the squarefree part of the gcd of $`P,P',\ldots,P^{(r)}`$, with the squarefree part of a nonzero constant taken as one. If $`g=1`$ take the zero summand and any invariant $`m`$ above the spectral radius.

For each $`d=e_u-e_v`$ with $`u\ne v`$ let $`f_d`$ be the monic minimal annihilator of $`d`$ under $`C`$, and let $`h_d=\gcd(f_d,g)`$. These are monic integral polynomials by divisibility and Gauss's lemma. Spectral decomposition shows that $`h_d`$ is nonconstant exactly when one of the selected projections of $`d`$ is nonzero.

For $`s=\deg f_d`$ let $`W_d`$ have columns $`d,Cd,\ldots,C^{s-1}d`$. Put
```math
B=|\operatorname{disc}(f)|\prod_{\{u,v\}}\det(W_d^{\mathsf T}W_d).
```
All factors are nonzero integers. This product is independent of vertex order and of the sign of each difference. The discriminant of a monic linear polynomial is one. At any prime not dividing $`B`$, the reduction of $`f`$ remains squarefree and each $`f_d`$ remains the minimal annihilator of the corresponding vector. Indeed the annihilating equation persists and the first $`s`$ iterates remain independent by the Gram determinant.

Choose an integer $`t`$ larger than the maximum absolute row sum of $`C`$, for example that sum plus two, and put
```math
m=t+B g(t).
```
All roots in question are real and less than $`t`$, so $`g(t)>0`$. For each nonconstant $`h=h_d`$ we have $`h(t)\mid g(t)`$, and
```math
h(m)/h(t)>1,\qquad h(m)/h(t)\equiv1\pmod B.
```
The ratio is integral with the indicated congruence since $`m-t`$ is divisible by $`B h(t)`$. Strict increase follows by multiplying the strictly increasing positive linear factors. Thus there is a prime $`p`$ outside $`B`$ dividing $`h(m)`$.

Take $`Q`$ to be the product of the primary components at primes dividing $`g(m)`$ but not $`B`$. These components can be extracted together from $`P(m)`$ by saturated gcd splits and Bézout projection as in [the coordinate proof](Coordinates.md). This specifies the direct summand without finding the primes.

## Exactness

At a retained prime the reduction of $`C`$ is diagonalizable over an algebraic closure since it is annihilated by the squarefree reduction of $`f`$. Distinct factors of $`f`$ remain coprime. The multiplicity of the residue of $`m`$ in the characteristic polynomial is at most $`r`$, since it is a root of $`g`$ and no other part of the squarefree decomposition can contribute there. This multiplicity is precisely the corank of $`mI-C`$ over the prime field, which equals the generator rank of the corresponding primary group.

If $`h_d`$ is nonconstant, use the prime obtained above. The vector $`d`$ has nonzero component at the eigenvalue $`m`$ modulo this prime, since its reduced minimal annihilator contains that simple factor. Thus $`d`$ is outside the image of $`mI-C`$ over the prime field and survives in $`Q`$. Conversely if $`h_d=1`$, squarefreeness ensures $`p\nmid f_d(m)`$ at every retained prime. In the integral cokernel multiplication by $`C`$ agrees with multiplication by $`m`$, so $`f_d(m)`$ kills the class of $`d`$. Its projection to each retained primary component must vanish. This proves both directions including all higher prime powers.

The first dependence among the Krylov columns gives $`f_d`$ by rational elimination. All powers used have exponent at most $`n`$. Determinants, discriminants, characteristic polynomials and the polynomial gcds here have polynomial bit complexity by ordinary exact linear algebra and subresultants. The Gram product has only quadratically many factors of polynomial bit length. Substituting $`m`$ into degree at most $`n`$ polynomials still gives polynomial bit lengths. The [coordinate theorem](Coordinates.md) now applies.

## Unbounded multiplicities outside the selected spaces

Take a Cartesian product of cycles of distinct prime lengths $`p_1,\ldots,p_b\ge5`$. Its adjacency eigenvalues are sums of the individual values $`\zeta_i^{j_i}+\zeta_i^{-j_i}`$, with $`\zeta_i`$ a primitive $`p_i`$-th root, by the character basis of the product. Equality of two sums forces equality at each position. Indeed in the cyclotomic field of order $`\prod_i p_i`$ one can apply every automorphism at one prime while fixing the other roots, by the Chinese remainder theorem. Thus each coordinate difference is rational. A rational difference between two such cosine values at a prime at least five must be zero. The polynomial relation on the powers of $`\zeta_i`$ would have all coefficients equal by the prime cyclotomic polynomial. Some nonconstant coefficient is absent unless the two nonzero exponent pairs cover all nonzero residues. In that last case their coefficients have opposite signs, also impossible. Equality then means equality of exponents up to sign.

It follows that eigenvalues with exactly one nonzero frequency have multiplicity two, and the corresponding spaces separate all vertices by the individual cycle coordinates. Frequencies nonzero everywhere have multiplicity $`2^b`$. Thus the rank-two test above succeeds with no bound on the largest multiplicity.
