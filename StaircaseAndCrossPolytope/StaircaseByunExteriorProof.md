# An exterior-algebra proof of Byun’s identity and the staircase determinant formulas

Byun’s maximal-minor identity expresses the square of a sum of determinants as one determinant. The proof below uses two ordered exterior products and a linear change of generators. We use it to answer Question 1 of Tewodros Amdeberhan’s staircase determinant problem. The Gram version gives the published identity in Question 2, whose full statement is also proved in the accompanying Lean file. The exterior argument and Question 1 are informal proofs. [Byun, Theorem 2.4](https://arxiv.org/html/2508.12135v1#S2.Thmthm4) · [MathOverflow 324744](https://mathoverflow.net/questions/324744/textdeterminant-sum-textdeterminant2) · [Di Francesco, §3.2](https://arxiv.org/pdf/math-ph/0611012#page=14)

## Byun’s identity

Let $A$ be an $n\times m$ matrix over a commutative ring, and let $P(A)=\sum_I\det A_I$, where $I$ ranges over all $n$-element column sets and the selected columns are taken in increasing order. Set $J_{ij}=\operatorname{sgn}(j-i)$, and write $\mathbf1$ for the all-ones column of length $m$. The identity is

\[
P(A)^2=\det\bigl(A(J+\mathbf1\mathbf1^{\mathsf T})A^{\mathsf T}\bigr).
\]

Since both sides are integer polynomials in the entries, it is enough to prove their equality in the polynomial ring over $\mathbb Q$ in independent matrix entries. Put $S=AJA^{\mathsf T}$ and $b=A\mathbf1$. Write $a_j$ for column $j$ of $A$ and, in exterior variables $\theta_1,\ldots,\theta_n,\eta_1,\ldots,\eta_n$, write $\ell_j(t)=a_j^{\mathsf T}t$ for $t=\theta$ or $\eta$. Consider the product

\[
F(\theta,\eta)=\left(\prod_{j=1}^{m}(1+\ell_j(\theta))\right)
                 \left(\prod_{j=m}^{1}(1+\ell_j(\eta))\right),
\]

where the second product runs in decreasing order. The full $\theta$ coefficient of the first product is $P(A)$, because the coefficient of $\theta_1\cdots\theta_n$ in an ordered product of the selected $n$ linear forms is the corresponding determinant. Reversing the $n$ chosen forms in the second product gives sign $(-1)^{n(n-1)/2}$. The full top coefficient of $F$, in the order all $\theta$ then all $\eta$, is therefore $(-1)^{n(n-1)/2}P(A)^2$.

For degree-one exterior elements $t_1,\ldots,t_m$, one has

\[
\prod_{j=1}^{m}(1+t_j)
=\exp\Bigl(\sum_{i<j}t_it_j\Bigr)\Bigl(1+\sum_j t_j\Bigr).
\]

Here the exponential is a finite series on positive-degree elements. To prove the formula, append the last element $t$ and put $L=\sum_{j<m}t_j$. Then $(1+L)(1+t)=(1+L+t)(1+Lt)$ since $L^2=t^2=(L+t)Lt=0$. Also $(Lt)^2=0$, so $1+Lt=\exp(Lt)$, and even-degree elements commute. This proves the formula by induction. Reversing the factor order negates the quadratic term in the exponent.

Make the substitution $\theta=x+y$ and $\eta=x-y$. Its block matrix has determinant $(-2)^n$, so the coefficient of $x_1\cdots x_ny_1\cdots y_n$ after substitution is

\[
(-2)^n(-1)^{n(n-1)/2}P(A)^2.
\]

For a second computation of that coefficient, write $u_j=a_j^{\mathsf T}x$, $v_j=a_j^{\mathsf T}y$, $U=\sum_j u_j$, and $V=\sum_j v_j$. The difference of the two quadratic exponents becomes

\[
2\sum_{i<j}(u_iv_j-u_jv_i)=2x^{\mathsf T}Sy.
\]

The remaining linear factors multiply to $(1+U+V)(1+U-V)=1+2U-2UV$. The odd term $2U$ cannot contribute to degree $2n$ when multiplied by the even-degree exponential. Also $1-2UV=\exp(-2UV)$. Thus the top coefficient is the top coefficient of $\exp\bigl(2x^{\mathsf T}(S-bb^{\mathsf T})y\bigr)$.

For any $n\times n$ matrix $M$, the coefficient of $x_1\cdots x_ny_1\cdots y_n$ in $\exp(x^{\mathsf T}My)$ is $(-1)^{n(n-1)/2}\det M$. Indeed only the degree-$2n$ power contributes. Each top-degree summand selects every $x_i$ and every $y_j$ exactly once. The $n!$ reorderings of its commuting degree-two factors cancel the factorial. Moving all $y$ factors to the right contributes $(-1)^{n(n-1)/2}$, and sorting those factors gives the permutation signs in the determinant.

Equating the two coefficients yields $\det(S-bb^{\mathsf T})=(-1)^nP(A)^2$. Since $S-bb^{\mathsf T}=-(S+bb^{\mathsf T})^{\mathsf T}$, this is the desired formula. Equality in the polynomial ring over $\mathbb Q$ gives equality of the integer polynomials, so specialization gives the formula over any commutative ring.

## Both staircase identities

For nonnegative $a$, take $\binom{a}{b}=0$ outside $0\leq b\leq a$. Fix $n\geq1$, and let $\lambda$ vary over partitions inside $(n-1,n-2,\ldots,0)$. Set

\[
h_\lambda=\det\!\left[\binom{n-i}{\lambda_j-j+i}\right]_{i,j=1}^{n},
\qquad g_r(z)=z^r(1+z)^r,
\qquad A_{r,u}=[z^u]g_r(z)
\]

for $0\leq r<n$ and $0\leq u\leq 2n-2$. An increasing column choice $u_0<\cdots<u_{n-1}$ has zero determinant if some $u_r>2r$. Indeed rows $0,\ldots,r$ then have support in just the first $r$ selected columns. The other choices satisfy $r\leq u_r\leq2r$ and correspond to staircase partitions by $u_{n-j}=n-j+\lambda_j$. Reversing both indices of the matrix for $h_\lambda$ gives the corresponding minor of $A$. The two reversal signs cancel. Thus $P(A)=\sum_\lambda h_\lambda$, and the sum of squared maximal minors of $A$ is $\sum_\lambda h_\lambda^2$.

For Question 2,

\[
(AA^{\mathsf T})_{r,s}=\operatorname{CT}[g_r(z)g_s(z^{-1})]=\binom{r+s}{2s-r}.
\]

Cauchy–Binet yields $\det[\binom{i+j-2}{2j-i-1}]_{i,j=1}^n=\sum_\lambda h_\lambda^2$.

For Question 1, put $b_r=g_r(1)=2^r$ and $S=AJA^{\mathsf T}$ as above. Let $K(z)$ have coefficient $\operatorname{sgn}(t)$ at degree $t\in\mathbb Z$. Multiplication by Laurent polynomials and extraction of individual coefficients involve finite sums. We have $(1-z)K(z)=1+z$ and

\[
S_{r,s}=\operatorname{CT}[g_r(z)g_s(z^{-1})K(z)].
\]

For $s\geq1$, subtract twice the preceding column. Since $(1+z)/z^2-2=(1-z)(1+2z)/z^2$, the result is

\[
S_{r,s}-2S_{r,s-1}=[z^{2s-r}](1+z)^{r+s}(1+2z)
=\binom{r+s+1}{2s-r}+\binom{r+s}{2s-r-1}.
\]

The staircase matrix in Question 1 has first column $e_0$. The first column of $S$ is $e_0-b$ because only $g_0$ has a constant term. Let $T$ have diagonal $1$, first superdiagonal $-2$, and all other entries zero. Then $b^{\mathsf T}T=e_0^{\mathsf T}$, so the matrix in Question 1 is $(S+bb^{\mathsf T})T$. Since $\det T=1$, Byun’s identity in the form proved above gives

\[
\det\!\left[\binom{i+j-1}{2j-i-1}+\binom{i+j-2}{2j-i-2}\right]_{i,j=1}^n
=\left(\sum_\lambda h_\lambda\right)^2.
\]
