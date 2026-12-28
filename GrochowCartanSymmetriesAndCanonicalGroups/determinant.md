# Determinant search, algebra splitting and the limits of root extraction

## The distinction in the question

[Grochow's CCC Question VII.2](https://sites.math.washington.edu/~billey/classes/lie/bulletins/grochow.2012.pdf#page=10) mentions both identity testing and root-finding. [The arXiv question 6.3](https://arxiv.org/pdf/1112.2012#page=10) mentions identity testing. The distinction matters even if the determinant test is strengthened to return a witness.

Fix an algebraically closed field $k$ of characteristic zero. Use exact arithmetic, equality, and fixed constants. A search oracle may return **any** correct witness and a reduction must work for every permitted choice. Answers are field elements, not descriptions of algebraic extensions or bits of a chosen encoding. Decision, black-box evaluation and univariate root extraction are different operations. A black box represents a polynomial of known degree bound. For oracle reductions the reduction must implement the black boxes it submits by its permitted operations, with the indicated polynomial promise. Standard arithmetic-circuit queries suffice throughout.

**Theorem 1.** In this model the following statements hold.

* General univariate root-finding does not reduce to determinant equivalence search by any algorithm of bounded cost at fixed input size, even with PIT. Already $Z^3-t$ is impossible. The same holds for every odd prime in place of three.
* Determinant equivalence search includes square-root extraction. In the other direction PIT and square roots alone cannot implement determinant search, even for the reduced norms of degree-three central simple algebras.
* Under deterministic polynomial-time arithmetic oracle reductions, black-box determinant equivalence search with negative answers is equivalent to the combination of PIT, square-root extraction and finding a matrix realization of a promised full matrix algebra from its structure constants.

Thus the two root operations on either side of determinant search are genuinely different. For the upper comparison with unrestricted univariate factoring, a matrix realization can be found by splitting a regular semisimple element as explained below. With PIT available these inclusions are strict. This answers the root-hardness alternative negatively under the stated oracle convention, without assuming that arbitrary witnesses encode roots by a distinguished convention.

Randomized equivalences involving determinant and full matrix algebra isomorphism are known. See [Murthy, Nair and Saha](https://arxiv.org/abs/2006.08272) and the references there. The issues here are deterministic reductions with the auxiliary oracles specified, and impossibility for arbitrary choices of search witnesses.

## 1. Determinant search from a square root and algebra splitting

Let the side be $n\ge2$ and put $m=n^2$. Start with the linear problem. Reject failure of nonzero homogeneity of degree $n$ by PIT. Compute the subspace
$$
 \mathfrak g=\{A: \ \sum_{i,j} A_{ij}x_j\partial_i f=0\}.
$$
For completeness, maintain a linear solution space, initially all matrices. Test a basis by PIT. A failing basis vector gives a nonzero polynomial of bounded degree. Specialize one coordinate at a time among degree plus one distinct constants, preserving nonvanishing by PIT. The resulting evaluation gives a new independent equation. At most $m^2$ iterations suffice. Derivatives are available by interpolation on lines.

For the determinant the infinitesimal stabilizer is the direct sum of left and right trace-zero multiplications. Here is an elementary verification. At every invertible $X$ a stabilizing linear operator $A$ satisfies $\operatorname{tr}(X^{-1}A(X))=0$. Equivalently it preserves the determinant infinitesimally on all matrices. At rank $n-1$ with right and left null vectors $v,u$ this gives $u^t A(X)v=0$ by the adjugate derivative. Rank $n-1$ is dense in the space with those fixed null vectors. Apply the resulting linear identity at a matrix unit $E_{ij}$. It says $A(E_{ij})$ is supported on row $i$ and column $j$. Applying the same identity at $(e_i+e_l)e_j^t$ shows that the off-column entries in row $i$ depend only on $j$ and the output column, and likewise for the other direction. Subtract left and right off-diagonal multiplications. The remaining coefficients $A(E_{ij})=c_{ij}E_{ij}$ have vanishing rectangular differences by testing $(e_i+e_l)(e_j+e_h)^t$. Thus $c_{ij}=a_i+b_j$. The trace sum must vanish and opposite scalar shifts make both traces zero. Conversely these operations preserve the determinant infinitesimally.

Compute the centroid, the endomorphisms of $\mathfrak g$ commuting with every adjoint matrix. On a positive input it consists of independent scalars on the two simple summands, since each adjoint summand is simple with a different annihilator. Require dimension two and split a nonscalar centroid element by its quadratic minimal polynomial, checking two distinct roots. Take one eigenspace and generate its unital associative algebra $A$ in $\operatorname{End}(k^m)$ by successive linear spans. On positive inputs this is a copy of $M_n$ acting regularly on itself. Before any promised call require dimension $n^2$ and that
$$
 A\otimes A^{\rm op}\longrightarrow \operatorname{End}_k(A),
 \qquad a\otimes b\longmapsto (z\mapsto azb)
$$
be an isomorphism. It is so on matrix units for $M_n$. Conversely the condition forces simplicity since every two-sided ideal is invariant under all linear maps. Over $k$ this gives the promised full matrix algebra by the structure theorem for simple algebras.

Use a matrix realization to obtain matrix units $e_{ij}$ inside $A$. A basis $v_j$ of $e_{11}k^m$ yields a basis $e_{i1}v_j$ of the whole space. Identify it with the ordinary matrix units by an isomorphism $B$. On positive inputs $f(B^{-1}X)$ is invariant infinitesimally under the left action of $\mathfrak{sl}_n$, since in either detected associative factor its original Lie ideal is the commutator space. Elementary unipotent orbits therefore have constant value by differentiation in characteristic zero. These elementary matrices generate $\mathrm{SL}_n$, transitive on invertible matrices of given determinant. By homogeneity and density this polynomial is $c\det X$, where $c=f(B^{-1}I)$. Require $c\ne0$, multiply the first row by $c$, and verify the resulting answer by PIT. This final check covers every negative trial.

For affine equivalence the degree-$n$ part gives the linear problem after rejecting higher terms. The next homogeneous part must be the derivative of the top part in the translation direction. Solve its linear equations by the same evaluation method and verify the shift by PIT. Uniqueness follows from the linear independence of the cofactors. Use direct coefficient extraction for side one.

With unrestricted univariate roots and PIT the promised splitting oracle can itself be implemented. The characteristic polynomial of left multiplication is the $n$-th power of the desired degree-$n$ polynomial. Compute the latter by Newton identities using traces of powers divided by $n$. Its discriminant is nonzero as a polynomial on the algebra, as witnessed by a diagonal matrix with distinct entries. Find a nonzero evaluation by PIT and specialization, extract a root and take the corresponding eigenspace for **right** multiplication. This left ideal has dimension $n$ and left multiplication gives a faithful representation, hence a matrix realization.

## 2. The reverse reductions

**PIT.** For $p$ in $r$ variables of degree at most $D$, take $n\ge\max(4,r+1,D+1)$ and $z=X_{1n}$. Test
$$
 \det X+z^n p(X_{11}/z,\ldots,X_{1r}/z).
$$
Use zero for the second term at $z=0$. If $p\ne0$, choose a first row with the added term nonzero and other rows zero. There the total value is nonzero but its Hessian is singular, since every second derivative of the determinant vanishes at rank one and the added term uses only the first row. At any nonzero value of the determinant its Hessian is nonsingular by transport from the identity, where the pairing is $\operatorname{tr}(U)\operatorname{tr}(V)-\operatorname{tr}(UV)$. The latter has zero kernel since $U=\operatorname{tr}(U)I$ forces $U=0$. This excludes even affine equivalence. The zero input gives the determinant.

**A square root.** For $a\ne0$ submit $uv-x^2+a y^2$. This is a determinant of size two over the closure. Under the convention $f=\det_2\circ L$ the determinant of the Hessian gives $(\det L)^2=4a$, using the linear part for affine answers. Return $\det L/2$.

**A full matrix algebra.** Let $A$ be a promised copy of $M_n$ given by structure constants. Compute the reduced norm polynomial by the Newton identities of Section 1, using the constant coefficient with the appropriate sign. Apply the search oracle to it. The returned linear part $L$ is invertible and satisfies $\det L(x)=\operatorname{Nrd}_A(x)$.

Now $J(x)=L(1)^{-1}L(x)$ is an algebra isomorphism or anti-isomorphism. To see this identify $A$ temporarily with a matrix algebra. An invertible determinant preserver preserves ranks by the order of vanishing at a matrix, which is $n$ minus its rank by reducing to diagonal rank form. A linear space of rank-at-most-one matrices must have common left or common right line, since two rank-one matrices with both lines different sum to rank two. Thus the maximal such spaces are the two rulings, and intersection dimensions force preservation of the rulings or their interchange. After a possible transpose the images of $E_{ij}$ have form $c_{ij}u_i v_j^t$ for two bases. The coefficients are nonzero and their rectangular minors vanish by the rank-one test on the all-ones matrix. They can be absorbed in the bases. The map has form $X\mapsto UXV$ after a possible transpose. Normalizing at one proves the assertion. Check multiplication on a basis, transposing the output if necessary. This argument also gives a matrix realization over **any** field of characteristic zero containing the returned entries, by checking after scalar extension.

## 3. Why nonlinear algebra splitting really is needed

Let $s,t$ be indeterminates, $F=k(s,t)$, and fix a primitive cube root $\zeta$. Take the cyclic algebra with basis $u^i v^j$ for $0\le i,j<3$ and relations
$$
 u^3=s,\qquad v^3=t,\qquad vu=\zeta uv.
$$
Over the algebraic closure it is $M_3$ by the diagonal and cyclic shift matrices scaled by roots of $s,t$, choosing the shift direction for the displayed commutation law. It is division over $F$. Use the rank-two monomial valuation on $F$ with values of $s,t$ the two basis vectors in lexicographic order. Give $u,v$ one third of those values. The terms of a nonzero basis expansion have distinct values modulo the integral lattice. The unique lowest product term of two expansions cannot cancel, so there are no zero divisors. Finite dimension gives division.

If a finite extension $E/F$ splits this algebra then $3\mid[E:F]$, since the module $E^3$ over the division algebra has $F$-dimension divisible by nine. An arbitrary tower of square roots cannot do this. By Section 2 a determinant transporter of the reduced norm would split the algebra.

For the field-algorithm lower bound, run formally over $k(s,t)$ with square roots in its algebraic closure. PIT supplies only bits. A bounded successful run would produce a transporter over a finite extension of two-power degree. To justify the generic argument for every $k$, including the algebraic numbers, take the finite set of registers and exclude zeros of tested nonzero expressions, denominators and nonzero residuals of any failed output. These values belong to a finitely generated $k$-algebra inside a field, localized at finitely many nonzero elements. It has a $k$-point by the weak Nullstellensatz. Keep $st\ne0$, so the specialized norm is always a positive instance. All answers and equality branches persist, giving a contradiction if the run failed. PIT queries on arithmetic circuits are preserved by retaining one nonzero coefficient for each negative answer and the coefficient identities for positive answers. More generally a promised bounded-degree black box can be evaluated on a finite interpolation grid in this argument. Its cost here is immaterial. The oracle query is then a fixed polynomial in the generic register field. For queries specified by branching field programs, the polynomial promise on all points is a first-order condition over algebraically closed fields and also persists generically by elimination. Throughout, the evaluation instructions must define a polynomial without leaking additional search-oracle information into its coefficients.

## 4. A component bound on algebraic information from any transporter

Let $F$ be the current field of a formal run containing $k$, and consider an algebraic search problem whose nonempty answer variety over $\overline F$ has at most two irreducible components, with equations over $F$. An adversary can supply an answer in an extension $F_1/F$ such that
$$
 F_1/F_0\text{ is regular},
 \qquad [F_0:F]\le2 .
$$
Here the first condition means that $F_0$ is algebraically closed in $F_1$ and the extension is separably generated. Indeed take the field of definition of a geometric component, of degree at most two by the orbit of that component under Galois. For an explicit descent use the unique reduced Gröbner basis of its closure in fixed coordinates. Its coefficients are fixed by the component stabilizer. Use the generic point of that geometrically integral component, keeping all required opens. Its function field has the asserted regularity. This is an existence argument, with no complexity cost charged to the adversary.

For determinant search this hypothesis follows from the two rulings in Section 2. Each family comes from pairs $(U,V)$ with $\det U\det V=1$, an irreducible parameter space since it is isomorphic as a variety to $\mathrm{GL}_n\times\mathrm{SL}_n$. Any transporter is a translate of the stabilizer. The affine version has no extra translation freedom since the determinant has independent first derivatives. Empty answers add no field elements. The same bound applies if the oracle returns a change in the reverse direction.

Start now at $F=k(t)$ and let $l$ be any odd prime. The polynomial $Z^l-t$ is irreducible by Eisenstein. It stays irreducible at every query of the adversary. Its splitting field has cyclic degree $l$ since the constants contain the roots of unity. A degree at most two step leaves that degree unchanged, and regular extensions are linearly disjoint from finite separable extensions. Thus no final register can be a root.

As in Section 3, specialize the finite run to $k$, retaining $t\ne0$ and the nonzero residual of the alleged root. For a negative determinant-oracle answer, nonexistence over the algebraic closure of the current field persists on a nonempty open. Indeed include a reciprocal variable for the determinant of the change of basis and use an ideal certificate for one in the inconsistent equations. Membership of one descends by linear algebra, and one need only retain the finitely many denominators of the certificate. For a positive answer retain the equations and the nonzero determinant. One may reuse replies to repeated queries and keep a nonzero coefficient difference for distinct polynomial queries of the same format. A capped nonterminating branch specializes in the same way. This proves the theorem.

The argument concerns bounded arithmetic reductions with arbitrary valid oracle outputs. It gives neither a bit-complexity separation nor a restriction on oracles programmed to encode additional algebraic data by a special tie rule. It explains how search can split an algebra whose splitting degrees are divisible by three while failing to return a prescribed cube root. A splitting field chosen by the oracle can be a regular function field.
