# Quadratic slices remove the cyclic-chart hypothesis

Let \(k=\mathbb F_3\) and let \(T:V_1\times V_2\times V_3\to k\) be a trilinear form. Suppose subspaces \(W_i\subseteq V_i\) satisfy \(T(W_1,W_2,W_3)=0\), and write \(Q_i=V_i/W_i\). Compare \(T,T'\) with their respective specified subspaces.

1. For any prescribed invertible quotient maps \(H_i:Q_i\to Q'_i\), there is a deterministic polynomial-time algorithm computing the full raw determinant image of the transporters over \(H\). There is no dimension bound on the subspaces or quotients in this statement. No pairings are required to be perfect.
2. If \(\dim Q_i=O(\log L)\) for input length \(L\), the full determinant image for transporters preserving the specified subspaces has a deterministic polynomial-time Turing reduction to ordinary TI over \(k\). If \(\dim Q_i=O(\sqrt{\log L})\) it is computable in deterministic polynomial time without an oracle.
3. The same statements apply to raw tensors when the subspaces are computable and intrinsic. In particular they apply to the rank-locus hypotheses in the main note with the cyclic-chart hypothesis removed. Equality of the three subspace dimensions is unnecessary if the dimensions are given or chosen by the first valid dimension triple in a fixed order.

## Homogenization

Fix quotient maps \(H_i\). For each \(i\), let \(\mathcal E_i\) consist of \(0\) and the vectors of one source quotient basis. Use their \(H_i\)-images as the target lists, in the same order. For each \(q=(q_1,q_2,q_3)\in\prod_i\mathcal E_i\) use the linear space
\[
U_q=\{(v_1,v_2,v_3,t):\pi_i(v_i)=tq_i\text{ for }i=1,2,3\}
\]
and the four projections \(p_i:U_q\to V_i\) and \(p_0:U_q\to k\). On \(U_q\) there is a homogeneous quadratic form \(b_q\) specified by the polynomial identity
\[
t b_q(v_1,v_2,v_3,t)=T(v_1,v_2,v_3).
\]
Indeed, choose lifts \(e_i\) of \(q_i\) and write \(v_i=w_i+t e_i\). Then \(T(v_1,v_2,v_3)\) has zero term at \(t=0\), by the triple vanishing. It is therefore divisible by \(t\) as a polynomial on \(U_q\). The quotient is independent of the chosen lifts. Over \(k\) use polarization to represent it by a symmetric bilinear form. Define the target spaces and forms by the same construction.

Consider isomorphism of the linear diagram consisting of the \(V_i,Q_i\), the shared line \(k\), the \(U_q\), their projections, the quotient maps \(\pi_i\), and an arrow \(k\to Q_i\) for each quotient basis vector. Impose preservation of each \(b_q\) and identity on \(k\). Then the arrows from \(k\) force the prescribed \(H_i\), and the four projections force the isomorphism on \(U_q\) to act by \((g_1,g_2,g_3,1)\). A tensor transporter over \(H\) gives a diagram isomorphism, by substituting in the displayed polynomial identity and canceling \(t\).

Conversely, preservation of \(b_q\) on \(t=1\) gives the tensor identity for arbitrary \(v_i\) whose quotient images belong to the three chosen lists. In each mode, such vectors contain \(W_i\) and one lift of each quotient basis vector. Their span is \(V_i\). Since both sides of the original tensor identity are trilinear, the identity holds everywhere. This proves an exact correspondence, with the same maps on every original mode. The number of \(q\)'s is \(\prod_i(1+\dim Q_i)\), polynomial even for unbounded quotient dimensions.

## Linear diagrams with quadratic forms are ordered congruence

For each space \(X\) of the diagram, use separate summands \(X\) and \(X^*\) in a single vector space. Include an individual nonsymmetric form with only the evaluation block, in rows \(X^*\) and columns \(X\). The left radical is the sum of all blocks except \(X^*\); the right radical is the sum of all blocks except \(X\). Intersecting the appropriate radicals of all the marker forms recovers every summand separately. Each isometry therefore restricts to \((g_X,g_X^{-\mathsf T})\) on this pair, by preservation of evaluation. Zero-dimensional summands can be omitted. Encode an arrow \(L:X\to Y\) by the individual form \((y^*,x)\mapsto y^*(Lx)\) supported on rows \(Y^*\) and columns \(X\). Its preservation is exactly \(L'g_X=g_Y L\). A form on a diagram space is simply placed on that primal block.

Temporarily allow a map \(s\) on the shared line \(k\). Over \(\mathbb F_3\), \(s=\pm1\). An ordered congruence solution normalizes to one fixing that line by multiplying all primal maps by \(s\) and all dual maps by \(s^{-1}=s\). This leaves every arrow and form intact. Conversely a diagram isomorphism fixing the line supplies a tuple isometry with \(s=1\).

This constructs an ordered tuple of polynomial size. Use the constructive ordered tuple isometry algorithm after splitting the matrices into symmetric and alternating parts. The markers give trivial common radicals, and the individual summands are preserved by the adjoint algebra through intersections of their radical equations. Thus the semisimple calculation in the main note gives the joint image of the signs on the original three mode blocks and the shared line. Normalize each original sign by the factor \(s^{\dim V_i}\). This operation is a character on the source stabilizer, so applying it to the exact stabilizer sign subgroup and the sign of one reference solution gives the exact raw determinant image over \(H\). [Ivanyos–Qiao, Theorems 7 and 18 and Corollary 9](https://arxiv.org/html/1708.03495v3)

The symmetric and alternating parts together span both each evaluation marker and its transpose. This gives the trivial common radicals used above and makes each summand invariant under both components of an adjoint pair. The mixed-diagram conversion belongs to the established theory of self-dual representations. Its explicit form here permits extraction of the original three determinant signs. [Sergeichuk, Classification problems for systems of forms and linear mappings](https://arxiv.org/abs/0801.0823)

## Varying the quotient maps

For logarithmic quotients, use partial vector pins and ordinary TI to extract a reference quotient map and generators of the source quotient action, by the stabilizer-chain argument in the main note. The algorithm above supplies the signs of lifts and the complete sign subgroup of the kernel. Their products give exactly the full set of signs. For square-root logarithmic quotients one can instead try all quotient-map triples in polynomial time. On raw inputs the rank-locus method of the main note still recovers the subspaces without the cyclic chart test, now using \(r_j+r_k\) for the rank threshold for each candidate dimension triple. The first candidate satisfying all tests is intrinsic.

## A family with no perfect cyclic chart

Take the codimension-one family from the main note with \(d\) odd and \(d\ge5\), but set \(P=\operatorname{diag}(I_{d-1},0)\) and keep \(M=N=I_d\). The contraction-rank conditions hold since \(d-1>2\). Every nonzero chart has \(P\) singular, so none is a perfect cyclic chart.

For a self-transporter choose nonzero quotient scalars \(s_i\). For any chart the linear terms in the corresponding quadratic polynomials vanish. Preservation of the linear terms forces the shear into the radical of the target quadratic form, where it leaves the constant unchanged. The constant comparison therefore gives \(s_1s_2s_3=1\). The two perfect pairings give \(A_2=s_3^{-1}A_1^{-\mathsf T}\) and \(A_3=s_3s_1^{-1}A_1\). The three raw signs are all \(s_1\det A_1\). Taking every \(s_i=1\) and reflecting the last coordinate in all three \(W_i\) preserves every pairing and realizes the negative triple. Thus four special-linear classes lie in each ordinary orbit and every individual determinant marginal is full, even without a perfect chart.

This method uses the vanishing to lower degree on each linear slice. The theorem covers many tensors without a perfect cyclic chart. Its logarithmic-width Turing reduction does not assume that a marked slice exists in an unrestricted input.
