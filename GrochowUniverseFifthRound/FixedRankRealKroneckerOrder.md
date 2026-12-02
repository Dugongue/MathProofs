# The real directed Kronecker order at fixed normal rank

**Theorem.** Let \(X,Y\) be real \(m\times n\) pencils of the same normal rank \(r\). Let \(D_L\) and \(D_R\) be the decreases from \(X\) to \(Y\) in the sums of the left and right minimal indices. Let \(\Delta_r(X),\Delta_r(Y)\) be the homogeneous greatest common divisors of the nonzero \(r\)-minors, defined up to a nonzero scalar. Then \(Y\) belongs to the Euclidean real strict-equivalence closure of \(X\) if and only if the following conditions hold.

1. The usual complex Kronecker prefix inequalities hold.
2. The homogeneous quotient \(\Delta_r(Y)/\Delta_r(X)\), which exists by condition 1, factors over the real numbers into two homogeneous factors of degrees \(D_L,D_R\).

There is a deterministic polynomial bit-time test on rational input. In particular, if the quotient has a real projective root then condition 2 holds automatically. If the quotient has no real projective root then condition 2 holds exactly when both degrees are even.

**Shared-slice version.** Given pairs of lists of rational rectangular pencils of matching shapes and normal ranks within each pair, allow independent real strict equivalences and simultaneous slice changes by polynomial \(2\times2\) invertible matrices in one common fixed-dimensional semialgebraic parameter. Directed Euclidean containment is decidable in deterministic polynomial bit time. The eigenvalues may be nonreal, and either set of minimal indices can change.

The classical complex criterion and complex slice amalgamation are used below. The real factorization condition and its realization by real degenerations are additional. The previously written real pencil theorem with shared constrained parameters required matching minimal indices when the pencils were singular. [Complex strict criterion](https://gauss.uc3m.es/fteran/papers/2008-1.pdf) [Complex slice amalgamation](https://www.heldermann-verlag.de/jlt/jlt14/pervoula2e.pdf) [Earlier matching-index case](https://github.com/Dugongue/MathProofs/blob/e7b0b04d5f753fbd86b90d73b6c7ac0a73862ef8/GrochowUniverseFourthRound/DirectedRegularPencils.md)

## 1. Necessity of the real factorization condition

Write \(A_L(M),A_R(M)\) for the two sums of the minimal indices of a pencil \(M\) of normal rank \(r\). Write \(C_r(M)(s,t)\) for the matrix of \(r\)-minors in homogeneous variables \(s,t\). Over the rational function field in the projective coordinate, \(C_r(M)\) has rank one. It admits a factorization
\[
                       C_r(M)=d_M\,u_Mv_M^\mathsf T
\]
in which \(d_M\) is a scalar homogeneous polynomial, the two vectors are primitive homogeneous polynomial vectors, and
\[
        d_M \doteq \Delta_r(M),\qquad
        \deg u_M=A_L(M),\qquad \deg v_M=A_R(M).
\]
Here primitive means that the nonzero entries have no common nonconstant divisor, and \(\doteq\) means equality up to a nonzero real scalar.

To verify all parts, use the real Kronecker block decomposition. In a right singular block of index \(e\), its maximal row minors are a primitive vector of monomials of degree \(e\) on the column side, including both pure powers. For a left singular block the corresponding vector is on the row side. The regular part contributes its homogeneous determinant as the scalar. The products in the block compound give the two stated primitive vectors, since their entries include both pure powers on each side. Constant strict changes act by invertible compound matrices on the two vectors and preserve their degrees and primitivity. Hence the common divisor of all entries is exactly the scalar factor. The rank-zero case uses the scalar \(C_0(M)=1\).

Now let real pencils \(M_\nu\) of normal rank \(r\) converge to \(Y\) of the same normal rank. Suppose their two minimal-index sums are those of \(X\), and their scalar factors have the same degree. This includes a fixed source orbit and also a varying slice sequence. Independently normalize the coefficient norms of \(d_{M_\nu},u_{M_\nu},v_{M_\nu}\) to one, keeping a scalar \(c_\nu\) outside their product. These are fixed-dimensional spheres for the given format. Extract a subsequence on which each of the three normalized factors converges to a nonzero factor \(d_*,u_*,v_*\). Their product is nonzero. Comparing any one of its nonzero coefficients shows that \(c_\nu\) converges, and its limit is nonzero since \(C_r(Y)\ne0\). The resulting equality of rank-one matrices makes \(u_*\) proportional to \(u_Y\) over the rational function field and likewise on the other side. Primitivity forces each proportionality to be a polynomial. Indeed, the reduced denominator of a rational proportionality divides every coefficient polynomial of the primitive vector. Thus there are homogeneous forms \(a,b\) satisfying
\[
       u_*=a\,u_Y,\qquad v_*=b\,v_Y,\qquad
       \Delta_r(Y)\doteq d_*\,a\,b,\qquad
       \deg a=D_L,\quad \deg b=D_R.                         \tag{1}
\]
For fixed strict equivalence \(d_*\doteq\Delta_r(X)\). The usual complex inequalities are necessary by complexifying the real degeneration, proving necessity for the first theorem. Formula (1) also supplies the moving-slice arithmetic condition.

## 2. A real transfer of one irreducible factor

Use a fixed projective chart in which the regular eigenvalue labels under discussion are finite. For a monic irreducible \(f\in\mathbb R[z]\) of degree \(d\in\{1,2\}\), denote by \(R(f^e)\) the regular cyclic block with polynomial \(f^e\). Omit the block for \(e=0\). The following real strict degeneration holds for \(l\ge d\):
\[
                L_l\oplus R(f^e)
                      \ \rightsquigarrow\
                L_{l-d}\oplus R(f^{e+1}).                    \tag{2}
\]
The left version follows by transposition.

For a proof put \(s=l-d\) and let \(C\) be the companion matrix of \(f^{e+1}\). Choose a cyclic column \(c\) and put \(v=f(C)^e c\). The polynomial vector \(f(z)(zI-C)^{-1}v\) has degree less than \(d\), and its entries are not all divisible by \(f\). In fact the minimal annihilator of \(v\) for \(C\) is \(f\). The least monic denominator of the resolvent column equals that annihilator, by expanding \((zI-C)^{-1}v\) as \(\sum_{j\ge0}C^jv\,z^{-j-1}\) and comparing coefficients.

In standard polynomial coordinates for \(L_s\) its right kernel is generated by \(w(z)=(1,z,\ldots,z^s)^\mathsf T\). Perturb the target of (2) by the real pencil
\[
             M_\eta(z)=
             \begin{pmatrix}
                    L_s(z)&0\\
                    \eta v e_1^\mathsf T&zI-C
             \end{pmatrix}.
\]
For \(\eta\ne0\) the full pencil has full row normal rank and one right index. Its right rational kernel is spanned by
\[
              \binom{f(z)w(z)}{-\eta f(z)(zI-C)^{-1}v}.
\]
The vector is primitive, since the upper entries have greatest common divisor \(f\) and the lower entries are not all divisible by \(f\). Its degree is \(s+d=l\). Thus the right index is \(l\), with no left singular block.

To identify the remaining finite regular module, use the unit maximal minor of \(L_s\) to remove its rows and \(s\) columns by unimodular operations over \(\mathbb R[z]\). Its surviving column corresponds to the kernel generator \(w(z)\). The lower module is therefore the cokernel of \([\,zI-C,\ \eta v\,]\), isomorphic to
\[
                    \mathbb R[z]/(f^{e+1})\big/\langle f^e\rangle
                     =\mathbb R[z]/(f^e).
\]
Its dimension equals the full remaining regular dimension, so there is no regular block at infinity. The real Kronecker form for \(\eta\ne0\) is exactly the source of (2). The limit \(\eta=0\) is the target. This proves the transfer for an irreducible quadratic without choosing either of its two conjugate linear factors.

## 3. Sufficiency of the real criterion

The complex criterion uses the prefix inequalities for the singular Weyr sequences and for each regular eigenvalue. At equal normal rank the added constant offsets agree on each comparison. For a descending list \(a=(a_1,\ldots,a_q)\) of nonnegative integers, its Weyr prefix at \(h\) is \(F_a(h)=\sum_i\min(a_i,h)\). The sum \(S_j(a)\) of the \(j\) smallest rows can be recovered by
\[
                    S_j(a)=\max_{h\ge0}\bigl(F_a(h)-(q-j)h\bigr).
\]
For integers it suffices to take integer \(h\), choosing \(h\) between the \(j\)-th and \((j+1)\)-th entries in ascending order when both exist. The formula follows term by term. It transfers the Weyr-prefix comparisons to comparisons of the sums of the smallest rows.

First work on one of the two singular sides. The source and target have the same number \(q\) of blocks. The source singular prefix inequalities imply that its bottom \(j\) row sums are at least those of the target. The source has \(D\) extra units in total. Let the enlarged target list be the target list with all \(D\) units added to its largest row. Its bottom sums for \(j<q\) are those of the target, and its total equals that of the source. Thus it dominates the source in descending row dominance. The usual elementary spreads of two singular indices reach that enlarged list from the source. Each is a real degeneration, by the single-entry real perturbation for the corresponding Pokrzywa move. The same can be done independently on the other side. If there are no blocks on one side then its decrease is zero and there is nothing to enlarge. [Real formulas for singular spreading](https://arxiv.org/abs/1907.03213)

For each regular irreducible factor \(f\), let \(a,b\) denote the lists of exponents in the source and target primary blocks, padded to the same length. For a quadratic the two complex eigenvalue lists are identical and this single comparison suffices. The regular Weyr-prefix inequalities give \(F_a(h)\le F_b(h)\), so the target has \(\delta_f=|b|-|a|\ge0\) extra units. If all these units are added to the largest source row, the resulting list dominates \(b\). This is because its bottom sums for proper prefixes remain those of \(a\), which are at most those of \(b\), and the total is now equal. A vanished source primary factor is handled by initially padding with zero rows.

Choose the two homogeneous factors supplied by condition 2. They allocate the \(\delta_f\) new powers of each irreducible factor between the two singular sides, each power costing \(\deg f\) units of that side's singular index sum. Move to a fixed real projective chart avoiding infinity for all the finitely many present eigenvalues. In this chart transfer one allocated power at a time using (2) or its transpose, always from the enlarged largest singular index on the indicated side to the largest regular block at \(f\). There are enough units in that singular index at each step since its initial extra amount was exactly the sum of its allocated costs. The resulting singular lists are exactly the target lists, and each regular list is the enlarged dominant list described above. Apply real Jordan dominance within each real primary factor and paired complex Jordan dominance, realified, for each quadratic. This reaches the target. For example an elementary balancing step of two blocks is the usual perturbation of the shorter chain's top by a small multiple of the longer chain's top, performed at both conjugate eigenvalues with the same real parameter. This proves sufficiency over \(\mathbb R\). [Real regular block balancing](https://github.com/Dugongue/MathProofs/blob/e7b0b04d5f753fbd86b90d73b6c7ac0a73862ef8/GrochowUniverseFourthRound/DirectedRegularPencils.md)

Finally a real homogeneous binary form factors into real linear and real irreducible quadratic factors, including the linear factor at infinity. If there are \(a\ge1\) linear factors counted with multiplicity and \(b\) quadratics, every degree from zero through \(a+2b\) can be obtained as a factor degree, by selecting units from the linear factors and pairs from the quadratics. If \(a=0\) the possible degrees are exactly the even ones. This is the arithmetic simplification stated in the theorem. The Kronecker indices, the regular subquotient, its invariant factors, and the real-root counts can all be computed by rational kernel elimination and exact real algebraic factor isolation in polynomial bit time. [Rational computation of these invariants](https://github.com/Dugongue/MathProofs/blob/e7b0b04d5f753fbd86b90d73b6c7ac0a73862ef8/GrochowUniverseFourthRound/DirectedRegularPencils.md)

## 4. A fixed-rank moving-slice test

For each pair in the list compute its rational normal rank and Kronecker data. The source and target ranks must agree in this theorem. Discard if either of the two singular prefix conditions fails. Every regular source eigenvalue must be assigned to a target eigenvalue in any successful parameter limit. Indeed the companion Hom tester argument gives the regular prefix inequalities on each set of coalescing labels, and the normal-rank offset is zero. At a point with no target eigenvalue the target Weyr prefix is zero, which rules out a nonempty source cluster there. More explicitly, for a length-\(h\) prefix in the amalgam, make a cyclic test pencil of degree \(h\) whose factors follow the approaching labels in degrees picking the \(h\) largest source Weyr columns. Its Hom dimension is the sum of those heights plus \(h\) times the number of right singular blocks. Upper semicontinuity gives the desired limit comparison. [Moving Hom testers, §2](DirectedSplitKroneckerPencils.md)

Use exact real and imaginary coordinates of the isolated algebraic source and target spectral labels. For each pair of labels, test whether the squared projective chordal distance between the transformed source label and the target label is less than \(\epsilon>0\). The homogeneous criterion is
\[
                   |\det(v,w)|^2<\epsilon\,\|v\|^2\|w\|^2,
\]
where \(v,w\) represent the two projective points. Form the Boolean formula for that single predicate by fixed-dimensional quantifier elimination of the two isolated roots, using real and imaginary coordinates and rational polynomial isolators. This leaves polynomials only in the common slice parameters and \(\epsilon\). Their number, degree and bit height are polynomial. As in the split theorem, this step never needs a common splitting field for the roots of all pencils. Treat infinity by any rational homogeneous chart used to extract the corresponding regular data.

Take a sign-invariant cylindrical decomposition with \(\epsilon\) first for all of these predicates and the input parameter conditions. On each cell over the first positive \(\epsilon\)-interval, require every source label to be close to exactly one target label. This gives an assignment constant on that cell. Its conjugate-pair consistency follows from the same predicate and the inverse unique assignment for conjugate labels at real slice parameters, with distinct sufficiently small target neighborhoods. Compute the Weyr list at each target label by taking the sorted union of assigned column lists. Check the ordinary regular prefix inequalities against the target Weyr list. They ensure that the total assigned multiplicity at each target label is at most its target multiplicity. Subtract those multiplicities to obtain the quotient determinant's root list. Check the parity condition of §3 on the unassigned real linear factors and conjugate quadratic pairs. All comparisons take polynomial time per cell, and the number of cells is polynomial as the input parameter dimension is fixed.

If the real limit exists, choose convergent projective label subsequences. Necessity of the prefix comparisons follows from the Hom tests. The top-compound factorization (1) applies without change to the varying regular scalar whose projective limit is the product of the assigned labels with their source multiplicities. Thus the real factorization check passes. For small \(\epsilon\) the assignment has disjoint target neighborhoods, giving an accepting cell.

Conversely, take admissible parameters from an accepting cell with \(\epsilon\to0^+\). All source labels limit to their assigned target labels. Keeping the fixed singular blocks and using cyclic regular companions whose elementary factors follow those labels produces a sequence of real strictly equivalent representatives converging to the real amalgamated pencil. For each row of Jordan blocks take the product of the approaching eigenvalue factors with that row's exponents. It is real by conjugate pairing, and its limit merges the corresponding rows. The resulting Weyr columns are exactly the sorted unions tested on the cell. [Companion realization of amalgamation, §3](DirectedSplitKroneckerPencils.md)

Each real amalgam and target satisfy the equal-rank real strict criterion proved above, including the factorization. Therefore the target lies in the closure reached through the amalgam. This works for all components at the same parameters and proves the shared-slice theorem. Fixed-dimensional semialgebraic operations and all exact factor isolation used above take deterministic polynomial bit time. [Basu–Pollack–Roy](https://doi.org/10.1007/978-3-662-05355-3)

For example, consider \(L_1\oplus L_1^\mathsf T\) degenerating to a quadratic cyclic block plus a zero row and column. The complex criterion permits the degeneration. At common rank two one obtains \(D_L=D_R=1\), but the determinant quotient is the single irreducible quadratic. This fails the real criterion, consistently with the direct local calculation in the companion note. [Explicit rational example](DirectedSplitKroneckerPencils.md)

## 5. Rational formal degeneration

**Corollary.** Let \(X,Y\) be rational pencils of equal normal rank \(r\). A rational formal degeneration means that there exist strict changes \(P(t),Q(t)\) over \(\mathbb Q((t))\) such that \(P(t)XQ(t)^{-1}\) has entries integral in \(t\) and specializes to \(Y\). Such a degeneration exists if and only if the complex Kronecker prefix inequalities hold and the homogeneous quotient \(\Delta_r(Y)/\Delta_r(X)\) has a factor over \(\mathbb Q\) of degree \(D_L\), with complementary degree \(D_R\). This is a deterministic polynomial bit-time decision problem.

For necessity, all coefficient-convolution matrices for the two polynomial kernel tests are integral over the discrete valuation ring, so their ranks cannot increase at specialization. This gives the left and right prefix inequalities exactly as in the real proof. Extend the coefficient field to a splitting field of the fixed spectral labels from both pencils. For each fixed label and positive integer \(h\), use the fixed regular Jordan tester of size \(h\). Its Hom equations against the integral moving pencil are again integral. Their generic kernel dimension equals that for \(X\), since the generic pencil is strictly equivalent to \(X\), and their specialized kernel dimension equals that for \(Y\). Kernel dimension cannot decrease at specialization. By the regular Hom formula this gives the eigenvalue prefix inequalities. It suffices to test the labels and sizes in the finite Kronecker data, since the remaining tails are constant offsets.

For the arithmetic constraint, factor the top compound of \(X\) over \(\mathbb Q[s,u]\) as in §1, reserving \(t\) as the deformation parameter. The strict changes act by invertible compound matrices on the two primitive projective vectors over \(\mathbb Q((t))\), and \(d_X\) remains a fixed homogeneous polynomial. In each transformed vector divide by the lowest occurring \(t\)-power across its coefficients, so that the resulting coefficients are integral and at least one is a unit. The product of these normalized vectors and \(d_X\) has nonzero reduction because the homogeneous polynomial ring over the residue field is a domain. The scalar power of \(t\) that remains outside the product must have valuation zero, since the top compound specializes to the nonzero top compound of \(Y\). Their reductions therefore again give \(u_*=a u_Y\), \(v_*=b v_Y\) over \(\mathbb Q[s,u]\) by primitivity. This proves the stated degree split over \(\mathbb Q\).

For sufficiency, perform the same singular spreading, irreducible-factor transfers, and primary balancing as in §3. The singular perturbation matrices have rational coefficients. Formula (2) and its calculation remain valid verbatim for a rational irreducible \(f\) of any degree, since the minimal-annihilator, primitive-kernel, and cokernel computations are over \(\mathbb Q[z]\). A fixed rational projective chart avoids the finitely many relevant spectral labels. For primary balancing at a separable irreducible factor \(f\), work over \(F=\mathbb Q[z]/(f)\), choose its root \(\lambda\), and restrict scalars on the elementary Jordan balancing at \(\lambda\). Its restriction is exactly balancing of two rational primary blocks: \(F[w]/(w^e)\), with \(z\) acting by \(\lambda+w\), is the cyclic \(\mathbb Q[z]\)-module with annihilator \(f^e\). To check cyclicity, the minimal polynomial of this action on the vector \(1\) is \(f^e\), because \(f(\lambda+w)\) is \(w\) times a unit by separability. The rational dimension equals \(\deg(f)e\). The balancing perturbation is a matrix over \(F(t)\), and restriction of scalars gives a rational matrix over \(\mathbb Q(t)\) with the prescribed primary block types.

At each elementary step the perturbation lies in the preceding orbit over \(\mathbb Q(t)\). For transfers and balancing this follows from the stated rational Kronecker types. For singular spreading the explicit perturbation has rational coefficients, and equality of the generic strict type implies an invertible pair in the rational linear intertwining space. Indeed its product determinant polynomial is nonzero after extension to the algebraic closure and hence has a nonzero evaluation over the infinite field \(\mathbb Q(t)\). Thus each step gives a rational formal arc. To compose arcs, suppose \(X(\eta)\) comes from \(X\) and specializes to \(Z\), and \(P(t)ZQ(t)^{-1}\) is a second arc specializing to \(Y\). Substitute \(\eta=t^M\) into the first arc. Then \(X(t^M)-Z\) has entries of valuation at least \(M\). If \(M\) exceeds the sum of pole bounds for \(P(t)\) and \(Q(t)^{-1}\), the transformed error \(P(t)(X(t^M)-Z)Q(t)^{-1}\) has positive valuation. The composed strict changes therefore give an integral arc with the desired specialization. Repeating this for the finite sequence proves formal sufficiency. This existence argument does not place a polynomial bound on the exponent of the composed arc.

To decide the degree split, factor the quotient over \(\mathbb Q\) after choosing a rational affine chart. Form the multiset of degrees of its irreducible factors, with one entry per occurrence. These degrees sum to at most \(r\). The existence of a subset summing to \(D_L\) is decided by the standard bounded-sum dynamic program on integers from zero through \(r\). Rational polynomial factorization, the rank and Kronecker computations, and the dynamic program all have polynomial bit complexity. [Lenstra–Lenstra–Lovász, polynomial-time factorization over the rationals](https://doi.org/10.1007/BF01457454)

For a concrete distinction, take \(X=L_2\oplus L_2^\mathsf T\) and \(Y=R(z^4+1)\oplus 0_{1\times1}\). Both formats are \(5\times5\) of normal rank four, and the left and right decreases are \(2,2\). The complex prefix inequalities hold. Over \(\mathbb R\) the quotient \(z^4+1\) splits into two quadratic factors, so the real Euclidean degeneration exists. Over \(\mathbb Q\) it is irreducible, by Eisenstein at 2 after replacing \(z\) by \(z+1\). The rational formal degeneration therefore fails.

These are informal proofs. The real and rational criteria here require equality of normal rank, with no restriction on the spectral splitting field. Publication priority for the factor criterion is unverified.
