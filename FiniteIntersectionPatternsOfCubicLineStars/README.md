# Universal finite intersection patterns of line stars on a smooth cubic

Write $\mathcal S_K(p)$ for the points other than $p$ joined to $p$ by a line on $X$ over $K$. A common junction for a list of marks is a point of the intersection of their stars.

**Theorem.** Assume [the Diophantine definition of the integers by Bhargava and Burungale](https://arxiv.org/abs/2611.16130). For each $d\ge2$ there is a single smooth Fano cubic $X/\mathbb Q$ with a rational point $q_*$ and a disjoint rational normal curve $p(t)$ of degree $2d$ in its linear span, with the following properties.

* For every computably enumerable simplicial complex $\mathcal K$ on $\mathbb N$ with faces of size at most $d$, one can computably select distinct integral parameters $t_i$ so that for every finite $F\subset\mathbb N$,

$$
 \mathcal S_{\mathbb Q}(q_*)\ \cap\
 \bigcap_{i\in F}\mathcal S_{\mathbb Q}(p(t_i))\ne\varnothing
 \quad\Longleftrightarrow\quad F\in\mathcal K.
$$

* Every such intersection with $|F|\le d$ is nonempty over every completion. Even if $F$ has arbitrary size, omitting the distinguished star always gives a nonempty rational intersection.
* All pairwise distances among the indicated marks, including the distinguished point, are exactly two, globally and at every completion.

Here a complex contains all singletons and the empty face. The selection is uniform in a program enumerating the faces. In particular one can prescribe an arbitrary computably enumerable $d$-uniform hypergraph of soluble intersections while **every smaller intersection is soluble**. For $d=2$ the resulting graph can be an arbitrary computably enumerable graph on a single curve.

## The polynomial family

Use the projective space $\mathbb P^d$ of degree-$d$ binary forms with coefficient vector $A=(A_0,\ldots,A_d)$, evaluated at a finite $t$ by $\sum A_i t^i$. We first give the algebraic construction for any projective family $W\to\mathbb P^d$. For nonempty finite lists of distinct rational parameters, the common junctions with $q_*$ will be in bijection with rational witnesses in $W$ whose form vanishes at each of the parameters.

Use the Segre and high Veronese embedding from *A universal bipartite distance table on one smooth cubic*, now over $\mathbb P^d$. Thus $W$ is cut out by quadrics $Q_j(z)$ and the coordinates have the form $z_{iI}=A_i b_I$ with $b\ne0$. Put $y=(Y,y_*)$ for the symmetric matrix on the $z$ indices and an extra scalar. Keep the trace forms

$$
\begin{aligned}
 c(y)&=\operatorname{tr}(Y^3)-(\operatorname{tr}Y)^3,\\
 q(y)&=\operatorname{tr}(Y^2)-(\operatorname{tr}Y)^2
      +y_*^2+\sum_j H_j(Y)^2,\qquad H_j(zz^{\mathsf T})=Q_j(z).
\end{aligned}
$$

On $c=0$ at a real place, $q\ge0$, with equality on nonzero vectors precisely when $[y]=[zz^{\mathsf T}:0]$ for $[z]\in W$. For trace zero this is immediate. At trace one use $1=\langle Y,Y^2\rangle_F^2\le\|Y\|_F^6$, with equality forcing $Y^2=Y$ of trace one. A nonzero column of the rank-one matrix recovers the projective point.

Take $a(t)=(1,t,\ldots,t^d)$ and $s=(s_0,s')$ with $s'=(s_{ij})_{0\le i,j\le d}$. Put

$$
 \xi(t)=\left(1,\frac{a(t)a(t)^{\mathsf T}}{a(t)^{\mathsf T}a(t)}\right),\qquad
 M(s,y)=\sum_{I,k,i,j}s_{ij}Y_{iI,k}Y_{jI,k}.
$$

Here $k$ ranges over all column indices. At $s=\xi(t)$ the second expression is nonnegative on the whole vector space of $y$, being a positive multiple of a sum of squared linear forms. For $Y=zz^{\mathsf T}$ from $W$ it vanishes exactly when $a(t)^{\mathsf T}A=0$, since at least one $b_I z_k$ is nonzero.

## The cubic

Use a single coordinate $x$ and normal coordinates $U=(u,v,w,\eta)$ paired with every coordinate of $s,x,y$ respectively, with any additional list $\eta$. Set

$$
\begin{aligned}
 G={}&s_0(\|s'\|^2-s_0^2)+x\|s\|^2+10s_0(x^2+\|U\|^2)
       +M(s,y)+xq(y)+c(y),\\
 F={}&DG+\sum_i u_i s_i^2+v x^2+\sum_k w_k y_k^2+\sum_l U_l^3,
\end{aligned}
$$

where the sums for $s,y$ use their independent coordinates and $D$ is five times a positive integer clearing denominators. At five the reduction is smooth, as every block $uB^2+u^3$ or $u^3$ has gradient vanishing only at zero. Hence $X=V(F)$ is smooth, and Fano by adjunction.

Mark $q_*=[0:1:0:0]$ and $p(t)=[\xi(t):0:0:0]$. Clearing the denominator and homogenizing gives all binary monomials of degree $2d$ among the coordinates, and only linear combinations of them. Hence the latter marks lie on a rational normal curve. Write $e_*$ for the point with only $y_*$ nonzero. It is joined to every curve mark.

The line calculation is included to check the simultaneous junction condition. In a direction $(h,r,b,J)$ through $p(t)$ choose $h_0=0$. The second coefficient divided by $D$ is

$$
 \|h\|^2+2r\langle \xi',h'\rangle+10(r^2+\|J\|^2)
 +M(\xi,b)+\frac2D\sum_i J_{u_i}\xi_i h_i.
$$

The two cross terms cost at most $\|h\|^2/2+4(r^2+\|J\|^2)$ by Cauchy–Schwarz. Thus the line forces $h=r=J=0$, $M(\xi,b)=0$, and then $c(b)=0$. Conversely these equations suffice. No two different marks are adjacent. A junction with $q_*$ must be $[\lambda\xi:0:y:0]$ with $y\ne0$, $c(y)=M(\xi,y)=0$. The coefficients on its span with $q_*$ impose $10\lambda=0$ and $2\lambda^2+q(y)=0$. The junction is therefore $[0:0:zz^{\mathsf T}:0:0]$, writing $Y,y_*$ separately. This description is independent of the parameter except for the single vanishing condition on the polynomial. Intersecting these descriptions gives precisely the claimed bijection. The forward map works over arbitrary extensions by substitution.

## One family for every complex

Take programs indexed by $e$ enumerating finite sets of sizes from one to $d$. Use any computable pairing $(e,i)\mapsto t_{e,i}\in\mathbb N$ with distinct values. For every set $J$ printed by program $e$ include the form

$$
 V^{d-|J|}\prod_{i\in J}(U-t_{e,i}V).
$$

This is a computably enumerable list of integral coefficient vectors. By Davis–Putnam–Robinson–Matiyasevich and the stated Diophantine input, it is the rational image of an affine variety. Projectivize the nonzero coefficient vectors and take the closure of the graph in a product of projective spaces. Applying [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782) to the affine open gives a projective family whose rational image consists exactly of the indicated forms.

Adjoin the disjoint product of $\mathbb P^d$ with the finite root scheme of $(T^2-13)(T^2-17)(T^2-221)$. This adds no rational witnesses and provides a local witness for every polynomial at every place. Indeed use $17$ at two and thirteen, $13$ at seventeen and the real place, and the quadratic character at the other primes. Every list of at most $d$ finite parameters lies in the roots of a degree-$d$ binary form by the same product formula. This proves local solubility.

For an enumerator $e$ of $\mathcal K$ take $t_i=t_{e,i}$. A nonempty list is contained in the roots of a rationally witnessed polynomial precisely when its indices form a subset of some face printed by $e$, equivalently when they are a face themselves. The empty case follows from any singleton. Every pair of marks has a rational common junction by the singleton case or by $e_*$. Their span fails to lie on $X$ over $\mathbb Q$, so this remains true over every completion, proving the distance assertion.
