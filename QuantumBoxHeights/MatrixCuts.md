# Graph tensors under arbitrary local maps into matrices

Work over $\mathbb C$. A finite graph with positive integer edge dimensions defines a tensor $T_G$ by putting the identity wire on each edge and grouping all indices incident with each vertex into one tensor leg. Parallel edges may be merged by multiplying dimensions. For every vertex subset $S$ write $c_G(S)$ for the product of the dimensions crossing that cut, including $c_G(\varnothing)=1$.

At each vertex $i$ take an arbitrary nonzero finite-dimensional matrix space
$$
 \mathcal M_i\subseteq\operatorname{Hom}(U_i,V_i).
$$
The **rank test** of a tensor $T$ is
$$
 R_{\mathcal M}(T)=\max_{\phi_i}
 \operatorname{rank}\big((\bigotimes_i\phi_i)T\big),
 \tag{1}
$$
where $\phi_i$ is any linear map from leg $i$ into $\mathcal M_i$. The final matrix acts from the product of the input spaces $U_i$ to the product of the output spaces $V_i$, using tensor products. Thus the test is monotone for local linear maps and subadditive for ordinary sums. One can equivalently start with any fixed linear map to matrices at each vertex and allow local linear preprocessing. Its image is the matrix space used here.

We evaluate (1) on all graph tensors to within a factor depending **only** on the vertex count $d$. This allows arbitrary matrix spaces, dimensions, graph edge sizes, and preprocessing. The output is a sum of elementary cut bounds over tuples of subquotients. For the crossing problem of the anonymous project *gln*, [four-point inequality](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean#L244-L246), the formula places a limit on the lower bounds available through all positive sums of these tests.

The free-matrix case is related to [quantum max-flow/min-cut](https://arxiv.org/abs/1508.04644). The proof combines matrix-space expansion, a fourth moment, and an assignment of off-diagonal matrix blocks using the least fixed point of a cut operator. All assertions below concern the independent choice of the maps $\phi_i$ at the vertices.

## 1. The cut formula

Discard the common kernel of each matrix space and replace its output space by the span of its images, operations preserving (1). Use the [matrix-space filtration](../TensorSpectralGeometry/Filtration.md) at each site. We recall the elementary construction.

For a matrix space $\mathcal M\subseteq\operatorname{Hom}(U,V)$ write $\mathcal M W$ for the linear span of images of vectors of a subspace $W\subseteq U$. Take the largest nonzero subspace minimizing $\dim\mathcal M W/\dim W$, pair it with $\mathcal M W$, and repeat on the quotient spaces. The minimizer exists because the ratios come from a finite set. The largest minimizer is unique, since minimizers are closed under sums by
$$
 \dim\mathcal M(W+W')+\dim\mathcal M(W\cap W')
 \le\dim\mathcal M W+\dim\mathcal M W'.
$$
The next ratio strictly increases whenever a next block exists. Otherwise lifting the new minimizer would give a larger subspace of no greater ratio. All ratios are positive by the initial kernel removal, and the image blocks exhaust the output.

In adapted bases every matrix at vertex $i$ is upper block triangular, with successive input and output dimensions
$$
 (p_{ia},q_{ia}),\qquad q_{ia}/p_{ia}\text{ increasing in }a .
$$
Every diagonal block space $\mathcal N$ of dimensions $(p,q)$ satisfies
$$
 \dim\mathcal N W\ge(q/p)\dim W\qquad\text{for every input subspace } W .
 \tag{2}
$$
This follows from the minimization on that quotient.

A tuple $a=(a_i)$ picks one block at each site. Set
$$
 B_G(a)=\min_{S\subseteq [d]}
 c_G(S)\prod_{i\in S}p_{i a_i}\prod_{i\notin S}q_{i a_i}.
$$

**Theorem.**
$$
 \boxed{\quad 2^{-d}\sum_a B_G(a)\ \le\
 R_{\mathcal M}(T_G)\ \le\ \sum_a B_G(a).\quad}
 \tag{3}
$$
The constants have no dependence on the number of blocks. In particular each list of pairs is used unchanged for every graph on the given parties.

## 2. Upper bound, including off-diagonal blocks

A cut flattening of $T_G$ separating $S$ and its complement has rank $c_G(S)$, since each crossing identity contributes its dimension and each internal wire contributes rank one. Thus each cut gives a decomposition into $c_G(S)$ simple tensors across this separation. This immediately bounds any single diagonal matrix block in (1) by $B_G(a)$. The difficulty is to bound the entire upper triangular matrix with the same sum.

Let $S(a)$ be the smallest minimizing set for $B_G(a)$. This set is well defined and increasing with $a$ in the product order. In fact after taking logarithms and removing a constant the minimized function is
$$
 g_a(S)=\log c_G(S)+\sum_{i\in S}\log(p_{ia_i}/q_{ia_i}).
$$
It is submodular since each edge cut indicator is submodular, so minimizing sets are closed under intersection. For $a\le a'$ the linear coefficients can only decrease. Thus
$$
 g_a(S\cap R)+g_{a'}(S\cup R)\le g_a(S)+g_{a'}(R).
$$
Taking $S=S(a),R=S(a')$ gives $S\subseteq R$ by minimality of $S$ among the minimizers.

Fix the maps in (1). Every possibly nonzero block has input tuple $u$, output tuple $v$ with $v\le u$. For such a pair define
$$
 a_i(H)=
 \begin{cases}
 u_i&i\in H,\\
 v_i&i\notin H.
 \end{cases}
$$
The map $H\mapsto S(a(H))$ increases with $H$. Iterating it from the empty set therefore reaches its least fixed point $H_*$. Assign this entire block to the tuple $a=a(H_*)$.

Fix a tuple $a$ and put $S=S(a)$. Which blocks are assigned to $a$? First we must have
$$
 u_S=a_S,\quad v_{S^c}=a_{S^c},\quad
 v_S\le a_S,\quad u_{S^c}\ge a_{S^c}.
 \tag{4}
$$
These conditions make $S$ a fixed point. To impose that it is the least one, exclude every strictly smaller fixed point contained in $S$. For each $H\subsetneq S$, the tuple $a(H)$ in this test uses only $u_S,v_S,v_{S^c}$. Thus among the still free indices of (4) the additional conditions involve **only** $v_S$. In particular they impose no joint constraint on $v_S$ and $u_{S^c}$.

Keep just the blocks assigned to $a$, padding the others by zeros. In the decomposition across $S$ each of the $c_G(S)$ terms still factors as a tensor product of two matrices. Indeed the restrictions on both input and output tuples are separate on the two sides by (4) and the least-fixed-point condition. The matrix on $S$ has input dimension at most $\prod_{i\in S}p_{ia_i}$ after removing zero columns. The matrix on $S^c$ has output dimension at most $\prod_{i\notin S}q_{ia_i}$ after removing zero rows. Thus this part has rank at most $B_G(a)$. Summing proves the upper bound.

## 3. Balancing a diagonal block

For any basis $A_1,\ldots,A_l$ of a matrix space satisfying (2), the closure of its simultaneous left and right basis changes, allowing a common scalar, contains a tuple $D_1,\ldots,D_l$ satisfying
$$
 \sum_j D_j^*D_j=I_p/p,\qquad
 \sum_j D_jD_j^*=I_q/q .
 \tag{5}
$$
Here is a proof.

Minimize the sum of squared Frobenius norms of the tuple under left and right transformations of determinant one. Its infimum is positive. Otherwise take a sequence tending to zero and use singular value decompositions on both sides. The outer unitary factors do not affect the norm. Pass to a subsequence along which the two inner unitary factors converge. The resulting limit tuple before diagonal scalings satisfies (2) since it differs from the original by unitary maps.

Make a bipartite graph between input and output indices by joining indices at which some matrix of this last tuple has a nonzero entry. Every set of $t$ input indices has at least $qt/p$ neighbors by (2) on its coordinate subspace. Hence the edges admit a probability distribution with uniform marginals. For example repeat each input vertex $q$ times and each output vertex $p$ times and apply Hall's theorem to the resulting graph, then project a uniform perfect matching.

At every edge an entry before diagonal scaling stays bounded away from zero, so the product of its input and output diagonal factors must tend to zero. But the weighted geometric mean of these products for the distribution just obtained is one, by the determinant conditions. This proves positivity.

Take a convergent subsequence of a minimizing sequence of transformed tuples. The nonzero limit minimizes the norm also under further determinant-one changes. Differentiating along all traceless Hermitian left and right directions shows each sum in (5) is scalar, since its trace pairing with every traceless Hermitian matrix vanishes. Divide the tuple by its total Frobenius norm to get (5).

## 4. Fourth moment and simultaneous lower bounds

First use just one diagonal block at every site, of dimensions $(p_i,q_i)$, with matrix tuples satisfying (5). Normalize $T_G$ to Frobenius norm one. Send each leg basis vector to a random matrix
$$
 M_i(x)=\sum_j z_{ixj}D_{ij}
$$
with independent standard complex Gaussian variables $z_{ixj}$, normalized by $\mathbb E|z_{ixj}|^2=1$. Write $F$ for the resulting global matrix. Then
$$
 \begin{aligned}
 \mathbb E\operatorname{tr}(FF^*)&=1,\\
 \mathbb E\operatorname{tr}(FF^*FF^*)&=
 \sum_{S\subseteq[d]}\frac{1}{c_G(S)}
 \prod_{i\in S}\frac1{p_i}\prod_{i\notin S}\frac1{q_i}.
 \end{aligned}
 \tag{6}
$$

For detail, in the first trace each Gaussian must pair with the conjugate with matching indices. The factors at the sites are $\sum_j\operatorname{tr}(D_{ij}D_{ij}^*)=1$. In the second trace write the product of matrix entries as
$$
 F_{ab}\overline{F_{a'b}}F_{a'b'}\overline{F_{ab'}} .
$$
At each site the two unconjugated variables pair with the two conjugated ones in either order, by
$$
 \mathbb E(z_h\overline z_j z_k\overline z_l)
 =\delta_{hj}\delta_{kl}+\delta_{hl}\delta_{kj}.
$$
This follows from independence, rotational symmetry and the scalar fourth moment two. When the first entry pairs with the second, the site factor in the matrix indices is $\operatorname{tr}((\sum_jD_{ij}D_{ij}^*)^2)=1/q_i$. When the first pairs with the fourth it is $\operatorname{tr}((\sum_jD_{ij}^*D_{ij})^2)=1/p_i$.

Let $S$ collect the sites of the second kind. The same pairings on the leg indices give $\operatorname{tr}((T_S T_S^*)^2)$ for the cut flattening $T_S$ of the normalized tensor. That flattening has $c_G(S)$ equal nonzero singular values by the product of the crossing identities. Thus this factor is $1/c_G(S)$, proving (6).

If all realized matrices have rank at most $R$, then
$$
 (\mathbb E\operatorname{tr}(FF^*))^2
 \le \mathbb E\big[(\operatorname{tr}(FF^*))^2\big]
 \le R\,\mathbb E\operatorname{tr}(FF^*FF^*).
$$
Hence $R$ must be at least $2^{-d}$ times the least cut value. This lower bound persists for the original diagonal block spaces before the limiting transformations of Section 3. Each specific set of linear combinations of limit matrices is approximated by the same combinations before the limit, and any nonzero minor stays nonzero nearby. Invertible changes on the matrix inputs and outputs preserve global rank.

Finally, for every tuple $a$ the diagonal block of the global test can attain this rank bound individually, since the linear projection of $\mathcal M_i$ to each of its diagonal block spaces is onto by definition. Each bound is a nonempty Zariski open condition in the full space of all site maps. Their finite intersection is nonempty. For a choice in this intersection the whole matrix is upper block triangular in a linear extension of the product order. Its rank is at least the sum of the diagonal ranks, as is seen by selecting a maximal nonsingular minor within each diagonal block and using the combined minor. This proves (3). $\square$

## 5. Beyond identity wires

The upper bound uses only that $c_G(S)$ bounds the cut ranks and has submodular logarithm. The lower bound uses only that the normalized cut purities $\operatorname{tr}((T_S T_S^*)^2)$ are at most $1/c_G(S)$. In particular the identical theorem holds for products of shared diagonals on arbitrary hyperedges, with $c_G(S)$ the product of the dimensions of hyperedges meeting both sides. Each such indicator of separation is submodular, since it is the sum of the indicators of meeting the hyperedge on either side minus one. The singular values on every cut are still flat.

## 6. Sharp order for the crossing problem

Use the four-site tensors
$$
 X=E_{AC}(2)E_{BD}(2),\quad
 Y=E_{AB}(2)E_{CD}(2),\quad
 Z=E_{AD}(2)E_{BC}(2),
$$
with $E_{AB}(2)$ the size-two identity wire, and so on. For any nonzero finite nonnegative sum $R$ of rank tests, the expression
$$
 \frac{R(X^n)}{\max_{0\le j\le n}R(Y^{n-j}Z^j)}
 \tag{7}
$$
is a lower bound for the number of summands needed to express $X^n$ as a sum of local linear images of the indicated alternatives. See [the relative price formula](RelativePrices.md) and [the subspace tests](CrossingScales.md).

**Corollary.** The supremum of (7) over all such sums lies between $3(n+1)/5$ and $32(n+1)$. In particular even arbitrary choices of local matrix spaces depending on $n$ and arbitrary sums of the resulting rank bounds cannot prove exponential growth this way.

For an upper bound fix one block tuple with sizes $p_i,q_i$. Put $\lambda_i=\log_2(p_i/q_i)$ and suppress the common factor $\prod_i q_i$ in all its cut values. For a graph with dimensions $2^{b_e}$ write
$$
 H_G(x)=\sum_{e=ij} b_e |x_i-x_j|,\qquad x\in[0,1]^4 .
$$
The logarithm to base two of the reduced least cut equals
$$
 \min_{x\in[0,1]^4} (H_G(x)+\lambda\cdot x).
 \tag{8}
$$
Indeed every expression in parentheses is the average over $0\le t\le1$ of its binary values at the indicators of $\{i:x_i\ge t\}$. Both the linear terms and all absolute differences have this property.

For four numbers on the line,
$$
 H_X(x)\le\max(H_Y(x),H_Z(x)),
$$
because the two largest of the three pairing sums are equal, by sorting. Moreover
$$
 \min_x [\max(H_Y(x),H_Z(x))+\nu\cdot x]
 =\max_{0\le u\le1}\min_x[(1-u)H_Y(x)+uH_Z(x)+\nu\cdot x].
 \tag{9}
$$

For instance the set of pairs of upper bounds for the two functions $H_Y+\nu\cdot x,H_Z+\nu\cdot x$ simultaneously attained at some $x$ is closed, convex and upward closed by compactness and convexity. Its lowest diagonal point has a supporting line with nonnegative normal coordinates in the direction of increase. Normalize these coordinates to sum to one to obtain (9).

Apply (9) to $nH_Y,nH_Z$ in place of the two functions and $\nu=\lambda$. Take $j$ nearest to $nu$. Rounding changes the expression by at most one since $|H_Y-H_Z|\le2$. Thus for each tuple $a$, using the graph subscripts for the corresponding products,
$$
 B_{X^n}(a)\le 2\max_j B_{Y^{n-j}Z^j}(a).
$$
By (3), replacing the maximum by the sum before summing over the tuples gives
$$
 R_{\mathcal M}(X^n)\le 32\sum_{j=0}^n R_{\mathcal M}(Y^{n-j}Z^j).
$$
This inequality passes to all the stated sums $R$, proving the upper bound.

For the lower bound put $N=2^n$. For each $i\ge n/2$ put $L=2^{2i-n}$. Use full matrix spaces with dimensions $(p,q)$ at $A,B,C,D$ respectively
$$
 (1,N),\quad (1,L),\quad (N,1),\quad (L,1).
$$
The test has rank $NL$ on $X^n$, since it can realize the identity with the $BD$ wire restricted to $L$ coordinates. On $Y^{n-j}Z^j$ it has rank at most
$$
 \min(2^{2j},L^2 2^{2(n-j)})
$$
by the cuts $AB$ and $AD$. Weight this test by $1/(NL)$, making its values one on the target and at most $4^{-|i-j|}$ on each alternative. For $i<n/2$ use the test for $n-i$ with $B,D$ interchanged. Summing all $n+1$ weighted tests gives numerator $n+1$ and denominator at most $1+2\sum_{l\ge1}4^{-l}=5/3$. This proves the corollary. $\square$

The limitation concerns sums of rank tests of form (1). It leaves open stronger methods involving other functions of the coefficients, or linear maps on the whole tensor space outside the stated form. All proofs are informal.
