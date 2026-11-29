# Combining the two quadratic determinants

Reorder the rows and columns of the first input matrix by the same permutation $(1,3,2,4)$. This produces two diagonal $2\times2$ blocks, with determinants $a+b$ and $c+d$. Do the same for the second input to get $a'+b'$ and $c'+d'$. The constant column $( -1,1)^{\mathsf T}$ in every block makes each determinant a linear form. [MathOverflow 277106](https://mathoverflow.net/questions/277106/is-there-a-matrix-with-this-specific-quadratic-determinant)

Keep the first pair of block determinants on the diagonal of a new $2\times2$ matrix. Place the second pair off-diagonal, with one sign change. The result is

\[
N=\begin{pmatrix}a+b&a'+b'\\ -(c'+d')&c+d\end{pmatrix},
\qquad \det N=(a+b)(c+d)+(a'+b')(c'+d').
\]

The construction takes the blocks as inputs, and requires no expansion of either product. It applies over any commutative ring.
