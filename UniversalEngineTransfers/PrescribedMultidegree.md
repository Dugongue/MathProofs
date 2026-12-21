# Universality of the largest planes in smooth complete intersections of prescribed multidegree

**Theorem.** Let $k$ be an infinite field, let $X$ be a nonempty projective $k$-scheme, and fix positive integers $e_1,\ldots,e_l$ all at least two, with at least one at least three. There exists a smooth complete intersection of multidegree $(e_1,\ldots,e_l)$ over $k$ whose full scheme of largest geometric linear spaces is isomorphic to $X$. The ambient dimension is allowed to vary.

Here is the extension of [the smooth cubic construction](SmoothCubicUniversality.md). We use its first section, including the scheme calculation on the rank-one matrix locus, its strict dimension margin and the first-order calculation with minors. We check the modifications for arbitrary degrees, including degrees divisible by the characteristic.

Reorder the degrees so $e=e_1\ge3$. Use the vector space $V$ of matrices with $r$ rows, of total dimension $n$, and the quadrics $q_1,\ldots,q_m$ of that construction. Take $A=k^f$ and $C=k^b$ with $b=f+n+l$. Put $d=f+r$. On $A\oplus V$ prescribe the first equation as
$$
                  F_0(a,v)=\sum_{i=1}^m a_i^{e-2}q_i(v)
$$
and the remaining equations as zero. Extend each equation to $A\oplus V\oplus C$ by arbitrary terms of its degree involving at least one coordinate of $C$.

### Largest spaces in the old subspace

For a linear space on $F_0=0$ with projection $P$ to $V$ and intersection $U$ with $A$, vary a lift of $v\in P$ by $tu$ for $u\in U$. The top coefficient of $t^{e-2}$ gives
$$
                   \sum_{i=1}^m u_i^{e-2}q_i(v)=0 .
$$
The vectors $(u_i^{e-2})_{i=1}^f$ span dimension at least $\dim U$ over an algebraic closure. Indeed choose independent coordinate functionals on $U$ and evaluate at their dual basis vectors. Thus the same bound as for cubics holds,
$$
        \dim U+\dim P\le f+\dim P-\dim\operatorname{span}\{q_i|_P\}.
$$
The strict margin proved in the cubic construction implies that the largest dimension is $d$, attained exactly at $A\oplus P$ with $P$ a common $r$-plane. These are parametrized by $X$.

### Smoothness and absence of larger spaces

On the old projective space of dimension $f+n-1$, a singular point would admit a projective combination of the differentials of the $l$ equations vanishing there. At each point and each such combination, the $b$ new directional derivatives are independent linear conditions on the added terms. This is because some old coordinate is nonzero and its $(e_i-1)$st power times any new coordinate is an allowed term in equation $i$. As $b>f+n-1+l-1$, general choices avoid this incidence. Off the old subspace, each equation has arbitrary first jets in a chart where a new coordinate is one. Vanishing of all equations and of a projective combination of their derivatives imposes $l$ plus the dimension of the affine chart independent conditions, exceeding the dimension of the point and the projective combination together. This gives smoothness of the complete intersection for general choices.

For a $d$-plane projecting to dimension $t\ge1$ in $C$, the parameter count for the plane is
$$
            d(f+n-d+t)+t(b-t)\le dn+2bt.
$$
Restrictions of the variable terms in the first equation give a space of dimension
$$
 \binom{d+e-1}{e}-\binom{d-t+e-1}{e}\ge td^2/6 .
$$
Indeed this counts monomials involving one of $t$ designated variables. Multiplying the corresponding cubics by a fixed monomial of degree $e-3$ gives the lower bound from the cubic case. Take $f$ sufficiently large that $d^2/6>dn+3b$. Then the incidence has dimension strictly smaller than the parameter space. All $d$-planes are in the old subspace, so no larger plane exists.

### The scheme structure

Let $Q_\nu(a)$, $1\le\nu\le b$, be the new directional derivatives of the first equation restricted to $A$. These are arbitrary forms of degree $e-1$. Require that they have no linear syzygies and that their restrictions to the last $s=f-m$ coordinates be linearly independent. The requirements are open and simultaneously attainable. Take quadrics in the last $s$ coordinates without linear syzygies as in Section 4 of the cubic construction, possible when $s^2/6>b+s$, then multiply all of them by one fixed nonzero monomial of degree $e-3$ in those coordinates. Cancellation proves both assertions.

On the graph chart of a plane $A\oplus P$ write the moving plane as
$$
             (a,\ u+L(u)+W(a),\ Y(a)+Z(u))
$$
using a complement of $P$ in $V$. Consider the coefficients of $a^e$ and $a^{e-1}u$ in the first restricted equation. They vanish identically for $W=Y=Z=0$, for all $L$. Their Jacobian in $W,Y,Z$ is injective at the given plane. Indeed first $\sum_\nu Y_\nu(a)Q_\nu(a)=0$ gives $Y=0$. The next equations become
$$
        \sum_\nu Z_\nu(u)Q_\nu(a)+
        \sum_{i=1}^m a_i^{e-2} B_i(u,W(a))=0 ,
$$
where $B_i$ is the polar form of $q_i$. Restriction to the last $s$ coordinates yields $Z=0$. For $e=3$ the mixed-minor argument of the cubic construction gives $W=0$. For $e>3$ the monomials $a_i^{e-2}a_j$ for ordered pairs $(i,j)$ are distinct. Thus every column of $W$ pairs to zero with $P$ for every $B_i$. Polarizing the two-by-two minors with a matrix having only one nonzero row in the fixed row line forces every row of such a column into that same line. Hence the column lies in $P$ and vanishes in the chosen complement.

As in the cubic case, the selected equations belong to the ideal of the entries of $W,Y,Z$, and their polynomial coefficient matrix has a full minor invertible locally. They eliminate those entries exactly. The remaining equations of the first form are the original restricted $q_i$ on the graph of $L$, with distinct coefficients $a_i^{e-2}$. All other equations vanish identically there. Thus the full Fano scheme is exactly $X$, including its nilpotents. All conditions are achieved simultaneously by taking $f$ sufficiently large and then taking a rational point of the resulting nonempty open parameter space. $\square$
