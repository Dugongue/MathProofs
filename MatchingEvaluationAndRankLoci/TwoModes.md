# Two recovered field structures suffice

**The stronger norm-form theorem.** The polynomial-time full-profile algorithm needs the formal norm-form promise on **any specified two contraction modes** of a balanced ternary tensor. The remaining mode needs only to be spanned by the tensor values, which follows here from an invertible slice. Its maps are unrestricted. The target may be arbitrary. More generally the calculation below applies to two \(n\)-dimensional input modes equipped with computable field frames in which all candidate transporters between the pair are semilinear, and a spanned output space of any dimension. In the norm-form application the field frames and the coverage theorem are supplied by the trace calculation, without any extra input. [Trace reconstruction and its hypotheses](Norm.md)

For a trilinear representation, take the remaining argument dual as the output. Determinants of inverse duals have the same ternary signs. Identify the two input spaces separately with a common \(K=\mathbb F_{3^n}\) using the recovered frames on each tensor. Keep the original base-field basis on the output, of dimension \(y\). Compute
\[
 T_A(u,x)=\sum_{p,q=0}^{n-1} V_{pq}\, u^{3^p}x^{3^q},
 \qquad V_{pq}\in K^y,
\]
and correspondingly \(W_{pq}\) for the target. This representation is in the vector space obtained by extending the output scalars to \(K\). On actual input pairs the values lie in \(k^y\). For each raw output coordinate, linear solving on a pair of field bases recovers its unique array over \(K\). Independence follows by the root bound for linearized polynomials successively in both variables, and the number of coefficients is \(n^2\). The columns \(V_{pq}\) span \(K^y\) because they span all the actual evaluations after scalar extension.

Try each of the \(n^2\) pairs of input exponents \(i,j\). The unknown maps on the inputs are \(aF^i,bF^j\), and write \(H\) for the unknown output map. For an index \(t=(p,q)\) put \(\rho(t)=(p-i,q-j)\) with indices taken modulo \(n\), using representatives from \(0\) to \(n-1\) in exponents. Set
\[
 d_t=a^{3^{\rho(t)_1}}b^{3^{\rho(t)_2}}.
\]
By independence of monomials the transport law is equivalent to \(H V_t=d_t W_{\rho(t)}\) simultaneously at all indices. Choose an ordered set \(J\) of \(y\) indices whose source columns are a basis, by elimination. Reject the exponent pair if the corresponding target columns are dependent. Let \(V_J,W_{\rho J}\) be the two ordered basis matrices in raw output coordinates. Expand
\[
 V_t=\sum_{s\in J} A_{st}V_s,\qquad
 W_{\rho(t)}=\sum_{s\in J} B_{st}W_{\rho(s)} .
\]
A mismatched zero pattern rejects this exponent pair. Each simultaneous nonzero entry imposes just
\[
       d_s/d_t=B_{st}/A_{st}.
\]
All are monomial equations over \(K^\times\) in the **two** remaining unknowns. Conversely their satisfaction gives the unique invertible \(K\)-matrix
\[
 H=W_{\rho J}\operatorname{diag}(d_s:s\in J)V_J^{-1}.
\]
Its entries lie in \(k\): it maps every source evaluation at a base-field input pair to the corresponding target evaluation, and those source evaluations span \(k^y\) over \(k\). This descent uses the actual tensor equation, so neither the basis of coefficient columns nor the intermediate matrix needs to be rational beforehand.

The output determinant in the original basis is
\[
 \det H=\frac{\det W_{\rho J}}{\det V_J}\prod_{s\in J}d_s .
\]
Prescribing the output sign therefore appends one more monomial equation. For each input append its norm-sign equation with the Frobenius and original frame offset as in the trace reconstruction. Test this system by multiplicative elimination and take the union across exponent pairs and the eight prescribed triples. All field degrees, coefficient matrices, exponent bit lengths, and numbers of equations are polynomial in the input size. This proof avoids any classification of the output determinant polynomial.

Under the two-mode promise, a negative reconstruction test on the target safely rejects since the property is invariant under ordinary transport. Conversely any YES from a semilinear candidate satisfies the original equations exactly. The source need only satisfy the stated promise; the algorithm does not certify universal coverage by searching for field structures in arbitrary tensors.
