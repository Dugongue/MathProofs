# Degree exponential in the square of the matrix size for matrix multiplication equations

Let $V_N$ be the complex orbit closure of the size-$N$ matrix multiplication tensor and $W_N$ the full matrix algebra law closure under a single change of basis, as in [the projective product construction](MatrixProducts.md).

**Theorem.** For every sufficiently large $N$, there is a rational affine line of unital multiplication tables with radical cube zero meeting $W_N$ and $V_N$ at the same finite set of at least $2^{\Omega(N^2)}$ points. Only a single structure constant varies. Consequently, for each of the two varieties, every polynomial separating any exterior point on this line has degree at least $2^{\Omega(N^2)}$. In particular this applies to a member of every set-theoretic defining family.

The rational data here use generic choices. The [binary exterior example](MatrixProducts.md) gives a separate, fully explicit degree bound.

## 1. Many orthogonal configurations

Fix even $k\ge2$, $h=k/2$, and $U=\mathbb C^{4k}$. Choose general injective maps
$$
            A_i: \mathbb C^{h+1}\to U,\qquad
            B_j: \mathbb C^{h+1}\to U^*,\qquad 1\le i,j\le k .
$$
On the product of $2k$ copies of $\mathbb P^h$ with coordinates $x_i,y_j$ consider all $k^2$ equations
$$
                         (B_j y_j)(A_i x_i)=0 .                    \tag{1}
$$
We prove that the solutions are reduced, finite, at least $2^{k^2/4}$ in number, and that projection to $x_1$ distinguishes them.

Write $D$ for the dimension of the affine parameter space of all the maps. For fixed projective points, evaluation of the maps on chosen representatives gives freely varying vectors and covectors. Failure of independence of the $k$ vectors by $l\ge1$, that is, rank $k-l$, costs $l(4k-k+l)$ dimensions by the rank formula.
The equations on covectors cost another $k(k-l)$, more than $k^2$ in total. Thus no such solution occurs for general parameters. At full vector rank the $k^2$ equations are independent in the covector parameters. The universal incidence there is smooth of dimension $D$ by working in affine charts of the projective points. Consequently generic smoothness gives a finite reduced fiber, possibly empty so far.

Its length is the intersection number
$$
            [\prod_i X_i^h\prod_j Y_j^h]\prod_{i,j}(X_i+Y_j)
$$
by the Chow ring of the product of projective spaces, since (1) are divisors of the indicated bidegrees with proper intersection. This counts binary $k$ by $k$ arrays having all row and column sums $h$ by choosing the $X$ terms in precisely the one positions. Partition into two-by-two tiles and choose either permutation matrix on each tile independently. This proves the lower bound.

Now suppose two solutions have exactly $u$ coincident row points and $v$ coincident column points, with the positions fixed. With the points held fixed, evaluation of each map at two distinct points is surjective onto two vectors or two covectors, by independence of representatives. For the coincident points retain just one evaluation. Suppose the $2k-u$ evaluated vectors have full rank. Then the two sets of equations together impose $2k^2-uv$ independent linear conditions on the covectors. Indeed only pairs with both endpoints repeated are duplicated. A deficiency of $l$ in the vector rank loses at most $l$ conditions per evaluated covector, at most $2kl$ in total, since each constrained list is a subset of the full vector list. The cost of the deficiency is $l(4k-(2k-u)+l)\ge2kl$, so the same codimension bound holds without any rank restriction.

The dimension of the point choices is $(4k-u-v)h$. Thus the excess of incidence dimension over $D$ is at most
$$
                      uv-(u+v)k/2,
$$
strictly negative when $u>0$ unless $u=v=k$. The finitely many types prove the assertion for $x_1$.

Choose linear forms $L_0,L_1$ on the first row's coordinate space with $L_1$ nonzero on the solutions and $L_0/L_1$ taking distinct values. General choices work. Adjoin the equation
$$
                        L_0(x_1)=\theta L_1(x_1).                \tag{2}
$$
This selects exactly the number of distinct $\theta$ just counted.

## 2. Packing the subspaces into a multiplication table

Use the partial product construction of [MatrixProducts, Section 1](MatrixProducts.md) with central dimension $r=4k+1$. There will be $k$ free row matrices $P_i$ and $k$ free column matrices $Q_j$. We specify auxiliary tests that force their projective limits to be of the following shape, where $v_i=A_i x_i$ and $w_j=B_j y_j$ are written as coordinate vectors. In a row matrix $Z=P_i$ the first row is $(v_i^{\mathsf T},0)$ and the second has just the last coordinate $(v_i)_1$. All other rows vanish. In $Z=Q_j^{\mathsf T}$ use the identical prescription with $w_j$. By a general change of basis on $U$, the first coordinates of **all** these vectors and covectors at all the finitely many solutions can be taken nonzero. These are finitely many nonempty open conditions on the change of basis.

Use identity anchors and column tests $ZB\in\mathbb C C$ as in [MatrixProducts, Section 2](MatrixProducts.md), transposing row tests for the column matrices. We give the row tests in detail.

* Force the first $4k$ columns into the first coordinate line by testing each $B=[e_l]$ against $C=[e_1]$. Force the last column and tie its coefficient to the first by testing $[e_1,e_r]$ against $[e_1,e_2]$. These tests use the **same** $4k+1$ fixed vertices for all $i$. Likewise share the transposed tests for all $j$.
* For a given $i$ choose a matrix $B$ with first column $e_1$ and further columns a basis of the annihilator of $\operatorname{im}A_i$ in the first $4k$ coordinates, padded with zero final coordinates. Test against $[e_1,0,\ldots,0]$. This uses only one fixed vertex per $i$. For each $j$ do the same with $\operatorname{im}B_j$.
* For (2) use one extra test at $P_1$, taking $B=[e_1,c_0-\theta c_1]$ and target $[e_1,0]$. The vectors $c_0,c_1$ have final coordinate zero and represent extensions of $L_0,L_1$ from $\operatorname{im}A_1$ via the inverse of $A_1$ on its image. Choose the common basis in Section 2 so that $c_1=e_2$. This is possible by choosing the second coordinate functional on $U$ generally, hence taking its restriction for $L_1$. We may simultaneously insist that **every** coordinate of every solution vector and covector be nonzero. The test matrix is fixed by specifying its value on the row anchor, so only one entry of the array varies.
* Prescribe $E_{22}$ as the projective product at all free pairs $(i,j)$. With the enforced shapes the product has $(1,1)$ entry $w_j^{\mathsf T}v_i$ and $(2,2)$ entry $(v_i)_1(w_j)_1$, and all other entries vanish. Thus the line condition implies (1).

At every solution the free matrices just described and the indicated fixed matrices realize the tests as nonzero projective products, so the multiplication table lies in $W_N$. Conversely, if the table lies in $V_N$, take a sequence in the dense orbit converging to it. The holomorphic observations of [MatrixProducts, Section 1](MatrixProducts.md) admit invertible projective products there. After normalizing the anchors, take a projectively convergent subsequence of each unknown matrix. The fixed testing matrices converge projectively to the prescribed ones. Every line condition persists by the two-rowed minors, allowing zero products. The shape and linear tests recover nonzero vectors, since an entire limiting projective matrix cannot vanish. The free tests then recover (1) and the extra test gives (2). This proves the asserted intersection.

All generic choices may be made over the rationals by Zariski density. Annihilator bases can be taken rational by elimination. The total size before adding isolated vertices is $16k+6$, including the two anchors. Thus one can take $k$ even proportional to $N$. Restricting an equation to this one-entry line proves the result by the ordinary root bound.

Since the tensor space has $N^6$ coordinates, this bound is superpolynomial also in the number of coordinates. In particular any binary division-free arithmetic formula detecting one of the exterior points and vanishing on either variety has size at least $2^{\Omega(N^2)}$, by the bound on degree by the number of leaves. This formula conclusion permits arbitrary complex constants.
