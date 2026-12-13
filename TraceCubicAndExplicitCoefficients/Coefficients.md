# Integral coefficients for the two-line construction on smooth cubics

Both cubics in *Two lines or three on one smooth cubic* can be given without any generic choices. The following specialization gives good reduction at five over $\mathbb Q$, or at a chosen place over five in the number-field version.

Keep the term $s^2x_0$ with coefficient one and all terms $u_\alpha x_\alpha^2$ and $v_\beta y_\beta^2$ with coefficient one. In the first construction keep $w^2v$ as well. For $P$ take the sum of the cubes of its arguments, including the padding coordinates. Thus in the first construction the variable $w$ is excluded from this sum.

Multiply **all remaining terms together** by $5M$, where $M$ is a positive integer clearing their denominators. In particular the single-line formula becomes

$$
\begin{aligned}
 F={}&s^2x_0+u_0x_0^2+u_1x_1^2+\sum_\beta v_\beta y_\beta^2+\sum_i U_i^3\\
 &+5M\big(s(x_1^2+\|U\|^2)+x_0q(y)+L(x,y)+c(y)\big).
\end{aligned}
$$

All conclusions about the lines and junctions persist. The tangent hyperplane at $p$ is unchanged, and the nonnegative coefficient restricting the first line is merely multiplied by $5M$. The mixed coefficient on the second line involving $s^2+q(y)$ now uses $s^2+5M q(y)$ instead. The other mixed coefficient is multiplied by $5M$. Since $5M$ is positive, the same proof forces $s=0$ and $q(y)=0$ for the indicated marks. The three-line chains remain valid by substitution.

Over an algebraic closure of the residue field the equation is a sum in disjoint blocks of

$$
 s^2x_0+u_0x_0^2+u_0^3,\qquad
 v a^2+v^3,\qquad
 z^3.
$$

The first block has derivatives $2sx_0,\ s^2+2u_0x_0,\ x_0^2+3u_0^2$. If $x_0=0$, they force $s=u_0=0$. If $x_0\ne0$, they first force $s=u_0=0$ and then contradict $x_0\ne0$. The other blocks likewise have no nonzero critical vector since the characteristic is five. Thus the projective hypersurface is geometrically smooth in this reduction and therefore in characteristic zero.
