# Recovering the product of three determinants from alternating restrictions

Let $k=\mathbb F_q$ be explicitly presented, with no restriction on characteristic. Write $T$ for a trilinear form on three ordered spaces $X_i$ and use the convention
$$
 T'(g_1 x,g_2 y,g_3 z)=T(x,y,z).
$$
Put $X=\bigoplus_i X_i$, $G=\bigoplus_i g_i$ and $Z=\det G$. Our goal is to test for a comparison with given $Z$ by one ordinary three-tensor comparison over the same field. On cubes of side $n$ coprime to $q-1$ the test $Z=1$ is equivalent to three determinant-one restrictions. The unique $n$-th roots of the inverse determinants have product one, so one may multiply the three maps by these roots. This includes prime sides not dividing $q-1$. See [From three determinants to one product](../TensorDeterminantsOnCubes/Products.md) for the role of this test.

**Results.** We give a deterministic polynomial-time many-one reduction when the formal rank tests below succeed. One test uses an odd-dimensional alternating pencil of generic corank one, with no square-root ambiguity. Another uses an alternating pencil on a subspace with a determinant correction on the quotient. The tests can work when every contraction in every mode is singular even geometrically. Section 4 gives such raw prime cubes with scalar pair adjoints over every extension. The unrestricted reduction in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) remains open.

## 1. Two polynomial identities

Let $\Omega_T$ be the alternating three-form on $X$ obtained by putting $T$ on the ordered triple of distinct summands, extending by alternation and putting zero on repeated summands. There is no division by a factorial. Thus $G^*\Omega_{T'}=\Omega_T$. Set $A_T(v)=\Omega_T(v,-,-)$.

**Odd case.** Suppose $\dim X=2m+1$. In the concatenated bases let $b_i(v)$ be $(-1)^{i-1}$ times the Pfaffian after deleting row and column $i$ from $A_T(v)$. There is a homogeneous polynomial $P_T$ of degree $m-1$ with
$$
 b(v)=P_T(v)v,\qquad P_{T'}(Gv)=Z^{-1}P_T(v). \tag{1}
$$
Indeed for any alternating matrix $A$ of this size,
$$
 A b(A)=0,\qquad b(H^t A H)=\det(H)H^{-1}b(A)
$$
for invertible $H$, writing $b(A)$ for the same minor vector. In characteristic zero these follow by identifying the divided $m$-th exterior power of the two-form with contraction of the coordinate volume form by $b(A)$. They are integral polynomial identities using the adjugate on the right, hence hold also in small characteristic. Since $A_T(v)v=0$, over the rational function field either $b=0$ or the radical is the line through $v$. Thus $b_i v_j=b_j v_i$ identically. Coprimality of distinct coordinate variables gives a common polynomial quotient. This proves (1).

Choose a polynomial-time intrinsic subspace $Q\subset X$ carried to its counterpart by every comparison. Use (1) if $P_T|_Q$ is formally nonzero. For $Q\ne0$ this is equivalent to some principal minor of order $2m$ being formally nonzero on $Q$.

**Even restriction.** Suppose a polynomial-time intrinsic subspace $W\subset X$ has dimension $2m$ and $\Omega_T|_{W^3}=0$. Put $Q=X/W$. In a fixed basis on $W$ form
$$
 A_T^W(v)=\Omega_T(\tilde v,-,-)|_{W\times W},\qquad
 P_T(v)=\operatorname{Pf} A_T^W(v).
$$
Here $\tilde v$ is any lift of $v\in Q$. For induced maps $G_W,B$ on $W,Q$, respectively, Pfaffian congruence gives
$$
 P_{T'}(Bv)=(\det G_W)^{-1}P_T(v). \tag{2}
$$
Require $P_T$ formally nonzero. It also suffices to work on any intrinsic subspace of $X/W$ where this polynomial remains nonzero. The determinant on the full quotient must also be accounted for.

In (1) write $B$ for $G|_Q$. In either case the identity on the parameter space has the form $P_{T'}(Bv)=\delta^{-1}P_T(v)$ where $\delta$ is the desired determinant in (1) or the determinant of the large subspace in (2).

## 2. One ordinary comparison

**Theorem 1.** For a fixed bound on $\dim Q$ in either case, and on the full quotient dimension in (2), the product test reduces deterministically in polynomial time to one ordinary comparison.

Indeed compute the coefficients of both polynomials by alternating elimination over a fixed-variable polynomial ring. After eliminating any nonsingular principal submatrix, each remaining entry is up to sign the Pfaffian after adding two indices divided by the Pfaffian on the eliminated indices. This follows by the same elimination on that minor. Store entries multiplied by the current Pfaffian and use exact polynomial division at each pivot. All degrees remain polynomial. In (1) divide a minor Pfaffian by the corresponding nonzero coordinate linear form.

Include all subspace and quotient maps in a named tensor system. If $P$ has degree $s$, force the action on $\operatorname{Sym}^s(Q^*)$ by the successive multiplications. They span, even in small characteristic, and all powers have polynomial dimension. Mark $P$ in this space tensored with the inverse of a line whose multiplier is $\delta$. This enforces exactly the displayed polynomial identity. Nonvanishing forces the correct multiplier. In (2) also take the top exterior map on $X/W$ by successive exterior multiplications. Multiply the two line multipliers with the target-to-source ratio of the determinants of the adapted frames in $X$. This gives $Z$. Impose its desired value by marked vectors. Apply the [named-system construction, Theorem 1(2)](../DeterminantCharacterReductions/Markers-v2.md) with zero weights once. No restriction has been placed on the comparison except the determinant prescription.

## 3. Many parameters with a small space of possible images

**Theorem 2.** Allow an unbounded parameter space in Theorem 1 under the following conditions.

1. Polynomial-time linear equations give a unital algebra $R$ on the source parameters and a linear space $S$ from source to target parameters. For every actual comparison one has $BR=S$. For instance take the endomorphisms and intertwiners of any intrinsically attached list of ordered operators on the parameter space.
2. In a supplied or computed basis of the source parameters, the coefficient matrices of the alternating pencil have bounded rank except for a bounded number of them.
3. Over any extension field, $\dim Rv$ is bounded by a fixed constant for each vector $v$. It suffices instead to check this bound at the particular point selected below.

In (2) allow full quotient dimension $O(\log N)$ for dense input length $N$, so that its exterior powers still have polynomial cost. All bounds here have fixed constants. The conclusion is again one ordinary comparison.

**Proof.** Select one point $v$ over an explicit extension $K/k$ where $P_T(v)\ne0$. For this use the determinant in (2), or the list of principal minors from (1), testing one at a time. Take $|K|$ larger than the matrix dimension plus one. If needed use an extension of minimal such degree, of polynomial cardinality, obtainable even by enumerating monic polynomials and trial factors. Specialize the bounded number of exceptional variables on a grid longer than the degree. For the remaining matrix use [Matoya, Theorem 1.1, revision 2](https://hexagonmath.org/pdf/2612.13433v2) on identity testing of affine determinants with bounded coefficient ranks. Only the single-determinant case is needed. If some test succeeds in finding a nonzero polynomial, successively fix the remaining coordinates by the same grid and identity test. Substitution changes just the constant matrix. Thus this selection is deterministic and polynomial, including for a formally nonzero polynomial vanishing on every ground-field point.

Use the subspaces $R_K v$ and $S_K v$, where the subscripts indicate scalar extension. Every comparison maps the first onto the second, and the first contains $v$. Unequal dimensions rule out comparison. Hence we can restrict the polynomial identity to this pair of spaces and apply the construction of Section 2 over $K$. In (1) a target coordinate for division can be chosen separately. The use of one point with nonzero polynomial value is essential, since the whole small restriction could otherwise vanish.

Keep the actual comparison over $k$. Pin $K$ by a basis and require scalar extension of maps by the arrows $x\mapsto x\otimes e_i$ for a basis $(e_i)$ of $K$. All operations over $K$ are linear or multilinear data over $k$ after restriction of scalars. In particular the multiplier for $\delta$ is forced to be the extension of a ground-field multiplier by including a based $k$-line into the $K$-line. This is valid because every actual comparison has its determinant in $k$. This proves Theorem 2.

The dimension constraint on the quotient in (2) can be removed when $Q=X/W$ and $\dim R e_i=O(\log N)$ on a chosen basis $(e_i)$ of $Q$. Use the flag given by successive sums of $R e_i$ and, on the target, successive sums of $S e_i$ using those same source vectors. Although these flags need not be chosen canonically, $BR=S$ carries every source step onto the corresponding target step for every comparison. The source flag exhausts $Q$ since $R$ contains the identity. Each jump has dimension at most $\dim R e_i$. Reject any mismatch, mark the induced maps on successive quotients and use exterior powers there. Multiplication with the adapted basis corrections gives $\det B$ in polynomial size. In particular no quotient bound is needed under the uniform version of condition 3.

## 4. Prime cubes with only singular contractions

Here is an unmarked family for (2). For $d\ge4$ let $n=4d+3$, in particular allowing primes in that progression. On three copies of $V=k^3\oplus H$ with $H=(k^2\otimes k^2)^{\oplus d}$ form an alternating $T$ by
$$
 T=e_1^*\wedge e_2^*\wedge e_3^*
      +\sum_{i=1}^3 e_i^*\wedge A_i .
$$
The $A_i$ are alternating two-forms on $H$ repeating the same block $d$ times. On one block take
$$
 A_1=J\otimes I_2,\quad A_2=J\otimes D,\quad A_3=J\otimes C,\qquad
 J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\quad
 D=\begin{pmatrix}0&0\\0&1\end{pmatrix},\quad
 C=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
$$
Allow three independent arbitrary basis changes. All contractions are singular since before the changes the contracting vector itself is in the radical. On the other hand $T$ is concise. Indeed the restriction to two $H$ arguments first detects every nonzero label part by independence of the $A_i$, and $A_1$ detects every nonzero vector of $H$.

The pair adjoints are scalar even geometrically. A movable operator preserves $H$ because it cannot increase contraction rank. Indeed vectors in $H$ have rank at most six while a nonzero label part gives rank at least $2d$ on $H$ alone. On the quotient its action is scalar by testing the three-dimensional volume form on the label representatives. An operator movable for that form preserves each line by evaluating twice on the same vector. Testing a label and two $H$ arguments, using $A_1$, now gives the same scalar on $H$. Testing two labels and one $H$ argument kills any shifts into $H$, again by $A_1$. A pair of operators movable into each other must coincide by moving each to the third slot using alternation and applying conciseness.

Let $W$ be the sum of the three copies of $H$ inside $X$. We have $\Omega_T|_{W^3}=0$ and quotient dimension nine. Choose parameter $(e_1,e_2,e_3)$ in the three quotient spaces. In the three $H$ blocks the upper off-diagonal matrices of the resulting alternating form are $A_3,A_2,A_1$ in order $(12),(13),(23)$. This follows by the two signs from alternation in forming $\Omega_T$ and alternation of $T$ itself. Since each $A_i$ is skew the lower blocks are the corresponding same matrices. After removing the common invertible factor $J$, a kernel vector satisfies
$$
 C y+D z=0,\qquad C x+z=0,\qquad D x+y=0 .
$$
Thus $(CD+DC)x=0$, and $CD+DC=C$ is invertible even in characteristic two. This proves the formal nonvanishing in (2).

For completeness the large subspaces can be recovered in deterministic polynomial time in arbitrary bases. In each mode the geometric rank-at-most-six locus is exactly a linear subspace of codimension three. Scan basis vectors, keeping a list independent modulo this subspace. To process $x$, ask if $x-\sum t_i v_i$ has rank at most six for the retained vectors $v_i$. The equations are the order-seven minors in at most three variables of degree at most seven. If no solution exists retain $x$. Otherwise the solution is unique even geometrically, by the independence invariant. It is rational by Frobenius, and gives a vector of the desired subspace. The vectors so obtained span it by triangular elimination.

These fixed-variable systems need no factorization. Reduce their linear span to constantly many equations. Gröbner elimination in a fixed number of variables at fixed input degree has bounded arithmetic cost independent of the field. For example with a degree order each new nonzero reduced remainder at most doubles the current degree bound and strictly enlarges the leading monomial ideal. The finitely branching tree of such leading monomial sequences has bounded height by the ascending chain condition. Test for the unit ideal. For a unique geometric solution the quotient is finite dimensional with a bounded monomial basis. Each coordinate multiplication has just one geometric eigenvalue, namely that coordinate. Its characteristic polynomial is a pure power of a linear polynomial. Recover the root by dividing out the characteristic power in the multiplicity, taking inverse Frobenius on coefficients and then using the next-to-leading coefficient. This proves the recovery claim.

More generally these same tests work whenever the geometric rank-at-most-six loci are linear of codimension three, their sum satisfies the vanishing condition and the nine-parameter pencil passes the Pfaffian test. The explicit examples show why individual singular contractions alone do not prevent determinant recovery on prime cubes. They do not give the missing nonvanishing or intrinsic-subspace argument for arbitrary prime cubes.
