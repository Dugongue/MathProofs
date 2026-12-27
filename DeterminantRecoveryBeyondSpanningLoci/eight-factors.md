# Recovering small variable spaces of nonlinear determinant factors

Let $k=\mathbb F_3$ and let a concise square trilinear form of side $n$ have formal contraction determinant $P$ in one mode $U$. For a geometric homogeneous factor $f$ define its variable space
$$
E(f)=\{v\mid f(x+t v)=f(x)\ \text{as polynomials in }x,t\}^{\perp}\subseteq U^*_{\bar k}.
$$
The directions inside braces form a linear space by successive translations. In adapted coordinates $f$ depends only on the complementary variables, so $E(f)$ is the smallest space of linear forms in which $f$ can be written. The polynomial definition matters for cubes.

**Theorem.** Fix $b$. Assume $P$ is nonzero and every irreducible factor over the algebraic closure satisfies $\dim E(f)\le b$. There is a deterministic polynomial-time procedure recovering the intrinsic list of distinct spaces $E(f)$ with Frobenius action. Degrees and multiplicities of the factors can grow with $n$. If in two modes these lists span the respective duals, the full determinant image reduces to ordinary tensor isomorphism in polynomial time. It suffices to promise these conditions on the source. One first tests ordinary equivalence, which transports the formal determinants up to variable change and scalar.

This extends the use of split norm determinants in *Reading determinant signs with an unknown label map* in the direction of nonlinear factors, dependent spaces and repeated factors. It places no condition on the existence of low-rank contraction vectors. It is a promise result and does not give a general identity test for symbolic determinants.

## Dense operations in fixed dimension

We give details on the polynomial-time operations used below. A determinant restricted to a fixed number of variables has a polynomial-size dense table, obtainable by interpolation over an extension with more than $n$ elements on each axis. Use [Shoup's field construction](https://www.shoup.net/papers/detirred.pdf) and ordinary finite-field linear algebra. Univariate splitting into irreducibles in fixed characteristic follows, after removing repetitions by derivatives and cube roots, by splitting the finite reduced quotient algebra with the fixed space of cubing as in *Determinant recovery from long Frobenius orbits with vanishing contraction determinants*.

For clarity the following gives an elementary dense absolute factorization procedure in a fixed number of variables, over a ternary extension of polynomial degree. Dense gcds in a fixed number of variables take polynomial work by recursion on the variable count. Remove contents and use univariate gcd over the remaining fraction field. For two primitive polynomials $A,B$ of positive degree in the last variable use the kernel of $uA+vB=0$ with $\deg u\le\deg B,\deg v\le\deg A$. A nonzero solution of smallest $u$ degree gives the coprime cofactors up to a common rational multiplier, by divisibility. Clear denominators and take primitive parts. The linear systems have polynomial-size minors of polynomial degree, obtainable by interpolation, so this recursion has polynomial cost for fixed variable count. Constants and zero inputs are immediate.

To get the squarefree support of a polynomial $F$, divide by the gcd with all first derivatives. The quotient contains once exactly the geometric factors of multiplicity prime to three, by unique factorization and perfection. Remove their entire support by repeated gcd and division, take the cube root of the remainder and recurse. Take the product of the distinct factors so detected.

For the resulting squarefree homogeneous polynomial $G$ choose an affine line on which the degree is preserved and all roots are simple. Such lines exist since a generic direction preserves degree and avoids the derivative kernel of each factor, so the polynomial in the line parameter is separable over the field of generic base points. The leading coefficient and resultant with the derivative have total degree $O(n^2)$ in line parameters by the determinant formula. A polynomial-size grid in a sufficiently large extension suffices since the variable count is fixed. In coordinates $(s,y)$ with this line $y=0$, take each root in its own extension and solve for its unique power series branch $s=h(y)$ through total degree $2n^2$, one degree at a time using the nonzero derivative.

Find a nonzero polynomial $Q(s,y)$ of least total degree at most $n$ with $Q(h(y),y)$ zero to this precision, by linear equations. It is the absolute factor through the root up to scalar. Indeed that factor $f$ vanishes on the branch since the other factors are units there. If it did not divide $Q$, the nonzero resultant in $s$ would have degree at most $2n^2$ in $y$, yet vanish through this degree by its polynomial Bézout identity evaluated at the branch. Here $f$ has full degree in $s$ by the choice of line. Minimal degree now proves the assertion, and linear kernel formation commutes with extension. Every factor is obtained this way. In one variable ordinary root extraction suffices.

For a recovered homogeneous polynomial find its translation directions without solving nonlinear systems. Start with the entire direction space. At stage $j$ assume all lower positive coefficients of $t$ vanish identically on the current directions. Then the coefficient of $t^j$ is additive in the direction by composing translations, since the lower coefficients vanish for all base points. It is homogeneous of degree $j$, hence on a basis it is the sum of the basis values times the $j$-th powers of the coordinates. It is zero unless $j$ is a power of three, by the binomial formula over the algebraic closure. In that case take inverse Frobenius on the scalar equations and intersect with their linear kernels. Continue through the degree. This computes $E(f)$ including all inseparable directions.

## Simultaneous projections

Work over an auxiliary field $K$ of polynomial cardinality large enough for the choices below. Take $\omega$ whose first $n$ powers are distinct, found by testing elements since $K^\times$ is cyclic. Use the $2b$-column matrices
$$
A(t)_{ij}=(\omega^j t)^i,\qquad 0\le i<n,\quad 0\le j<2b.
$$
For any fixed subspace of the geometric dual of dimension $d\le 2b$, restriction by $A(t)$ is injective except at most $d(n-1)$ parameters. Indeed take a basis in echelon form with distinct highest polynomial degrees in the coordinate index $i$. The determinant on the first $d$ columns has leading coefficient a nonzero multiple of the Vandermonde determinant in the corresponding powers of $\omega$.

There are at most $n$ distinct geometric factors. Apply the bound to every sum of two of their variable spaces, allowing repetitions. Thus for $|K|>4bn^3+n+1$ a strict majority of parameters preserve all these spaces and pairwise sums injectively. No knowledge of the factors is needed to choose the family.

For each parameter densely factor the restrictions
$$
P(A(t)y),\qquad P(A(t)y+z e_i)\quad(0\le i<n),
$$
where the $e_i$ are coordinate vectors. On a good parameter every geometric factor remains irreducible and distinct up to scalars. Indeed the change on the variables of a single factor is injective and extends to a coordinate system, and this holds simultaneously on each pair's combined variables. The same holds after adjoining $z$. Match enlarged factors to the first list by restriction at $z=0$.

For each factor use its variable space on the first list. Its variable space on the $i$-th enlarged list is the graph over that space of the missing coordinate functional $\ell\mapsto\ell(e_i)$ under identification by restriction. Read these graphs by linear algebra for every $i$. This reconstructs the original space as the image of the combined coordinate functionals. Collapse duplicates. Use a failure symbol for inconsistent steps. The strict majority answer is correct.

All comparisons can be done without a common field for all factors. Over $K$, an absolute factor normalized by one coefficient has field degree at most $n$ by the orbit bound. Use fixed models of each such degree and include all conjugates. To compare a pair of fields or identify a subfield, split a defining polynomial and use any resulting embedding, including all conjugates of a list when matching. For example a first-list factor and an enlarged factor can be compared inside a degree at most $n^2$ extension of $K$. For output, row reduce each space, take its least field of definition over $k$ by successive cubing, and output the whole orbit in a fixed model of that degree. Embedding choices only rotate a complete orbit. Temporary extensions used to split lines can likewise be discarded after taking normalized conjugate lists. All degree bounds are polynomial.

## Recovering signs

The two lists are intrinsic under transport because the formal determinant changes by linear substitution and a constant. Use the dual-space version of *Determinant recovery from nonspanning contraction vectors*. Pin subspaces by inclusions over their fields, form the rational sums of orbits and refine inside each step by the individual spaces. This gives split dimensions at most $b,b,b^2$ on the three modes. The same proof allows a mixed certificate, for example one dual covered by factor spaces and the other by supports of low-rank contractions.

For comparison, let $n\ge7$ be an odd prime. Descend the plus-sign cycle
$$
\sum_i x_i y_i z_i+\sum_i x_i y_{i+1}z_{i+3}
$$
by shifting coordinates by one and cubing. By the two perfect matchings in every mode its formal determinants in geometric coordinates are twice the products of the coordinates. Each nonzero rational vector has every coordinate nonzero, hence every nonzero rational contraction is invertible. The geometric tuples are absolutely simple by the support proof for the minus-sign cycle, unchanged by a nonzero coefficient on each edge. This example lies already in the norm case. The factor procedure also allows nonlinear factors, for instance the determinant on a matrix multiplication block $M_d(E)$ with fixed $d$ is a product over embeddings of $d$-th powers of generic $d$-rowed determinants, with variable spaces of dimension $d^2$. These examples illustrate the hypotheses separately.
