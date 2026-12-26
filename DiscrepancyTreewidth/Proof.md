# Rank realization and discrepancy inequalities at treewidth two

Let $G$ be a finite simple graph with at least one vertex and treewidth at most two. Attach one more label $D$. The observations are all nonempty subsets of $\{D,i\}$ at vertices and of $\{D,i,j\}$ at edges. The width bound applies to $G$ before adding $D$.

**Theorem.** There is a uniform linear-size system of homogeneous linear equations in nonnegative variables, with bounded integer coefficients, with the following properties.

* Its integer solutions project exactly to the observed linear rank profiles over any field with more than two elements. Over the binary field the same holds upon excluding one explicit local pattern per triangle.
* Its real solutions project to the closed rank cone over every field, with no exclusions.
* For divisors given by weights one and two in linearly changed coordinates, one obtains an exact realization test at prescribed block sizes, and a polynomial-time validity test for arbitrary homogeneous linear inequalities with variable sizes. For unrestricted divisors over an algebraically closed field of characteristic zero the polynomial-time validity result still holds. Neither test of inequalities requires balance.

Ranks are $r(B)=\dim\sum_{i\in B} U_i$ for subspaces of a common finite-dimensional space, writing $D$ for both label and subspace. The closed cone means the closed conical hull. A profile may omit some observations by simply leaving those variables unspecified. We distinguish integer feasibility from polynomial-time linear programming over the reals.

The key point in passing from single triangles to general width two is that a pair of neighboring vertices shares **three** subspaces with the anchor. Their seven ranks alone need not determine their isomorphism class. One extra dimension does, and the same dimension can be retained throughout the local realization.

## 1. Three subspaces

Here is the elementary three-subspace classification, also known in terms of the $D_4$ quiver. A labeled triple in its span splits as a direct sum of the following configurations.

* A line belongs to precisely the spaces indicated by a nonempty subset $I$ of the three labels, with all other spaces zero on this summand.
* Three distinct lines lie in a plane, one for each label. Use the axes and diagonal.

To see this, split off the common intersection by a projection onto it. Then split off each pair intersection by a projection onto it killing the third subspace, possible since the common intersection is zero. These projections preserve all three subspaces. For the remaining pairwise disjoint spaces, the kernel of addition from their external direct sum projects injectively to each factor. The three images in the original span are two disjoint copies and their diagonal, after a choice of signs. Choosing a basis of the kernel gives the planes. Complements to these images in the three spaces contribute independent private lines since all addition relations have their components in the three images.

Write $m_I$ and $h$ for the line multiplicities and the plane multiplicity. Then the individual dimensions, pair intersection dimensions, common dimension and total span dimension are respectively
$$
 \sum_{I\ni i}m_I+h,\qquad
 \sum_{I\supseteq\{i,j\}}m_I,\qquad
 m_{123},\qquad
 \sum_I m_I+2h .
 \tag{1}
$$
These determine the multiplicities uniquely. First recover $m_{123}$ and the pair-only counts, then each $m_{\{i\}}+h$. Subtracting the total span dimension from the sum of these three latter numbers and the already recovered line counts gives $h$. Thus the seven sum ranks and common intersection dimension classify the triple on its span.

## 2. Triangle data

Complete $G$ to triangles on a tree of bags as detailed below. In a triangle orient the three edges cyclically. Use $ij$ for the set $\{i,j\}$ inside a rank. Introduce
$$
\begin{aligned}
 d&=r(D),&
 x_i&=r(i)+d-r(Di),&
 y_i&=r(Di)-d,\\
 p_e&=r(Di)+r(Dj)-d-r(Dij),&
 j_e&=r(i)+r(j)-r(ij) && (e=i\to j).
\end{aligned}
$$
Use one extra variable $x_e$ per unordered edge, **shared** by all triangles using it, just like the ranks on $\{D,i,j\}$. Set
$$
 s_e=x_i+x_j-x_e,\qquad a_e=x_e+p_e-j_e.
$$
All these variables are nonnegative.

Use two independent copies of (1) per triangle, with these prescribed dimensions and local unknowns as shown below.

| Triple | Individual | Pair intersection | Common | Span |
|---|---|---|---|---|
| $X$ | $x_i$ | $x_e$ | free | $s$ |
| $Y$ | $y_i$ | $p_e$ | $y$ | free |

Require $s\le d$ and introduce three local variables $k_e\ge0$ with
$$
\begin{aligned}
 a_e&\le\min(p_e,d-s_e),\\
 k_e&\le\min(a_e,y,d-s),\\
 a_e-k_e&\le p_e-y+s-s_e,\\
 k_e&\le\sum_{f\ne e} k_f .
\end{aligned}
\tag{2}
$$
The sum uses only this triangle. All inequalities are linear and can be written with nonnegative slack variables. For integer realization over $\mathbb F_2$ exclude exactly
$$
 y=d-s=1,\qquad k_1=k_2=k_3=1
 \tag{3}
$$
where the subscripts here enumerate edges. This is a genuine field distinction. In a plane take $D$ and the other three spaces to be four distinct lines. Their observed ranks cannot be realized over the binary field since all four lines are forced into the same plane by the three anchored triple ranks.

**Necessity.** Split the ambient space into $D$ and a copy of the quotient. Write $X_i=U_i\cap D$, $Y_i=(U_i+D)/D$. For some linear maps $f_i:Y_i\to D$ we have
$$
 U_i=\{(x+f_i(v),v)\mid x\in X_i,\ v\in Y_i\}.
$$
These triples have the dimensions in the table with $x_e=\dim(D\cap U_i\cap U_j)$. Write $S=\sum_i X_i$ and $Y_*=\bigcap_i Y_i$. The edge maps
$$
 R_e\colon Y_i\cap Y_j\longrightarrow D/(X_i+X_j),\qquad
 v\longmapsto f_j(v)-f_i(v)\bmod(X_i+X_j)
$$
have rank $a_e$. Indeed the kernel is the projection of $U_i\cap U_j$, of dimension $j_e-x_e$. Restricting to $Y_*$ and projecting to $D/S$ gives maps $C_e$ of ranks $k_e$ summing as maps to zero. Restriction and projection cost at most $p_e-y$ and $s-s_e$ ranks respectively. This proves (2), and three nonzero binary scalars cannot sum to zero.

## 3. Reconstruction over the exact field

Use the two decompositions (1) to realize the $X_i$ in an $s$-space $S\subseteq D$ and the $Y_i$ in a separate space. We first construct maps $C_e:Y_*\to D/S$ summing to zero with the required three ranks. Order the ranks as $K\ge u\ge v$, and let $t=u+v-K\ge0$. Work inside a $K$ by $K$ corner. Use $K-v$ diagonal positions with entries $(1,-1,0)$, $K-u$ with entries $(1,0,-1)$, and a $t$ by $t$ block on which all three maps are invertible and sum to zero. Unused entries are zero.

For fields of size greater than two the last block uses three nonzero scalars summing to zero times the identity. For the binary field and $t\ge2$ take $I,L,I+L$, with $L$ a direct sum of companion matrices for $z^2+z+1$ and $z^3+z+1$, since every integer at least two is a sum of twos and threes and neither polynomial vanishes at zero or one. If $t=0$ nothing is needed. If $t=1<K$, combine the last position with one preceding position. The required ranks on these two positions are $(2,2,1)$ up to permutation, supplied by $I,I+E_{12},E_{12}$. Finally if $t=K=1$, one dimension of the original rectangle is at least two by the exclusion (3). Use a single row or column containing, across the three maps, two independent vectors and their sum.

Now extend $C_e$ to $R_e$ in the sense of restriction and projection. In bases adapted on this edge, the $(d-s)$ by $y$ prescribed corner has an identity block of order $k_e$ and zeros elsewhere. Reserve those pivot rows and columns. The remaining row groups have sizes $b_0=d-s-k_e,\ b_1=s-s_e$ and column groups $c_0=y-k_e,\ c_1=p_e-y$. The first by first block must stay zero. By (2) the extra pivot count $\ell=a_e-k_e$ is bounded by
$$
 \ell\le\min(b_0+b_1,c_0+c_1,b_1+c_1).
$$
Put $\max(0,\ell-b_1)$ pivots in the first row group using distinct last-group columns, then the rest in the last row group using unused columns. Use distinct rows throughout and zero the other unspecified entries. This gives rank $a_e$.

Lift each $R_e$ to a map $\Delta_e$ into $D$. Their sum on $Y_*$ lands in $S$. Decompose that sum into maps into the $X_i$ using a linear section of addition. Subtract the $i$-th map from $\Delta_e$ on the edge leaving $i$, extending the correction by zero on the pair-only summand of $Y_i\cap Y_j$. This preserves $R_e$ and makes the lifted differences sum to zero on $Y_*$. Hence on $Y_*$ we can solve $f_j-f_i=\Delta_e$ by starting with zero and adding around the triangle. Each pair-only summand occurs in just one such equation, so set the tail value to zero and the head value to the prescribed difference. On the private lines and the individual lines of plane summands take zero maps. This works because the decomposition (1) gives the full edge intersections as direct sums of the common and pair-only parts. The resulting $U_i$ have all the required ranks by the kernel calculation and the prescribed quotient intersections.

## 4. Assembly and size

A width-two tree decomposition uses vertex bags of size at most three covering the edges, with the bags containing each vertex forming a nonempty connected subtree. A linear number of bags can be found in polynomial time. A graph of this width always has a vertex of degree at most two, by stripping any leaf bag contained in its neighbor and using a vertex private to a remaining leaf, or using the single bag. Delete any such vertex, joining its two neighbors if there are two. The result is a minor and retains the width bound, since in the two-neighbor case one contracts an incident edge. In the decomposition contraction just merges the two meeting subtrees. Reversing the deletions attaches one bag per vertex at a bag containing its remaining neighbors, or anywhere if there are none.

Contract adjacent duplicate bags. Complete every bag to a triangle, using distinct local zero spaces for missing vertices, prescribing ranks by ignoring dummy labels with empty rank zero. Ranks and $x_e$ for actual labels are identified on all shared observations, including added edges. Start at a root and glue the local realizations one bag at a time. The already present vertices of a new bag are precisely those in its parent intersection, at most two. If two, their subspaces together with $D$ are isomorphic on their span on the two sides by Section 1, since $x_e$ and the seven ranks match. With one shared vertex the two-space classification follows by splitting off the intersection, and with no shared vertex only $D$ is common. Identify the shared spans in the direct sum of the ambient spaces by quotienting by the graph of the negative isomorphism. Both spaces inject, preserving every earlier observation. This proves sufficiency. Necessity follows by reading the added observations from any actual realization.

There are constantly many variables and constraints per bag. The real projection is a closed rational polyhedral cone, generated by projections of integer solutions by clearing denominators. Even over the binary field, doubling any integer solution avoids (3). Thus all fields give the same closed cone. Linear programming decides validity of any rational homogeneous inequality in polynomial time.

## 5. Discrepancies

Use affine space with coordinate blocks of sizes $b_i\ge1$, including the anchor. Write $b(B)=\sum_{i\in B}b_i$. Observe log discrepancies $A(B)$ of a normalized divisorial valuation centered at the origin, restricted to the function fields of the indicated projections. Keep the original value scale, multiplying the primitive discrepancy by the restriction index.

First consider orders given in some linear coordinates by weights from $\{1,2\}$, with at least one weight one. The following is the exact test at specified sizes. Use the integer system above, including its field convention, and require
$$
 A(B)=2b(B)-r(B),\qquad b_i\ge r(i),\qquad\sum_i r(i)>0 .
 \tag{4}
$$
Indeed quotient the linear forms by the span $H$ of the weight-two variables and take ranks of the block images. In a selection of blocks take a basis starting with a basis of its intersection with $H$. The remaining forms have independent weight-one parts. All these initial forms are algebraically independent, so the restricted order is monomial in this basis, with exactly $b(B)-r(B)$ weight-two forms. Conversely, map each block of linear forms onto the corresponding subspace realizing the ranks. Use weight two on a basis of the combined kernel and one on a complement, nonempty by (4).

Here we use the elementary monomial formula. Positive integral weights give scaled discrepancy their sum. After removing their gcd, complete the primitive weight column to a unimodular matrix. Use its rows as exponents of a birational monomial substitution with first variable a parameter and the others units. Equal-order terms have distinct remaining exponents, so the parameter divisor gives the specified valuation. The logarithmic volume changes by a unit determinant, giving the formula. Invertible linear changes have constant nonzero Jacobian.

With variable sizes the closed cone for (4) is
$$
 A(B)=\sum_{i\in B}m_i+2\sum_{i\in B}r(i)-r(B),\qquad m_i\ge0 ,
 \tag{5}
$$
where $r$ ranges over the real rank cone. This polyhedral set contains (4). It suffices to obtain the modular rays and the contribution of any actual nonzero rank profile. The former follow by adding arbitrarily many weight-two forms to one block while retaining weight-one variables and rescaling. For the latter, repeat the rank arrangement by direct sum $N$ times, use sizes $\max(1,Nr(i))$ in (4), divide by $N$ and take the limit.

For all divisors in characteristic zero over an algebraically closed base, the closed cone is instead
$$
 A(B)=\sum_{i\in B}m_i+\sum_{i\in B}r(i)-r(B),\qquad m_i\ge0 .
 \tag{6}
$$
To obtain its generators, the same modular rays suffice. For a rank arrangement map blocks of sizes $r(i)+1$ onto the corresponding spaces with one extra coordinate per block mapping to a new independent private direction. The kernel on any selection has dimension $\sum_{i\in B}r(i)-r(B)$. Use weights $N+1$ on the combined kernel and one on a complement. The initial-form argument gives discrepancy $b(B)$ plus $N$ times this kernel dimension. Rescale and take the limit.

For the reverse inclusion, let $t$ be a uniformizer at the full divisor. Each nonempty restriction is divisorial up to scale. Indeed its value group is nontrivial and its residue transcendence degree is $b(B)-1$. Omitting coordinates lowers residue transcendence degree by at most their number since lifts of independent residues over the smaller residue field are algebraically independent over the smaller function field, by dividing a relation by a coefficient of least value and reducing. For the opposite bound a uniformizer together with independent residue lifts gives algebraically independent elements by least orders. Normalizing the affine model on these elements in the finite function field extension gives a discrete valuation ring over the generic point of the parameter divisor dominated by, hence equal to, the restricted valuation ring. Original coordinates are regular there, giving a model over the projected space by graph closure.

Write the coordinate differentials in a logarithmic lattice basis consisting of $dt/t$ and differentials of residue transcendence basis lifts at the full divisor. This is a basis by smoothness near the generic point in characteristic zero. The minimum order of the maximal minors for the columns of any selection is $A(B)$. Indeed the selected volume downstairs has logarithmic order equal to the discrepancy in the given scale, since passing to a logarithmic parameter differential adds one in primitive scale. Its logarithmic basis wedge stays primitive upstairs. A downstairs uniformizer is a unit times $t^e$, so its logarithmic differential has nonzero coefficient $e$ on $dt/t$ modulo $t$, and the remaining residue differentials stay independent by separability.

Complete as $K[[t]]$ for the residue field $K$ by the equicharacteristic coefficient field theorem. Take the image spaces of block columns modulo $t^N$, as $K$-spaces, for $N$ greater than all Smith orders of all selections. A Smith entry of order $a$ contributes $N-a$ to the image dimension. Hence the ranks are $r(B)=Nb(B)-A(B)$, in the common rank cone proved above. This gives (6) with $m_i=A(i)\ge0$, the nonnegativity following from integrality of the differential columns. Polyhedrality ensures closure. Both (5) and (6) therefore give polynomial-time validity tests by linear programming.
