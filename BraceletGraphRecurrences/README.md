# Sharp linear recurrences for the characteristic polynomials of circular graphs

Fix a symmetric integer \(d\times d\) matrix \(A\) and an integer \(d\times d\) matrix \(B\). For \(k\ge3\), let \(M_k\) have \(k\) cyclically arranged copies of \(A\) as its diagonal blocks, \(B\) from block \(i\) to block \(i+1\), and \(B^{\mathsf T}\) in the reverse direction. Write \(p_k(X)=\det(XI-M_k)\). This includes the bracelet graphs in MathOverflow 485434.

**Theorem.** The sequence \(p_k\) satisfies a monic homogeneous linear recurrence with coefficients in \(\mathbb Z[X]\), of order at most \(3^{\operatorname{rank}B}\). As a bound in terms of the block size \(d\), \(3^d\) is sharp for every \(d\ge1\). It is attained by the graphs \(P_d\square C_k\). The lower bound holds even for eventual recurrences with coefficients in \(\mathbb C(X)\).

## Fourier decomposition and exponential form

Use \(\mathbb Q(X)\) as the coefficient field and adjoin all algebraic roots needed below. Each Fourier mode on the cycle is indexed by a \(k\)-th root of unity \(\zeta\). On the subspace of vectors with block \(i\) equal to \(\zeta^i v\), the matrix \(XI-M_k\) acts by \(XI_d-A-\zeta B-\zeta^{-1}B^{\mathsf T}\). These \(k\) modes decompose the whole space because the \(k\)-th roots of unity are distinct in characteristic zero. Consequently
\[
p_k(X)=\prod_{\zeta^k=1}D(\zeta),\qquad
D(z)=\det(XI_d-A-zB-z^{-1}B^{\mathsf T}).
\tag{1}
\]
The nonzero Laurent polynomial \(D\) is invariant under \(z\mapsto z^{-1}\) by transposition. Let \(r\) be its largest exponent in \(z\), taking \(r=0\) for a Laurent polynomial independent of \(z\). If a term in the column-multilinear determinant expansion uses more than \(\operatorname{rank}B\) columns of \(B\), it vanishes by linear dependence. The exponent of any surviving term is at most the number of columns of \(B\) it uses, so \(r\le\operatorname{rank}B\).

The recurrence \(z^{j+1}+z^{-j-1}=(z+z^{-1})(z^j+z^{-j})-(z^{j-1}+z^{1-j})\) shows that \(D(z)=E(z+z^{-1})\) for \(E\in\mathbb Z[X][Y]\) of degree \(r\) in \(Y\). If \(c\) is its leading coefficient, factor \(E(Y)=c\prod_{i=1}^r(Y-w_i)\). Choose \(\rho_i\) so that \(\rho_i+\rho_i^{-1}=w_i\), with both reciprocal roots counted if they coincide. Thus
\[
D(z)=z^{-r}c\prod_{i=1}^r (z-\rho_i)(z-\rho_i^{-1}).
\]
Since \(\prod_{\zeta^k=1}\zeta=(-1)^{k-1}\) and \(\prod_{\zeta^k=1}(\zeta-\rho)=(-1)^k(\rho^k-1)\), equation (1) gives
\[
p_k(X)=(-1)^r\gamma^k\prod_{i=1}^r
 \bigl(2-\rho_i^k-\rho_i^{-k}\bigr),\qquad \gamma=(-1)^r c.
\tag{2}
\]
For \(r=0\) this is simply \(c^k\). In general (2) is a fixed linear combination of powers of the at most \(3^r\) numbers
\[
\beta_{\varepsilon}=\gamma\prod_{i=1}^r \rho_i^{\varepsilon_i},
\qquad \varepsilon\in\{-1,0,1\}^r .
\tag{3}
\]

## Coefficients are integer polynomials

The leading coefficient \(c\) may depend on \(X\), so integrality of the bases in (3) takes an extra argument. Put \(F(z)=z^rD(z)\in \mathbb Z[X][z]\). Its degree is \(2r\), leading coefficient \(c\), and constant coefficient \(c\). When \(r>0\), use the companion matrix \(C\) of \(F/c\) in the basis \(1,z,\ldots,z^{2r-1}\). All columns of \(C\) except the last have entries in \(\mathbb Z[X]\), and the last column acquires entries in \(\mathbb Z[X]\) after multiplication by \(c\).

The entries of \(\mathop{\bigwedge}^j C\) are the \(j\times j\) minors of \(C\). Each minor contains at most one column with a denominator, so \(\gamma\mathop{\bigwedge}^j C\) has entries in \(\mathbb Z[X]\). This also holds for \(j=0\), where the exterior power is the identity on a one-dimensional space. Over the splitting field, triangularizing \(C\) shows that the eigenvalues of \(\gamma\mathop{\bigwedge}^j C\) are \(\gamma\) times all products of \(j\) roots of \(F\), with roots indexed by their multiplicity. Every basis in (3) occurs for some \(j\). Conversely, including both roots of a reciprocal pair contributes a factor one, so all these eigenvalues are among the bases in (3).

It follows that a monic polynomial in \(\mathbb Z[X][T]\) whose roots are the bases in (3), with possible multiplicities, is
\[
H(T)=\prod_{j=0}^{2r}\det\bigl(TI-\gamma\mathop{\bigwedge}^j C\bigr).
\]
For \(r=0\) use \(H(T)=T-c\). The monic square-free part of \(H\) over \(\mathbb Q(X)\) still has coefficients in \(\mathbb Z[X]\). Indeed its roots are integral over \(\mathbb Z[X]\), so its coefficients are integral and belong to the integrally closed ring \(\mathbb Z[X]\) by lying in its fraction field. It has at most \(3^r\) roots, and applying this polynomial to the forward shift kills each sequence \(\beta_\varepsilon^k\). Equation (2) then gives the asserted recurrence for all \(k\ge3\). If a convention includes \(k=2\) with an exceptional adjacency rule, multiplying the annihilating polynomial by \(T\) gives a recurrence beginning at \(k=2\) for that convention.

## A family attaining the order bound

Take \(B=I_d\) and \(A\) the adjacency matrix of the path \(P_d\). The \(d\) eigenvalues \(\lambda_i=2\cos(i\pi/(d+1))\) are distinct in \((-2,2)\). For example, each eigenvalue has a nonzero eigenvector with entries \(\sin(ij\pi/(d+1))\), by the sine addition formula and the two vanishing boundary values. Here \(r=d\), \(c=(-1)^d\), \(\gamma=1\), and the reciprocal root pairs have
\[
w_i=X-\lambda_i,\qquad
\rho_i=\frac{X-\lambda_i+\sqrt{\Delta_i}}{2},\qquad
\Delta_i=(X-\lambda_i)^2-4.
\]
The \(2d\) roots \(\lambda_i\pm2\) of the polynomials \(\Delta_i\) are all distinct. Distinctness within each choice of sign follows from distinctness of the \(\lambda_i\); no two eigenvalues differ by four. A nonempty product of distinct \(\Delta_i\) has a simple zero and therefore is not a square in \(\mathbb C(X)\). Their square classes are independent, and the corresponding multiquadratic extension of \(\mathbb C(X)\) has an automorphism flipping any chosen \(\sqrt{\Delta_i}\) alone. Such a flip sends \(\rho_i\) to \(\rho_i^{-1}\) and fixes all the other \(\rho_j\).

If two products in (3) coincide, divide them and apply each individual flip. For each \(i\) this forces \(\rho_i^{\,2(\varepsilon_i-\varepsilon'_i)}=1\). The element \(\rho_i\) is nonconstant since \(\rho_i+\rho_i^{-1}=X-\lambda_i\), so it cannot be a root of unity. Therefore the two exponent vectors coincide. It follows that (2) expands into exactly \(3^d\) distinct nonzero bases. All their coefficients are nonzero: a choice of exponent zero contributes \(2\), and each nonzero choice contributes \(-1\), times the common sign in (2).

If an order-\(\ell\) recurrence with coefficients in \(\mathbb C(X)\) holds from some index onward, its shift polynomial \(Q\) makes \(\sum_{\varepsilon} a_\varepsilon Q(\beta_\varepsilon)\beta_\varepsilon^k\) vanish for all sufficiently large \(k\). Use \(3^d\) consecutive values of \(k\) and the nonsingular Vandermonde matrix of the distinct nonzero \(\beta_\varepsilon\). All \(Q(\beta_\varepsilon)\) must vanish, proving \(\ell\ge3^d\). The width-two circular ladder is \(P_2\square C_k\), so its minimum order is nine.

## Sources

The block Fourier determinant formula is standard for block circulant graphs. The reciprocal-root expansion for cyclic resultants is in Hillar and Levine, §4. The argument above applies those facts to the bracelet characteristic polynomial, supplies integral recurrence coefficients for nonmonic \(F\), and verifies the sharp order using a concrete simple graph family. [The Characteristic Polynomials of Symmetric Graphs](https://www.mdpi.com/2073-8994/10/11/582), [Hillar and Levine, Polynomial Recurrences and Cyclic Resultants](https://arxiv.org/abs/math/0411414), [MathOverflow 485434](https://mathoverflow.net/questions/485434/linear-recurrences-for-characteristic-polynomials-of-circular-graphs)

