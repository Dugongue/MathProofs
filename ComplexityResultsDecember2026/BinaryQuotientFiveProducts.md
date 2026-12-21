# Exact five-product algorithm for a binary quotient algebra

**Status:** Informal, directly checkable proof, for review. No novelty claim.

Let $A=\mathbb F_2[x]/(x^4+x^2)=\mathbb F_2[x]/(x^2(x+1)^2)$. Consider the bilinear map
\[
T : \mathbb F_2^2\times A\to A,
\qquad ((a,b),c)\mapsto (a+bx)c.
\]
The first factor is restricted to linear polynomials. Its tensor rank over $\mathbb F_2$ is **exactly 5**.

Write $c=c_0+c_1x+c_2x^2+c_3x^3$, and compute five scalar products:
\[
\begin{aligned}
p_0&=a c_0,\\
p_1&=a(c_2+c_3),\\
p_2&=b(c_1+c_2+c_3),\\
p_3&=(a+b)c_2,\\
p_4&=(a+b)(c_0+c_1+c_3).
\end{aligned}
\]
Then the output coefficients $d_i$ of $(a+bx)c\pmod{x^4+x^2}$ are
\[
d_0=p_0,\qquad
d_1=p_0+p_1+p_2+p_3+p_4,\qquad
d_2=p_2+p_3,\qquad
d_3=p_1+p_3.
\]
Direct expansion gives $(d_0,d_1,d_2,d_3)=(ac_0,\ ac_1+bc_0,\ ac_2+b(c_1+c_3),\ ac_3+bc_2)$, exactly the required product since $x^4=x^2$ in $A$.

For the lower bound, flatten along the four output coordinates. The four-dimensional slice space $H\subset\mathbb F_2^2\otimes A^*$ consists of pairs $(\lambda,\lambda\circ M_x)$, with $M_x$ multiplication by $x$. There are three projective row directions over $\mathbb F_2$. A nonzero rank-one slice is an eigenfunctional of $M_x$ with eigenvalue $0$ or $1$; each eigenspace is one-dimensional because $A$ is cyclic, and both occur because $f(0)=f(1)=0$. Thus the sum of the dimensions of the three row-direction intersections with $H$ is 2. If $S$ is a span of rank-one matrices containing $H$ and $h=\dim S$, then each row-direction intersection $S\cap P_\ell$ has dimension at most $h-4+\dim(H\cap P_\ell)$. Since $S$ is the sum of these intersections, $h\le3(h-4)+2$, hence $h\ge5$. A four-product algorithm is therefore impossible, and the five products above are optimal.

This example lies in the one-bit interval of the general quotient-algebra rank bound. The proof is self-contained and has not been formalized in Lean. Classical finite-field polynomial-multiplication context: Kaminski and Bshouty, *Polynomial multiplication over finite fields*, FOCS 1987, DOI [10.1109/SFCS.1987.41](https://doi.org/10.1109/SFCS.1987.41).
