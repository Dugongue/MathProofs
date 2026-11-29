# Two binomial determinant identities for staircase partitions

Both identities asked by Tewodros Amdeberhan hold for every positive integer $n$. Below, $\binom a b$ is zero for $b<0$ or $b>a$. Di Francesco already gives the Gram and Cauchy–Binet proof for Question 2 in equations (3.8)–(3.10), with the forced first column removed. The proof of Question 1 combines a column calculation with the known Pfaffian representation of the sum of minors. [MathOverflow 324744](https://mathoverflow.net/questions/324744/textdeterminant-sum-textdeterminant2) · [Di Francesco, §3.2](https://arxiv.org/pdf/math-ph/0611012#page=14) · [Xin, p. 2](https://arxiv.org/pdf/1106.4870#page=2)

For $0\leq r<n$ and $0\leq u\leq 2n-2$, define

\[
g_r(z)=z^r(1+z)^r,\qquad A_{r,u}=[z^u]g_r(z)=\binom r{u-r}.
\]

For strictly increasing columns $u_0<\cdots<u_{n-1}$, write $A_U$ for the corresponding maximal minor matrix. If $u_r>2r$ for some $r$, its first $r+1$ rows are zero in all columns $r,\ldots,n-1$ and its determinant vanishes. Otherwise $r\leq u_r\leq 2r$, and these column choices correspond bijectively to the partitions inside the staircase by

\[
u_{n-j}=n-j+\lambda_j\qquad (1\leq j\leq n).
\]

Strict increase of the $u_r$ is equivalent to weak decrease of the $\lambda_j$. Reversing both the rows and columns of the original partition matrix yields $A_U$, since $r=n-i$ and $u_{n-j}-r=\lambda_j-j+i$. The two reversals give no net sign. Thus the sum on the right in Question 1 equals $\sum_U\det A_U$, and the sum in Question 2 equals $\sum_U(\det A_U)^2$, both over all maximal column sets.

## Question 2

The Gram matrix has entries

\[
(AA^{\mathsf T})_{r,s}=\operatorname{CT}\big[g_r(z)g_s(z^{-1})\big]
= [z^{2s-r}](1+z)^{r+s}=\binom{r+s}{2s-r}.
\]

These are the terms of the claimed matrix with $i=r+1,j=s+1$. The Cauchy–Binet formula gives its determinant as $\sum_U (\det A_U)^2$.

## Question 1

Let $J_{u,v}=\operatorname{sgn}(v-u)$, $S=AJA^{\mathsf T}$, and let $b$ denote the column with $b_r=2^r$. Use the bilateral coefficient sequence $K(z)=\sum_{t\in\mathbb Z}\operatorname{sgn}(t)z^t$. Multiplication here is only by finite Laurent polynomials, so all constant terms are finite sums. Directly from its coefficients,

\[
(1-z)K(z)=1+z,\qquad S_{r,s}=\operatorname{CT}\big[g_r(z)g_s(z^{-1})K(z)\big].
\]

For $s\geq1$, the difference of successive columns is given by

\[
\begin{aligned}
S_{r,s}-2S_{r,s-1}
&=\operatorname{CT}\left[g_r(z)g_{s-1}(z^{-1})\frac{(1-z)(1+2z)}{z^2}K(z)\right]\\
&=[z^{2s-r}](1+z)^{r+s}(1+2z)\\
&=\binom{r+s+1}{2s-r}+\binom{r+s}{2s-r-1}.
\end{aligned}
\]

The last expression also gives the first column $e_0$ when $s=0$. Since $g_0=1$ and every $g_r$ for $r>0$ is supported on strictly positive powers, the first column of $S$ is $e_0-b$. Let $T$ be upper bidiagonal with diagonal $1$ and superdiagonal $-2$. Then the matrix on the left in Question 1 is

\[
M=ST+be_0^{\mathsf T}=(S+bb^{\mathsf T})T,
\]

where the second equality follows from $b^{\mathsf T}T=e_0^{\mathsf T}$. Therefore $\det M=\det(S+bb^{\mathsf T})$.

For even $n$, the adjugate of $S$ is skew-symmetric since $S^{\mathsf T}=-S$ and $\operatorname{adj}(-S)=(-1)^{n-1}\operatorname{adj}(S)$. The determinant lemma gives $\det(S+bb^{\mathsf T})=\det S+b^{\mathsf T}\operatorname{adj}(S)b=\det S$. For odd $n$, skew symmetry gives $\det S=0$, so the same determinant lemma gives

\[
\det(S+bb^{\mathsf T})=b^{\mathsf T}\operatorname{adj}(S)b=\det\begin{pmatrix}S&b\\ -b^{\mathsf T}&0\end{pmatrix}.
\]

The last equality is the usual bordered determinant expansion and applies to singular $S$ as well. In both cases we now have the determinant of an even skew matrix, equal to its Pfaffian squared.

For an increasing even set $U$, the principal matrix $J_U$ has $1$ above the diagonal and $-1$ below. Its Pfaffian is $1$ by induction, expanding along the first index and using $\sum_{j=2}^{|U|}(-1)^j=1$. For any rectangular $D$ with an even number of rows, the Pfaffian minor-summation formula gives

\[
\operatorname{Pf}(DJD^{\mathsf T})=\sum_{|U|=\#\operatorname{rows} D}\det(D_U)\operatorname{Pf}(J_U)=\sum_U\det(D_U).
\]

The formula follows by taking the top exterior power of $\sum_{u<v}J_{u,v}e_u\wedge e_v$ and applying the exterior power of the linear map $D$. The coefficients on the two sides are the Pfaffians and the determinants of column minors. [Ishikawa–Wakayama, Minor summation formula of Pfaffians](https://doi.org/10.1080/03081089508818403)

For even $n$ use $D=A$. For odd $n$, append a final row and column to $A$, with only a $1$ at their intersection. Enlarge $J$ by appending a final index using the same sign convention. The enlarged $DJD^{\mathsf T}$ is the bordered skew matrix above, since the last column against the original rows has entries $g_r(1)=2^r$. Its nonzero maximal column minors all contain the terminal column, and expanding that column identifies each with an original $\det A_U$. The Pfaffian equals $\sum_U\det A_U$ in both parity cases. Squaring gives Question 1.

## Weighted version

The same argument works with $g_r(z)=z^r(1+wz)^r$ and $b_r=(1+w)^r$. For $H_{r,s}(w)=[z^{2s-r}](1+wz)^r(z+w)^s$, the determinant $\det H(w)$ is the sum of squared maximal minors of the weighted $A$. For $s\geq 1$, set $L_{r,s}(w)=[z^{2s-r}](1+wz)^r(z+w)^{s-1}(1+z)(w+(1+w)z)$, and set $L_{r,0}(w)=w(e_0)_r$. Then $\det L(w)$ is $w$ times the square of the sum of the maximal minors of the weighted rectangular matrix $A$. Indeed, the same signed kernel converts the successive-column difference since $z+w-(1+w)z^2=(1-z)(w+(1+w)z)$. The normalization $L_{r,0}(w)=w(e_0)_r$ introduces the extra factor $w$. These identities hold over $\mathbb Z[w]$ and hence after specialization in any commutative ring.
