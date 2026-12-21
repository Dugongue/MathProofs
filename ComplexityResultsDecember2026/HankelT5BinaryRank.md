# Exact rank six for binary linear-by-cubic polynomial multiplication

**Status:** Informal, for review. The upper bound is an explicit six-term tensor decomposition; the lower bound is the rank-one slice-locus argument. No novelty claim is made.

Let $T_5\in\mathbb F_2^5\otimes\mathbb F_2^2\otimes\mathbb F_2^4$ encode multiplication of a linear polynomial by a cubic, reporting all five coefficients. With output basis $a_0,\ldots,a_4$, first-input basis $e_0,e_1$, and second-input basis $f_0,\ldots,f_3$, its five first-mode slices are
\[
H_0=e_0f_0,\quad
H_1=e_0f_1+e_1f_0,\quad
H_2=e_0f_2+e_1f_1,\quad
H_3=e_0f_3+e_1f_2,\quad
H_4=e_1f_3,
\]
where $e_if_j$ denotes $e_i\otimes f_j$.

**Theorem.** $\operatorname{rank}_{\mathbb F_2}(T_5)=6$.

**Upper-bound certificate.** The following six rank-one matrices satisfy the displayed identities:
\[
\begin{array}{lll}
R_0=e_0f_0,&R_1=e_0f_2,&R_2=e_1f_1,\\
R_3=(e_0+e_1)(f_0+f_1),&R_4=e_1f_3,&R_5=(e_0+e_1)(f_2+f_3).
\end{array}
\]
Direct expansion over $\mathbb F_2$ gives
\[
H_0=R_0,\quad H_1=R_0+R_2+R_3,\quad H_2=R_1+R_2,
\quad H_3=R_1+R_4+R_5,\quad H_4=R_4.
\]
Therefore
\[
\begin{aligned}
T_5={}&(a_0+a_1)\otimes e_0\otimes f_0
 +(a_2+a_3)\otimes e_0\otimes f_2
 +(a_1+a_2)\otimes e_1\otimes f_1\\
&+a_1\otimes(e_0+e_1)\otimes(f_0+f_1)
 +(a_3+a_4)\otimes e_1\otimes f_3
 +a_3\otimes(e_0+e_1)\otimes(f_2+f_3).
\end{aligned}
\]
This proves rank at most six.

**Lower bound.** The first flattening has rank five. If $T_5$ had rank five, its five rank-one $2\times4$ matrix factors would have to be linearly independent and span the five-dimensional Hankel slice space $H=\operatorname{span}(H_0,\ldots,H_4)$. But a nonzero matrix in $H$ has rank one exactly when its coefficient vector is a point of the degree-four rational normal curve $[u^4:u^3v:u^2v^2:uv^3:v^4]$. Over $\mathbb F_2$ this curve has only three projective points. Hence $H$ contains only three rank-one directions and cannot have a rank-one basis of five matrices. Thus rank is at least six. Combined with the certificate, rank is exactly six. ∎

**Reproducibility.** Each $H_i=\sum_j c_{ij}R_j$ identity is a comparison of eight binary matrix entries. The six coefficient masks, written as ordinary binary strings with the least significant bit representing $R_0$ and the most significant bit $R_5$, are $000001,001101,000110,110010,010000$ for $H_0,\ldots,H_4$, respectively. A direct exhaustive search of the 45 nonzero rank-one $2\times4$ matrices also finds the six displayed matrices in a six-dimensional extension of $H$; the explicit expansion is the proof certificate and does not depend on that search.

**Context.** The finite-field polynomial-multiplication and Hankel-tensor literature includes [Kamiński and Bshouty](https://doi.org/10.1109/SFCS.1987.41). The result concerns this small unbalanced instance; no claim is made about general polynomial multiplication or the next rank boundary.
