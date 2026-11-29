# Polynomial reducibility as exact commuting distance

Let \(K\) be a field and let \(f\in K[t]\) be monic of degree \(d\ge2\) with \(f(0)\ne0\). There are explicit similar nonscalar matrices \(A,B\in M_{d+1}(K)\) such that for every field extension \(E/K\), their distance in the commuting graph over \(E\) is
\[
 \operatorname{dist}_E(A,B)=
 \begin{cases}
 3,& f\text{ is reducible in }E[t],\\
 4,& f\text{ is irreducible in }E[t].
 \end{cases}
\]
The commuting graph has nonscalar matrices as its vertices, with an edge between distinct commuting matrices. The construction applies in every characteristic and covers repeated irreducible factors.

The real-to-complex example in dimension 3 is the case \(f=t^2+1\). This is the mechanism behind the counterexample in Example 4.14 of Elyze, Guterman, Morrison and Šivic. The theorem here identifies the exact distance for the companion-matrix construction over every extension field. [Higher-distance commuting varieties](https://arxiv.org/abs/1811.09553), [MathOverflow 364781](https://mathoverflow.net/questions/364781).

## Construction and centralizers

Put \(R_K=K[t]/(f)\) and \(V_K=K\oplus R_K\). In the basis \(1,t,\ldots,t^{d-1}\) of \(R_K\), let \(T\) be multiplication by the class of \(t\). Define
\[
 A=\begin{pmatrix}0&0\\0&T\end{pmatrix},
 \qquad
 S=\begin{pmatrix}1&0\\1&\mathrm{id}\end{pmatrix},
 \qquad B=SAS^{-1}.
\]
In the lower left block, \(1\) denotes the map from \(K\) sending \(1\) to the unit of \(R_K\). The inverse of \(S\) replaces that block with \(-1\).

Fix an extension \(E/K\) and write \(R=E[t]/(f)\). The operator \(T\) is invertible because \(f(0)\ne0\). Hence a matrix commuting with \(A\) has zero off-diagonal blocks. An \(E\)-linear map \(R\to R\) commuting with \(T\) is multiplication by its value at \(1\), since all \(1,t,\ldots,t^{d-1}\) are obtained from \(1\) by iterating \(T\). Thus the centralizers consist, respectively, of matrices
\[
 X=\begin{pmatrix}a&0\\0&m_u\end{pmatrix},
 \qquad
 Y=S\begin{pmatrix}b&0\\0&m_v\end{pmatrix}S^{-1}
   =\begin{pmatrix}b&0\\b-v&m_v\end{pmatrix},
 \quad a,b\in E,\quad u,v\in R.
\]
Here \(m_u\) denotes multiplication by \(u\), and \(b-v\) is regarded as an element of \(R\) defining the lower left block.

## The three-edge criterion

The only potentially nonzero block of \(XY-YX\) is the lower left block
\[
 (u-a)(b-v)\in R .
\]
Moreover \(X\) is nonscalar exactly when \(u-a\ne0\), and \(Y\) is nonscalar exactly when \(b-v\ne0\). Conversely any two nonzero ring elements \(\alpha,\beta\) can occur as these differences by taking \(a=b=0\), \(u=\alpha\), and \(v=-\beta\).

It follows that there is a commuting chain from \(A\) to \(B\) with two nonscalar intermediate matrices exactly when \(R\) has nonzero elements with product zero. If \(f\) is irreducible, \(R\) is a field. If \(f=gh\) with both factors of positive degree, the classes of \(g,h\) are nonzero in \(R\) and multiply to zero. This proves the criterion even when the factors are not relatively prime.

The two centralizers intersect only in scalars. Indeed equality of their block descriptions requires \(b-v=0\), \(b=a\) and \(v=u\), so \(X=Y=aI\). Both \(A\) and \(B\) are nonscalar, and the scalar intersection also implies they are distinct. Thus any path between them has length at least 3. If two adjacent entries in a commuting chain coincide, deleting repetitions gives a walk with the same endpoints, so the three-edge criterion yields distance exactly 3 when \(f\) is reducible.

## The four-edge path

Let \(P=\mathrm{diag}(1,0)\), let \(Q=SPS^{-1}\), and choose a nonzero \(E\)-linear map \(\ell:R\to R\) with \(\ell(1)=0\). Such a map exists since \(d\ge2\). Then \(U=\mathrm{diag}(0,\ell)\) commutes with \(P\) as both products vanish. It also commutes with \(Q\) because its only potentially nonzero product block is \(\ell(1)=0\). All of \(P,U,Q\) are nonscalar, and
\[
 A\ \sim\ P\ \sim\ U\ \sim\ Q\ \sim\ B .
\]
Together with the three-edge criterion, this gives distance 4 whenever \(f\) is irreducible.
