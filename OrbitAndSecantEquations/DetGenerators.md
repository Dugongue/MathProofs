# Exponentially many independent generators at one point of the determinant closure

Over $\mathbb C$ let $X_d$ be the determinant orbit closure for size $d$. Let $Y_d$ be the border determinantal complexity locus at size $d$ among polynomials of degree at most four in $2d+1$ variables. We take the reduced defining ideals.

**Theorem.** For every sufficiently large $d$, each of the two varieties admits an affine linear section with defining ideal
$$
                       (T_1,\ldots,T_M)^N,
       \qquad M=\Omega(d^3),\qquad N\ge\exp(c d^2)
$$
for an absolute $c>0$. One can take the same $M,N$ and use homogenization to degree $d$ with unused variables for the passage from $Y_d$ to $X_d$.

Consequently at the point $T=0$ every local ideal generating family needs at least
$$
           \binom{N+M-1}{M-1}\ \ge\ \exp(\Omega(d^5))
$$
members. For polynomial generators that many members must have degree at least $N$. The lower bound applies to the number of linearly independent degree-$N$ terms on the section. It also applies to the number of minimal homogeneous generators in degrees **at least** $N$ for $I(X_d)$, since such a global family generates locally. No such cardinality statement is implied for set-theoretic definitions.

The construction uses a large finite collection of unramified subspace choices. Each choice tests proportionality of two variable arrays by a different scalar. Forgetting one array causes all the branches to specialize to a single point with the indicated ideal.

## 1. Finite choices with simple tangent behavior

Use the row of 64 conditions in [the Schubert lemma](SchubertLines.md), with $k$ a positive multiple of 32 and $U=\mathbb C[z]_{<2k}$. Put $h=k/2$, $w=k/32$. Write $E_j(u)$ for vanishing to order at least $j$ at $u$. Let $s$ be general, distinct from $1,\ldots,64$, and choose a general $H\in U^*$. For each solution $P$ of the Schubert problem, take
$$
 P_i=P\cap E_{k-h+w}(i),\qquad R=P\cap E_{k-1}(s).
$$
These have dimensions $h,1$ respectively. Put $L(p)=p^{(k-1)}(s)$. The $N$ scalars
$$
                      \beta_P=H(p)/L(p),\qquad 0\ne p\in R
$$
are nonzero and pairwise distinct.

Use the label construction in [the explicit point theorem](DetExplicit.md) for $P,P_i,R$, **omitting the last moving equation** and using instead the scalar $\beta_P$ below. Use the six reference singletons and forced extra singletons of [the local ideal argument](DetCircuits.md) so that the assignment of colors is unique up to global exchange. Use the dual labels of [the degree theorem](DetDegrees.md) to impose dimensions, with the fixed complementary second-color spaces of the explicit construction.

There is no infinitesimal motion of the indicated subspaces for fixed input, before adding tests involving $\beta_P$. Indeed a first-order motion of $P$ supporting $P_i$ of the required ranks satisfies all corresponding Schubert minors over the dual numbers, since the maps from $P$ into the ambient quotients have kernels containing the rank-$h$ direct summands $P_i$. These are the rectangular Schubert conditions in their rank-exact charts.
 In a Grassmann chart, an invertible minor of size $k-h$ reduces each such condition to vanishing of the remaining Schur complement. Transversality in the Schubert lemma forces $P$ constant to first order. Then the exact dimensions of the intersections force every $P_i$ and $R$ constant as well. The fixed second-color spaces and forced annihilators also have no first-order motions.

## 2. Repeating one scalar across a whole space

Let $m=k$. Introduce a new label $B=\mathbb C^m\oplus\mathbb C^m$ whose first-color subspace is required to have dimension $m$. Give it the usual dual label. On the second side prescribe the vertical subspace and its annihilator. Also add three labels $A_1,A_2,A_3$ each of dimension $m$ wholly on the first side, by forcing their second-color spaces to vanish with $m$ linear tests each.

On the labels for $R,B,A_1$ impose the trilinear test
$$
       \sum_{i=1}^m a_i\big(L(p)v_i-H(p)u_i\big)=0
$$
for $p\in R$, $(u,v)$ in the first-color subspace of $B$, and $a\in A_1$. This forces that subspace to be the graph of $\beta_P I_m$ since it has dimension $m$ and $L$ is nonzero on $R$. This reasoning also holds over the dual numbers, so the new spaces have no first-order freedom either. The graph complements the vertical subspace, as required for exact realizability.

Use arrays $T,X$ with $M=m^3$ entries each. On $B,A_2,A_3$ take the final single trilinear form
$$
                   \sum_{i,j,l} (T_{ijl}u_i-X_{ijl}v_i)b_j c_l.
$$
Here $b,c$ are vectors in $A_2,A_3$ respectively. The test on the second side is automatic. On the first side it gives exactly $T=\beta_P X$.

The sum of label dimensions is $O(k)$, including all auxiliary labels. Use $k=\Theta(d)$ small enough for the construction, adding extra pairs to fit any sufficiently large $d$. The affine linear map of $T,X$ obtained by the degree theorem is injective because each entry occupies a separate coordinate of the trilinear tensor and the constant marker tensor is nonzero. For either ambient variety write this map as $\Phi(T,X)$. We have the exact point condition
$$
           \Phi(T,X)\text{ belongs to the variety }
                      \quad\Longleftrightarrow\quad
                 T=\beta_P X\text{ for some }P .
$$
In particular the affine linear section $\Phi(T,0)$ is supported only at the origin.

## 3. The ideal after specialization

Let $\mathfrak m=(T_1,\ldots,T_M)$ using a flattened indexing, and $J$ be the polynomial ideal obtained by pulling the defining ideal back under $T\mapsto\Phi(T,0)$. For any ambient equation $G$ consider
$$
                       G(\Phi(\theta X,X)).
$$
It vanishes for every $X$ when $\theta$ is any $\beta_P$. The part of degree $j$ in $X$ has degree at most $j$ in $\theta$ and is zero for $j<N$. Its coefficient of $\theta^j$ is exactly the homogeneous degree-$j$ part of $G(\Phi(X,0))$. This proves $J\subseteq\mathfrak m^N$.

For the reverse inclusion use the analytic incidence of [the local ideal argument, Sections 2–4](DetCircuits.md) over $\Phi(0,0)$. The fiber consists of precisely the $N$ oriented choices just described and their swaps. Omit from the incidence in the chart of an oriented choice all first-side cubic coefficients for the final triple $B,A_2,A_3$. The remaining equations have injective derivative in the plane variables. Indeed their first-order solutions split by the constant marker matrix units exactly as in that argument, and the corresponding subspace tests before the final one have zero tangent kernel by Sections 1–2.

Solve a maximal square subsystem by the analytic implicit function theorem. Along $\Phi(T,X)$ this gives the fixed subspaces of the chosen branch, since the earlier tests are independent of $T,X$. The omitted coefficients on the implicit solutions therefore give analytic germs restricting to all entries of $T-\beta_P X$ after taking constant linear combinations. To see this, use the $u$ coordinates as basis coordinates on the graph in $B$ and fix one nonzero component of the marker tensor in the three slots. Ordinary changes of chart basis at this constant graph are invertible. These germs vanish whenever that branch chart contains a full incidence solution sufficiently close to the chosen pair.

For each $P$ select any one of these entry germs and take the product over the $N$ choices of $P$. By compactness and swap symmetry the product vanishes along the ambient variety near the base point. The analytic ideal and dehomogenization argument in the local ideal proof now puts its pullback in the completed ideal of the section. After setting $X=0$ we obtain every monomial of degree $N$ in the entries of $T$. Thus $J$ and $\mathfrak m^N$ agree after completion. Faithful flatness gives equality at the origin, and they agree trivially at all other maximal ideals by the support assertion. This proves the ideal identity globally.

Any generating family must therefore span $\mathfrak m^N/\mathfrak m^{N+1}$ after restriction, since coefficients of combinations act just by their constants in this quotient. A polynomial of degree below $N$ has zero image there because the substitution is affine linear. The required dimension is $\binom{N+M-1}{M-1}\ge (N/(M-1))^{M-1}$, giving the asserted lower bounds.
