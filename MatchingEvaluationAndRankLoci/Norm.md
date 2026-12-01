# Recovering signs from three norm-form contractions

**Theorem.** Work over \(k=\mathbb F_3\). Consider an \(n\times n\times n\) source, \(n\ge2\), as a trilinear form. Assume that in each of the three modes its determinant of contraction, **as a formal homogeneous polynomial**, is \(c\,N_{K/k}(\ell(x))\), with \(K=\mathbb F_{3^n}\), \(c\in k^\times\), and an unknown \(k\)-linear isomorphism \(\ell\) from that argument space to \(K\). There is a deterministic polynomial-time algorithm for the entire determinant profile to an arbitrary raw target. It uses neither a TI oracle nor a discrete-logarithm algorithm. The theorem has a source promise; the smaller two-term class below has a directly checkable sufficient certificate after reconstruction. A pointwise identity of functions on \(k\) would be insufficient for the differential step.

## Recover the field without expanding the determinant

For one mode write the contraction as \(M(x)\). Choose any nonzero basis vector \(x_0\); its contraction is invertible on the promise. Put \(Z_x=M(x_0)^{-1}M(x)\). In raw coordinates compute the forms
\[
 B(x,y)=\operatorname{tr}(Z_x Z_y),\qquad
 C(x,y,z)=\tfrac12\operatorname{tr}\big((Z_xZ_y+Z_yZ_x)Z_z\big).
\]
The factor \(2\) is a unit over \(k\). Define \(\mu(x,y)\) by solving \(B(\mu(x,y),z)=C(x,y,z)\) for every basis vector \(z\).

To verify the construction put \(p=\det M\) and differentiate the rational function \((\partial_x p)/p=\operatorname{tr}(M^{-1}M(x))\) formally. At \(x_0\) its first derivative in \(y\) is \(-B(x,y)\); its next derivative in \(z\) is \(2C(x,y,z)\) by the inverse matrix rule and cyclicity of trace. On the other hand \(p\) splits over the algebraic closure into the \(n\) conjugate linear forms. The same derivatives on that product are respectively
\[
 -\operatorname{Tr}_{K/k}(\xi_x\xi_y),\qquad
 2\operatorname{Tr}_{K/k}(\xi_x\xi_y\xi_z),\qquad
 \xi_x=\ell(x)/\ell(x_0).
\]
No division by \(3\) or logarithm power series occurs. The field trace pairing is nondegenerate by separability. Hence \(\mu\) is exactly field multiplication in the coordinates \(x\mapsto\xi_x\), with unit \(x_0\). Bilinear and trilinear arrays, rather than a dense degree-\(n\) polynomial, suffice.

Run this construction on both inputs in all three modes and give the recovered fields common frames using the fixed-characteristic root splitting detailed in [the field subpencil proof](Field.md). When needed, field testing on a computed multiplication table can also be done by checking commutativity, associativity and the unit, then verifying \(F^n=1\) and \(\dim\ker(F-1)=1\) for the cubing map. The first equality implies reducedness; a finite reduced commutative algebra is a product of finite fields and each factor contributes one fixed coordinate. Failure of a required test on the target rejects it for a promised source.

Every transporter is semilinear in each recovered field frame. Indeed the norm of its image of \(x\) is a nonzero scalar multiple of the source norm as a formal polynomial, by determinant covariance and the identifications just proved. Over the algebraic closure, unique factorization on the two products of linear forms identifies the identity-embedding factor on the target with a scalar times a conjugate source factor. Evaluating at \(1\) identifies the scalar in \(K^\times\). The map is therefore \(x\mapsto a x^{3^i}\) in these frames. If the third argument is dualized to become the output of a bilinear tensor, use the field trace to identify the dual field frame. Inverse adjoints of invertible semilinear maps for this pairing are again semilinear. Raw basis determinants and dual frames must be retained; ternary signs are unchanged by inversion.

## Test every sign without searching through field elements

Identify the tensor with a bilinear map to \(K\) in the three field frames. Every \(k\)-bilinear map has a unique representation
\[
 S(x,y)=\sum_{s,t=0}^{n-1} A_{st}x^{3^s}y^{3^t},\qquad A_{st}\in K.
\]
Obtain the coefficients by a linear solve on basis pairs. Uniqueness follows by applying the one-variable polynomial degree bound twice, and the dimension count gives existence.

For a target coefficient array \(B_{st}\), try the \(n^3\) exponent triples \(i,j,k_0\). Write the candidate maps as \(aF^i,bF^j,cF^{k_0}\), with \(F(x)=x^3\). The transport equation is equivalent to
\[
 B_{st}\,a^{3^s} b^{3^t}
   =c\, A_{s+i-k_0,\,t+j-k_0}^{\,3^{k_0}}
\]
at every pair, subscripts modulo \(n\). Reject different supports; omit equations with both coefficients zero. Each surviving equation prescribes a monomial in three nonzero elements of \(K\). Append the three raw sign prescriptions: in a mode with source and target field-to-raw frame matrices \(L_A,L_B\) the determinant is
\[
 \det(L_B)/\det(L_A)\cdot (\det_k F)^i\cdot a^{(3^n-1)/2}.
\]
Use the corresponding variable and exponent on each mode. Thus each prescribed sign is one more monomial equation with known right hand side \(+1\) or \(-1\).

For completeness, collect the integer exponents in a matrix \(H\) with three columns and the right hand sides in a group-valued column \(d\). Unimodular row operations on \(H\) multiply, invert or exponentiate entries of \(d\); unimodular column operations are bijective monomial changes of the three variables. Compute the Smith form with its transformation matrices. A zero row requires transformed right side \(1\); a nonzero diagonal \(e\) requires \(d'^{(3^n-1)/\gcd(e,3^n-1)}=1\), exactly the power-image test in the cyclic group \(K^\times\). These checks are necessary and sufficient simultaneously. Integer exponents have \(O(n)\) bits initially. Polynomial-bit Smith algorithms with multipliers and modular exponentiation give polynomial total bit cost; one can pad the exponent matrix by zero columns to use a square Smith routine. The transformations preserve feasibility with the extra unconstrained variables. Try the eight sign triples and take the union of successes across exponent choices. This computes exact feasibility, without needing to extract roots in \(K^\times\) to produce a transporter. For an arbitrary target outside the norm promise, any YES still supplies exact existence via the coefficient equations; if ordinarily isomorphic to a promised source it necessarily has the norm property and all transporters were covered. [Kannan and Bachem](https://epubs.siam.org/doi/10.1137/0208040)

There is a short direct elimination for the three unknowns. Append the valid row with exponent vector (group order, 0, 0) and right side one. Use integer Bézout row operations to accumulate the gcd of the first column in that row and clear the first entry of each other row. Apply the same multiplicative operations to the right sides. The pivot exponent (e) divides the group order (m). For fixed values of the other variables, a first variable satisfying the pivot exists precisely when the quotient of its right side by its remaining monomial is an (e)-th power. Raise the resulting equation in the remaining variables to (m/e) in the sense that both the original right side and remaining monomial are raised to this power and equated. Keep all other cleared rows and repeat. With no variables every right side must equal one. At each elimination step nonpivot exponents can be reduced modulo (m), so the arithmetic and field powers have polynomial bit cost. [Executable multiplicative elimination](characters.py)

## Balanced scalar tensors with no matches and no low-rank points

Let \(n\ge11\) be any odd prime and use the trilinear form
\[
 (a,x,z)\ \longmapsto\ \operatorname{Tr}_{K/k}(a x z+a^{27} x^3 z).
\]
The following statements hold in every argument ordering. The exponent positions of the second term are \(3,1,0\) modulo \(n\). By Frobenius invariance of trace subtract the output position from all three positions of that term. With the trace-dual output frame the corresponding bilinear pencil is \(M(a)x=ax+a^{3^u}x^{3^v}\), with \(u,v\) the two resulting nonzero, unequal differences. All differences here and below are taken modulo \(n\).

After extension to the algebraic closure, multiplication in \(K\) is diagonal in its \(n\) embedding coordinates and \(F^v\) is a single \(n\)-cycle. A contraction matrix has one diagonal and one cyclic shifted diagonal. Its determinant has only their two permutation terms, since choosing one shifted entry forces the next around the cycle. Both products equal the product of all \(n\) label coordinates; the signs agree for odd \(n\). Thus its formal determinant is \(2N(a)\) up to fixed frame scalars. Every nonzero rational slice has full rank in all three modes. No fixed low-rank bound gives a nonzero point for all \(n\).

The ordered endomorphism algebra in each mode is scalar. Write an ordered output endomorphism as \(\sum h_i F^i\). In \(h M(a)x\) it contributes supports \((i,i)\) and \((u+i,v+i)\) in the independent bilinearized monomials in \(a,x\). These two lists are disjoint since \(u\ne v\). On the other side \(M(a)g x\) has only first indices \(0,u\). A nonzero \(h_i\) therefore requires \(i,i+u\in\{0,u\}\), forcing \(i=0\). The coefficient of \(a\) then gives \(g=h_0 I\); the other term requires \(h_0^{3^v}=h_0\), so \(h_0\in k\).

For a symmetric or alternating matching write \(w(x)=\sum_i w_i x^{3^i}\) using the trace pairing. Symmetry up to sign for all \(a\) requires the bivariate expression
\[
 w(x)y+\big(w(x)y^{3^v}\big)^{3^{-u}}
\]
to equal its signed transpose, where \(3^{-u}\) denotes inverse Frobenius exponent. Its second-variable positions are \(0,v-u\), distinct. Its first-variable positions for a nonzero \(w_i\) include \(i,i-u\); there is no cancellation between the two lists because their second positions differ. Hence \(i\in\{0,v-u\}\cap\{u,v\}\). This intersection is empty: the positions \(0,1,3\) are distinct and none is the midpoint of the other two modulo any prime \(n\ge11\). This proves vanishing of all matching spaces in all six orderings.

Nevertheless the norm test gives the full sign coset in polynomial time, for all raw bases. In the displayed common field frames the self profile has product of the three signs positive. Indeed no nonzero translation stabilizes the two-position coefficient support in \((\mathbb Z/n)^2\), so the three Frobenius powers coincide. The equation at \((0,0)\) gives \(c=ab\). The determinant of \(F\) is positive since its order divides odd \(n\); all norm signs thus cancel in the product. The ordinary scalar stabilizers realize every product-positive triple because all dimensions are odd. Reflecting one mode gives exactly the four product-negative triples, hence a signed-NO target. The algorithm computes the offset even after independent unreported basis changes on both sides.

For this concrete subfamily there is also a sufficient raw certificate after field reconstruction: check the bilinearized arrays for the two-term support, up to index shifts, and check equality of the field norms of the two nonzero coefficients. A shared nonzero factor can be absorbed in the output; the two cyclic determinant products then have equal nonzero constants. Using the same exponent gaps in all argument orderings proves the three norm properties directly from the recovered representation. The general algorithm does not assert a polynomial recognition test for every three-norm-form source.
