# Real isometry with a fixed slice dimension

**Theorem.** Fix an integer \(k\). The following problem is decidable in deterministic polynomial bit time. At each vertex \(v\) of a quiver, the source and target have rational nonsingular real bilinear forms \(B_v^X,B_v^Y\) on real spaces of equal dimensions. Each arrow has a source map \(X_a\) and a target map \(Y_a(z)\), where \(z\) belongs to a prescribed real semialgebraic subset of \(\mathbb R^k\). All maps and the parameter set are given by rational matrices and explicit rational polynomials. Decide whether some parameter admits invertible real maps \(f_v\) with
\[
 f_v^\mathsf{T}B_v^Y f_v=B_v^X,\qquad
 f_{h(a)}X_a=Y_a(z)f_{t(a)}
\]
for every vertex and arrow. The running time is polynomial in the dense input length and the maximum input polynomial degree, with \(k\) fixed. The number of vertices and arrows, the vertex dimensions and the forms can all vary. The accepted parameter set also admits a polynomial-size sign-condition description in those same variables.

In particular, fix \(m\). With two growing endpoints, tensor isomorphism of real rational \(n_1\times n_2\times m\) tensors for any combination of two nonsingular input bilinear forms and a fixed-dimensional real algebraic group on the slices is in deterministic polynomial bit time. This includes real \(\mathrm O(p,q)\) with both signs of the form free to vary, real symplectic endpoints and nonsymmetric forms. The fixed slice group can, for instance, be \(\mathrm{GL}_m(\mathbb R)\) or \(\mathrm{SL}_m(\mathbb R)\). A slice group with a given polynomial-sized semialgebraic action fits the theorem whenever the number of its real parameters is bounded.

The theorem gives an algorithm for the indicated range of Open Question 1.11 of Chen, Grochow, Qiao, Tang and Zhang. They ask about groups preserving real indefinite forms and forms with neither symmetry type. Their Theorem 1.4 reduces form-preserving isomorphism to general tensor isomorphism using a tensor-system construction. The theorem here supplies polynomial-time decision in a setting with two unrestricted dimensions, fixes the slice parameter throughout the reduction and produces the entire slice projection. [Paper and Open Question 1.11](https://arxiv.org/html/2306.03135v2#S1.SS5)

## 1. The enlarged quiver and its adjoint

For a morphism of two vertex spaces \(f:V_v^X\to V_v^Y\), write
\[
 f^\dagger=(B_v^X)^{-1}f^\mathsf{T}B_v^Y,\qquad
 H_v^X=(B_v^X)^{-1}(B_v^X)^\mathsf{T}.
\]
Use the same definition for arrows, with the bilinear forms at their two respective endpoints. For each arrow, adjoin the reverse arrow with matrix \(X_a^\dagger\) on the source and \(Y_a(z)^\dagger\) on the target. Also adjoin a loop at each vertex with the matrix \(H_v^X\) or \(H_v^Y\). Denote the resulting ordinary quiver representations by \(\widehat X\) and \(\widehat Y\).

Adjoints reverse composition, and for a map \(f:V\to W\) the identity
\[
 (f^\dagger)^\dagger=H_W f H_V^{-1}
\]
follows by expanding the matrix transposes. Also \(H_V^\dagger=H_V^{-1}\). In particular, any intertwiner of the enlarged quivers has an adjoint intertwiner in the reverse direction. For the original arrows, this uses the adjoints of the reverse-arrow equations and the cosquare loop equations. For the reverse arrows it uses the adjoints of the original-arrow equations. The cosquare loop equations pass to adjoints by replacing \(H\) by its inverse. Adjoint twice on an enlarged intertwiner gives that intertwiner. These statements hold for all nonsingular real bilinear forms.

An isometry for the original arrow data intertwines the enlarged quivers. Indeed, the cosquares are determined by the forms and an isometry has inverse equal to its adjoint. Conversely an enlarged intertwiner \(f\) with \(f^\dagger f=1\) and \(ff^\dagger=1\) is an isometry for the original data.

For the two-endpoint tensor statement, write a slice as an \(n_1\times n_2\) matrix \(M_i\). Changes of bases act by \(M_i\mapsto P M_i Q^\mathsf{T}\). The map \(M_i B_2:V_2\to V_1\) transforms as \(M_i B_2\mapsto P (M_i B_2) Q^{-1}\), by \(Q^\mathsf{T}B_2Q=B_2\). A real linear change of slices on the arrows induces the same linear change on the reverse arrows, since the adjoint is real linear.

## 2. A trace form tests real isometry

For \(U,V\) each chosen from \(\widehat X,\widehat Y\), define the real quadratic form on ordinary quiver morphisms
\[
 q_{UV}(f)=\sum_v\operatorname{tr}_{\mathbb R}(f_v^\dagger f_v),
 \qquad f\in\operatorname{Hom}(U,V).
\]
Write \(r_{UV}\) for its rank and \(s_{UV}\) for its signature, with signature equal to the positive index minus the negative index. Then the exact criterion is
\[
 \boxed{\quad
 r_{XX}+r_{YY}=2r_{XY},\qquad
 s_{XX}+s_{YY}=2s_{XY}.
 \quad}                                                       \tag{1}
\]
Here and below the subscripts \(X,Y\) in the trace forms refer to the enlarged representations. If an isometry exists, composition with it identifies the three quadratic forms. Sufficiency is the content of the following argument.

Put \(E=\operatorname{End}(\widehat X\oplus\widehat Y)\) and use the direct sum bilinear form at each vertex to define its involution \(e\mapsto e^\dagger\). The hypotheses of §1 give an actual involution on \(E\). The two projections \(p_X,p_Y\) in \(E\) are self-adjoint. Write \(\tau(e)=\sum_v\operatorname{tr}_{\mathbb R}(e_v)\) for the trace of the action of \(E\) on the total underlying vertex space. The Jacobson radical \(J\) of this finite-dimensional algebra is nilpotent and stable under the involution. Each element of \(J\) acts nilpotently on the vertex spaces, so \(\tau\) vanishes on \(J\). Consequently \(q_{UV}\) is the pullback of the quadratic form \(\bar f\mapsto \bar\tau(\bar f^\dagger\bar f)\) on the corner \(\bar p_V(E/J)\bar p_U\). The corner map is surjective, since any lift can be multiplied by \(p_V,p_U\) on the respective sides. A pullback by a surjective linear map preserves rank and signature.

By Artin–Wedderburn and the real division algebra classification, \(E/J\) is a product of factors \(\mathrm{Mat}_t(D)\) for \(D\in\{\mathbb R,\mathbb C,\mathbb H\}\). On each factor the trace is \(c\,\operatorname{Re}\operatorname{tr}_D\), for a positive real scalar \(c\). For this fact, off-diagonal matrix entries are commutators, and diagonal positions yield the same functional on \(D\), by equivalence of their matrix units. Pure imaginary diagonal entries have trace zero. Each is conjugate to its negative in \(\mathbb H\), and for a complex diagonal imaginary unit one can instead use its multiplication square. If \(e\) is that factor's matrix unit idempotent and \(u^2=-e\), lift \(e\) to an idempotent and \(u\) to its corner. The lift satisfies \(u^2+e\in J\), so on the image of the lifted \(e\) its eigenvalues lie in \(\{i,-i\}\); their multiplicities agree because the matrices are real. One may use the same argument for \(\mathbb H\). A diagonal matrix unit of the factor lifts to a nonzero idempotent. Its ordinary real trace equals its positive rank, giving \(c>0\). Idempotent lifting here follows, for example, by a one-variable polynomial correction: if \(a^2-a\in J\) and \(J^N=0\), choose a polynomial congruent to \(0\) modulo \(t^N\) and \(1\) modulo \((t-1)^N\) and evaluate it at \(a\). [Semisimple real algebras and involutions](https://doi.org/10.1090/coll/044)

Set \(d_D=\dim_{\mathbb R}D\), and write \(m_U\) for the \(D\)-rank of \(\bar p_U\) in a given factor. The trace pairing between the opposite corners \(\bar p_V(E/J)\bar p_U\) and \(\bar p_U(E/J)\bar p_V\) is perfect. This follows from rectangular matrix units in each factor and the nondegenerate pairing \((x,y)\mapsto\operatorname{Re}(xy)\) on \(D\). The same conclusion holds if the involution exchanges the factors. In this case the adjoint sends the entire \(UV\) corner bijectively to the \(VU\) corner, permuting the factors. Also \(\tau(e^\dagger)=\tau(e)\), since real matrix trace is invariant under transpose and conjugation. Therefore the polar form of \(q_{UV}\) on the semisimple corner is symmetric and nondegenerate. Its rank is \(\sum d_D m_Um_V\). The first equality in (1) now says
\[
 \sum_{\text{factors}} d_D(m_X-m_Y)^2=0,
\]
which is equivalent to equality of the two ranks in each factor.

Assume those ranks agree. For two factors exchanged by adjoint, \(q_{UV}\) has signature zero on their combined contribution. Multiplying the component of \(f\) in just one of the two factors by \(-1\) negates \(q_{UV}\), so its positive and negative indices agree. Equal ranks also allow a unitary corner map there. Choose any \(D\)-linear isomorphism \(F\) of the two equal-rank \(X,Y\) subspaces in one factor and take \((F^\dagger)^{-1}\) in its exchanged factor.

In a fixed factor the involution is adjoint to a nonsingular form \(h\) on a \(D\)-space. The images of the projections give an \(h\)-orthogonal direct sum, so \(h\) restricts nondegenerately to each image. The classification is as follows.

| Division algebra | Reference involution on \(D\) | Forms defining the adjoint on \(\mathrm{Mat}_t(D)\) |
| --- | --- | --- |
| \(\mathbb R\) | Identity | symmetric or alternating |
| \(\mathbb C\) | Identity | complex symmetric or alternating |
| \(\mathbb C\) | Conjugation | Hermitian |
| \(\mathbb H\) | Quaternion conjugation | Hermitian or skew-Hermitian |

For completeness, compose the given matrix involution with the transpose or conjugate transpose indicated in the table. The composition is an automorphism fixing the center, so it is inner by Skolem–Noether. Writing the adjoint as \(A\mapsto H^{-1}A^*H\), involutivity forces \(H^*=\lambda H\) with \(\lambda\) in the center. With trivial action on the center this gives \(\lambda=\pm1\). With complex conjugation, \(\lambda\bar\lambda=1\), and scaling \(H\) by a complex scalar makes \(\lambda=1\). This proves the listed possibilities. [Classification of real algebra involutions](https://arxiv.org/abs/1707.05526) [Canonical forms over real closed fields and real quaternions](https://arxiv.org/abs/0709.2408)

Real and complex alternating forms, complex symmetric forms, and quaternionic skew-Hermitian forms have a unique isometry class at each admissible dimension. For the quaternionic case, a nonzero skew-Hermitian form has a vector with nonzero diagonal value. If every diagonal vanished, evaluating on \(u+vx\) for arbitrary \(x\in\mathbb H\) would imply \(h(u,v)x=\overline{h(u,v)x}\) for all \(x\), forcing \(h(u,v)=0\). Diagonal splitting now applies and any nonzero pure quaternion can be carried to \(i\) by scaling and conjugating a one-dimensional quaternionic basis. In each dimension-only case the equal dimensions provide an isometry on the two subspaces. Composition with that isometry identifies their \(XX,YY,XY\) quadratic forms, whose contribution to \(s_{XX}+s_{YY}-2s_{XY}\) is zero.

For real symmetric, complex Hermitian and quaternionic Hermitian forms, choose diagonal bases with signs \(\epsilon_i^U\in\{+1,-1\}\) in each of the two subspaces. Such bases follow by diagonal splitting and positive norm scaling. Write \(\delta_U=\sum_i\epsilon_i^U\) for the signature of the form on that \(D\)-space. The trace form on \(D\)-linear maps \(F\) from the first subspace to the second is a positive scalar times
\[
 \operatorname{Re}\operatorname{tr}_D(F^\dagger F)
     =\sum_{i,j}\epsilon_i^U\epsilon_j^V |F_{ji}|^2.
\]
Its signature is \(d_D\delta_U\delta_V\). Thus under the first equality of (1) the signature deficit is
\[
 s_{XX}+s_{YY}-2s_{XY}
   =\sum_{\text{signature factors}}d_D(\delta_X-\delta_Y)^2.
\]
Vanishing means that the positive and negative multiplicities agree in every signature factor. The resulting isometries, together with those in the remaining factors, give a quotient isometry \(\bar f\) in the \(XY\) corner.

Lift \(\bar f\) to \(f\in p_Y E p_X\). In the \(XX\) corner, \(f^\dagger f=p_X+j\) for a self-adjoint nilpotent \(j\in J\). Truncate the binomial series for \((p_X+j)^{-1/2}\) at a power where \(j\) vanishes. Its evaluation \(c\) is self-adjoint and gives \((fc)^\dagger(fc)=p_X\). In the \(YY\) corner, \((fc)(fc)^\dagger\) is an idempotent congruent to \(p_Y\) modulo \(J\). It is invertible in that corner since its difference from \(p_Y\) is nilpotent, so it equals \(p_Y\). This lifts the quotient isometry and proves (1).

## 3. Polynomial bit complexity with moving parameters

The self-comparisons \(XX,YY\) in (1) are independent of the parameter for an invertible change of slices, because the spans of all labelled arrow maps and of their adjoints stay the same in each affected parallel-arrow family. In the general polynomial-arrow statement their trace ranks and signatures can all be computed using the following symbolic procedure.

The equations for any one Hom space are a homogeneous linear system with a coefficient matrix \(M(z)\) of polynomial size and polynomial entries. The ambient coordinates are the entries of the families of vertex maps. Let \(G=M(z)^\mathsf{T}M(z)\). Its elementary symmetric eigenvalue coefficients \(e_i(G)\) are polynomial functions. Form the matrix
\[
 P_j(z)=\sum_{\ell=0}^j(-1)^\ell e_{j-\ell}(G)\,G^\ell .
\]
On the stratum \(\operatorname{rank}(M)=j\), the matrix \(P_j\) acts on \(\ker M\) as multiplication by \(e_j(G)>0\), and on its orthogonal complement as zero. This follows by evaluating the scalar polynomial on all eigenvalues of the real symmetric matrix \(G\). Rank zero is covered by \(P_0=I\).

Let \(D_0\) denote the fixed ambient real symmetric matrix of the quadratic form \(f\mapsto\sum_v\operatorname{tr}(f_v^\dagger f_v)\). It is obtained by expansion and symmetrization. On that stratum \(P_j^\mathsf{T} D_0 P_j\) pulls back the restricted form through a surjection onto the Hom space. It has the same rank and signature as the restricted form, including when the restricted form is degenerate. The rank stratum is determined by the zero and positive signs of the \(e_i(G)\). The signs of characteristic polynomial coefficients of a real symmetric matrix determine its positive and negative indices. Removing the trailing zero coefficients gives the polynomial with all zero roots stripped, and Descartes' rule is exact for positive and negative roots when the remaining roots are all real. Equivalently, one may sample over the real algebraic field and use symmetric elimination there.

Include the coefficients for all ranks \(j\) and all three comparisons, and the polynomials defining the allowed parameters, in a single family. The number of polynomials, their degrees and their coefficient bit lengths are polynomial in the input size and degree bounds. For instance, determinant and characteristic coefficient computation by polynomial-size matrix operations or multivariate interpolation in the fixed number of variables has these bounds. A sign-invariant real-algebraic sampling algorithm gives a polynomial number of samples in polynomial bit time with \(k\) fixed. At each sample the signs select the rank strata and decide (1). The accepted realized sign conditions describe the full slice projection and give the requested deterministic decision. [Basu–Pollack–Roy, Algorithms in Real Algebraic Geometry](https://doi.org/10.1007/978-3-662-05355-3)

## 4. An indefinite test instance and extensions

The vertex forms may themselves have polynomial entries in the fixed number of parameters. Include their nonsingularity in the allowed parameter conditions. The inverse form matrices in the adjoints and cosquares then have rational-function entries. Clear their denominators in each Hom system on that domain and multiply each ambient trace form by the square of a common denominator. The first operation preserves the linear solution space, and the second preserves rank and signature. Each step uses polynomially many factors of polynomial degree and bit length. The same sampling algorithm therefore applies when both the arrow maps and the two sets of vertex forms depend on the parameters.

Take one arrow between two copies of \(\mathbb R^2\), with \(B_1=B_2=\operatorname{diag}(1,-1)\), and \(X=\operatorname{diag}(1,0)\), \(Y=\operatorname{diag}(0,1)\). Their enlarged ordinary quiver representations are isomorphic by swapping the two basis vectors at both vertices. The image of \(X\) is positive and that of \(Y\) is negative, which precludes an isometry. The three trace forms have ranks \(3,3,3\) and signatures \(3,3,-3\), respectively. For the crossed Hom, the intertwining equations leave one shared off-diagonal entry and two free off-diagonal entries. The trace form on those coordinates is \(-2u^2-v^2-w^2\). This supplies a check of the signature step on a case where the underlying ordinary comparison succeeds.

An ordinary \(\mathrm{GL}\) vertex can also be used. Replace it by \(V\oplus V^*\) carrying the nonsymmetric form with blocks \(B=\left(\begin{smallmatrix}0&I\\2I&0\end{smallmatrix}\right)\). Its cosquare has distinct eigenvalues \(1/2\) and \(2\) on the two summands, and its isometries are exactly \(\operatorname{diag}(P,P^{-\mathsf T})\). Extend each incident arrow by zero on the added dual summand. The theorem therefore includes arbitrary mixtures of formed vertices and plain \(\mathrm{GL}\) vertices. A complex unitary vertex with an indefinite Hermitian form can likewise be expressed over \(\mathbb R\). For the real symmetric part \(g\) and complex structure \(J\), take the real nonsingular form \(g(I+J)\). An isometry preserves its symmetric part \(g\) and skew part \(gJ\), hence preserves \(g\) and commutes with \(J\). Complex arrows and slice parameters are then realified.

## Provenance and verification

The rank part is an extension of the ordinary trace-rank method in the pinned fixed-slice work. The real signature deficit adds the comparison required by indefinite forms, and the cosquare loops permit the same criterion for arbitrary nonsingular bilinear vertex forms. Real comparison of fixed labels alone is a special case. The polynomial atlas for a moving fixed-dimensional slice group and the single rank-and-signature test are the additional claims here. The proof is informal. Publication priority for the combined criterion and moving-parameter algorithm is unverified. [Pinned ordinary transporter charts](https://github.com/Dugongue/MathProofs/blob/49b403aaa638d5456774ed5aa18eb171040060e5/FixedSliceClosureCrossovers/TransportCharts.md)
