# A polynomial-size Koszul determinant for unbounded rectangular formats

Let \(b=2s+1\) and \(c\ge3\) both be odd, \(s\ge1\), and \(a=sc\). For every finite field \(k=\mathbb F_q\) of odd characteristic with \(\gcd(b,q-1)=\gcd(c,q-1)=1\), there is an explicitly recognizable nonempty class of \(a\times b\times c\) sources on which one ordinary same-field tensor-isomorphism query and polynomial bit-time overhead decide special-linear isomorphism against every target. There is no stabilizer promise on this class. The class is the nonsingular locus of the first Koszul flattening. The proof supplies a tensor on this locus with coefficients in \(\{0,1,-1\}\) for every allowed shape, including fixed \(q=3\) and all three sides unbounded.

## Exact orientation test

Write \(T\in U\otimes V\otimes W\), with dimensions \(a,b,c\), and use
\[
K(T):U^*\otimes V\longrightarrow\Lambda^2 V\otimes W,\qquad
\alpha\otimes x\longmapsto\sum_j\alpha(u_j)(v_j\wedge x)\otimes w_j
\]
if \(T=\sum_j u_j\otimes v_j\otimes w_j\). It is square of side \(ab=c\binom b2\). Put \(P(T)=\det K(T)\) in the input frames. For an ordinary comparison \(S=(g_U,g_V,g_W)T\), functoriality and determinants of Kronecker products give
\[
 P(S)=\delta_U^{\,b}\delta_V^{\,c(b-1)-a}\delta_W^{\,\binom b2}P(T)
     =\delta_U^{\,b}\delta_V^{\,a}\delta_W^{\,\binom b2}P(T),
 \qquad \delta_i=\det(g_i).
\]
Here \(\det(\Lambda^2 g_V)=\delta_V^{b-1}\). On \(P(T)\ne0\), reject if ordinary TI rejects. If it accepts, adjust an arbitrary ordinary transporter by scalar matrices in the three modes whose scalar product is one. Since the \(b\)-th and \(c\)-th power maps on \(k^\times\) are bijective, choose the second and third scalars to correct the determinants in \(V,W\), and set the first scalar to their inverse product. The semi-invariant weight after this adjustment is just the \(b\)-th power of the remaining determinant in \(U\). Thus equality of \(P(S)\) and \(P(T)\) holds exactly when this determinant equals one. This argument needs no calculation of the transporter, and it applies to every ordinary witness, with arbitrary stabilizer. The dense Koszul matrix is polynomial in the original dimensions. In particular this uses a polynomial-size determinant over the given fixed field, even when \(c\) grows.

## Explicit witnesses

Take \(V\) with basis \(e_0,\ldots,e_{2s}\). Write \(m=2s\) and let \(S_0\) be the forward shift \(e_i\mapsto e_{i+1}\) for \(i<m\), and \(e_m\mapsto0\). Let \(I_0\) be the inclusion of the first \(m\) coordinates. We first build a tensor for \(c=2\), so \(U^*=k^m\). The two coordinate maps \(U^*\to V\) are \(I_0\) and \(S_0 I_0\).

A domain vector of \(K\) is represented by a matrix with columns \(x_i\in V\), \(0\le i<m\). Adjoin a zero last column and call the result \(X\). In the first output the wedge equations are equivalent to \(X=X^{\mathsf T}\), hence the last row is zero too. In the second output they are equivalent to \(S_0X=XS_0^{\mathsf T}\). More generally if
\[
 D=S_0X-XS_0^{\mathsf T},
\]
then for \(0\le i<m,\ 0\le j\le m\) one has
\[
 X_{ij}=\sum_{t=0}^{\min(j,m-i-1)}D_{i+1+t,j-t}. \tag{1}
\]
Indeed the equation at \((i+1,j)\) reads \(X_{ij}-X_{i+1,j-1}=D_{i+1,j}\), taking indices outside the square as zero. Iteration stops at the zero last row or a negative column. In particular \(D=0\) forces \(X=0\), so this witness is invertible.

For \(c=3\), take \(U^*=k^{2s}\oplus k^s\). Let \(J:k^s\to V\) send its coordinate \(j\) to \(e_j\) and \(B:k^s\to V\) send it to \(e_{s+1+j}\), for \(0\le j<s\). Let \(C:V\to V\) send \(e_j\) to \(e_{s+1+j}\) for \(0\le j<s\) and all other basis vectors to zero. Use the three coordinate maps
\[
 (I_0,0),\qquad (S_0I_0,-B),\qquad (CI_0,J).
\]
A kernel vector is given by \(X\) as above and a \(b\times s\) matrix \(Y\) for the second summand. The first output again gives \(X=X^{\mathsf T}\) and zero last row and column. The second and third give respectively
\[
 S_0X-XS_0^{\mathsf T}=D=BY^{\mathsf T}-YB^{\mathsf T},
 \qquad CX-XC^{\mathsf T}+JY^{\mathsf T}-YJ^{\mathsf T}=0. \tag{2}
\]
The wedge equations are exactly the skew difference equations, with the common choice of signs from writing \(u\wedge x\).

Call indices \(0,\ldots,s-1\) low and \(s,\ldots,2s\) high. Let \(H\) be the low \(s\times s\) block of \(Y\). The low-low equations in the last display give \(H=H^{\mathsf T}\). The low-high equations give \(Y_{s+x,i}=X_{x-1,i}\) for \(1\le x\le s,\ 0\le i<s\), and \(Y_{s,i}=0\). Formula (1) expresses \(X_{x-1,i}\) as a sum of entries of \(D\) of index sum \(x+i\). Every nonzero entry of \(D\) has at least one index \(\ge s+1\) because of \(B\). Therefore
\[
Y_{s+x,i}=0\qquad\text{whenever }x+i\le s .
\]
A high-high term of \(D\) coming from \(Y_{s+x,i}\) pairs that index \(s+x\) with \(s+1+i\). Any such nonzero term then has index sum \(\ge3s+2\). None can contribute to the high-high equations for \(CX-XC^{\mathsf T}\), whose use of (1) has sums \(s+x+y\) with \(0\le x<y\le s\).

For these high-high equations we can thus use only \(H\) in \(D\). For \(1\le x\le s\) and \(0\le y\le s\), put \(u=x+y-1\), \(L=\max(0,x+y-s)\), \(M=\min(s-1,u)\). In (1) for \(X_{x-1,s+y}\), the terms with first index high and second low sum to \(\sum_{i=L}^{M}H_{i,u-i}\). The terms with first index low and second high sum to \(-\sum_{i=x}^{M}H_{i,u-i}\). These ranges follow from \(D_{s+1+j,i}=H_{ij}\), \(D_{i,s+1+j}=-H_{ij}\) for low \(i,j\); the index \(s\) gives neither term. Thus
\[
 (CX)_{s+x,s+y}=\sum_{i=L}^{x-1}H_{i,u-i}.
\]
The same formula gives zero for \(x=0\), as does \(C\). For \(0\le x<y\le s\) the skew difference then yields
\[
 \sum_{i=x}^{y-1} H_{i,x+y-1-i}=0 . \tag{3}
\]
Intervals of length \(1\) give the diagonal of \(H\) zero. For any larger interval, subtract its inner interval equation (interpreting the empty interval as sum zero). This gives \(H_{x,y-1}+H_{y-1,x}=2H_{x,y-1}=0\). Over odd characteristic all of \(H\) vanishes. It follows from the low-high equations and (1) that all high rows of \(Y\) also vanish, since \(D\)'s entries at the low-low index sums could only have involved the now zero \(H\). Now \(Y=D=0\) and (1) gives \(X=0\). This proves invertibility at \(c=3\).

For any odd \(c\ge3\), take the \(c=3\) witness and \((c-3)/2\) copies of the \(c=2\) witness on direct sums in \(U^*\) and \(W\), keeping \(V\) common. The Koszul matrix is a direct sum and is therefore invertible. This supplies the claimed nonempty family.

## Logarithmic defects

The same shape admits a polynomial-size ordinary TI reduction when \(d=\dim\ker K(T)=\dim\operatorname{coker}K(T)=O(\log N)\), where \(N\) is the dense input length. This includes singular Koszul flattenings. A different rank on the target precludes any transporter. If the ranks are equal, choose domain frames consisting of a kernel basis and lifts of a complement. In the codomain choose the images of the complement vectors followed by lifts of a cokernel basis. Write \(\gamma_T\) for the ratio of the codomain and domain frame determinants, and likewise for the target \(S\).

For every ordinary tensor transporter, the induced maps \(L=g_U^{-\mathsf T}\otimes g_V\) on the domain and \(R=\Lambda^2g_V\otimes g_W\) on the codomain satisfy \(RK(T)=K(S)L\). Their actions on the complement quotient and on the image have the same determinant in the displayed frames. Cancelling gives
\[
 \delta_U^{\,b}\delta_V^{\,a}\delta_W^{\,\binom b2}
     =\frac{\det R}{\det L}
     =\frac{\gamma_S}{\gamma_T}
      \frac{\det(R|_{\operatorname{coker}})}
           {\det(L|_{\ker})}.
\]
Here the cokernel notation denotes the induced quotient map. Keep the original tensor as one relation of a tensor system. Include the wedge multiplication \(V\otimes V\to\Lambda^2 V\), the tensor-product maps for domain and codomain, the Koszul map, and the inclusions and quotient projections defining its defects. The corresponding maps in an isomorphism of such systems are forced to be the induced maps of the original transporter. Dualization on \(U\) can be forced by the evaluation pairing to a fixed scalar line. Every original transporter extends by its induced maps.

Adjoin the exterior power ladders for the two defects, with multiplication by degree one. These force the top-line actions to be their determinants. A linear arrow from the kernel top line to the cokernel top line with coefficient \(\gamma_T^{-1}\) at the source and \(\gamma_S^{-1}\) at the target requires the right-hand side of the display to be one. For \(d=0\), use fixed scalar lines. This condition is equivalent to existence of a signed transporter by the scalar correction in the first section. The ladder dimensions are \(2^d\), and the tensor-system compiler produces one ordinary same-field 3-TI pair of polynomial size for logarithmic \(d\). This argument uses the determinant comparison for kernel and cokernel from prior Koszul defect calculations. Its application here tests the entire surviving determinant condition on this format. [Earlier Koszul defect construction](https://github.com/Dugongue/MathProofs/blob/main/RawTensorSignReductions/LargeDefectKoszul.md) · [Tensor-system compilation](https://arxiv.org/html/2306.03135v2#S4) · [Packing a variable number of labels](https://github.com/Dugongue/MathProofs/blob/e1dd0327f41109018c3bd7608dc15da84a032f77/LinearStructureUniversality/PRIOR-UNIFORM-PACKING.md)

## Balanced tensors by intrinsic block assembly

For any prescribed determinant triple, multiply the target by diagonal maps with the inverse prescribed determinants. A signed comparison with this modified target accepts precisely when the original triple is attainable. Both Koszul source tests therefore give the local determinant compilers needed by [modular assembly](WorstCaseEncoding.md). For example, over \(\mathbb F_3\) one ordinary TI query suffices for an arbitrary source whose intrinsic primitive blocks are, up to the choice of wedged mode, in the shapes and defect bounds of this note. The target is arbitrary. This includes balanced tensors, and the number of blocks and mode dimensions may all grow. The decomposition and orientation calibration are computed as part of the comparison.

The explicit nonsingular witnesses are concise and indecomposable. Surjectivity gives full support in \(W\), and injectivity gives full support in \(U\). If the dimension \(t>0\) of the support in \(V\) were smaller than \(b\), restricting the domain to \(U^*\otimes k^t\) would require an injection into \(\Lambda^2 k^t\otimes W\). But \(at=ct(b-1)/2>ct(t-1)/2\). For indecomposability, assume a nontrivial direct sum of full-support blocks in all three modes. For a block with spaces \(V_j,W_j\), the projection of \(K(T)\) to \(\Lambda^2(V/V_j)\otimes W_j\) is zero. Surjectivity therefore forces \(\dim V_j\ge b-1\) for every nonzero block. With \(b\ge3\), two such blocks are impossible.

To see that there are genuinely different ordinary and signed orbits even on this balanced class, work over \(\mathbb F_3\) and take \(b\equiv3\bmod4\), \(b\ge7\), and \(c=b+2\). Then \(a,b,c\) are distinct and odd, and the three exponents in the determinant law are odd. A single nonsingular witness has exactly the stabilizer determinant triples of product one, since scalar triples realize all four and the semi-invariant rules out product minus one. The direct sum of its three cyclic mode permutations is a balanced cube of side \(a+b+c\). Its primitive block formats are distinct, so the stabilizer preserves each block, and its determinant image is again exactly the product-one subgroup. One reflection in the first mode gives an ordinary twin with no signed transporter. A direct sum of two such balanced cubes from different values of \(b\), with all six ordered block formats distinct, gives unbounded even side lengths with the same property.

## Scope

The reductions cover every input pair with their stated source conditions, at fixed fields including \(\mathbb F_3\). Even though every dimension can grow, this class has the special dimension relation \(2a=(b-1)c\). No density bound over fixed fields is needed. The proof uses a concrete polynomial-size Koszul determinant on this family. It gives no polynomial transformation from arbitrary square tensors into the family that preserves signed equivalence. The determinant transformation law is the usual Koszul functoriality. [Landsberg, *Geometry and Complexity Theory*, §3.3](https://doi.org/10.1017/9781108183192)
