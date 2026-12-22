# PSPACE-hardness of complex border Waring rank for sparse forms

**Theorem.** Given a sparse homogeneous polynomial with coefficients in $\{0,1\}$ and a binary integer $r$, deciding whether its complex border Waring rank is at most $r$ is PSPACE-hard under polynomial-time many-one reductions. This holds for absolutely irreducible forms of even, polynomially bounded but varying degree. In fact the reduction gives only ranks $r$ and $r+2$ and the middle catalecticant always attains the border Waring rank. On that equality promise the decision problem is PSPACE-complete.

Here rank counts powers of linear forms, with border taken in the Zariski topology. Even the nonsymmetric border rank of the associated symmetric tensor has the same value. The encoding throughout is the sparse polynomial, **not** an expanded tensor array. The rank threshold may be exponential. The theorem gives neither a fixed-degree result nor a hardness assertion for a unary threshold.

More generally for any polynomial-space output $0\le w<2^q$ with polynomially bounded known $q$, the construction gives rank $2B+2w+1$ for a polynomial-time computable $B$. Exact rank on the promise is therefore complete for polynomial-space functions of polynomial output length under polynomial-time metric reductions. Here and below the promise concerns equality with the middle catalecticant rank. For membership take the degree in unary or list each monomial by its variable occurrences.

The computational starting points are the [derivative dimension problem](https://arxiv.org/abs/1607.05494) and [Huang's rule lists](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md). The [smoothable list theorem](Grid.md) supplies a redesigned algebra with a proved smoothing. This is essential because a length bound from a local scheme alone need only give cactus rank. For related dehomogenization and algebra constructions see [Bernardi and Ranestad](https://arxiv.org/abs/1110.2197), [Fossum](https://doi.org/10.1090/S0002-9939-1973-0318139-1) and [Ganz, §9](https://hexagonmath.org/pdf/2612.04058v1).

## From a list to a single smoothable Gorenstein algebra

Let $g_1,\ldots,g_s$ be the list in [Grid](Grid.md), in divided-power variables $X$. Its contraction span $V$ is the dual of a smoothable algebra $C$ of length $b$. Put
$$
 F=\sum_{\nu=1}^s W_\nu g_\nu,\qquad D=\max_\nu(1+\deg g_\nu).
$$
Use a new variable for each label. Let $A$ be the quotient by the contraction annihilator of $F$. It is the idealization
$$
 A=C\oplus C^*,\qquad
 (c,u)(c',u')=(cc',cu'+c'u).
$$
Indeed the operators using no label act on $F$ with kernel exactly the common annihilator of the list by independence of the labels. Those with one label give exactly $V$, in disjoint monomial supports from the no-label images. Those with two or more kill $F$. The remaining multiplication is the ordinary dual module action, proving the assertion. Thus $h=\dim A=2b$. The functional $\lambda$ evaluating contractions of $F$ at the origin pairs $A$ perfectly by $\lambda(ab)$, since further contractions detect every coefficient. Products of more than $D$ coordinate classes vanish.

This idealization is smoothable. On a fixed vector space the displayed product varies polynomially with the law of $C$. For a split law its idealization is a product of $b$ dual-number algebras. These smooth by replacing $u^2=0$ by $u^2=\epsilon u$. Since the closure of split laws of dimension $2b$ is closed, taking the limit over the smoothing of $C$ gives the claim. This argument uses smoothability of the specific algebra in Grid.

## The rank sandwich

Use dual monomial coordinates, so a degree-$2D$ Veronese point associated to $(1,a_1,\ldots,a_n)$ has coordinate $a^\alpha$ at index $(2D-|\alpha|,\alpha)$. Here the $n$ variables include the labels. Define $T$ at that index by the coefficient of $X^{[\alpha]}$ in $F$, now using $X$ to include all variables. Equivalently use $\lambda(t^\alpha)$ for the coordinate classes $t_i$ of $A$. All unspecified coordinates are zero. In the full tensor convention each word of this multiplicity has the same entry.

Group the first $D$ tensor positions against the last $D$. Each group maps its words onto a spanning set of $A$ by multiplying the corresponding classes and interpreting the zeroth symbol as the unit. This spans since longer monomials vanish. The flattening is the matrix of $\lambda(ab)$ on these two spanning lists, hence has rank $h$. Thus the full tensor border rank is at least $h$, by minors.

Vary the algebra law in the closure of the split laws, keeping the classes $t_i$ and the functional fixed as vectors and covector. Use the unit of the varying law for the zeroth symbol. It is regular near the limit on unital laws by solving the linear equations for the unit on an invertible minor. The coordinate tensor varies regularly there. For a split law $\lambda$ is a sum of $h$ weighted characters, so the tensor is a sum of at most $h$ weighted Veronese points. At the limit this gives symmetric border rank at most $h$. This argument works in all characteristics for Veronese coordinates with scalar weights. It proves equality of both border ranks and the middle flattening.

## Ordinary binary coefficients and irreducibility

Over $\mathbb C$, converting $T$ to an ordinary polynomial multiplies the indicated coefficient by
$$
 \frac{(2D)!}{(2D-|\alpha|)!\prod_i\alpha_i!}.
$$
Each label occurs to exponent one and only in its own summand. Within each summand the degree and factorial product are constant by the list theorem, including after the extra squarefree products for multiple bits. An invertible diagonal rescaling of each $W_\nu$ therefore makes every listed coefficient one. The reduction prints those coefficients directly. All ranks in the sandwich are invariant under this change of variables.

Finally add a pure power $U^{2D}$ in a fresh variable. Its middle matrix contributes a disjoint unit block and the border decomposition needs at most one additional term. Thus the rank increases exactly by one. The resulting polynomial is linear in $W_1$ with nonzero coefficient independent of $U$. No nonconstant factor of this coefficient can divide the constant term in $W_1$, which is monic as a polynomial in $U$. Primitivity and linearity give absolute irreducibility. The same argument applies to the binary list regarded as a formal polynomial over any field, though the conversion between word entries and ordinary coefficients above uses characteristic zero.

## Complexity

Apply the length $B+w$ construction. The final rank is $2B+2w+1$. For a decision predicate take $w$ equal to the complement of the desired bit and $r=2B+1$. The construction uses only polynomially many printed monomials and polynomial-bit counters and coefficients. It never enumerates the evaluation grid or tests which closing edge is dependent.

For membership on the equality promise, a middle matrix entry is obtained from two index words by counting multiplicities and dividing the ordinary coefficient by its multinomial factor. A common factor $(2D)!$ clears all denominators with only polynomially many bits per entry. The dimensions are at most exponential. The [implicit rank calculation, §5](../GeometricIPSAndDerivativeBits/RankBits.md) gives polynomial space. In characteristic zero the determinant bit bound there becomes $O(N(\log N+L))$ for $N$ the enlarged matrix size and $L$ a polynomial bound on entry bit lengths. Enumerating primes through $(N+L+2)^4$ suffices after handling small cases directly. On the promise this computes the required rank. The upper bound does not decide whether an arbitrary input satisfies the promise.
