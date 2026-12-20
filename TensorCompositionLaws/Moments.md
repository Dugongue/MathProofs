# Tensor products of matrix moments

## Exact counts and uniqueness on a box

For each $i$ take a nonzero feasible list $M_{ij}$ of real symmetric matrix moments through degree $d_i$ of a positive semidefinite matrix measure on $[0,1]$. Thus $M_{ij}=\int x^j\,d\mu_i(x)$. On the product cube prescribe all moments for $0\le j_i\le d_i$ to be $\bigotimes_i M_{i j_i}$. Allow arbitrary joint positive semidefinite matrix measures, including correlated ones. Put

$$
k_i=\lfloor d_i/2\rfloor,\quad H_i=(M_{i,a+b})_{0\le a,b\le k_i},\quad r_i=\operatorname{rank} H_i.
$$

* The minimum number of rank-one atoms is $\prod_i r_i$, counting separate rank-one summands at the same point separately.
* There is exactly one representing measure if and only if each univariate list has exactly one representing measure.

**Compression proof.** Suppress the index for one factor. On vector polynomials use the inner product $\int f^T\,d\mu\,g$, quotienting out null vectors and completing. Multiplication $T$ by $x$ is a positive contraction, since $0\le x\le1$. Write $J$ for the map sending a vector to its constant function. Compress $T$ to the span of the ranges of $T^jJ$ for $0\le j\le k$. This space has dimension $\operatorname{rank}H$ by its Gram matrix. The compression $A$ has spectrum in $[0,1]$, and $A^jJ=T^jJ$ through $k$ by induction. Splitting any power through $2k$ into two powers at most $k$ shows $J^*A^jJ=M_j$ for the prescribed degrees in this range. For degree $2k+1$ put one copy of $A$ between the two $k$th powers. Its matrix elements on the compressed space equal those of $T$.

The spectral decomposition gives a representing measure with at most $\operatorname{rank}H$ rank-one atoms. Each such atom contributes at most one to Gram rank, proving equality. On the box the rectangular Gram matrix is the tensor product of the $H_i$ after reordering indices. Its rank gives the same lower bound and taking products of the spectral representatives attains it.

**Uniqueness proof.** Different univariate choices give different product measures by integrating out the other variables and partially tracing the other matrix factors. This recovers the chosen measure times the positive product of their zeroth traces.

Conversely assume each univariate choice unique. By compression each is finitely supported. The same normalized partial traces of any joint representative must equal these unique measures. Hence the joint measure lives on their finite grid, since a positive matrix of zero trace vanishes. Write the local weights as $W_{ia}=B_{ia}B_{ia}^T$ with independent columns. At grid point $a=(a_i)$ the joint weight has range in $\bigotimes_i\operatorname{im} B_{i a_i}$. Indeed the sum of the partial traces over the slice at $a_i$ is a positive multiple of $W_{i a_i}$. A vector in its kernel paired with each complementary basis vector gives zero quadratic form for each weight in that slice, hence lies in the corresponding joint kernel after pairing. Intersect these restrictions over $i$.

For one factor concatenate the column blocks

$$
(1,a,\ldots,a^{k_i})^T\otimes B_{ia}
$$

over its support points. The resulting matrix times its transpose is $H_i$. Its column count equals $r_i$ because the unique measure is the compressed representative and the sum of its weight ranks attains the atom minimum. Thus it has independent columns. The product of these concatenations has independent columns as well. Subtract the product weights from the joint weights. At each point express each difference column in the product range just proved. Vanishing moments through the half-degree box say precisely that the product concatenation kills the stacked coefficient vector for each column. All differences therefore vanish.

**A bridge to programmable trees.** Given local moment lists, the column ranges of the rectangular Gram matrix form a product space of dimensions $r_i$. If the lists are known but the desired column combination is supplied later at one site, the [tree formula](Trees.md) gives exact bond sizes $\prod_{i\in A}r_i$ on the sides away from that site. For three sites of ranks $2,3,5$ in a path the three root choices give maximum bond sizes $15,5,6$. The optimal site is the middle one. The atom count stays $30$ in all three cases.

## Interval uncertainty under linear observations

Suppose independently realizable symmetric matrices range over full intervals $L_i\preceq X_i\preceq U_i$ in positive semidefinite order. Factor $D_i=U_i-L_i=B_iB_i^T$ with $s_i$ independent columns. Consider linear observations $C$ of $Y=\bigotimes_i(X_i-L_i)$.

Every increment has form $B_i P_i B_i^T$ for $0\preceq P_i\preceq I$. Kernel inclusion gives the range restriction and a left inverse gives the order bounds. Conversely each such choice works. Writing a positive contraction as the average of its spectral threshold projections over thresholds in $[0,1]$ and taking independent thresholds shows that **the convex hull of observations is unchanged by restricting all $P_i$ to orthogonal projections**. In particular every scalar linear extremum occurs there.

The affine dimension of this hull equals the rank of $C$ on the tensor product of the symmetric matrix spaces supported on the respective ranges of $B_i$. Zero is attainable and rank-one projections span each local symmetric space by polarization. Before observation the dimension is therefore $\prod_i (s_i(s_i+1)/2)$. The affine dimension is also the minimum number of scalar linear summaries for lossless recovery of arbitrary mixtures of the observations. Basis coordinates suffice, and any nonzero kernel direction in the affine span gives two indistinguishable points near a relative interior point of a full-dimensional simplex in the hull.

**A strict gap.** Prescribe $M_0=4I_d$ and $M_1=2I_d$. Then $I_d\preceq M_2\preceq2I_d$ by integrating $(x-1/2)^2$ and $x-x^2$. Every intermediate matrix occurs by diagonalizing it and mixing mass four at $1/2$ with mass two at each endpoint separately in each eigendirection. For two factors the swap $F(u\otimes v)=v\otimes u$ gives

$$
\operatorname{tr}(F(P\otimes Q))=\operatorname{tr}(PQ)\in[0,d].
$$

The identity follows on matrix units, and positivity and the upper bound follow by sandwiching $Q$ between square roots of $P$. Zero and identity choices attain the endpoints. Replacing the product hull by the full interval $0\preceq Y\preceq I_{d^2}$ instead gives the exact range $[-d(d-1)/2,d(d+1)/2]$. The negative and positive eigenspaces are the alternating and symmetric squares. Their projectors attain the bounds since each diagonal entry of a positive contraction in this basis lies between zero and one.
