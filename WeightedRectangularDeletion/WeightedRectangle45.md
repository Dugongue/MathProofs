# The sharp two-sided deletion inequality for weighted rectangular repair

We allow arbitrary rational masses at the two families of sites. The price of deleting a row depends on how many columns have already been lost, and conversely. The mixed term in that price can be attained exactly over the rationals, with no divisibility restriction on the masses.

## 1. Statement

An observation $A$ is a rectangular bilinear array on two families of explicitly based spaces, with row sites $I$ and column sites $J$. Write $|S|$ for the sum of site masses in a set on either side. All masses are positive rationals. A wrong block at $i,j$ costs the product of its two endpoint masses.

An explanation has an ideal $L$ over any field, of rank at most $r\ge1$. The minimum nonzero column and row combination supports in mass are at least $D,E$ respectively, positive rational bounds. Exceptional row and column sets $O_I,O_J$ have masses at most $p,q$. All incident blocks are unrestricted. The total cost of wrong blocks off those sets is at most $m$. Put
$$
 s=r+1,\qquad a=E/(6s),\qquad b=D/(6s),\qquad
 B=p+m/a,\qquad C=q+m/b .
$$
Use rational budgets and assume $D\le |I|$, $E\le |J|$.

**Theorem 1.** Suppose $B\le D/6$ and $C\le E/6$. A single matrix of the true rank can be returned deterministically in $(r+2)^{O(r^3)}N^{O(1)}$ operations, where $N$ includes the binary lengths of the rational data. The answer is equivariant under site relabeling with masses transported and independent local basis changes. For every explanation one may delete its exceptional sets and additional rows and columns of respective masses $x\le B-p$, $y\le C-q$ to get exact agreement, with
$$
 \boxed{x(E-2q-y)+y(D-2p-x)\le 2m.}
$$
In particular the bounds have no dependence on the ratio of the smallest and largest masses in the parameter factor. The algorithm uses field operations with the ordinary rational and combinatorial bit costs.

**Theorem 2.** The displayed bound is attained on rational rank-one families. For positive rational $x,y$ with $d=D-2p-x>2(p+x)$ and $e=E-2q-y>2(q+y)$ there are data of budget $2m=xe+yd$ such that for every equivariant answer there is an explanation requiring at least $p+x$ row mass and $q+y$ column mass deleted, whenever deletions are smaller than $d/2$ and $e/2$ respectively. These examples occur within Theorem 1 for sufficiently small ratios at fixed rank.

For unit masses the proof also works with
$$
 B=p+\lfloor m/(\lfloor a\rfloor+1)\rfloor,\qquad
 C=q+\lfloor m/(\lfloor b\rfloor+1)\rfloor
$$
for integral omission budgets. This follows from the counting step below. The joint bound extends the one-square charging argument of [Quadratic Deletion Law](../QuadraticDeletionLaw/DeletionLaw44.md).

## 2. From unweighted procedures to reliable weighted coordinates

Call a nonexceptional row light if the total column mass of its errors outside $O_J$ is at most $a$. Use the transposed condition with $b$ for columns. The light domains $U,V$ miss at most $B,C$ mass by summing product costs. In the unit case a nonlight nonexceptional row costs at least $\lfloor a\rfloor+1$, giving the alternative bounds. The rectangle $U\times V$ retains rank, since restriction to either domain is injective on the corresponding ideal space.

We use [Robust Basis Game, Theorem 3](../RobustBasisGame/RobustGame43.md) for unweighted simultaneous rectangular repair, with the parameter $\eta=1$. To avoid expanding denominators, on the row side take $K=120s n_I$, where $n_I$ is the number of row sites. Replace each site of mass $w$ by
$$
 \lceil K\min\{w,D\}/D\rceil
$$
identical copies, duplicating its local space and all its entries. Use the analogous rule with $E,n_J$ on the column side. Rank is unchanged. A functional with original support of mass at least $D$ has support at least $K$ copies on the row side. Any set of mass at most $u$ has at most $K u/D+n_I$ copies. There are polynomially many copies apart from a rank factor. The numbers used for budgets can be rounded down after adding the $n_I$ allowance.

On the row side the inflated omission and ordinary budgets divided by $K$ are at most $1/6+1/(120s)$ and $1/(6s)+1/(120s)$. Three times the first is below one, and twice the first plus $2s$ times the second is below one. The same holds on the column side. Thus the cited theorem applies, with room on both sides. Keep one copy of each site in the resulting matrix. It still has full true rank since it agrees on every original light rectangle. In any full factorization $X Y^{\mathsf T}$ of this restriction, for each explanation one can factor $L=P Q^{\mathsf T}$ with $X_U=P_U$, $Y_V=Q_V$. Indeed the full-rank products on the light rectangle agree, so the corresponding column bases differ by a unique invertible transformation, and the other bases by inverse transpose. Return zero directly in rank zero.

### Whole-site fits with masses

In all following fits on the column side the design agrees on $V$ with the true column labels after taking compatible frames. Each nonzero predicted scalar row there has weight at least $E-C$. We seek entire block rows satisfying a common tolerance at most $E/2$. Every qualifying label has a set of correct sites retaining weight at least $E-C-E/2\ge E/3$. Use the same rounded copies on this side to list candidate labels by [Rank-Only Mixed Repair, Section 1](../RankOnlyMixedRepair/RankOnly40.md). The correct sites retain at least one third of the column scale, while the other sites occupy at most $1/2+1/(120s)$ times that scale. Thus the required factor-two condition holds. Verify on the original masses to obtain the exact list, independent of rounding. Transpose this argument for row designs.

### Removing the initial choices

List left labels against $Y$ at tolerance $2C+a$, and right labels against $X$ at tolerance $2B+b$. These are below half the respective scales. At a light row the true label qualifies and no alternative does, since on $V$ an alternative would have a difference of weight at most $2C+2a<E-C$. The transposed assertion holds at light columns.

Repeatedly delete any left label having less than $|J|-C-a$ mass of matching right sites, and any right label having less than $|I|-B-b$ mass of matching left sites. A site matches if some surviving label there gives the observed block with the label being tested. All light labels survive. Every final left label misses at most $C+a$ mass of matches on $V$ and so is unique since $2(C+a)<E-C$. Likewise on the other side.

For independence of the initial matrix, define conceptual left labels as all labels missing at most $C+a$ mass of matches against the true $Q_V$, and symmetrically on the other side. All conceptual labels were listed, since at most another $C$ or $B$ mass was outside the designs' correct domains. All final labels are conceptual. Pruning gives the greatest qualifying system by monotonicity, so the actual and conceptual final systems coincide. Write $X^0,Y^0$ for the resulting labels, zero elsewhere. With any fixed explanation in the corresponding frame these are intrinsic and correct on $U,V$. The tests are on whole blocks and transform under the indicated symmetries.

## 3. Freezing and refitting

Call a row site easy if the observed block row admits a label against $Y^0$ at cost at most $E/4$, measuring only the column mass of errors. The label is unique by the support on $V$. Call the others hard. Freeze these easy labels. Transpose the definition using $X^0$ and $D/4$ for columns. Every light site is easy with its true label since $C+a\le E/4$ and $B+b\le D/4$.

Write $t_J$ for the hard column mass. For a hard row, fit against just the frozen easy column labels with cost strictly below $(E-t_J)/2$. Use the unique least-cost label among such fits if it exists, and zero in case of absence or tie. Similarly fit the hard columns against frozen easy rows. All lists are obtained as in Section 2. The returned product has true rank since the light rectangle is unchanged. The two rounds of fits and their tie rule are intrinsic and commute with the symmetries.

## 4. Charging disjoint rectangles

Relative to one explanation let $x,y$ be the masses of nonexceptional rows and columns with wrong final labels. Only nonlight sites can be wrong. On each side classify the nonexceptional sites as follows.

| Class | Row mass | Column mass |
| --- | --- | --- |
| Easy and correct | $|I|-\ell_I$ | $|J|-\ell_J$ |
| Easy and wrong | $u_I$ | $u_J$ |
| Hard and correct | $v_I$ | $v_J$ |
| Hard and wrong | $w_I$ | $w_J$ |

Thus $x=u_I+w_I$, $y=u_J+w_J$. Denote the first domains by $G_I,G_J$. They contain $U,V$, so $\ell_I\le B$, $\ell_J\le C$. Write $o_J=|O_J|$ and $e_J$ for the easy exceptional column mass. Then
$$
 \ell_J=o_J+y+v_J,\qquad t_J=w_J+v_J+o_J-e_J.
$$

For a nonexceptional row outside $G_I$ let $d_i$ be the mass of actual errors toward $G_J$. We have the following bounds.

- For an easy wrong row the chosen prediction differs from truth on at least $E-C$ mass in $V$ and costs at most $E/4$. Hence $2d_i\ge 3E/2-2C$.
- For a hard correct row even its true label cost more than $E/4$ against $Y^0$, of which at most $C$ could be outside $V$. Thus $2d_i\ge E/2-2C$.
- For a hard wrong row the true label costs at most $d_i+u_J+e_J$ on the frozen design. If this cost reaches $(E-t_J)/2$, then $2d_i\ge E-t_J-2u_J-2e_J$. Otherwise another label of no higher cost exists, and on $G_J$ it differs from truth on at least $E-\ell_J$ mass. Thus $2d_i\ge E-\ell_J-u_J-e_J$. The two right sides are equal and at least $E-2q-y-u_J-v_J$.

Apply the transposed bounds for column errors toward $G_I$. The two charged rectangles are disjoint, since the row charges exclude $G_I$ and the column charges lie inside $G_I$. Multiply by endpoint masses and sum. This yields
$$
\begin{aligned}
 2m\ \ge\ & x(E-2q-y)+y(D-2p-x)\\
 &+(u_I+v_I)(E/2-2C-w_J)\\
 &+(u_J+v_J)(D/2-2B-w_I).
\end{aligned}
$$
The last two terms are nonnegative since $w_J\le C\le E/6$ and $w_I\le B\le D/6$. Removing the wrong labels and the exceptional sets leaves exact agreement. This proves Theorem 1.

## 5. Simultaneous attainment

Take ordinary row sites of masses $d/2,d/2$, auxiliary row sites of masses $p,p$ and a special row of mass $x$. Use ordinary column sites of masses $e/2,e/2$, auxiliary column sites of masses $q,q$ and a special column of mass $y$. Omit zero-mass sites. Each ordinary or auxiliary pair has a positive and a negative member. All spaces are scalar over the rationals.

Observe ones between nonspecial sites, and one at the special pair. From either special site to the nonspecial sites opposite it observe their signs. An automorphism swaps each sign pair and multiplies both special coordinates by $-1$. It preserves all observations. Therefore in any equivariant output the entries between a special site and the two opposite ordinary sites are negatives of one another.

Take the rank-one ideal with all factors one except on the two negative auxiliary sites, which are exceptional. Give those sites arbitrary nonzero factors, chosen so each differs from all output entries toward the opposite ordinary sites. The support bounds are exactly $D,E$ and the only charged errors are the two special-to-negative-ordinary blocks of total mass $(xe+yd)/2$.

When both deletion masses are below their stipulated limits, all ordinary sites remain. The exceptional sites must then be deleted by their choice of factors, and each special site must be deleted since opposite entries cannot both equal one. This forces both claimed losses, proving Theorem 2. $\square$
