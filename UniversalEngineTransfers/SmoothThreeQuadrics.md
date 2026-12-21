# Arbitrary projective schemes on a smooth intersection of three quadrics

**Theorem.** Let $k$ be an infinite field of any characteristic. For every projective $k$-scheme $X$, there is a smooth complete intersection $Y$ of three quadrics in projective space over $k$ such that the Fano scheme of its largest geometric linear spaces contains an open and closed subscheme isomorphic to $X$.

The claim includes the scheme structure, with no product by a smooth parameter space. In particular a nonempty connected $X$ occurs as a connected component. The construction also allows the three individual quadrics to be chosen smooth.

We start from the invariant-subspace construction of [Three quadrics](ThreeQuadrics.md), related to [Reineke's quiver Grassmannian theorem](https://arxiv.org/abs/1204.5730). The original construction gives planes of half the vector dimension on a possibly singular intersection. We add coordinates to achieve smoothness. A collection of extra hyperbolic pairs forces the equations for the selected planes to stay unchanged even infinitesimally. A separate dimension bound rules out larger planes. All dimensions of subspaces below are vector dimensions.

## 1. A first net with bounded coranks

As in Section 1 of [Three quadrics](ThreeQuadrics.md), take a finite-dimensional space $M$ and a list $B_1,\ldots,B_b$ of operators such that $X$ is an open and closed rank locus in the disjoint union of their common invariant-subspace schemes. For clarity, one can use the parts of a homogeneous coordinate algebra from degree zero through the maximum degree of the defining equations, enlarged through at least degree two. Use the projections to the parts and multiplication by each variable to the next part. Quotient rank one in each part gives precisely the evaluation quotients on $X$, as is checked by trivializing the degree-one line with a nonzero coordinate and multiplying through the relations. We may assume $X$ nonempty, since the empty subscheme is open and closed in every scheme.

Put $h=\dim M$, $m=b+5$, $L_0=M^m$, $n=mh$. Choose distinct scalars $s_1,\ldots,s_m$ and put $S=\operatorname{diag}(s_1,\ldots,s_m)$ in scalar blocks. Take $T$ with identity blocks on the first subdiagonal and at $(1,m)$, and entries $B_j$ at $(1,2+j)$, all other blocks zero. On $V_0=L_0\oplus L_0^*$ take the three bilinear quadrics
$$
                 \lambda(z),\quad \lambda(Sz),\quad \lambda(Tz).
$$
Every nonzero combination of the three underlying matrices has corank at most $h$, also geometrically. With zero $T$ coefficient at most one diagonal block vanishes. Otherwise the submatrix on rows $2,\ldots,m$ and columns $1,\ldots,m-1$ is triangular with invertible diagonal. The polar forms therefore have corank at most $2h$.

The scheme $\mathcal P$ of common $n$-planes has $X$ as an open and closed subscheme. Here is the splitting argument for these matrices. A common $n$-subbundle equals its orthogonal complement under the polar pairing of the first form. By polarization it is stable under $S\oplus S^*$ and $T\oplus T^*$. Projections to individual paired blocks are polynomials in the first operator by the distinct eigenvalues. Taking the $(2,1)$ block of the second operator between these projections gives the identity arrow on the original side and zero on the dual side, since $T_{12}=0$. The subdiagonal arrows and the corner arrow form a cycle of identities on the original side. Multiplying the isolated arrow around this cycle gives a projector onto the original first block. The same operations then give all original block units and thus the projection onto $L_0$. The common plane is consequently $U\oplus U^\circ$, where $U^\circ$ is the annihilator and $U\subseteq L_0$ is stable under $S,T$. Conversely every such plane lies on the three quadrics. The projections and cycle force $U$ to be $m$ copies of one subbundle invariant under the $B_j$. This works over arbitrary base rings.

## 2. Enlarging the ambient space

Choose an even integer $\ell>2h+5$ and an auxiliary space $C$ of dimension $\ell$. Add $f$ scalar hyperbolic pairs $(a_i,b_i)$ to $V_0$, with $f$ sufficiently large that
$$
        f\ge2\ell,\qquad D=n+f>2n^2+5\ell^2.
$$
Write $V=V_0\oplus k^f\oplus(k^f)^*$. Write the three equations as a column with values in $k^3$. For each added pair add the term
$$
                  v_i a_i b_i,\qquad v_i=(1,\sigma_i,\tau_i).
$$
Choose the $\sigma_i$ distinct and different from all $s_j$, and the projective points $[v_i]$ with no three collinear. We also require that for each $i$ the line of coefficient vectors annihilating $v_i$ contains a nonsingular combination on $V_0$. This holds for a general choice since the determinant of the original matrix combination is nonzero as a polynomial, so only finitely many lines can be components of its zero locus.

Let $A_0\subset V$ be the span of the $a_i$ axes. Each $U_0\in\mathcal P$ gives a $D$-plane
$$
                           W=U_0\oplus A_0 .
$$
Extend the three quadrics to $V\oplus C$ by all possible terms of bidegree $(1,1)$ in $V,C$ and by all quadrics on $C$. The choices form an affine parameter space $\mathcal E$. The indicated planes are still common planes for every extension.

We prove three nonempty open conditions on these parameters. The first preserves the full local scheme of the indicated planes. The second makes the intersection smooth. The third excludes planes of dimension $D+1$.

## 3. Forcing the local equations of the planes

Work on a graph chart at an indicated plane with a complement $U_0'$ to $U_0$ in $V_0$. The complement of $W$ is $U_0'\oplus\langle b_i\rangle\oplus C$. Separate the graph variables for $U_0\to U_0'$ from all the others. The coefficients of the three restricted quadrics involving at least one $a_i$ slot vanish identically when all the other graph variables are set to zero, regardless of the graph $U_0\to U_0'$.

It is enough that the Jacobian of those coefficients in the other graph variables have full column rank at every indicated plane. Indeed write the equations as a matrix times the column of these variables, which is possible by their identical vanishing just noted. At the chosen point the matrix is the stated Jacobian. Inverting a full minor makes the equations equivalent to setting those variables equal to zero. The remaining equations are exactly the equations of $\mathcal P$ in its own graph chart. In particular this criterion preserves nilpotents.

Here we verify that the full rank condition is achievable. Partition the $f$ indices into $\ell$ groups, each of size at least two, with label $g(i)\in\{1,\ldots,\ell\}$. For this verification alone choose the added cross terms on the $a_i$ axes to be
$$
                    a_i\,p_i\, z_{g(i)},\qquad p_i\in k^3 ,
$$
where $z_1,\ldots,z_\ell$ are coordinates on $C$. The $p_i$ will be general. Denote by $Z_i\in C$ the graph variation from the $i$th axis to $C$, and by $y_{ij}$ the variation from the $j$th axis to $b_i$. The diagonal coefficients of the linearized equations give
$$
                   v_i y_{ii}+p_i (Z_i)_{g(i)}=0 .
$$
Take $p_i$ independent of $v_i$. Then both scalar quantities are zero. For distinct $i,j$ the linear equation is
$$
     v_i y_{ij}+v_j y_{ji}
          +p_i (Z_j)_{g(i)}+p_j (Z_i)_{g(j)}=0 .
$$
Contract with the functional $\delta_{ij}(w)=\det(v_i,v_j,w)$. For each pair of different groups this gives equations
$$
       \delta_{ij}(p_i)(Z_j)_{g(i)}
        +\delta_{ij}(p_j)(Z_i)_{g(j)}=0
$$
on the edges of their complete bipartite graph. We can arrange all displayed coefficients nonzero and all the unknowns zero. Indeed choose two vertices in each of the two groups. On their four-cycle the product of the successive ratios must be one for a nonzero solution. This equality is a proper closed condition after denominators are cleared. Varying one $p_i$ changes the ratio of two independent linear forms $\delta_{ij},\delta_{ij'}$ by noncollinearity. Avoid one such equality for each pair of groups. Connectivity then forces every unknown for those groups to vanish. This proves $Z_i=0$ for all $i$ and then $y_{ij}=0$ by independence of $v_i,v_j$.

For a mixed slot $u\in U_0$ and $a_i$, the remaining equations are
$$
             v_i y_i(u)+p_i Z(u)_{g(i)}+\mathcal B_0(u,w_i)=0 ,
$$
where $Z:U_0\to C$ and $y_i:U_0\to k$ are graph variations, $w_i\in U_0'$ is the variation from $a_i$ into $U_0'$, and $\mathcal B_0$ is the column of the three original polar forms. Terms from additional cross coefficients involving $Z_i$ are already zero. Contract with a functional killing $v_i,p_i$. We can and do choose $p_i$ so that this functional gives a nonsingular polar pairing on $V_0$, by the choice of $v_i$. Since $U_0$ is half-dimensional and isotropic for that pairing, it pairs perfectly with $U_0'$. Hence $w_i=0$. Independence of $v_i,p_i$ forces all $y_i$ and $Z$ zero, as every group is present. This proves injectivity on all the other graph variables.

The finitely many general choices of $p_i$ just made work simultaneously for every geometric $U_0$. Failure of injectivity is closed on $\mathcal E\times\mathcal P$ by the rank condition in graph charts, which expresses injectivity on directions normal to the indicated Grassmannian inclusion. Projection to $\mathcal E$ is closed by projectivity of $\mathcal P$. Thus there is a nonempty open of extensions with the claimed local equations. The indicated copy of $\mathcal P$ is closed by the linear Grassmannian conditions, and is now also open by the local equations.

## 4. Smoothness of the extended intersection

For any projective vector of coefficients $\alpha\in\mathbb P^2$ the corresponding polar pairing on $V$ has corank at most $2h+4$. Indeed at most two of the added hyperbolic pairs disappear by noncollinearity. Thus the incidence of $\alpha$ and a projective vector $[w]\in\mathbb P(V)$ in this polar kernel has dimension at most $2h+5$. A singular point of the extended intersection on $\mathbb P(V)$ would belong to this incidence and would also have zero derivatives in the $\ell$ new directions for the chosen combination. For fixed $[w],\alpha$ these are $\ell$ independent linear conditions on the cross terms, since $w$ and $\alpha$ are nonzero. By $\ell>2h+5$ a general extension has no such point.

Off $\mathbb P(V)$ some new coordinate $z_i$ is nonzero. In its affine chart the variable terms include the constant $z_i^2$ and each linear coordinate multiplied by $z_i$, for each equation independently. They therefore supply all values and first derivatives. At a fixed point of this affine chart and a fixed projective $\alpha$, vanishing of the three equations and of the first derivatives of their $\alpha$-combination imposes $3+(2D+\ell-1)$ independent conditions. The point and $\alpha$ vary in dimension $2D+\ell-1+2$, strictly less. This excludes every such singular point for general extensions, including in characteristic two. Consequently the three equations cut out a smooth complete intersection. The locus is nonempty since the indicated planes remain.

The three individual forms can also be taken smooth. If necessary choose a new basis of their span. In even vector dimension, a nonsingular polar form on $V$ extends to a nonsingular one on $V\oplus C$ because $\ell$ is even. The first form already has nonsingular polar form on $V$. Hence for general extensions the combinations with nonsingular polar form constitute a nonempty open of the coefficient space, from which one can choose a basis.

## 5. Bounding the dimensions of larger planes

We first bound the family of common isotropic subspaces of dimension $D-k'$ in $V$ for the first two original equations. Here $0\le k'\le\ell$. Write $V=L\oplus L^*$ with $\dim L=D$. The first two forms are $\lambda(z),\lambda(S'z)$, where $S'$ is diagonal with all eigenvalues distinct outside the original $n$ coordinates, and those outside do not repeat any original eigenvalue.

Let the projection of the subspace to $L$ be $P$ of dimension $p$, and let the intersection with $L^*$ be $Q^\circ$. Thus $\dim Q=p+k'$, and polarization implies $P+S'P\subseteq Q$. Put $a=\dim(P+S'P)-p\le k'$.

On a coordinate graph chart $P$ is given by a matrix $Z$ from $p$ pivot coordinates to the other $D-p$ coordinates. Its defect $a$ is the rank of
$$
                   S'_{\rm out}Z-ZS'_{\rm in}.
$$
This linear transformation on matrices multiplies entries by eigenvalue differences. Its kernel has dimension at most $n^2$ because equal eigenvalues across the two sets of coordinates occur only inside the original part. The rank $a$ matrix locus has dimension $a(D-a)$, by choosing its image and a surjection to that image. Hence $P$ varies in dimension at most $a(D-a)+n^2$. The choices for $Q$ have dimension $(k'-a)(D-p-k')$.

For fixed $P,Q$ the lift is a map $P\to Q^*$. Choose a complement of $P$ in $Q$ with zero pivot coordinates. Values of the lift on that complement require at most $pk'$ parameters. The difference of two lifts with these same values is a bilinear form on $P$ which must be alternating by the first quadric. The second quadric forces it to have entries only between equal pivot eigenvalues. Indeed the $P$-component of $S'|_P$ under the chosen splitting of $Q$ is precisely $S'_{\rm in}$. Polarizing the second equation on the difference multiplies each alternating entry by the corresponding eigenvalue difference. This leaves at most $n^2$ more parameters. The entire family therefore has dimension at most
$$
        a(D-a)+(k'-a)(D-p-k')+pk'+2n^2
                        \ \le\ 2k'D+2n^2 .
$$

Now suppose a common $(D+1)$-plane in the extended space projects to a $t$-plane in $C$. Here $1\le t\le\ell$ by the perfect first pairing on $V$. Its intersection with $V$ has dimension $D-k'$ with $k'=t-1$. Allowing just the first two equations there gives the preceding upper bound. The projection and lifts require at most $t(\ell-t)+t(D+k')$ more parameters. For each fixed plane the mixed restrictions of the three equations between its intersection with $V$ and its $t$ new directions impose $3t(D-k')$ independent conditions on the variable cross terms. This follows by arbitrary restriction of bilinear forms on $V\times C$ to the two indicated subspaces.

The incidence dimension minus $\dim\mathcal E$ is therefore bounded by
$$
 2k'D+2n^2+t(\ell-t)+t(D+k')-3t(D-k')
 \ \le\ -2D+2n^2+5\ell^2<0 .
$$
This excludes all $(D+1)$-planes for general extensions. Larger planes would contain such a plane, and $D$-planes exist by construction.

All required nonempty opens in the same affine parameter space intersect, and over an infinite field their intersection has a rational point. The selected copy of $\mathcal P$ is open and closed in the scheme of largest planes, so its specified rank locus $X$ has the same property. $\square$
