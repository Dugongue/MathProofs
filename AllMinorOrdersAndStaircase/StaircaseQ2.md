# The staircase binomial sum of squares

For every positive integer $n$, let $\delta=(n-1,n-2,\ldots,0)$ and let $\lambda$ range over partitions contained in $\delta$, padded by zeros through length $n$. With out-of-range binomial coefficients set to zero,

\[
\det\!\left[\binom{i+j-2}{2j-i-1}\right]_{i,j=1}^{n}
=\sum_{\lambda\subseteq\delta}
  \det\!\left[\binom{n-i}{\lambda_j-j+i}\right]_{i,j=1}^{n}^2.
\]

This is Question 2 of Tewodros Amdeberhan’s post. Di Francesco gives the Gram-matrix proof with the forced initial row and column removed. [MathOverflow 324744](https://mathoverflow.net/questions/324744/textdeterminant-sum-textdeterminant2) · [Di Francesco, §3.2, equations (3.8)–(3.10)](https://arxiv.org/pdf/math-ph/0611012#page=14)

For $r=0,\ldots,n-1$ and $u=0,\ldots,2n-2$ put $A_{r,u}=\binom r{u-r}$; this is the coefficient of $z^u$ in $g_r(z)=z^r(1+z)^r$. Its Gram entries are

\[
(AA^{\mathsf T})_{r,s}=\operatorname{CT}\!\left(g_r(z)g_s(z^{-1})\right)
=[z^{2s-r}](1+z)^{r+s}=\binom{r+s}{2s-r}.
\]

Thus the left side is $\det(AA^{\mathsf T})$, and Cauchy–Binet writes it as the sum of squares of the maximal column minors of $A$. Choose the columns in increasing order $u_0<\cdots<u_{n-1}$. If $u_r>2r$, rows $0,\ldots,r$ vanish in columns $r,\ldots,n-1$ of this square submatrix. Those $r+1$ rows lie in a space of dimension at most $r$, so the determinant vanishes.

The remaining column sets satisfy $r\le u_r\le 2r$. The lower bound follows from strict increase and $u_0\geq0$. They are in bijection with the partitions in the claim by $u_{n-j}=n-j+\lambda_j$. Under $r=n-i$, reversing both the row and column orders gives the partition matrix on the right. The two reversal signs cancel. This completes the identity.

The accompanying Lean 4.33.1 file proves the exact sum of squares and uses `propext`, `Classical.choice`, and `Quot.sound`. Its polynomial Cauchy–Binet argument adapts OpenAI’s Problem 336 formalization under Apache-2.0. The license text is included. [OpenAI source](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/lean/OAI/Probability/SpanningForest/CauchyBinet.lean)
