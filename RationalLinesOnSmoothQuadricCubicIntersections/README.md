# Rational lines on smooth intersections of a quadric and a cubic

**Theorem.** Let $K$ be a number field with a real place, $B$ a projective $K$-scheme and $W\to B$ a projective morphism. For every sufficiently large $N$ one can find a smooth complete intersection $X$ of type $(2,3)$ in $\mathbb P^N_K$ and an embedding $p:B\hookrightarrow X$ such that

$$
 W_b(K)\ \longleftrightarrow\
 \{K\text{-lines in }X\text{ through }p(b)\}
$$

is an explicit bijection for every $b\in B(K)$. Both defining hypersurfaces are themselves smooth. The construction works over every ordered extension. By adjunction the Fano index in high dimension is $N-4$.

Two ingredients are useful separately. One nonsingular Lorentz quadric and one cubic can encode the rational points of any projective scheme. A single moving hyperplane can then select the fibres of an arbitrary projective family. These intermediate intersections can be singular. Adding normal coordinates and realizing their rational points as directions of lines gives the smooth complete intersection in the theorem.

## 1. An exact equality in the Cauchy–Schwarz inequality

First embed $W$ in $\mathbb P^{m-1}$ with homogeneous coordinates $z$ so that its points are cut out by quadrics. Such an embedding is obtained by a Veronese of high degree. The Veronese image is cut out by quadrics, and the old equations, multiplied by monomials of complementary degree, become linear equations. Multiplying these by all coordinates gives quadrics.

Use a symmetric $m\times m$ matrix $Y$ as a vector in the space $V$ of symmetric matrices with its Frobenius inner product. Write $t=\operatorname{tr}Y$. Choose quadratic forms $R_j(Y)$ whose common projective zero set consists of the matrices $[zz^{\mathsf T}]$ for $[z]\in W$. Take all two-by-two minors and all products of a coordinate of $Y$ with the linear equations on $Y$ induced by the quadrics on $z$. Over any field of characteristic zero a nonzero symmetric matrix of rank one is a scalar multiple of $zz^{\mathsf T}$ for a vector over that field, as is seen by taking any nonzero column.

Each $R_j$ is a linear functional on $Y\otimes Y$. Let $L\subset V\otimes V$ be the common kernel of these functionals, with the induced tensor inner product. Use variables $y=(Y,Z)$ in $V\oplus L$ and put

$$
 q(y)=2\|Y\|^2+\|Z\|^2-3t^2,\qquad
 c(y)=\langle Z,Y\otimes Y\rangle-t^3.
$$

The quadratic form is nonsingular of signature $(\dim(V\oplus L)-1,1)$. Indeed the identity matrix spans its negative direction, with coefficient $2-3m$ relative to the Frobenius form.

At an ordered-field projective zero of $q,c$, the trace is nonzero, so normalize to $t=1$. For $A=\|Y\|^2$ we have

$$
 1=\langle Z,Y\otimes Y\rangle^2\le (3-2A)A^2
   =1-(A-1)^2(2A+1).
$$

Thus $A=1$ and $\|Z-Y\otimes Y\|^2=0$. Consequently $Z=Y\otimes Y$ and all the $R_j(Y)$ vanish. Conversely

$$
 Y=zz^{\mathsf T}/(z^{\mathsf T}z),\qquad Z=Y\otimes Y
$$

works for every $[z]\in W(K)$. This proves the bijection without extracting square roots. If desired, one may add arbitrarily many coordinates occurring only as positive squares in $q$. The same inequality forces them all to vanish.

## 2. A single linear equation for the fibre

Embed $B$ into a projective space with coordinates $a=(a_1,\ldots,a_n)$ and embed $W$ over $B$ into $B\times\mathbb P^h$. In Section 1 use a Segre embedding of this product followed by a degree-$e$ Veronese, $e\ge1$. Keep ordered tensor coordinates $z_{i,I}$, where $i$ is the first base index and $I$ collects every remaining index. Repetitions are harmless because their equality is imposed by linear equations. At a point with base coordinates $a'$ these columns have the form $z_{i,I}=a_i' d_I$ with some $d_I\ne0$.

Mark the base by

$$
 x=(x_0,(x_{ij})_{i,j})=\left(\sum_i a_i^2,(a_i a_j)_{i,j}\right).
$$

This closed immersion lies on $g(x)=\sum_{i,j}x_{ij}^2-x_0^2=0$. Every rational mark has $x_0\ne0$. The expression

$$
 \sum_{i<j,I}(a_i z_{j,I}-a_j z_{i,I})^2
$$

is bilinear in $x$ and $Y=zz^{\mathsf T}$. Denote this bilinear form by $\ell(x,y)$, ignoring $Z$. At the rational points of Section 1 the equation $\ell(x,y)=0$ says exactly $[a']=[a]$. Thus a fixed pair $q,c$ and one moving linear equation give exactly the prescribed fibres.

## 3. A smooth complete intersection

Index all $x$ coordinates by $i$, including $0$, and all $y$ coordinates by $j$. Use new coordinates $U=(u_i,v_j,r_i,w_j,\eta)$ with $\eta$ a list of arbitrary length. Write $|U|^2$ for the sum of coordinate squares. Define

$$
\begin{aligned}
 Q={}&q(y)+\ell(x,y)+\sum_i r_i x_i+\sum_j w_j y_j
       +\sum_i u_i^2+\sum_jv_j^2+|\eta|^2,\\
 F={}&x_0g(x)+\sum_i u_i x_i^2+\sum_j v_j y_j^2
        + 3 x_0 |U|^2+c(y)+P(U),
\end{aligned}
$$

where $P$ is a general cubic in $U$ alone. Mark $B$ by $x$ as above with $y=U=0$. These points satisfy both equations.

The quadric is smooth. Its partials in $r,w,u,v,\eta$ force $x,y,u,v,\eta$ to vanish at a singular vector, after which its other partials force $r=w=0$. At $U=0$ the derivatives of $F$ in $u_i,v_j$ are $x_i^2,y_j^2$, with at least one nonzero. The corresponding derivatives of $Q$ vanish. Thus $F$ is smooth there along its zero set and cuts $Q$ transversely there. Away from $U=0$ the cubics in $U$ have no common zero. Apply characteristic-zero Bertini on the ambient space and on $V(Q)$ to the linear system spanned by the unperturbed cubic and the cubics in $U$. Intersect the two resulting opens with the chart where the coefficient of the unperturbed cubic is one. This gives a nonempty open set of $P$ over the infinite field $K$. Both $V(F)$ and $X=V(Q,F)$ are geometrically smooth.

Normalize a rational mark $\xi$ to $\xi_0=1$. Then $\sum_{i\ne0}\xi_i^2=1$. A line in this chart has

$$
 x=\xi+\tau b,\qquad b_0=0,\qquad y=\tau d,\qquad U=\tau h .
$$

The coefficient of order two in $F$ is

$$
 \sum_{i\ne0} b_i^2+2\sum_{i\ne0} h_{u_i}\xi_i b_i+3|h|^2
 =
 \sum_{i\ne0}(b_i+\xi_i h_{u_i})^2
   +3|h|^2-\sum_{i\ne0}\xi_i^2 h_{u_i}^2 .
$$

It dominates $2|h|^2$ because every $\xi_i^2\le1$. Vanishing forces $h=0$ and then $b=0$. The remaining coefficients are precisely $c(d)=0$, $\ell(\xi,d)=0$, $q(d)=0$. Since $d\ne0$, Sections 1 and 2 give the asserted bijection.

The forward map gives lines over arbitrary field extensions. To avoid division at isotropic $z$, use

$$
 [Y,Z]=[(z^{\mathsf T}z)zz^{\mathsf T},\ (zz^{\mathsf T})\otimes(zz^{\mathsf T})].
$$

The second component never vanishes on projective points. Substitution gives $q=c=\ell=0$ even if $z^{\mathsf T}z=0$. The line is the span of the mark and this direction in the disjoint $y$ coordinates.

## 4. Why this argument does not give a smooth cubic hypersurface

For a smooth cubic hypersurface and a point $p$, its tangent hyperplane section has at most isolated singularities. Indeed any positive-dimensional projective singular locus of the section would meet the zero set of the remaining normal derivative, a quadratic form, giving a singular point of the hypersurface. In coordinates adapted to $p$ the tangent section is

$$
 T(s,y)=s q(y)+c(y)=0.
$$

Conversely, if this section has only finitely many geometric singular points, it extends to a smooth cubic hypersurface by adding a new variable $u$ and a general term $u H_2(s,y,u)$. Choose $H_2$ nonzero at the finitely many singular points and use Bertini away from $u=0$. In particular at $[1:0:0]$ the tangent hyperplane is $u=0$. Its lines through that point are exactly the directions $q=c=0$.

In Section 1, after padding by at least three variables appearing only as squares in $q$, the locus $s=Y=Z=0$ with isotropic padding coordinates is positive dimensional over the algebraic closure and is singular on $T$. Thus these equations cannot be the prescribed tangent section of a smooth cubic. The smooth intersection in Section 3 uses a second equation and leaves the cubic hypersurface case open.

## 5. Arithmetic consequence

For a number field with a real place where the integers are Diophantine, fix a computably enumerable complete set of nonnegative integers. By the Davis–Putnam–Robinson–Matiyasevich theorem and the definition of the integers, it is the projection on those parameters of the rational points of an affine variety. Take its projective closure over $\mathbb P^1$ and apply [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782) to the original affine open. This gives a fixed projective family whose soluble fibres realize exactly that set on those parameters.

Thus incidence with rational lines through points on a conic on a fixed smooth Fano complete intersection of type $(2,3)$ is computably enumerable complete. Already the fixed quadric and cubic of Sections 1 and 2 have computably enumerable complete solubility on a one-parameter family of hyperplane sections. For the arithmetic input over $\mathbb Q$, see [Bhargava and Burungale](https://arxiv.org/abs/2611.16130). Over $\mathbb Q$ one can also give every parameter a local line at every place by adjoining to the projective family the product of the base and the roots of

$$
 (T^2-13)(T^2-17)(T^2-221).
$$

These roots have no rational point. At odd primes away from $13,17$ one of the three quantities is a square by multiplicativity of the quadratic character. At $13$ use $17$, at $17$ use $13$, and at $2$ use $17\equiv1\bmod8$. The real place is immediate. The homogeneous construction in Section 3 transfers these local points to lines.

*Verification status.* Written mathematical proof, without formal verification.
