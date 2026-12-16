# Separating mixed terms by diagonal coordinates

The following alternative holds for any finite list of rational matrices $M_j=x_j y_j^t$ with nonzero off-diagonal part in a fixed partition into $a\ge1$ diagonal blocks. Write $k$ for the dimension of the span of the off-diagonal projections.

**Lemma.** Either $k\ge a-1$, or the block indices admit a partition into at least two nonempty classes $U$ and there are disjoint sets of list indices $J_U$ with the following property. Whenever a rational combination satisfies

$$
\sum_j c_j M_j=\bigoplus_{i=1}^a D_i,
$$

we have, simultaneously for every class,

$$
\sum_{j\in J_U} c_j M_j=\bigoplus_{i=1}^a [i\in U]\,D_i.
$$

Unused list indices are allowed. The subsets do not depend on the coefficients. In particular this separates all integral slice combinations with their original coefficients, even if individual factors have entries outside the assigned blocks.

## A rank-one span bound

Call a list connected if no partition into two nonempty sublists has spans with intersection zero. Repeatedly splitting at such partitions gives connected sublists whose spans form a direct sum. We use the matrix case of [Lovitz and Petrov's splitting theorem](https://arxiv.org/abs/2103.15633). Here is a proof over any field.

For a connected list of nonzero rank-one matrices whose collective column and row spaces have dimensions $p,q$, the span has dimension at least $p+q-1$. Induct on the list length. This holds for a singleton. Otherwise remove one member $Z$. It belongs to the span of the remaining list by connectedness. Split the remaining list into connected sublists with spans in direct sum, and write $Z=\sum_{l=1}^s Z_l$ accordingly. Each $Z_l$ is nonzero, since otherwise its sublist could split off from the original list.

Let $A_l,B_l$ denote the collective column and row spaces of sublist $l$, of dimensions $p_l,q_l$. Their sums are the original column and row spaces since $Z$ was redundant. In bases of these spaces the block diagonal matrix with blocks $Z_l$ has rank at least $s$. Applying the two maps which sum the inclusions of $A_l$ and of $B_l$ to its respective factors yields $Z$. The rank drops by at most the sum of the two kernel dimensions. Hence

$$
1\ge s-\Big(\sum_l p_l-p\Big)-\Big(\sum_l q_l-q\Big).
$$

By induction and the direct sum of the spans, the original span has dimension at least $\sum_l(p_l+q_l-1)\ge p+q-1$.

## Compression and recovery

Use a separate indeterminate for every row and every column, with all variables independent. Work over the rational function field in those variables. Let $u_i,v_i$ be the two vectors of variables belonging to block $i$. Compress a matrix $M$ to an $a\times a$ matrix by the rule

$$
\pi(M)_{il}=u_i^t M_{il}v_l .
$$

This preserves rank one for each list member. It is injective on matrices with **rational** entries, since the coefficients of the distinct monomials recover the entries of each block. No injectivity over the rational function field is needed.

Adjoin all $a$ diagonal units $E_{ii}$ to the compressed list. The dimension of the augmented span over the function field is at most $k+a$. Indeed projection off the diagonal has dimension at most $k$ by applying compression to a rational basis of the original off-diagonal span.

Split this augmented list into connected sublists with spans in direct sum over the function field. If all diagonal units lie in a single sublist, its collective column and row dimensions are both $a$. The span bound gives $k+a\ge2a-1$.

Otherwise group the indices $i$ by the sublist containing $E_{ii}$. In each such sublist let $J_U$ consist of its original matrix indices. A block diagonal combination as in the lemma gives the relation

$$
\sum_j c_j\pi(M_j)-\sum_i (u_i^t D_i v_i)E_{ii}=0.
$$

The direct sum of spans forces this relation to vanish separately on every sublist. For each class $U$ this is precisely the compression of the asserted equality with the original rational coefficients. Injectivity on rational matrices proves that equality. Sublists without diagonal units contribute zero. This proves the lemma.

## A finite choice of coefficients

One can obtain the partition with rational arithmetic alone. Clear a common denominator in the matrices and compute a basis over $\mathbb Q$ for the coefficient vectors giving block diagonal combinations. Scale each basis vector to integers. Choose an integer $B\ge2$ strictly greater than every $\sum_j |c_j(M_j)_{rs}|$ over these basis vectors and entries, and greater than every individual absolute entry.

Within each block number row and column positions from zero. Use weights $B^{wl}$ at row position $l$ and $B^h$ at column position $h$, where $w$ is the largest block width. Distinct entries within each block pair have distinct exponents. No integer array with entries of absolute value below $B$ compresses to zero unless it is zero, by reducing modulo $B$ and successively dividing by $B$. This preserves nonzero list members. It also recovers the equality for every basis vector on every sublist, because the difference to be tested at each entry is a partial sum or its negative. Linearity then gives the lemma for all coefficient vectors.

To compute the connected sublists, choose a basis of the augmented list and join each nonbasis vector to the basis vectors with nonzero coefficients in its expansion. The graph components have disjoint basis supports and their spans form a direct sum. Each expansion gives a minimal linear dependence whose members cannot be separated across a direct sum, so the graph components are connected sublists in the required sense. For explicit matrix inputs this takes polynomial bit complexity. The basis vectors can be scaled using minors of the integer coefficient matrix, with polynomial bit lengths by determinant expansion. The largest exponent in the weights is also polynomial in the explicit dimensions.
