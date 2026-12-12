# Recovering low-rank images with a logarithmic bound on the other mode

Consider a concise trilinear tensor on $X,Y,Z$ over $k=\mathbb F_q$. Put $A_y z=T(-,y,z)\in X^*$. Assume a basis of $Z$ exists such that each of its vectors $z$ has $\dim A_Y z\le s$, where $A_Y z=\{A_y z:y\in Y\}$. The basis is unknown. Write $N$ for dense input size.

**Listing theorem.** For any $1\le r\le\min(\dim X,\dim Z)$, a deterministic algorithm lists **exactly** the subspaces
$$
                 \{\operatorname{im} A_y\mid\operatorname{rank} A_y=r,\ y\in Y\}
                 \tag{1}
$$
in time $N^{O(r)}q^{O(r^2s)}$. The number of possible subspaces is at most $\binom{\dim Z}r q^{rs}$. There is no rank assumption on $Y$ in this statement. A single listed space may represent exponentially many arguments.

**Consequence for special-linear TI.** If $r$ is fixed and $s=O(\log_q N)$, then [TwoBases](TwoBases.md) extends to a constant bound on one mode and this logarithmic bound on the second. In fact it suffices that the spaces in (1) for ranks up to $r$ together span $X^*$, even if the corresponding arguments do not span $Y$. The reduction gives all joint determinant witnesses and counts using polynomially many ordinary TI decisions over the same fixed field. Neither hidden basis needs to be supplied.

The improvement comes from using coordinates for an ordered basis of the unknown image, then retaining only independent polynomial classes in each degree. Enumerating every monomial up to degree proportional to $s$ in a growing number of variables would lose the polynomial bound.

## 1. A small filtered calculation

Use indeterminates $t=(t_1,\ldots,t_l)$ and an auxiliary space $V$ with $d=\dim V>0$. Impose homogeneous-in-$v$ equations
$$
                  \langle b_j(t),v\rangle=0,\quad 0\ne v\in V,
$$
where $b_j$ are affine linear polynomials with coefficients in $V^*$. Let $H$ be the span of their linear parts. Suppose $V^*$ has some basis of elements $\lambda$ such that for each $\lambda$ all products
$$
                   \alpha(t)\lambda,\qquad \alpha\in L_\lambda^\perp
$$
belong to $H$, where $L_\lambda\le k^l$ has dimension at most $b$. These spaces and this choice of basis need not be known.

Take the graded module
$$
     G=(k[t]\otimes V^*)/(k[t]H+\textstyle\sum_i t_i^q k[t]\otimes V^*).
$$
Its sum of graded dimensions is at most $d q^b$ and it vanishes in degrees above $(q-1)b$. Indeed for each hidden generator only $\dim L_\lambda$ variables are needed after a linear change of coordinates, and all their $q$-th powers vanish. Sum the spanning bounds on the cyclic submodules. No splitting of the relations across generators is asserted.

Here are details for computing with this bound without ever constructing the full degree spaces. Maintain a chosen list of module monomials $S_j$ representing a basis for $G_j$ and reductions for multiplication of each representative by each variable into degrees through $j+1$. Lower degree terms in a reduction are kept separately. The reductions must preserve pairing with $v$ at every solution over $k$. Start with a coordinate basis of $V^*$ in degree zero.

At degree $j\ge1$ the candidates are formal pairs $t_i\otimes w$ for $w\in S_{j-1}$. Compute relations as follows.

* At $j=1$ use the given equations, retaining their constant terms.
* At $j\ge2$ use $t_i(t_h w)-t_h(t_i w)=0$ for $w\in S_{j-2}$, first reducing the inner product by the tables already obtained. Reduce products of lower terms using the existing tables. The only degree $j$ terms left are the formal pairs.
* At $j\ge q$ use $(t_i^q-t_i)w=0$ for $w\in S_{j-q}$, reducing the inside products in exactly the same way.

The top-degree rows give all defining relations in the candidate space. To see this inductively, in the free module every degree $j$ monomial can be written with one variable singled out. The kernel of forgetting that choice is spanned by exchanges of two outer variables, because any two possible choices on a given monomial are related by one such exchange. Relations already holding in degree $j-1$ are killed on passing to the candidate space, and the remaining new generators occur in degrees one and $q$. For $j>q$ the power relations are already consequences but including them is harmless. The exchange rows need only use representatives in $G_{j-2}$ because multiplication by either inner variable sends every preceding homogeneous relation to zero in $G_{j-1}$. This gives the asserted presentation.

Eliminate only on degree $j$, carrying along lower terms. Choose nonpivot columns for $S_j$ and solve the pivot products in terms of them and lower terms. Equality at solutions holds by induction. Rows whose top parts cancel may be discarded, since only this direction of validity is needed. When $S_j$ is empty the tables define multiplication operators on the direct sum of retained spaces through degree $j-1$. At every solution evaluation against $v$ is a nonzero common eigenvector for their duals with eigenvalues $t_i$. As in [TwoBases, Section 1](TwoBases.md), retain all nonzero successive eigenspace intersections and test each surviving assignment by linear equations for $v$. This recovers all possible $t$. The cost is polynomial in the equation description, $q$, $b$ and $d q^b$. Only the retained dimensions and their products with the number of variables enter the linear algebra.

## 2. A chart with many linear equations

Use
$$
          M=\operatorname{span}_{y\in Y}\bigwedge^r A_y
                       \ \le\ \bigwedge^r X^*\otimes V,\qquad
          V=\bigwedge^r Z^*.
$$
Compute this rational span as in [TwoBases, Section 2](TwoBases.md) in time $N^{O(r)}$ by expanding minors and reducing exponents as functions. For $W=\operatorname{im}A_y$ of dimension $r$, the matrix $\bigwedge^r A_y$ has rank one.

Choose a projection $\pi:X^*\to k^r$ onto any $r$ coordinate positions. We seek those $W$ for which $\pi|_W$ is bijective. Use variables for the $r$ columns $t_i\in X^*$ of its inverse, with $t$ now denoting all their scalar entries. Let $C_i: \bigwedge^r X^*\to X^*$ be contraction with all coordinate rows of $\pi$ except row $i$, with the sign chosen so that
$$
        C_i(t_1\wedge\cdots\wedge t_r)=t_i
                       \quad\text{when }\pi t_j=e_j.
$$
Compute the space $M'$ which is the image of $M$ under the linear map with components $C_i\otimes 1$. Thus $M'\le (X^*)^{\oplus r}\otimes V$. Use as equations
$$
             t\otimes v\in M',\qquad (\pi t_i-e_i)\otimes v=0 .
$$
The first equations are obtained from the annihilator of $M'$. Any required inverse basis occurs in a solution, since the rank-one exterior map is a wedge of this basis times a nonzero factor in $V$.

For the hidden basis generator $\lambda=z_1\wedge\cdots\wedge z_r\in V^*$ made of distinct members of the promised basis of $Z$, the corresponding column of $M'$ is contained in
$$
                  L_\lambda=(A_Y z_1+\cdots+A_Y z_r)^{\oplus r}.
$$
Indeed each contraction of a wedge is a combination of its factors. Hence $\dim L_\lambda\le r^2s$ and all the required linear parts belong to the first equations. Apply Section 1 with $b=r^2s$ and $d=\binom{\dim Z}r$. This is where using $r$ linear contractions together saves the exponential dependence on $s^r$ of a direct calculation with general exterior coordinates.

For a candidate space $W$ solve the linear equations $A_y Z\subseteq W$ for $y$. On that solution space test if an $r$-minor of $A_y$ is nonzero as a rational-point function. Expand each minor in coordinates on the solution space and reduce powers as before. Nonzero reduced polynomials are detected exactly by interpolation. A witness is obtained by successively specializing variables to retain a nonzero reduced polynomial, trying all field values. This removes every extra candidate. All charts and all minors together still have cost $N^{O(r)}q^{O(r^2s)}$. The cardinality bound follows separately by choosing $r$ hidden columns spanning $W$. Each has at most $q^s$ possible values.

Because the list after filtering is exact, on promised inputs it is independent of every chart and elimination choice. On an arbitrary target abort and reject if any prescribed computational size bound fails. An isomorphic target inherits the same promise. To use only the computed spanning test on the source without the structural promise, one should ensure that the degree calculations also succeed for any target chart arising after a change of basis, or keep the structural hypothesis as we do here.

Finally, assemble a spanning set in $X^*$ by taking all vectors in the listed spaces and use the basis pinning argument of [TwoBases](TwoBases.md). This proves the consequence. The method does not remove the dependence on the first rank $r$. In particular the $\binom{\dim Z}r$ column generators alone can exceed any polynomial bound.
