# Three independent AND gates require generic polar rank six

Let
\[
 A=\{(x,y,xy):x,y\in\mathbb F_2\}\subseteq\mathbb F_2^3 .
\]
A quadratic presentation of \(A^m\) is a finite system of Boolean quadratic equations in any number of variables whose solution set projects linearly onto \(A^m\). For its equations \(q_i\), let \(C_i\) be their alternating polar forms, defined by \(C_i(u,v)=q_i(u+v)+q_i(u)+q_i(v)+q_i(0)\). Define its generic polar rank to be the rank of \(\sum_i \lambda_i C_i\) over the rational function field in independent \(\lambda_i\).

**Theorem.** Every quadratic presentation of \(A^3\), with arbitrary auxiliary variables, has generic polar rank at least six. The usual three equations \(z_i+x_i y_i=0\) attain six.

We use two bounds on quadratic presentations and an elementary statement about alternating pencils of rank four. All vector spaces and actual coordinate changes below are over \(\mathbb F_2\). Generic matrix computations take place over a rational function field.

## Two bounds on presentations of independent AND graphs

The four points of \(A\) are affinely independent, since the differences from \(000\) are \(100,010,111\). In particular, each nonzero difference comes from at most one unordered pair of points of \(A\). A translation preserving a nonempty subset of \(A\) by a nonzero vector therefore restricts that subset to one pair.

### Common polar support of size at most \(2m\)

The common polar support dimension means the codimension of the intersection of the radicals of all the \(C_i\). If the common polar support dimension of a presentation of \(A^m\) is at most \(2m\), its generic polar rank is at least \(2m\).

To prove this, let \(W\) be the common radical and choose a linear complement \(T\). Write a point as \(u+w\), where \(u\in T,w\in W\), and write \(q\) for the vector of equations. Then \(q(u+w)=q(u)+\ell(w)\), where \(\ell(w)=q(w)+q(0)\) is linear. For fixed \(u\), the set of solutions in \(W\) is empty or a coset of \(\ker\ell\). If \(\pi\) is the visible projection, every nonempty projected coset has the same translation space \(\pi(\ker\ell)\). This space stabilizes their union \(A^m\), so it is zero by the pair observation, applied to each block. There is at most one visible point for each \(u\). Since \(A^m\) has \(2^{2m}\) points and \(\dim T\le2m\), equality holds, all \(u\) are feasible, and the visible point is a bijective function of \(u\).

Choose a linear right inverse \(D\) of \(\ell\) on its image. The visible point function is
\[
 \Phi(u)=\pi(u)+\pi D(q(u)).
\]
It is quadratic, and the polar of every coordinate of \(\Phi\) is a linear combination of the restrictions \(C_i|_T\). For block \(i\), the indicator \(f_i(u)\) that the block of \(\Phi(u)\) is \(000\) is an affine combination of its three coordinate functions, since the four points in that block are affinely independent. Concretely, the indicator on \(A\) is \(1+x+y+z\). Thus \(f_i\) is quadratic and, by bijectivity of \(\Phi\), has weight exactly \(1/4\) on \(T\).

A Boolean quadratic \(f\) of weight \(1/4\) is the indicator of an affine flat of codimension two. For a direct proof, put \(\mu=\mathbb E_u(-1)^{f(u)}\) and write \(B\) for its polar form. Substituting one summation variable by \(u+h\) gives
\[
 \mu^2=\mathbb E_h(-1)^{f(h)+f(0)}
            \mathbb E_u(-1)^{B(h,u)}.
\]
The inner expectation is the indicator of the radical of \(B\). The restriction \(f(h)+f(0)\) is linear on the radical. The right side is therefore zero if that restriction is nonzero, and otherwise is \(2^{-\operatorname{rank}B}\). Weight \(1/4\) gives \(\mu^2=1/4\), so the rank is two and \(f\) is constant on radical cosets. Its weight shows it is the indicator of exactly one of the four cosets.

The \(m\) codimension-two flats defined by the \(f_i\)'s have intersection of size one, since all \(m\) blocks being \(000\) identifies a unique point under \(\Phi\). Therefore the combined \(2m\) normals \(\alpha_i,\beta_i\) of these flats are linearly independent. The polar of \(f_i\) is \(\alpha_i\wedge\beta_i\), because an affine codimension-two flat has indicator equal to the product of the two affine bit tests defining it. The sum of these \(m\) polars has rank \(2m\): it has the alternating \(2\)-by-\(2\) blocks in the basis of independent normals. The sum is in the restricted polar span, so the full pencil has generic rank at least \(2m\).

### A bound using a restricted subspace

Suppose there is a codimension-\(s\) subspace \(H\) on which the restricted polar forms have common polar support dimension at most \(t\). Then
\[
 2s+t\ge2m.
\]
Fix one of the \(2^s\) choices of selector coordinates complementary to \(H\). In \(H\), split off the at most \(t\) coordinates complementary to the common radical \(W_H\) of the restricted polars. For each choice of these coordinates, the equations in \(W_H\) are affine. Their linear part is independent of that choice, since \(W_H\) lies in the common radical in \(H\), though it can depend on the initially fixed selector. As a result, the visible solution set for that selector is a union of at most \(2^t\) cosets of one linear space \(V\) of dimension \(d\). The size of the union is at most \(2^{t+d}\).

If the union is nonempty, the projection of \(V\) onto any AND block has dimension at most one, since a nonempty subset of \(A\) cannot be stable under a two-dimensional translation space. When the projected dimension is one, that block is confined to the unique pair having the corresponding difference. At least \(d\) blocks have such a restriction, since \(V\) is a subspace of the product of its individual block projections. This gives the second size bound \(2^{2m-d}\). Taking the minimum of the two bounds gives at most \(2^{m+\lfloor t/2\rfloor}\) points for each selector. Summing over selectors and comparing with \(|A^m|=2^{2m}\) gives \(s+\lfloor t/2\rfloor\ge m\), proving the claim.

In particular, a presentation with generic rank \(R\) admitting such a restriction with \(2s+t\le R+1\) must have \(R\ge2m\), because alternating ranks are even.

## Rank-four alternating pencils

**Lemma.** An alternating pencil over \(\mathbb F_2\) of generic rank at most four either has common polar support dimension at most six, or admits a codimension-\(s\) restriction with common polar support dimension at most \(t\) and \(2s+t\le5\).

First recall the rank-two case. A nonzero rank-two alternating form has support a two-dimensional covector space and is the wedge of a basis of that space. Two disjoint supports would give a rank-four sum. Therefore the supports meet pairwise. Such a family of two-dimensional spaces either has a common line or is contained in one three-dimensional space. Indeed, take two distinct spaces \(U_1,U_2\), with common line \(l\). If some \(U_3\) does not contain \(l\), its distinct intersections with \(U_1,U_2\) span it inside \(U_1+U_2\). Every support missing \(l\) lies inside the same three-dimensional space by this argument. Every support containing \(l\) also lies there, since it meets \(U_3\) in a line other than \(l\). In the common-line case, the kernel of the common covector line is simultaneously isotropic. The case of no nonzero forms is immediate.

Now assume generic rank four. There exists an actual form \(A_0\) in the binary pencil of rank four. Indeed, a rank-four alternating matrix has a nonsingular principal minor of order four, by pivoting on one nonzero alternating pair and then on a nonzero pair in its Schur complement. The Pfaffian of such a minor in the generic pencil is a nonzero homogeneous polynomial of degree two. Over \(\mathbb F_2\), replacing each square of an indeterminate by the indeterminate makes this a nonzero multilinear Boolean polynomial, since all pure squares and squarefree degree-two monomials reduce to distinct monomials. A nonzero multilinear polynomial has a nonzero Boolean evaluation, for example by uniqueness of its representation proved by induction on its variables. This specializes the minor to rank four. The same degree-two argument applies to a nonzero \(2\)-by-\(2\) minor of any matrix pencil.

Split the ambient vector space as \(U\oplus K\), with \(K=\operatorname{rad}(A_0)\) and \(\dim U=4\). Write each form \(C\) in blocks as
\[
 C=\begin{pmatrix}D_C&X_C\\X_C^{\mathsf T}&E_C\end{pmatrix}.
\]
Here \(X_C:K\to U^*\). For the pencil \(A_0+\tau C\), the upper-left block is invertible as a formal power series at \(\tau=0\). The total rank is at most four, so its Schur complement is zero. The coefficients of \(\tau\) and \(\tau^2\) give
\[
 E_C=0,\qquad X_C^{\mathsf T}JX_C=0,\qquad J=(A_0|_U)^{-1}.
\]
These statements apply also to the generic \(C\), since all higher minors vanish as polynomial identities. The second identity says that the image of \(X_C\) is isotropic in the four-dimensional symplectic space \(U^*\) with form \(J\). Thus the generic mixed rank is at most two.

If it is at most one, the nonzero mixed blocks have either a common image line or a common row line. To see this, write each nonzero rank-one block as \(x\alpha^{\mathsf T}\). If two have independent image vectors, their row covectors must be proportional, or their sum would have rank two. Any third image is independent of at least one of the initial two, so its row covector lies on the same line. If there is no pair with independent images, their images lie in a common line instead. The common row line gives a common radical of codimension at most one in \(K\), hence total support dimension at most five. In the common image line case, restrict to its annihilator in \(U\), together with \(K\). This cuts one coordinate and removes all mixed blocks, so the restricted common support dimension is at most three. Zero mixed blocks give support at most four.

Assume the generic mixed rank is two. Choose an actual \(B\) with mixed rank two using the minor specialization above. Let \(L_0=\operatorname{im}X_B\), a two-dimensional Lagrangian subspace of \(U^*\). Write \(K=T_0\oplus Z\), where \(Z=\ker X_B\), and choose a basis of \(T_0\) whose image is a basis of \(L_0\). Use a symplectic basis of \(U^*\) extending this basis. Polarizing the isotropy equation in \(X_B,X_C\) gives the identity
\[
 X_B^{\mathsf T}JX_C+X_C^{\mathsf T}JX_B=0.
\]
This follows by applying the equation to \(B+C\) and canceling the two diagonal terms. On \(T_0\times Z\) it says \(X_C(Z)\subseteq L_0\). On \(T_0\times T_0\) it says the block \(M_C\) of \(X_C|_{T_0}\) in \(U^*/L_0\) is symmetric. Write \(N_C\) for the block of \(X_C|_Z\) in \(L_0\). The original isotropy equation for \(X_C\), restricted to \(T_0\times Z\), gives \(M_C^{\mathsf T}N_C=0\).

If the generic \(M_C\) is invertible, the last identity forces the generic \(N_C=0\), and all \(N_C\) vanish by comparing coefficients. Then \(Z\) is a common radical and the support has dimension at most \(\dim U+\dim T_0=6\).

If instead every \(M_C=0\), all mixed images lie in \(L_0\). Let \(U_0\subset U\) be the annihilator of \(L_0\). Take a complement of \(U_0\) in \(U\), and pair it with \(T_0\). They form an invertible principal block of order four for generic \(C\), since the mixed pairing is invertible at \(C=B\). In this block, the lower-right \(T_0\)-by-\(T_0\) part is zero, so its inverse has upper-left block zero, as follows directly by solving the block equations. The block \(U_0\) pairs with the complement in \(U\) only, and pairs trivially with \(T_0\). Consequently its Schur complement after the four-dimensional pivot is exactly \(C|_{U_0}\). Since \(C\) has generic rank at most four that restriction vanishes, first generically and then for every coefficient. Thus \(U_0\oplus K\) is a simultaneously isotropic codimension-two subspace.

In the remaining case the \(M_C\)-pencil is nonzero and generically singular. Every nonzero binary \(M_C\) is symmetric rank one and has the form \(vv^{\mathsf T}\). Two distinct image lines would make their sum invertible, since the resulting matrix is \(VV^{\mathsf T}\) for the invertible matrix \(V\) with those columns. Therefore the \(M_C\)-pencil is a fixed rank-one matrix times a scalar linear form. From \(M_C^{\mathsf T}N_C=0\) it follows over the rational function field that the image of every \(N_C\) lies in the same line in \(L_0\), using coefficient comparison again. If the \(N_C\)'s all vanish there is common support dimension at most six as before. Otherwise choose \(z\in Z\) for which \(X_C(z)\) is generically nonzero. The row of \(z\) in the full pencil is a multiple of one fixed nonzero covector \(\eta\) on \(U\), extended as zero on \(K\). Put \(H=\ker\eta\). The vector \(z\) lies in the common radical of the restriction to \(H\).

Choose \(u\) with \(\eta(u)=1\) and pair \(u,z\). This generic alternating pair has rank two. For all remaining coordinates in \(H\), the mixed entries with \(z\) are zero. The inverse of the alternating \(2\)-by-\(2\) pivot has diagonal zero, so the Schur complement on those coordinates is their unchanged restriction. Thus the restriction to \(H\) has generic rank at most two. By the rank-two case, it has common polar support dimension at most three, or admits one further codimension-one cut making it simultaneously isotropic. These give \(2s+t\le5\) in the ambient space. This proves the lemma.

## Conclusion

If a presentation of \(A^3\) had generic rank below six, its even rank would be at most four. The lemma provides common support at most six, which the common-support bound shows requires rank at least six. The other outcome has \(2s+t\le5\), which contradicts the restricted subspace bound for \(m=3\). For the matching upper bound, the three standard equations have disjoint alternating \(2\)-by-\(2\) blocks on the \((x_i,y_i)\) coordinates, so their pencil has rank six.

This proves the exact claim for three independent AND gates, as well as the two conditional rank bounds for all \(m\). The general minimum rank for arbitrary \(m\) remains open.
