# Polynomial sparse PC+INV for regular pencils in characteristic zero or large characteristic

For geometrically nonisomorphic regular \(n\times n\times2\) pencils over a field of characteristic zero or prime characteristic \(p>n\), the literal cubic action and named inverse equations admit expanded sparse PC+INV refutations of size \(n^{O(1)}\). This includes arbitrary Jordan blocks in both pencils. As in the companion proof, the size charges annotations and premise references. Either inverse direction alone at each mode suffices, by the initial block-diagonal inversion. We use the same normalization, eight small variables, gated inversion and coefficient descent from [regular pencils with a semisimple member](PencilInversion.md).

Normalize both leading slices to \(I\), so the prepared intertwiner is \(D_B P G=P H\) with \(G=aI+bD_A,\ H=cI+dD_A\) and \(Z=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)\). Choose up to three distinct source eigenvalues, all if there are at most three. For a chosen \(\lambda\) put \(u=c+d\lambda,\ v=a+b\lambda\). The eigenvector calculation from the companion proof gives \(M_B(u,v)=0\) for the homogenized minimal polynomial of \(D_B\), and a small-variable inverse \(\nu\) of \(v\), giving \(m_B(\nu u)=0\). None of this uses squarefreeness.

For a target root \(\mu\), write \(m_B(T)=(T-\mu)^h m_\mu(T)\) with \(m_\mu(\mu)\ne0\). Over the field adjoining this one root, choose a polynomial \(L_\mu\) of degree less than \(\deg m_B\) congruent to \(1\) modulo \((T-\mu)^h\) and to \(0\) modulo \(m_\mu\), by the Euclidean algorithm. The \(L_\mu\) sum identically to \(1\) over the algebraic closure, as the difference is divisible by \(m_B\) with degree below \(\deg m_B\). Modulo \(m_B\) they are idempotent and \(L_\mu(T)(T-\mu)^h=0\). Thus the evaluated selector \(e_{\lambda,\mu}=L_\mu(\nu u)\) certifies a gated branch assumption
\[
\ell^h=0,\qquad \ell=u-\mu v.
\]
To get \(e_{\lambda,\mu}\ell^h=0\), use \(v(\nu u-\mu)=\ell\) modulo the already proved \(v\nu=1\) and telescope the difference of the \(h\)-th powers. The branch product selector over the at most three anchors annihilates all branch assumptions and is idempotent. Its proof needs only the selected individual roots, as before.

## Recovering the exact projective equations by trace

Fix a selected pair \(\lambda,\mu\) on a branch, and let \(t=d-\mu b\). The branch assumes \(\ell^h=0\). The identity
\[
(-\mu,1)Z=t(-\lambda,1)+(\ell,0)
\]
multiplied by \(Z'\) shows that \(t\eta=1-\ell\zeta\), with \(\eta,\zeta\) linear in the entries of \(Z'\), by taking its second coordinate. Hence \(t\) has certified small-variable inverse \(\eta\sum_{i=0}^{h-1}(\ell\zeta)^i\).

Decompose the source into its generalized \(\lambda\)-space and invariant complement and decompose the target at \(\mu\). These are constant decompositions available over the branch field by kernels and images of the \(n\)-th powers. On the source generalized space \(D_A=\lambda I+N_A\) with \(N_A^n=0\). There \(G_\lambda=vI+bN_A\) has certified inverse \(R=\nu\sum_{i=0}^{n-1}(-b\nu N_A)^i\). Let \(P_\lambda\) be the columns of \(P\) on this space. The prepared equation becomes
\[
 (D_B-\mu I)P_\lambda=P_\lambda(\ell I+tN_A)R.
\]
Iterate through \(h+n\). Since \(R\) commutes with \(N_A\), every term of \((\ell I+tN_A)^{h+n}\) has either a factor \(\ell^h\) or a factor \(N_A^n\). The resulting right-hand side is zero using the branch axiom. A constant projection therefore kills the component of \(P_\lambda\) in the target complement, on which \(D_B-\mu I\) is invertible.

For the other zero off-block, let \(K\) be the part of \(P\) from the source complement to the target generalized \(\mu\)-space. Put \(N_C=D_A-\lambda I\) on that complement, and \(N_B=D_B-\mu I\) on the target generalized space. Then \(N_C\) is invertible, \(N_B^n=0\), and the prepared relation reads
\[
 N_B K G_C=K(\ell I+tN_C).
\]
Let \(t^{-1}\) denote the already certified polynomial inverse. The right factor has inverse
\[
 t^{-1}N_C^{-1}\sum_{i=0}^{h-1}(-\ell t^{-1}N_C^{-1})^i ,
\]
certified by the geometric sum and the branch axiom. Multiplying on the right gives \(K=N_B K D\), with \(D\) a matrix depending only on the small variables. Iterating \(n\) times gives \(K=0\). Both off-blocks of \(P\) have now vanished. The two opposite selected blocks of \(P,P'\) are rectangular inverses by the original equations. Unequal dimensions refute the branch by zero padding and an inversion.

When the dimensions agree at \(m>0\), write \(P_0,P'_0\) for the square restricted inverses. The prepared equation gives
\[
 P'_0 (\mu I+N_B)P_0=(uI+dN_A)R.
\]
The trace of the left side is \(m\mu\), by cycling the factors and using \(P_0P'_0=I\). The constant term in \(N_A\) on the right is \(u\nu I\). All its other terms have zero trace because they are scalar multiples of positive powers of the constant nilpotent \(N_A\). Hence \(m(u\nu-\mu)=0\). The integer \(1\le m\le n\) is nonzero in the coefficient field under the stated characteristic hypothesis. Cancel it, then multiply by \(v\) and use \(v\nu=1\), proving the exact branch equation \(\ell=0\).

## Closing exact branches

Perform the preceding derivations for each anchor not already giving a contradiction. Once its exact branch equations hold, repeated target roots refute as in the companion proof. Three distinct anchors and three distinct target roots determine \(Z\) up to a scalar, giving the fixed-pencil refutation there.

If the source has only one or two distinct roots, all its generalized blocks have been selected. Matching dimensions at distinct target roots account for the whole target spectrum. On each selected block one now has
\[
 N_B P_0=P_0 N_A(tR).
\]
Here \(tR\) is invertible, commutes with \(N_A\), and its inverse is \(t^{-1}G_\lambda\). For every \(1\le j\le n\), iterate to get \(N_B^j P_0=P_0N_A^j(tR)^j\). This derives the zero forward off-block from \(\operatorname{im}N_A^j\) to a chosen complement of \(\operatorname{im}N_B^j\), by right multiplication by \((t^{-1}G_\lambda)^j\) and projection onto that complement. The reverse zero off-block follows from \(P'_0 N_B^j=N_A^j(tR)^j P'_0\). To express the image bases, use fixed column bases and constant preimages under the two powers. Restrict the named inverse equations to these images. A rank difference gives a rectangular inverse contradiction by zero padding and INV.

If all ranks agree, the Jordan types agree at every selected pair. A projective change carrying the one or two selected lines to their respective target lines exists over the algebraic closure. Its transformed first slice is invertible on every generalized block, because its scalar \(v\) is nonzero there. After normalizing that first slice, the shifted nilpotent on each block is \(N_A\) times an invertible polynomial in \(N_A\) times the nonzero derivative numerator \(t\). It therefore has exactly the same ranks of powers as \(N_A\). The transformed pencil is left-right equivalent to the target by the Jordan classification. This contradicts geometric nonisomorphism, so some selected power yields the required refutation.

## Size and descent

There are at most \(n^3\) branches. Each uses at most three source roots common to the calculation and at most three new target roots, each of degree at most \(n\) over the prepared input field. In a branch, the CRT certificates and the inverse of \(v\) have degree \(O(n^2)\) in the eight small entries. The two polynomial matrix inverses used to isolate the blocks have degree \(O(n^2)\) there, and their powers and nilpotent iterations have degree \(O(n^3)\). The geometric and binomial identities used to justify the calculations give entrywise certificates with the same bounds. Matrix recurrences, constant projections, trace cycling and multiplication by the named inverses leave the degree in the large entries bounded by an absolute constant. Therefore every displayed polynomial and every multiplier has a polynomial number of monomials, and explicit termwise PC replay takes polynomial size. The fixed-pencil invocation has constant large-entry degree as in the companion proof. The rectangular inversions have side at most \(n\), and the fixed quiver inversion has polynomial side.

Gate each branch refutation by its idempotent product selector. The coefficients of every selector are derived over the common anchor field by the regular-representation descent. The selectors sum exactly to one over the algebraic closure, so those coefficients span \(1\) over the common field. Recombine by linear combinations and descend the resulting refutation to the original field. Each descent increases the annotated matrix side by at most the relevant extension degree and uses at most the square of the new side in premise references for each consequent. The polynomial bound accounts for writing the entire substituted matrices and each premise list. The theorem is about arithmetic proof size, with field elements counted as scalars. It is a written proof.
