# Two lines or three on one smooth cubic

**Theorem.** Let $K$ be a number field with a real place, $B$ a projective $K$-scheme and $W\to B$ a projective morphism. In every sufficiently large ambient dimension there are a smooth cubic hypersurface $X/K$, a fixed rational point $p$ and a closed immersion $b\mapsto m_b$ of $B$ into $X$ with the following properties.

* No mark $m_b$ is on a line through $p$, for $b\in B(K)$.
* The rational junctions $r$ of two lines from $p$ to $m_b$ are in explicit bijection with $W_b(K)$.
* There is always a three-line chain, using the same two intermediate points for all marks.

Thus the line distance from $p$ to $m_b$ is **exactly two or three**, determined by the existence of a rational point of $W_b$. The forward construction of a junction from a witness also works over extensions having no real place, at these same marks.

**Corollary.** Using [Bhargava and Burungale's Diophantine definition of the integers](https://arxiv.org/abs/2611.16130), one can fix a smooth Fano cubic $X/\mathbb Q$, a point $p$ and a **single line** of marks on which distance two from $p$ is computably enumerable complete. The complementary instances have distance three. At every rational mark on the line the distance is two over every completion. One may require weak approximation for $X$.

In particular a uniform algorithm for exact distance fails even on inputs with an explicitly supplied three-line chain, an everywhere local two-line chain, and all individual marked points already incident with rational lines.

## 1. A linear equation and an inequality on a cubic cone

Use the elementary tensor construction of Sections 1 and 2 of *Rational lines on smooth intersections of a quadric and a cubic*. We recall the details since the sign of one inequality is essential here.

Embed $B$ in projective space with coordinates $a_i$ and embed $W$ over $B$ into $B\times\mathbb P^h$. Compose with the Segre and a high Veronese so that the image of $W$ is cut out by quadrics in coordinates $z$. Keep ordered tensor coordinates $z_{i,I}$ where $i$ is the first base index. At a point over $[a']$ these columns are $a'_i d_I$ with some $d_I\ne0$. The assertion about quadrics follows by multiplying the original equations by complementary monomials before taking the Veronese, and using its quadratic defining equations.

Use mark coordinates

$$
 x=(x_0,(x_{ij})_{ij})=\left(\sum_i a_i^2,(a_i a_j)_{ij}\right),
 \qquad g(x)=\sum_{ij}x_{ij}^2-x_0^2.
$$

This is a closed immersion with $g(x)=0$ and $x_0\ne0$ on rational points. Use variables $y=(Y,Z)$ where $Y$ is a symmetric matrix of the size of $z$ and $Z$ belongs to a linear subspace of its tensor square. Choose this subspace by imposing on $Y\otimes Y$ all two-by-two minors of $Y$ and all products of its coordinates with the linear equations on $Y$ induced by the quadrics on $z$. Each such quadratic expression is a linear functional on the tensor square, and $Z$ ranges over their common kernel. With Frobenius and induced tensor norms put

$$
 q(y)=2\|Y\|^2+\|Z\|^2-3(\operatorname{tr}Y)^2,\qquad
 c(y)=\langle Z,Y\otimes Y\rangle-(\operatorname{tr}Y)^3 .
$$

Adjoin one further coordinate $y_*$ by adding $y_*^2$ to $q$ and leaving $c$ unchanged. Let $\ell(x,y)$ be the bilinear expression obtained from

$$
 \sum_{i<j,I}(a_i z_{j,I}-a_j z_{i,I})^2
$$

by replacing products of $a$ coordinates by the corresponding $x_{ij}$ and products of $z$ coordinates by entries of $Y$.

Over an ordered field, **$c(y)=0$ implies $q(y)\ge0$**. Indeed for zero trace this is immediate, with equality only at the zero vector. Otherwise scale to trace one. If $q(y)\le0$ and $A=\|Y\|^2$, then

$$
 1\le\|Z\|^2 A^2\le (3-2A)A^2=1-(A-1)^2(2A+1).
$$

Thus $A=1$, $y_*=0$, $q=0$ and $Z=Y\otimes Y$ by equality in Cauchy–Schwarz. The equations on $Z$ force $Y$ to have rank one, so $Y=zz^{\mathsf T}/(z^{\mathsf T}z)$ for the projective point given by a nonzero column, and $[z]\in W$. The equation $\ell(x,y)=0$ imposes the specified fibre by the displayed sum of squares. Conversely such a witness gives $q=c=\ell=0$. The homogeneous formula

$$
 y=\big((z^{\mathsf T}z)zz^{\mathsf T},(zz^{\mathsf T})\otimes(zz^{\mathsf T}),0\big)
$$

gives the forward implication even over a field extension where $z^{\mathsf T}z$ can vanish. The second component is always nonzero.

## 2. A smooth cubic

Index all $x$ coordinates by $\alpha$ including $0$, and all $y$ coordinates by $\beta$ including $*$. Use additional coordinates $U=(w,v,(u_\alpha)_\alpha,(v_\beta)_\beta,\eta)$ where $w,v$ are single coordinates and $\eta$ is an arbitrary list. Write $U'$ for all coordinates of $U$ except $w$. In the norm of $U$ use the ordinary coordinate sum of squares. In projective coordinates $[s:x:y:U]$ take

$$
\begin{aligned}
 F={}&s^2x_0+s\big(g(x)+\|U\|^2\big)
   +x_0\big(g(x)+q(y)+\ell(x,y)\big)+c(y)\\
 &+\sum_\alpha u_\alpha x_\alpha^2+\sum_\beta v_\beta y_\beta^2
   +w^2v+P(U'),
\end{aligned}
$$

where $P$ is a general cubic. Set $p=[1:0:0:0]$, and $m_b=[0:x(b):0:0]$ with $x(b)$ as above. Both lie on $X=V(F)$.

On $U'=0$ with $w\ne0$ the derivative in $v$ equals $w^2$. On $U=0$ the derivatives in $u_\alpha,v_\beta$ are $x_\alpha^2,y_\beta^2$, leaving only $p$ to check. At $p$ the derivative in $x_0$ is one. Off $U'=0$ the cubics in $U'$ have no common zero. Apply characteristic-zero Bertini to the linear system generated by the unperturbed expression and these cubics, and intersect the smoothness open with the chart where the coefficient of the unperturbed expression is one. Thus a general $P$ gives geometric smoothness. One can find a choice over $K$ by enumeration and the projective Jacobian test.

## 3. Exact junctions and a three-line chain

The tangent hyperplane at $p$ is $x_0=0$, excluding the rational marks. On this hyperplane the equation has coefficient of $s$ equal to

$$
 \sum_{ij} x_{ij}^2+\|U\|^2.
$$

It must vanish on a line through $p$. Therefore every rational point of such a line other than $p$ has the form

$$
 r=[s:0:y:0],\qquad y\ne0,\qquad c(y)=0.
$$

Conversely each such point is on a line through $p$. Normalize the mark to $x_0=1$. Upon substituting $\lambda m_b+\mu r$ in $F$, the only surviving terms are

$$
 \lambda^2\mu\,\ell(x(b),y)+\lambda\mu^2\big(s^2+q(y)\big).
$$

The sign established in Section 1 forces $s=0$ and $q(y)=0$. Thus the common junctions are precisely the projective solutions of $q=c=\ell=0$, as claimed. For the forward map over any extension set $s=0$ in the homogeneous witness construction.

Let $e_*$ be the point with only $y_*$ nonzero and $e_w$ the point with only $w$ nonzero. Direct substitution shows that

$$
 p\ \longrightarrow\ e_*\ \longrightarrow\ e_w\ \longrightarrow\ m_b
$$

is a chain of lines independently of $b$. This proves the theorem.

## 4. A single line of marks

When the base is $\mathbb P^1$, keep the witness construction but use the original two coordinates $x=(x_0,x_1)$ for the base. The expression from Section 1 now gives a form $L(x,y)$ of bidegree $(2,1)$, by replacing only products of $z$ coordinates by entries of $Y$ and retaining $a=x$.

Use new normal coordinates $U=(u_0,u_1,(v_\beta)_\beta,\eta)$ and take

$$
 F=s^2x_0+s(x_1^2+\|U\|^2)+x_0 q(y)+L(x,y)+c(y)
    +u_0x_0^2+u_1x_1^2+\sum_\beta v_\beta y_\beta^2+P(U).
$$

The same derivative and Bertini argument gives smoothness for general $P$. The entire line $m_x=[0:x:0:0]$ belongs to the cubic. From $p$ the same analysis gives $r=[s:0:y:0]$, $y\ne0$, $c(y)=0$. The two mixed conditions for the second line are now

$$
 s x_1^2+L(x,y)=0,\qquad x_0(s^2+q(y))=0 .
$$

For every finite parameter $x=[1:b]$ the second condition forces $s=0$ and $q(y)=0$, after which the first imposes precisely the desired fibre. At infinity, $e_*$ is always a junction, because $c(e_*)=L(x,e_*)=0$. No line from $p$ reaches the infinity mark itself, by the nonzero term $s x_1^2$ on their span. Thus the fixed first two lines through $e_*$ to the infinity mark, followed by the marked line, supply a three-line chain for every finite input.

## 5. Application to a computably enumerable complete set

By Davis–Putnam–Robinson–Matiyasevich and the stated Diophantine input one can realize any given computably enumerable complete set as the projection of the rational points of an affine variety. Compactify over the parameter line and apply [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782) to the original affine open. This gives a projective family over $\mathbb P^1$ with exactly the prescribed soluble fibres on nonnegative integral parameters.

Adjoin to that family the disjoint product of $\mathbb P^1$ with the finite root scheme of

$$
 (T^2-13)(T^2-17)(T^2-221).
$$

There are no rational roots, but there is a root over every completion. At odd primes away from $13,17$ use the quadratic character, at $13$ use $17$, at $17$ use $13$, at $2$ use $17\equiv1\bmod8$, and at the real place use positivity. Section 4 for this family gives a line of marks and the required global answers. Local junctions follow from the homogeneous witness formula at finite parameters and the explicit junction at infinity. No local one-line connection exists by the same restrictions of the cubic to the joining lines. Enumeration of rational line pairs gives the upper complexity bound. In high ambient dimension the smooth cubic is Fano and satisfies weak approximation by [Frei and Madritsch, Theorem 1.4](https://arxiv.org/pdf/1412.6419#page=4).
