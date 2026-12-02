# Sparse finite-field refutations for harmonic pairs of pencil spectra

Let \(F=\mathbb F_q\) have odd characteristic. Write the projective eigenlines of a pencil as lines in the displayed two-dimensional slice space. Use the convention that the original forward witness \(Z\) sends a source eigenline to its assigned target eigenline. If the tensor action is written contravariantly, transpose the small witness to obtain this convention. Transposition permutes its four original entries and their field equations.

**Theorem.** Suppose the regular parts of two \(a\times b\) pencils have, respectively, the two distinct eigenlines
\[
 \{F(1,r),F(1,-r)\},\qquad
 \{E(1,\alpha),E(1,-\alpha)\},
\]
where \(r\in F^\times\), \(E=\mathbb F_{q^2}\), and \(\alpha\in E\setminus F\) with \(\alpha^q=-\alpha\). The order of the split and nonsplit inputs may be reversed. The literal tensor-isomorphism equations have a sparse PC+INV refutation of size \((a+b+\log q+1)^{O(1)}\) with field equations on the four forward slice entries alone. The size bound includes expanded monomial occurrences, every inversion annotation, all premise references, and binary exponents. Either named inverse direction per mode suffices. The rectangular and singular parts are unrestricted.

The hypotheses describe the two noncoordinate pairs harmonic relative to the two coordinate axes in the given slice spaces. Indeed the conjugate slopes of the nonsplit pair have sum zero, and the two split slopes also have sum zero. Every one of the four eigenlines is outside the coordinate axes. Thus the result applies in literal coordinates beyond the earlier condition of one split eigenline lying on an axis. For example take slopes \(1,-1\) and the roots of \(t^2-\delta\) for a nonsquare \(\delta\in F^\times\). This theorem leaves the general arbitrary-coordinate case open. [Published polynomial inversion rule](https://arxiv.org/html/2305.19320#S2.SS3) · [Earlier arithmetic pencil result](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseThirdRound/ArithmeticPencils.md)

## Regular projection and selector branches

Apply the literal geometric pencil reduction. A discrepancy in the singular minimal indices refutes in polynomial sparse size. Otherwise it yields the regular quotient equations while retaining the same original four forward slice entries. For the regular comparison, choose both distinct source eigenlines as anchors. The established primary-selector argument gives a polynomial-size partition of unity into idempotent selectors. Each selector certifies the nilpotent equations \(L_1^{h_1}=L_2^{h_2}=0\) on its branch, where \(L_i(Z)\) is the homogeneous linear equation for the assigned target line, and \(h_i\) is at most the regular side. Auxiliary constant bases used for this step affect only polynomial-degree formulas. The anchor lines below are expressed in the original entries of \(Z\). If both anchors were assigned the same target line, the established nilpotent rank argument refutes the branch. [Literal reduction for all pencils](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseSecondRound/AllMatrixPencils.md) · [Primary selectors and repeated-line refutation](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseSecondRound/RegularAllCharacteristics.md)

## Two literal binomials in each remaining branch

Write
\[
     Z=\begin{pmatrix}x&y\\z&w\end{pmatrix}.
\]
If the split input comes first, the branch assigning the source slope \(r\) to \(\alpha\) and \(-r\) to \(-\alpha\) gives the linear forms
\[
 L_+=z+rw-\alpha(x+ry),\qquad
 L_-=z-rw+\alpha(x-ry).
\]
Their half-sum is \(z-\alpha r y\). Their difference divided by \(2r\) is \(w-(\alpha/r)x\). In the other branch replace \(\alpha\) by \(-\alpha\) in both formulas.

If the nonsplit input comes first, one bijective branch has
\[
 L_+=z+\alpha w-r(x+\alpha y),\qquad
 L_-=z-\alpha w+r(x-\alpha y).
\]
Their half-sum is \(z-r\alpha y\). Their difference divided by \(2\alpha\) is \(w-(r/\alpha)x\). Again the other branch replaces \(r\) by \(-r\) in both formulas.

In every branch the coefficients of \(y\) and \(x\) in these binomials are nonzero and nonrational. Each binomial \(B\) is a constant linear combination of the two anchor forms, so \(B^H=0\) is derivable for \(H=h_1+h_2-1\). In the expansion of the \(H\)-th power every term contains \(L_+^{h_1}\) or \(L_-^{h_2}\). Since all polynomials at this step have degree \(O(a+b)\) in only four variables, expanding the multipliers and combining the lines takes polynomial sparse size.

## Removing nilpotence with the original field equations

For clarity, let \(B=u-cv\) where \(u,v\) are individual original slice variables and \(c\in E\setminus F\). For an integer \(m\ge0\) put
\[
 T_m=\sum_{\substack{0\le i<H\\i\le m}} \binom{m}{i}(cv)^{m-i}B^i.
\]
From \(B^H=0\), a binary addition chain derives \(u^m-T_m=0\) with polynomial sparse cost in \(H+\log(m+1)\). In the doubling step
\[
 u^{2m}-T_{2m}=(u^m+T_m)(u^m-T_m)+T_m^2-T_{2m},
\]
the remaining term is a sum of explicit multiples of \(B^H\) by Vandermonde's identity. For a subsequent odd step use
\[
 u^{2m+1}-T_{2m+1}=u(u^{2m}-T_{2m})+uT_{2m}-T_{2m+1}.
\]
The last two terms use Pascal's identity and \(u=cv+B\) to express their difference as a multiple of \(B^H\). All truncated products contain powers of the binomial of order at most \(2H\); all powers with large exponents are powers of monomials. Polynomial products with a known zero line \(f\) use one inversion with
\[
 A=\begin{pmatrix}1&g\\0&1\end{pmatrix},\qquad
 C=\begin{pmatrix}1+f&-g\\0&1\end{pmatrix}.
\]
Here \(AC-I=\operatorname{diag}(f,0)\) and \((CA-I)_{12}=fg\), so the cost depends polynomially on the displayed supports and binary exponent lengths.

Choose \(M=q^{2j}\ge H\) with \(j\ge1\) minimal. In characteristic \(p\), the intermediate coefficients \(\binom Mi\) for \(0<i<H\) vanish, and \(c^M=c\). The binary chain therefore gives \(u^M-cv^M=0\). The individual \(q\)-field axioms yield \(u^M-u=v^M-v=0\) by accelerated monomial powering and telescoping. Subtract them to get \(u-cv=0\). The same chain with \(H=1\) and \(M=q\) gives \(u^q-c^qv^q=0\), hence \(u-c^qv=0\). Subtract the two linear lines. Since \(c^q\ne c\), this gives \(v=0\), and then \(u=0\).

Applied to both binomials, this derives \(x=y=z=w=0\) on the branch. The named inverse equation then gives \(1=0\). Throughout the high-degree steps only powers of original individual entries have large exponent. In particular, no high power is substituted through a change of slice basis.

Gate these branch refutations with the established idempotent selectors. For any inversion with matrices \(A,C\) inside a branch with selector \(e\), use \(I+e(A-I)\) and \(I+e(C-I)\). The product-minus-identity formula is
\[
 e(AC-I)+(e^2-e)(A-I)(C-I).
\]
This gives the gated premise and conclusion with polynomial overhead. Sum the derived zero selectors to obtain \(1=0\). Coefficient extensions descend by regular multiplication matrices for every inversion assignment and linear expansion for the ordinary steps. The quadratic eigenline extension and the auxiliary field extensions in the established projection and selector proofs have polynomial degree. All annotations and supports therefore remain polynomial. The result is a written proof.

## What the literal binomial mechanism covers

For a bijective branch, let \(V,W\) be the target and source eigenbasis matrices, with both entries of each basis vector nonzero. The solution space of the two anchor linear equations is
\[
             Z=V\operatorname{diag}(s,t)W^{-1}.
\]
Each raw entry restricts to a linear form with two nonzero coefficients in \(s,t\). Two entries in the same row cannot be proportional because the corresponding columns of \(W^{-1}\) are independent, and two entries in the same column cannot be proportional by independence of the rows of \(V\). Proportionality of two opposite entries says that a ratio of products of opposite entries of the split eigenbasis equals a ratio, or reciprocal ratio, for the nonsplit eigenbasis. The former lies in \(F^\times\). Frobenius swaps the columns of the nonsplit basis after rescaling, so its ratio is sent to its inverse. That ratio is never \(1\) by invertibility and consequently it must be \(-1\). This also forces the ratio on the split side to be \(-1\). In odd characteristic the ratio condition is exactly the pair of opposite-slope assumptions above. Thus a noncoordinate branch that does not satisfy this condition requires a different argument from producing a binomial linear combination of its two anchor equations.
