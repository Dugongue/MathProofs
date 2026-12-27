# A square-zero and cube-zero distinction for one matrix on a matching

Let $B$ be a finite simple bipartite graph of maximum degree three. Its edges are partitioned into a spanning union of vertex-disjoint paths of even **order** and a matching. Orient each matching edge separately. Write $A$ for the symmetric adjacency matrix of the paths and $C$ for the directed adjacency matrix of the matching. In particular $A$ is unimodular, by expanding at endpoints two vertices at a time, and $C^2=0$.

For a field $k$ put
$$
 S(T)= A\otimes I_d+C\otimes T+C^\top\otimes T^\top,\qquad
 \nu_j(B;k)=\sup_{d\ge1,\ T\in M_d(k),\ T^j=0}
             \frac{\dim\ker S(T)}d .
$$
Write $\nu_\infty$ when $T$ is unrestricted. Transpose is ordinary transpose. The matching uses one common matrix at all its edges.

**Theorem.**

1. Over $\mathbb Q$, $\nu_2$ is rational, effectively computable, and attained in dimension at most $8|V(B)|$. This conclusion holds even for arbitrary rational $A,C$ of the same positive order with $A$ symmetric.
2. For every nonempty simple graph $G$ on $n$ vertices there is an effectively constructed $B$ as above such that over **every** field
$$
 \nu_2(B;k)=0,\qquad \nu_3(B;k)=\nu_\infty(B;k)=2(n-h_k(G)),
$$
where $h_k$ is the ordinary fractional Haemers bound. The cube-zero value stays the same restricting $T$ to direct sums of size-three nilpotent Jordan blocks up to similarity, even requiring $T^2$ to be a coordinate partial permutation. It also stays the same allowing two arbitrary independent matrices on the forward and backward matching edges. The girth of $B$ can exceed any prescribed bound.

Thus uniform approximation in the cube-zero case would imply uniform approximation of ordinary fractional Haemers bounds. In the independent-matrix version the converse over the rationals follows from the [affine-pencil construction](Models.md), since the matching gives an integral affine pencil. No converse for unrestricted input graphs with the transpose constraint is needed here. The reduction does not assert undecidability of any approximation problem.

## Square-zero inputs

Put $m=|V(B)|$ or take $m$ to be the order of the rational matrices. A square-zero real matrix is orthogonally similar to a direct sum of zero blocks of size one and blocks
$$
 \begin{pmatrix}0&s\\0&0\end{pmatrix},\qquad s>0.
$$
Indeed the right singular vectors for positive singular values lie in the orthogonal complement of the kernel and the corresponding left singular vectors lie in the image, inside the kernel. Complete the two orthonormal families together. Orthogonal similarity treats the transpose at the same time. Thus the normalized nullity is a weighted average of $\dim\ker A$ and
$$
 g(s)=\tfrac12\dim\ker
 \begin{pmatrix}A&sC\\sC^\top&A\end{pmatrix}.
$$

For rational $T$, each nonzero $s^2$ is a totally positive algebraic number. Indeed every conjugate is an eigenvalue of the positive semidefinite rational matrix $T^\top T$ and none is zero. Conversely take any totally positive algebraic $\lambda$ of degree $e$, put $F=\mathbb Q(\lambda)$, and on $F$ use the two rational inner products
$$
 \langle u,v\rangle_1=\operatorname{Tr}_{F/\mathbb Q}(uv),\qquad
 \langle u,v\rangle_2=\operatorname{Tr}_{F/\mathbb Q}(\lambda uv).
$$
Both are positive definite by the real embeddings. Four orthogonal copies of either space admit a rational orthonormal basis. Indeed diagonalize over the rationals, then for each positive rational diagonal entry $a$ use Lagrange's four-square theorem after clearing a square denominator to write $a$ as a sum of four rational squares. Left multiplication by the quaternion with those coordinates has transpose times itself equal to $aI_4$, giving the isometry.

In these bases the identity from the first fourfold space to the second has rational matrix $L$ with $L^\top L$ representing multiplication by $\lambda$ on the first space. Take
$$
 T=\begin{pmatrix}0&L\\0&0\end{pmatrix}.
$$
Its dimension is $8e$ and it is square-zero. All conjugates of $\lambda$ give the same value of $g$ on taking their positive square roots. An embedding sending $\lambda$ to a conjugate extends to a choice of square root, and sign change preserves rank by negating the second block of rows and columns. Hence this single rational $T$ achieves $g(\sqrt\lambda)$.

Finally take a nonzero minor of maximal order over $\mathbb Q(s)$ in the definition of $g$, using the empty minor if necessary. Its determinant has degree at most $2m$ and is even or odd, since negating $s$ multiplies a fixed set of rows and columns by minus one. Hence it equals $s^a f(s^2)$ with $a\in\{0,1\}$ and $\deg f\le m$. Away from its finite set of zeros $g$ is constant, and a positive rational $s$ suffices there. For every positive real root $s$ check whether $s^2$ is totally positive by rational polynomial factorization and real root isolation. The admissible exceptional values are all attained as above with $e\le m$. Taking the maximum of this finite list, the generic value and $\dim\ker A$ proves the first claim.

## Encoding all free blocks with one cube-zero input

A fitting matrix for $G$ has identity diagonal blocks of size $d$, zeros on distinct nonadjacent pairs, and one unrestricted matrix $Z_i$ per ordered adjacent pair. The infimum of its rank divided by $d$ is $h_k(G)$.

We construct integral noncommutative polynomials $p_i(X,Y)$ such that every finite tuple of matrices $Z_1,\ldots,Z_b$ of a common order is obtained simultaneously up to identical diagonal repetitions as $p_i(T,T^\top)$ for one cube-zero $T$. Every monomial will have length at least two.

First use $r=b+2$ block positions and write $E_{ij}$ for the corresponding matrix units tensored with $I_d$. Form a strictly upper triangular block matrix $W$ with identities on the first superdiagonal and $Z_i$ at $(i,r)$ for $1\le i\le b$, zero elsewhere. Then
$$
 W^{r-1}=E_{1r}.
$$
Together with its transpose this yields $E_{11}$ and $E_{rr}$ by multiplication. Recursively obtain
$$
 E_{1,j+1}=E_{1j}W(I-E_{rr})\qquad (1\le j\le r-2).
$$
Indeed this deletes just the free final column. Transposing and multiplying gives all matrix units. Therefore
$$
 \sum_{a=1}^r E_{ai} W E_{ra}
$$
is a polynomial in $W,W^\top$ and equals $r$ diagonal copies of $Z_i$.

Now use three larger blocks of size $rd$ and set
$$
 T=\begin{pmatrix}0&I&W\\0&0&I\\0&0&0\end{pmatrix}.
$$
We have $T^3=0$, and $T^2$ is the large unit $F_{13}$. It has rank $rd$, so all Jordan blocks have size three. Obtain $F_{11}$ and $F_{33}$ from $F_{13}$ and its transpose, then $F_{22}$ by subtraction from identity. The products $F_{11}TF_{22}$ and $F_{22}TF_{33}$ give $F_{12}$ and $F_{23}$, hence all large units by transposition and multiplication.
 Consequently $\sum_{a=1}^3 F_{a1}T F_{3a}$ gives three diagonal copies of $W$. Substitute this expression and its transpose in the preceding polynomials. Replacing $T,T^\top$ formally by $X,Y$ gives $p_i$. All transpositions here simply reverse the order of a word and interchange the letters. Each summand encoding $W$ uses a factor of positive length besides $T$, so the stated length condition holds after expanding.

Substitute $p_i(X,Y)$ in the free positions of the fitting matrix to obtain $P(X,Y)$. On every pair of arbitrary $d$ by $d$ inputs its rank is at least $d h_k(G)$, by the defining zero and identity entries. On the special transpose inputs just constructed it attains, after normalization, the rank ratio of any prescribed fitting matrix, because simultaneous diagonal repetitions only permute into a direct sum. In particular the infima are the same with and without the restrictions.

## Realizing the entries by paths and a matching

We describe a bipartite block matrix $L(X,Y)$ in which every nonzero entry is $I,X$ or $Y$. Its rows and columns are separate vertex sets. Its nullity on arbitrary inputs of any size equals the nullity of $P(X,Y)$. The construction uses only the form of $P$, not any possible identities among the letters.

Expand every off-diagonal polynomial into signed words, repeating a word for integer multiplicity. There is one constant identity at each diagonal position. Make one row vertex for every occurrence in a given row, starting with its diagonal term. Make one column vertex for every occurrence in a given column, again starting with the diagonal. For a row with $l$ occurrences use $l-1$ new columns, each joined by identities to two consecutive vertices in its list. For a column use the transposed construction with new rows. Connect the two first vertices for each diagonal position by an identity.

For an occurrence of a word with $l\ge2$ letters use a fresh path of length $2u+1$ from its row vertex to its column vertex. Put identities on all even-numbered edges. At the odd positions put the letters in order, keeping the first and last letters at the endpoints. Use either $u=l-1$ or $u=l$, filling one internal odd position with an extra identity in the second case. The interior matrix, with internal rows and columns ordered along the path, is unit upper bidiagonal. Eliminating it by the Schur complement therefore gives exactly $(-1)^u$ times the word at the two endpoints. For example, the inverse of the interior matrix has first-to-last block equal to $(-1)^{u-1}$ times the ordered product of internal odd entries. This justifies the sign in all characteristics.

In the remaining matrix the new rows for a column force its successive unknowns to alternate in sign, starting with the original unknown. The new columns for a row can solve for their unknowns uniquely if and only if the alternating sum of its equations vanishes. Indeed their map is injective with image the kernel of that alternating sum, by successive substitution. An occurrence in row slot $i$ and column slot $j$, numbering from zero, thus receives sign $(-1)^{u+i+j}$. Choose the parity of $u$ to give the required sign. The diagonal term has both slot numbers zero. Every kernel vector of $P$ extends uniquely and every kernel vector of $L$ is obtained in this way. The two lists of occurrence vertices have equal length, and the auxiliary rows and columns also balance. Thus $L$ is square.

All vertices have degree at most three and none is incident to more than one letter edge. The identity edges belonging to the two lists for a diagonal position and its connecting edge give one even-order path. Inside each word path the even-numbered edges pair all internal vertices, and any extra internal identity joins two of those pairs. These too are even-order paths. This proves the required spanning and matching properties, including when there are no free blocks at all.

Orient the $X$ edges from rows to columns and the $Y$ edges in the reverse direction. The upper right block of $S(T)$ is $L(T,T^\top)$ and its lower left block is the transpose. The nullity doubles, proving the formula. With independent $X,Y$ substituted into the directed matching and its reverse, the lower left block is $L(Y^\top,X^\top)^\top$. Each half separately has normalized nullity at most $n-h_k(G)$, while the transpose choices approach both bounds together.

When $T^2=0$, both $F_{13}$ and $F_{31}$ in the polynomial recipe vanish. So do $F_{11},F_{33}$ and all off-diagonal large units in that recipe. Consequently the expression for the repeated $W$ vanishes. All the recovered free blocks vanish, leaving $P(T,T^\top)$ equal to identity. This proves $\nu_2=0$ in every field for the constructed graphs.

For the girth assertion increase $u$ on each word path by any even number, filling the additional internal odd positions with identities. The sign is unchanged. The identity components inside the path still have even order because they consist of consecutive pairs. Every cycle must use a word path, and using it requires traversing the whole path since its internal vertices have degree two. This proves the assertion. The argument makes no claim that a cube-zero optimum must be attained.

