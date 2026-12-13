# All pairs of quadratic forms through marked points of one smooth intersection

**Theorem.** There is one smooth complete intersection $X$ of two quadrics in $\mathbb P^{58}_{\mathbb Q}$ with the following property. For every number field $K$ and every pair of quadratic forms in at most six variables over $K$, one can compute **57 distinct marks** on $X(K)$ whose common junctions are exactly a linear copy of the projective common zeros of the input pair. This identification holds over every extension of $K$.

A junction is a point distinct from the marks joined to every mark by a line on $X$. In particular, using the arithmetic results in *Common junctions on two quadrics and the six-variable boundary*, the junction problem for 57 marks on this single $X$ is computably many-one equivalent to rational solubility of arbitrary pairs of homogeneous quadratic forms, even with the number of input variables unbounded. The geometric representation itself uses no arithmetic local-to-global input.

## 1. A fixed extension of a universal pair

Let $U$ have coordinates $x,y,z$ each of length six. Write $C,D$ for the symmetric matrices of $2x^{\mathsf T}y,2x^{\mathsf T}z$. Every pair of forms $t^{\mathsf T}P t,t^{\mathsf T}Q t$ in $1\le h\le6$ variables occurs on the subspace $L$ of $U$ defined by

$$
 x=\iota t,\qquad y=\iota P t/2,\qquad z=\iota Q t/2,
$$

where $\iota$ pads by zeros to length six. We use symmetric matrices for $P,Q$.

Take $V_0=U\oplus U\oplus U$ with the original $U$ first. Choose symmetric extensions $B_1,B_2$ of $C,D$ to $V_0$ with the following properties.

* $B_1$ is nonsingular and the pencil determinant has only simple geometric roots.
* For $A=B_1^{-1}B_2$ the three spaces $U,AU,A^2U$ are in direct sum.

Both are Zariski open conditions in the affine space of extensions and each is nonempty. For the second, use

$$
 B_1=\begin{pmatrix}C&D&I\\D&I&0\\I&0&0\end{pmatrix},\qquad
 B_2=\begin{pmatrix}D&I&0\\I&0&0\\0&0&I\end{pmatrix}.
$$

The first matrix is invertible and $A$ sends the first and second copies to the second and third, respectively, by the identity.

For the first open condition, nonsingularity of $B_1$ was just exhibited. A general pair cuts out a smooth complete intersection off $\mathbb P(U)$ by successive applications of Bertini, since the available quadrics vanishing on $U$ have no base points there. On $\mathbb P(U)$ the two normal derivatives at each fixed point are an arbitrary pair of vectors of length 36, by the free mixed coefficients. Dependence has codimension 35, exceeding $\dim\mathbb P(U)=17$. Hence no point there has dependent normal derivatives for a general pair. Smoothness implies simple determinant roots by the adjugate criterion recalled in the junction paper.

The two opens meet and rational points are dense in the parameter space. One can therefore fix a choice by enumeration and rational matrix tests.

## 2. A five-dimensional auxiliary block

Take five distinct rational numbers $\lambda_i$ avoiding the eigenvalues of $A$, set $f(T)=\prod_i(T-\lambda_i)$ and $c_i=1/f'(\lambda_i)$. On $E=\mathbb Q^5$ use

$$
 R_1=\sum_i c_i b_i^2,\qquad R_2=\sum_i \lambda_i c_i b_i^2.
$$

The identities $\sum_i c_i\lambda_i^k=0$ for $0\le k\le3$ follow from Lagrange interpolation by taking the leading coefficient. Thus the vectors $\mathbf1$ and $\lambda$ span a totally isotropic plane for both forms. Moreover every pair of values $(r,s)$ over any extension field of characteristic zero is attained at a nonzero vector. Put $w=e_1+e_2$ and use $w+\alpha\mathbf1+\beta\lambda$. The values are affine linear in $\alpha,\beta$ and the determinant of their linear part is

$$
 4c_1c_2(\lambda_1-\lambda_2)^2\ne0.
$$

The vector is never zero since $w$ does not lie in the indicated plane. Finally the five sign vectors $\mathbf1-2e_i$ are common zeros spanning $E$, since the matrix of these vectors has eigenvalues $3,-2$.

Use the orthogonal direct sums $\widetilde B_j=B_j\oplus R_j$ on $V=V_0\oplus E$, identifying forms with their symmetric matrices. The pencil determinant has simple roots since the spectra are disjoint. This gives the required smooth $X\subset\mathbb P(V)$ by the same determinant criterion.

## 3. Double polarity

For a subspace $S$ let $S^\circ$ denote its simultaneous orthogonal space under both forms. Write $\perp$ for orthogonality under the first and $T=\widetilde B_1^{-1}\widetilde B_2$, self-adjoint for that form. Then

$$
 S^\circ=(S+TS)^\perp,\qquad
 (S^\circ)^\circ=\{v:v,Tv\in S+TS\}.
$$

For $S=L$ the latter space is precisely $L$. Indeed, writing $v=a+Tb$ with $a,b\in L$, we obtain $T^2 b\in L+TL$. The direct sum property forces $b=0$. The reverse inclusion is automatic.

Write $L^\circ=W\oplus E$ with $W\subset V_0$. For every vector $w$ of a basis of $W$ choose $b\in E$ nonzero with $R_j(b)=-B_j(w,w)$ simultaneously. The vectors $w+b,w-b$ are common zeros spanning $w$ in their linear span. Together with the five sign vectors in $E$ they span $L^\circ$. None lies in $L$ because each has a nonzero component in $E$.

Choose a basis from these vectors by elimination. It has size $59-2h\le57$. Add further distinct projective points on the line spanned by $\mathbf1,\lambda$ in $E$ until there are exactly 57 marks, avoiding the finitely many already chosen points. These still span exactly $L^\circ$.

The simultaneous polar conditions from the marks therefore cut out $L$ by double polarity. No mark is excluded inside $L$ because all marks lie outside it. Expanding both equations on a joining line gives precisely the two polar conditions once its endpoints lie on $X$. It follows that the junctions are exactly $X\cap\mathbb P(L)$, the asserted copy of the input pair. All constructions commute with extension of scalars.

## 4. Reductions

The reverse reduction from 57 marks to quadratic forms is elementary. Restrict the two forms to the simultaneous polar space. A mark inside that space belongs to the common radical. A radical of dimension at least two gives infinitely many junctions. If a one-dimensional radical represents a forbidden mark, quotient it out, and otherwise use the radical point. With zero radical the restricted forms need no exclusions. Zero-dimensional vector spaces give a negative answer, and decided branches can output fixed yes and no forms.

Conversely any input pair with more than six variables is decidable by Sections 2 and 3 of *Common junctions on two quadrics and the six-variable boundary*, using the Hasse principles for smooth proper models of non-conical geometrically integral intersections, including [Wei's seven-variable theorem](https://arxiv.org/pdf/2612.12782#page=2). Replace a decided instance by a one-variable pair $(0,0)$ or $(x^2,0)$ as appropriate, and apply the construction above. Thus fixed ambient geometry and a fixed number of marks suffice for the full solubility problem.
