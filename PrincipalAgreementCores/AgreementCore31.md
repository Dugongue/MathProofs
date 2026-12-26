# Equivariant principal recovery by agreement cores

The ambiguity in recovering a low-rank background from a symmetric observation is often concentrated on a small number of entire sites. Different pivot choices can then produce different answers on those sites. We obtain a **single equivariant matrix** by identifying a largest agreement core. A separate charging argument gives deterministic rank-parameterized time at the sharp global error scale when individual corrupted sites are accounted for in the global budget.

## 1. Statement

Let $A$ be symmetric on $n$ sites over any field. Fix $r\ge1$, $s=r+1$, and a positive integer $\Delta\le n$. Each admissible symmetric ideal $L$ has rank at most $r$ and every nonzero row combination has support at least $\Delta$. Allow arbitrary errors touching a hidden set of at most $p$ sites and $m$ erroneous ordered entries away from that set. Put
$$
 h=\lfloor\Delta/(128s)\rfloor,\qquad
 \beta=p+\lfloor m/(h+1)\rfloor .
$$

**Theorem 1.** If $\beta\le\Delta/128$, there is a permutation-equivariant output consisting of a set $S$ and a symmetric matrix $M$ supported on $S\times S$. The rank of $M$ equals the rank of every admissible ideal. For each such ideal there is a set $Y\subseteq S$ with
$$
 n-|Y|\le p+3m/\Delta,\qquad M[Y,Y]=L[Y,Y].
$$
A Las Vegas algorithm returns this same output for every completing run, in expected $(r+2)^{O(r)}n^{O(1)}$ operations. On promised inputs the randomness affects only the time to find a certificate.

**Theorem 2.** Under the additional hypothesis
$$
 s(p+32m/\Delta)\le\Delta/4,
$$
the same output is obtained deterministically in $(r+2)^{O(r)}n^{O(1)}$ operations. In particular for $p=0$ the deterministic result applies throughout $m\le\Delta^2/(16384s)$. This has optimal order in $r,\Delta$ for a rank-independent deletion constant, by [the two-projection example](../GlobalErrorThreshold/GlobalSpread30.md).

The proofs use [weighted selection, Lemma 3](../SharpSpreadThreshold/SpreadThreshold29.md) and the certificate of [Global Error Threshold, Sections 2–4](../GlobalErrorThreshold/GlobalSpread30.md). We recall the exact interfaces.

## 2. Reliable coordinates

Call a site light for a fixed explanation if it is outside its corrupted set and has at most $h$ errors away from that set. Let $U$ be the light set. It misses at most $\beta$ sites.

A passing candidate is a symmetric $T$ of rank at most $r$ passing the weighted minimum-support test of Global Error Threshold, Section 2, and admitting the fractional certificate of Section 4 there. The spread test accepts all candidates of minimum nonzero support at least $\Delta-\beta$ and ensures support greater than $\Delta/2$. The fractional test places nonnegative numbers $z_i,f_{ij}$ in $[0,1]$ with
$$
 \sum_i z_i\le\beta,\qquad \sum_j f_{ij}\le h,\qquad
 z_i+z_j+f_{ij}\ge1\quad\text{on disagreements of }A,T.
$$
The last condition is imposed on each ordered disagreement. Let $H$ consist of the sites with $z_i<1/3$. On $H$ the residual has at most $3h$ mismatches per row. At most $3\beta$ sites lie outside $H$.

For any explanation, on $G=H\cap U$ the candidates $T$ and $L$ coincide and have full global rank there. Indeed the loss of at most $4\beta$ coordinates preserves both ranks and leaves minimum nonzero support greater than $\Delta/2-4\beta$. This uses symmetry to ensure both columns and rows remain spanning when restricted. On $G$ at most $4h$ entries per row differ, so a relation on at most $s$ rows in either matrix holds in the other because $4sh<\Delta/2-4\beta$. Thus they have a shared row basis and identical row coefficients, giving the same column space. Their column differences in this space must vanish by the weight bound.

Take $T=PJP^{\mathsf T}$ in basis coordinates with $P$ of full column rank and $J$ symmetric invertible. There is a factorization $L=QJQ^{\mathsf T}$ with $Q_G=P_G$. To see it, write every row restricted to $G$ uniquely as $q_iJP_G^{\mathsf T}$, using the full rank of the principal restriction. Then $Q$ spans the column space of $L$, and both matrices agree on columns in $G$ and by symmetry on rows in $G$. Restriction of that column space to $G$ is injective, proving the factorization. The zero-rank case uses empty coordinates.

For a fixed explanation choose one such factorization of $L$ as reference. Whenever two factorizations of $L$ use full-column-rank coordinates their factors are related by an invertible change of coordinates, since they span the same column space. Their pairing matrices transform by the corresponding congruence, as follows by applying a left inverse. Thus for analysis we can always use the same reference $Q,J$ and take $P_G=Q_G$. The algorithm does not need the explanation or this alignment.

## 3. A greatest agreement core

With the candidate coordinates fit each row on $H$ to $xJP_H^{\mathsf T}$ with tolerance $7\Delta/16$. The minimum nonzero weight in this design is at least $\Delta-4\beta$ by $G$, strictly greater than twice the tolerance. The weighted selection routine of Global Error Threshold, Section 2 therefore finds the unique fit whenever one exists. Retain its coefficient $x_i$ and initially include just the sites with a fit.

Repeatedly remove every remaining site $i$ for which the number of remaining $j$ satisfying
$$
 A_{ij}=x_iJx_j^{\mathsf T}
$$
is less than $n-3\Delta/8$. Use this **fixed** threshold even when sites have already been removed. Include self-pairs. Let the final set be $S$ and return the displayed predictions there and zero outside.

To prove this construction intrinsic, consider an auxiliary description relative to the hidden ideal. For every $i$ seek a coefficient $y_i$ with at most $7\Delta/16$ discrepancies against $Q$ restricted to $U$. It is unique if it exists, by the support bound on $U$. All sites in $U$ qualify with the true coefficient, since they have at most $h$ errors there. On this auxiliary list impose the same pruning rule, now using $y_i$ in place of $x_i$. Each pruning process gives the largest subset of its own list satisfying the threshold at every member, because qualifying subsets survive every removal by monotonicity of the agreement count.

Consider any subset surviving the threshold on the candidate list. For any member $i$ compare $x_i$ with the hidden coefficients at the sites of $U$. At sites of $G$ the candidate fit at the opposite endpoint $j$ is $x_j=Q_j$, since $j$ has at most $h+p+\beta$ errors against the design on $H$. The threshold guarantees at most $3\Delta/8$ missed agreements counting absent sites, and at most $3\beta$ extra positions of $U$ lie outside $G$. Thus $x_i$ qualifies on the auxiliary list, as $3\Delta/8+3\beta\le7\Delta/16$. It equals $y_i$. The entire subset qualifies there. Conversely any subset satisfying the auxiliary threshold transfers to the candidate list, using $y_j=Q_j=P_j$ on $G$ and at most $\beta$ extra positions of $H$ outside $G$. The two largest subsets and their pairings consequently coincide.

This proves independence of the candidate, fractional solution, factorization and all search choices. For each explanation the auxiliary description transforms equivariantly under every relabeling of that explanation and the observation. Independence also holds between explanations, since all agree with the algorithm applied to one passing candidate.

Take $Y$ to be the uncorrupted sites with at most $\Delta/3$ errors away from the corrupted set. At most $p+3m/\Delta$ sites are missing. On $Y$ the true coefficients qualify for the auxiliary list, and each member misses at most $\Delta/3+p+3m/\Delta$ agreements including absent sites. This is at most $3\Delta/8$. Indeed $p\le\beta$ and $3m/\Delta\le\beta$ when $\Delta\ge4$ by $3(h+1)\le\Delta$, while $\Delta<4$ forces $m=p=0$. Hence $Y$ survives. Its principal square preserves the full rank and the returned matrix has no higher rank by construction.

The randomized candidate search of Global Error Threshold, Theorem 1 gives precisely a passing candidate of the stated kind and has the indicated expected complexity. This proves Theorem 1.

## 4. Charging a rejected trial to its whole pivot set

A deterministic search uses a larger fitting tolerance during pivot selection than during the final tests of lightness. Begin a trial with no pivots. At each prefix fit all observed rows by the observed pivot rows with tolerance $\Delta/8$, using the same weighted selection routine. Assign the identity coefficients to the pivots and zero for failed fits. These rows form a coefficient matrix $C$. For each pivot column fit it to $C$ at tolerance $\Delta/8$. If all these fits return coefficients forming a symmetric matrix $B$, test $T=CBC^{\mathsf T}$ as in Section 2. Return immediately if it passes. The empty prefix is included.

If no candidate passed, select any previously unused, nonpivot row whose row fit failed, adjoining it to the pivots. When no such row exists or the pivot set reaches size $r$ after testing that prefix, reject the trial, mark its pivots used, and restart. Only pivot selection omits the used rows. All fits and tests retain the full domains.

Fix any explanation. Say a trial set is inexpensive if it avoids corrupted sites and the total number of errors away from the corrupted set over its pivot rows is at most $\Delta/32$. We claim that as long as at most $\Delta/4$ sites were previously marked, no rejected trial has an inexpensive final pivot set.

In such a trial each prefix is inexpensive. Inductively its ideal pivot rows are independent. Every nonzero observed prediction from them has support at least $\Delta-\Delta/32-p$, so the fitting routine is exact at the specified tolerance. A failed row whose addition is inexpensive must be ideal-independent, since a dependence would have at most $\Delta/32+p$ discrepancies on the participating rows together. This proves the induction. Every light row outside the current ideal span fails, since a returned fit would produce a nonzero ideal relation supported on at most $\Delta/8+\Delta/32+p+h<\Delta$ positions. If the span is incomplete there are at least $\Delta$ rows outside it by applying a separating functional to the ideal rows. At least $\Delta-\beta-\Delta/4$ are light and available. Thus the trial reaches the true rank.

At that prefix the coefficients are correct on all light rows, as their dependencies have at most $\Delta/32+p+h$ discrepancies. Therefore the design $C$ has minimum nonzero prediction weight at least $\Delta-\beta$. Each observed pivot column fits with the true principal pivot coefficients at cost at most $\Delta/32+p+\beta$, by symmetry and the aggregate pivot error bound. The resulting candidate equals $L$ on $U$ squared by the factorization through independent pivot rows. It passes the fractional test by taking $z$ to mark the complement of $U$. It passes the spread test since $C$ agrees on $U$ with the true coefficient matrix and the candidate has column space contained in that of $C$. This contradicts rejection.

Consequently each rejected trial either consumes a previously unused corrupted site or consumes more than $\Delta/32$ distinct ordered errors on its pivot rows. The row sets of the trials are disjoint. After any number of rejections these charges bound the number of marked sites by $r(p+32m/\Delta)$, at most $\Delta/4$ under Theorem 2. This inductively maintains the hypothesis just used, proves eventual success, and bounds the number of trials by a polynomial. In particular a rejected empty set is impossible. This proves Theorem 2. $\square$
