# Sharp-rank search with a low-rank affine term on a large isotropic flat

Let \(Q\colon V\to E\) be a quadratic map over \(\mathbb F_2\), with \(\dim V=n\), \(\dim E=r>0\). Assume the minimum polar rank over every nonzero scalar combination is at least \(2r\).

**Theorem.** Suppose a common isotropic subspace \(W\) of codimension at most \(r\) is supplied, and \(Q|_W-Q(0)\) has rank \(k\) as a linear map. A Las Vegas algorithm constructs an affine section in expected \(2^{k+1}\operatorname{poly}(n,r)\) bit time. In particular the running time is expected polynomial when \(k=O(\log(n+r))\). Every returned section is verified. The fraction of successful shifts can be as low as \(2^{-r}\) for arbitrary \(k\).

Choose a complement \(U\) of \(W\). If its dimension is \(t\), the matrix of each scalar polar has the block form
\[
\begin{pmatrix}D_\lambda&C_\lambda\\C_\lambda^{\mathsf T}&0\end{pmatrix}.
\]
The rank is at most \(t+\operatorname{rank}C_\lambda\le2t\), by bounding the ranks of the top and bottom row blocks separately. Hence \(t=r\), and each \(C_\lambda\) has full row rank \(r\). In particular, for every nonzero \(\lambda\), the map \(u\mapsto\lambda B(u,\cdot)|_W\) is injective on \(U\).

Write \(L(w)=Q(w)+Q(0)\), linear on \(W\) by its isotropy. On the translate \(u+W\) the affine derivative is \(T_u(w)=L(w)+B(u,w)\). Failure of surjectivity means that for some nonzero \(\lambda\) we have
\[
 \lambda B(u,\cdot)|_W=\lambda L.
\]
If \(\lambda L\ne0\), its equality can exclude at most one \(u\). There are exactly \(2^r-2^{r-k}\) such functionals. If \(\lambda L=0\), the only possible excluded value is \(u=0\) and all such functionals exclude only this same value. Thus there are at least \(2^{r-k}-1\) good shifts if \(k<r\), and at least one if \(k=r\). In either case a uniformly sampled \(u\) succeeds with probability at least \(2^{-k-1}\). Sample independently and test \(T_u\) by Gaussian elimination. On the first full-rank derivative, take a linear right inverse \(J\) and return the affine map \(y\mapsto u+J(y+Q(u))\). The identity on \(u+W\) proves that the map is a section. The guarantee depends on the stated promises and the successful output is directly checked from the input.

To see that there can be just one good shift, take \(U,W,E\) to be the field \(\mathbb F_{2^r}\), viewed as binary vector spaces, and set \(Q(u,w)=uw+w^2\). Every scalar polar has rank \(2r\) since each nonzero output functional composed with multiplication gives a nondegenerate pairing between the two field copies. In particular, for nonzero \(u\), multiplication by \(u\) is onto, which demonstrates nondegeneracy of each such pairing. On the slice \(u+W\), the derivative on \(w\) is \(uw+w^2\). This has nonzero kernel element \(w=u\) whenever \(u\ne0\). For \(u=0\), squaring is an automorphism. Thus the lower bound for full-rank \(L\) is attained. This example concerns the proposed slice search, not the complexity of finding a witness by other methods.
