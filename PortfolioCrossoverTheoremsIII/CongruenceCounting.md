# Exact deterministic simultaneous congruence over odd finite fields

**Theorem.** Given arbitrary square matrix tuples \(A_1,\ldots,A_t\) and \(B_1,\ldots,B_t\) over an explicitly presented finite field \(k=\mathbb F_q\) of odd characteristic, one can decide simultaneous congruence and count the congruences in deterministic polynomial bit time. For any given \(\delta\in k^\times\), one can also count exactly the matrices \(Q\) satisfying
\[
 Q^{\mathsf T} B_i Q=A_i\quad(1\le i\le t),\qquad \det Q=\delta .
\tag{1}
\]
The tuple length and matrix side vary. There are no symmetry, nonsingularity, shared-radical, or fixed-field assumptions. The algorithm uses no polynomial factoring, discrete logarithms, explicit splitting of a simple matrix algebra, or square-root extraction. The theorem concerns decision and counts.

The proof uses the adjoint algebra of the doubled tuple. Its semisimple quotient provides the isometry obstruction and all determinant data. An invertible skew-adjoint element over a rational function field recovers the discriminant needed for even orthogonal group orders without finding a matrix-algebra splitting. [Ivanyos–Qiao, constructive isometry by algebras with involution](https://arxiv.org/abs/1708.03495) · [Brooksbank–Wilson, isometry groups of Hermitian maps](https://doi.org/10.1090/S0002-9947-2011-05388-2)

## 1. Pass to the adjoint algebra

Consider the strict diagram with two vertices for the original vector space and its dual. The arrows are \(A_i,A_i^{\mathsf T}\) from the original space to the dual. Do the same for the target tuple. Ordinary strict isomorphism can be tested constructively in polynomial bit time by simultaneous matrix conjugacy. If there is no strict isomorphism, there is no congruence. Otherwise let \(g=(P_0,Q_0)\) be one. The defining strict equations are \(P_0 A_i=B_iQ_0\) and \(P_0 A_i^{\mathsf T}=B_i^{\mathsf T}Q_0\).

Taking \((P,Q)^*=(Q^{\mathsf T},P^{\mathsf T})\) reverses strict maps and their compositions. In particular it induces an anti-involution on the strict source endomorphism algebra \(E\). Let \(h=g^*g\in E^\times\), a self-adjoint unit. Every strict isomorphism is \(g u\) for a unique \(u\in E^\times\). It gives a congruence exactly when
\[
 u^* h u=1 ,
\tag{2}
\]
because the condition \((gu)^*(gu)=1\) says that its codomain map is the inverse transpose of its domain map. For every solution \(u\), the matrix \(Q\) is its domain action followed by \(Q_0\). The pair giving a congruence is uniquely determined by \(Q\). In particular its determinant is the determinant of the domain action of \(u\) multiplied by \(\det Q_0\).

Compute the radical \(J\) of \(E\), its semisimple quotient \(S\) and the induced involution. The radical is intrinsic and \(*\)-stable. Every residue unit satisfying (2) lifts to an actual solution. Indeed lift it to a unit and, if the residual error is a self-adjoint \(e\in J^a\), multiply the lift on the right by \(1-e/2\). The new error vanishes modulo \(J^{a+1}\) because all quadratic terms belong to \(J^{2a}\subset J^{a+1}\). Nilpotence finishes. The same argument with \(h=1\) shows that \(U(E,*)\to U(S,*)\) is onto. The kernel has order \(q^{\dim_k J^-}\), where \(J^-=\{x\in J:x^*=-x\}\). In fact the Cayley map \(x\mapsto(1-x)(1+x)^{-1}\) bijects \(J^-\) with the unitary elements in \(1+J\), with inverse \(u\mapsto(1-u)(1+u)^{-1}\). The needed denominators are units because 2 is invertible and \(J\) is nilpotent. This kernel acts with determinant one at both vertices.

Use the center computations of [StrictDiagramCounting.md](StrictDiagramCounting.md) on the source diagram. They give, for every semisimple factor \(M_r(K)\), its size \(r\), its center-field degree over \(k\), and the multiplicity \(m\) of its natural simple module in the associated graded of the original domain space. These data are grouped by equal profiles without splitting into individual fields. The domain determinant of a residue unit with factor reduced determinants \(z_i\in K_i^\times\) is
\[
 \prod_i N_{K_i/k}(z_i)^{m_i}.
\tag{3}
\]
This expression comes from the successive quotients of the radical filtration, and applies to all solutions of (2), whether or not they are unitary for the original \(h=1\).

## 2. Compute reduced characteristic polynomials without splitting

On a simple factor \(M_r(K)\), left multiplication by \(x\) on its regular space has characteristic polynomial equal to the \(r\)-th power of the ordinary characteristic polynomial in \(M_r(K)\). This follows by grouping the entries into columns after any matrix realization. Consequently we compute the reduced characteristic polynomial by obtaining the characteristic polynomial of regular left multiplication on the canonical center-character space, and recovering its monic \(r\)-th root. This procedure works over all equally sized factors simultaneously, using linear algebra over a direct factor of the center.

For completeness, write \(r=p^a r'\) with \(p=\operatorname{char} k\) and \(p\nmid r'\). Undo the \(p^a\)-power by taking exponents down by \(p^a\) and applying inverse Frobenius to coefficients. Then recover the coefficients of the monic \(r'\)-th root one at a time, starting from its leading term. At each step the next unknown occurs with coefficient \(r'\), so the recovery is unique and uses ordinary ring arithmetic. This works also for an element \(x(T)\) with polynomial coordinates in a parameter \(T\). Its reduced characteristic polynomial is polynomial in \(T\), so in the first step one also divides the exponents of \(T\) by \(p^a\) and applies inverse Frobenius to scalar coefficients. In particular we can compute reduced determinants and their polynomial leading coefficients, including when \(p\mid r\). No arbitrary root of a scalar field element is chosen.

## 3. The congruence obstruction and the determinant coset

The involution permutes the simple factors in orbits of sizes one and two. Write \(K_0\) for the fixed center field of one such orbit and \(d=[K_0:k]\). The classical forms and finite-field classification give the following exact contributions. All reduced determinants below are computed by Section 2. To test a square in a field of size \(q^d\), raise its nonzero value to the power \((q^d-1)/2\) and compare with 1. The section describes the determinant effect of \(u\) before multiplying by \(\det Q_0\).

**Paired factors.** There are two copies of a simple matrix algebra over isomorphic copies of \(K_0\), exchanged by the involution. Equation (2) allows an arbitrary unit on either factor and forces the other one. The two reduced determinants of \(h\) are identified by the induced center isomorphism. Write \(b_h\in K_0^\times\) for their common value, and let the two domain multiplicities be \(m_1,m_2\). The possible determinant contributions form
\[
 N_{K_0/k}(b_h)^{-\min(m_1,m_2)}\,(k^\times)^{|m_1-m_2|}.
\]
Indeed the two base norms of the determinants of \(u\) multiply to \(N(b_h)^{-1}\), and either norm is free. The unitary group on the pair is \(\mathrm{GL}_r(K_0)\).

**Unitary factors.** A single simple factor has center \(K/K_0\) quadratic, with the nontrivial center involution. The involution is adjoint to a nondegenerate Hermitian form. Its \(h\)-twist is another nondegenerate Hermitian form, so (2) always has a solution on this factor. If \(b_h=\det_K h\in K_0\), the determinant of \(u\) has norm \(b_h^{-1}\) to \(K_0\). Thus its contribution in (3) is the single value \(N_{K_0/k}(b_h)^{-m}\). The unitary group on the factor is the full finite unitary group in dimension \(r\) for \(|K_0|=q^d\).

**Symplectic factors.** Here \(K=K_0\), and the involution is adjoint to a nondegenerate alternating matrix \(J_0\) over \(K\) in an abstract matrix realization. Then \(J_0h\) is alternating and nonsingular, so the twist is always isometric. To compute the determinant of any correcting unit, the monic polynomial
\[
 P_h(X)=\operatorname{pf}\big(J_0(XI-h)\big)/\operatorname{pf}(J_0)
\]
squares to the reduced characteristic polynomial of \(h\). It is monic of degree \(r/2\) and can be computed by coefficient recursion since 2 is invertible. Setting \(a=r/2\), its constant term yields
\(\operatorname{pf}(J_0h)/\operatorname{pf}(J_0)=(-1)^a P_h(0)\).
The identity for the Pfaffian under congruence and (2) now give the single value
\[
 \det_K u=\big((-1)^a P_h(0)\big)^{-1}.
\]
Its contribution to (3) is the norm of this value raised to \(m\). The relevant group is \(\mathrm{Sp}_{r}(K)\).

**Orthogonal factors.** The involution is adjoint to a nonsingular symmetric form over \(K=K_0\). The twist by \(h\) is isometric exactly when \(b_h=\det_K h\) is square, by finite-field classification by dimension and discriminant. If any such test fails, there is no congruence. Otherwise the possible reduced determinants of \(u\) are precisely the two roots of \(z^2=b_h^{-1}\). This follows from taking determinants of (2) and from the existence of a reflection of determinant \(-1\) in a nondegenerate symmetric form. There are three cases for the domain determinant:
- If \(m\) is even, the contribution is \(N_{K/k}(b_h)^{-m/2}\).
- If \(m\) is odd and \(d\) is even, \((q^d-1)/(q-1)\) is even. The contribution is \(b_h^{-m(q^d-1)/(2(q-1))}\), an element of \(k\) since it equals the norm of either root raised to \(m\).
- If \(m,d\) are both odd, the two possible values have square \(N_{K/k}(b_h)^{-m}\). Keep this square as data. Either sign can be realized.

All factors are independent. Multiply the fixed contributions, including the paired-factor coset offsets, to get \(c\in k^\times\). Each paired factor contributes a power image, and the orthogonal factors in the last case collectively contribute a variable \(z\) satisfying \(z^2=b_0\), where \(b_0\) is the product of their stored squares. This describes exactly the two possible signs if at least one such factor occurs. Thus feasibility of a specified \(\det Q\) is a system of monomial equations over \(k^\times\). The determinant equation divides its target by \(c\det Q_0\); it has the paired-factor powers and the optional variable \(z\) with its square equation. Integer Smith reduction and cyclic power tests decide feasibility in polynomial time without extracting roots. The determinant image of the actual stabilizer is generated by the power images with exponents \(|m_1-m_2|\) and, when the last orthogonal case occurs, by \(-1\). This also follows by setting \(h=1\). Its order is \((q-1)/g\), where \(g\) is the gcd of \(q-1\), those exponents, and \((q-1)/2\) if the sign occurs.

## 4. Count the even orthogonal group order without splitting

For the group order in even orthogonal dimension \(r=2a\), the missing datum is the square class of the determinant of the symmetric form defining the involution. Over its center field \(K\), choose temporarily an abstract matrix identification and let that form have matrix \(J_0\). The algorithm never constructs \(J_0\).

Work with the rational-function field \(K(T)\). We construct an invertible \(x\in S^-\otimes_K K(T)\) with polynomial coordinates. Start with \(x=0\). If \(x\) has matrix rank \(b<r\), then \(J_0x\) is skew-symmetric of rank \(b\), and \(r-b\ge2\) because \(b\) is even. In a basis where the nonzero alternating block is followed by its radical, some basis element \(y\) of the skew-adjoint subspace has \(J_0 y\) nonzero on a pair of radical coordinates. In fact \(y\mapsto J_0y\) identifies the entire skew-adjoint space with the space of all alternating matrices. Consider the \((b+2)\)-minor of the appropriate principal block of \(J_0(x+\lambda y)\). Its coefficient of \(\lambda^2\) is the nonzero determinant of the old alternating block times the determinant of that new \(2\)-by-\(2\) restriction. Any term joining the two new rows to old columns also forces more factors of \(\lambda\) to cover the new columns, so it does not affect this coefficient. This proves a rank increase for some \(\lambda\) among \(1,T,\ldots,T^r\), whose distinct values cannot all vanish in a nonzero polynomial of degree at most \(r\).

Implement this by trying all basis elements \(y\) and those \(r+1\) values and computing ranks of regular left multiplication. That rank is \(r\) times the actual matrix rank. Iterate at most \(r/2\) times. The constructed \(x\) has polynomial coordinates in \(T\) of degree at most \(r\) since each step only adds \(T^j\) times a constant basis vector. Symbolic rank uses fraction-free elimination, with bounded degrees from the matrix minors. On a product of center fields the same computation branches on the vanishing of coefficient polynomials, by zero-divisor splitting on scalar coefficients. It never needs an explicit primitive central idempotent or matrix realization.

Now \(\det J_0\,\det_K x(T)=\operatorname{pf}(J_0x(T))^2\). The leading coefficient of \(\det_K x(T)\), computed by Section 2, therefore has the square class of \(\det J_0\). This holds over the original finite field because the right side is the square of a polynomial with coefficients in \(K\) in the abstract matrix realization. Multiplying by \((-1)^a\) and testing its square class gives the split or nonsplit orthogonal group. The other classical group orders require only the field size and dimension.

## 5. Compute the type data over the unsplit center

Here are details ensuring that the factor-by-factor rules above give a polynomial algorithm rather than a prescription to find irreducible factors. Let \(Z\) be the center of \(S\) and put \(Z_0=Z^*\), an étale algebra obtained by linear equations. An involution orbit of factors corresponds to one field component \(K_0\) of \(Z_0\). Compute relative ranks from canonical character eigenspaces as in [StrictDiagramCounting.md](StrictDiagramCounting.md). Relative rank one for \(Z\) over \(Z_0\) identifies the center-fixed factors. Rank two covers a pair exchanged by the involution and a single unitary factor with quadratic center. Group \(Z_0\) by its field degrees using the Frobenius quotients. For known degree \(d\), the rank-two part is split exactly where the \(q^d\) Frobenius is identically the identity on its two-dimensional center algebra. Retain components testing this by the same quotient on basis elements of \(Z\), using relative dimensions over \(Z_0\). On center-fixed factors, the fixed subspace of the involution on \(M_r(K)\) has dimension \(r(r+1)/2\) in orthogonal type and \(r(r-1)/2\) in symplectic type, yielding the rest of the classification by ranks.

On exchanged factors the two profiles of domain multiplicities can be recovered as an unordered pair. Partition \(Z\) by its known multiplicity labels. The relative ranks of the labelled summands over \(Z_0\) record the two labels, with repetitions. Hence their minimum and difference are known on explicit direct summands of \(Z_0\). The reduced determinant of \(h\) is invariant under the induced center involution and belongs to this fixed center. On unitary factors it is there for the same reason. The symplectic square-root polynomial is computed by monic coefficient recursion over its center. On the even-degree orthogonal factors with odd domain multiplicity the unique local norm value in (3) already lies in \(k\) in every component. For a group of factors of degree \(d\), its product over the factors can be computed without selecting them by a norm from that part of \(Z_0\), but this norm would take the \(d\)-th power of each local value. Instead take the characteristic polynomial of multiplication by the local-value element on that part of \(Z_0\). It is the \(d\)-th power of the monic polynomial with one root per factor including repetitions. Recover the latter by the monic coefficient procedure of Section 2 and read its signed constant term. All other products in Section 3 are ordinary algebra norms from the indicated part of \(Z_0\), computed as determinants of multiplication. Thus none of the needed sums or products require individual factors.

Use the even orthogonal discriminant test to refine the group-order profiles by type. Each refined center factor specifies a classical group over a field of recorded size, with the standard order formulas. For clarity write \(Q=q^d\) for the fixed-center size. The group of an exchanged pair has order \(\prod_{j=0}^{r-1}(Q^r-Q^j)\), and the unitary factor has order \(Q^{r(r-1)/2}\prod_{j=1}^r(Q^j-(-1)^j)\). The symplectic group in dimension \(2a\) has order \(Q^{a^2}\prod_{j=1}^{a}(Q^{2j}-1)\). The odd orthogonal group has twice that order in dimension \(2a+1\). The even orthogonal group in dimension \(2a\) has order
\[
 2Q^{a(a-1)}(Q^a-\epsilon)\prod_{j=1}^{a-1}(Q^{2j}-1),
\]
where \(\epsilon=1\) for split and \(-1\) for nonsplit. Multiply their orders with their factor multiplicities and with the radical kernel order from Section 1 to obtain \(|U(E,*)|\). [Cameron, Notes on Classical Groups, chapters 4–6](https://webspace.maths.qmul.ac.uk/p.j.cameron/class_gps/)

If the congruence test succeeds, all congruences form a torsor under \(U(E,*)\). Therefore their total count is \(|U(E,*)|\); the count with each feasible individual determinant is \(|U(E,*)|\) divided by the order of its determinant image from Section 3. Infeasible counts are zero. Every required component refinement is obtained by linear tests, comparison of bounded integer labels, or zero-versus-unit splitting. All field degrees, matrix ranks, polynomial degrees and exponent bit lengths remain polynomial in the input length. This proves the theorem.

The adjoint-algebra reduction and the classical quotient structure are established. The new computation bypasses constructive semisimple splitting and scalar-root extraction by recovering reduced characteristic polynomials, square classes, and determinant cosets over explicit unsplit center algebras. The theorem is a written proof, with no claim of a deterministic algorithm to output an individual prescribed-determinant isometry.

