# Average-case special-linear isomorphism with a logarithmic third mode

Fix a finite field \(k=\mathbb F_q\) and a real \(\epsilon>0\). Let \(3\le r\le (1-\epsilon)n\). There is a deterministic algorithm with running time \(q^{2r}\operatorname{poly}(n,r)\) which, on a \(1-O_q(q^{-r})-q^{-\Omega_{\epsilon,q}(n)}\) fraction of uniform \(n\times n\times r\) tensors \(A\), decides special-linear isomorphism against every target \(B\). Here \(\gamma_q=\prod_{j\ge1}(1-q^{-j})>0\). The algorithm recognizes its sufficient source promise and returns an inconclusive result when the promise fails. In particular, for \(r=\Theta(\log_q n)\), this is a polynomial-time algorithm on \(1-n^{-\Omega_q(1)}\) of sources and requires no isomorphism oracle.

## Slice comparison and orientation

Regard a tensor as a linear pencil \(A:k^r\to\operatorname{Mat}_n(k)\), where \(k^r\) is the dual of the third mode. The original action is equivalent to the equations
\[
 B(hx)=P A(x)Q^{\mathsf T}\quad(x\in k^r),\qquad h=R^{-\mathsf T}.
\]
Thus \(R\) has determinant one exactly when \(h\) does. Choose one representative of each projective line in \(k^r\) and complete it deterministically to a basis. Let \(a\) be such a representative with \(A(a)\) invertible. Normalize the pencil to \(M_x=A(x)A(a)^{-1}\). For such a transporter the target normalization at \(b=ha\) satisfies
\[
N_{hx}=P M_x P^{-1},\qquad N_y=B(y)B(b)^{-1}.
\]
Define \(\chi_a(x)=\det(tI-M_x)\). Require the following two tests for a source anchor \(a\).

1. For each other vector \(e\) in the completed basis, the fiber of \(\chi_a(e)\) in all of \(k^r\) is exactly \(\{e\}\).
2. The common commutant of the normalized basis slices consists of scalar matrices.

Both tests can be performed by enumeration and linear algebra. Try each invertible target anchor \(b\in k^r\) for the first successful source anchor \(a\). For each basis vector \(e\ne a\), recover \(he\) as the unique vector \(y\) with \(\det(tI-N_y)=\chi_a(e)\). Skip \(b\) on an absent or non-singleton required fiber. For a genuine transporter with \(ha=b\), the bijection \(h\) identifies the entire source and target fibers. Hence no genuine transporter is lost. Assemble \(h\) from its proposed action on the basis and discard it unless \(\det h=1\).

Solve the simultaneous linear equations \(N_{he}P=P M_e\) in the entries of \(P\). If an invertible solution \(P_0\) exists, the full solution space is \(P_0\) times the source commutant, hence one-dimensional. It is therefore enough to test the dimension and invertibility of a basis solution. Set \(Q_0^{\mathsf T}=A(a)^{-1}P_0^{-1}B(b)\). Substitution gives the original tensor equation on the whole basis. All solutions at this \(h\) are \((\lambda P_0,\lambda^{-1}Q_0)\). They include a pair with both determinants one exactly when
\[
\det B(b)=\det A(a)
\quad\text{and}\quad
(\det P_0)^{(q-1)/\gcd(n,q-1)}=1 .
\]
Indeed the anchor equation gives the product of the two determinants, and the power test says that \(\det P_0\) can be corrected by the \(n\)-th power of a scalar. This checks each candidate without taking roots. The running time includes at most \(q^r\) source anchor scans, each of size at most \(q^r\), at most \(q^r\) target anchors, and at most \(q^r\) determinant fingerprints per target anchor. Ordinary isomorphism and a witness can also be obtained by omitting the determinant-one filters.

## Random matrix estimates

For a uniform \(X\in\operatorname{Mat}_n(k)\) and every monic degree-\(n\) polynomial \(f\), we use
\[
 \Pr(\det(tI-X)=f)\le q^{-n+o_q(n)} .
\]
Here and below these little-oh bounds are uniform over matrices and polynomials for fixed \(q\). To see this, write \(f=\prod_g g^{e_g}\) for monic irreducibles \(g\), with \(d_g=\deg g\). Rational canonical forms with characteristic polynomial \(f\) are indexed by partitions \(\lambda_g\vdash e_g\). If \(m_j(\lambda)\) is the number of parts of size \(j\) and \(\lambda'\) is the conjugate partition, the invertible centralizer has order
\[
 q^{D(X)}\prod_g\prod_{j:m_j(\lambda_g)>0}\prod_{s=1}^{m_j(\lambda_g)}(1-q^{-d_gs}),
 \qquad D(X)=\sum_g d_g\sum_j(\lambda'_{g,j})^2\ge n .
\]
This is the rational-canonical centralizer formula. The dimension counts module homomorphisms between primary cyclic blocks by the minimum of their exponents. For the unit factor, the endomorphism algebra of the primary module has semisimple quotient \(\prod_j\operatorname{Mat}_{m_j}(k[t]/(g))\). Its radical is nilpotent, so the proportion of units is the same as in this quotient. The formula is also given in [Morrison's cycle-index exposition](https://aimath.org/~morrison/Research/ERMFF.pdf).

Put \(L=\lfloor\log_q(n)/8\rfloor\). Across all \(g\) of degree at most \(L\), there are \(O_q(q^L)\) factors. The number of distinct part sizes of any \(\lambda_g\) is at most \(\sqrt{2n}\), and each product over \(s\) is at least \(\gamma_q\). The contribution to the negative logarithm of the unit factor is \(o_q(n)\). For \(d_g>L\), bound the number of individual terms over \(j,s\) by \(e_g\), and use \(\sum_{d_g>L}e_g\le n/(L+1)\). The entire unit factor is thus at least \(q^{-o_q(n)}\). Further, the number of partitions of any \(e_g\le n\) is at most \((n+1)^{2\lceil\sqrt n\rceil}\), by counting multiplicities of small parts and listing the large parts. The low-degree contribution to \(\prod_g p(e_g)\) is \(q^{o_q(n)}\). For the high-degree contribution, \(p(e_g)\le2^{e_g}\) gives the same bound. Each class has probability \(|\mathrm{GL}_n(k)|/(q^{n^2}|C_{\mathrm{GL}_n(k)}(X)|)\le q^{-n+o_q(n)}\). Multiplying by the number of classes proves the claimed probability bound. The same argument bounds the total number of matrix conjugacy classes by \(q^{n+o_q(n)}\), because there are \(q^n\) monic polynomials.

For a nonscalar \(Z\), \(\dim C_{\operatorname{Mat}_n}(Z)\le (n-1)^2+1\). Over the algebraic closure, use the sum of the squares of the column lengths of all eigenvalue partitions. Their sum is \(n\); nonscalarity means there are at least two nonzero entries across these partitions. Scalar extension preserves the commutant dimension since it is the kernel dimension of a linear map. For a conjugacy class with \(c=n^2-\dim C_{\operatorname{Mat}_n}(Z)\), the preceding unit bound gives at most \(q^{c+o_q(n)}\) elements. For \(r-1\) independent uniform matrices, the probability that they all commute with a fixed \(Z\) is \(q^{-(r-1)c}\). A union bound over nonscalar classes gives
\[
 \Pr(\text{nonscalar common commutant})
 \le q^{n+o_q(n)-(r-2)(2n-2)}\le q^{-n+o_q(n)} .
\]

## Density of the fingerprints

For a fixed projective representative \(a\) with its predetermined completion, condition on \(A(a)\) being invertible. The other normalized basis matrices are independent uniform matrices, and \(M_a=I\). Fix a basis vector \(e\ne a\) and another vector \(y\ne e\). If the images of \(e,y\) in \(k^r/ka\) are linearly independent, \(M_e,M_y\) are independent uniform matrices, and the collision probability of their characteristic polynomials is at most \(q^{-n+o_q(n)}\). There are at most \(q^r\) such competitors. If \(y\in ka\) the same bound applies, because its characteristic polynomial is fixed.

There remain at most \(q^2\) competitors of the form \(y=u e+v a\) with \(u\ne0\) and \((u,v)\ne(1,0)\). Then \(M_y=uM_e+vI\). A collision requires \(f(t)=u^nf((t-v)/u)\) for \(f=\chi_a(e)\). At most \(q^{\lfloor n/2\rfloor}\) monic polynomials meet this constraint. For \(u\ne1\), translate the fixed point of \(t\mapsto ut+v\) to zero. Only coefficients in degrees congruent to \(n\) modulo the multiplicative order of \(u\) may remain. For \(u=1\), \(v\ne0\). The invariants of the translation \(t\mapsto t+v\) are exactly \(k[t^p-v^{p-1}t]\) for \(p=\operatorname{char} k\). To see this, use the basis \(1,t,\ldots,t^{p-1}\) over that subring and compare the top surviving power of \(t\) after taking the difference. In positive degree less than \(p\) its leading difference coefficient is nonzero. Monic degree-\(n\) invariants are therefore absent if \(p\nmid n\), and otherwise there are \(q^{n/p}\). Using the preceding characteristic-polynomial estimate, the collision probability in either affine case is at most \(q^{-n/2+o_q(n)}\).

A union bound on the other \(r-1\) basis vectors gives conditional fingerprint failure at most
\[
 (r-1)\bigl(q^r q^{-n+o_q(n)}+q^2 q^{-n/2+o_q(n)}\bigr).
\]
For \(r\le (1-\epsilon)n\), this is \(q^{-\Omega_{\epsilon,q}(n)}\). The same bound includes the commutant test. Let \(m=(q^r-1)/(q-1)\) and let \(I\) count invertible slices among the \(m\) projective representatives. Their invertibility indicators are pairwise independent because distinct representatives are linearly independent. Hence \(\mathbb E I=m\gamma_{q,n}\) and \(\operatorname{Var} I=m\gamma_{q,n}(1-\gamma_{q,n})\), where \(\gamma_{q,n}=\prod_{j=1}^n(1-q^{-j})\ge\gamma_q\). Chebyshev bounds the chance that \(I< m\gamma_q/2\) by \(O_q(q^{-r})\). The expected number of invertible representatives failing one of the two tests is at most \(m q^{-\Omega_{\epsilon,q}(n)}\). By Markov the chance that at least \(m\gamma_q/2\) representatives fail is \(q^{-\Omega_{\epsilon,q}(n)}\). Outside those events at least one representative passes both tests. This proves the theorem.

For square 3-tensors the enumeration alone is exponential. In addition, the independent-competitor fingerprint estimate loses its decay when the third dimension reaches \(n\). The logarithmic-mode result obtains the anchor and the basis matching within the algorithm for that format.
