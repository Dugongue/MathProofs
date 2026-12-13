# Rational lines through marked points on smooth Fano quartics

**Theorem.** Let $K$ be a formally real field, $B$ a projective $K$-scheme and $f:W\to B$ a projective morphism. For every sufficiently large $N$ there are a smooth quartic hypersurface $X\subset\mathbb P^N_K$ and a closed immersion $p:B\hookrightarrow X$ giving bijections

$$
 W_b(E)\ \simeq\ \{\text{lines over }E\text{ on }X_E\text{ through }p(b)\}
$$

for every formally real field extension $E/K$ and every $b\in B(E)$. The bijections commute with field extensions. The embedding of $B$ is independent of $W$ up to adjoining zero coordinates. Over a number field with a real place the construction is effective.

By adjunction the anticanonical class is $(N-3)$ times the hyperplane class. Hence the Fano index is unbounded while the degree stays four. The theorem concerns rational points. Over an algebraic closure the four line equations in $\mathbb P^{N-1}$ leave dimension at least $N-5$ for $N\ge5$.

For background see [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1). Here we put the marked points on a sphere. The quadratic term along a line excludes unwanted directions while leaving independent normal derivatives to ensure smoothness.

## Putting the family in coordinates

Embed $B$ into a projective space with coordinates $t_0,\ldots,t_d$. Apply the quadratic Veronese embedding followed by a linear embedding

$$
 [t]\longmapsto [x_0:x_1:\cdots:x_r]
 =\left[\sum_i t_i^2:(t_i t_j)_{0\le i,j\le d}\right],
 \qquad r=(d+1)^2 .
$$

The image lies on $q(x)=\sum_{i=1}^r x_i^2-x_0^2=0$. At every marked point over a formally real extension we have $x_0\ne0$. In the chart $x_0=1$ write the point as $(1,\xi)$, where $\sum_i\xi_i^2=1$.

Embed $W$ over $B$ into $B\times\mathbb P^h$. Use Segre coordinates $z_{ik}=x_i s_k$ with $[s]\in\mathbb P^h$, then take all monomials of degree $e$ in $z$ as $y_1,\dots,y_m$, for $e\ge1$ at least the maximum degree of a finite list of homogeneous defining equations of the Segre image of $W$. Quadrics cut out the Veronese image. Indeed exchanging single factors between pairs of monomials connects all products with the same total exponent vector and generates its defining binomial ideal. Multiply each original equation by all monomials of complementary degree to obtain linear equations in $y$, then multiply these by all $y_i$ to get quadrics without changing their projective zero set. Write $Q_j(y)$ for the combined quadrics defining the image of $W$.

To specify the fibre over $x$ impose the bilinear forms $L_j(x,y)$ obtained by expressing

$$
 (x_i z_{jk}-x_j z_{ik})\,z^\alpha,\qquad |\alpha|=e-1 ,
$$

in $x,y$ for all indices. Some column of $z$ is nonzero, and the equations assert that every column is proportional to the prescribed base vector.

## The quartic

Use extra normal coordinates $U=(u_0,\ldots,u_r,v_1,\ldots,v_m,w_1,\ldots,w_l)$, with $l\ge0$ arbitrary. Thus $N=2r+2m+1+l$. Set

$$
\begin{aligned}
 F={}&x_0^2q(x)+\sum_{i=0}^r u_i x_i^3+\sum_{i=1}^m v_i y_i^3
       +10x_0^2\sum_j U_j^2\\
    &+\sum_j L_j(x,y)^2+\sum_j Q_j(y)^2+P,
\end{aligned}
$$

where $P$ is a general quartic in the third power of the ideal $(U)$. Put $X=V(F)$ and append zero $y,U$ coordinates to the embedding of $B$ to obtain $p:B\hookrightarrow X$.

At $U=0$ the partial derivatives in $u_i,v_i$ are $x_i^3,y_i^3$. They cannot all vanish at a projective point, even over an algebraic closure. Elsewhere choose a nonzero $U_j$. The allowed perturbations contain $U_j^3$ times every linear form. Dividing by $U_j^4$ in this chart shows that they give arbitrary values and first derivatives. A singularity at a specified point thus imposes $N+1$ independent affine conditions on the space of perturbations. The point varies in dimension $N$, so the closure of the bad locus is proper. The resulting open set contains a $K$-point since $K$ is infinite. Over a number field one can search by enumeration and the projective Jacobian test.

## Reading off the lines

Fix an ordering of $E$. In the chart $x_0=1$ every line through $p(b)$ has a nonzero direction $(a,c,h)$ up to common scaling and is parametrised by

$$
 x=(1,\xi+\tau a),\qquad y=\tau c,\qquad U=\tau h.
$$

Write $h_{u_i}$ for the coordinate of $h$ corresponding to $u_i$. The coefficient of $\tau^2$ in $F$ is

$$
 \sum_{i=1}^r a_i^2+3\sum_{i=1}^r h_{u_i}\xi_i^2 a_i
 +10\sum_j h_j^2+\sum_j L_j((1,\xi),c)^2.
$$

Since $\xi_i^2\le1$ and $3|ha|\le (a^2+9h^2)/2$ for scalars, the coefficient is at least

$$
 \tfrac12\sum_i a_i^2+\tfrac{11}{2}\sum_j h_j^2+\sum_j L_j((1,\xi),c)^2 .
$$

Thus a line on $X$ has $a=h=0$, $c\ne0$ and all the required bilinear equations. Its remaining equation is $\tau^4\sum_j Q_j(c)^2=0$, equivalent to $Q_j(c)=0$ for every $j$. This recovers exactly $[c]\in W_b(E)$. Conversely each such point gives the line with direction $(0,c,0)$. This construction works over every extension, including fields without an ordering. The two inverse maps on the stated fields use only the coordinates and are independent of the chosen ordering.

## A fixed quartic with local lines everywhere and undecidable rational incidence

**Corollary.** Assuming the [Diophantine definition of the integers in the rationals by Bhargava and Burungale](https://arxiv.org/abs/2611.16130v2), in each sufficiently large ambient dimension there is a single smooth Fano quartic over $\mathbb Q$ containing a smooth conic such that

* at every rational point of this conic there is a line through it on the quartic over every completion of $\mathbb Q$,
* the set of $n\in\mathbb N$ for which the point parametrised by $[1:n]$ lies on a rational line is computably enumerable complete under many-one reductions.

**Proof.** Let $A$ be a computably enumerable complete subset of the nonnegative integers. By the Davis–Putnam–Robinson–Matiyasevich theorem and the given definition, an affine variety $V$ over $\mathbb Q$ with coordinate $b$ realizes $A$ on nonnegative integral parameters as the projection of $V(\mathbb Q)$. One may take the reduced zero locus. Compactify $V$ inside $\mathbb P^1_b\times\mathbb P^h$ by projective closure $C$. By [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782), there is a projective $Y\to C$ whose image on $\mathbb Q$-points is exactly $V(\mathbb Q)$. Composing with projection to the first factor preserves the desired answer set.

For the local guarantee take a finite scheme $D/\mathbb Q$ with no $\mathbb Q$-point and a point over every completion. Over $\mathbb Q$ the roots of $(T^2-13)(T^2-17)(T^2-221)$ suffice. At odd primes away from $13,17$ at least one of $13,17,221$ is a square modulo that prime. At $13$ use $17\equiv4$, at $17$ use $13\equiv8^2$, and at $2$ use $17\equiv1\bmod 8$. All three are positive.

Apply the theorem with $B=\mathbb P^1$ in its usual coordinates and $W=Y\sqcup(\mathbb P^1\times D)$. The marked curve is a conic. The extra component supplies lines everywhere locally by the forward construction and contributes no rational points. The bijection gives precisely $A$ at the integral marks. Enumeration of rational directions also gives the upper bound directly. The Diophantine input is used only in this corollary.

*Verification status.* This is a written mathematical proof. No formal verification is claimed.
