# Special-linear comparison of balanced associative multiplication tensors

Fix a finite field \(F=\mathbb F_q\). The inputs are raw multiplication-isotope tensors in square format. A multiplication isotope is an arbitrary independent change of coordinates in the three modes of a finite-dimensional unital associative multiplication. The results below give deterministic polynomial-time same-field many-one reductions for stated source families, with arbitrary raw targets. Their algebraic ingredients are written proofs.

## 1. Exact calibration of all three raw determinant constraints

Recover the algebras \(A,B\) and invertible maps \(F_i,G_i\) from each raw role into its algebra, so \(F_3T(x,y)=F_1x\cdot F_2y\) and analogously for \(S\). The known constructive recognition uses the fixed-label endomorphism algebra
\[
\{(P,Q): QM(u)=M(u)P\ \text{for every slice }M(u)\}
\]
and the two module-isomorphism tests with its regular representation. A unital multiplication has injective slice map and satisfies these tests. Conversely the resulting square frames put the slices into the regular commutant, which is the opposite multiplication algebra. This gives all three coordinate maps in deterministic polynomial time over a fixed field. The argument uses associative multiplication and permits noncommutative algebras. On the local subclass there is an elementary alternative. The nonunits in a local finite-dimensional algebra form its radical, a proper vector subspace. Hence in each raw input role one can find an invertible slice by scanning its basis. If \(L=T(u_0,-)\) and \(R=T(-,v_0)\) are invertible, set \(x*y=T(R^{-1}x,L^{-1}y)\) on the raw output space. This has unit \(T(u_0,v_0)\), and is isomorphic to the promised algebra. Associativity, locality and the desired further conditions can then be tested. A target ordinarily equivalent to a recognized source passes every required recognition test. [Prior full frame recognition](https://github.com/Dugongue/MathProofs/blob/main/FilteredFrobeniusOrientation/FrobeniusOrientation.md) · [Brooksbank and Luks, module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf)

Use the bimap convention \(S(Px,Qy)=R T(x,y)\). For a prescribed raw determinant triple \((u_1,u_2,u_3)\), define the internal target values
\[
a_i=u_i\frac{\det G_i}{\det F_i},
\qquad d=\frac{a_1a_2}{a_3}.
\]
In particular \(u_i=1\) means the full special-linear comparison, in both covariant and bimap conventions. Passing from an internal isotope map to the original coordinates inverts these frame ratios.

An internal isotopy between associative unital algebras has the form
\[
(L_a\phi,\ R_b\phi,\ L_aR_b\phi)
\]
for an algebra isomorphism \(\phi:A\to B\) and units \(a,b\in B^\times\). In fact setting \(a=P(1)\) and \(b=Q(1)\) in the internal isotope equation gives \(R(x)=aQ(x)=P(x)b\). Left multiplication by \(a\) and right multiplication by \(b\) are invertible, which in a finite-dimensional unital algebra makes \(a,b\) units. Then \(\phi(x)=a^{-1}R(x)b^{-1}\) is unital and multiplicative. Conversely the displayed formula gives an isotopy for every such choice.

Taking all three determinants yields the following exact equivalence:
\[
\begin{aligned}
&\text{There is a transporter with raw determinant tuple }u\\
&\quad\Longleftrightarrow\quad
  a_1/d\in\det L(B^\times),\quad
  a_2/d\in\det R(B^\times),\quad
  \exists\phi:A\cong B\text{ with }\det\phi=d.
\end{aligned}
\]
Indeed the determinants of the three maps are \(l d,r d,lr d\), where \(l,r\) are the determinants of the two independent regular multiplications. For an algebra isomorphism of prescribed determinant \(d\), changing the basis of \(B\) by one diagonal map of determinant \(d^{-1}\) reduces the residual algebra question to determinant one. The determinant-one algebra comparison in turn is the full special-linear comparison of the two native multiplication tables, because their raw frames are the identity. Thus the exact unrestricted residual on this recognized family is determinant-one algebra isomorphism.

Both regular-unit determinant subgroups are computable without transporter search. Write \(B/J=\prod_i M_{b_i}(E_i)\) and let \(m_i^L,m_i^R\) be the multiplicities of the corresponding simple modules in the left and right regular modules. These multiplicities are computed on the radical layers, by applying the central quotient idempotents and dividing the dimensions by \(b_i[E_i:F]\). Left multiplication on the \(i\)-th simple has determinant \(\operatorname{Norm}_{E_i/F}(\det_{E_i}u_i)\), and the right module has the same formula. Quotient units lift, norms from finite fields are onto, and the kernel \(1+J\) acts unipotently. Hence the two regular-unit subgroups are
\[
(F^\times)^{\gcd_i m_i^L}\quad\text{and}\quad
(F^\times)^{\gcd_i m_i^R}.
\]
For a local \(B\) with residue field \(E\), both are \((F^\times)^m\) where \(m=\dim_F B/[E:F]\). The finite algebra structural computations are deterministic polynomial time at fixed characteristic. [Ivanyos and Qiao, Theorem 18](https://arxiv.org/html/1708.03495#Thmtheorem18) · [Prior étale determinant calibration](https://github.com/Dugongue/MathProofs/blob/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/WorstCaseSpecialLinearTensorIso/WorstCaseArithmetic.md) · [Prior algebra-unit formulas, D01–D04](https://github.com/Dugongue/MathProofs/blob/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/TISLAtlas200/ATLAS.md)

## 2. Applying established Frobenius determinant compilers to all three modes

A local algebra with residue field \(E\) is Frobenius exactly when its left socle \(S=\{x:Jx=0\}\) is one-dimensional over \(E\). The socle is intrinsic and is found by linear equations. Choose an \(E\)-basis \(s\) for \(S\), and choose a functional \(\tau_A\) whose restriction to \(S\) is \(\tau_A(a s)=\operatorname{Tr}_{E/F}(a)\). The associative pairing \(\beta_A(x,y)=\tau_A(xy)\) is nondegenerate. Indeed any nonzero left ideal meets the simple socle by applying successive powers of the radical, so the right kernel is zero. Use the corresponding choices at \(B\). Let \(D_A,D_B\) be the two pairing determinants in the internal algebra bases from Section 1.

For an algebra isomorphism \(\phi:A\to B\), write \(\lambda\) for the multiplier of its semilinear map on the two socle lines. By nondegeneracy \(\tau_B\phi(x)=\tau_A(vx)\) for a unique \(v\in A\). Its residue in \(E_A\) is the pullback of \(\lambda\) under the induced residue-field isomorphism, by the nondegenerate field trace pairing on the socle. Thus \(v\) is a unit, and \(\det L_v=\operatorname{Norm}(\lambda)^m\) by Section 1. The Gram equation \(\beta_B(\phi x,\phi y)=\beta_A(vx,y)\) gives
\[
(\det\phi)^2=\frac{D_A}{D_B}\operatorname{Norm}(\lambda)^m.
\]
The norm and its power can be constrained on the actual socle map with the known shared-Frobenius line construction, uniformly in the residue-field degree. Thus at fixed even \(q\) the squared prescribed determinant is exact, because squaring is injective. Section 1 gives a deterministic one-instance ordinary TI reduction for full raw special-linear comparison on all local Frobenius multiplication isotopes. The residue-field degree, each radical layer, and all three tensor dimensions may grow. [Prior local Frobenius square and norm compiler](https://github.com/Dugongue/MathProofs/blob/main/SLLocalFrobeniusTwists/Proof.md)

Over odd fields the prior square-zero and alternating-middle compilers give the same full raw conclusion on their respective source families. To summarize the exact cancellation, for a characteristic square-zero ideal \(I\) take \(N=\operatorname{Ann}(I)\). For \(I=J^k\), the left and right annihilators agree because the Nakayama automorphism preserves \(I\). Frobenius pairing makes \(I\times A/N\) a perfect pairing. Taking determinants of its relative Gram equation gives one socle norm power times a known endpoint factor for the product of the determinants on these two spaces. The full remaining determinant is the determinant on \(N/I\). A logarithmic dimension of this one space suffices for the exterior-algebra compiler. The prior paired residue twists or nondegenerate alternating quotients remove some or all of this remaining dimension. The earlier Frobenius notes bound the determinant-one algebra-isomorphism problem, and the earlier raw filtered result over \(\mathbb F_3\) bounds the first tensor determinant. The all-three raw conclusion here uses the two independent regular-unit checks of Section 1. [Prior middle pairing and semilinear refinement](https://github.com/Dugongue/MathProofs/blob/main/SLLocalFrobeniusTwists/Proof.md) · [Prior filtered one-determinant reduction](https://github.com/Dugongue/MathProofs/blob/main/FilteredFrobeniusOrientation/FrobeniusOrientation.md)

## 3. A width-free odd-characteristic criterion from a recovered grading

Suppose \(F\) has odd characteristic \(p\), and \(A\) is local Frobenius with \(J^{s+1}=0\) and \(s<p\). Seek an \(F\)-linear map \(D:A\to A\) satisfying
\[
D(xy)=D(x)y+xD(y),\qquad (D-iI)(J^i)\subseteq J^{i+1}
\quad(0\le i\le s).
\]
These are linear equations in the entries of \(D\). Their consistency is an intrinsic, polynomially recognizable condition on the raw algebra.

Any such \(D\) gives an explicit radical grading. On the filtration it has the respective distinct scalars \(0,1,\ldots,s\), and \(\prod_{i=0}^s(D-iI)=0\) by applying the factors in ascending order down the filtration. Hence it is semisimple and has eigenspaces \(A_i\) of dimensions \(h_i=\dim_F(J^i/J^{i+1})\). The spectral projections are polynomials in \(D\) and preserve the filtration, so \(A_i\subset J^i\) and projects isomorphically onto \(J^i/J^{i+1}\). If \(x\in A_i\), \(y\in A_j\), the derivation law makes their product an eigenvector of eigenvalue \(i+j\). When \(i+j\le s\), this gives \(A_iA_j\subseteq A_{i+j}\) by distinctness of the scalars. When \(i+j>s\), \(J^iJ^j=0\). Conversely an existing radical grading supplies this derivation. Thus the linear system detects and recovers a radical grading without supplying one to the reduction.

For every \(a\in F^\times\), multiplication by \(a^i\) on \(A_i\) is an actual algebra automorphism. Its determinant is \(a^W\), where
\[
W=\sum_{i=0}^s i h_i.
\]
If \(-1\in (F^\times)^W\), the square-determinant comparison of Section 2 becomes an exact determinant comparison. A solution of the square test has determinant \(d\) or \(-d\). In the latter case compose with the explicitly available source automorphism of determinant \(-1\). The converse follows from the square identity. Combined with Section 1, this is a deterministic one-instance ordinary TI reduction on a recognizable family of balanced tensors over fixed odd fields, without any bound on the dimension of a middle radical layer and without a supplied grading or transporter.

There is a stronger subcase in which the auxiliary socle comparison is unnecessary. Let \(g=\gcd(m,q-1)\) and assume
\[
\gcd(W,q-1)=\frac{g}{\gcd(g,2)}.
\]
Then the grading automorphisms realize exactly the group \(\{x\in F^\times:x^2\in(F^\times)^m\}\). In cyclic exponent coordinates, \(g\mid 2j\) is equivalent to \(g/\gcd(g,2)\mid j\); the hypothesized equality identifies this subgroup with the \(W\)-th powers. If the ordinary comparison is positive, take any algebra isomorphism \(\phi_0\) using only its existence. The square formula gives \((\det\phi_0)^2D_B/D_A\in(F^\times)^m\). Thus a prescribed \(d\) can be attained by composing \(\phi_0\) with a grading automorphism exactly when \(d^2D_B/D_A\in(F^\times)^m\). This tests the remaining compatibility by finite-field arithmetic on the raw endpoints. Together with the two regular-unit checks, the reduction outputs the original ordinary tensor pair when all scalar tests pass, and a fixed ordinary no pair otherwise. It has no need to construct \(\phi_0\).

As a wide odd-field example take \(F=\mathbb F_5\) and \(B=F\oplus V\oplus Fz\), where \(V\) has arbitrarily large odd dimension and \(vw=\beta(v,w)z\) for a nondegenerate symmetric form. Set \(A=B\otimes_F F[t]/(t^3)\) with the product grading. The Frobenius pairing is the tensor product of the two perfect pairings. The socle degree is four, the dimension \(N=3(\dim V+2)\) is odd, and the degree-two layer has dimension \(\dim V+2\) with symmetric product pairing. The grading weight is \(W=2N\) because the Hilbert function is symmetric about degree two. The field scalar \(2\) has order four, so the grading automorphism has determinant \(2^{2N}=-1\). The compiler uses the known socle square test on this unbounded symmetric middle. This example illustrates the grading criterion in a case where alternation and logarithmic middle width do not furnish the test.

## 4. Product and phase-diagram consequences

The fixed-field modular determinant assembly for centroid blocks combines a polynomial number of local prescribed-determinant compilers, even when the ordinary transporters permute matching blocks. Applying Section 1 to each local block and then the established assembly gives a single ordinary TI query for balanced direct sums of arbitrary numbers of matching multiplication-isotope blocks from the recognized families above. This uses the existing modular block assembly, which records both total determinant additions and block permutation signs. The local algorithms give tests for every prescribed determinant tuple, as required by assembly. [Prior modular assembly](https://github.com/Dugongue/MathProofs/blob/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/WorstCaseSpecialLinearTensorIso/WorstCaseEncoding.md)

The arithmetic phase laws also apply to these compilers over fixed extension cells. They yield a base-field reduction whenever the relevant extension degrees are certified to preserve the base determinant predicate and the scalar-extended inputs lie in a compiled family. For the grading condition at odd \(q\), an explicit sign-changing grading automorphism remains sign-changing after every extension, and the linear Euler equations admit a base solution if and only if they admit an extension solution. Thus gradability itself descends by linear algebra. Availability of a sign-changing grading scalar is an additional field-dependent power test. Other arithmetic determinant spectra still use the established phase criteria.

The new synthesis is the exact all-three determinant calibration with recognized associative multiplication isotopes and the recovered-grading criterion in odd characteristic. The algebra-isomorphism socle-square, exact square-zero filtration, and modular assembly are prior results used above. These conclusions concern balanced algebra-isotope families. An arbitrary balanced tensor still needs a separate determinant-sensitive construction or a reduction into a compiled family that preserves its determinant condition. No class-collapse assumption enters the results.
