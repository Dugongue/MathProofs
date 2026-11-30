# Cancellation across free centroid modules

Let \(F=\mathbb F_3\). Write \(X=F1\oplus V\oplus W\) for a commutative local algebra of scalar residue with radical cubing to zero. Here \(V=J/J^2\), \(W=J^2\), and the displayed decomposition uses any section. The symmetric bimap \(b:V\times V\to W\) has image spanning \(W\). Assume its common radical is zero. Tests take the input multiplication tables in their given ordered \(F\)-bases and ask for an isomorphism of prescribed determinant \(\epsilon\in\{1,-1\}\). Comparing \(X\) to itself at \(\epsilon=-1\) gives odd-automorphism existence. Comparing the two inputs at \(\epsilon=1\) gives relative orientation on the all-even promise.

## Free-centroid sign identity

Assume the centroid \(C\) of \(b\) is local and that \(V\) and \(W\) are free \(C\)-modules of ranks \(a,b_0\). Let \(K\) be its coefficient field, \(\ell=\dim_K C\), and put
\[
R=\ker(\operatorname{Sym}^2_C V\longrightarrow W),\qquad
\bar R=R/\mathfrak m_C R .
\]
As \(W\) is free, the multiplication surjection splits \(C\)-linearly, so \(R\) is free. Use \(C\)-module bases on \(V,W\) expanded over ordered \(F\)-bases on \(C\). Let \(\Delta_X\in\{1,-1\}\) denote the determinant of this frame, together with the unit, in the raw basis of \(X\).

An isomorphism \(g:X\to X'\) induces a centroid isomorphism \(\sigma:C\to C'\) and semilinear maps on \(V,W,R\). In the chosen \(C\)-module bases let \(P_V,P_W,P_R\) be their \(C'\)-linear coordinate matrices after coordinatewise \(\sigma\). Use arbitrary \(C\)-bases of \(R,R'\) for \(P_R\). There are scalars \(d_X,d_{X'}\) obtained by taking the \(K\)-determinants of the residue changes from the concatenation of an \(R\)-basis and a lifted \(W\)-basis to the symmetric-square monomial basis. The combined sign is
\[
 \det_F g
 =\frac{\Delta_{X'}}{\Delta_X}\,(\det_F\sigma)^{a+b_0}
 N_{K'/F}\!\left(
 \det_{K'}\bar P_V^{\,a+2}\,
 (\det_{K'}\bar P_R)^{-1}\,
 \frac{\tau(d_X)}{d_{X'}}
 \right)^{\ell},
\]
where \(\tau=\sigma|_K\). Equivalently, the \(K'\)-linear map on the line \(\bigwedge^{r}_{K'}\bar R'\), after separating semilinearity, has multiplier \(c\) in the endpoint line frames \(d_X^{-1}\operatorname{vol}_{R}\) and \(d_{X'}^{-1}\operatorname{vol}_{R'}\). In these frames the norm contribution is \(N((\det\bar P_V)^{a+2}c^{-1})^\ell\).

Here is the determinant calculation. Every \(C'\)-linear matrix on a free module has ground determinant \(N(\det\bar P)^\ell\), by filtering its module with powers of \(\mathfrak m_{C'}\). Coordinatewise \(\sigma\) contributes \((\det_F\sigma)^{\text{rank}}\). On the symmetric square, the \(C'\)-linear residue determinant is \((\det\bar P_V)^{a+1}\), as follows on diagonal matrices and elementary generators. The symmetric-square exact sequence gives
\[
 (\det\bar P_V)^{a+1}
  =\frac{d_{X'}}{\tau(d_X)}\,\det\bar P_R\,\det\bar P_W .
\]
In particular multiplying by \(\det\bar P_V\) gives the claimed norm contribution. Lifting the graded isomorphism back to the radical introduces only a determinant-one shear, and the unit has determinant one.

If \(\ell\) is even, the entire norm term disappears. If \(\ell\) and \(a\) are odd, scale \(V\) by a unit of nonsquare residue and \(W\) by its square. This is an odd automorphism, so every ordinarily isomorphic pair has maps of both signs. If \(\ell\) is odd and \(a\) even, the term from \(P_V\) disappears. For this last case the only remaining norm is that of the relation determinant line in its calibrated frames.

## Raw sufficient algorithms

1. If \(a+b_0\) and \(\ell\) are even, all maps are even in adapted frames, for arbitrary local \(C\) and arbitrary ranks. Compare endpoint calibrations and, on match, use one ordinary TI query as the isomorphism guard. Odd self-automorphism existence is false.
2. If \(a+b_0\) is even, \(\ell\) odd, \(a\) even, and \(r=\dim_K\bar R=O(\log M)\) for input size \(M\), one ordinary TI query computes either prescribed sign. The isomorphism must send the calibrated determinant line with norm \(\epsilon\Delta_X/\Delta_{X'}\). Attach the full \(K\)-exterior algebra of \(\bar R\), its degree-one inclusion and top-line inclusion. These force the induced semilinear action on the line. Use an auxiliary \(K\)-line and a map taking its square to the calibrated volume at the source and to \(\nu\) times the calibrated volume at the target, where \(N(\nu)=\epsilon\Delta_X/\Delta_{X'}\). The line action extends exactly when its semilinear multiplier divided by \(\nu\) is a square. Over \(K\), the quadratic character is the norm to \(F^\times\). The exterior algebra has \(F\)-dimension \([K:F]\,2^r\).
3. If \(\ell\) is even and \(a+b_0\) odd, sign transfers *exactly* to the centroid ring in the same transporter. A tensor-system extension for the signed centroid isomorphism can be appended with its centroid action linked to the original transporter. The statement requires that the centroid extension lift each permitted map. A YES answer to a separate unrelated centroid query would not imply that it lifts to the bimap. If the centroid extension is available, this gives a smaller auxiliary ring whenever \(a+b_0>1\).
4. The formulas and algorithms remain valid with one fixed extra bimap \(F^2\times F^2\to\operatorname{Sym}^2 F^2\) sharing the same unit, provided the two centroid factors are distinguished intrinsically. Its dimension is five, its signed contribution is always even in the induced symmetric-square frames, and it permits even-dimensional total algebras in cases 1 and 2. Including one such block is a promise recognizable by its dimensions and the symmetric-square map.

Every construction is on raw multiplication tables. Compute the radical by the kernel of a high enough iterated additive Frobenius map, and compute \(V,W\) and the centroid by linear algebra. Freeness is checked by taking any lifts of a basis modulo the centroid maximal ideal and testing whether their expansions over an \(F\)-basis of the centroid are a basis. The residue field and ring coefficient field are computed at the fixed base field. The balanced symmetric square, its kernel, and all residue maps are linear-algebra presentations of dimensions polynomial in the raw dimensions. They are linked in the tensor system by module actions, the symmetric product, inclusions, and quotient maps, all of order at most three. A fixed number of such tensor types is compiled to one ordinary TI pair by [Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). Deterministic arithmetic in a finite extension of a fixed field, including choices of a nonsquare, suffices. One can find a nonsquare by starting at \(-1\) and repeatedly taking square roots while the current element is a square, ending at an element of maximal two-power order. Quadratic root recovery at fixed characteristic can split known roots by trace coordinates.

## A family with arbitrary inner centroid and large relative ranks

Let \(C\) be any finite commutative local \(F\)-algebra of even length over its residue field. In a bimap on \(V=C e_0\oplus C^{b_0}\oplus C e_*\) and \(W=C^{b_0}\), set
\[
 b(e_0 x,y)=xy,\qquad b(e_*x,e_*y)=xy w_1 ,
\]
with \(y\) in the middle summand in the first identity, and \(w_1\) its first output basis vector. The displayed products and their symmetries are the only nonzero kinds. The bimap is full and has zero common radical. Its centroid is exactly \(C\). In fact the balance identities between the \(e_*\) summand and the two other summands make the centroid input map block diagonal there, since both restricted bimaps have zero common radical. The balance identities for products within each of \(C e_0\) and \(C^{b_0}\) show that these two summands are preserved. On them the equation \(q(xy)=p_0(x)y=xp_1(y)\) first forces \(p_1=q\) to be multiplication by \(p_0(1)\), then forces \(p_0\) to be the same multiplier. The \(e_*\) product on \(Cw_1\) forces the same multiplier on the last summand.

Here \(a=b_0+2\), so \(a+b_0\) is even and all signs are calibrated by case 1, even with both relative ranks unbounded. Adding the fixed extra block gives the even-dimensional scalar-residue input format. For fixed \(b_0\ge2\), ordinary isomorphism of these outputs is exactly ordinary isomorphism of the rings \(C\): every ring isomorphism acts coordinatewise, and intrinsic centroids recover \(C\) in reverse. Thus the orientation test is settled even within families that can carry arbitrary ordinary comparisons between the input centroid rings. In the rank-two dot-product construction \(a=2,b_0=1\), case 3 instead recovers the exact centroid sign and leaves an arbitrary even-length ring to orient.

These are written proofs. Publication priority is unverified.
