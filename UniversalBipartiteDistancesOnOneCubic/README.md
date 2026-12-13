# A universal bipartite distance table on one smooth cubic

**Theorem.** Let $K$ be a number field with a real place and let $W\to\mathbb P^1\times\mathbb P^1$ be projective. There is a smooth cubic hypersurface $X/K$ containing a smooth conic $p(\mathbb P^1)$ and a disjoint line $m(\mathbb P^1)$ with these properties.

* For $a\in\mathbb P^1(K)$ and $b\in K$, the junctions of two lines from $p(a)$ to $m([1:b])$ are in explicit bijection with the $K$-points in the fibre of $W$ over $(a,[1:b])$. Every such pair has line distance two or three.
* The distance from every conic mark to $m([0:1])$ is two. Distinct conic marks are at distance two, and distinct line marks are at distance one.
* A witness gives a junction over arbitrary extensions at the indicated marks. The construction admits arbitrarily large ambient dimensions and has good reduction at every prime above five.

**Corollary.** Using [the Diophantine definition of the integers by Bhargava and Burungale](https://arxiv.org/abs/2611.16130), a single smooth Fano cubic over $\mathbb Q$ realizes all computably enumerable bipartite graphs on two copies of $\mathbb N$ by cross distances two for edges and three for nonedges. Both lists of marks are computable uniformly in an index for the graph. All cross distances are two over every completion. Thus even the entire table of local distances together with explicit global three-line chains leaves room for a universal computably enumerable incidence relation.

## The witness equations

Embed $W$ in $\mathbb P^1\times\mathbb P^1\times\mathbb P^h$ over the base. Use the Segre embedding followed by a sufficiently high Veronese and keep ordered tensor coordinates $z_{ijI}$ with $i,j\in\{0,1\}$ and $I$ an auxiliary multi-index. Over $([a],[x])$ these entries have the form $a_i x_j d_I$ for some nonzero array $d$. The image is cut out set-theoretically by quadrics $Q_\ell(z)$. Indeed use the quadratic equations of the Veronese, including linear coordinate identifications multiplied by all coordinates, and multiply each equation on the original Segre image by all complementary monomials to twice the Veronese degree. Split each resulting monomial into two factors of the Veronese degree.

Write $y=(Y,y_*)$, where $Y$ is a symmetric matrix indexed by the $z$ coordinates. Let $H_\ell(zz^{\mathsf T})=Q_\ell(z)$ by linearization. Set

$$
\begin{aligned}
 c(y)&=\operatorname{tr}(Y^3)-(\operatorname{tr}Y)^3,\\
 q(y)&=\operatorname{tr}(Y^2)-(\operatorname{tr}Y)^2
        +y_*^2+\sum_\ell H_\ell(Y)^2.
\end{aligned}
$$

On $c=0$ we have $q\ge0$ at our real place, with equality at nonzero $y$ precisely for $[y]=[zz^{\mathsf T}:0]$ with $[z]\in W$. Indeed trace zero is immediate. Otherwise normalize to trace one, obtaining

$$
 1=\langle Y,Y^2\rangle_F^2\le\|Y\|_F^2\|Y^2\|_F^2\le\|Y\|_F^6.
$$

Equality forces $Y^2=Y$ by Cauchy–Schwarz. An idempotent of trace one has rank one. A nonzero column then recovers the point $[z]$ over the ground field. This is the trace argument of *A fixed trace cubic and Lorentz quadric for arbitrary projective equations*.

For $s=(s_0,(s_{ij})_{0\le i,j\le1})$ write $s'$ for the final four coordinates and put

$$
 g(s)=\|s'\|^2-s_0^2,\qquad
 \xi(a)=\left(1,\frac{aa^{\mathsf T}}{a^{\mathsf T}a}\right).
$$

Here and below coordinate norms are sums of squares. Define

$$
 M(s,y)=\sum_{j,I,k}\big(
 s_{00}Y_{1jI,k}^2-2s_{01}Y_{0jI,k}Y_{1jI,k}+s_{11}Y_{0jI,k}^2
 \big),
$$

where $k$ runs through all column indices. At $s=\xi(a)$ this is a sum of squares divided by $a^{\mathsf T}a$, nonnegative for **every** $y$. For $Y=zz^{\mathsf T}$ with $[z]\in W$ it vanishes exactly when the first label is $[a]$, since at least one column is nonzero.

For the second label use $x=(x_0,x_1)$ and let $L(x,y)$ be the form of bidegree $(2,1)$ obtained from

$$
 \sum_{i,I}(x_0 z_{i1I}-x_1 z_{i0I})^2
$$

by replacing each product of two entries of $z$ by the corresponding entry of $Y$. For the same rank-one witnesses this imposes exactly the second label $[x]$. Both forward implications hold identically over extensions when the labels match.

## The cubic and all lines through the conic

Use normal coordinates $U=((u_i)_i,(v_j)_j,(w_k)_k,\eta)$, one for each independent coordinate of $s,x,y$ respectively, with an arbitrary list $\eta$ of further coordinates. Let

$$
\begin{aligned}
 G={}&s_0g(s)+x_0\|s\|^2+10s_0(\|x\|^2+\|U\|^2)\\
 &+ M(s,y)+x_0q(y)+L(x,y)+c(y),\\
 F={}&D G+\sum_i u_i s_i^2+\sum_j v_j x_j^2+
 \sum_k w_k y_k^2+\sum_l U_l^3,
\end{aligned}
$$

where $D$ is five times a positive integer clearing the denominators of $G$. In the sums the index $i$ runs over all five coordinates including $s_0$. Modulo any prime above five this is a sum of disjoint blocks $u A^2+u^3$ and individual cubes. Their gradients vanish simultaneously only at zero, giving geometric smoothness of $X=V(F)$ in reduction and therefore in characteristic zero.

In block order $[s:x:y:U]$ the conic $p(a)=[\xi(a):0:0:0]$ and the line $m([x])=[0:x:0:0]$ belong to $X$. The conic is the quadratic Veronese map written homogeneously with coordinates $[a^{\mathsf T}a:aa^{\mathsf T}]$.

On a line through $p(a)$ write $s=\xi+\tau h$, $x=\tau r$, $y=\tau d$, $U=\tau J$, choosing $h_0=0$. The coefficient of $\tau^2$ divided by $D$ is

$$
 \|h\|^2+2r_0\langle \xi',h'\rangle
 +10(\|r\|^2+\|J\|^2)+M(\xi,d)
 +\frac{2}{D}\sum_i J_{u_i}\xi_i h_i .
$$

The two cross terms together cost at most $2\|h\|(\|r\|+\|J\|)$ since $\|\xi'\|=1$. This is at most $\|h\|^2/2+4(\|r\|^2+\|J\|^2)$. Vanishing therefore forces $h=r=J=0$ and $M(\xi,d)=0$. The cubic term now gives $c(d)=0$. Conversely these conditions give a line for each $d\ne0$.

In particular a line through $p(a)$ reaches no other mark. Every possible junction on it is

$$
 R=[\lambda\xi:0:y:0],\qquad y\ne0,\quad c(y)=M(\xi,y)=0.
$$

On the span of $R$ and $m([x])$ the two remaining mixed coefficients, up to the common factor $D$, are

$$
 x_0(2\lambda^2+q(y)),\qquad 10\lambda\|x\|^2+L(x,y).
$$

For $x_0\ne0$ these force $\lambda=0$, $q(y)=0$, $L(x,y)=0$. The witness equations prove the claimed bijection. For the forward implication use $y=(zz^{\mathsf T},0)$, requiring no divisions over extensions.

The point $e_*$ with only $y_*$ nonzero is adjacent to all conic marks and to $m([0:1])$. This proves the remaining distances and supplies a three-line chain for every finite second label. The absence of a direct line between any two specified rational marks on different curves persists over all extensions, since their span is fixed.

## Uniform universality

Let $E_e$ enumerate the computably enumerable subsets of $\mathbb N^2$. Encode the triple $(e,i,j)$ by the pair $(\langle e,i\rangle,j)$ using a computable pairing. The set of encoded pairs with $(i,j)\in E_e$ is computably enumerable. By Davis–Putnam–Robinson–Matiyasevich and the cited Diophantine input, it is the image of the rational points of an affine variety under projection to its two indicated coordinates. Embed this variety in a projective closure over $\mathbb P^1\times\mathbb P^1$ and apply [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782) to the affine open. The resulting projective family has precisely the desired rational image.

Adjoin the disjoint product of the base with the root scheme of $(T^2-13)(T^2-17)(T^2-221)$. It has no rational point and has points at every completion. Use $17$ at two and thirteen, $13$ at seventeen and the real place, and the quadratic character at every remaining prime. The forward junction formula now gives the local assertion at all rational marks. Choose the conic marks with $a=[1 : \langle e,i\rangle]$ and line marks with $x=[1:j]$. The same equations and the same line work for every $e$. Finally the cubic is Fano by adjunction, and in sufficiently large dimension has weak approximation by [Frei and Madritsch, Theorem 1.4](https://arxiv.org/pdf/1412.6419#page=4).
