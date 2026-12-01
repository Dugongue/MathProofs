# Determinant-one tensor isomorphism from central Koszul determinants

**Theorem.** Let \(n=2m+1\ge3\), let \(q\) be any prime power, and put \(w=\binom{n}{m}\) and \(D=nw\). If \(\gcd(nw,q-1)=1\), there is a deterministic procedure using one ordinary tensor-isomorphism decision query that correctly decides determinant-one isomorphism from a uniform cubic source to **every** target on a source set of probability at least \(1-D/q\). The procedure recognizes its source set and uses \(\operatorname{poly}(D,n,\log q)\) bit operations under the usual explicit finite-field presentation. In particular it is bit-polynomial when \(n=O(\log\log q)\), and its source-set density tends to one when \(q/D\to\infty\). The nonvanishing used in this theorem holds in every characteristic.

The field may vary with \(n\). For example, take \(n=2^a-1\) with \(a\ge2\), and \(q=3^k\). The binomial \(w\) is odd by Lucas's theorem. For each prime \(\ell\mid nw\) with \(\ell\ne3\), the order of \(3\) modulo \(\ell\) is greater than one, because \(\ell\) is odd. Choose arbitrarily large prime integers \(k\) exceeding these finitely many orders. Then \(\gcd(nw,q-1)=1\). Taking \(k\ge 2^n\) gives the bit-polynomial scope above and \(D/q\to0\). The same extension-degree construction works in characteristic two for every odd \(n\), using the orders of \(2\) at the odd primes dividing \(nw\).

## The scalar readout

Take a tensor \(T\in A\otimes B\otimes C\) with these three dimensions \(n\). In bases fixed independently of \(T\), form
\[
 K(T):\Lambda^m A\otimes B^*\longrightarrow\Lambda^{m+1} A\otimes C,
 \qquad
 x\otimes\beta\longmapsto \sum_{i=1}^n (a_i\wedge x)\otimes T_i(\beta),
\]
where \(T=\sum_i a_i\otimes T_i\) and \(T_i:B^*\to C\). This is a square linear flattening of size \(D\). Its determinant \(P(T)\) is homogeneous of degree \(D\). If \(S=(g_1,g_2,g_3)T\), exterior functoriality gives
\[
 K(S)
  =(\Lambda^{m+1}g_1\otimes g_3)K(T)
     (\Lambda^m g_1\otimes g_2^{-\mathsf T})^{-1}.
\]
The determinants of the exterior powers are \(\det(\Lambda^j g)=\det(g)^{\binom{n-1}{j-1}}\). This follows by computing on diagonal matrices and extending the polynomial identity to all matrices. The weight in the first mode is
\[
 n\left[\binom{2m}{m}-\binom{2m}{m-1}\right]=\binom{2m+1}{m}=w,
\]
and it is \(w\) also in the second and third modes, where the sign on the second determinant from dualization cancels the inverse on the right. Thus
\[
 P(S)=\bigl(\det g_1\det g_2\det g_3\bigr)^w P(T).
\]

On the recognized source set \(P(T)\ne0\), query ordinary isomorphism. A negative answer rules out determinant-one isomorphism. On a positive answer compare \(P(S)\) and \(P(T)\). Since \(\gcd(w,q-1)=1\), equality holds exactly when the product of the three transporter determinants is one. Since \(\gcd(n,q-1)=1\), one can correct the individual determinants by scalar factors: use \(n\)-th roots of \((\det g_1)^{-1}\) and \((\det g_2)^{-1}\) in the first two modes, and the inverse product of these two scalars in the third. The scalar product is one, so the correction preserves the tensor, and all three new determinants equal one. This proves exactness for every target whenever \(P(T)\ne0\). Evaluating \(P\) uses field arithmetic and ordinary Gaussian elimination. The arbitrary-characteristic nonvanishing below allows Schwartz–Zippel to bound the fraction of excluded sources by \(D/q\).

## Nonvanishing in every characteristic

Use \(a_i\) for the basis of \(A\), and choose distinct scalars \(\xi_i\) in an extension of the coefficient field. This is always possible over an algebraic closure. Write \(v_d(\xi)=(1,\xi,\ldots,\xi^{d-1})^{\mathsf T}\) and identify \(B^*\) with vectors of coordinates \(f_1,\ldots,f_n\), and \(C\) with the direct sum of dimensions \(m+1,m\). On the cyclically ordered index set of size \(n\), let \(d(j,i)\) be the clockwise distance in \(\{1,\ldots,n-1\}\) for distinct \(j,i\). Take an auxiliary indeterminate \(t\), an integer \(L>m(n-1)^2\), and
\[
 \psi_i(f)=\sum_{j\ne i}t^{L\,d(j,i)+d(j,i)^2} f_j.
\]
Define the \(i\)-th slice of the constructed tensor by
\[
 X_i(f)=f_i\,v_{m+1}(\xi_i)\ \oplus\ \psi_i(f)\,v_m(\xi_i).
\]
The proof works over the rational function field in \(t\), with the chosen distinct scalars in its coefficient field.

Suppose that \(\sum_{|I|=m}a_I\otimes f_I\) belongs to the kernel of \(K(X)\), where \(a_I\) uses the increasing wedge order. For each \((m+1)\)-set \(J=\{j_0<\cdots<j_m\}\) the kernel equations are
\[
 \sum_{r=0}^m(-1)^r X_{j_r}(f_{J\setminus\{j_r\}})=0.
\]
The first block is square Vandermonde, so \(f_I\) has zero coordinates outside \(I\). In the second block the Vandermonde with \(m\) rows has a one-dimensional kernel. Its signed cofactors are \((-1)^r\Delta_{J\setminus\{j_r\}}\), where \(\Delta_I=\prod_{i<j,\ i,j\in I}(\xi_j-\xi_i)\). Cancelling the displayed wedge signs, we obtain
\[
 \psi_i(f_I)=\alpha_{I\cup\{i\}}\Delta_I\qquad(i\notin I)
\]
for one scalar \(\alpha_J\) per \((m+1)\)-set \(J\).

For each \(I\), the coefficient matrix of these equations in the \(m\) coordinates of \(f_I\) has rows \(I^c\), columns \(I\), and entries \(t^{L d(j,i)+d(j,i)^2}\). Taking the signed vector of maximal minors gives a necessary linear equation on the \(\alpha_J\). Divide by the nonzero common factor \(\Delta_I\). The resulting square linear system has rows \(I\), columns \(J\), and zero entries except when \(J=I\cup\{i\}\). The entry there is, up to sign, the minor with rows \(I^c\setminus\{i\}\) and columns \(I\).

We now prove that the lowest-degree terms of this square determinant come from one permutation and have leading coefficient \(+1\) or \(-1\). Fix its row \(I\). Regard vertices in \(I\) as origins and vertices in \(I^c\) as destinations, with one destination left unmatched. Rotate the cyclic word of signs \(+1\) at origins and \(-1\) at destinations so that its proper partial sums are nonnegative and its final sum is \(-1\). Such a rotation is obtained immediately after the first occurrence of the minimum of the cumulative sums in a linear reading. Let \(u\in I^c\) be its final vertex. Leaving \(u\) unmatched, the numbers of outstanding origins along consecutive edges define a nonnegative integral flow, with zero on the incoming and outgoing edges at \(u\). The divergence is \(+1\) at origins, \(-1\) at used destinations, and zero at \(u\). Since two flows with the same divergence differ only by a constant, this minimum-zero flow minimizes the sum of flows over all edges. It can be realized by a matching along clockwise paths: cut at an edge of zero flow, and in the resulting line match each used destination to an outstanding origin. The total path length of any matching gives precisely the sum of its edge flows. Thus the minimal total clockwise distance is the sum of the minimum-zero flow.

If the omitted destination changes from \(u\) to \(v\ne u\), the divergence drops by one at \(u\) and rises by one at \(v\). Relative to the flow above, subtract one on the clockwise arc from \(u\) to \(v\) and add a global constant. The outgoing edge at \(u\) originally had zero flow, so the least allowed constant is one, which works everywhere. The minimum total distance therefore increases by \(n-d(u,v)>0\). The chosen \(u\) is the unique minimum-distance omission. Reversing the circular orientation and exchanging origins with used destinations keeps zero flow adjacent to \(u\) and yields the minimum-distance omission for the origin set \((I\cup\{u\})^c\) in the reversed circle. Thus \(I\mapsto I\cup\{u\}\) is injective, and it is a bijection because the two middle levels have the same cardinality.

For the minimum-distance choice \(u\), every minimum-distance matching uses the same minimum-zero flow. Cutting at its zero edge identifies all these matchings with forward matchings on a line. Among them the increasing matching is the unique minimizer of the sum of squared distances. Indeed, if two increasing origins \(x<y\) are matched to inverted destinations \(b>a\), both assignments can be swapped to valid forward assignments since \(y<a\). This decreases the sum of squares by \(2(b-a)(y-x)>0\). Any matching without inversions is the unique increasing one. Because \(L>m(n-1)^2\), a positive change in total distance outweighs any possible reduction in total squared distances. Hence the minor in column \(I\cup\{u\}\) has one lowest-degree term, with coefficient \(\pm1\), and all other nonzero minors in this row have strictly higher valuation in \(t\).

Since these unique lowest entries form a permutation, the full incidence determinant has unique lowest-degree contribution and coefficient \(\pm1\). This coefficient is nonzero over every field. Thus all \(\alpha_J\) vanish. Each row's chosen maximal minor is nonzero, so the preceding equations then force \(f_I=0\) for each \(I\). We have proved injectivity of the square Koszul flattening for this witness over the rational function field. Consequently \(P\) is a nonzero polynomial over every coefficient field. The argument does not require evaluation of the witness at any particular small field element.

This construction adapts Lovitz's two-block Vandermonde witness. His derivative choice reduces to an unweighted inclusion matrix and its proof divides by integers up to \(m+1\). The weighted matching instead certifies nonvanishing in all characteristics, including those where that unweighted argument fails. The auxiliary parameter certifies a nonzero polynomial, whereas high density over the actual finite field uses \(D/q\). [Lovitz, Theorem 5.2 and Lemma 5.4](https://arxiv.org/html/2610.08504v1#S5)

## Combining the Koszul weight with a Hessian weight

A second exact test can apply when the Koszul weight alone has a common factor with \(q-1\). On \(P(T)\ne0\), define the rational bilinear form on the full tensor space by
\[
 H_T(X,Y)=\frac{D^2P(T)(X,Y)}{P(T)}
            -\frac{DP(T)(X)DP(T)(Y)}{P(T)^2}.
\]
Here \(DP\) and \(D^2P\) denote formal differentials and are defined in all characteristics. This form is computable by
\[
 H_T(X,Y)=-\operatorname{tr}\bigl(K(T)^{-1}K(X)K(T)^{-1}K(Y)\bigr),
\]
by differentiating the logarithmic derivative of an invertible determinant. For \(\rho=g_1\otimes g_2\otimes g_3\), differentiation of \(P(\rho T)=\delta^w P(T)\), where \(\delta=\det g_1\det g_2\det g_3\), gives
\[
 H_{\rho T}=\rho^{-\mathsf T}H_T\rho^{-1},
 \qquad
 \det H_{\rho T}=\delta^{-2n^2}\det H_T .
\]
The exponent follows from \(\det\rho=\delta^{n^2}\).

If \(\gcd(n,q-1)=1\) and \(\gcd(w,2n^2,q-1)=1\), the same one TI query suffices on sources where both \(P(T)\) and \(\det H_T\) are nonzero. Compare both scalar values against the target. Equality after a positive query gives \(\delta^w=\delta^{2n^2}=1\), hence \(\delta=1\). The scalar correction then gives determinant one in all three modes. Evaluating both quantities takes \(\operatorname{poly}(D,n,\log q)\) bit operations. The arithmetic condition alone makes no assertion about the density of this second source set.

For \(n=7\), a finite check verifies that this second source set is defined by two nonzero polynomials in characteristics \(11\) and \(101\). In each prime field use the \(343\) tensor coefficients in lexicographic order, obtained by taking each successive output of the standard Mersenne Twister \(\operatorname{mt19937}\) modulo the prime, with seed \(189379+50n+p\). Exact elimination on these explicitly specified tensors gives \(\operatorname{rank}K=245\) and \(\operatorname{rank}H=343\) in both cases. To apply this check over extensions, multiply \(\det H\) by \(P^{2n^3}\) to clear the denominators. The product of this polynomial with \(P\) has degree at most \(D+n^3(2D-2)\), so the excluded fraction is at most this degree divided by \(q\). In particular \(q=11^k\) for \(k\) not divisible by \(3\) has \(\gcd(7,q-1)=1\) and \(\gcd(35,98,q-1)=1\). Nevertheless \(5\mid q-1\), so the single Koszul weight \(w=35\) is insufficient there. This example uses the finite certificate for \(n=7\). Uniform nonvanishing of the Hessian for growing \(n\) is open in this argument.
## Numerical checks and scope

For \(m=1,\ldots,5\), enumerating the matchings in every incidence row confirmed the unique minimum omission, uniqueness after squared-distance refinement, the stated distance gap for every other omission, and the reverse-circle inverse. Taking \(t=2\), the reduced incidence matrices had ranks \(3,10,35,126,462\), respectively, both in \(\mathbb F_{8192}\) and \(\mathbb F_{65521}\). These are finite checks of the witness, while nonvanishing for all odd sizes and characteristics follows from the proof.

The older partially signed mixed discriminant is a full determinant-product semi-invariant only in characteristic two. The central Koszul determinant has the stated law in odd characteristic as well. Its size grows exponentially in \(n\), so the bit-polynomial and high-density scope here requires sufficiently large field size relative to \(n\). For a fixed finite field with unbounded \(n\), the theorem gives neither a polynomial-time reduction nor a high-density estimate. [Grochow and Qiao, tensor isomorphism](https://arxiv.org/html/1907.00309) · [Chen et al., special-linear versus ordinary tensor isomorphism](https://arxiv.org/abs/2306.03135)
