# Sharp recovery thresholds for bilinear arrays with overlapping supports

A low-rank matrix assembled from bilinear maps can have many coordinates per site. When corruption affects whole blocks, many pivot directions can be paid for with just one error budget. We show that the exact threshold then depends on the largest local contribution to the rank. The dependence is sharp even when every site makes that same contribution.

## 1. Model and result

Let $X=\bigoplus_i X_i$ and $Y=\bigoplus_j Y_j$ be explicitly based spaces over an arbitrary field. An ideal bilinear form $L$ on $X\times Y$ of rank at most $r\ge1$ is observed as $A$. The discrepancy is allowed in at most $a$ blocks in each block row, and $b$ blocks in each block column. A faulty block is arbitrary, with no bound on its rank. Every block, including any diagonal block, is observed.

Write $L_i:X_i\to Y^*$ for the row map. The support of a row functional counts the sites $j$ where its restriction to $Y_j$ is nonzero. The column convention is dual. Assume nonzero elements of the row and column spaces have support at least $\Delta_X$ and $\Delta_Y$, respectively. The spread promises are vacuous for the zero form. Write
$$
 d=\max_i \operatorname{rank}L_i .
$$

**Theorem 1.** Suppose $L\ne0$ and
$$
 \Delta_X>2(r-d+2)a,\qquad \Delta_Y>2b.
$$
Then $L$ is uniquely determined and admits deterministic reconstruction in $(r+2)^{O(r)}N^{O(1)}$ operations in explicit input length $N$. The algorithm does not need $d$ or the spread values. It works as well for the zero ideal. Its output commutes with site permutations and arbitrary independent changes of basis. One may interchange the two sides throughout.

**Theorem 2.** For symmetric arrays with $1\le d\le r$ and common error budget $a\ge1$, equality $\Delta_X=\Delta_Y=2(r-d+2)a$ admits ambiguity over the rationals, with both ideals of rank exactly $r$, every site of dimension $d$ and every local row map of rank $d$.

Thus a full-rank local site suffices to bring the strict symmetric threshold down to $4a$ regardless of ambient rank. For scalar sites we recover the bound of [Sharp Spread Threshold](../SharpSpreadThreshold/SpreadThreshold29.md).

## 2. Selecting blocks rather than scalar positions

We need the following extension of the weighted selection argument of [Sharp Spread Threshold, Lemma 3](../SharpSpreadThreshold/SpreadThreshold29.md). Given a list of $n$ subspaces $V_j$ of a $k$-dimensional reference space with nonnegative rational weights, the range for a linear functional consists of the sites on which it does not vanish identically. For unit initial weights one can deterministically replace the list by $O(k^2\epsilon^{-2}\log^4(2n))$ weighted sites preserving every range within relative error $\epsilon$, in $(k/\epsilon)^{O(k)}N^{O(1)}$ operations for $0<\epsilon\le1/2$ with polynomial dependence on the bit length of $\epsilon$.

Here are the changes to that proof. Ignore zero spaces. In each layer scan remaining sites by decreasing weight, selecting a site if its subspace increases the span, then remove the selected sites at the end of the layer. At most $k$ sites are selected per layer. A site selected at layer $j$ was contained, at each earlier layer, in the sum of previously scanned selected spaces of weight at least its own. Hence a functional seeing that site sees at least one such site at every earlier layer. The same sensitivity score $1/j$ therefore applies, with sum at most $k(1+\log n)$. On any compressed list of length $l$ enumerate complements of sets of sites contained in a sum of at most $k$ listed spaces. Every range is listed by taking a spanning subfamily of its zero sites, and the same sensitivity bound holds even for the extra complements. Thus the rational conditional-expectation selection and the binary merge tree of the cited lemma apply unchanged. Only spans of subspaces and containment tests replace scalar elimination on the vectors. The ranges also control the union of nonzero sites of several functionals, since their common zero space is a subspace and was covered by the same enumeration.

In particular consider fitting a target row by $j$ predictor rows on the full column domain. At each column site use the span of the local columns of the augmented $(j+1)$-row matrix. Apply the selection in dimension $j+1$. Suppose the correct expression disagrees on at most $u$ sites, and every nonzero coefficient combination of the predictors has weight at least $v$ with
$$
 (1-\epsilon)v>(1+\epsilon)u.
$$
Then the selected correct sites span the full coefficient space on projection to predictor coordinates. Indeed otherwise a nonzero prediction would be supported, in the selection, only on erroneous sites, contrary to the weight comparison. Enumerate all subfamilies of at most $j$ selected sites. For each whose scalar columns in the predictor rows span the coefficient domain, solve on any basis of those columns and test the returned expression on all sites at tolerance $u$. The true expression is found. The enumeration is over sites, avoiding a power of the local dimensions. For $j=0$ test zero directly.

## 3. Determining the best first site

Use $\epsilon=1/(8(r+1))$. At each site independently scan its scalar rows for a basis of the corresponding ideal row image. Given its current independent ideal pivots, fit the observed next row to their observations at tolerance $a$. Any actual ideal relation holds away from the same at most $a$ column sites because the entire test involves just one row site. Every nonzero prediction has weight at least $\Delta_X-a$. This gives the selection inequality since $\Delta_X>4a$ for nonzero ideals. A false passing expression would give a nonzero ideal row of weight at most $2a$. Failure therefore means independence. At zero rank every observed row fits the empty basis at tolerance $a$ and the output is zero. Otherwise choose a site of largest recovered dimension and start with its recovered pivot basis.

## 4. Accumulating contributions

Scan the other sites, and within each scan all its scalar rows. Keep independent ideal pivots by the following test. Let $c$ be the number of distinct sites among the pivots and the row being tested. Use tolerance $ca$. An ideal relation passes on all sites outside the union of the $c$ error neighborhoods. Nonzero predictions have weight at least $\Delta_X-la$, where $l$ counts the sites supporting the earlier pivots. One subtlety is that $l$ may equal $c$ when the current site has already contributed a pivot.

In fact $l\le r-d+1$ throughout because $d$ independent rows came from the first site and every further contributing site increased rank. Set $D=r-d+2$. Then $c\le D$, while $l\le D-1$. Therefore $\Delta_X-la>(D+1)a$ and the selection inequality holds against $u\le Da$, using $D\le r+1$. When $a=0$ the strict positivity is enough. Any passing relation coincides with an ideal relation since a wrong one would have support at most $2ca<\Delta_X$. Insert the row precisely on failure. These conclusions inductively justify the independence used above.

The collected expression rows, with identity coefficients on pivots and zeros for later additions, give a matrix $C$ whose column space is exactly that of $L$. Fit each scalar column of $A$ by $C$ using block row sites as the positions, with tolerance $b$. A true expression exists and every nonzero prediction has weight at least $\Delta_Y>2b$. The selection test applies and two passing expressions cannot differ. This recovers the full ideal.

The runtime follows from Section 2 by absorbing logarithmic powers into the rank factor and polynomial input length, exactly as in the scalar argument. Each admissible ideal is recovered by any execution. Thus different choices of first site, coordinate bases or orders do not affect the intrinsic output. This proves Theorem 1.

## 5. A shared subspace giving sharp examples

Put $k=r-d+1$. Take the two symmetric scalar ideals of [Sharp Spread Threshold, Section 4](../SharpSpreadThreshold/SpreadThreshold29.md) at rank $k$. For clarity, take the orthogonal projection onto the row space of the $k$ by $2k$ Vandermonde matrix on distinct rational arguments and subtract the identity for the second ideal. Both have minimum nonzero support $k+1$ by the polynomial root bound and independence of any $k$ columns. Replace each scalar entry by a constant square of side $2a$. The resulting two matrices $P_1,P_2$ have minimum support $2a(k+1)$. Neither has any zero row, since the original two projection spaces see every coordinate.

At each of the $4ak$ sites use $d$ coordinates. For $e=1,2$ take the bilinear form with block at $i,j$ equal to
$$
 \operatorname{diag}(P_e(i,j),I_{d-1}).
$$
After grouping by coordinate index, this is $P_e$ together with $d-1$ all-ones matrices, of total rank $k+d-1=r$. Every site contributes $d$ independent rows. The last $d-1$ directions are shared by all sites. A row combination nonzero on any of these common directions has full site support, while in the first coordinate alone the minimum support is $2a(k+1)$. This proves the required spread.

The scalar matrices differ only on the diagonal squares of side $2a$. On each square take a symmetric pattern with $a$ marked positions per row, using cyclic differences $\pm1,\ldots,\pm\lfloor a/2\rfloor$ and adding zero for odd $a$. Observe the first block ideal on those marked positions and the second elsewhere. The observation is symmetric and within $a$ erroneous blocks per row and column of both ideals. This proves Theorem 2. $\square$
