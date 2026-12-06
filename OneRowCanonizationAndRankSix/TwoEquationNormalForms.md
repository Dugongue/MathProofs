# Two compatibility equations and tight projected AND fibers

Put \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider a binary quadratic system, on a vector space with arbitrary auxiliary coordinates, whose solutions project linearly onto exactly \(A^m\). Let \(2r\) be the ordinary rank of its generic alternating polar pencil over the rational function field. In the effective coordinates obtained by eliminating the common radical, suppose the space \(C\) of independent compatibility equations has dimension two.

**Theorem.** If \(r<m\), then \(r=m-1\) and an affine change of the effective coordinates and a basis change in \(C\) give exactly one of the following forms:
\[
 (x_1x_2,\ uv),\qquad
 (x_1x_2,\ uv+x_1w_1).
\]
All other effective coordinates are free in the compatibility equations. The first form has feasible density \(9/16\), and the second has density \(1/2\). In the second form, every effective fiber over \(A^m\) is an affine flat of dimension \(n-2m-1\), where \(n\) is the effective dimension.

If, in either form, the quadratic visible map is a sum of a map on the displayed compatibility coordinates and a map on the remaining independent coordinates, then the ordinary rank bound \(2r\ge 2m\) holds. In particular, the two forms are candidates only if the visible map has genuine mixed terms across this split. The additive-map result is a sufficient rank bound, not an assumption about arbitrary projected presentations.

## Reduction, divisor and capacity

Let \(W\) be the common radical of the original polars, and choose an effective complement \(U\) of dimension \(n\). The equation vector on \(u+w\) is \(q(u)+Lw\) for one linear map \(L\), since the polar mixed terms vanish and the restriction to \(W\) has degree at most one. The compatibility space \(C\) is the span of the compositions of \(q\) with the functionals annihilating \(\operatorname{im}L\). Write \(S\) for its common zeros. Every effective feasible point \(u\in S\) has one visible value: \(\pi(\ker L)\) is a translation stabilizer of \(A^m\), which is trivial since the four points of \(A\) are affinely independent. Extend a linear right inverse of \(L\) from its image to the equation-value space. It gives a quadratic visible map \(\Phi\) on all of \(U\) with \(\Phi(S)=A^m\). Every compatibility polar and every coordinate polar of \(\Phi\) belongs to the restricted original pencil. Restricting to a direction subspace never increases ordinary generic rank.

For a binary quadratic \(f\) on an affine space of dimension \(N\), put \(\beta(f)=\mathbb E_x(-1)^{f(x)}\). Squaring the average and changing the second input to \(x+h\) leaves only translations \(h\) in the polar radical, by cancellation of the character in \(x\). On that radical the normalized restriction \(f(h)+f(0)\) is linear. Thus \(\beta(f)\) is zero or has absolute value \(2^{-s}\) for polar rank \(2s\). If a system of \(d\) quadratic equations on this space has all binary scalar polar ranks at most \(2s\), then its number of zeroes is
\[
 2^{N-d}\sum_{\lambda\in\mathbb F_2^d}
   \beta\left(\sum_i\lambda_i f_i\right)
\]
and is divisible by \(2^{N-d-s}\) whenever the exponent is nonnegative. In all cases a nonempty fiber has at least \(2^{N-d-s}\) points, since a negative exponent only weakens the lower bound.

Suppose a quadratic map on an \(N\)-dimensional affine domain takes values in \(A^m\) on the zero set of one quadratic \(f\). For any visible tuple \(y\in A^m\), one additional quadratic condition per block tests equality to \(y_i\) on that set. It is the affine indicator of \(y_i\) on the four affinely independent points in one block, composed with the quadratic visible map. Suppose the polars of those coordinates and of \(f\) lie in an ordinary-rank-\(2s\) pencil. The fiber divisor with \(d=m+1\) shows that the image has at most
\[
 (1+\beta(f))\,2^{m+s}
 \tag{1}
\]
points, by bounding each nonempty fiber below and the feasible domain by \((1+\beta(f))2^{N-1}\). With no constraint, the analogous bound is \(2^{m+s}\).

In the original problem with two compatibility equations, the divisor and surjectivity give \(|S|\ge 2^{n+m-r-2}\). If \(r<m\), then \(r=m-1\): a deficit of at least two would require \(|S|\ge2^n\), impossible for a nonzero compatibility equation. The feasible density is therefore at least \(1/2\). By applying the count formula to \(C\), the sum of the three nonzero compatibility biases is at least one. Some compatibility equation \(q_0\) accordingly has polar rank two and bias \(+1/2\). Otherwise each bias is at most \(1/4\), including the case of a nonconstant affine equation. A rank-two quadratic of positive bias is the indicator of one affine coset of its polar radical. This follows from the bias computation and the fact that its weight is \(1/4\). After an affine change we therefore have \(q_0=x_1x_2\).

## The second equation

Let \(H\) be the polar radical of \(q_0\). Restricting the full pencil to \(H\) reduces generic rank by at least two. Indeed, form \(B_{q_0}+tM\) over a rational function field with independent parameter \(t\), where \(M\) is generic in the original span. Pivot on a two-dimensional complement of \(H\), using the nonsingular constant block of \(B_{q_0}\). Its Schur complement begins with \(tM_{HH}\), so each nonzero minor of \(M_{HH}\) gives a nonzero minor of the same order of the complement. The original upper rank is thus at least two plus the restricted generic rank.

Choose a second basis equation \(q_1\) of \(C\). There are three selector slices with \(q_0=0\). If the polar rank of \(q_1|_H\) is zero, the feasible set on each slice is affine or empty. Its image has at most \(2^{m+r-1}\) points, by the unconstrained capacity bound and the rank drop. Three such images cannot cover \(4^m\) when \(r=m-1\). If the polar rank of \(q_1|_H\) is at least four, then the bias of the restriction of \(q_1\) on any of the three slices is at most \(1/4\). Apply (1) with \(s\le r-1\). The three image sizes sum to at most
\[
 3\cdot \frac54\,2^{m+r-1}<4^m .
\]
The only remaining possibility is polar rank exactly two on \(H\).

Choose coordinates \(u,v,w'\) on \(H\) so that the restricted quadratic part is \(uv\) and the \(w'\) coordinates span its radical. The full polynomial is then
\[
 uv+u\alpha(x)+v\gamma(x)+L_x(w')+q'(x)
\]
where \(x=(x_1,x_2)\), the two coefficients \(\alpha,\gamma\) are affine, and \(L_x\) is a linear functional on the \(w'\) coordinates that depends affinely on \(x\). Shifting \(u,v\) by \(\gamma(x),\alpha(x)\), respectively, removes the cross terms involving \(u,v\), with only a new quadratic \(q'(x)\). For a fixed \(x\) with \(x_1x_2=0\), the sign mean of this polynomial is zero if \(L_x\ne0\), and is \((-1)^{q'(x)}/2\) otherwise. Overall feasible density at least \(1/2\) requires the sum of the three slice biases to be at least one. Thus all three are \(+1/2\), or two are \(+1/2\) and one is zero.

If all three are positive, \(L_x\) vanishes at three affinely independent selector points and therefore vanishes identically. The function \(q'(x)\) is zero on those three points, so it is a multiple of \(x_1x_2\) and can be removed by a basis change in \(C\). This gives the first form and its density \(9/16\).

If exactly one bias is zero, permute the three feasible selector points by an affine change fixing the forbidden fourth point, to place the zero bias at \((1,0)\). Every permutation of those three points extends to this affine change since any three distinct points in the binary affine plane form an affine basis. Now \(L_x(w')=x_1\ell(w')\) for a nonzero linear functional \(\ell\), which can be chosen as a coordinate \(w_1\). The remaining \(q'(x)\) vanishes at \((0,0)\) and \((0,1)\), so it is a linear combination of \(x_1\) and \(x_1x_2\). Translate \(w_1\) to absorb the first term and change the basis in \(C\) to remove the second. This gives the second form. In it the \(x_1=0\) branch contributes \(3/8\) to the density and the \(x_1=1\) branch contributes \(1/8\), giving density \(1/2\).

## Tight divisibility forces affine fibers

Here is the general tight-divisibility fact. Let a quadratic fiber on an \(N\)-dimensional affine domain be defined by \(d\) equations whose polar pencil has generic rank at most \(2s\). If it has size exactly \(2^j\) for \(j=N-d-s\ge0\), then it is an affine \(j\)-flat. The case \(j=0\) is immediate. For \(j>0\), restriction to either side of an affine hyperplane retains the polar upper rank and gives divisibility by \(2^{j-1}\). Thus every linear character on the fiber either is constant or has equal numbers of positive and negative values. If \(x_0\) belongs to the fiber and \(D\) is the span of all its differences from \(x_0\), the character averages are therefore \((-1)^{\lambda(x_0)}\) for \(\lambda\) annihilating \(D\), and zero for every other \(\lambda\). These are precisely the averages for the uniform measure on \(x_0+D\). Orthogonality of binary characters gives equality of the two measures, proving the claim.

In the density-\(1/2\) form above, \(|S|=2^{n-1}\) and each of the \(4^m\) visible fibers has a divisor \(2^{n-m-2-r}=2^{n-2m-1}\). This exponent is nonnegative since the image has size \(4^m\). Every fiber must have size exactly its divisor to attain the total. The tight-divisibility fact yields the claimed affine geometry, without assuming in advance that any lifts or fibers are affine.

## Ordinary rank for a separable visible map

More generally, suppose the compatibility system is supported on a coordinate factor \(U_0\) with feasible set \(S_0\), and \(K\) is an unconstrained complementary factor. Suppose that \(\Phi(u,w)=\Phi_0(u)+\Phi_1(w)\) for \(u\in U_0,w\in K\), with each map quadratic. Let \(b_0\) be the rank of any binary compatibility polar supported on \(U_0\). For each visible block, its total range is the sum of the corresponding ranges of \(\Phi_0(S_0)\) and \(\Phi_1(K)\), and is precisely \(A\). At most one of the two summands can vary: two distinct nonzero differences from the two summands would produce a four-point affine plane in \(A\); if all available nonzero differences agree, the sum has at most two points. The varying factor must therefore supply the entire block. If \(h\) blocks are supplied by \(U_0\), surjectivity onto the full product requires \(|S_0|\ge 4^h\). The other \(m-h\) blocks are the full image of a quadratic map on the affine domain \(K\), which by the unconstrained capacity bound has ordinary generic polar rank at least \(2(m-h)\). Pivoting on the chosen rank-\(b_0\) compatibility form, exactly as in the earlier rank-drop argument, gives
\[
 2r \ge b_0+2(m-h).
\]

For the first normal form take \(U_0=(x_1,x_2,u,v)\). It has nine feasible points and contains a rank-four compatibility polar \(B_{q_0+q_1}\). Thus \(h\le1\) and \(2r\ge2m+2\). For the second take \(U_0=(x_1,x_2,u,v,w_1)\), with sixteen feasible points and the rank-four polar of \(q_1\). Thus \(h\le2\) and \(2r\ge2m\). This proves the sufficient rank bound in both cases.
