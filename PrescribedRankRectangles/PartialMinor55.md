# Clean rectangles of prescribed rank in a matrix of arbitrary higher rank

A full-rank minor may be destroyed long before all minors of a smaller specified order disappear. We show that the latter threshold depends on the **requested order** alone once the two minimum support bounds are given. The surviving minor can be found in polynomial time. The proof gives a two-sided statement for arbitrary matroids, with target ranks that may be different from one another and strictly smaller than the ground ranks.

## 1. The minor theorem

Rows and columns are grouped into sites of positive mass. Nonzero support of a vector counts the total mass of its nonzero sites. Erasing a block costs the product of the two endpoint masses.

**Theorem 1.** Let $L$ have rank $k\ge t\ge1$ over any field. Suppose every nonzero column and row combination has support at least $D$ and $E$ respectively. Erasures of total cost less than
$$
 DE\,\frac{2t-1}{t^2}
$$
leave a rectangle of rank at least $t$ on which **all blocks are unerased**. In fact one can require that on one side the selected sites span the original full rank, and on the other that they have original rank at least $t$. A surviving nonsingular scalar minor of order $t$ can be found in polynomial time with the erasures given.

The bound is sharp for every $t$ across all $k\ge t$. When $t\ge2$, equality in the minimum erasure cost to destroy all such minors requires $k=t$. In particular for $k>t$ the conclusion holds also at equality.

The weaker implication that no completion to rank below $t$ is possible follows also from [Exact Rank Distance](../ExactRankDistance/RankDistance46.md). A surviving minor is a stronger certificate. Lower-rank completion can fail even with no wholly specified minor of the requested size.

## 2. Two asymmetric targets

Let finite matroids have ground ranks $K_I,K_J$. Group each ground set into sites with positive masses. The rank of a family of sites means the rank of the union of its elements. Write $D,E$ for the minimum masses whose deletion lowers the respective **full** ranks. Let $1\le r\le K_I$, $1\le s\le K_J$. A forbidden pair of sites has weight the product of their masses.

Call a rectangle successful if it has no forbidden pair and at least one of the following holds.

- The row rank is at least $r$ and the column rank is $K_J$.
- The row rank is $K_I$ and the column rank is at least $s$.

**Theorem 2.** If there is no successful rectangle, the forbidden weight is at least
$$
 DE\, F(r,s),\qquad F(r,s)=\frac{r+s-1}{rs}.
$$
Given the two deletion thresholds or lower bounds certifying the strict inequality, a successful rectangle can be found in polynomially many rank queries and elementary operations.

For $r,s\ge2$, equality with no successful rectangle requires $K_I=r$ and $K_J=s$. It occurs precisely in the configurations of [Matroid Basis Blocking](../MatroidBasisBlocking/MatroidProduct52.md): after ignoring loop elements and inactive sites there are $r+s-1$ parallel classes on each side, of masses $D/s,E/r$ respectively. The simplifications are uniform and exactly the paired class products are forbidden, with no extra forbidden pairs at inactive sites.

Applying a full-basis theorem to truncated matroids would change their minimum deletion masses. Here the available ranks beyond the two targets are kept throughout the proof.

## 3. The contraction argument

Remove any rank-zero sites and their incident forbidden pairs. This does not affect the existence of a successful rectangle or the full deletion thresholds. We induct on $r+s$.

If $r=1$, every active row site alone has the required row rank. To prevent success its forbidden neighbors must have mass at least $E$, or else all remaining column sites together still span. The total active row mass is at least $D$. This gives $DE$ as claimed. The other base case is the transpose.

Now take $r,s\ge2$. Write $xE$ for the least forbidden degree of any active row site, measuring degree in column mass. Likewise let the least forbidden column degree be $yD$. When either ratio reaches one, the weight is already at least $DE$. Suppose both are below one.

Choose a minimum row site $i$ of rank $h$ with forbidden neighborhood $S$. Deleting $S$ leaves column rank $K_J$ and column deletion threshold at least $(1-x)E$. Thus if $h\ge r$ we have a successful rectangle immediately. Otherwise **contract** $i$ in the row matroid and discard rank-zero sites. The new ground rank is $K_I-h$, and the row target becomes $r-h$. The full deletion threshold there is at least $D$: any deletion that prevents spanning with $i$ adjoined also prevents spanning in the original matroid, since sites made into loops by the contraction add no rank in the presence of $i$.

If a residual rectangle succeeds with the first target, adjoining $i$ raises its original row rank to at least $r$ while full column rank persists. If it succeeds with the second, adjoining $i$ restores the original full row rank, and the column target is unchanged. No forbidden pair is added. Thus absence of success descends to this residual problem.

The cost removed on $S$ alone is at least $xyDE$. Hence the normalized cost is at least
$$
 xy+(1-x)F(r-h,s)\ \ge\ xy+(1-x)F(r-1,s).
$$
There is also the transposed lower bound $xy+(1-y)F(r,s-1)$. Put $A=F(r-1,s)$, $B=F(r,s-1)$ and $z=\max\{A(1-x),B(1-y)\}$. If $z\ge\min(A,B)$ the desired bound is strict. Otherwise
$$
 xy+z\ge(1-z/A)(1-z/B)+z
 =F(r,s)+\frac{(z-(r+s-2)/(rs))^2}{AB}.
$$
This proves the lower bound.

### Effective selection without computing a minimum cocircuit

Given any certified lower bounds on $D,E$ for which the strict cost test holds, use those lower bounds as the current scales in the argument. No optimization over cocircuits is needed. At rank target one take a minimum-degree site on that side. Its degree is below the opposite scale by the strict cost hypothesis. Otherwise take minimum sites on both sides and compute the two ratios. Both are below one. Select the orientation giving the larger of $A(1-x),B(1-y)$. If the selected site's rank reaches the target, finish immediately. Otherwise the actual residual cost, after subtracting at least $xyDE$ in current scale units, is strictly below the inductive bound with the updated scales. Recurse in this single orientation and adjoin the site on return. The recursion depth is at most $r+s$, and contraction queries are implemented by adjoining the contracted elements and subtracting their rank.

## 4. Why equality spends all available rank

Use the actual full deletion thresholds. Suppose $r,s\ge2$ and equality holds without a successful rectangle. The quadratic forces $x=1/r$, $y=1/s$ and equality in both oriented lower bounds. At every minimizing row site, its rank must be one by strict decrease of $F(\cdot,s)$. The residual thresholds are exactly $D,(1-1/r)E$ and the residual problem attains equality with targets $r-1,s$. The transposed assertion also holds. No cost at all can have been lost to removing rank-zero sites at the outset.

While the row target is greater than one and the column target stays at least two, repeat this row contraction. At every step the row ground rank and target decrease together by exactly one. When the row target reaches one, the residual is an equality case in the base argument. Its active row mass must equal its full deletion threshold, since every active row has forbidden degree at least the current column threshold. Each active row site must therefore span, since otherwise deleting all other sites would drop rank at strictly lower mass. To conclude that the row ground rank is one even for grouped elements, it remains to show that the final active sites have rank one. We use the penultimate step.

At targets $2,s$ before the last row contraction, a minimum row has rank one and degree half the current column threshold. All its neighbors have minimum column degree, since its neighborhood removal costs exactly the product of the two minimum degrees. Each row touching any such neighbor also has minimum degree by the transpose. Removing those columns and contracting the minimum row leaves row target one. Any row still active then has residual degree at least the full residual column threshold, which is half the previous column threshold. Thus a row sharing a neighbor with the minimum row cannot remain active: its residual degree would be strictly smaller. All rows contracted to loops have no neighbors outside the removed set by equality in the cost accounting. They form an isolated component together with the chosen row and its neighbors. Every remaining row now has degree exactly the residual column threshold by base-case equality, hence also had minimum degree before the contraction. It therefore had rank one at that stage. Its rank cannot increase under contraction. This proves that the final active sites all have rank one, completing the base argument and giving $K_I=r$.

Applying the same reasoning in the other orientation gives $K_J=s$. Both targets are now full ranks, so the precise equality classification and converse follow from [Matroid Basis Blocking, Section 3](../MatroidBasisBlocking/MatroidProduct52.md). $\square$

## 5. Returning to matrices

Use the matroids on scalar rows and columns of $L$ with their given sites, and take $r=s=t$. The full deletion thresholds are at least the prescribed supports. In a full rank factorization $L=PQ^{\mathsf T}$ a spanning selection on the column side makes the restricted $Q^{\mathsf T}$ surjective onto the latent space. The rank of the rectangle then equals the selected row rank. The dual argument holds when the row side spans. Thus a successful rectangle gives the required minor by elimination.

For sharpness take $k=t$, use a $t$ by $2t-1$ rational Vandermonde matrix $G$ at distinct arguments and take $L=G^{\mathsf T}G$. Both minimum supports are $t$ at unit masses and erasing the diagonal destroys every order-$t$ minor. The equality restriction for $t\ge2$ follows from Theorem 2, since a strict increase in either actual deletion threshold would force strictness already. $\square$
