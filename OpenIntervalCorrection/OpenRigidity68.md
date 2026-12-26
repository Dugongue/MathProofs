# Exact structure throughout an open range of local error budgets

A discrepancy at the critical local correction threshold has exactly $2h$ paired classes, where $h$ is site height. We show that this discrete structure persists on an open interval. The class masses can vary, but the number of classes and their common discrepancy rank cannot change. This yields an exact feasibility test for arbitrary distributions of the larger allowances in that interval.

## 1. The rigidity theorem

A matrix over any field has row and column sites of arbitrary sizes and positive masses. A site's space is the span of its scalar rows or columns. Its side has height at most $h$ if adjoining sites successively from zero gives at most $h$ strict increases of span. Support counts whole sites by mass.

Take $h\ge2$ and positive $A,B$. Suppose
$$
 d=(h+1)B-\delta,\qquad e=(h+1)A-\epsilon,\qquad
 0\le\delta<B/5,\quad 0\le\epsilon<A/5 .
$$

**Theorem 1.** Suppose $L,M$ have both heights at most $h$. In each matrix every nonzero column and row combination has support at least $d,e$ respectively. Every row site of $N=L-M$ has discrepancy mass at most $A$ and every column site at most $B$. If $N\ne0$, the matrices have equal scalar rank and the following hold.

* Their active row sites and active column sites coincide and partition on each side into exactly $2h$ classes of equal local span within that matrix. The partitions agree for both matrices.
* Nonzero discrepancy blocks form exactly the paired class products under a bijection. Every paired group submatrix of $N$ has one common positive rank $t$.
* Every $h$ groups span on each side. After quotienting the row spaces by the common subspace $\{z^{\mathsf T}L:z^{\mathsf T}N=0\}$, each group contributes dimension $t$ and every $h$ groups give a direct sum equal to the quotient. The analogous column assertion holds.
* For row and column class masses $x_i,y_i$ in paired order one has
$$
 B-\delta\le x_i\le B,\qquad A-\epsilon\le y_i\le A,
$$
and the sums of the smallest $h+1$ masses on the respective sides are at least $d,e$.

There is no restriction on scalar rank. The interval constants are sufficient and no optimality of the endpoints $1/5$ is claimed.

## 2. From nearly full neighborhoods to exact independence

A row site is zero in one matrix exactly when zero in the other, since $A<e$. Relations among rows from at most $h$ sites coincide because $hA<e$. More generally any relation transfers if the union of its discrepancy neighborhoods has mass below $e$. Choosing at most $h$ spanning sites in each matrix proves equality of ranks, say $k$. All these claims have column analogues.

In every spanning family of at most $h$ active row sites the discrepancy neighborhoods have union of mass at least $e-A=hA-\epsilon$. Otherwise express any additional row in a scalar basis of the family. These expressions transfer, giving equal column spaces. Then every column of $N$ is zero since $B<d$. Thus every such family needs exactly $h$ sites. Every active site can begin one by strict increases and therefore has discrepancy mass at least $A-\epsilon$. Two distinct nonzero site spaces admit an order giving two strict increases. They extend to such a family, so the mass of overlap of their neighborhoods is at most $\epsilon$. Equal spans have identical neighborhoods by transfer of two-site expressions, and equality of spans is the same for $L,M$. Partition into these classes.

We need a lower support bound for scalar combinations, since overlap control for entire sites alone need not control a subspace within a site.

**Lemma 2.** Every nonzero row combination of $N$ has support at least $A-\epsilon$. Every nonzero column combination has support at least $B-\delta$.

*Proof.* Let $z^{\mathsf T}N$ be nonzero at column site $j$. Remove the row neighbors of $j$ in $N$. This loses mass at most $B<d$, so the remaining rows of $L$ span. Express $z^{\mathsf T}L$ using at most $h$ remaining sites, with coefficient vector $z'$. Then $(z-z')^{\mathsf T}N$ is a row combination of $M$ up to sign and is nonzero at $j$. Thus
$$
 e\le|\operatorname{supp}(z^{\mathsf T}N)|+hA .
$$
Transpose for the other assertion. $\square$

**Lemma 3.** The row spaces in $N$ of any at most $2h+1$ distinct active row classes sum directly. Likewise for columns.

*Proof.* First consider a strict increasing sequence of at most $h$ row sites in $L$. Its total neighborhood overlap, measured as the sum of neighborhood masses minus the mass of their union, is at most $\epsilon$ by extending to a spanning family. In particular each member overlaps the union of all others on mass at most $\epsilon$.

In fact any list of at most $h$ representatives of distinct active classes increases strictly in $L$. Suppose an initial strictly increasing list is followed by a site in its span. Express a scalar row there with nonzero discrepancy in terms of the earlier sites. The expression transfers to $M$, hence to $N$. Some earlier site contributes a nonzero discrepancy combination. Its support in that relation is contained in the overlap of its neighborhood with the other earlier neighborhoods and the new one. This has mass at most $2\epsilon$ by the preceding paragraph and the distinct-pair overlap bound. Lemma 2 rules this out since $2\epsilon<A-\epsilon$.

Therefore the overlap estimate holds for any at most $h$ distinct classes. In a relation among at most $2h+1$ classes of $N$, single out a nonzero contribution. Partition the other at most $2h$ classes into at most four sets of size at most $h-1$, possible since $h\ge2$. The singled-out neighborhood overlaps each set's union on mass at most $\epsilon$. This contradicts Lemma 2 since $4\epsilon<A-\epsilon$. The proof on columns is identical. $\square$

## 3. Counting classes and eliminating extra incidences

Let $n,m$ count the active row and column classes. For the row quotient put $K_R=\{z^{\mathsf T}L:z^{\mathsf T}N=0\}$ and similarly put $K_C=L(\ker N)$. Both are unchanged on replacing $L$ by $M$. If $z$ is supported on at most $h$ row classes, then
$$
 z^{\mathsf T}L\in K_R\quad\Longleftrightarrow\quad z^{\mathsf T}N=0.
$$
Indeed subtract a representation using coefficients killing $N$. The discrepancy would then belong to the row space of $M$ but have support at most $hA<e$, proving the forward direction.

Let $t_i>0$ be the rank of the rows of $N$ in class $i$. By Lemma 3 and this equivalence the dimension contributed to the quotient by any at most $h$ classes is the sum of the corresponding $t_i$. Every $h$ distinct classes span in $L$ by the strict increase result and height. Each row class has mass at most $B$ since its members share a nonempty neighborhood. Annihilating $h-1$ classes by a nonzero functional now gives
$$
 d\le (n-h+1)B,\qquad n\ge2h.
$$
All sums of $h$ of the $t_i$ equal $k-\dim K_R$, so they are constant termwise, say $t_i=t$. Similarly $m\ge2h$ and all column-class discrepancy ranks are $s$ with $k-\dim K_C=hs$.

By the block rank inequality of [Critical local corruption, Section 1](../CriticalHeightDiscrepancy/Critical64Plus67.md),
$$
 \operatorname{rank}N\le 2k-\dim K_R-\dim K_C=h(t+s).
$$
Indeed the block array with rows of blocks $(N,M)$ and $(M,-M)$ has rank $2k$. Its top block row has rank $\operatorname{rank}N+\dim K_R$, and the image contains all $(0,Mv)$ for $v\in\ker N$. Lemma 3 gives the reverse lower bounds $2ht,2hs$. Thus $s=t$ and equality holds. Any additional row or column class contradicts Lemma 3 on $2h+1$ classes. Consequently $n=m=2h$.

Annihilate the largest $h-1$ row classes to obtain the claimed sum bound for the smallest $h+1$. Since every class has mass at most $B$, the smallest has mass at least $B-\delta$. Similarly column masses lie in $[A-\epsilon,A]$. Every class product has either full discrepancy or none by equality of neighborhoods within classes. No row class can meet two column classes since $2(A-\epsilon)>A$, and conversely. Thus the incidence is exactly a pairing. The individual ranks are the paired block ranks. This proves Theorem 1. $\square$

## 4. A complete profile criterion in this range

Allow row-site error budgets in $[0,A/2]$, and column-site budgets in $[0,B/2]$. Assume finitely many budget levels on each side with specified rational upper bounds on available site mass at each level, allowing unlimited mass at level zero. Denote by $R(c)$ and $C(c)$ the total available masses of rows and columns with budget **at least** $c$. Sites can be split into arbitrary rational masses. Let all numerical parameters be rational.

Inside a trusted rectangle each row and column site may have errors on opposite mass at most its budget. Outside it there is no condition. Omitted row and column masses are at most $p,q$. Require both ideal heights at most $h$ and minimum supports
$$
 D=2p+d,\qquad E=2q+e,\qquad D>3p\quad\text{or}\quad E>3q,
$$
where the last alternative is imposed in addition to the two equalities.

**Theorem 4.** A universal simultaneous correction of the true rank exists precisely when the following finite feasibility problem has **no** solution. Seek positive rational masses $x_i,y_i$ for $1\le i\le2h$ such that

1. $x_i\le B$, $y_i\le A$, and the sums of the smallest $h+1$ on the two sides are respectively at least $d,e$.
2. For each value $c$ occurring among the $y_i/2$ and each value $c'$ among the $x_i/2$,
$$
 \sum_{i:y_i/2\ge c} x_i\le R(c),\qquad
 \sum_{i:x_i/2\ge c'} y_i\le C(c').
$$

One may impose $x_1\le\cdots\le x_{2h}$ and $y_1\ge\cdots\ge y_{2h}$ simultaneously.

*Proof.* Consider patches on rectangles omitting at most $p,q$ mass, respecting local budgets and heights and with supports at least $D-p,E-q$. Their overlap preserves full ranks and supports at least $d,e$. A disagreement there satisfies Theorem 1 since the discrepancy at each site is at most twice its individual budget. The paired masses must therefore satisfy condition 1. Every row in group $i$ needs budget at least $y_i/2$ and similarly on columns, proving condition 2. If infeasible, all patches agree on overlaps. They can be enumerated by the mask search of [Critical local corruption, Section 2](../CriticalHeightDiscrepancy/Critical64Plus67.md) since $(h+1)A/2<e$ and $B/2<d$ ensure the required clean pivot restrictions. Every true explanation gives a patch. Align to one reference on full-rank overlaps. Transitions agree because the triple intersection spans on one side by $D>3p$ or $E>3q$. The product of the combined factors, extended by zero elsewhere, is an intrinsic simultaneous answer. This is a finite construction.

Conversely the tail inequalities permit assigning the required masses at budget levels meeting the demands. Process demands in descending order, splitting masses as needed. At each step the cumulative inequality ensures enough capacity remains. Do this independently on the two sides.

Use $2h$ paired groups of these masses. Take the rational projection onto the columns of a $2h$ by $h$ Vandermonde matrix at distinct nodes, orthogonal for the ordinary dot product, and the same projection minus identity. Repeat the corresponding scalar row and column at every site of each group. Both products have rank $h$, and any $h$ distinct groups are independent on either side by Vandermonde and complementary-space duality. Append two private sets of row sites of mass $p$ each and two of column sites of mass $q$ each, all of allowance zero. Split into singleton groups no larger than the smallest common mass on that side. Extend each factorization separately, avoiding finitely many proper spans at each addition to preserve independence of every $h$ groups. The largest $h-1$ groups can be taken among common groups. At most $h-1$ groups vanish under a nonzero functional, so condition 1 gives the required supports.

Give each explanation one private set on each side and the common rectangle. On that rectangle only paired products differ. Split every assigned budget portion equally into two sites with identical coordinates. Take the first product on matched halves and the second on crossed halves in each differing group product. Local error masses are exactly $y_i/2$ and $x_i/2$ on the common sites. Copy each product on blocks trusted only by it and fill unused entries arbitrarily. The conflict is genuine.

Finally fix the multiset on each side. For each threshold on the $y_i$ the sum of the corresponding $x_i$ is minimized by pairing the largest $y_i$ with the smallest $x_i$. The same pairing minimizes all reverse sums too. This proves the order assertion. By enumerating relative orders and ties with the finitely many budget breakpoints, all remaining tests become rational linear inequalities, including strict inequalities when appropriate. This proves finiteness and the theorem. $\square$
