# Leading terms on the algebra of transporter moments

Work over $k=\mathbb F_3$ after a positive ordinary comparison. Let $L$ be a label vertex of the diagram, possibly auxiliary. Suppose nonzero homogeneous polynomials of degree $D$ satisfy
$$
p'(g_L x)=\chi(g)p(x)
$$
formally for every genuine comparison, where $\chi$ is a product of physical signs. Assume polynomial degree and polynomial-time evaluation over extensions. For example take the Pfaffian of an odd symmetric substitution of an alternating multiplier space on an even mode. By congruence the multiplier is that mode's determinant. Attach the multiplier space by inclusion in the space of maps, its image span by evaluation, and the symmetric coefficient space by pointwise pins. Tensor products and duals are forced by universal bilinear maps and pairings. Products on direct sums permit signs to be combined before testing.

## A common flag without a genuine transporter

Use the composition lemma of *Joint signs from bounded-degree transporter equations* at fixed order at least three. Take first moments of forward label matrices under all linear functionals on polynomials up to that order killing the defining equations and all multiples within budget. Use forward and reverse diagram equations, both inverse identities and ternary field equations on entries. Charge template degrees even for specialized coefficients. The spaces between the two objects contain all genuine maps and compose. Indeed substitute matrix products and apply the tensor product of the two functionals. Each diagram error telescopes into errors from the two sides with degrees bounded separately by the template degree. For field equations expand the cube additively and use $(ab)^3-ab=(a^3-a)b^3+a(b^3-b)$. Projection to forward label matrices preserves composition.

Use the four spaces as corners of a block algebra. Find an invertible comparison $r$ in the forward corner with inverse in the opposite corner. Decompose modulo the radical by finite algebra algorithms as in [Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf). Object idempotents have equal ranks in each matrix factor because a genuine comparison exists. Match image bases there and lift both maps in their corners. Their composites are identities modulo nilpotent ideals, hence invertible in their corners. Correct by these inverses.

Let $R$ be the source corner. Then $g_L=r u$ with $u\in R^\times$. Write
$$
R/\operatorname{rad} R=\prod_i M_{a_i}(E_i).
$$
Refine the radical filtration of $L$ into a descending composition series by matrix units. In adapted frames the action is block lower triangular, with diagonal copies of $u_i$ on $E_i^{a_i}$. Transport the frame by $r$ to the target. No choices have to be canonical.

## The test

Give successive blocks strictly decreasing nonnegative integral weights of polynomial size. Let $f$ be the least weighted part of $p$ and $f'$ that of $p'\circ r$. Then
$$
f'(\operatorname{diag}(u_i)x)=\chi(g) f(x),
$$
with copies understood. Each strictly lower block replaces a coordinate by one of higher weight, and diagonal substitution is invertible. Thus the minima coincide. This removes every radical term.

For each factor test
$$
f(T_i(Z)x)=\det_k(Z)^{b_i} f(x) \tag{1}
$$
as a formal identity. Here $T_i$ acts on all copies of factor $i$ and fixes the others. The entries of the $E_i$-matrix $Z$ are formal in a ground-field basis and $\det_k$ is restriction-of-scalars determinant. Find the only possible $b_i$ by scaling that factor by $t$. Its degree in $t$ must be a single exponent $b_i a_i[E_i:k]$ with $b_i$ a nonnegative integer. These are all algebraic characters possible on such a polynomial line. Indeed after splitting the field each character is trivial on elementary additive subgroups, and permutation conjugation makes diagonal exponents equal within each matrix factor. Frobenius permutes the split factors transitively, and polynomiality gives nonnegative exponents.

When all tests pass, $f'=c f$ for a ground-field constant $c\ne0$ by existence of a genuine comparison. Read it at any extension point where $f$ is nonzero. Every genuine comparison satisfies
$$
\boxed{\chi(g)=c\prod_{b_i\ {\rm odd}} N_{E_i/k}(\det_{E_i} u_i).}
$$
If all exponents are even the sign is forced. Otherwise it suffices that each odd factor have logarithmic matrix side over its own field. There is no logarithmic bound needed on extension degrees, number of factors or multiplicities.

For each surviving factor use one flag occurrence in transported frames. Pin its subquotient by inclusion and quotient arrows. Its induced matrix is $u_i$. Force successive exterior powers over $E_i$ by bilinear exterior multiplication, marking field actions by fixed operators. Multiply Frobenius conjugates of the top scalar using field multiplication between copies of the line and cubing between consecutive twists. Link the norm by inclusion to a ground-field line. Multiplication of these lines imposes only the desired product. This costs $O([E_i:k]2^{a_i})$ dimensions per exterior construction. Retain the original diagram. All actual maps with the prescribed product extend and every solution has that product. Use the bounded signature encoding in [the descent note](thirteen-arithmetic.md). Three independent successful binary products determine the entire coset by testing the eight triples jointly.

Evaluate least parts by one univariate interpolation per point, substituting $t^{w_j}x_j$ in block $j$. Find the minimum by random evaluations of the coefficient polynomials. Test (1) by polynomial identity testing over an extension large compared with the degree times the number of tests divided by the allowed error. Evaluate the expanded ground-field determinant with its formal coordinates specialized in that extension. The polynomial root bound and union bound give arbitrarily small inverse-polynomial error. A failed criterion gives no conclusion about special-linear equivalence.

## Two consequences

**Split triangular case.** If all simple modules have dimension one over $k$, the test can always be made to pass with high probability. Start with decreasing consecutive weights multiplied by $D H+1$ and add independent uniform integers from $1$ to $H$ to each. Among the monomials of initial minimum weight this isolates one with probability at least $1-\dim(L)D/H$. Indeed condition on all perturbations except one. For each exponent in that variable keep only the smallest remaining cost. The lower envelope of the resulting lines changes slope at most $D$ times. Any tied pair of distinct minimizing monomials differs in some exponent. The union bound proves the assertion. A single monomial satisfies (1) even for repeated copies. This gives sign recovery for arbitrary relative polynomials under this flag hypothesis without constructing any projective configuration. The leading term ignores all the potentially numerous lower coordinates.

**Cancellation on a large factor.** For instance suppose two successive groups of coordinates are the columns of square matrices $X,Y$ with the same large simple action on every column, and the polynomial is
$$
\det\begin{pmatrix}X&Y\\Y&X\end{pmatrix}.
$$
Give the $X$ columns lower weight than the $Y$ columns, separated enough that every term involving $Y$ costs more than any pure $X$ term. This is possible in a flag with $Y$ preceding $X$. Then $f=(\det X)^2$ and the whole large factor disappears. This illustrates the test on a label representation. In contrast, with just $X$ and $p=\det X$ the surviving exponent is one. Worse, if the moment algebra is the full endomorphism algebra on a single label of dimension greater than one, no positive-degree nonzero polynomial satisfies (1). Over the closure the special linear group is transitive on nonzero vectors. A genuine transporter subgroup can be much smaller. No uniform way to force a useful flag follows from the moment equations here.
