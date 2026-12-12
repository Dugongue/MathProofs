# Two irreducible mode operators give comparison by exponent equations

**Research draft.** Work over a fixed finite field $k=\mathbb F_q$. The three modes of $T\in X\otimes Y\otimes Z$ are distinguished and have common dimension $n$. Write a transporter to $T'$ as $(f,g,h)$ in the direct tensor convention.

Suppose we have two intrinsic operators $A_X,A_Y$ on the first two modes. Under transport they transform by conjugation by $f,g$ respectively, allowing a scalar multiplier depending on the determinant product. More generally it suffices to have polynomially many trial pairs of target operators $A'_X,A'_Y$ such that every actual transporter intertwines the source operators with one such pair. The operators can depend on the input. For example one can try the determinant multipliers of [intrinsic tensor endomorphisms](../TensorIntrinsicSubspaces/Intrinsic.md), and test the irreducibility conditions below on any chosen two modes.

**Theorem.** Assume each of $A_X,A_Y$ has irreducible characteristic polynomial of degree $n$. Once the operators and trials are computed, there is a deterministic polynomial-time decision algorithm against arbitrary targets, including negative instances. No discrete logarithm or isomorphism oracle is needed. The number of transporters can also be computed in polynomial time. For a source with injective third flattening and only the ineffective scalar automorphisms, one can recover all transporters in deterministic polynomial time. More generally this listing conclusion holds whenever the number of solutions of the two scalar equations below is polynomially bounded and the flattening is injective.

There is a deterministic polynomial-workspace version listing every transporter on every accepted source, even when there are many. For the intrinsic operators cited above, the unconditional mean contribution from accepted ordinary tensors to this procedure is bounded by $p^n\operatorname{poly}_q(n)$ where $p$ is the characteristic. The kernel tests and all cost estimates permit arbitrary source presentations and targets. There is no assertion that two irreducible operators occur with high probability. This is a supplementary branch for inputs where field actions make invariant subspaces hard to find.

## 1. Reducing the two unknown maps to field elements

Take one trial. Reject it if either characteristic polynomial fails to match. Otherwise find fixed invertible intertwiners from the source operators to the trial operators. A nonzero vector is cyclic by irreducibility, so matching power bases suffices. Pull the target back on those two modes. All remaining choices of $f,g$ lie in the two commuting fields of the respective operators. Indeed each commuting map is determined by its value at a cyclic vector and equals a polynomial in the operator.

Identify both fields with $K=\mathbb F_{q^n}$ by selecting one root in $K$ of each characteristic polynomial. One can use the first polynomial to define $K$. Factoring over $K$ in fixed characteristic uses polynomial time. For example the prime-field Frobenius fixed subspace in the quotient by a square-free split polynomial consists of one copy of the prime field per root, and gcds with translates of nonconstant fixed elements separate the factors. Every needed root here is simple. In ordered eigenbases over $K$ the two unknown maps now act by the lists
$$
        (\alpha,\alpha^q,\ldots,\alpha^{q^{n-1}}),\qquad
        (\beta,\beta^q,\ldots,\beta^{q^{n-1}}),
        \quad \alpha,\beta\in K^\times.
$$
To convert back to ground coordinates express each field element as a polynomial in the chosen root over $k$, then evaluate the polynomial at the original operator.

Consider the third flattening $Z^*\to X\otimes Y$ and its image $S$, and the analogous pulled-back target image $S'$. Reject unequal dimensions, and put $m=\dim S$. The existence of the third map is equivalent to $(f\otimes g)S=S'$. Indeed two surjections from equal-dimensional domains onto a common image differ by an invertible domain change. We can compare the extended spaces over $K$ since all candidate maps descend to $k$, and equality of subspaces over $k$ can be tested after scalar extension.

## 2. Reduced rows supply all equations

Write reduced row echelon bases of the two extended images, with columns indexed by ordered pairs $(i,j)$ of eigenbasis positions, numbered from zero. Diagonal scaling of the columns preserves the pivot pattern. It changes each row by the column scalings divided by its own pivot scaling, since this already gives reduced row echelon form. Thus different pivots or different zero patterns reject the trial.

At a nonzero position $(i,j)$ of a row with pivot $(i_0,j_0)$, let $c$ be the ratio of its target value to its source value. The complete system is
$$
           \alpha^{q^i-q^{i_0}}\beta^{q^j-q^{j_0}}=c .
$$
Put $M=(q^n-1)/(q-1)$ and let $\mu_M\le K^\times$ be the group of order $M$. Divide both exponents by $q-1$, writing the new row as $(u,v)$. Set $x=\alpha^{q-1}$ and $y=\beta^{q-1}$. Then $x,y$ range independently over $\mu_M$ by cyclicity and the equations become
$$
                          x^u y^v=c .                 \tag{1}
$$
Reject if any $c$ is outside $\mu_M$. Every solution lifts to exactly $(q-1)^2$ pairs $(\alpha,\beta)$.

## 3. Solving the decision and counting problems

Generate a lattice $\Lambda\le\mathbb Z^2$ by the rows of (1) and the two extra rows $(M,0),(0,M)$ carrying right-hand sides one. Compute a basis $(a,t),(0,b)$ with $a,b>0$ and $0\le t<b$, carrying along the multiplicative right-hand sides $c_1,c_2$ for the basis combinations. First compute the gcd of first coordinates by Bézout combinations, then subtract multiples of the resulting row to kill all other first coordinates. Take the positive gcd of the remaining second coordinates, then reduce $t$. These operations take polynomial bit time. In particular each successive gcd combination has coefficients bounded by the current two integer arguments in magnitude, and the second coordinate of the first pivot accumulates at most polynomially many factors of at most the original largest first coordinate. Integer bit sizes remain polynomial. Powers in the right-hand sides can always be reduced modulo $M$.

Check the right-hand side of every original and extra row against its expression in this basis. Any discrepancy rejects the trial. The remaining system is
$$
                   x^a y^t=c_1,\qquad y^b=c_2.
$$
Both $a,b$ divide $M$, and $b$ divides $tM/a$, by the two extra rows. Their right-hand sides enforce
$$
              c_2^{M/b}=1,\qquad c_1^{M/a}=c_2^{tM/(ab)}.
$$
By cyclicity there are exactly $b$ choices for $y$ in $\mu_M$. For each of them $(c_1 y^{-t})^{M/a}=1$, giving exactly $a$ choices for $x$. Thus the trial has precisely $ab(q-1)^2$ pairs of first and second maps. For each pair the number of third maps is
$$
               q^{m(n-m)}\,|\mathrm{GL}_{n-m}(k)|.
$$
This follows by fixing bases adapted to the two flattening kernels, with a free map from a complement into the target kernel and an invertible map on the kernels. Take the order in dimension zero to be one.

Different trials might initially have identical target operators. Keep each distinct pair only once. Every genuine transporter determines those two operators by conjugating the fixed source pair. Conversely the tests of a trial require the full tensor equality, since the image equality exactly gives the existence of the last map. Therefore consistent trials describe disjoint sets of genuine transporters, even when the trial construction used guesses for a determinant multiplier. Sum the counts. There is no need to impose the guessed determinant product on the recovered maps. It served only to form a candidate pair of operators.

## 4. Listing and the exceptional cost

The index $ab$ depends only on the pivot and nonzero patterns of the source. Test the source against itself with the identity intertwiners. Equations (1) then have right-hand sides one, so every one of the $ab$ normalized solutions gives actual automorphisms. Thus if $ab>1$ the source admits a nonscalar automorphism. When $ab=1$, equations in the lattice basis directly give $x,y$. Recover nonzero lifts from the linear equations over $k$
$$
                 \alpha^q=x\alpha,\qquad \beta^q=y\beta .
$$
These have one-dimensional solution spaces by existence and the fixed field of Frobenius. Enumerate their nonzero solutions. If $ab$ is polynomially bounded, one may likewise find the roots in $\mu_M$ of the two successive power equations by polynomial factoring over $K$ and filtering. For repeated factors use gcds with the derivative and inverse Frobenius for zero derivative. With injective third flattening the remaining map is unique and obtained by linear algebra. Verify each resulting triple.

For the polynomial-workspace listing guarantee, use the preceding fast algorithm when $ab=1$ and the flattening is injective. Otherwise invoke [deterministic completion, §4](../TensorSpaceAndWidth/LowSpaceSearch.md). Its ordinary tensor scan is exact in polynomial space and costs at most $q^{n+O_q(\sqrt n)}$ before the last stage. The latter has negligible unconditional mean including the event that it is reached. The chance of a noninjective third flattening is at most $q^{n-n^2}$, and the chance of a nonscalar automorphism is $q^{-\Omega(n^2)}$ by the [stabilizer estimate, §2](../ExactAverageTensorSearch/ExactAverage.md). Thus even after taking the maximum over presentations and targets the contribution of these fallback scans is negligible. In particular, charging zero comparison cost on declined inputs, with the cited intrinsic operators the expectation of the remaining cost including the test is at most $p^n\operatorname{poly}_q(n)$. This is an unconditional expectation with the acceptance indicator inside it. No bound on a conditional expectation for a rare class is inferred. $\square$
