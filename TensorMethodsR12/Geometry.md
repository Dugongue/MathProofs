# Two reversible letters via odd powers and an error detector

The [three-letter equilibrium problem](../TensorMethodsR11/Geometry.md) reduces to **two** symmetric, strictly positive rational stochastic matrices. The input remains a quadratic probability path in $1/(n+1)$ and the target is still the first probability reaching the uniform value from above. All entries remain at least half the uniform value. One letter here can be singular.

The new ingredient encodes a finite alphabet of symmetric matrices by one invertible symmetric matrix and an orthogonal projection. The test must handle all words in the two letters, including arbitrarily long runs.

## Symmetric compression lemma

Let $S_1,\ldots,S_\ell$ be rational symmetric matrices, let $x$ be an input column and let $D$ be a rational positive semidefinite matrix. There exist a rational diagonal invertible $A$, a rational orthogonal projection $P$, a rational positive semidefinite $D'$ and a rational affine map $x\mapsto y$ such that

$$\exists w : \ (S_w x)^\top D(S_w x)=0
\quad\Longleftrightarrow\quad
\exists v : \ (M_v y)^\top D'(M_v y)=0,\qquad M_v\in\{A,P\}^*.$$

The empty word is allowed on the left and can be simulated by a nonempty word on the right. The construction is independent of $x$.

### Prescribing the odd moments

Set $\lambda_j=2^j$ for $0\le j\le\ell$. Choose symmetric rational $C_j$ with $C_\ell=0$ satisfying

$$\sum_j \lambda_j^{2i-1} C_j=S_i,\qquad 1\le i\le\ell.$$

The coefficient matrix on the first $\ell$ columns is a Vandermonde matrix in distinct squares with nonzero column factors. Introduce a polynomial

$$f(t)=\prod_{i=1}^\ell(t-2^{2i-1})=\sum_{j=0}^{\ell}f_jt^j.$$

Adjoin two more coordinates by replacing $C_j$ with

$$B_j=C_j\oplus\begin{pmatrix}[j=0]&f_j\\ f_j&[j=0]\end{pmatrix}.$$

For every odd $m\ge1$, the last block of $\sum_j\lambda_j^mB_j$ has diagonal one and off-diagonal $f(2^m)$. The off-diagonal is zero for exactly the prescribed odd lengths, and strictly positive at all larger odd lengths.

### A rational realization

Clear denominators by a common positive integer $b$. Choose $c=2(\ell+1)a^2$ with $a$ a sufficiently large positive integer, so $W_j^\pm=cI\pm bB_j$ are diagonally dominant with nonnegative diagonal. Each is an integer Gram matrix. For every off-diagonal entry $z$ in positions $h,i$, use $|z|$ rows $e_h^\top+\operatorname{sgn}(z)e_i^\top$, and fill unused diagonal mass with unit rows. Stack these matrices of rows for all $j,\pm$ and divide by $\sqrt{2c(\ell+1)}=2(\ell+1)a$ to obtain a rational matrix $V$ with $V^\top V=I$. Put $P=VV^\top$ and let $A$ multiply rows of the respective groups by $\pm\lambda_j$. Then

$$V^\top A^m V=
\begin{cases}
(\sum_j\lambda_j^m)I/(\ell+1),&m\text{ even},\\
b(\sum_j\lambda_j^m B_j)/(c(\ell+1)),&m\text{ odd}.
\end{cases}$$

In particular the zero-length run acts as identity.

### Why arbitrary words cannot introduce a false zero

Use $y=V(x,1,0)^\top$, interpreting the arguments as one concatenated column, and $D'=V(D\oplus\operatorname{diag}(0,1))V^\top$. The initial $V$, final $V^\top$ and every intermediate $P$ split any word into compressed runs $V^\top A^mV$, even when the word begins or ends in $A$.

The last two coordinates start at $(1,0)$. Even runs multiply both by a positive scalar. Valid odd runs do the same. Every invalid odd run takes a positive first coordinate and nonnegative second coordinate to two strictly positive coordinates. No later run can erase this error. The final quadratic form is a sum of the nonnegative original test and the square of the second extra coordinate. A zero therefore forces every odd run to be valid. These runs perform the desired letters up to positive scalars, and all desired words can be programmed using the lengths $2i-1$ separated by $P$.

## Application to two reversible chains

Use the three symmetric letters, affine input $x_0+nx_1$ and positive semidefinite $D$ from the preceding equilibrium construction **before** its tensor-square step. Its empty word poses no issue since an identity walk exists. The lemma yields an affine input $y_0+ny_1$ and rational test $D'$.

Apply the tensor-square, orthogonal reflection and paired-coordinate stochastic embedding of the [three-letter proof](../TensorMethodsR11/Geometry.md) to $A,P,D'$. Clear denominators of the test vector before padding its norm to an integer. The proof that the stochastic matrices are symmetric, strictly positive and contract by a factor of two does not need invertibility. On the active subspace one letter now acts by a positive multiple of $P\otimes P$, explaining the loss of invertibility. The first probability minus its uniform value is a positive multiple of the quadratic test, hence always nonnegative. Its exact zero language on the specified input path realizes any prescribed computably enumerable set.

**Context.** Existing [matrix reachability reductions](https://arxiv.org/abs/math/0310028) and [fixed probabilistic automata constructions](https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/LIPIcs.MFCS.2025.86/LIPIcs.MFCS.2025.86.pdf) motivate the alphabet question. The lemma preserves symmetry of both letters via signed odd moments. The construction makes no small-dimension claim. A targeted search did not determine priority.
