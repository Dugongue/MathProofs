# Canonization of a uniformly large family of finite-field algebras

**Theorem.** For every finite field \(F=\mathbb F_q\) and every \(n\ge 4\), there is a deterministically recognizable isomorphism-invariant class of \(n\)-dimensional \(F\)-algebras containing at least
\[
 \max\{1/32,\ 1-6/q\}
\]
of all bilinear multiplications on \(F^n\). The algebras need satisfy no identities. The class has a deterministic canonical basis and canonical structure constants computable in time polynomial in \(n\) and \(\log q\). For every source in the class and every target, the same algorithm decides isomorphism and returns the unique isomorphism when one exists.

Li, Li, Qiao, Tao and Wang obtain an algorithm on a \(1/\Theta(q)\) fraction of random sources by exploiting a one-dimensional hull for the trace pairing. Here the trace pairing acts on the nonsingular part of the input distribution: projecting the identity supplies a canonical vector, and its iterates supply an ordered basis. The counting argument gives the bound uniformly in \(n,q\), including characteristic two. Popov establishes generic algebraic normal forms over algebraically closed fields of characteristic different from two. The conclusion here is an explicit algorithm and finite-field density bound. [Li–Li–Qiao–Tao–Wang, Theorem 1.1 and Section 3.1](https://arxiv.org/html/2604.00591v1) · [Popov, Generic algebras](https://arxiv.org/abs/1411.6570)

## Canonical basis

Let \(\mu\) be the multiplication. Write \(L_x(y)=\mu(x,y)\) and define
\[
 b(x,y)=\operatorname{tr}(L_xL_y),\qquad \lambda(x)=\operatorname{tr}(L_x).
\]
If \(b\) is nonsingular, there is a unique \(v\in F^n\) with \(b(v,x)=\lambda(x)\) for every \(x\). The class consists of those multiplications with nonsingular \(b\) for which the columns
\[
 v,L_vv,\ldots,L_v^{n-1}v
\]
are linearly independent. Every isomorphism carries left multiplication operators by conjugation and therefore carries \(b,\lambda\), the vector \(v\), and the entire ordered basis to their counterparts. In particular the automorphism group of every accepted algebra is trivial. Comparing structures expressed in these bases decides isomorphism. If the target fails the class condition it is nonisomorphic to any accepted source. A witness for equal structures is the linear map carrying one ordered basis to the other. The computations use matrix products, traces, linear solves, and a change of basis. With the field provided by its usual prime-field polynomial representation, these are deterministic operations polynomial in \(n\) and \(\log q\).

## Two Gram matrix estimates

For an odd-characteristic field, let \(W\) be a nonsingular symmetric bilinear space of dimension \(N=n^2-2\), and sample \(m=n-1\) independent uniform vectors. Their Gram matrix is nonsingular with probability at least
\[
 (1-2q^{-4})\left(1-\frac{1}{q-1}\right). \tag{1}
\]
Here the sampling is independent, and the proof counts outcomes whose vectors are also linearly independent. Given linearly independent first \(r\) vectors, prescribing the \(r\) next off-diagonal entries leaves an affine translate of their perpendicular space, of dimension \(N-r\). The bilinear form on that perpendicular space has radical of dimension at most \(r\). Thus it contains a nonsingular summand of dimension \(s\ge N-2r\). For each fixed choice of the radical coordinates, prescribing the self-pairing on the affine space reduces, by completing the square on the nonsingular summand, to a single norm equation in \(s\) variables. Its number of solutions differs from \(q^{s-1}\) by at most \((q-1)q^{s/2-1}\). To verify the bound, use additive-character orthogonality and diagonalize the nonsingular form. For a nontrivial additive character \(\psi\) and \(c\ne0\), the squared modulus of \(\sum_x\psi(cx^2)\) is \(q\): the change of variables \((x,y)\mapsto(x-y,x+y)\) in its squared modulus gives \(\sum_{u,w}\psi(cuw)=q\). The \(s\)-variable sum consequently has modulus \(q^{s/2}\).

Excluding the span of the first \(r\) vectors removes at most \(q^r\) choices. Hence for each specified symmetric Gram matrix, the probability of realizing it with independent vectors is at least its uniform-matrix probability \(q^{-m(m+1)/2}\) times the product for \(0\le r<m\) of
\[
 1-(q-1)q^{-N/2+r}-q^{2r+1-N}.
\]
The sum of the subtracted terms is bounded by
\[
 q^{m-N/2}+\frac{q^{2m+1-N}}{q^2-1}\le 2q^{-4}
\]
for \(n\ge4\). Finally a uniform symmetric \(m\times m\) matrix annihilates any fixed nonzero vector with probability \(q^{-m}\), by invertible congruence and the case of the first basis vector. There are \((q^m-1)/(q-1)\) possible kernel lines. The union bound gives (1).

For an alternating bilinear space with a nonsingular quotient of dimension \(N\), uniform random vectors project to uniform vectors. Given \(r\) independent vectors in the quotient, prescribing the next \(r\) off-diagonal entries leaves \(q^{N-r}\) choices. Excluding their span removes at most \(q^r\) choices. Therefore the probability of every specified alternating \(m\times m\) Gram matrix realized with independent projected vectors is at least its uniform-matrix probability times
\[
 1-\frac{q^{2m-N}}{q^2-1}. \tag{2}
\]
Indeed, the sequential losses sum to at most the subtracted term. For even \(m\), a uniform alternating matrix is nonsingular with probability
\[
 \prod_{j=1}^{m/2}(1-q^{-(2j-1)})\ \ge\ 1-\frac{q}{q^2-1}.
 \tag{3}
\]
To prove the product formula, the first row outside the diagonal is nonzero with probability \(1-q^{-(m-1)}\). Condition on this row, and choose a basis among the other coordinates so the first row becomes \((0,1,0,\ldots,0)\). The alternating block on the other coordinates remains uniform under this congruence. Eliminating the off-block pairings with the second coordinate by adding multiples of the first coordinate shows that the full form is nonsingular exactly when its remaining \((m-2)\)-dimensional block is nonsingular. That smaller block is uniform alternating. Induction gives the formula, and summing the geometric series gives the lower bound. We use (2) only with \(2m-N\le -8\).

## Counting the canonical vectors

Choose the structure constants uniformly and independently. Then the \(n\) matrices \(L_{e_i}\) are independent uniform matrices in \(\operatorname{Mat}_n(F)\). Simultaneously changing the basis of both inputs and the output permutes these multiplications and is transitive on nonzero vectors. Thus the probability of acceptance is \(q^n-1\) times the probability of acceptance with canonical vector \(v=e_1\).

Fix \(A=L_{e_1}\). The equations for \(v=e_1\) are
\[
 \operatorname{tr}A^2=\operatorname{tr}A,\qquad
 L_{e_j}\in H=(A-I)^\perp\quad(2\le j\le n),            \tag{4}
\]
where orthogonality uses \(B(U,V)=\operatorname{tr}(UV)\) on all of \(\operatorname{Mat}_n(F)\). This ambient form is nonsingular, since \(E_{ab}\) and \(E_{ba}\) are dual matrix units. We enforce that \(e_1\) is cyclic for \(A\), so \(A\) is not scalar and \(H\) is a hyperplane. The conditions for the other \(n-1\) matrices in (4) hold with probability \(q^{-(n-1)}\), and conditioned on them those matrices are independently uniform in \(H\).

The number of cyclic-for-\(e_1\) matrices with a fixed monic characteristic polynomial is exactly \(\lvert\operatorname{GL}_n(F)\rvert/(q^n-1)\). Every ordered basis with first column \(e_1\) conjugates the fixed companion matrix to one such matrix. Its ordered Krylov basis starting at \(e_1\) recovers the conjugating basis, proving uniqueness. For a monic polynomial \(z^n-tz^{n-1}+c z^{n-2}+\cdots\), the two traces are \(t\) and \(t^2-2c\), by the degree-two Newton identity, valid also in positive characteristic. In odd characteristic, for each \(t\notin\{0,n\cdot1_F\}\), exactly one \(c\) satisfies (4). This leaves at least \((q-2)q^{n-2}\) choices of polynomial. In characteristic two choose \(t=1_F\) when \(n\) is odd and \(t=0\) when \(n\) is even. Then (4) is automatic for the first matrix, and there are \(q^{n-1}\) polynomial choices. After multiplying by the probability \(q^{-(n-1)}\) in (4) and the number \(q^n-1\) of nonzero candidate vectors, these counts contribute at least
\[
 g_n(q)(1-2/q)\quad\text{in odd characteristic},\qquad
 g_n(q)\quad\text{in characteristic two},\qquad
 g_n(q)=\frac{\lvert\operatorname{GL}_n(F)\rvert}{q^{n^2}}
       =\prod_{j=1}^n(1-q^{-j}).
 \tag{5}
\]
It remains to multiply these bounds by a lower bound on the probability the Gram of \(A,L_{e_2},\ldots,L_{e_n}\) is nonsingular, conditioned on the displayed choices.

## Nonsingularity under the conditioning

**Odd characteristic.** By construction \(t\ne0\) and \(t\ne n\cdot 1_F\). The line spanned by \(A-I\) is nonsingular because \(B(A-I,A-I)=n-t\). Thus \(H\) is nonsingular. The line spanned by \(A\) is nonsingular inside \(H\), since \(A\in H\) and \(B(A,A)=t\). Its perpendicular complement \(W\) inside \(H\) is nonsingular symmetric of dimension \(n^2-2\). Projecting the other matrices to \(W\) gives independent uniform vectors, and orthogonal elimination of \(A\) reduces the Gram nonsingularity test to that of their projected Gram. Apply (1).

**Characteristic two and odd \(n\).** The line spanned by \(A\) is nonsingular in \(H\) by the same argument with \(t=1\). The radical of \(H\) is the line spanned by \(A-I\), since that isotropic line is \(H^\perp\) in the ambient space. Split off the nonsingular \(A\) line within \(H\). The remaining perpendicular space \(W\) is alternating: orthogonality to \(A\) and to \(A-I\) implies \(\operatorname{tr}X=0\), and \(B(X,X)=(\operatorname{tr}X)^2\) in characteristic two. Its radical is the same line as that of \(H\), so its nonsingular alternating quotient has dimension \(N=n^2-3\). The \(m=n-1\) projected vectors are independently uniform in the quotient. Their Gram controls the original Gram after elimination of \(A\). Here \(m\) is even, and \(2m-N\le -8\) for \(n\ge5\). Apply (2) and (3).

**Characteristic two and even \(n\).** Here \(t=0\). Write \(X=L_{e_2}\), sampled uniformly in \(H\), and choose \(\operatorname{tr}X\ne0\), an event of probability \(1-1/q\). The trace functional on \(H\) is nonzero, since otherwise \(I\in H^\perp=F(A-I)\), which would make \(A\) scalar. Within \(H\) we have \(B(A,X)=\operatorname{tr}X\ne0\) and \(B(A,A)=0\). The plane spanned by \(A,X\) is therefore nonsingular. The radical of \(H\) is again the line \(F(A-I)\), since \(B(A-I,A-I)=n-t=0\). Splitting off the plane, the orthogonal complement is alternating because it is contained in \(H\cap A^\perp\). Its nonsingular alternating quotient has dimension \(N=n^2-4\). The remaining \(m=n-2\) vectors are independent uniform after projection to that quotient. With \(m\) even and \(2m-N\le-8\), (2) and (3) apply again.

Combining these cases with (5), odd characteristic gives acceptance probability at least
\[
 g_n(q)(1-2/q)(1-2q^{-4})\left(1-\frac1{q-1}\right),
\]
and characteristic two gives acceptance probability at least
\[
 g_n(q)(1-1/q)(1-q^{-8})\left(1-\frac q{q^2-1}\right).
\]
For every \(q\ge2\), \(g_n(q)\ge(1-1/q)(1-1/[q(q-1)])\ge1/4\), by bounding the product over \(j\ge 2\) by one minus the sum of its losses. With \(q\ge3\) in the odd case and \(q\ge2\) in the even case, both displayed bounds exceed \(1/32\). Also \(g_n(q)\ge1-1/(q-1)\), and summing the losses from one in each case gives at most \(6/q\). The algorithm's claimed coverage follows. \(\square\)

