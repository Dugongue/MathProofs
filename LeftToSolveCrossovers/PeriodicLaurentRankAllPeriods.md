# Periodic Laurent rank in periods divisible by the characteristic

Use the notation and convention of [Quantitative periodic approximation of Laurent kernel rank](PeriodicLaurentRank.md). The same sharp estimate holds for **every** positive integer period m, including periods divisible by the coefficient characteristic. If k > 0 and D is the total degree from any chosen nonzero maximal minor after its monomial shift, then
$$
0\le \frac{\dim_{\mathbb F_p}K_m}{m^d}-(r-k)\le \frac{D}{m}.
$$
The k = 0 case again gives dim K_m = r m^d. Hence every period m > D recovers the generic nullity by taking the floor of the normalized dimension. In the full-shift finite-group setting of the companion proof, one period larger than all relevant degree bounds suffices simultaneously for every central prime-order layer.

## Truncated local factors

Extend scalars to an algebraic closure L of 𝔽_p. This leaves the dimension of the kernel of the finite convolution matrix unchanged. Write m = e n with e a power of p and n coprime to p. By Frobenius, z_i^m−1 = (z_i^n−1)^e. The Chinese remainder theorem gives one factor
$$
T_\lambda=L[y_1,\ldots,y_d]/(y_1^e,\ldots,y_d^e),
\qquad z_i=\lambda_i+y_i
$$
for each λ in the grid of n-th roots. The direct sum of the local kernels over these factors has dimension dim K_m. Fix a factor and call its kernel K_λ. Its underlying ring has L-dimension e^d.

For the lower bound on local nullity, multiply the entire matrix A by a common Laurent monomial to give it polynomial entries. That monomial is a unit in every local factor and preserves the generic rank. Fix distinct a_1,…,a_e in L and consider
$$
L[t,y_1,\ldots,y_d]/
\bigl(\prod_{j=1}^{e}(y_i-ta_j)\mid 1\le i\le d\bigr).
$$
This ring is free of rank e^d over L[t], using monomials with exponents less than e in all coordinates. At t = 0 it is the truncated local factor. Over L(t) it splits into a product of e^d copies of L(t), one for each tuple of distinct-root choices. On each such factor the evaluation of the polynomial matrix has rank at most k because every (k + 1)-minor vanishes identically. Thus the induced linear map of free modules has rank at most k e^d over L(t). Its specialized rank at t = 0 is also at most k e^d, since any nonzero specialized minor would imply a nonzero generic minor. Consequently
$$
\dim_L K_\lambda\ge (r-k)e^d.
$$

## Local upper bound

Let B be the k-by-k submatrix realizing the chosen minor h. At the current point λ write μ = ord_λ h, which equals ord_λ P for the ordinary polynomial P from the theorem. Every Laurent entry of B has a power series expansion in y because every λ_i is nonzero. Let Q be the nonzero homogeneous term of degree μ of the determinant in these expansions. Choose a vector b in L^d such that Q(b) ≠ 0. Choose b nonzero, which is also possible when μ = 0. Apply an invertible linear coordinate change y = Uu whose last column is b.

This coordinate change preserves the ideal of e-th powers. Indeed each (Σ_j U_ij u_j)^e is Σ_j U_ij^e u_j^e, and the coefficient matrix is invertible because its determinant is (det U)^e. In the new coordinates the determinant of the matrix on the line u_1 = ⋯ = u_(d−1) = 0 has order exactly μ in the remaining coordinate v = u_d.

Write S = L[u_1,…,u_(d−1)]/(u_1^e,…,u_(d−1)^e), so the local factor is S[v]/(v^e). Let C be the cokernel of the square matrix B over this factor, regarded as a finite S-module. Reducing C modulo the maximal ideal of S gives the cokernel of the line matrix modulo v^e. Over the discrete valuation ring L[[v]] that line matrix has Smith diagonal v^b_1,…,v^b_k up to units because its determinant is nonzero. The exponents sum to μ. Modulo v^e its cokernel therefore has L-dimension Σ_i min(e,b_i) ≤ μ. Right exactness of reduction justifies this identification of the reduced cokernel. Nakayama's lemma gives at most μ generators for C over S, so
$$
\dim_L C\le \mu e^{d-1}.
$$
For a square linear operator on a finite-dimensional vector space, the cokernel and kernel have equal dimension. The rank of the full local matrix is at least the rank of its selected square submatrix, by restriction to the selected input coordinates and projection to the selected output coordinates. Therefore
$$
\dim_L K_\lambda\le (r-k)e^d+\mu e^{d-1}.
$$

Sum the two local bounds over the n^d points of the grid. The multiplicity estimate from the companion proof gives Σ_λ ord_λ P ≤ D n^(d−1). Thus the total excess nullity is at most e^(d−1) D n^(d−1) = D m^(d−1), as claimed.

For sharpness in dimension one take A = (z^R−1)I_k and a period m divisible by R. The polynomial z^R−1 divides z^m−1, including its root multiplicities in characteristic p. The kernel dimension of multiplication by z^R−1 modulo z^m−1 is exactly R, giving the excess kR and D = kR. This includes periods and radii divisible by p.

This is a complete written proof. The use of generic minors descends from the same Left to Solve formalization credited in the companion proof. The argument here handles repeated roots through the local truncated rings. Priority for the period-uniform inequality remains provisional.
