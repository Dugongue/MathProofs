# Constructive witnesses at rank 2r from one constant affine flat

Let \(Q\colon\mathbb F_2^n\to\mathbb F_2^r\) be a quadratic map, with \(r>0\). Its polar form is
\[
 B(u,v)=Q(u+v)+Q(u)+Q(v)+Q(0).
\]
Assume that for every nonzero output functional \(\lambda\), the binary alternating form \(\lambda B\) has rank at least \(2r\).

**Theorem.** Suppose a basis of a linear subspace \(W\) of codimension at most \(r\) is supplied and some translate of \(W\) makes \(Q\) constant. There is a deterministic polynomial-time algorithm that constructs an affine section for the entire map. The algorithm finds the translate and checks its affine section using linear algebra.

First check that \(B|_{W\times W}=0\) using the basis pairs. A translate \(a+W\) is constant exactly when
\[
 B(a,w)=Q(w)+Q(0)\qquad(w\in W).
\]
Both sides are linear in \(w\) on \(W\), since the basis check makes the polar form zero there. The conditions on the basis of \(W\) thus form an ordinary linear system in \(a\), and solving it gives a suitable translate.

Choose a complement \(U\) of \(W\), of dimension \(t\le r\). In the decomposition \(U\oplus W\), the matrix of each \(\lambda B\) has the form
\[
 \begin{pmatrix}D_\lambda&C_\lambda\\ C_\lambda^{\mathsf T}&0\end{pmatrix}.
\]
Its rank is at most \(t+\operatorname{rank}(C_\lambda)\), by bounding the ranks of the first \(t\) rows and the remaining rows separately. Hence it is at most \(2t\). The promise forces \(t=r\) and \(\operatorname{rank}(C_\lambda)=r\) for every nonzero \(\lambda\). In particular for every nonzero \(u\in U\), the functional \(w\mapsto\lambda B(u,w)\) on \(W\) is nonzero. Therefore the linear map \(T_u\) taking \(w\) to \(B(u,w)\) has full output rank \(r\).

Fix any nonzero \(u\in U\). On \(a+u+W\) the equation for the constant translate gives
\[
 Q(a+u+w)=Q(a+u)+T_u(w).
\]
Take a linear right inverse \(J\) of \(T_u\) by Gaussian elimination. Then \(y\mapsto a+u+J(y+Q(a+u))\) is the required affine section. All computations use the given coefficients and a polynomial number of basis evaluations. If the input lacks the promised rank or constant translate, the procedure can return failure at the basis check, linear solve, or final full-rank check.

The scope is a search result at the exact \(2r\) rank threshold with a supplied large flat of the given shape. Finding a witness at this threshold from the quadratic system alone is the more general conjecture.
