# A supplied basis of rank-one slices

Work over a fixed finite field $k=\mathbb F_q$ in positive dimensions. A comparison of bilinear maps is written $hA(w)=A'(fw)g$ in matrix-pencil notation. Determinants are ordered by label, column and row map.

**Claim.** There is a polynomial-time transformation preserving the entire set of attainable joint determinant triples to pencils of format $(n^2-d,n,n)$ whose supplied label basis consists entirely of rank-one matrices. Moreover, for each nonzero vector on the column or dual row side, contraction has rank $n$, even over the algebraic closure. In particular, both ordinary and special-linear comparison on this class have the full difficulty of their respective unrestricted versions under many-one reductions.

The label map is unrestricted. In particular a comparison need not send the supplied basis to a scaled permutation of the other supplied basis. This distinction matters when using [sparse support](Sparse.md) or [low-rank direction lists](LocalRanks.md).

## Repeated pencils

Apply the [finite-symmetry cube construction](../FiniteSymmetryTensorTransport/Finite.md) with exponent matrix $\operatorname{diag}(1,-1,-1)$. Its output has side $d$ divisible by $q-1$, independent of the entries for fixed input dimensions. Write $L=\{A(w)\}\subset M_d(k)$ for its injectively labeled space. Its pair adjoints are scalar, since any solution of $vA(w)=A(w)u$ gives an infinitesimal stabilizer $(0,u,v)$, and the cube has only scalar infinitesimal stabilizers.

Put $t=d+1$, $n=td$ and $L_t=I_t\otimes L$. The simultaneous pair adjoints of this pencil are
$$
 \{(S\otimes I_d,S\otimes I_d): S\in M_t(k)\}
$$
by the adjoint equations on each block. A comparison with column and row maps $G,H$ between repeated pencils conjugates these algebras and hence induces one automorphism of $M_t(k)$ on both sides. This automorphism is inner. Indeed the images of the matrix units act on a basis obtained by applying the images of $E_{i1}$ to a nonzero vector in the image of the first diagonal idempotent. In that basis they are the original units.

Removing this same basis change on both sides leaves matrices commuting with every block unit, so
$$
 G=R\otimes g,\qquad H=R\otimes h .
$$
The comparison equation now reduces exactly to the cube equation with the same label map $f$. Conversely any such cube comparison and any $R\in\mathrm{GL}_t(k)$ work. Since $q-1$ divides $d$, we have $\det G=(\det R)^d(\det g)^t=\det g$ and likewise $\det H=\det h$.

## Orthogonal complement and its volume

Return a basis of $C=L_t^\perp$ for the entrywise pairing $\operatorname{tr}(D^\top A)$. In blocks its equation is $\sum_i D_{ii}\in L^\perp$. To obtain a spanning list of rank-one matrices, first take all off-diagonal block units. Modulo these, the outer products of $(e_i+e_j)\otimes x$ with $(e_i-e_j)\otimes y$ give all elementary diagonal block differences as $x,y$ run over standard basis vectors and $i\ne j$. Together they span the kernel of diagonal summation, including in characteristic two. For each basis element $J$ of $L^\perp$ write $J=\sum_{i=1}^t x_i y_i^\top$ by columns, padding with zeros. The outer product of the stacked vectors has diagonal sum $J$. These extra matrices complete the spanning list. Select a basis by elimination.

Complete this ordered basis to one of $M_n$ by adjoining vectors pairing dually to the ordered $d$ original label matrices of $L_t$. Rescale the first rank-one basis vector so the determinant of this combined basis in standard matrix coordinates is one. Carry this out at each end separately.

The left-right operation on the full dual matrix space corresponding to the preceding comparison is
$$
 D\longmapsto H^{-\top}D G^\top.
$$
It sends $C$ onto $C'$, and every left-right comparison of the complements arises in this way by double orthogonality. Its determinant on the full space is $(\det G/\det H)^n=1$. On the quotient it acts by $f^{-\top}$ in the chosen dual bases. By the volume normalization its restriction to the complement therefore has determinant $\det f$. That restriction is the new label map. Its accompanying column and row maps have determinants $(\det g)^{-1},(\det h)^{-1}$, undoing the two inversions at the start.

Finally $C^\perp=L_t$ has minimum nonzero matrix rank at least $t$ after arbitrary field extension. Failure of full contraction rank would give nonzero $x,y$ with $y^\top D x=0$ for all $D\in C$, placing $yx^\top$ in $L_t$, a contradiction. All operations have polynomial cost. The construction gives a restricted equivalent problem and leaves the general reduction from special-linear to ordinary TI open.
