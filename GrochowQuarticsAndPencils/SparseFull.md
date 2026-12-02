# Linear characteristic dependence for sparse arithmetic pencil refutations

**Theorem.** Let two tensors of format \(a\times b\times2\) over \(F=\mathbb F_q\), of characteristic \(p\), be nonisomorphic over \(F\). In their displayed coordinates the literal tensor-isomorphism equations, named inverses and the four field equations on the forward slice entries have an expanded sparse PC+INV refutation of size
\[
                    p\,(a+b+\log q+1)^{O(1)} .
\]
This includes every inversion matrix, scalar premise reference, monomial occurrence and binary exponent. Either named inverse direction per mode suffices. The theorem gives linear dependence on \(p\) outside the polynomial in the input dimensions and bit length. The uniform bound polynomial in \(a+b+\log q\) for the arbitrary-coordinate two-eigenline case remains open. The earlier proof gave \(p^{O(1)}(a+b+\log q+1)^{O(1)}\), and removed the \(p\) factor in its coordinate-aligned and geometric cases. [Prior arithmetic theorem](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseThirdRound/ArithmeticPencils.md) · [Polynomial inversion rule](https://arxiv.org/html/2305.19320#S2.SS3)

## A trinomial Frobenius derivation

Suppose \(U,Y,W\) are coefficient-weighted monomials over a finite extension of \(F\), put \(V=Y+W\), and suppose \(D^h=0\) is given, where \(D=U-V\) and \(h\ge1\). A zero coefficient is allowed in \(V\). For every \(p\)-power \(M\ge h\), we can derive \(U^M-Y^M-W^M=0\) in size
\[
                   p\,(h+\log M+\ell+1)^{O(1)} ,
\]
where \(\ell\) charges the encoding lengths of the starting monomials and coefficient field. We count monomials and bits before any change of indeterminates.

Take the smallest \(p\)-power \(P\ge h\), so \(P\le ph\). For \(1\le m\le P\) put
\[
 T_m=\sum_{0\le i<h,\ i\le m}\binom mi V^{m-i}D^i .
\]
Along a binary addition chain for \(P\), derive \(U^m-T_m=0\). At \(m=1\) this is \(D=0\) for \(h=1\) and a polynomial identity for \(h>1\). The doubling identity is
\[
 U^{2m}-T_{2m}=(U^m+T_m)(U^m-T_m)+(T_m^2-T_{2m}).
\]
To derive the remainder, write its terms as constant multiples of \(V^{2m-k}D^{k-h}D^h\) for \(h\le k\le\min(2m,2h-2)\). At \(k<h\) cancellation follows from Vandermonde's identity. At \(k\ge h\) the coefficient is the sum of \(\binom mi\binom m{k-i}\) over \(0\le i,k-i<h\), with out-of-range binomial coefficients zero. For an increment by one use \(U(U^m-T_m)+(UT_m-T_{m+1})\). Substitution of \(U=V+D\) and Pascal's identity give the second term as \(\binom m{h-1}V^{m-h+1}D^h\) when \(m\ge h-1\), and zero otherwise. All trailing coefficients in \(T_P\) vanish because \(P\) is a characteristic power and \(P\ge h\). Thus \(U^P-T_P=U^P-Y^P-W^P\).

For a precise support count, first regard \(U,Y,W\) as three letters of formal weight one. In degree \(m\), the terms of \(T_m\) have \(U\)-exponent at most \(h-1\). At a fixed \(U\)-exponent there are at most \(m+1\) choices for the \(Y,W\) exponents. The exceptional term \(U^m\) adds one exponent. Products of two such expressions have \(U\)-exponent in at most three integer intervals of length at most \(2h+1\), even before canceling any cross terms. Every multiplier and partial sum above has the same bound up to an absolute constant, including the individual multiples of \(D^h\). At degrees at most \(P\) each line and multiplication annotation therefore contains \(O(h(P+1))\) monomials up to a constant factor. Substituting actual monomials for the three letters can only identify terms and increases binary exponent lengths additively by \(O(\log M)\). There are polynomially many operations in \(h+\log M\).

An available zero line \(f\) can be multiplied by an explicitly expanded \(g\) with the inversion matrices
\[
 A=\begin{pmatrix}1&g\\0&1\end{pmatrix},\qquad
 B=\begin{pmatrix}1+f&-g\\0&1\end{pmatrix}.
\]
The entries of \(AB-I\) are \(f\) and zeros. The upper-right entry of \(BA-I\) is \(fg\). All three expanded supports \(f,g,fg\) are accounted for above, including when the input polynomials both have order \(p\) terms.

After \(P\) each further \(p\)-power jump starts with three monomials \(U^j,Y^j,W^j\) and an exact trinomial zero line, with \(j\) a \(p\)-power. Repeat the proof with \(h=1\) and target exponent \(p\) in these three new letters. Each jump has linear dependence on \(p\), with at most \(\log_2 M\) jumps. This proves the derivation claim.

## Applying it in the original four entries

Use the geometric quotient reduction and primary selectors from the arithmetic theorem. The only case requiring a new estimate has two split regular eigenlines on one side and two conjugate eigenlines on the other, in arbitrary displayed coordinates. A bijective branch gives powers \(L_1^{h_1}=L_2^{h_2}=0\) of its homogeneous anchor forms in the four original forward entries \(z_i\), with \(h_i\le a+b+1\). The two forms are independent since they evaluate at distinct source lines and assign distinct targets. In row-reduced echelon form their span has a basis \(D_1,D_2\) each using its own pivot and at most the two free columns. Hence each \(D_j\) is a trinomial of the required form in original variables, with coefficients in the branch field \(E\). Set \(H=h_1+h_2-1\). Expanding \(D_j^H\) as the power of a scalar linear combination of \(L_1,L_2\) derives \(D_j^H=0\) from the two known powers. This step has polynomial size since its degree is \(O(a+b)\) in four variables.

Take \(M=q^d\ge H\), with \(d\) the least positive multiple of \([E:F]\) satisfying this bound. Apply the trinomial derivation at exponents \(M\) and \(Mq\). From \(z_i^q-z_i\) derive \(z_i^{q^d}-z_i\) and \(z_i^{q^{d+1}}-z_i\) by binary powering of two monomials and telescoping as in the arithmetic theorem. Subtract these field identities with the appropriate coefficients. The two resulting linear equations are \(D_j=0\) and \(D_j^{\sigma}=0\), where \(\sigma\) acts on coefficients by \(c\mapsto c^q\). Row operations recover both original anchors and their conjugates. A split source line must consequently map into both distinct target lines, or a conjugate source line must map into both distinct split targets in the reversed case. The named inverse excludes the resulting zero image.

The branch fields have polynomial degree in the pencil dimensions. The bound \(d\log q\le [E:F]\log q+\log H\) holds up to an absolute additive constant. Gating by a selector \(e\) uses \(I+e(A-I)\) and \(I+e(B-I)\). In the displayed multiplier inversion, \((A-I)(B-I)=0\) and \((B-I)(A-I)\) has only \(fg\) as a possible nonzero entry. Thus the gated premises and conclusions multiply the counted supports by at most a polynomial in the dimensions and never square the dependence on \(p\). Descent uses regular multiplication matrices for \(E\). Even individual coefficient-coordinate products in their verification lie in the same three short \(U\)-exponent intervals, since taking coefficient coordinates cannot enlarge monomial supports. Selector factors have previously bounded polynomial support. Summing the gated contradictions and applying the prior arithmetic proof to all other branches gives the theorem. [Regular selectors](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseSecondRound/RegularAllCharacteristics.md) · [Rectangular and singular quotient reduction](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseSecondRound/AllMatrixPencils.md)

The characteristic cost comes from the expansion of \((Y+W)^m\) for intermediate \(m<p\). At \(m=\lfloor p/2\rfloor\) it has \(m+1\) terms for distinct formal \(Y,W\). This identifies the cost of this derivation. It gives no lower bound for other sparse PC+INV proofs. The result is a written proof.
