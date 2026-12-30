# Collision rings for minimum tensor decompositions

This note gives local equations, Hilbert series and a Cohen–Macaulay criterion at **every** minimum list in the symmetric slice construction at the lower bound. Work over a field $k$ of characteristic zero. Use the notation and pivot theorem of [All shortest lists of a symmetric slice tensor](../ShortestListsAndSmoothPoints/Frames42.md). Thus
$$
 d\ge3,\quad e=d-1,\quad W\subseteq\operatorname{Sym}^e V,\quad
 s=\dim W>0,\quad Z=W^*,\quad C=\mathrm{id}_W\in Z\otimes W ,
$$
$$
             T=\sum_{p=1}^d C^{(p)},\qquad
             Y=\{[l]\in\mathbb P V:l^e\in W\}.
$$
The slot containing $Z$ in $C^{(p)}$ is $p$. Use the scheme inverse image for $Y$. For $H\le S_d$ write $\mathcal L_H$ for the scheme of ordered lists of $ds$ nonzero pure summands of $T$, each summand invariant under $H$. Whenever such lists exist they are shortest. The choices $H=1$ and $H=S_d$ give ordinary and weighted Waring lists respectively.

## 1. The formula

Take a rational point, extending scalars if necessary. In a pivot chart group the $ds$ labels into the connected components of the nonzero edge graph of [§3 of the chart theorem](../ShortestListsAndSmoothPoints/Frames42.md). Call these groups clusters. Each cluster uses a set of slots $J$ and has $|J|$ labels. It carries one point of $Y$. For each distinct point $y$ so obtained, let $m_y$ count the **clusters** carrying it. Set
$$
 c=\sum_y m_y,\qquad
 a=\dim L^H+ds-c,\qquad
 L=\ker\left(\bigoplus_p\operatorname{Hom}(Z,V)\to V^{\otimes d},\quad
           S\mapsto\sum_p S_p^{(p)} C^{(p)}\right).
$$
The action on $L$ permutes slots. Write $A_y=\mathcal O_{Y,y}$. For a local ring $A$ with residue field $k$, put $P_A(t)=\sum_{j\ge0}\dim_k(\mathfrak m^j/\mathfrak m^{j+1})t^j$.

**Theorem.** At the given point the local ring $B$ of $\mathcal L_H$ has series
$$
       P_B(t)=(1-t)^{-a}\prod_y\prod_{j=0}^{m_y-1}
               \left(P_{A_y}(t)+\frac{jt}{1-t}\right).            \tag{1}
$$
It is reduced exactly when every $A_y$ is reduced. It is Cohen–Macaulay exactly when every $A_y$ is Cohen–Macaulay and each $y$ with $m_y>1$ has either dimension one or local ring a field. It is regular exactly when all $A_y$ are regular and every repeated $y$ is an isolated reduced point with $m_y=2$.

In particular when $Y$ is a smooth curve the local multiplicity is $\prod_y m_y!$, the dimension is $\dim L^H+ds$, and every list scheme above is reduced and Cohen–Macaulay. With a smooth surface in place of the curve, any repeated point gives a failure of Cohen–Macaulayness.

## 2. Contracting the clusters over local rings

For an affine scheme $U$ define $R_m(U)$ over $U^m$ by scalars $w_{ij}=-w_{ji}$ for distinct indices with
$$
  w_{ij}(f_i-f_j)=0\quad(f\in k[U]),\qquad
  w_{ij}w_{ik}+w_{ji}w_{jk}+w_{ki}w_{kj}=0                       \tag{2}
$$
for triples of distinct indices in the second equation. Here $f_i$ denotes pullback in position $i$. For $y\in U(k)$ use the point $(y,\ldots,y;0)$.

**Local product.** Up to passage to open neighborhoods, the list at the given point is the product of $\mathbb A^a$ with $R_{m_y}(U_y)$ at the indicated points, for affine chart neighborhoods $U_y$ in $Y$. We prove the assertion with nilpotents.

Normalize all lines using the same functional. Write $h_{ab}$ for the original edge scalars of the pivot chart, satisfying the same equations as (2) for labels in distinct slots. Recall that each cluster $i$ uses each of its slots exactly once. Within a cluster the edges remain units, so the normalized lines agree, say $l_i$, and $h_{ab}=1/(u_b-u_a)$ with the $u$'s centered separately in each cluster. This gives $ds-c$ free variables on a configuration open. Edges between clusters at different residue lines vanish since some coordinate difference is a unit. Clusters at the same residue line have disjoint slot sets because each slot has a basis.

For clusters $i,j$ at that line the remaining edges have the exact expression
$$
                h_{ab}=\frac{w_{ij}}{1+(u_b-u_a)w_{ij}},
                 \qquad a\in i,\quad b\in j .                    \tag{3}
$$
Indeed choose one pair and solve this equation for $w_{ij}$, which vanishes at the point. The triple relation with one internal edge gives the same expression upon changing either endpoint. Explicitly, changing $a$ to $a'$ in its cluster changes $h_{ab}$ to $h_{ab}/(1+(u_a-u_{a'})h_{ab})$. All denominators are units. For three different clusters multiply by the three denominators in (3). The cubic terms cancel by addition of the three differences, leaving exactly the triple relation on the $w$'s. The line equations are precisely $w_{ij}(l_i-l_j)=0$. These imply every coordinate-ring difference in (2) by telescoping, also for inverses of units. Conversely substitution verifies all the equations.

We check the symmetry equations in this description. The $Z$ support of each term at the residue point is its cluster's slot set, necessarily a union of $H$-orbits. Thus the frames and dual bases in any one orbit agree up to their prescribed reordering over the full local ring. Denote by $y_b$ the dual basis vector at label $b$ in slot $q$. As in the pivot theorem replace the shear variables $S_q$ by
$$
                       D_q(y_b)=S_q(y_b)+u_b l_j,\qquad b\in j.
$$
Centering gives $D\in L$ and this change is invertible. At a term $a$ in cluster $i$, the factors inside its support are projectively
$$
                 y_b+D_q(y_b)-u_a l_i,\qquad b\in i .
$$
Their $Z$ components force $D$ to agree on slots in each orbit, by comparing the factors for all clusters there. Thus $D\in L^H$. Conversely, outside the support the factor is $l_i$ unless slot $q$ contains a label $b$ from another cluster $j$ at the same residue line. Such $b$ is unique. Multiplying the factor by the unit denominator of (3) gives
$$
                (1-u_a w_{ij})l_i+w_{ij}(y_b+D_q(y_b))
$$
because $w_{ij}(l_i-l_j)=0$. This too is independent of the slot within an orbit if $D\in L^H$. Projective equality on each orbit suffices since unit rescalings cancel under permutation. This proves the product assertion. The determinant and normalization conditions used are open, and the formulas and inverses are regular after shrinking.

## 3. A basis with coefficients on diagonals

Write $A=k[U]$ and $R_m$ for the coordinate ring of $R_m(U)$. Order the vertices $1,\ldots,m$. Take the monomials in $w_{ij}$, $i<j$, having at most one distinct smaller neighbor $i$ at each $j$, allowing arbitrary positive edge exponents. These are forests directed from larger to smaller vertices. Include the empty forest. For each monomial with forest $F$ the coefficients live in $A^{\otimes c(F)}$, one copy per connected component, isolated vertices included. Then **as a vector space** $R_m$ is the direct sum of exactly these terms.

For spanning use the triple relation to replace $w_{ij}w_{kj}$ for $i<k<j$ by a sum of terms each replacing one variable with larger endpoint $j$ by an edge with smaller maximum. The sum of the larger endpoints, counted with multiplicity, decreases. Along each edge the coefficients can be moved to either endpoint, giving the asserted diagonal coefficient ring.

For independence, for every partition $\pi$ set edges across blocks equal to zero, identify the $U$ coordinates within blocks and substitute $w_{ij}=1/(z_j-z_i)$ within blocks in independent indeterminates. This respects (2). Over $k$ the displayed reciprocal monomials are linearly independent. Indeed use partial fractions in the highest variable, with poles at distinct smaller variables and a constant term, and induct. This remains true with coefficients in a $k$-vector space. In a proposed relation test the finest partitions first, then proceed by decreasing number of blocks. Only forests refining $\pi$ survive and all strict refinements have already been disposed of. For forests of exact partition $\pi$ the full coefficient ring survives. Independence follows. In particular the product of all these substitution maps is injective even over nonreduced $U$.

Forgetting the last vertex is flat. Indeed the decomposition gives, as $R_{m-1}$-modules,
$$
       R_m=(R_{m-1}\otimes_k A)
                \ \oplus\!
                \bigoplus_{i<m,\ b\ge1} R_{m-1}w_{im}^b .          \tag{4}
$$
In the latter summands the last coordinate has been identified with vertex $i$. Multiplication by earlier variables respects these summands directly. At the point with all coordinates $y$ and all edges zero, the fibre over the preceding vertices is $U$ with $m-1$ affine lines attached at $y$, meeting only at that point. Scheme-theoretically each line variable annihilates the maximal ideal of $y$ and all the other line variables, by (2) and (4).

In (4) the maximal-ideal filtration at the indicated point is the sum filtration from the earlier vertices and $A$ on the first term, and the earlier filtration shifted by $b$ on each remaining term. Indeed monomial reduction preserves edge degree and coefficients vanishing at $y$ remain in the corresponding maximal ideals when transported to a root. Conversely products of the indicated orders lift by keeping coefficients on the roots. Taking associated graded dimensions gives
$$
      P_m=P_{m-1}\left(P_{A_y}+\frac{(m-1)t}{1-t}\right).
$$
Products at rational points multiply the series by tensoring the associated graded rings, so §2 gives (1).

## 4. Local properties

When $A_y$ is reduced, shrink to reduced $U$. All substitution targets are reduced by geometric reducedness over a perfect field, so $R_m$ is reduced. Conversely $U$ is a retract through the given point by taking all coordinates equal and edges zero. Products preserve both implications here.

By the depth and dimension formulas for flat local maps of Noetherian local rings, Cohen–Macaulayness is equivalent to that of the base and closed fibre together. Apply (4) repeatedly. For $m=1$ the requirement is Cohen–Macaulayness of $A_y$. With a positive number of attached lines the fibre is Cohen–Macaulay in dimension one if $A_y$ is Cohen–Macaulay of dimension one or is a field. Take the sum of a parameter on the curve, if present, and one coordinate per line. It is a nonzerodivisor by injection into the product of the curve and line rings. A zero-dimensional nonfield contributes a nonzero socle element in its maximal ideal killed by the whole maximal ideal of the fibre. If $\dim A_y>1$ the union with lines has components of different dimensions through the point, impossible for a Cohen–Macaulay local ring essentially of finite type over a field. This proves the criterion.

Finally (1) gives embedding dimension $m\operatorname{edim}A_y+\binom m2$ for a block of size $m$. Its dimension is $\dim A_y+(m-1)\max(1,\dim A_y)$ by flatness and the fibre description. Equality gives exactly the regularity criterion. For a smooth curve the factors in (1) are $(1+jt)/(1-t)$, proving the dimension and multiplicity formulas.
