# Deterministic rank identification near the exact global error threshold

Let an observed rectangular block matrix $A$ over an arbitrary field differ from an unknown ideal $L$ in at most $m$ blocks. Each block may have arbitrary dimensions and rank. Suppose $L$ has rank at most $r$, every nonzero column combination has at least $D$ nonzero row sites, and every nonzero row combination has at least $E$ nonzero column sites. Take positive integer $D,E$ no larger than the corresponding site counts. There are no per-site error restrictions.

**Theorem 1.** For $r\ge1$ put $f_r=(2r-1)/r^2$. Given any rational $0<\eta<1$, if
$$
 2m\le (1-\eta)f_rDE,
$$
the exact rank of $L$ can be determined deterministically in $g(r,1/\eta)N^{O(1)}$ operations in explicit input size $N$. This includes arbitrarily small support fractions and puts neither error count, site dimension nor field size in the parameter factor.

The strict information threshold $2m<f_rDE$ is sharp by [Exact Rank Distance, Theorem 3](../ExactRankDistance/RankDistance46.md), with unit sites on integral blow-ups of its examples. The result here reaches every fixed fraction below that threshold. It identifies the rank and does not require producing a completion or finding an optimal set of errors.

The argument combines a test based only on surviving minors with local sampling. The main issue for sampling is that the number of sites may be arbitrarily large relative to $D$ and $E$. We show how to restrict the observation to $O(rD)$ by $O(rE)$ sites. Each unit of minimum support lost in this restriction is paid for by actual errors outside the retained domain.

## 1. A local certificate for a proposed rank

Let $B$ be any observation. For a positive integer $k$ let $\tau_k(B)$ be the minimum number of blocks that must be forbidden so no fully allowed subrectangle has rank at least $k$. This means there is no nonsingular scalar $k$ by $k$ minor whose whole site rectangle avoids the forbidden blocks. If $B$ has boundedly many sites this can be found by enumerating block masks and site subsets and taking ordinary ranks, without enumerating tuples of scalar coordinates.

If $B$ differs in $u$ blocks from an ideal of rank less than $k$, then $\tau_k(B)\le u$. Conversely suppose its ideal has rank exactly $k$ and minimum column and row supports $d,e$. Then
$$
 \tau_k(B)\ge f_k de-u.
$$
Indeed the forbidden blocks together with the actual errors must destroy every whole full-rank minor of the ideal. Apply [Matroid Basis Blocking, Theorem 2](../MatroidBasisBlocking/MatroidProduct52.md). We will average these one-sided bounds on small samples.

## 2. Restricting the rows

We give a procedure using a lower bound $S$ on nonzero ideal row combination weights, and an upper bound $D_0$ on the desired retained column support. Let $d\le D_0$ be an actual guaranteed column support before restriction. We need no knowledge of $d$. In this section the true rank is positive and at most $r$. Use the procedure on any observation, without requiring the promises for it to terminate.

Run
$$
 D_0+\lceil32m/S\rceil
$$
successive scans, always using just the rows in sites unused by earlier scans. If no sites remain, retain all original sites and stop. Within a scan start from no pivots and inspect scalar rows. Fit each observed row to the observed scalar pivots on the current full column domain with tolerance $S/16$ in column sites. If no fit is returned, take that row as a further pivot. Stop a scan upon the $(r+1)$-st pivot or at exhaustion. Retain every site contributing a pivot and remove those sites from availability for later scans.

Use the deterministic linear fit procedure of [Rank-Only Mixed Repair, Section 1](../RankOnlyMixedRepair/RankOnly40.md), transposing if needed. It returns only verified fits. It finds a fit whenever the correct sites retain nonzero predictor weight at least $v>0$ and the number of other sites is at most $2v$. With no predictors test zero directly.

**Lemma 2.** Suppose the actual error count is at most $m$. There is an integer $0\le z\le d$ such that the retained column support is at least $d-z$, provided $z<d$ so that full rank persists. At least $(7/8)zS$ errors lie in discarded row sites. The number of retained sites is at most $(r+1)(D_0+\lceil32m/S\rceil)$.

*Proof.* A scan is inexpensive if the total actual errors on the sites of its pivots are at most $S/32$. In such a scan all ideal pivot rows are independent by induction. In fact if an inserted row were dependent, the relation would be correct outside at most $S/32$ observed positions. The earlier ideal pivots are independent, so on these correct positions any nonzero prediction has weight at least $S-S/32$. The fit procedure would have found it. Hence an inexpensive scan never stops early at $r+1$ pivots. Distinct scans use disjoint pivot sites, so unless the procedure retained everything there are at least $D_0$ inexpensive scans.

Let $d-z$ be the minimum weight on retained sites of a nonzero **original** column combination, capped above by $d$. If $z=0$ the result follows. Otherwise fix a witnessing combination, viewed as a functional on ideal rows. Its support meets fewer than $d$ retained sites. Some inexpensive scan has all its pivots killed by this functional. At least $z$ discarded sites are seen by the functional, by the original support bound. In each such site pick a scalar row seen by it. Its observed row fitted on that scan and its ideal row could not have been in the span of the then current pivots.

The failure of that fitted relation in the ideal has weight at least $S$. At most $S/16$ positions are accounted for by the verified fit and at most $S/32$ more by pivot errors. Thus the picked row has errors on at least $S-S/16-S/32\ge7S/8$ sites. These charges are on distinct discarded row sites. If $z<d$, every nonzero original column combination survives restriction, proving full rank and the support claim. The size bound is immediate. $\square$

Keeping all sites on early exhaustion is consistent with the size bound because all have then been picked. The scans only use the observation and the supplied bounds.

## 3. Paying for both restrictions

For $r=1$ test whether the observation has weight at most $m$. A nonzero ideal has at least $DE$ nonzero blocks, so the strict promise distinguishes the two ranks. Now assume $r\ge2$, whence $f_r\le3/4$ and $m<3DE/8$. The same zero test works since any positive-rank ideal has at least $D$ active row sites and every one sees at least $E$ column sites.

For positive rank run Lemma 2 with $D_0=d=D$, $S=E$. It gives a loss $z$ with $(7/8)zE\le m$, so $z< D/2$. Write $D'=D-z>D/2$. The restricted ideal retains its full rank, hence its nonzero row combinations still have support at least $E$.

Next run the transposed procedure on the retained rows, with target support $E$ and **supplied** predictor scale $S=D/2$. It yields a column loss $y$. For the charge in its proof, an incorrect ideal relation now has weight at least $D'$ rather than just $S$, so at least
$$
 D'-S/16-S/32\ge(7/8)D'
$$
errors occur per charged column. These are on already retained rows and hence disjoint from the first charges. We have
$$
 m\ge (7/8)(zE+yD'),\qquad
 yD'\le (8/7)m-zE< (3D/7-z)E .
$$
In particular $y<E/2$. Put $E'=E-y$. The small rectangle has full rank and supports at least $D',E'$. Its actual error count $m'$ satisfies
$$
 m'\le m-(7/8)(DE-D'E').
$$
If $n_I,n_J$ count its sites, the size estimate gives
$$
 n_I\le 30(r+1)D,\qquad n_J\le 30(r+1)E .
$$
This is where using disjoint successive restrictions matters. In particular if the true rank is $k\le r$,
$$
 f_kD'E'-m'\ge f_r DE-m ,
$$
since $f_k\ge f_r$ and $7/8>f_r$.

## 4. Sampling and the decision rule

Use [Exact Rank Mixed Repair, Lemma 2](../ExactRankMixedRepair/ExactRank41.md) independently on the two retained ground sets. We recall its consequence in count units. For $n$ sites pad to $M\le Cn$ by zero sites for an absolute $C$. There are $M$ lists of equal length $b=b(r,\alpha)$ of sites, with repetitions allowed. Every padded site occurs exactly $b$ times across the lists. For **any** subspaces at those sites in ambient dimension at most $r$, with minimum nonzero functional support at least $d$, let $d_i$ count the minimum support in list $i$ with multiplicities. Then
$$
 \frac{1}{b}\sum_i d_i\ge d-\alpha M .
$$
This follows by complementing the maximum proper-flat masses in that lemma. The construction takes parameter time times a polynomial and requires no knowledge of the assigned subspaces.

Use $\alpha=\eta f_r/(240 C(r+1))$. Write $b_I,b_J$ for the two sample sizes. For each pair of lists take the corresponding subarray $A_{ij}$ of the retained observation, including repeated copies as separate sites and padding by zeros. For each $1\le h\le r$ compute
$$
 T_h=\frac{1}{b_I b_J}\sum_{i,j} \tau_h(A_{ij}),
$$
where the subscript on the right is the proposed minor size in Section 1. Return the largest $h$ with $T_h>m$.

To check this rule, fix the true rank $k$. For $h>k$, forbidding the actual error copies in each sample suffices, so $T_h\le m'\le m$ by exact multiplicities.

For $h=k$, factor the retained ideal as $PQ^{\mathsf T}$ with both factors of full column rank. Use the row spans of the local blocks of $P,Q$ for the two assignments of subspaces. Their minimum supports are at least $D',E'$. Write $d_i,e_j$ for the respective sample minima. Whenever both are positive, the ideal in that sample has rank $k$ and supports $d_i,e_j$. When either vanishes the lower estimate of Section 1 with product zero is automatic. Summing gives
$$
 T_k\ge f_k
 \left(\frac{\sum_i d_i}{b_I}\right)
 \left(\frac{\sum_j e_j}{b_J}\right)-m'.
$$
Each factor loses at most $\eta f_r D/8$ or $\eta f_r E/8$ from $D'$ or $E'$ respectively by the size bounds. Since $D'>D/2$, $E'>E/2$, and $f_k\le1$, it follows that
$$
 T_k\ge f_kD'E'-m' -\eta f_r DE/4
 \ge f_rDE-m-\eta f_rDE/4>m .
$$
This proves the decision rule. The calculation uses no numerical value of $D',E'$ or $m'$ in the algorithm.

All local block-mask enumerations are bounded in terms of $r,1/\eta$, and every rank computation has polynomial cost apart from parameter factors, even for unbounded site dimensions. The number of list pairs and scan steps is polynomial apart from such factors. The rank is intrinsic even though the choice of samples and pivots is auxiliary. $\square$
