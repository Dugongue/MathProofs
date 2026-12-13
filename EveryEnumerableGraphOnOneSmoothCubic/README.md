# Every computably enumerable graph by exact distances on one smooth cubic

**Theorem.** Assume [the Diophantine definition of the integers by Bhargava and Burungale](https://arxiv.org/abs/2611.16130). There is a single smooth Fano cubic hypersurface $X/\mathbb Q$ containing a rational normal quartic $C$ in its linear span, and a computable list of distinct points $p_n\in C(\mathbb Q)$ with the following properties.

* For every computably enumerable simple undirected graph on $\mathbb N$ one can select, uniformly in an enumerator, a computable subsequence on which the rational line distance of distinct points is **two for edges and three for nonedges**.
* Every two distinct points of the list have line distance two over every completion. Globally they always admit a three-line chain whose middle line is fixed for the whole list.
* The cubic has good reduction at five and can have arbitrarily large ambient dimension. In particular one can require weak approximation.

Thus the distance-two relation on a single curve realizes arbitrary computably enumerable graphs, with no distinction between left and right marks and no auxiliary marked point. All the resulting distance tables agree locally. The geometric argument below is unconditional for projective families of monic quadratic labels.

Distances count lines defined over the given field, with junctions over that field. The key calculation is to subtract the two quadratic conditions for a junction after eliminating the linear label terms by the two tangent conditions.

## 1. A rational arc

Write $\rho=24/25$ and $\sigma=7/25$. For $u^2+v^2=1$ set

$$
 a=(-\rho u^2,\rho uv,\rho v,\sigma u,\sigma v,0),\qquad
 \xi=(1,a).
$$

Then $\|a\|=1$. The projective closure of these $\xi$ is a rational normal quartic in its span. Indeed the coordinates span $1,u,v,u^2,uv$ on the affine circle, giving the complete quadratic system on the projective conic. Use the arc $u>0$, $3/5\le v\le2/3$. Fix a computable sequence of distinct rational points $(u_n,v_n)$ there, for example by taking distinct rational $t_n\in[9/20,1/2]$ and

$$
 u_n=\frac{2t_n}{1+t_n^2},\qquad v_n=\frac{1-t_n^2}{1+t_n^2}.
$$

Orient each secant $\delta=a-b$ of this arc with $\delta_1>0$, writing $\delta_\perp$ for the remaining coordinates. Then

$$
 \|\delta_\perp\|\le\delta_1.
$$

Indeed $da_1/dv=2\rho v\ge6\rho/5$. Along the arc $|du/dv|\le1$ and $|d(uv)/dv|=|1-2v^2|/u\le1/2$. The squared speed in the other coordinates is at most $5\rho^2/4+2\sigma^2<(6\rho/5)^2$. Integrating gives the assertion.

## 2. Quadratic labels and a trace inequality

Let $W\to\mathbb P^2$ be projective, with label $[A_0:A_1:A_2]$ denoting the polynomial $A_0+A_1T+A_2T^2$. Assume $A_2\ne0$ on the image of $W(\mathbb Q)$. In Section 6 we choose the family. The geometric construction will test for a witness whose label has two specified roots.

Embed $W$ over $\mathbb P^2$ into $\mathbb P^2\times\mathbb P^h$, followed by a Segre and sufficiently high Veronese. Keep ordered tensor coordinates $z_{iI}$ with $0\le i\le2$. These have the form $z_{iI}=A_i d_I$ with some $d_I\ne0$. The image is cut out set-theoretically by quadrics $Q_j(z)$. To see this, multiply its original equations in Segre space by all monomials completing their degrees to twice the Veronese degree. Split each monomial into two factors of the Veronese degree and use the quadratic equations of the Veronese itself. Linear identifications of repeated coordinates can be multiplied by all coordinates.

Take $y=(Y,h,k)$ with $Y$ a symmetric matrix indexed by the $z$ coordinates and $h,k$ scalars. Linearize $H_j(zz^{\mathsf T})=Q_j(z)$, and put

$$
\begin{aligned}
 c(y)&=\operatorname{tr}(Y^3)-(\operatorname{tr}Y)^3,\\
 q(y)&=\operatorname{tr}(Y^2)-(\operatorname{tr}Y)^2+\sum_j H_j(Y)^2+h^2+\rho k^2.
\end{aligned}
$$

On $c=0$ over an ordered field, $q\ge0$. For zero trace this is immediate. Otherwise scale to trace one, so

$$
 1=\langle Y,Y^2\rangle_F^2\le\|Y\|_F^2\|Y^2\|_F^2\le\|Y\|_F^6
$$

by Cauchy–Schwarz. Equality forces $Y^2=Y$, an idempotent of trace one and therefore rank one. Thus on nonzero vectors, $q=c=0$ holds exactly at $[y]=[zz^{\mathsf T}:0:0]$ with $[z]\in W$. A nonzero column recovers $[z]$ over the ground field.

For $s=(s_0,\ldots,s_6)$ define

$$
\begin{aligned}
 C_i(Y)&=\sum_I Y_{iI,2I},\\
 H(s,y)&=s_0 C_0(Y)+(s_3/\rho)C_1(Y)
            +(s_0+s_1/\rho)C_2(Y)-2s_6h .
\end{aligned}
$$

On $y=(zz^{\mathsf T},0,0)$ one obtains

$$
 H(\xi,y)=A_2\Big(\sum_I d_I^2\Big)(A_0+v A_1+v^2 A_2).
$$

Thus this linear condition at a rational witness tests exactly whether $v$ is a root. The forward implication holds identically over extensions.

## 3. A smooth cubic

Write $s'=(s_1,\ldots,s_6)$ and set

$$
 g(s)=\|s'\|^2-s_0^2,\qquad \ell(s)=s_0+s_1.
$$

Take normal coordinates $U=(u^s,u^y,\eta)$ paired with all coordinates of $s$ and all independent coordinates of $y$, with arbitrary padding $\eta$. The norms of coordinate vectors are ordinary sums of squares. In blocks $[s:y:U]$ take

$$
\begin{aligned}
 G&=\ell(s)g(s)+s_0(q(y)+H(s,y))+c(y)+10s_1\|U\|^2,\\
 F&=DG+\sum_i u_i^s s_i^2+\sum_j u_j^y y_j^2+\sum_l U_l^3,
\end{aligned}
$$

where $D$ is five times a positive integer clearing all denominators of $G$. Modulo five the equation splits into disjoint blocks $u B^2+u^3$ and single cubes, each having gradient zero only at the origin over the algebraic closure. This proves good reduction and geometric smoothness of $X=V(F)$. The quartic curve of marks $p=[\xi:0:0]$ lies on $X$ by $g(\xi)=0$. Adjunction makes $X$ Fano.

## 4. The two polar conditions

For a common junction $R=[r:y:U]$ of marks with sphere vectors $a,b$, let

$$
 d_a=2(\langle a,r'\rangle-r_0),\qquad \epsilon=D^{-1}.
$$

The coefficients of first and second order in $F(p+\tau R)/D$ at $p=[\xi:0:0]$ must vanish. They are

$$
\begin{aligned}
 A_a={}&\ell(\xi)d_a+H(\xi,y)+\epsilon\sum_i u_i^s\xi_i^2,\\
 B_a={}&\ell(\xi)g(r)+\ell(r)d_a+q(y)+H(r,y)+r_0H(\xi,y)\\
       &+10a_1\|U\|^2+2\epsilon\sum_i u_i^s \xi_i r_i .
\end{aligned}
$$

The same equations hold at $b$. Write $m=(a+b)/2$, $\delta=a-b$, $z=r'-r_0m$ in this calculation only. Since $\langle m,\delta\rangle=0$ and $1-\|m\|^2=\|\delta\|^2/4$, subtraction gives

$$
\begin{aligned}
 0&=(B_a-B_b)-r_0(A_a-A_b)\\
  &=\delta_1\left(\|z\|^2+\frac{\|\delta\|^2}{4}r_0^2+10\|U\|^2\right)
     +2z_1\langle\delta,z\rangle+2\epsilon\sum_{i=1}^6 u_i^s\delta_i z_i.
\end{aligned}
$$

Indeed the $g$ term combines with $-r_0(d_a+d_b)/2$ to give $\|z\|^2+r_0^2(1-\|m\|^2)$, while $\ell(r)-r_0(1+m_1)=z_1$ and $d_a-d_b=2\langle\delta,z\rangle$.

After division by $\delta_1$ the two terms quadratic in $z$ alone have sum at least

$$
 3z_1^2+\|z_\perp\|^2-2|z_1|\|z_\perp\|\ \ge\ \tfrac12\|z\|^2 .
$$

The final error costs at most $2\epsilon\|U\|\|z\|\le(\|U\|^2+\|z\|^2)/5$. Hence $r=U=0$. Substituting back forces

$$
 q(y)=c(y)=0,\qquad H((1,a),y)=H((1,b),y)=0 .
$$

Conversely these equations give a junction by direct substitution. By Section 2 the rational junctions are therefore in bijection with $W(\mathbb Q)$ over the quadratic having the two specified roots. A direct line between the marks is impossible, since $A_a$ evaluated at the other mark equals $-\ell(\xi)\|\delta\|^2\ne0$. This exclusion persists over every extension.

## 5. A fixed middle line

Let $e_6$ be the last basis vector of the $s$ block. The affine points

$$
 R(w)=[e_6:(0,1,w):0]
$$

lie on a single line of $X$, since $s_0=s_1=0$, $c=0$ and $U=0$ along it. At the mark for $(u,v)$ the first condition $A_a$ for $R(w)$ vanishes identically, and

$$
 B_a=(1-\rho u^2)+(1+\rho w^2)-2=\rho(w^2-u^2).
$$

Thus each mark joins $R(u)$ and distinct marks on the arc give distinct such points. This supplies the asserted global three-line chains.

## 6. A single family

Enumerate programs $e$ printing unordered pairs of distinct natural numbers. Use a computable pairing function strictly increasing in the second index, and for every pair $\{i,j\}$ printed by $e$ include the rational label

$$
 (T-v_{\langle e,i\rangle})(T-v_{\langle e,j\rangle}).
$$

This is a computably enumerable list of monic quadratic polynomials. By clearing denominators its coefficients can be enumerated as tuples of integers with positive denominators. Davis–Putnam–Robinson–Matiyasevich and the stated Diophantine input therefore realize this list as the rational image of an affine variety, using equations for division by the nonzero denominators. Compactify the graph over $\mathbb P^2$ and apply [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782) to the original affine open. This gives a projective family with precisely the indicated rational image.

Adjoin the disjoint product of $\mathbb P^2$ with the finite root scheme of $(T^2-13)(T^2-17)(T^2-221)$. It adds no rational points but has witnesses over every completion for every label. Indeed use $17$ at two and thirteen, $13$ at seventeen and the real place, and the quadratic character at all other primes. Over each completion the forward formula $y=(zz^{\mathsf T},0,0)$ and the polar equations thus give a junction for every pair.

The roots determine the unordered pair of indices uniquely. Selecting the subsequence $p_{\langle e,i\rangle}$ now gives exactly the required distance table by Sections 4 and 5. In sufficiently large dimension weak approximation follows from [Frei and Madritsch, Theorem 1.4](https://arxiv.org/pdf/1412.6419#page=4).
