# Completing a projective rank-one section by isolated points

We work with ordinary three-way tensors. All vector spaces are finite dimensional. A square of a column $x$ means $xx^{\mathsf T}$, with no complex conjugation. A rank-one matrix has the form $uv^{\mathsf T}$. All statements about schemes can be read after scalar extension to an algebraic closure.

## Extension theorem

Let $A$ be a matrix subspace, with a hyperplane $K$ having a basis of $s$ matrices of ranks at most $h$. Choose $l\ge3$ with $l^2-3l+2\ge h$. There is a larger matrix subspace $W$, formed by adding $3l$ rows and $3l$ columns for each basis element, such that

* $W$ meets the original matrix block exactly in $A$.
* There are $2l^2s$ specified independent rank-one matrices spanning a hyperplane of $W$ which meets $A$ exactly in $K$.
* The projective rank-one section of $W$ is the disjoint union, **as a scheme**, of the original projective rank-one section of $A$ and those $2l^2s$ reduced rational points.

The construction works over every field. For symmetric $A$ in characteristic different from two one may make $W$ symmetric and all specified matrices squares. It is polynomial time over rational input and fixed finite fields. The proof uses a tripartite incidence configuration. In particular the subspace to be covered need not be a kernel of a row projection. A single linear functional suffices.

### The configuration

Use coordinates in three groups of $l$ indexed by $\mathbb Z/l$. Form $2l^2$ triples
$$
 P_{ij}=(i,j,i+j),\qquad N_{ij}=(i,j,i+j+1).
$$
Write $y_f$ for the column with a one in each selected coordinate and zeros elsewhere. Write $Y$ for the matrix of these columns and $J$ for the diagonal of signs, positive on $P$ and negative on $N$.

We have $YJY^{\mathsf T}=0$. Every pair of coordinates in different groups occurs twice with opposite signs, and each single coordinate occurs equally often with either sign. The resulting relation among the squares is unique up to scaling. Indeed coefficient cancellation at the pairs forces opposite values on adjacent triples, and the graph joining triples which agree in two places is connected. Each $P_{ij}$ is adjacent to $N_{ij},N_{i-1,j},N_{i,j-1}$. Contracting the first set of edges gives the connected square grid on the torus.


The span of these squares contains exactly their projective rank-one points. Symmetry makes each such point a square up to scalar. Within each group off-diagonal entries vanish. Differences of group sums annihilate the matrices on the left. Thus the vector has exactly one nonzero entry in each group with the same value, normalized to one.

Suppose a missing triple $(a,b,c)$ gave such a point. In the adjacency graph delete the three edges belonging to its three pairs. The remaining graph is connected. To see this, contract all surviving $P_{ij},N_{ij}$ matching edges. Only the pair at $(a,b)$ is left uncontracted. Away from this cell the deleted grid edges are in row $a$ and column $b$, one in each. All intact rows other than $a$ and columns other than $b$ together connect every other cell. Each of the two uncontracted vertices is attached to that grid because neither of the other deleted edges touches either vertex, by the missing-triple hypothesis. Connectivity again forces alternating coefficients. They give zero even at the three deleted pairs, a contradiction. This works in characteristic two as well.

In a projective matrix chart with a diagonal pivot normalized to one, the two-rowed minors and symmetry identify the matrix scheme with squares of vectors having that coordinate one. At a displayed point the within-group equations kill all first-order changes of unused coordinates. The group sums kill the rest. Thus the projective section is reduced at every displayed point.

### Lifting the unique relation

Put $N=l^2$. The signed form with matrix $J$ is nondegenerate on $k^{2N}$. The row space $U$ of $Y$ is totally isotropic of dimension at most $3l-2$ by the two group-sum relations. In $U^\perp/U$ the induced form is nondegenerate of dimension at least $2h$. Choose matrices $P,Q$ each with $h$ rows in $U^\perp$ satisfying $PJQ^{\mathsf T}=I_h$, by choosing independent classes and their duals. For a prescribed matrix $M=LR^{\mathsf T}$ of rank at most $h$, pad this factorization with zero columns and use $X=LP$, $X'=RQ$. Then
$$
 XJX'^{\mathsf T}=M,\qquad XJY^{\mathsf T}=X'JY^{\mathsf T}=0 .
$$


For symmetric data in characteristic different from two, take a symmetric rank factorization $M=LCL^{\mathsf T}$ with $C$ symmetric of size $h$ after padding. One obtains this by taking a basis of the image and applying a left inverse on both sides. We may choose $P,Q$ with both self-pairings zero. In fact the subspace $F$ of vectors equal on matched positive and negative coordinates satisfies $F^\perp=F$. The image of $F\cap U^\perp$ in $U^\perp/U$ has dimension $N-\dim U$ by the rank of the pairing of $F$ with $U$. Choose the rows of $P$ there. After choosing duals, replace $Q$ by $Q-\frac12(QJQ^{\mathsf T})P$. Set
$$
 X=X'=L(P+\tfrac12 C Q).
$$
This gives the same identities. These operations use rational linear algebra of polynomial bit size by minor bounds, with a bounded number of successive elimination stages. For fixed $h,l$ and a fixed finite list of integer matrices in small coordinate blocks the lifts may be chosen once over the rationals.

### Assembly and scheme structure

For each basis element $M$ of $K$ take a separate pair of auxiliary row and column blocks. With subscripts denoting columns, form
$$
 B_f=\binom{X_f}{y_f}\binom{X'_f}{y_f}^{\mathsf T},
$$
padding all other auxiliary blocks by zero. Write $B$ for the span of all these matrices over all basis elements. Their signed sum in each block is precisely its prescribed $M$. Conversely vanishing of the auxiliary diagonal blocks forces the coefficients in each block to be proportional to the unique relation. It also kills the mixed blocks by the identities above. Independence of the $M$ proves independence of all the $B_f$ and gives $B\cap\text{(original block)}=K$. Set $W=A+B$. Its dimension is $r=2l^2s+1$.


A rank-one point with all auxiliary diagonal blocks zero lies entirely in the original block, since its mixed blocks also vanish. Scheme-theoretically, near a pivot in the original block write the rank-one matrix as the normalized pivot column times the normalized pivot row. The ideal generated by their auxiliary coordinates is contained in its square, because mixed entries are fixed linear combinations of auxiliary diagonal-block entries. At any point of the original section this ideal vanishes in the local ring by Nakayama's lemma. The remaining equations are exactly those of the original section.

If an auxiliary diagonal block is nonzero, the off-block zeros force all the other auxiliary coordinates to vanish. In a normalized diagonal chart that block is one of the reduced squares just classified. Both mixed blocks are uniquely determined by it. They determine the original portions of the two vectors via the pivot. This works in the local ring as well, so the point is reduced and is exactly the indicated $B_f$. This proves the theorem.

## The test for limits and powers

In this section let $W$ be any $r$-dimensional matrix space with precisely $b<r$ projective rank-one points, all reduced, over an algebraically closed field. A tensor with a basis of $W$ as its $r$ slices has **border cactus rank greater than $r$**, and after every positive grouped power $a$ the bound is strictly greater than $r^a$. These assertions also hold for ordinary border rank. We include details for use with the extension theorem.

### Why finite schemes cannot repair the deficit

Let $\Sigma$ be the two-factor Segre in the projective matrix space. Form the homogeneous coordinate ring modulo the two-rowed minors and the linear equations of $W$, without saturating. If border cactus rank is at most $r$ and the third flattening has rank $r$, the dimension of every degree $d\ge1$ part is at least $r$.

First suppose the tensor lies in the span of a finite scheme $Z$ of length at most $r$ on the three-factor Segre. Linear forms on matrices restricted through projection to the first two factors have image of dimension at least $r$. Indeed every form vanishing on $Z$ after this pullback annihilates all slices, by multiplying it by every third-factor linear form. The dimension is at most the length of $Z$, so equality holds throughout. In particular those forms have kernel exactly $W^\perp$.


A linear form nonzero at all support points trivializes the pulled-back line bundle. Multiplying by its $(d-1)$-st power gives surjectivity in degree $d$, and the restrictions factor through the stated quotient. For each $d$ the dimension lower bound is closed on the full-flattening open set. In matrix charts for $W$, take the rank bound on the degree-$d$ multiples of its equations and of the minors. Thus the same bound holds in the closure. But the eventual Hilbert function of a finite reduced projective section equals its cardinality. Equivalently saturation changes only finitely many degrees, and products of separating linear forms interpolate all values on a finite reduced set. This contradicts $b<r$.

### The finite-section product rule

For two spaces $W,V$ with finite reduced rank-one sections, the grouped space $W\otimes V$ has precisely the pairwise products as its rank-one section, again reduced. Write a rank-one matrix as $x_{ik}y_{jl}$ with $i,j$ the first position and $k,l$ the second. For fixed $k,l$ its submatrix lies in $W$. If the columns $x_{\cdot k}$ spanned more than one dimension, holding a nonzero $y_{\cdot l}$ fixed and varying the linear combination of these columns would give a projective line in the section. Likewise for $y$. Thus both split as products and the two resulting rank-one matrices belong to $W,V$ by contraction.

For the tangent assertion use a pivot $x_{i_0 k_0}=y_{j_0 l_0}=1$ over the dual numbers. Taking $k_0,l_0$ fixed forces the pivot columns of the two arrays to be constant by reducedness of the first section. Vary $k$ with $l=l_0$. Every first-order change of $x_{\cdot k}$ times $y_{\cdot l_0}^{\mathsf T}$ lies in $W$, so the change lies along the fixed column by the same no-line argument. Its pivot coordinate is constant by the second section, hence the change is zero. The other array is identical in reasoning. Iteration gives $b^a$ reduced points. Apply the preceding Hilbert-function argument at each power.


Over a nondiscrete locally compact valued field the ordinary topological border-rank version needs only finitely many rational rank-one points with zero projective tangent. The product proof still works. For the one-copy assertion take a sequence of rank-at-most-$r$ tensors converging to the given tensor. Their slices are eventually independent and converge as spaces by a pivot minor. Each space has a projective rank-one basis. Compactness gives simultaneous limits. Each limit is a rational rank-one point in the limiting space. If the section is empty this is already impossible. Otherwise two of the $r$ points must meet. Normalize in a common pivot chart. Divide their difference by a largest coordinate of that difference and pass to a nonzero limit with pivot entry zero. It belongs to $W$ and kills the differentials of all minors by the quadratic difference identity. This contradicts zero tangent. Here we use the usual real, complex or non-Archimedean absolute value topologies.

A change to a larger ambient tensor format by zero padding preserves these rank tests. Projections back preserve ordinary rank bounds and their closures. For cactus rank one can also apply the Hilbert test in the larger matrix space after projecting the third factor to the independent slices. If a projection of the third factor has a base locus on a finite scheme, choose a generic projection of the same target dimension avoiding the finitely many support points and preserving the flattening rank, whenever that rank is at least the target dimension. The image has length at most the original length and spans the projected tensor. More explicitly, for a fixed degree $d$ the closed Hilbert inequality for the projected tensor holds for a dense open of projections and hence for every projection with independent projected slices. Take closure in the tensor variable as well. This gives the test for any chosen independent slice basis after padding.

The slice and Hilbert arguments develop the method of David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1). For the convention of taking the closure of spans of finite schemes see [Buczyński, Cactus barriers](https://arxiv.org/abs/2602.11309). No computational hardness assertion from those papers is needed in the proofs here.
