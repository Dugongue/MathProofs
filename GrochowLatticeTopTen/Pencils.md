# Polynomial Calculus for regular matrix pencils

**Theorem.** Let \(K\) be any field. Let \(T,S\in K^{n\times n\times 2}\) be square regular pencils, meaning that each has a nonsingular slice combination over \(\overline K\). If \(T,S\) are not tensor-isomorphic over \(\overline K\), their ordinary tensor-isomorphism system, with matrix inverses in all three modes, has a Polynomial Calculus refutation of degree \(O(n)\) over \(K\). In characteristic zero or characteristic greater than \(n\), it also has polynomial sparse size. In every fixed positive characteristic the worst-case degree is \(\Theta(n)\) already in this regular width-two family.

The width bound controls one mode and allows unbounded tensor rank. This gives a sharp positive-characteristic degree theorem and a polynomial sparse-size theorem in characteristic zero for a slice of Galesi–Grochow–Pitassi–She's Questions 7.1 and 7.2. The upper bound uses the literal tensor equations, allowing the third mode to mix the two slices. The same method governs arbitrary Jordan types. The spectral classification of pencils and the lower bounds for rectangular inverses are earlier results. [GGPS, Questions 7.1–7.3](https://arxiv.org/html/2305.19320#S7) · [Mackey, Mackey, Mehl and Mehrmann on Möbius transformations](https://eprints.maths.manchester.ac.uk/2131/) · [Rectangular inverse degree theorem](https://github.com/Dugongue/MathProofs/blob/55f3f9c1c78a81d4d617f902845a8c94a8455c33/GeneralCongruenceSparseConjugacy/ConjugacyDegree.md)

## Normalization and the polynomial derivations

Work initially over the algebraic closure. Independent basis changes of the two input tensors arrange their slices as \((I,A)\) and \((I,B)\). They preserve the degree of ordinary Polynomial Calculus (PC) by linear substitution of each matrix variable block, including its inverse block. Write the third matrix and transformed slices as
\[
 R=\begin{pmatrix}a&b\\ c&d\end{pmatrix},\qquad D=aI+bA,\qquad E=cI+dA.
\]
Use \(P,Q\) for the two other matrices (with the usual transpose absorbed into \(Q\)), write \(W=P^{-1}\), \(Z=Q^{-1}\), and \(R'\) for the third inverse. The action equations are \(PDQ=I\) and \(PEQ=B\). Multiplying these by \(W\) on the left or by \(Z\) on the right, and subtracting the corresponding inverse equations times the entries of \(DQ,EQ,PD,PE\), derives
\[
 DQ=W,\quad EQ=WB,\quad PD=Z,\quad PE=BZ.
\tag{1}
\]
The degree is at most four. The four lines imply
\[
 EQ=DQB,\qquad PE=BPD.
\tag{2}
\]
All multiplications by polynomial entries can be performed one monomial at a time. Within a displayed matrix identity, linear combinations are entrywise.

## Spectral alternatives

For a source eigenvalue \(\alpha\) and a target eigenvalue \(\beta\), put
\[
 \ell_{\alpha,\beta}=c+d\alpha-\beta(a+b\alpha).
\]
For each source eigenvalue, choose a nonzero constant left eigenvector \(u\) of \(A\). The first identity in (2) gives
\[
 (uQ)\big((c+d\alpha)I-(a+b\alpha)B\big)=0.
\]
Multiply by the adjugate of the parenthesized matrix. Its entries are degree \(n-1\) polynomials in the four variables of \(R\). This derives \(\det((c+d\alpha)I-(a+b\alpha)B)\,(uQ)=0\). Multiplying by \(Z\) gives each entry of the same determinant times \(u\), using \(QZ=I\). A nonzero entry of \(u\) therefore gives the determinant itself as a derived line. The total degree is at most \(n+4\). This determinant is \(\prod_\beta \ell_{\alpha,\beta}^{m_\beta}\), with algebraic multiplicities \(m_\beta\). For every target eigenvalue \(\beta\) the same argument using a nonzero right eigenvector \(v\) of \(B\), \((E-\beta D)Qv=0\), its adjugate and \(ZQ=I\) yields \(\prod_\alpha \ell_{\alpha,\beta}^{m_\alpha}\).

Here is the composition rule for a product of linear factors. If \(\prod_i f_i=0\) has been derived, and for each listed factor \(f_i\) there is a refutation with that one additional axiom, then remove factors in order. To remove \(f_i\), reproduce the conditional derivation multiplied by the product \(g\) of just the remaining factors. Each original axiom times \(g\) is available by multiplication. The extra axiom times \(g\) is the current derived product. The multiplied final constant is \(g\). Repetition derives \(1\). Repeated factors may be removed one at a time. A conditional derivation whose lines have degree \(d_0\) is lifted with degree at most \(d_0+\deg g\). This works for ordinary PC even when a line's degree comes from cancellation, since the multiplied derivation retains its actual lines. The rule also works with already chosen spectral equations as additional axioms.

This proof uses the complementary-state method of Anthropic's fourth lattice paper in a purely algebraic setting. Here a finite product certifies that the states exhaust the possibilities, and a verification on each state yields an exact refutation. The lift is a PC inference implemented by monomial multiplication. [Anthropic, paper 4, §§3–5](https://github.com/anthropics/formal-math/blob/487d55985d80f85f6b749248c513ec43eae38336/lattices/papers/04-pke-from-gapsvp-classical.pdf)

## Case I. At least one spectrum has three distinct points

Select three distinct eigenvalues on that side, and branch on the three corresponding derived determinant products. Each leaf imposes three linear equations \(\ell_{\alpha,\beta}=0\). Two distinct source lines cannot be assigned to the same target line, since the nonzero row \((-\beta,1)\) would then have zero product with \(R\), in contradiction to \(RR'=I\). A repeated source with two distinct targets similarly forces \(R(1,\alpha)^{\mathsf T}=0\), contradicting \(R'R=I\). Each of these contradictions is a derivation in degree two by linear combination and the specified inverse equations.

When both triples are distinct, there is a unique projectivity taking one ordered triple to the other. Concretely, taking the first two input points to the two coordinate lines normalizes the third to their sum by separate nonzero rescalings. Applying this to each triple exhibits an invertible representative \(R_0\), and shows that the three linear equations have solution space \(K R_0\) in the four entries of \(R\) over our current algebraically closed coefficient field. They therefore derive linear equations \(R=tR_0\), where \(t\) is a constant multiple of one entry. The inverse equation derives \(t\tau=1\) for a linear form \(\tau\) in \(R'\).

Set \(D_0=a_0 I+b_0 A\) and \(E_0=c_0 I+d_0 A\) using the entries of \(R_0\). If \(D_0\) is singular, a nonzero left null vector applied to \(tD_0 Q=W\) forces the same row of \(W\) to vanish, contrary to \(WP=I\). If \(D_0\) is invertible, equation (2) gives \(t(E_0 Q-D_0 Q B)=0\). Multiply by \(\tau\) and subtract the linear polynomial times \(t\tau-1\). This derives
\[
 (D_0^{-1}E_0)Q=QB .
\tag{3}
\]
Thus the remaining condition is ordinary similarity, with the literal inverse equations for \(Q,Z\).

Write \(A'=D_0^{-1}E_0\). If (3) has an invertible solution, taking \(R=R_0\) and \(P=(D_0Q)^{-1}\) produces the original equivalence, contrary to hypothesis. Hence \(A'\) and \(B\) have different Jordan rank profiles. Fix \(\lambda,k\) with different dimensions of \(\ker(A'-\lambda I)^k\) and \(\ker(B-\lambda I)^k\). From (3) the corresponding intertwining of these powers follows by constant linear combinations. The reverse intertwining follows from (3) by multiplying by \(Z\) on both sides and subtracting inverse equations, in degree three, followed by constant linear combinations. In adapted bases this gives linear lines asserting that \(Q\) and \(Z\) carry each chosen kernel to the other. The rectangular inverse refutation below finishes the branch.

## Case II. Both spectra have at most two points

Branch on the source and target products for every distinct eigenvalue, at most four products. Remove collisions as before. The choices now supply a bijection between the two spectra, since every point on both sides has a prescribed mate and any conflicting pair is a collision. If all matched eigenvalues have the same kernel dimensions of every positive power, choose a projectivity matching the one or two points. Its denominators \(a+b\alpha\) at the source eigenvalues are nonzero because the target points are finite. With \(C=A-\alpha I\), the transformed operator \(D^{-1}E\) satisfies
\[
 D^{-1}E-\beta I=(d-\beta b)D^{-1}C .
\]
The scalar here is nonzero by invertibility of \(R\) and the spectral equation. The commuting invertible factor preserves the kernel dimensions of all powers. Consequently \(D^{-1}E\) is similar to \(B\), yielding an equivalence as in Case I. Therefore a negative instance has a matched pair with unequal kernel dimensions at some power \(k\).

We now derive the needed linear kernel constraints while \(R\) still varies. Put \(C=A-\alpha I\), \(J=B-\beta I\), \(h=d-\beta b\), and \(\delta=a+b\alpha\). The spectral equation gives \(E-\beta D=hC\) and \(D=\delta I+bC\). The two linear relations
\[
 R(1,\alpha)^{\mathsf T}=\delta(1,\beta)^{\mathsf T},\qquad
 (-\beta,1)R=h(-\alpha,1)
\]
give inverse scalars \(\delta\delta'=1\), \(hh'=1\), with \(\delta'\) and \(h'\) linear in \(R'\), by the first coordinate on the left after \(R'\), and the second coordinate on the right after \(R'\), respectively. Each derivative consequence costs at most degree two. Equation (2) gives
\[
 h C Q = D Q J,\qquad h P C= J P D .
\tag{4}
\]
For each \(i\), derive \(C^i Qv=0\) on a constant basis of \(\ker J^i\). The case \(i=0\) is vacuous. From (4), \(h C^i Qv=D C^{i-1} QJv\), since \(D\) commutes with \(C\). The right side vanishes by the preceding derived lines as \(Jv\in\ker J^{i-1}\). Cancel \(h\) using \(h'\) and \(hh'-1\). Every induction step has constant degree, independent of \(i\), because the conclusion is again linear. Similarly derive \(J^i P w=0\) on \(\ker C^i\). The second identity of (4) after applying \(J^{i-1}\) gives
\[
 \delta J^i P w=h J^{i-1}P Cw-b J^i P Cw=0 .
\]
Both terms vanish by the preceding step, and \(\delta\) cancels with \(\delta'\). Now \(Z=PD\) from (1), and \(D\) preserves \(\ker C^i\). The lines for \(P\) on that kernel and the degree-two relation \(Z=PD\) give the linear lines \(J^i Zw=0\). In both inductions, moving \(\ell_{\alpha,\beta}\) from an expression is a degree-bounded combination of the branch equation with the indicated entries. All constants and changes of basis occur only as coefficients. The derived linear lines therefore certify both kernel inclusions for \(Q,Z\), in constant degree.

## Rectangular inverse endgame

On the two kernels, restrict \(Q,Z\) to the rectangular blocks \(Q_0,Z_0\). The zero-block lines and the two full inverse equations imply \(Q_0 Z_0=I_r\) and \(Z_0Q_0=I_s\), where \(r,s\) are the two unequal dimensions. In characteristic zero or characteristic greater than \(n\), subtract the traces, which agree identically on the left, to get a nonzero constant. In any characteristic, choose a principal minor of size \(\min(r,s)+1\) on the larger identity. The determinant of that minor of the matrix product is identically zero by Cauchy–Binet. Expand the difference from the determinant of the identity minor by telescoping one entry at a time. This derives a nonzero constant with degree at most \(2(\min(r,s)+1)\) from the rectangular equations. Adapted-basis entries are linear forms in the original matrix variables. Expansion in PC is permitted and the stated degree is unchanged.

## Degree, size and descent

The outer composition lifts over at most four products, each of degree \(n\). The fixed-width expansions, kernel inductions and inverse calculations have constant degree before the terminal rectangular inverse refutation. The bound \(8n+30\) suffices, including product derivations. This is a degree bound over the base field as well. To see this and the stronger size claim, describe an ambient monomial space \(M\). For degree alone take all monomials through the degree bound. For the size assertion, use the same degree bound but permit total degree at most a fixed constant in the entries of \(P,Q,W,Z\). In large characteristic all branch endgames use the trace, and the entire proof fits the latter space. The only high-degree multipliers are determinants, adjugate coefficients, or residual factor products in the four entries of \(R\). The entries of \(R'\) can also be counted among the eight unrestricted-degree entries without affecting polynomial dimension. Each intermediate line produced by implementing polynomial multiplication also meets these separate degree bounds. Normalizing input pencils and adapting bases use linear substitutions within each corresponding variable block, so they preserve these two bounds.

For this fixed monomial space, start from the \(K\)-span of the inputs in it and iterate adjoining all \(x f\) with \(f\) in the current span and \(xf\in M\), for each variable \(x\). The condition \(xf\in M\) is intersection with a linear coordinate subspace. This iteration computes exactly the lines derivable while staying in \(M\). Sums, intersections and coordinate maps commute with field extension. Thus the span over \(K\) contains \(1\) whenever it does over the closure. When \(\dim M\) is polynomial, a stage can be implemented by Gaussian elimination on derived bases of the intersections, followed by individual variable multiplications and linear combinations. The number of stages is at most \(\dim M\), the number of variables is \(O(n^2)\), and each basis change costs polynomially many monomial occurrences. This gives the claimed polynomial sparse size over \(K\) with no assumption on the degree of a splitting field.

## Linear lower bound in every fixed positive characteristic

Fix \(p\), let \(g=p^a\ge2\) and \(r=2g,\ s=3g\). In dimension \(r+s\) take the complementary diagonal projections \(A_0=\operatorname{diag}(I_s,0_r)\) and \(B_0=\operatorname{diag}(I_r,0_s)\). The ordinary similarity system for this pair restricts by setting off-block coordinates to zero and identifying the two rectangular blocks with shared inverse matrices. Every original line maps to a line of no greater degree. Each input maps to zero or a rectangular inverse axiom. The resulting two-sided \(r\)-by-\(s\) inverse system has degree \(\min(r+2,2p^{v_p(s-r)})=2g\) by the cited rectangular inverse theorem.

Adjoin one common zero block to each projection, giving \(A=A_0\oplus 0\), \(B=B_0\oplus 0\), and consider \((I,A),(I,B)\). In the projective spectra the multiplicities are \(\{s,r+1\}\) versus \(\{r,s+1\}\), which differ as multisets since \(s>r\). A projectivity would preserve these multiplicities, so the pencils are geometrically nonisomorphic. In their literal tensor system specialize the third matrix and inverse to the identity, set \(P=X\oplus 1\), \(Q=Y\oplus 1\) with \(X,Y\) inverse similarity variables, and their inverse variables to \(Y\oplus1,X\oplus1\). The only action input outside the inverse axioms becomes \(X A_0 Y-B_0\), derivable as \((X A_0-B_0X)Y+B_0(XY-I)\) with degree two. Thus the pencil refutation cannot have degree smaller than \(2g\). Padding by further common zero blocks up to the next available power of \(p\) maintains unequal multiplicity multisets, has the same specialization, and gives a linear lower bound as a function of arbitrary sufficiently large \(n\) for fixed \(p\). More explicitly, for any \(n\) choose the largest \(g=p^a\) with \(5g+1\le n\), and put all \(n-5g\) added zero coordinates into the common block. The larger-multiplicity target has \(s+(n-5g)\) and exceeds both multiplicities on the other side. This proves the worst-case statement.

## Arbitrary pencils over a finite field with field equations in just the mixing mode

Let the common format be \(\ell\times m\times r\) over \(\mathbb F_q\). Add \(x^q-x=0\) only for the \(r^2\) entries of the third forward matrix \(R\). Then every pair that is nonisomorphic over \(\mathbb F_q\) has an ordinary PC refutation of degree
\[
 (q-1)r^2+\max(\ell+m+2,4).
\]
This covers singular and rectangular pencils and any number of slices. It also covers pairs that become isomorphic after scalar extension. The degree estimate pertains to this hybrid system and uses field equations only on the mixing matrix.

Apply the complementary-product inference to the factors \(x-a\) of \(x^q-x\) for each third-mode entry. A singular assignment \(R_0\) is refuted by a nonzero null row and the third inverse equation. At an invertible assignment, the conditioned action equations are \(P C_i Q=B_i\), where \(C_i\) are the linear combinations with the given scalar coefficients. Multiplication on the right by \(Z=Q^{-1}\), followed by subtraction of the corresponding inverse equations, derives the linear arrows \(P C_i=B_iZ\) in degree at most four, including the conditioning substitution. These are the quiver representation isomorphism equations for two vertices and \(r\) labelled arrows, with forward maps \(Z,P\) and their inverses from the raw equations. An isomorphism over an extension of \(\mathbb F_q\) would give an isomorphism after restriction of scalars of equal multiples of both representations. Krull–Schmidt cancellation would then give one over \(\mathbb F_q\), contradicting the negative instance. Thus the leaf is geometrically negative and the ordinary diagram proof-degree theorem bounds its refutation degree by \(\max(\ell+m+2,4)\). Replacing the diagram inputs by the derived lines preserves this bound. The outer factors add at most \((q-1)r^2\). [Grochow–Qiao on strict equivalence](https://arxiv.org/abs/1907.00309) · [Portfolio exact diagram proof degrees](https://github.com/Dugongue/MathProofs/blob/main/MatrixInverseAxioms/QuiverProofDegree.md)
## Proof scope

The degree theorem is for geometric nonisomorphism of regular square pencils and ordinary Polynomial Calculus on the original equations. It includes nonsimple spectra and finite fields when geometric nonisomorphism is the negative condition. The finite-field theorem also includes singular pencils and geometric positive pairs under the specified third-mode equations. The formal companion checks a matrix identity underlying the kernel transport. The written PC construction supplies the complexity theorem.
