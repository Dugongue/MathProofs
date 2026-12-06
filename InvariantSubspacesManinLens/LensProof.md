# An integral invariant-subspace problem with one varying vector

Fix a computably enumerable complete set \(K\subseteq\mathbb N\). There exist a lattice \(V=\mathbb Z^N\), two fixed \(A,B\in\operatorname{End}_{\mathbb Z}(V)\), a fixed integer \(0<k<N\), and a computable family of primitive vectors \(v_n\) supported on the same three coordinates, with the following properties.

1. Over every commutative ring \(R\), the rank-\(k\) common invariant direct summands \(W\subset V_R\), with locally free quotient and with \(v_n+W\) generating a split free line in \(V_R/W\), represent the affine scheme
   \[
   \{\mathbf x: Q_j(\mathbf x)=0\text{ for every }j,\quad \lambda_n(\mathbf x)=1\}.
   \tag{1}
   \]
   Here the \(Q_j\) are the fixed Lens sphere-marking quadrics and \(\lambda_n=(1+n^2)a-2nt+u\) is its marking. In particular, over the integers these summands exist exactly when \(n\in K\), equivalently when the corresponding sphere marking in the fixed closed eight-manifold has a retraction.
2. Every \(n\) admits a rational summand and a single profinite summand, which gives compatible summands modulo every positive integer. Without the split-line requirement, the exact content ideals of \(v_n+W\) in the integral quotients \(V/W\) are all ideals of \(\mathbb Z\) if \(n\in K\), and all proper ideals if \(n\notin K\).
3. The matrices \(A,B\) are conjugate by a determinant-one integral matrix, \((B-A)^2=0\), and every scalar combination of \(A,B\) is nilpotent over every commutative base ring. The strict special-linear equivalence class of the two-slice pencil is determined by the block dimensions alone, even over \(\mathbb Z\) and rings with zero divisors. The full functor in (1) can therefore vary at fixed pencil type.
4. For a fixed Hilbert-space operator \(T\) from the pinned invariant-subspace counterexample, every operator-norm neighborhood of \((T,T)\) contains an amplification of a pair with an integral model as in parts 1–3. The finite pair and the rescaling from its integral model are fixed within each neighborhood. Only \(v_n\) varies with \(n\).

Here the content of a vector \(v\) in a finite projective module \(P\) is the ideal \(\{f(v):f\in P^*\}\). The vector generates a split free line exactly when its content is the unit ideal.

## 1. Recording fixed quadrics in a common invariant Grassmannian

For any finite list of homogeneous quadrics \(Q_j\) on a free coordinate module, write \(E=\bigoplus_i\mathbb Z x_i\) for its linear forms, \(F=\operatorname{Sym}^2E\), and \(H=\mathbb Z^{\#\{j\}}\). Consider the arrows \(m_i:E\to F\) given by multiplication by \(x_i\) and \(\rho:H\to F\) given by \(\rho(e_j)=Q_j\). Ask for invariant submodules in the three vertices whose quotients have ranks \(1,1,0\), respectively.

Over a commutative ring \(R\), let \(q_E:E_R\twoheadrightarrow P\) and \(q_F:F_R\twoheadrightarrow Q\) be the two line-bundle quotients. The symmetric map \((x,y)\mapsto q_F(xy)\) kills \(\ker q_E\) in either argument. Indeed it kills the kernel in the first argument by stability under every \(m_i\), and symmetry gives the second argument. Thus \(q_F\) factors through \(\operatorname{Sym}^2(q_E)\), by a surjection \(\operatorname{Sym}^2 P\to Q\). A surjection between locally free modules of rank one is an isomorphism, as is seen after localization at each prime. Consequently the kernel at \(F\) is completely determined by \(q_E\). The whole submodule at \(H\) is \(H_R\), and its arrow imposes precisely \(\operatorname{Sym}^2(q_E)(Q_j)=0\) for every \(j\). Conversely a line quotient \(q_E\) satisfying those identities gives all three submodules. This constructs the full projective quadric scheme over \(\mathbb Z\), including its points over nonreduced rings.

For a vector \(\lambda\in E\) impose that \(q_E(\lambda)\) generate \(P\). It then canonically trivializes \(P\), so \(q_E\) becomes evaluation at a unique \(\mathbf x\) with \(\lambda(\mathbf x)=1\). Conversely any such evaluation is surjective, and the homogeneous quadric conditions are just \(Q_j(\mathbf x)=0\). Both descriptions commute with base change.

One total rank can enforce all three quotient ranks. Take \(b>\max(\operatorname{rk}E,\operatorname{rk}F,\operatorname{rk}H,1)\), use one copy of \(E\), \(b\) copies of \(F\), and \(b^2\) copies of \(H\), and connect every copied vertex to its original by identity arrows in both directions. Include the original arrows on the original copies. Take the direct sum \(U\) of the vertices, and form a list \(G_1,\ldots,G_s\) of endomorphisms of \(U\) consisting of the vertex projections and the arrows in their respective blocks. Any common invariant submodule splits into its vertex projections, and the identity arrows make its components on the copied vertices coincide. If the total quotient rank is \(1+b\), the equation \(r_E+b r_F+b^2r_H=1+b\), with \(0\le r_E,r_F,r_H<b\), forces the required ranks. The ranks can be read at each point of the base. A vector \(\lambda\) placed in the original \(E\) lies in the corresponding line factor of the full quotient; a functional on that line extends by zero to the full quotient. Thus its content is preserved.

## 2. Two integral generators and two similar nilpotents

First compress the \(G_i\) to two matrices. On \(J=U^{\oplus(s+2)}\), take \(D\) to be the cyclic shift of the summands, and let
\[
L=E_{00}\otimes I_U+\sum_{i=1}^s E_{i+1,1}\otimes G_i.
\]
The second part has square zero and its products in either order with the first part vanish. Therefore \(L^2=E_{00}\otimes I_U\). The products \(D^i L^2D^{-j}\) give all the summand matrix units. Here \(D^{-1}\) is a positive power of \(D\), so the recovery uses integral polynomials. A submodule stable under \(D,L\) is consequently \(W_0^{\oplus(s+2)}\) for a unique submodule \(W_0\subset U_R\), and stability under \(L\) says exactly that it is stable under every \(G_i\). This preserves local freeness of the quotients in both directions by the recovered projections. The quotient rank is multiplied by \(s+2\).

Now fix \(d\ge5\). On \(V=J^{\oplus d}\), let \(\iota_i\) be the layer inclusions and let \(A\) be the forward shift, killing the last layer. Define \(N\) to vanish on all layers except the last, on which \(N\iota_{d-1}=\iota_0D+\iota_1L\). Write \(C=NA-AN\) and \(B=A+C\). The only nonzero block columns of \(C\) are
\[
 C\iota_{d-2}=\iota_0D+\iota_1L,\qquad
 C\iota_{d-1}=-\iota_1D-\iota_2L.
 \tag{2}
\]
The input and output layers of \(C\) are disjoint, so \(C^2=0\). Also \(N^2=NAN=0\), and
\[
 (1+hN)A(1-hN)=A+hC .
 \tag{3}
\]
The shear \(1+hN\) has determinant one. Taking \(h=1\) proves the stated similarity. The polynomial identity \((xA+yC)^d=0\) follows from (3) after inverting \(x\) in \(R[x,y]\), with \(h=y/x\). Localization at the indeterminate \(x\) is injective even over rings with zero divisors. This proves nilpotence of all scalar combinations. Over any field, \(xA+yC\) has Jordan type \((d^{m})\) when \(x\ne0\), where \(m=\operatorname{rk}J\). When \(x=0\) and \(y\ne0\), the two leading invertible blocks in (2) give rank \(2m\), so its Jordan type is \((2^{2m},1^{(d-4)m})\). These types are independent of the presentation.

We recover all common invariant submodules over each \(R\). Let \(W\subseteq V_R\) be stable under \(A,C\), and set \(U_1=\{u\in J_R\mid \iota_{d-1}u\in W\}\). Formula (2) gives
\[
 A^{d-2}C\iota_{d-1}=-\iota_{d-1}D,
\]
so \(D\) and \(D^{-1}\) preserve \(U_1\). Also
\[
 CA^{d-3}C\iota_{d-1}
   =-\iota_0D^2+\iota_1(DL-LD)+\iota_2 L^2 .
\]
Define \(M=(LD-DL)D^{-2}\), \(H_0=-L^2D^{-2}\) and \(T_0=I+A\overline M+A^2\overline H_0\), where bars denote action on every layer. The two added terms raise the layer index, so their sum is nilpotent and \(T_0\) is invertible. It also commutes with \(A\). Applying the displayed composite to \(\iota_{d-1}(-D^{-2})u\) shows \(T_0\iota_0u\in W\) for \(u\in U_1\). Shifting proves \(T_0(U_1^d)\subseteq W\). For \(w\in W\) expand \(w=\sum_i T_0\iota_i u_i\). Applying \(A^{d-1}\) gives \(\iota_{d-1}u_0\in W\), so subtract \(T_0\iota_0u_0\). In general, after removing indices below \(j\), applying \(A^{d-1-j}\) yields \(\iota_{d-1}u_j\in W\). Finite induction gives \(W=T_0(U_1^d)\).

It remains to recover \(L\)-stability. The layer-zero output of \(T_0^{-1}CT_0\iota_{d-3}\) is \(DM\). Hence \(MU_1\subseteq U_1\) by \(D^{-1}\)-stability. The layer-two output of \(T_0^{-1}CT_0\iota_{d-1}\) is \(MD-L\): the first nonzero output of \(C\iota_{d-1}\) is at layer one, and the next-layer correction of \(T_0^{-1}\) is \(-M\). Therefore \(LU_1\subseteq U_1\). Now \(M,H_0\) preserve \(U_1\), as does the finite geometric series for \(T_0^{-1}\). Thus \(W=U_1^d\). Conversely all such repeated submodules for \(D,L\)-stable \(U_1\) are stable by (2). This proof also shows the rank of every local quotient is multiplied by \(d\).

In fact the algebra generated by \(A,C\) is the full \(d\times d\) matrix algebra over \(S=R\langle D,L\rangle\). To see this, apply the same invariant-submodule proof with layer space the rows \(S^{1\times d}\), with \(D,L\) acting on entries by left multiplication, and with \(W=R\langle A,C\rangle\subset M_d(S)\). This submodule is stable by left multiplication by \(A,C\). So it consists of all \(d\)-tuples of rows in a common left \(S\)-stable submodule. The rows of the identity lie in that submodule, which therefore contains all of \(S^{1\times d}\). This proves the equality integrally. Applying it after the first compression gives the matrix algebra over \(R\langle G_1,\ldots,G_s\rangle\).

Set \(k=\operatorname{rk}V-d(s+2)(1+b)\), and place \(\lambda\) in layer zero, summand zero, and the original \(E\) there. Equations (2) and the two recoveries give the exact correspondence of the invariant quotients with the quadric points. The placement again preserves content since the corresponding component is a split direct summand. In the Lens instance the \(u\)-coefficient of \(\lambda_n\) is one, so the input vector is primitive.

## 3. One strict pencil over every commutative base

Write \(A=\left(\begin{smallmatrix}I&0\\0&0\end{smallmatrix}\right)\) in common block coordinates, pairing source layers \(0,\ldots,d-2\) with target layers \(1,\ldots,d-1\); the remaining source layer is \(d-1\) and remaining target layer is \(0\). Use \(i_j,p_j\) for inclusion into and projection from the identity block. Formula (2) becomes
\[
 C=
 \begin{pmatrix}
 i_0 L p_{d-2} & -i_0D-i_1 L\\
 Dp_{d-2} & 0
 \end{pmatrix}.
\]
Three constant determinant-one transformations on rows and columns preserve \(A\) and reduce \(C\) to the case \(D=I,L=0\). First add the bottom row block to the identity block with coefficient \(-i_0 L D^{-1}\), which clears the top-left block. Then multiply the identity row block by \(I-i_1 L D^{-1}p_0\) and the identity column block by its inverse. This clears the \(i_1L\) term without changing the bottom-left block, since \(d-2\ne1\). Finally act on the identity row block by \(D^{-1}\) at index zero and \(D\) at index \(d-2\), and act on the identity column block by the inverse. The two determinant factors cancel on each side and the remaining off-diagonal blocks are \(-i_0\) and \(p_{d-2}\). The coordinates used to express \(A\) are the same for all \(D,L\); conjugating each row or column change back to the original order preserves its determinant. Hence the equivalence holds for the original ordered pair \((A,B)\) as well. The ordered pair's simultaneous action retains the scheme even within one strict equivalence class.

## 4. The exact arithmetic and topological consequences

Use the fixed Lens system from the sphere-marking construction. For completeness its central input is a polynomial \(P(t,\mathbf y)\) with integer coefficients with \(\exists\mathbf y\in\mathbb Z^r,\ P(n,\mathbf y)=0\) exactly when \(n\in K\), by the DPRM theorem. The fixed circuit computes
\[
 (xz-1)P(t,\mathbf y),\qquad z=2+b_1^2+b_2^2+b_3^2+b_4^2
\]
and uses \(x\) only in the product \(xz\). Homogenize its standard constant, addition and multiplication gates with \(a\), impose the vanishing of the output \(h\) by \(h^2=0\), and add \(au=t^2\) and \(aw=u^2\). These are fixed homogeneous integral quadrics. The Lens marking has \(\lambda_n=(1+n^2)a-2nt+u\).

Over \(\mathbb Z\), \(\lambda_n=1\) implies
\[
 a=a^2+(t-na)^2 .
\]
This gives \(a=0\) or \(1\), and \(t=na\). If \(a=0\) then \(aw=u^2\) gives \(u=0\), contradicting \(\lambda_n=1\). Therefore \(a=1,t=n\), and the circuit output is literally zero. The integer factor \(xz-1\) cannot vanish because \(z\ge2\). Conversely an integer \(P(n,\mathbf y)=0\) witness gives a normalized point by evaluating all the circuit wires at \(a=1,t=n,x=0,b_i=0,u=n^2,w=n^4\). This gives the exact integer decision equivalence. The fixed Lens manifold construction realizes the same system and mark as the degree-one retraction requirement.

For the rational point let \(a=1,t=n,\mathbf y=0\), use \(b_i=0,x=1/2\), set \(u=n^2,w=n^4\), and evaluate the circuit. For the profinite point, take the idempotent \(e\in\widehat{\mathbb Z}\) that is one in the \(2\)-adic factor and zero at every odd prime. Set \(b_1=e,b_2=b_3=b_4=0\), \(z=2+e\), and \(x=(2+e)^{-1}\). The inverse exists since the factors are \(3\) at \(2\) and \(2\) at odd primes. The same other coordinates give a single point over the product ring. Base change of (1) gives a single compatible family of summands for all finite moduli.

For the content statement, every unmarked integral invariant quotient corresponds to a line quotient of \(E\). Choose an integral generator of that line. Evaluation then gives a primitive solution of the quadrics, and the content ideal is generated by its value of \(\lambda_n\). A degree of \(-1\) is equivalent to a degree of \(1\) by negation. For each integer \(m\ge2\), choose integers \(b_i\) with \(\sum b_i^2=m-2\) by the four-square theorem. Evaluate the circuit with \(a=1,t=n,\mathbf y=0,x=1/m,u=n^2,w=n^4\). The output vanishes, and the only possibly nonintegral coordinate is \(x\). Multiply all coordinates by \(m\). The resulting integral solution is primitive since its \(x\)-coordinate is one, and its marked value is \(m\). There is a primitive point of marked value zero as well: take \(x=1\) and every other coordinate zero. This satisfies the homogenized gates because \(x\) appears only in the product \(xz\) and \(z=0\) in this assignment. These points give every proper ideal. Exactly the retraction inputs give the unit ideal.

## 5. Exact transfers of affine schemes, tensor transporters and Manin systems

Every affine scheme of finite type over \(\mathbb Z\) has a finite polynomial presentation. Introduce auxiliary coordinates for the wire values of addition and multiplication circuits for its defining equations. Homogenize the resulting constant, addition and multiplication equations with a new variable \(a\), and homogenize each final requirement \(h=0\) as \(ah=0\). On the chart \(\lambda=a\), the normalization \(a=1\) makes every auxiliary coordinate uniquely determined. Applied to this list of quadrics, Sections 1–3 give a natural isomorphism from the entire affine scheme to a marked common invariant Grassmannian chart. This holds as a functor over all commutative rings. To give any finite list of such schemes the same dimensions and pencil type, equalize the numbers of coordinates with dummy variables and equations \(a y=0\), then equalize the numbers of equations with zero equations. These additions preserve the chart functor. The mark can be the same coordinate basis vector throughout.

For an exact comparison with the Lens arithmetic graph construction, let \(T_0=T_{X_0,Y_0}\) and \(T_1=T_{X_1,Y_1}\) be its integral tensors, with all graphs on \(n\) vertices. Use the bilinear convention \(T_i:V_1\times V_2\to V_3\). For variables \(S_j\) and \(S'_j\) in the three matrix modes use the equations
\[
 S_3T_0(e_\alpha,e_\beta)=T_1(S_1e_\alpha,S_2e_\beta),\qquad
 S_jS'_j=S'_jS_j=I .
\]
The \(S'_j\) are unique when they exist. These equations describe the full ordinary transporter functor and already have degree at most two. Homogenization and Sections 1–3 give a deterministic polynomial-time construction of a marked chart naturally isomorphic to that transporter scheme. The number of variables and equations depends only on the mode dimensions at order \(n\). Its image pairs therefore have one strict special-linear pencil class over every commutative ring, and each individual matrix has the same similarity class. Over \(\mathbb Z\) the marked subspaces recover simultaneous isomorphism of the two graph pairs, over \(\mathbb Q\) they recover isomorphism of \(X_0,X_1\), and over \(\widehat{\mathbb Z}\) they always exist, compatibly at all finite moduli. The full witnesses are retained, including the individual integral unit-group fibers. [Lens integral graph transport theorem](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/ComplexityLensIntegralLocalGlobal/Arithmetic.md)

Likewise, for any fixed integer bilinear map \(\beta\), take any literal Manin system
\[
 \sum_{i,j} a_{ij}^{(q)} \beta(u_i,v_j)=c_q.
\]
The homogenized equations replace \(c_q\) by \(a^2c_q\), and the chart \(a=1\) is naturally its exact solution functor. At fixed variable and equation counts, all such inputs give integral nilpotent pairs of one strict special-linear pencil type. The construction has polynomial size in the dense input encoding. The existing integral Manin theorem now gives undecidability of the resulting marked invariant-subspace problem for inputs obtained from every fixed nonzero \(\beta\). This is a second transfer, distinct from the fixed-pair marking in (1), and it preserves the actual Manin witnesses over all coefficient rings. [Integral Manin theorem](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/BilinearDiophantineUndecidability/PROOF.md)

## 6. Arbitrarily close to one invariant-subspace counterexample

In the pinned paper, \(T\) is a norm limit of amplifications of cyclic nilpotent blocks \(T_j\) on Hilbert spaces \(K_j\) of dimensions \(d_j\to\infty\). Given a tolerance \(\delta>0\), choose \(j\) with \(d=d_j\ge5\) and \(\|T-\widehat T_j\|<\delta/2\). The finite matrix algebra of \(K_j\) acts on the ambient Hilbert space as an amplification, so we can write it in the form \(K_j\otimes J_{\mathbb C}\otimes\mathcal H'\) by a unitary choice on the infinite multiplicity space. Choose a cyclic vector \(f\in K_j\). For an integer \(q>0\) take the linear isomorphism \(S_q: \mathbb C^d\otimes J_{\mathbb C}\to K_j\otimes J_{\mathbb C}\) sending layer \(i\) to \(q^i T_j^i f\otimes J_{\mathbb C}\). Then \(q^{-1}S_q A S_q^{-1}=T_j\otimes I\). Each block \((i,l)\) of \(q^{-1}S_q C S_q^{-1}\) is the corresponding block in the fixed cyclic basis \(T_j^i f\), multiplied by \(q^{i-l-1}\). In (2) every output layer precedes its input layer, so the norm tends to zero as \(q\to\infty\).

Thus the pair \(q^{-1}(S_qAS_q^{-1},S_qBS_q^{-1})\), amplified by the identity on \(\mathcal H'\), lies within \(\delta\) of \((T,T)\) for large enough \(q\). The complex finite pair uses a common scalar and a change of basis applied to the integral model; the arithmetic functor is that of the exact matrices \(A,B\). A common nonzero scalar does not change the complex invariant subspaces. This proves the approximation claim for the same \(T\) in every neighborhood.

## Attribution and verification

These are written proofs. The quadric source and fixed-manifold equivalence are from the [Lens sphere-marking theorem](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/ComplexityLensIntegralLocalGlobal/Topology.md). The operator input is Claude and Anthropic's [invariant-subspace counterexample](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf), particularly the cyclic blocks and norm-limit construction. The quiver realization builds on the multiplication-arrow method in [Reineke's projective realization](https://arxiv.org/abs/1204.5730). The scheme-level identification, the exact content spectrum and the explicit strict equivalence over every commutative ring have written proofs. The Lean companion [LensFinite.lean](LensFinite.lean) checks the square projection and extraction of the supplied matrix blocks in Section 2 over arbitrary semirings.
