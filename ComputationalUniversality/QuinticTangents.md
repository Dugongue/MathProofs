# A five-variable quintic for the small tangent space condition

**Theorem.** In five variables a general quintic satisfies the Iarrobino–Kanev small tangent space condition over every algebraically closed field of characteristic different from two.

The variables are indexed by $\mathbb Z/5$. All subscripts in this indexing set are reduced modulo five, regardless of field characteristic. We view a quintic as a functional on degree-five monomials by contraction. Work first over the rational function field with parameter $t$, extended to contain the fourth roots of unity. Give value one to all monomials of the form
$$
 x_u x_{u+i}^2 x_{u-i}^2 \qquad(i\ne0)
$$
and value $1+1/t$ to the product of all five variables. Give zero to everything else. Denote this functional by $F$.

Write $K$ for the kernel of the contraction from cubics to the dual of quadrics. We prove $\dim S_6/K^2=5$. By [the star configuration argument, §5](StarTangents.md), for general forms the first contractions of a functional in the next degree cannot all be translations unless that functional is zero. The proof there applies in dimension five as well. Thus full middle rank, the degree-six rank and independence of translations suffice, by intersecting nonempty open sets. The use of a parameter to give a nonzero minor proves nonemptiness over the original algebraically closed field too.

## 1. Kernel and grades

Assign weight $i$ to $x_i$, additively modulo five. The support of $F$ has weight zero, so the kernel and its square are graded by weight. Translation of the indices by $u$ preserves $F$ and shifts weight in degree $j$ by $ju$. Thus it suffices to handle weight zero both for the middle contraction and for its squared kernel in degree six.

Write $x=x_0$. At weight zero the cubics are $x^3$, the two distinct $x x_i x_{-i}$ and the four $x_i^2x_{-2i}$. Put
$$
 Y_i=x_i^2 x_{-2i}-t x x_i x_{-i}\qquad(i\ne0).
$$
The weight-zero quadrics are $x^2,x_1x_{-1},x_2x_{-2}$. The two cubics $x x_i x_{-i}$ have contraction coordinates $(0,1,1+1/t)$ and $(0,1+1/t,1)$. Each $Y_i$ gives $(1,-t,-t)$. Hence the middle map is onto. Its weight-zero kernel is spanned by $x^3$ and the differences of the $Y_i$. All other kernels are index translates.

Take a functional on weight-zero sextics annihilating products of kernel cubics. We bound its dimension by writing the value of each monomial under this functional with a capital letter. For $i\ne0$ put
$$
 a=x_i,\quad b=x_{2i},\quad c=x_{-i},\quad d=x_{-2i}.
$$
For a subscript $i$, multiplication of the index by two rotates $(a,b,c,d)$ to $(b,c,d,a)$. These are all the weight-zero sextic types, grouped by their orbit lengths.
$$
\begin{array}{c|cccc}
1 & E=x^6 & F_*=x^2abcd\\
2 & A_i=x^4ac & B_i=x^2a^2c^2 & C_i=a^3c^3 & D_i=a^2c^2bd\\
4 & G_i=a^5x & H_i=a^4d^2 & I_i=a^4bc & J_i=x^3a^2d\\
4 & K_i=x^2a^3b & L_i=a^3b^2d & M_i=xa^3cd & N_i=xa^2b^2c
\end{array}
$$
These monomials are distinct within the indicated orbit lengths and number $2+8+32=42=\dim S_6/5$.

The products of pure cubes give $E=C_i=0$. Products $x^3(Y_i-Y_j)$ give $J_i=Z+t A_i$ with $Z$ independent of $i$. For the translate of the four $Y$'s centered at $i$, in the order of steps $i,-i,2i,-2i$, write
$$
 P=(b^2c-tabx,\ x^2d-tabx,\ d^2b-tacd,\ c^2x-tacd).
$$
Let $\bar P$ be the translate centered at $-i$ obtained by interchanging $a,c$ and $b,d$. The four values of $a^3\bar P$ must coincide, giving
$$
 K_i=H_i,\qquad G_i=L_i=H_i+t(I_i-M_i).
 \tag{1}
$$

## 2. Two additive matrices

The matrices of values $Y_iY_j$ and $P_u\bar P_v$ must each have entries of the form row constant plus column constant. Indeed differences times differences annihilate the functional. Equivalently all alternating rectangle sums are zero. We exploit the rotation of order four, which preserves the equations. Since the characteristic is different from two, we can work separately in the four eigenspaces. Use $\lambda^4=1$ and write each value at index $2i$ as $\lambda$ times its value at $i$. From now on take $i=1$ and drop subscripts on capital letters. In particular $A,B,D$ vanish if $\lambda^2=-1$, and $F_*,Z$ vanish unless $\lambda=1$.

For the first matrix the diagonal, opposite and next entries in row $i$ are respectively
$$
 H-2tM+t^2B,\qquad D-t(1+\lambda^2)M+t^2B,\qquad
 L-t(1+\lambda^{-1})N+t^2F_* .
 \tag{2}
$$
In a symmetric additive matrix twice an entry is the sum of its two diagonal entries. The second matrix $R$ has $R_{vu}=\lambda^2 R_{uv}$. For transparency here is the full upper triangle obtained by multiplying the displayed four cubics against their opposite translates and using (1).
$$
\begin{array}{c|l}
11&\lambda D-t(\lambda+\lambda^{-1})N+t^2F_*\\
12&\lambda H-t\lambda N-t\lambda J+t^2F_*\\
13&\lambda I-t\lambda L-t\lambda M+t^2N\\
14&(1+t^2)N-t\lambda L-tH\\
22&\lambda A-t(\lambda+\lambda^{-1})J+t^2F_*\\
23&\lambda B-tF_*-t\lambda M+t^2N\\
24&J-tF_*-tH+t^2N\\
33&-2t\lambda D+t^2D\\
34&\lambda^{-1}N-t\lambda D-tM+t^2D\\
44&B-t(1+\lambda^2)M+t^2D
\end{array}
\tag{3}
$$
For example $P_1\bar P_3=b^4cd-tab^3c^2-tab^3dx+t^2a^2b^2cx$ gives the third row of the table.

## 3. Solving the four systems

**Odd rotation characters.** Suppose $\lambda^2=-1$. Then $A=B=D=J=F_*=0$. The second matrix is skew-symmetric, so $R_{uv}=R_{u4}-R_{v4}$. The three comparisons for $12,13,23$ give
$$
 \lambda H+t\lambda L=(1+t\lambda)N,\qquad
 \lambda I-t(1+\lambda)M+tH=(1+\lambda)N,\qquad
 tH-t(1+\lambda)M=\lambda N .
$$
Consequently $N=\lambda I$. The next-entry comparison of (2) gives
$$
 H=t(\lambda-1)(I-M),\qquad L=t\lambda(I-M).
$$
Writing $V=I-M$, the first and last equations become
$$
 (t(\lambda-1)+t^2\lambda)V=(1+t\lambda)I,\qquad
 (t(1+\lambda)+t^2(\lambda-1))V+(1-t(1+\lambda))I=0 .
$$
The determinant in $V,I$ has linear term $2\lambda t\ne0$. Everything vanishes.

**Even rotation characters.** Now $\lambda=\pm1$. The opposite-entry comparison in (2) gives $D=H$. From $R_{11}-2R_{12}+R_{22}=R_{33}-2R_{34}+R_{44}=0$ we obtain
$$
 A=H,\qquad B=2\lambda N .
$$
Use the four remaining comparisons
$$
 R_{13}-R_{14}=R_{23}-R_{24},\quad
 R_{13}-R_{23}=R_{11}-R_{12},\quad
 R_{13}-R_{14}=R_{33}-R_{34},\quad
 R_{11}+R_{33}=2R_{13}.
$$
In this order they give
$$
\begin{aligned}
 &\lambda I-3N+J=0,\\
 &I-tL-B+tF_*+tN-tJ=0,\\
 &\lambda I+(\lambda-1)N+t(1+\lambda)(H-M)=0,\\
 &(\lambda+t^2-2t\lambda)H-2t\lambda N+t^2F_*
      -2\lambda I+2t\lambda L+2t\lambda M-2t^2N=0 .
\end{aligned}
\tag{4}
$$

If $\lambda=-1$, then $J=tH$, $F_*=0$ and (2) gives $L=0$. By (4) we have $I=-2N$, $N=tH$, $M=I+H/t$. The last row becomes
$$
 (-3-2t+7t^2-2t^3)H=0.
$$
This polynomial is nonzero in every odd characteristic. Hence this eigenspace is zero.

If $\lambda=1$, then (2) gives $tF_*=2(1+t)N-I-M$. Substituting in (4) gives
$$
 J=3N-I,\qquad M=t(I-L),\qquad H=M-I/(2t),\qquad
 (1-t)^2H-(2-t)I+(t-2)M=0.
$$
Using $L=H+t(I-M)$ gives
$$
 (1+t-t^2)M=(1/2+t-t^2)I.
$$
Eliminating $M,H$ from the last comparisons yields
$$
 (2t^3-t^2-3t-1)I=0 .
$$
Thus $I=M=H=L=0$. Only $N$ is free, so the weight-zero annihilator has dimension at most one.

Finally the translation $D_{\xi}F$ in the $x$ direction is nonzero there, since it has value one on $N_1=xa^2b^2c$. The index translations give one in each weight space. This proves independence and dimension five, finishing the proof. $\square$

