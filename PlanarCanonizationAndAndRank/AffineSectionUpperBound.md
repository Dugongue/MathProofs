# A leading constant of one for affine sections of Boolean quadratics

Let \(Q\colon\mathbb F_2^n\to\mathbb F_2^r\) be quadratic and write \(q(v)=Q(v)+Q(0)\) and
\[
 B(u,v)=q(u+v)+q(u)+q(v).
\]
Let \(\rho\) be the minimum polar rank over nonzero scalar combinations \(\lambda B\).

**Theorem.** For \(r\ge1\) and \(\rho\ge r^2+r-1\), there is an affine section on the whole output space. A deterministic algorithm constructs one in \(2^r\operatorname{poly}(n,r)\) bit operations. Thus the universal rank threshold for affine sections has asymptotic upper bound \((1+o(1))r^2\). This bound concerns existence and fixed-parameter construction.

## Constructing the direction plane

We construct an isotropic subspace \(W\) of dimension \(r\) such that
\[
 W\cap\operatorname{rad}(\lambda B)=0
 \quad \text{for every nonzero }\lambda.
\]
Start with \(W_0=0\). At step \(i<r\), suppose \(W_i\) has this property and dimension \(i\). Let \(M_i\) be its simultaneous polar annihilator, so that \(B(v,w)=0\) for \(v\in M_i,w\in W_i\). This subspace contains \(W_i\) and has codimension at most \(ri\). For each nonzero \(\lambda\) put \(R_\lambda=\operatorname{rad}(\lambda B)\). The vectors \(v\in M_i\) for which the new coset \(v+W_i\) meets \(R_\lambda\) form the subspace
\[
 (R_\lambda+W_i)\cap M_i.
\]
Since \(R_\lambda\) has dimension at most \(n-\rho\), that bad subspace has dimension at most \(n-\rho+i\). Its codimension inside \(M_i\) is at least \(\rho-(r+1)i\). By the rank hypothesis and \(i\le r-1\), this is at least \(r\). The sum of the bad subspace densities is therefore at most \((2^r-1)2^{-r}<1\). Pick \(v\) outside all of them. These subspaces contain \(W_i\), so \(W_{i+1}=W_i+\mathbb F_2v\) has dimension \(i+1\). It is isotropic by construction and has the required trivial intersections with all \(R_\lambda\).

## Constructing a good translate

For each \(w\ne0\) in \(W=W_r\), the linear map \(a\mapsto B(a,w)\) has rank \(r\). Indeed any nonzero functional vanishing on its image would put \(w\) in a forbidden radical. Thus the set of \(a\) with \(q(w)+B(a,w)=0\) is an affine subspace of codimension \(r\). Again the sum of the \(2^r-1\) bad densities is strictly less than one. Choose \(a\) outside their union. On \(a+W\), the map \(Q\) is affine by isotropy and its linear part has trivial kernel by this choice of \(a\). Since both dimensions are \(r\), it is an affine bijection, yielding the affine section by inversion.

## Bit complexity

At each avoidance step, use the stated list of bad subspaces. On the currently retained affine search space, compute their exact total relative density by Gaussian elimination. Refine the space on one free binary coordinate and keep the half with no larger total relative density; the two values average to the previous value. At a singleton, the maintained strict inequality implies that the point belongs to none of the bad subspaces. The procedure checks only \(O(2^r)\) subspaces at each of polynomially many refinements over the whole construction. Fractions have denominators powers of two with polynomial bit length. The resulting section can be verified by checking polar values on pairs of its direction basis and then checking its affine linear values.

The previously proved quadratic lower-order scale comes from counting common isotropic planes in random alternating pencils. The present upper bound narrows the existence threshold without giving a polynomial running time in unbounded \(r\).
