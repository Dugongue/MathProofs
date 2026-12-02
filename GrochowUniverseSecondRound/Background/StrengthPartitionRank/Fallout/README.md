# An unbounded strength gap at fixed tensor order

For every field and every positive integer $m$, an explicit five-block multilinear form $F_m$ has
$$
\operatorname{str}(F_m)\le 3m,\qquad
\underline{\operatorname{pr}}(F_m)=\operatorname{pr}(F_m)=4m.
$$
Here $\operatorname{str}$ counts products of positive-degree homogeneous polynomials, and $\operatorname{pr}$ requires complementary nonempty sets of blocks in each product. Border partition rank $\underline{\operatorname{pr}}$ is defined by Zariski closure after passage to an algebraic closure. The block dimensions are polynomial in $m$. In particular the additive gap grows at fixed order and persists under degeneration.

A rank-preserving way to split a block extends the construction to every fixed order $d\ge5$. The same operation transfers NP-hardness of both partition rank and border partition rank from dense cubic tensors to every fixed order $d\ge3$.

## The five-block forms

Fix $N=3m(4m-1)+1$. Use four row blocks $X_i$ and one column block $Y$. For each copy $c\in[m]$ put $x_{ic}\in K^N$ and $s_{ic}\in K^3$ in $X_i$, and put independent vectors $y_{ic}\in K^N$ in $Y$. The dimensions are $m(N+3)$ in each row block and $4mN$ in the column block. Let $P_c$ be the $4\times4$ matrix whose row $i$ is
$$
(x_{ic}\cdot y_{ic},\,s_{ic,1},\,s_{ic,2},\,s_{ic,3}).
$$
Define $F_m=\sum_{c=1}^m\det P_c$. Every determinant monomial is linear in each of the four rows and uses the column block once.

Write $C_1,\ldots,C_4$ for the columns of one $P_c$ and set
$$
\omega(u,v)=u_1v_2-u_2v_1+u_3v_4-u_4v_3.
$$
The symplectic identity, with $b_{ij}=\omega(C_i,C_j)$, is
$$
\det P_c=b_{12}b_{34}-b_{13}b_{24}+b_{14}b_{23}.
$$
It follows by expansion over $\mathbb Z$ and applies in every characteristic. Column $1$ is quadratic and the other columns are linear, so each displayed product has degrees $3$ and $2$. This gives the strength bound. Laplace expansion along column $1$ gives four partition products per copy and the upper bound $4m$. A related three-product determinant expansion is given by [Lampert and Moshkovitz, Theorem 16](https://drops.dagstuhl.de/storage/00lipics/lipics-vol362-itcs2026/html/LIPIcs.ITCS.2026.90/LIPIcs.ITCS.2026.90.html).

## Two facts about slice rank

For a trilinear form, every nontrivial cut isolates a block, so partition rank is slice rank. A bound of $r$ on slice rank is equivalent to the existence of a product of three subspaces on which the tensor vanishes and whose codimensions sum to at most $r$. In one direction, take the kernels of the linear factors in a slice decomposition. In the other, choose coordinates adapted to the three subspaces. Every surviving monomial of a tensor vanishing on their product uses at least one complementary coordinate, and grouping by one such coordinate gives the decomposition. The bound defines a Zariski-closed set, by taking the incidence of these subspaces in products of Grassmannians and projecting to tensor space. The possible codimension triples form a finite set.

A direct sum of $q$ nonzero scalar multiples of the alternating $3\times3$ determinant has slice rank $3q$. For the lower bound, order the three coordinate sets by copies, increasing in the first block and decreasing in the second. Within each copy order the three coordinates increasingly in every block. The support is an antichain in the product order, since different copies have opposite orders in two blocks, and the support entries within a copy have constant coordinate sum. For subspaces as in the characterization above, choose echelon bases with the least index as pivot. If a support triple consisted only of pivots, evaluating on the corresponding basis vectors would give its nonzero coefficient, because any other triple arising in the evaluation is strictly larger in the product order. Consequently the omitted pivots cover the support. The three cyclic permutation triples in each copy are pairwise disjoint in every coordinate, so at least $3q$ omissions are needed. The upper bound is expansion along any one block. This is the antichain argument of [Sawin and Tao](https://terrytao.wordpress.com/2016/08/24/notes-on-the-slice-rank-of-tensors/). It also follows from [Gowers's slice-rank direct-sum theorem](https://arxiv.org/abs/2105.08394).

## The border lower bound at order five

Work over an algebraic closure $K$. Suppose that $F_m$ has border partition rank at most $r<4m$. We may choose a witnessing series $G(t)$ reducing to $F_m$ and having $r$ partition products over $K((t))$ on a fixed list of cuts. This is the usual curve-selection formulation. There are finitely many cut lists, so one parametrized image has closure containing $F_m$. Compactify the parameter space and take the graph closure. A curve through a point over $F_m$ with generic point in the graph, followed by normalization and completion, gives integral tensor coefficients and Laurent-series factors. For this use of curve selection in partition rank, see [Baily and Danelon, Section 4.1](https://arxiv.org/html/2610.28792v1#S4.SS1).

For each row $i$, let $r_i$ count the cuts keeping $X_i$ and $Y$ together, and $e_i$ count cuts with the side exactly $\{X_i,Y\}$. We will show
$$
r_i+2e_i\ge 3m.
$$

Fix $i$. Restrict the coordinates so that only $x_{ic},y_{ic}$ remain in the active pair $X_i,Y$, and only the triples $s_{jc}$ remain in the three passive rows $j\ne i$. The special tensor becomes, up to a uniform sign,
$$
\sum_{c=1}^m(x_{ic}\cdot y_{ic})\det(s_{jc})_{j\ne i}.
$$
We now eliminate every product whose cut separates the active pair. In each such product choose the factor on the side with at most one passive row. Fix a copy $c$ in the active endpoint on that side. To make the factor vanish identically in its other arguments imposes at most $3m$ linear equations on the $N$ coordinates of the endpoint vector, since a passive row has dimension $3m$. Accumulate these equations separately for the two endpoints and separately for each copy. The combined codimension of the two endpoint kernels for any copy is at most $3mr<N$.

These kernels are subspaces of $K((t))^N$. For a subspace $U$, the intersection $U\cap K[[t]]^N$ is a free direct summand of rank $\dim U$. The quotient is torsion-free by saturation and finitely generated over the discrete valuation ring, so it is free. It follows that the kernel reductions have the same dimensions as the generic kernels. Since their dimensions sum to more than $N$, the standard pairing is nonzero on some pair of residue vectors. Lift the vectors along the two kernels and rescale one by a unit to obtain dot product $1$.

Map each copy coordinate in each active endpoint to its chosen vector in that copy. These maps are integral in $t$. They kill every split product over $K((t))$, and preserve the target as
$$
\sum_{c=1}^m u_c v_c\det(s_{jc})_{j\ne i}
$$
up to sign, with $u,v$ the two copy vectors. Regularity of the maps ensures that reducing the restricted series gives this special tensor.

Set $v=(1,\ldots,1)$. The $e_i$ exact-pair products now have linear factors in $u$. If $e_i\ge m$, the desired inequality holds since $r_i\ge e_i$. Otherwise take their common kernel. Its saturated reduction has dimension at least $m-e_i$, so at least $m-e_i$ coordinate functionals are nonzero on it. Over the infinite algebraic closure, choose a vector avoiding all the corresponding coordinate hyperplanes and lift it to an integral $u(t)$ in the generic kernel. This removes the exact-pair products and leaves, at the special fiber, a direct sum of at least $m-e_i$ nonzero scalar multiples of the alternating cubic determinant.

The remaining generic products use proper nonempty cuts of the three passive rows, hence are slices. There are at most $r_i-e_i$ of them. Closedness of slice rank and the cubic lower bound give $r_i-e_i\ge 3(m-e_i)$, as required.

Orient each original cut by its side containing $Y$, and write $A$ for the set of row blocks on that side. The cut contributes $|A|$ to $\sum_i r_i$ and contributes $2$ to $2\sum_i e_i$ exactly when $|A|=1$. A proper cut has $|A|\le3$, so its total contribution is at most $3$. Summing over the four rows gives
$$
12m\le \sum_i(r_i+2e_i)\le 3r,
$$
contrary to $r<4m$. This proves the claimed border rank, and thus the ordinary partition rank, over every field.

## A smaller strength-three example

For $m=1$ the wire dimension can be lowered to $N=4$. This gives row dimensions $7$ and column dimension $16$. Suppose a border decomposition used at most three cuts. Since the form is nonzero, its cut list is nonempty. Choose an active row $i$ with no exact-pair cut and with at least one split cut. If an exact-pair cut exists, choose a row with no such cut, which must be split by that existing exact-pair cut. If none exists, any proper cut separates $Y$ from at least one row.

After the active-row restriction, call a split cut empty on a passive side when one of its sides contains no passive row. If any such cuts occur, kill all of them. For each, the factor on its empty side is linear in its active endpoint and imposes at most one equation. If none occurs, kill one split cut by choosing its side with just one passive row, which imposes at most three equations. Thus the combined endpoint codimension is at most three. Use the saturated pairing argument with $N=4$. After contracting the endpoints, every surviving factorization induces a proper nonempty cut of the three passive rows. At least one term has been killed, so there are at most two slices in the generic cubic, contrary to the limiting alternating cubic determinant. This proves border and ordinary partition rank $4$ for the smaller example.

For completeness, the strength is exactly $3$ for this smaller example. The following argument also gives $\operatorname{str}(F_m)\ge 2m+1$ for the larger family. Over an algebraic closure, the preimage $S_c$ of rank-at-most-two matrices under $P_c$ is irreducible of codimension four. To see this, let $z_{ij}$ be abstract matrix coordinates. Replace $s_{ic}$ by the corresponding $z$ coordinates and write each pairing relation in the form
$$
x_{ic,2}y_{ic,2}=z_{i1}-\sum_{a\ne2}x_{ic,a}y_{ic,a}.
$$
Monic division gives a free basis over the matrix coordinate ring, using exactly the monomials avoiding the four disjoint leading products. It continues to give a free basis over the coordinate domain of the rank-at-most-two variety. Multiplication by the product of the $x_{ic,1}$ is injective since it sends basis monomials to distinct basis monomials. Inverting that product solves for the four $y_{ic,1}$ and gives a polynomial localization over that domain. Thus the pulled-back ideal is prime. The rank-at-most-two variety has dimension $12$ in matrix space of dimension $16$, by the rank-two pivot chart or the rank factorization. The pairing fibers on the localization have dimension $4(2N-1)$, giving the asserted codimension four.

The ideal of the matrix rank-at-most-two variety has no nonzero polynomial of weighted degree at most two when the first column has weight two and the other columns weight one. Indeed, restrictions to coordinate subspaces on at most two entries detect every coefficient of such weight, and each subspace lies in the rank-at-most-two variety. The ideal is homogeneous for these weights by column scaling. Consequently the pulled-back ideal has no nonzero polynomial of total degree at most two. The same holds for the ideal of $\prod_c S_c$, by taking the sum of these ideals in the disjoint copy variables. Over the algebraically closed field the product is irreducible and this sum is its prime ideal.

If every derivative of $\det P_c$ vanishes, either the point lies in $S_c$ or at least one whole pair $x_{ic},y_{ic}$ is zero. In fact rank four is excluded by the cofactors of the linear columns. At rank three a nonzero cofactor in a linear column also excludes the point, and a nonzero cofactor in column $1$ forces both dedicated endpoint vectors to vanish. Each such coordinate subspace has codimension $2N>4$. Since the inputs of the copies are disjoint, the common derivative zero locus of their sum lies in the union of products of these sets. The only possible component of dimension at least the ambient dimension minus $4m$ is $\prod_c S_c$.

A decomposition with at most $2m$ products would have a common factor-zero locus with a component of codimension at most $4m$, by the height bound. All derivatives vanish there, so that component must equal $\prod_c S_c$. In each quintic product some nonzero factor has degree at most two, contradicting the ideal's degree bound. This adapts the determinant argument of [Chen and Zhao, Lemma 6.2](https://arxiv.org/html/2607.21015v1#S6).

## Rank-preserving increase of tensor order

Let $T$ be any multilinear form and choose one block $A$ of it. Replace $A$ by two blocks $A'=A\otimes K^n$ and $B=K^n$, and substitute $a=(\mathrm{id}_A\otimes b^{\mathsf T})a'$ in $T$. Denote the resulting tensor by $T^+$. Put $D$ equal to the product of the dimensions of all old blocks other than $A$, and choose $n>D$ times the smallest old block dimension. Assume all block dimensions are positive.

Every old cut lifts by keeping $A',B$ together. Conversely, in any decomposition of length $r\le\min_i\dim A_i$ of $T^+$, each product splitting $A',B$ has a factor on the $B$ side with at most $D$ coefficients linear in $b$. Choose a common nonzero kernel vector $b$ for all these factors, which exists by $n>rD$. For any $c\in K^n$ with $b\cdot c=1$, restrict $a'=a\otimes c$ and fix $B=b$. This recovers $T$ and removes all split products. The bound on $r$ is harmless since any old tensor can be expanded along a smallest block. Hence $\operatorname{pr}(T^+)=\operatorname{pr}(T)$ over every field.

For border rank over the algebraic closure, write $V_r$ for the old closed locus of border partition rank at most $r$. For an arbitrary tensor $S$ in the larger space and a projective point $[b]$, require the contraction given by $B=b$ and $a'=a\otimes e_j$ to lie in $V_r$ for each standard basis vector $e_j$ of $K^n$. These are closed homogeneous conditions in $b$ since $V_r$ is closed and conical. The incidence projects to a closed set by projectivity. It contains every $S$ of rank at most $r$, by the kernel argument, and so contains their closure. For $S=T^+$ some $b_j\ne0$, so the incidence requires $b_jT\in V_r$, which yields $T\in V_r$. The reverse implication follows from the linear lifting map. This proves equality of border ranks.

Iterating this operation on the active column block of the quintic family preserves the strength upper bound as well. In each determinant product the factor using that column is homogeneous of degree one in it, and the other factor omits it. Substitution therefore raises the degree of the first factor uniformly and preserves homogeneity. The dimensions stay polynomial in $m$ for each fixed order.

## Consequence for rank computation

Deciding whether a dense cubic tensor has slice rank at most a given threshold is NP-hard, by the reduction from antichain hypergraph vertex cover over a fixed field. That reduction uses binary tensor entries. For cubic tensors slice and partition rank agree, and the border locus agrees with the ordinary one over the algebraic closure by the closedness argument above. The same antichain certificate gives the same cubic rank over the original field and its algebraic closure. [Bläser, Ikenmeyer, Lysikov, Pandey, and Schreyer, Section 8.1](https://arxiv.org/abs/1911.02534)

The order-raising operation preserves binary entries. Its output dense length is the old length multiplied by $n^2$, and one can take $n$ at most one plus the old dense length. Thus at every fixed order $d\ge3$, deciding partition rank and deciding border partition rank are NP-hard on binary input. Over any fixed finite field, the ordinary problem lies in NP. A certificate lists the cuts and the coefficient arrays of the factors, which can be checked entry by entry. It is consequently NP-complete in that setting.

## Verification and scope

Lean checks the [determinant identity](../Counterexample/DeterminantPfaffian.lean) and the [finite inequality on cuts](FiveBlockCapacity.lean). The geometric and linear-algebraic arguments above supply the written proof. At a fixed order $d$, projecting any strength decomposition onto block degree $(1,\ldots,1)$ gives $\operatorname{pr}\le\binom{d}{\lfloor d/2\rfloor}\operatorname{str}$, by counting the complementary subsets available to a homogeneous factor of given degree. The family here proves an unbounded additive gap and a ratio at least $4/3$.
