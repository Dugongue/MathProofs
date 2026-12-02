# A sharp ceiling for exterior-product flattenings in even dimensions

Let \(n\ge 2\) be even. The maximum potency of a Koszul flattening on \(n\times n\times n\) tensors, allowing arbitrary linear projections of the three modes, is exactly \(2n-2\). The same ceiling holds for tensor products of exterior-wedge maps in as many as all three modes and for block-diagonal sums of these maps. Thus this class of flattenings can certify border rank \(2n-2\) and cannot certify \(2n-1\) by the usual rank-ratio test.

The upper bound holds over every field, with the rank test on tensors and simple tensors over the algebraic closure. The polynomial-time integral construction below works over \(\mathbb C\) and gives a direct sharp witness over any field with at least \(n-1\) elements. The sharp lower bound over all fields follows from the Toeplitz construction of Derksen and Makam. The general question of Lovitz about arbitrary linear maps from tensors to matrices remains open. [Lovitz, Definition 2.2 and Question 1.2(ii)](https://arxiv.org/html/2610.08504v1) · [Landsberg's even-dimensional lower bound](https://doi.org/10.1016/j.jpaa.2014.12.016) · [Derksen–Makam, Theorem 1.10](https://arxiv.org/abs/1709.06131)

## 1. The usual one-mode Koszul flattening

For a nonzero linear map \(L\) from tensors to matrices, let
\[
 \rho(L)=\max_{\text{simple }s}\operatorname{rank}L(s),\qquad
 \operatorname{Pot}(L)=\frac{\max_T\operatorname{rank}L(T)}{\rho(L)}.
\]
Rank subadditivity and the fact that matrix rank at most a specified integer is Zariski closed give
\[
 \underline{\operatorname{R}}(T)\ \ge\
 \left\lceil\frac{\operatorname{rank}L(T)}{\rho(L)}\right\rceil.
\]
In particular, capacity to certify border rank \(2n-1\) requires potency strictly greater than \(2n-2\).

Write \(a,b,c\) for the dimensions after projecting the three modes. They are at most \(n\). The linear map on a simple tensor \(x\otimes y\otimes z\) wedges by \(x\) in the first mode and tensors the resulting map with \(\varphi\mapsto\varphi(y)z\). In exterior degree \(p\), \(0\le p<a\), its rank for nonzero \(x,y,z\) is \(\binom{a-1}{p}\). Indeed, extend \(x\) to a basis and wedge by it on the exterior monomials of the other basis vectors. The source has dimension \(b\binom ap\) and the target \(c\binom a{p+1}\). Therefore
\[
 \operatorname{Pot}(L)
 \le \min\left\{\frac{ab}{a-p},\,\frac{ac}{p+1}\right\}
 \le \frac{na}{\max\{a-p,p+1\}} .
\]
For \(a\le n-1\) the last expression is at most \(2na/(a+1)\le 2n-2\). For \(a=n\), one of \(a-p,p+1\) is at least \(n/2+1\); the sharper ceiling is \(2n^2/(n+2)\le 2n-2\). All potential projections and permutations of the modes are covered by this argument.

## 2. An explicit sharp tensor

Write \(m=n-1=2p+1\) and choose \(m\) distinct field elements \(\alpha_i\). Model the second-mode dual as the polynomials of degree less than \(n\), and the third mode as \(k^{p+1}\oplus k^{p+1}\). For \(v(t)=(1,t,\ldots,t^p)^{\mathsf T}\), define the first \(m\) slices by
\[
 X_i(f)=f(\alpha_i)v(\alpha_i)\ \oplus\ f'(\alpha_i)v(\alpha_i)\qquad(1\le i\le m).
\]
This uses Lovitz's evaluation-plus-derivative construction with two equal-size output blocks in the projected even-dimensional format. The last slice can be chosen to be any nonzero map supported entirely in the second output block. This makes the full tensor concise: the first slices are independent in the first output block by Lagrange interpolation, and invertibility of the projected map below forces the projected tensor to be concise in the two unprojected modes.

Project away the last slice and apply the degree-\(p\) Koszul map. A kernel element has polynomial coordinates \(f_I\) indexed by \(p\)-subsets \(I\) of \([m]\). At the output coordinate for a \((p+1)\)-subset \(J\), each of the two blocks in the equation is a linear combination of the \(p+1\) vectors \(v(\alpha_i)\) for \(i\in J\), with the exterior signs. They are a basis by the Vandermonde determinant. Thus, for each \(i\in J\), both \(f_{J\setminus\{i\}}(\alpha_i)\) and \(f'_{J\setminus\{i\}}(\alpha_i)\) vanish. Every \(f_I\) consequently has a double zero at each of the \(p+1\) nodes outside \(I\). The derivative criterion for a double zero holds in any characteristic by expansion at the node. Since \(2(p+1)=n\) and \(\deg f_I<n\), every \(f_I\) is zero.

The maps on the two exterior degrees have the same dimension because \(m=2p+1\). The flattening is therefore invertible, and its rank divided by \(\binom{m-1}p\) is
\[
 \frac{n\binom mp}{\binom{m-1}p}=\frac{nm}{p+1}=2n-2 .
\]
Choosing the integer nodes \(1,\ldots,n-1\) gives entries of bit length \(O(n\log n)\), and the dense output is computed deterministically in polynomial time.

The unprojected value in Section 1 is also sharp. Use \(n\) distinct nodes, exterior degree \(p=n/2-1\) and the same \(n=2(p+1)\) output coordinates. The Vandermonde argument still gives a double zero for each of the \(n-p=p+2\) nodes outside \(I\) and proves injectivity. The rank is the smaller side dimension \(n\binom np\). Thus without projecting any mode, the best bound certified by the usual one-mode Koszul flattening is \(\lceil 2n^2/(n+2)\rceil\), which is \(2n-2\) for \(n=2,4\) and \(2n-3\) for every even \(n\ge6\).

## 3. Exterior wedges in several modes

For each mode choose an ambient space \(E_i\), a linear map \(P_i:k^n\to E_i\), and an exterior degree \(p_i\). On \(x_1\otimes x_2\otimes x_3\), use the tensor product of the maps
\[
 \Lambda^{p_i}E_i\longrightarrow\Lambda^{p_i+1}E_i,
 \qquad \omega\longmapsto P_i(x_i)\wedge\omega .
\]
The usual one-mode Koszul flattening uses one wedge of arbitrary degree and the two endpoint exterior degrees on the other modes. At an endpoint \(p_i=0\) the wedge means the vector as a map from scalars, while \(p_i=\dim E_i-1\) means the vector as a covector after the volume identification. The transpose of a wedge map also has this form up to these identifications and the complementary exterior degree.

We can first reduce to \(E_i=\operatorname{im}P_i\). In fact choose a complement to the image in each \(E_i\). Decompose each exterior space according to its degree in the complement. Each wedge map preserves that degree and is a direct sum of wedge maps on exterior powers of its image with identity on the corresponding complement exterior powers. Tensoring the three decompositions yields a block-diagonal direct sum of the smaller maps with repetitions. Zero blocks can be dropped. For such a sum the maximum rank on simple tensors is the sum of the individual maxima. Over the algebraic closure choose each input vector outside the union of the finitely many proper kernels in its mode. The maximum rank on arbitrary tensors is at most the sum of the maxima. This reduces the bound to one block with all \(P_i\) surjective and also proves the claimed stability under block-diagonal sums of independently chosen maps.

Put \(a_i=\dim E_i\le n\), and assume the block is nonzero so \(a_i\ge 1\) and \(0\le p_i<a_i\). Counting exterior bases in its source, target and simple-tensor image gives
\[
 \operatorname{Pot}(L)\ \le\
 \min\left\{
 \prod_{i=1}^3\frac{a_i}{a_i-p_i},
 \prod_{i=1}^3\frac{a_i}{p_i+1}
 \right\}. \tag{1}
\]
If all three degrees are endpoints, each factor of the two products is \(1\) on at least one side, and the smaller product is at most \(n\). If just one degree is not an endpoint, consider the endpoints on the other two modes. If both favor the same side of (1), the other side is at most \(n\). If they favor opposite sides, the smaller product is at most \(na/\max(a-p,p+1)\), where \(a,p\) are the dimension and degree of the nonendpoint mode. Section 1 bounds this by \(2n-2\).

Suppose at least two degrees are not endpoints, in modes \(1,2\). Then \(n\ge4\). Set
\[
 x_i=\frac{n(a_i-p_i)}{a_i},\qquad y_i=\frac{n(p_i+1)}{a_i}.
\]
The right hand side of (1) is \(n^3/\max(\prod_i x_i,\prod_i y_i)\). We have \(x_i+y_i\ge n+1\), with both entries at least \(2\) for \(i=1,2\) and at least \(1\) for \(i=3\). Decreasing entries if needed, we can relax to \(x_i+y_i=n+1\) with the same lower bounds, since the sums of the lower bounds are at most \(n+1\). This only increases the bound.

Write \(t_i=\log(x_i/y_i)\), \(L_0=\log((n-1)/2)\), and \(M_0=\log n\). The relaxed domain is the box with \(|t_i|\le L_0\) for \(i=1,2\) and \(|t_3|\le M_0\). The maximum of the two products is minimized on the plane \(\sum_i t_i=0\). Indeed, if the sum is positive, decrease positive \(t_i\)'s towards zero until the sum is zero. This decreases the larger product \(\prod_i x_i\) while it remains at least the other one. For negative sum use the symmetric operation. On the plane, the two products agree and their common value is
\[
 \frac{(n+1)^3}{\prod_i(1+\exp t_i)} .
\]
Minimizing it means maximizing \(\sum_i\log(1+\exp t_i)\). This function is convex, so a maximum occurs at a vertex of the box-plane intersection. In particular, if two coordinates are interior, vary one up and the other down, preserving the sum. The function is convex along that segment, and at least one end has value no smaller. Repetition makes at least two coordinates box endpoints.

Up to changing all signs and interchanging the first two indices, the possible common products at those vertices are

| Box endpoints | Condition | Common product |
| --- | --- | --- |
| \(t_1=L_0,\ t_2=-L_0\) | All even \(n\ge4\) | \(n^2-1\) |
| \(t_1=t_2=L_0\) | \(n=4\), since \(2L_0\le M_0\) | \(180/13\) |
| \(t_1=-L_0,\ t_3=M_0\) | \(n\ge6\), since \(M_0\le 2L_0\) | \(2n(n^2-1)/(3n-1)\) |

The remaining sign choice with one short and one long endpoint has magnitude \(L_0+M_0>L_0\) for the required third coordinate and is infeasible. Each listed product is at least \(n^3/(2n-2)\). In the first row the difference after clearing \(2n-2\) is \(n^3-2n^2-2n+2>0\) for \(n\ge4\). The second has \(n^3/(2n-2)=32/3<180/13\). In the third, the inequality is \(n^3-3n^2-4n+4\ge0\) for \(n\ge6\). These inequalities prove \(\operatorname{Pot}(L)\le2n-2\) in the last case of (1), completing the ceiling for this class.

## Verification

The proof is written mathematics. The companion exact replay builds the projected and unprojected matrices over several finite fields, independently checks their ranks by elimination, and checks the dimension inequality for all triples of image dimensions and exterior degrees through bounded even \(n\). The ceiling for all linear maps would require an argument for a larger class of rank-one images, including general compressions after the Koszul map. [Lovitz's general question](https://arxiv.org/html/2610.08504v1#S1.SS2)
