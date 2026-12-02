# Sparse real Sum of Squares for all matrix pencils

**Theorem.** Let $A,B$ be nonisomorphic real $m\times n\times2$ tensors, with arbitrary rectangular shapes and arbitrary Kronecker blocks. Their literal tensor-isomorphism equations with two-sided named inverses have a static real Sum of Squares refutation of polynomial expanded monomial size in $m+n+1$. At most one squared polynomial is needed, and it uses only the eight entries of the two-by-two slice witness and its inverse. The multipliers of the original equations have bounded degree in all other witness entries. No new variables or inversion rule are used. When the input pencils are geometrically nonisomorphic over a field of characteristic zero, there is a polynomial-size static ordinary Nullstellensatz refutation over the input field. For rational geometric negative instances a rational refutation can be found in deterministic polynomial bit time.

The real statement includes pairs with a complex transporter but no real one, and removes the real-projective-frame and spectrum restrictions in the portfolio's proposed milestone. The construction uses projective frames for the Möbius action, then separates its real and conjugate-paired spectral assignments inside the raw equations. Real coefficients are charged by expanded monomial occurrences. A polynomial bit bound for rational coefficients in the real-only case is not claimed. [Literal encoding, Galesi–Grochow–Pitassi–She, §2.2](https://arxiv.org/html/2305.19320#S2.SS2) · [Prior polynomial sparse PC+INV theorem for geometric pencils](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseSecondRound/AllMatrixPencils.md).

## 1. Conjugation turns a pair of incompatible branches into one real square

Work in a real polynomial ring modulo the ideal $I$ of the original equations, and complexify. Suppose finitely many polynomial representatives $e_t$ give pairwise orthogonal idempotents modulo $I_{\mathbb C}$ and sum to one. Suppose complex conjugation permutes the representatives. For a conjugate pair $e,\overline e$ with different labels,
$$
 -(e+\overline e)\ \equiv\
 \left(\frac{e-\overline e}{i}\right)^2\pmod {I_{\mathbb C}}.
$$
The polynomial on the right is the square of a real polynomial. The difference on both sides is a real ideal element: explicitly, expand the square using $e^2-e$, $\overline e^{\,2}-\overline e$, and $e\overline e$. The real part of any ideal representation is a real representation of that same difference since the original equations have real coefficients. A fixed idempotent $e_t$ can instead be eliminated by an ordinary ideal proof $e_t\in I_{\mathbb C}$, then taking the real part. Summing one contribution per orbit gives a real Sum of Squares refutation of the original equations. The real square roots from distinct conjugate pairs are orthogonal modulo the ideal, since their expanded products contain only products of distinct gates. Hence the sum of the real square roots, squared, is congruent to the sum of their squares. One square suffices, and this calculation involves only quadratic products of the gate polynomials.

In this proof, equality modulo equations always comes with an ideal identity. Multiplying an identity by a displayed polynomial multiplies its equation multipliers by the same polynomial. If a matrix power is evaluated using an identity $U R=R V$ between rectangular matrices, the exact telescoping formula is
$$
 U^jR-RV^j=\sum_{i=0}^{j-1}U^{j-1-i}(UR-RV)V^i.
$$
All repeated factors in applications of this formula below are either constant matrices or polynomials in the eight slice variables. Replacing a factor by another modulo the equations can also be expanded by a one-factor-at-a-time product difference. These rules will be used to bound static certificate size, not just the length of a dynamic proof.

## 2. Spectral gates of square regular pencils

Choose a nonsingular leading slice in each regular pencil, using a fixed ground-field coordinate change, and normalize both to the form $(I,D_A)$ and $(I,D_B)$. These fixed changes are invertible linear substitutions in the large witnesses and a fixed invertible linear substitution in the slice witness. They preserve the two-sided inverse model and will preserve polynomial expanded size because the large degrees stay bounded.

Write the real or characteristic-zero raw equations as
$$
 PGQ=I,\qquad PHQ=D_B,\qquad
 G=aI+bD_A,\quad H=cI+dD_A,\quad
 Z=\begin{pmatrix}a&b\\c&d\end{pmatrix},
$$
with witnesses $P,Q,Z$ and their named inverses $P',Q',Z'$. Here $Q$ incorporates the transpose in the original tensor action. Multiplying the cubic equations by $Q'$ and using $QQ'=I$ gives $PG=Q'$ and $PH=D_BQ'$. In particular $D_BPG=PH$ is a bounded-large-degree identity modulo the raw equations.

Fix an eigenvalue $\lambda$ of $D_A$ in a splitting field and a nonzero constant eigenvector $w$, and put $v=a+b\lambda$, $u=c+d\lambda$. The prepared equation gives $vD_BPw=uPw$. If $f_B$ is the monic minimal polynomial of $D_B$ of degree $N$, iterating and applying its homogeneous coefficients gives
$$
 f_B^{\rm hom}(u,v)Pw=0.
$$
Multiplying by $P'$ and applying a fixed row taking $w$ to $1$ gives $f_B^{\rm hom}(u,v)=0$. These are static ideal identities by the telescoping formula, with only one final multiplication by $P'$.

From $Z'Z=I$, the first component on $(1,\lambda)^{\mathsf T}$ gives $p v+q u=1$, with $p,q$ linear in $Z'$. Write
$$
 f_B^{\rm hom}(u,v)=u^N+v E,\qquad
 (pv+qu)^N=q^N u^N+v F.
$$
The polynomial $\nu=F-q^N E$ satisfies $v\nu=1$ modulo the raw equations, by these exact expressions. It follows that $f_B(\xi)=0$ for $\xi=\nu u$, by multiplying the homogeneous identity by $\nu^N$ and replacing $v\nu$ by one. All these coefficients are polynomially bounded in small-variable degree.

Factor $f_B=\prod_\mu (X-\mu)^{h_\mu}$ over a splitting field. Let $L_\mu(X)$ be the Chinese-remainder representative of degree less than $N$ that is one modulo $(X-\mu)^{h_\mu}$ and zero modulo the other factors. Put $e_{\lambda,\mu}=L_\mu(\xi)$. Evaluation makes these elements orthogonal idempotents modulo the raw equations. They sum to one even before quotienting since their univariate representatives do. Moreover
$$
 e_{\lambda,\mu}\,(u-\mu v)^{h_\mu}=0
$$
modulo the raw equations, by multiplying the univariate primary identity by $v^{h_\mu}$ and using $v\nu=1$. These gate identities use only polynomial operations in the eight small variables on the already exhibited equation multipliers.

Choose an anchor set of all distinct source roots if there are at most two. For the real theorem choose a conjugation-stable set of three or four when there are at least three. Use three real roots if available, one real root and a nonreal pair if available, or two conjugate pairs otherwise. For the geometric theorem any three distinct roots suffice. A branch $t$ assigns a target root $\mu_i$ to each anchor $\lambda_i$, and its idempotent is $e_t=\prod_i e_{\lambda_i,\mu_i}$. Different branches are orthogonal because some anchor choices differ. Their sum is identically one. In the real construction the CRT formulas and the definition of $\nu$ commute with conjugation, so conjugation permutes the branch representatives. There are at most $N^4$ branches. In a conjugation-fixed branch, the chosen correspondence respects conjugation. The remaining branches can already be eliminated by Section 1.


## 3. Exact primary matching on a branch

Work modulo the raw equations and the branch assumptions $\ell_i^{h_i}=0$, where for one chosen pair $\lambda,\mu$ we write $\ell=u-\mu v$ and $h=h_\mu$. Let $\chi=d-\mu b$. The row $(-\mu,1)Z$ equals $\chi(-\lambda,1)+(\ell,0)$. Multiplying by $Z'$ and using its second coordinate gives $\chi\eta+\ell\zeta=1$ with $\eta,\zeta$ linear in $Z'$. Thus $\chi$ is a unit with polynomial inverse $\eta\sum_{j<h}(\ell\zeta)^j$. The difference from one upon multiplication by $\chi$ is an explicit multiple of $\ell^h$ and the raw inverse equation. All the displayed factors are small-variable polynomials.

Use constant generalized eigenspace decompositions into the source $\lambda$ primary space and its complement, and into the target $\mu$ primary space and its complement. On the source primary space write $D_A=\lambda I+N_A$ with $N_A$ nilpotent. There $G$ has the polynomial inverse
$$
 R=\nu\sum_{j=0}^{n-1}(-b\nu N_A)^j,
$$
using $v\nu=1$ and $N_A^n=0$. On the corresponding columns $P_\lambda$, the prepared equation is
$$
 (D_B-\mu I)P_\lambda=P_\lambda(\ell I+\chi N_A)R .
$$
The small matrix on the right has its $(h+n)$th power zero modulo the branch equation. Indeed, all three factors $\ell I$, $N_A$, and $R$ commute, and every surviving binomial term contains $\ell^h$ or $N_A^n$. The telescope gives $(D_B-\mu I)^{h+n}P_\lambda=0$. Apply the fixed inverse of this power on the target complement to conclude that $P$ maps the source primary space into the target primary space.

For the opposite off-block $K$ from the source complement into the target primary space, let $N_C=D_A-\lambda I$ on that complement and $N_B=D_B-\mu I$ on its primary space. The prepared equation gives
$$
 N_B K G_C=K(\ell I+\chi N_C).
$$
Here $N_C$ is a constant invertible matrix. The right factor has a finite geometric-series inverse using the polynomial inverse of $\chi$ and $\ell^h=0$. Denote it by $M$. Successively using $K=N_B K G_C M$ gives $K=N_B^n K (G_C M)^n=0$. This is another telescope, with no repeated large factor.

Consequently the primary blocks $P_0,P'_0$ have both rectangular inverse products equal to the appropriate identities. These follow from the corresponding diagonal blocks of $P'P=I$ and $PP'=I$ after deleting terms with certified zero off-blocks of $P$. When the primary dimensions differ, taking traces and using $\operatorname{tr}(P'_0P_0)=\operatorname{tr}(P_0P'_0)$ refutes the branch. Otherwise they are both the positive source primary dimension $s$. Taking the trace of the first primary intertwiner conjugated by $P'_0$ gives
$$
 0=\operatorname{tr}(N_B)
   =\ell\operatorname{tr}(R)+\chi\operatorname{tr}(N_A R)
   =s\ell\nu.
$$
The last equality uses zero traces of positive powers of the constant nilpotent $N_A$. Divide by $s$ in characteristic zero and multiply by $v$ to derive $\ell=0$ exactly. These trace identities use only a bounded number of factors in large witnesses. The iterated off-block eliminations used only small-variable powers.

## 4. Refuting all remaining branches

If two distinct source anchors map to the same target $\mu$, the two exact linear anchor equations force $(-\mu,1)Z=0$, since the two source column representatives are linearly independent. Multiplying by $Z'$ contradicts the nonzero row $(-\mu,1)$. Hence we may assume all selected target roots are distinct.

If there are at least three anchors, the linear correspondence conditions in the entries of $Z$ have solution space either zero or the line of multiples of one invertible matrix $Z_0$. Indeed, three pairs of distinct projective points determine a unique projective transformation, and their linear conditions already cut out that line. A possible fourth anchor either preserves the line or excludes it. The exact anchor equations imply $Z=0$ in the zero case, contradicting $ZZ'=I$. In the one-dimensional case they imply $Z=\gamma Z_0$ with $\gamma$ a fixed linear function of the entries of $Z$. These implications use constant linear combinations of the exact anchor equations. For a conjugation-fixed branch the solution line is conjugation invariant, so $Z_0$ can be taken real by taking a nonzero real or imaginary part of any generator. In that case $\gamma$ may also be taken real. The geometric certificate uses $Z_0$ over the splitting field. The first diagonal entry of $ZZ'=I$ gives a polynomial inverse of $\gamma$.

Write $G_0,H_0$ for $G,H$ evaluated at $Z_0$. If $G_0$ is singular, pick a nonzero constant kernel vector $w$ and apply $PG=Q'$ to it. The result $Q'w=0$ contradicts $QQ'=I$. If $G_0$ is invertible, cancel $\gamma$ in $D_BPG=PH$ and right multiply by $G_0^{-1}$ to obtain the constant similarity system
$$
 D_B P=P C_0,\qquad C_0=H_0G_0^{-1}.
$$
If the two constant matrices are not similar, there is a polynomial $p$ of degree at most $n$ for which the kernels of $p(D_B)$ and $p(C_0)$ have different dimensions. This is rational canonical form, or the Jordan rank tests over a splitting field. Over the reals one can use powers of real primary irreducibles. The original and reverse intertwiner imply both kernel containments by the telescope and multiplication by $P'$. Taking the trace of the two restricted inverse products contradicts the dimension difference. Otherwise an actual similarity together with $Q=G_0^{-1}P^{-1}$ gives an actual transporter with slice matrix $Z_0$, contradicting the chosen negative instance. This argument chooses a fixed kernel discrepancy for each negative branch.

If there are only one or two anchors, they comprise the full source spectrum. The preceding primary dimension comparisons already refute the branch unless the target primary spaces at the distinct chosen roots account for its whole dimension. On a corresponding block use the exact identity $\ell=0$ to write
$$
 N_B P_0=P_0 N_A U,\qquad U=\chi R.
$$
The small polynomial matrix $U$ commutes with $N_A$ and has a small polynomial inverse. The $j$th powers give $N_B^jP_0=P_0 N_A^j U^j$. This maps the kernel of $N_A^j$ into that of $N_B^j$, and the reverse containment under $P'_0$ follows by multiplying by the named inverse block and $U^{-j}$. Two-sided restriction and trace refute any difference of the two kernel dimensions. Otherwise the full Jordan data match at all the chosen correspondences.

At most two distinct projective points can be carried to their distinct targets by an invertible projective map. In a conjugation-fixed real branch the map can be taken real. Real points can be carried to real points by sending a real projective frame, and for a conjugate nonreal pair an affine map $z\mapsto rz+s$ with $r,s$ real and $r\ne0$ sends it to the chosen pair in either order. On each corresponding primary block an invertible Möbius transformation preserves Jordan type: subtract its value at the eigenvalue and factor the transformed matrix as the original nilpotent times an invertible function of it. The target eigenvalues are finite in the chosen chart, so all denominators on the source blocks are invertible. It follows that a comparison passing all the Jordan tests has an actual transporter, which is impossible for the corresponding negative instance. Thus each remaining branch has a displayed ideal refutation.

Multiply each branch's ideal identity for $1$ by its gate $e_t$. The gated extra assumptions $e_t\ell_i^{h_i}=0$ already have identities using the original equations by Section 2. Substituting these identities therefore proves $e_t$ in the original ideal. For real instances only the conjugation-fixed branches require this calculation, and Section 1 supplies the other branches as real squares. For geometric negative instances all branches can be eliminated by ordinary ideal identities.


## 5. Rectangular and singular pencils

Here $A(z)=xA_0+yA_1$, $B(z)=xB_0+yB_1$, with $z$ a formal tag for taking coefficients. The cubic equations and $QQ'=I$ give
$$
 P A(Z^{\mathsf T}z)=B(z)Q'.
$$
Let $M_A^j$ be the constant coefficient map sending a vector-valued homogeneous form $v(z)$ of degree $j$ to $A(z)v(z)$ of degree $j+1$, and define $M_B^j$ similarly. Write $S_j(Z)$ for substitution by $Z^{\mathsf T}$ in degree $j$. Naturality gives
$$
 (P\otimes S_{j+1}(Z))M_A^j
 = M_B^j(Q'\otimes S_j(Z)).
$$
The two changes on the coefficient spaces have named inverses $P'\otimes S_{j+1}(Z')$ and $Q\otimes S_j(Z')$. Their inverse relations follow from composition of substitution and the original inverse equations, telescoping the comparisons of the small-matrix polynomial entries. The matrices have polynomial dimensions and small-variable degrees for $0\le j\le D$, where $D=\max(m,n)$.

The two directions of this intertwining show that the changes on the domain send the constant kernels into one another. To extract each containment algebraically, any fixed quotient map killing the kernel of $M_B^j$ factors through $M_B^j$, so one may multiply the coefficient equation by a constant matrix. The reverse containment follows by multiplying by the named coefficient-space inverses. Restricting the two inverse products to the constant kernels and taking traces refutes unequal dimensions in characteristic zero without INV. The same method applies to the transposes. These comparisons certify both minimal-index multisets. Indeed a right Kronecker block of index $s$ contributes $\max(0,j-s+1)$ to the degree-$j$ kernel, by the monomial kernel vector of the standard block. The regular and left singular blocks contribute zero. Second differences recover the multiplicities, and $s\le D$. Transposition gives the left indices. [Kronecker form and minimal bases](https://gauss.uc3m.es/fdopico/papers/laa2013-speceq.pdf).

Assume the minimal-index multisets match. For either pencil $C$, let $V_C^R$ be the span of the coefficients of the vectors in $\ker M_C^D$ and let $W_C^R=C_0V_C^R+C_1V_C^R$. On the right singular summands the standard kernel vectors have coefficients spanning the source, even after multiplication by a monomial in the padding degree. The two slices span the target there. Thus these spaces are exactly the source and target of the sum of right singular blocks. The primal annihilators
$$
 V_C^K=(W_{C^{\mathsf T}}^R)^\perp,\qquad
 W_C^K=(V_{C^{\mathsf T}}^R)^\perp
$$
cut out the right and regular summands, excluding the left singular summands. The induced pencil from $V_C^K/V_C^R$ to $W_C^K/W_C^R$ is its regular part.

For use in the raw equations the following containments have static ideal identities. The kernel containment in degree $D$ says that coefficients of $(Q'\otimes S_D(Z))v$ lie in $V_B^R$ for every fixed $v\in\ker M_A^D$. Undo $S_D(Z)$ with its named small-matrix inverse and take the coefficient spans to obtain $Q'V_A^R\subseteq V_B^R$. For $W_A^R,W_B^R$, apply $P A(Z^{\mathsf T}z)=B(z)Q'$ on the source span, project modulo $W_B^R$, and untwist the two coefficient equations by $Z'$. This gives $PW_A^R\subseteq W_B^R$. Reversing gives the inverse containments for $Q,P'$. Applying the same reasoning to the literal transpose action and taking primal annihilators gives the containments for $V^K,W^K$ in both directions. No iteration uses a large-variable multiplier.

Fixed bases adapted to these flags make the witness blocks triangular. The indicated diagonal blocks give linear expressions for the regular quotient witnesses and their named inverses. Their two-sided inverse products are the corresponding blocks of the original inverse products after deleting the certified off-block zeros. The regular quotient intertwiner is the corresponding block of the prepared equality, and its cubic equations follow by multiplying by the quotient inverse. These substitutions have bounded large degree and polynomial small degree. They lift the regular certificate to the original equations.

Matching left and right singular Kronecker blocks are unaffected, up to strict equivalence, by every invertible projective change of the parameter. For a left block the two-slice map is multiplication by $xs+yt$ between consecutive degrees of binary forms in $s,t$. An invertible substitution in those auxiliary forms gives the equivalence after any change of $x,y$. The right blocks are transposes. Thus any real or geometric transporter for the regular parts extends to one for the pair of full pencils, using the same slice change. If the regular parts are absent, the matching singular data already give a transporter. Otherwise the negative full instance gives a negative regular instance, so the proven regular certificate applies. This is the same Kronecker extraction as in the earlier PC+INV proof, with static trace contradictions in place of padded inversions. [Prior all-pencil reduction](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseSecondRound/AllMatrixPencils.md).

## 6. Expanded size and coefficient fields

Every ideal identity above may be tracked as a list of multipliers of the original equations and, inside a branch, at most four additional powered linear equations. All loops that can grow with the input dimensions use additions, constant linear projections, or multiplication by polynomials in the eight slice variables. Specifically these are substitution on binary forms, Cayley–Hamilton evaluation on an eigenvector, univariate CRT, the nilpotent-power telescopes, and the geometric-series inverses. The relevant exponents, matrix dimensions, and degrees in the eight small variables are polynomially bounded. For each displayed telescope one can compute the multipliers directly by the expanded sum, where the only iterated factors are small-variable polynomials or constants. A bounded number of later operations for each stage multiply these identities by a large witness or by a matrix entry of bounded degree, as in forming the prepared equality, extracting scalar components with $P'$, forming rectangular inverse restrictions, taking traces, and substituting back the quotient witnesses. These operations raise the large-variable degree by an absolute constant in total. The number of nonloop stages is bounded independently of the input. The polynomially many branches are combined by addition and multiplication by their small-variable gates. This establishes a bound on the degree of the original static multipliers, with an absolute constant for the large variables and a polynomial for the eight small variables. The number of monomials in these degree ranges is polynomial because there are only $O((m+n+1)^2)$ large variables and eight small variables. Fixed linear witness coordinate changes and linear quotient substitutions preserve such bounds. All products and sums can therefore be expanded in polynomially many monomial occurrences, including across the polynomially many original equations and gates. The square polynomials in Section 1 use only small variables. This is a static certificate bound.

For a geometric negative over a characteristic-zero field, the construction produces $1$ as an ideal combination in a finite coefficient extension. Applying a ground-field linear functional taking $1$ to $1$ to the multiplier coefficients descends the same degree support to the ground field. For rational inputs there is a direct deterministic construction over $\mathbb Q$: introduce a coefficient for each allowed monomial of each multiplier, and equate coefficients in the identity for $1$. This rational linear system has polynomially many rows and columns by the preceding bound. Solvability follows from the proof, and exact rational Gaussian elimination has polynomial bit complexity. For real-only negatives, take real parts after complex branch calculations and use the indicated real squares. The construction is over real coefficients, and does not assume that a common splitting field has bounded degree.

## 7. Real-only negative examples and evidence

Take a normalized real regular pencil with determinant eigenvalues $0,1,-1,2i,-2i$, and another with $0,2,-2,i,-i$. In the first, give the real eigenvalues $1,-1$ one size-two Jordan block each, and give the other three eigenvalues one size-one block each. In the second, give the nonreal eigenvalues $i,-i$ one size-two Jordan block each, and give the other three eigenvalues size-one blocks. The data define real $7\times7$ pencils by taking real blocks for each conjugate pair. The Möbius transformation $z\mapsto iz$ sends the first eigenvalue multiset with Jordan data to the second, so there is a complex transporter. A real projective transformation preserves the real line and cannot carry the size-two real blocks to the nonreal blocks, so no real transporter exists. Both spectra have three distinct real points and one conjugate pair. This gives an explicit case in the original milestone where ordinary Nullstellensatz is impossible and a real square is essential.

There is a rational one-square certificate for this example. Anchor only the source eigenvalue $1$, whose primary dimension is two. Each real target root $0,2,-2$ has primary dimension one and its branch is refuted by Section 3. The target minimal polynomial is $f_B(X)=X(X^2-4)(X^2+1)^2$. The gate for the two nonreal roots together and its real square root are
$$
 E(X)=\frac{X^2(X^2-4)(11+6X^2)}{25},\qquad
 s(X)=\frac{X(X^2-4)(17+7X^2)}{50}.
$$
The value and first derivative conditions at $i,-i$ and the zero values at $0,2,-2$ give $E=e_i+e_{-i}$ and $s=(e_i-e_{-i})/i$ by CRT. Direct expansion gives $s(X)^2+E(X)=f_B(X)X(49X^2-56)/2500$. Evaluating at $\xi$ and using the three rational primary-dimension identities yields the rational raw certificate with square $s(\xi)^2$.

The primary reference defines the original encoding and its open proof-size directions. The existing portfolio uses CRT and nilpotent primary transport for all-characteristic geometric PC+INV refutations, and has real certificates for single-matrix congruence. The new pieces here are the conjugation-paired square identities for the spectral assignments, ordinary characteristic-zero traces using exact two-sided inverse restrictions, and the static expanded bound for all real pencil negatives. The proof is written. [Galesi–Grochow–Pitassi–She, §7.3](https://arxiv.org/html/2305.19320#S7.SS3) · [Prior regular geometric certificate](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseSecondRound/RegularAllCharacteristics.md) · [Prior real congruence certificates](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/TensorIsomorphismFrontiers/RealCongruence.md).
