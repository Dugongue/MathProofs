# Linear stability of the sharp distance to lower rank

The minimum support of the row and column spaces forces a sharp lower bound on the weight of a rank drop. We show that near equality forces an **exact** projection structure after deleting mass proportional to the excess. In particular the rank can drop only by one near the threshold, and a field without the corresponding MDS space has a uniform gap above the threshold.

## 1. Statement

Sites are groups of rows or columns with positive real masses. A vector's support is the mass of its nonzero sites. Matrix weight $w$ adds the products of the endpoint masses over nonzero blocks. We use the distance bound of [Exact Rank Distance](../ExactRankDistance/RankDistance46.md) and the geometry of [Rank Distance Extremizers](../RankDistanceExtremizers/RankExtremes47.md).

**Theorem 1.** Fix $l\ge1$, put $n=2l+1$, $k=l+1$. There exist $\epsilon_l>0$ and $C_l<\infty$ depending only on $l$ with the following property over **all** fields and all site dimensions. Suppose
$$
 \operatorname{rank} M\le l<\operatorname{rank}L,
 \qquad w(L-M)\le DE\left(\frac{2l+1}{(l+1)^2}+\epsilon\right),
 \qquad 0\le\epsilon\le\epsilon_l ,
$$
where the nonzero column and row combinations of $L$ have supports at least $D,E$ respectively. Then the ranks of $L,M$ are exactly $k,l$. Both admit a joint representation
$$
 L=XPY^{\mathsf T},\qquad M=X(P-I_n)Y^{\mathsf T},
$$
where $P$ is an idempotent of rank $k$ and both its row and column spaces are MDS, meaning that restriction to any $k$ coordinates is bijective.

After deleting row and column sites of respective masses at most $C_l\epsilon D$ and $C_l\epsilon E$, the columns of each of $X,Y$ have pairwise disjoint site supports. The row groups supporting the columns of $X$ have masses within $C_l\epsilon D$ of $D/k$, and the corresponding masses for $Y$ are within $C_l\epsilon E$ of $E/k$. Unused sites may be ignored. Thus on the retained domain the difference consists of exactly $n$ disjoint full rectangular components of rank one.

Consequently if the higher rank is at least $l+2$, or if the field admits no length-$n$ dimension-$k$ MDS space, every such rank reduction costs more than
$$
 DE\left(\frac{2l+1}{(l+1)^2}+\epsilon_l\right).
$$
We prove existence of a uniform neighborhood without an explicit radius. The linear order of the exceptional mass inside that neighborhood is sharp.

## 2. A sequential structural lemma

Normalize the two mass scales so that $D=E=1$. Put
$$
 F(a,b)=\frac{a+b+1}{(a+1)(b+1)},\quad
 d=1/(a+1),\quad e=1/(b+1),\quad n_0=a+b+1.
$$
Fix $a,b\ge1$. Consider any sequence of matrices $N$ of ranks $t>a+b$. Within their column and row spaces assume there are distinguished subspaces of codimensions at most $a,b$ respectively, with minimum support at least one. Suppose $w(N)\to F(a,b)$. Fields, site dimensions, mass distributions and even the ranks may vary along the sequence. The following estimates use $o(1)$ along that sequence.

**Lemma 2.** Eventually $t=n_0$. There are factorizations $N=XY^{\mathsf T}$ with $n_0$ columns such that, outside $o(1)$ mass on either side, active sites are partitioned into $n_0$ groups on each side. The rows of $X$ on group $i$ use only coordinate $i$, with the same assertion for $Y$. Their group masses are $d+o(1)$ and $e+o(1)$ respectively.

### 2.1. Removing a neighborhood

Call the mass of a site's nonzero neighbors its degree. Ignore inactive sites. As in the sharp distance proof, let $x,y$ be the minimum row and column degrees and let
$$
 A=F(a,b-1),\qquad B=F(a-1,b).
$$
Eventually $x,y<1$, since each active side has mass at least one and the weight tends to a number below one. The proof of the two-subspace bound gives
$$
 w(N)\ge xy+\max\{A(1-x),B(1-y)\}\ge F(a,b).
$$
The last expression in $x,y$ has the unique minimizer $(e,d)$ on the unit square. Indeed with $z$ the displayed maximum, $z\ge\min(A,B)$ is strictly above the minimum. Otherwise replace $xy$ by its lower bound $(1-z/A)(1-z/B)$. Adding $z$ gives a quadratic with unique minimum $F(a,b)$ at $z=(a+b)/((a+1)(b+1))$ and both factors there are positive. Equality forces $x=e,y=d$. By compactness $x\to e$ and $y\to d$. The active masses are bounded because degrees are bounded away from zero.

For **any** row site of degree $e+o(1)$, let $S$ be its neighborhood. Delete the columns in $S$. If the rank drops by $h$, then $1\le h\le b$, since the restriction kills a nonzero scalar row but is injective on the distinguished row space. The residual satisfies the hypotheses of the two-subspace bound with parameters $a,b-h$ and supports $1,1-|S|$. Here $|S|$ denotes mass. This follows by intersection on the column side and injective restriction on the row side, and $t-h>a+(b-h)$.

The weight lost is at least $y|S|$. The remaining weight is at least $(1-|S|)F(a,b-h)$. Their limits for $h=1$ already sum to $F(a,b)$, so strict monotonicity in the second argument forces $h=1$ eventually. In particular
$$
 \sum_{j\in S} m_j(\deg j-y)=o(1),
$$
where $m_j$ denotes column mass. The residual, after rescaling its column masses by $1/(1-|S|)$, is a near equality sequence for $a,b-1$. If $b>1$, the minimum-degree argument just given shows that every active residual row has degree at least $(1-|S|)/b-o(1)=e-o(1)$ in original masses. If $b=1$, the entire residual row space has minimum support at least $1-|S|$, giving the same conclusion. These arguments hold with the two sides interchanged.

In particular, if two rows have degrees $e+o(1)$ and their neighborhoods overlap in mass bounded below by a positive constant, then their neighborhoods are eventually identical. Otherwise after deleting one neighborhood the other would have positive degree strictly below $e-o(1)$ along a subsequence. Apply the assertion in each direction. The analogous conclusion holds for columns.

### 2.2. Total active masses

For the same $S$ we claim that row sites of total mass at least $d-o(1)$ have their whole neighborhood inside $S$. To see this, first discard from $S$ columns of mass $o(1)$ so that all remaining columns have degrees uniformly $d+o(1)$. This is possible by the preceding excess sum, for example by removing degrees above the minimum plus the square root of that sum. On every remaining column the transposed excess sum over its row neighbors is uniformly $o(1)$. Uniformity follows by picking a violating column along a subsequence if needed. Hence the total weight of incidences between $S$ and rows of degree above $x+\gamma$ is $o(1)$ for some $\gamma\to0$, by summing the excesses and using a square-root cutoff again. Discarded columns contribute $o(1)$ because the active row mass is bounded.

Among rows with degree at most $x+\gamma$, those with a neighbor outside $S$ have overlap mass $o(1)$ with $S$ uniformly, by the residual minimum-degree bound. Their contribution is again $o(1)$. The total incidence weight at $S$ is $de+o(1)$. Since any remaining row contributes at most $|S|=e+o(1)$ per unit mass, the claim follows.

We now prove by induction that the total active masses are $n_0d+o(1)$ and $n_0e+o(1)$. If $b>1$, apply the induction hypothesis to the rescaled residual of Section 2.1. Its active row mass is $(n_0-1)d+o(1)$. Adding the vanished rows from the claim gives the required lower bound. Its active column mass in original units is
$$
 (n_0-1)(1-|S|)/b+o(1)=(n_0-1)e+o(1).
$$
Adding back $S$ gives the other bound. If $a>1$ use the transposed argument instead. At $a=b=1$ the residual active row mass is at least one by its distinguished column subspace. Adding at least $d-o(1)$ gives the desired row lower bound, and transposition gives the column bound. In all cases the opposite inequalities follow by dividing the total weight by the minimum degrees. This proves the induction.

### 2.3. Exact components outside negligible mass

The total active masses and minimum degrees imply that all but $o(1)$ mass on each side has degrees uniformly $e+o(1)$ for rows and $d+o(1)$ for columns. Indeed the degree excess above the minimum has integral $o(1)$ on each side. Keep these low-excess sites and discard the rest temporarily.

Take any retained row with neighborhood $S$ in the original matrix. By Section 2.2 there is mass at least $d-o(1)$ of retained rows whose neighborhoods lie in $S$. Their neighborhoods have degree $e+o(1)$, so by the overlap assertion they equal $S$ exactly. Hence all retained columns in $S$ share these neighbors and have identical full neighborhoods by the column overlap assertion. Every retained row meeting any such column therefore meets all retained columns in $S$, of mass $e+o(1)$, so its full neighborhood also equals $S$. This gives a full isolated rectangle in the retained graph, with masses $d+o(1),e+o(1)$ by the degree bounds. All estimates are uniform by subsequence selection as before.

Each retained site still has positive degree there. These rectangles cover all retained sites, and their number is eventually exactly $n_0$ by the total masses and integrality. The scalar rows of a single row group, even before restricting columns, span a space of dimension one. Indeed all vanish on removing $S$, which lowers rank by exactly one. The analogous assertion holds for column groups. The retained rectangle matrix consequently has rank $n_0$.

If $t>n_0$, the distinguished column subspace has dimension greater than $n_0-a$. Vanishing on any $n_0-a$ retained row groups imposes at most that many linear conditions by the one-dimensional row spans. There would be a nonzero member supported on mass at most $ad+o(1)<1$, impossible. Thus $t=n_0$. Choose one scalar row of nonzero retained restriction per row group as a basis and express all rows in it, obtaining $X$. Take the chosen scalar rows as $Y^{\mathsf T}$. The isolated rectangles give exactly the claimed coordinate supports and prove Lemma 2. $\square$

## 3. Upgrading negligible mass to linear loss

Keep the normalization of Lemma 2. In its factorization give each active row site $i$ a set $S_i$ of coordinates used by its rows in $X$. Call it mixed if $|S_i|\ge2$, now using cardinality for coordinate sets. Write $m_i$ for its mass and set
$$
 A_g=\sum_{i:g\in S_i}m_i,\qquad
 U=\sum_{g=1}^{n_0}A_g-n_0d.
$$
Define $B_g,V$ analogously on the column side using $Y$ and $e$. Write $u,v$ for the respective mixed masses. Initially $U,V,u,v=o(1)$ by Lemma 2.

The inverse image under $X$ of the distinguished column subspace has codimension at most $a$. For any set $T$ of $a+1$ coordinates, it contains a nonzero vector supported within $T$ by dimension. Consequently
$$
 \sum_{i:S_i\cap T\ne\varnothing}m_i\ge1,\qquad
 \sum_{g\in T} A_g\ge1.
$$
For a uniform such $T$ the second sum overcounts the first in expectation by at least $a(a+1)u/(n_0(n_0-1))$, since each mixed site has a specified pair of coordinates which may both be chosen. Therefore
$$
 U\ge \frac{a}{n_0-1}u,\qquad V\ge\frac{b}{n_0-1}v.
$$
Moreover $\max_g |A_g-d|\le C_{a,b}U$. In fact all the subset slacks $\sum_{g\in T} A_g-1$ are nonnegative with mean $(a+1)U/n_0$. Their maximum is at most their sum, and exchanging one coordinate in a set bounds all pairwise differences of the $A_g$. Use their mean to obtain the claim. The same holds for $B_g$.

The sum $\sum_g A_g B_g$ counts each block with multiplicity the number of shared coordinates. If either site is pure, this counts its nonzero status exactly, since a single shared coordinate gives a nonzero outer product over any field. For mixed pairs the overcount is at most $n_0$ per unit mass. Thus for a constant depending only on $a,b$,
$$
\begin{aligned}
 w(N)&\ge \sum_g A_g B_g-n_0uv\\
 &\ge F(a,b)+eU+dV-C'_{a,b}UV .
\end{aligned}
$$
Since $U,V=o(1)$ and both are nonnegative, the excess above $F(a,b)$ is eventually at least $(eU+dV)/2$. Both mixed masses and the deviations of all pure group masses are consequently bounded by a constant times that excess. This argument provides a uniform linear constant along every sequence. Hence the claim holds on some uniform neighborhood of equality, since a failure at arbitrarily small excess would provide a contradicting sequence.

## 4. Application to a rank drop

Take $N=L-M$ as in Theorem 1. Let $a,b$ denote the codimensions within its column and row spaces of their intersections with the corresponding spaces of $L$. As in [Exact Rank Distance, Section 3](../ExactRankDistance/RankDistance46.md), they are at most $\operatorname{rank}M\le l$, and
$$
 t=\operatorname{rank}N\ge a+b+\operatorname{rank}L-\operatorname{rank}M>a+b.
$$
The distinguished subspaces inherit support at least one after normalization. Since $w(N)\ge F(a,b)$ in these units and $F(l,l)$ is strictly below the other finitely many possibilities with $0\le a,b\le l$, near equality forces $a=b=l$ and $\operatorname{rank}M=l$.

By Lemma 2, eventually $t=2l+1$ and hence $\operatorname{rank}L=l+1$. Both sum spaces of $L$ and $M$ then have dimension $2l+1$ and equal the corresponding spaces of $N$. Thus $N=XY^{\mathsf T}$ as above yields $L=XPY^{\mathsf T}$ and $M=X(P-I)Y^{\mathsf T}$. The ranks of $P,P-I$ sum to $n$ and their kernels meet trivially, so $P$ is idempotent. A nonzero column-space vector of $P$ supported on at most $l$ coordinates would give a nonzero column combination of $L$ of mass at most $l/(l+1)+o(1)<1$, including all mixed sites. Thus the column space is MDS. The same holds for rows.

Section 3 now gives the stated linear bounds after rescaling. All eventual assertions apply uniformly on a sufficiently small neighborhood, by the same contradiction-sequence argument. This proves Theorem 1. $\square$

## 5. Sharpness of the linear order

Start with a rational equality example at $D=E=1$ with $n$ scalar sites on each side of mass $1/k$, $X=Y=I_n$ and $P$ the projection onto a rational Vandermonde space of dimension $k$. This is the construction of [Rank Distance Extremizers](../RankDistanceExtremizers/RankExtremes47.md). Adjoin a single row site of mass $h>0$ to $X$ with coefficient row the sum of the first two coordinate vectors. Both ranks persist and minimum supports cannot decrease. The added row of the difference has two nonzero entries, so the excess is $2h/k$.

Any repair of the support pattern to isolated full rectangles by deleting $o(h)$ mass on each side must keep every site for small $h$. The new row connects two formerly isolated diagonal positions without filling the other two corners of their square. That component is not a full rectangle. Thus the deletion order cannot be improved uniformly. $\square$
