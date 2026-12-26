# Deterministic principal recovery with large outlier sets

Suppose the ideal rows occupy at most $K$ projective directions. The number of different actual rows can be arbitrarily large. We show how to replace random pivots by a small list of synthetic rows over any field. This removes the factor of rank from the restriction on the number of arbitrarily corrupted sites in the deterministic agreement-core argument.

## 1. Result

Let a symmetric matrix $A$ on $n$ sites over a field admit an ideal $L$ of rank at most $r\ge1$ with minimum nonzero row-space support at least $\Delta$, where $1\le\Delta\le n$. At most $p$ sites have arbitrary corruption, meaning all entries incident with them may be wrong. Allow $m$ additional erroneous ordered entries. Set

$$
 s=r+1,\qquad h=\lfloor\Delta/(128s)\rfloor,\qquad
 \beta=p+\lfloor m/(h+1)\rfloor\le\Delta/128.
$$

**Theorem 1.** Assume some ideal satisfying these conditions has at most $K$ classes of nonzero rows under multiplication by nonzero scalars, with $K\ge1$. In deterministic time

$$
 ((r+2)K)^{O(r)}n^{O(1)}
$$

one can return an equivariant symmetric matrix of the true rank which agrees with each admissible ideal on a principal square omitting at most $p+3m/\Delta$ sites. The ideal used for the time bound can be different from the one used to assess the error. Neither $K$ nor the locations of the errors are required as input.

Over $\mathbb F_q$ this gives $q^{O(r^2)}n^{O(1)}$ deterministic time, by taking $K\le(q^r-1)/(q-1)$ for nonzero ideals. In particular there is no exponential dependence on the corruption budgets. For infinite fields the bound applies, for example, to arbitrary diagonal rescalings of matrices with few distinct rows.

The procedure uses the fit and fractional certificate tests of [Global Error Threshold](../GlobalErrorThreshold/GlobalSpread30.md), and returns the intrinsic output of [Principal Agreement Cores](../PrincipalAgreementCores/AgreementCore31.md). We describe the precise interfaces in Section 3.

## 2. A list of synthetic representatives

A light row has uncorrupted index and at most $h$ mismatches outside the corrupted sites. All but at most $\beta$ rows are light. Write $O$ for the corrupted sites. For row vectors put

$$
 d(x,y)=\min_{\lambda\ne 0}|\{j:x_j\ne\lambda y_j\}|.
$$

This is a pseudometric since one can compose the witnessing scalings. Testing all ratios from positions on which both entries are nonzero, and the scalar one, suffices to attain the minimum. Set $u=p+2h$. Light rows with proportional ideals have distance at most $u$. Light rows with distinct nonzero ideal directions have distance at least $\Delta-u$, using the support bound for every scalar.

**Lemma 2.** Let $Z$ be a nonempty set of observed rows of which at least $7/8$ are light with nonzero ideals occupying at most $K$ directions. One can form at most $4K$ vectors in polynomial time, one of which agrees away from $O$ with a nonzero multiple of the ideal of a light row of $Z$ except on at most $3h$ coordinates.

*Proof.* Call a member dense if its closed $u$-ball in $Z$ contains at least $|Z|/(4K)$ members. Take a maximal set of dense members at pairwise distance strictly greater than $2u$. Their $u$-balls are disjoint, bounding their number. Assign each member of $Z$ within $2u$ of a selected member to one such member. Every dense member is assigned. The light nonzero classes of size less than $|Z|/(4K)$ together account for at most $|Z|/4$ rows. Every other such class consists of dense members. Thus at least $5|Z|/8$ good members are assigned and at most $|Z|/8$ others. Some group has at least $5/6$ good members.

In each group scale each assigned row to minimize its ordinary mismatch count against the selected center, which then does not exceed $2u$. After scaling, any two good members in the group have scaled ideals differing on at most $4u+2h+p=5u<\Delta$ positions. Hence these scaled ideals coincide. This conclusion also resolves any choices among minimizing scalars. Take the strict coordinate majority of all scaled rows, defaulting to zero. On each disagreement with the common ideal outside $O$, at least one third of the group consists of good rows in error at this position. The total number of such errors is at most $h$ times the group size. The claimed bound follows. $\square$

## 3. Candidate tests and output

Use the following tests.

1. To fit a row by $j\le r$ predictors at tolerance $\Delta/8$, the procedure of Global Error Threshold, Section 2 either returns coefficients with at most that many mismatches or fails. Whenever every nonzero coefficient vector has predicted weight greater than $\Delta/4$, it finds the unique fit if present. It uses $(r+2)^{O(r)}n^{O(1)}$ operations. The same test applies to columns. This follows by selecting weighted equations on the augmented system, trying selected bases, and checking each proposed answer on all positions.
2. Given a symmetric candidate $T$ of rank at most $r$, require both the weighted spread test and the fractional certificate of Global Error Threshold, Section 4. In particular if $T$ agrees with $L$ on the light principal square and its column space has minimum nonzero support at least $\Delta-\beta$, then it passes. Indeed the fractional variables for the discarded sites may mark the nonlight set and those for individual discrepancies need only mark the errors remaining in the light square.
3. Any passing candidate gives the same equivariant answer by Principal Agreement Cores, Sections 2–3. In brief the fractional certificate yields a large square where the candidate agrees with any admissible ideal after losing at most $4\beta$ sites. Fit each site against the candidate's reliable coordinates and iteratively remove sites with fewer than $n-3\Delta/8$ remaining agreements. The largest surviving set and its values are independent of the candidate. The bound from that theorem is $p+3m/\Delta$ deletions, with exact rank.

This output step allows arbitrary tie breaking in all searches for a candidate.

## 4. Synthetic pivot search

Use a trial bound $K$. At a node the $j$ synthetic rows constitute a $j$ by $n$ matrix $P$. Start at $j=0$. Fit every observed row by the rows of $P$ at tolerance $\Delta/8$, recording the failed indices $Z$. Form an $n$ by $j$ coefficient matrix $C$, with zero rows for failures. Fit each column of $P^{\mathsf T}$ to $C$ at tolerance $\Delta/8$, collecting the answers as columns of $B$. If all these fits succeed and $B$ is symmetric, test $T=CBC^{\mathsf T}$. At rank zero this is the zero matrix. Return the intrinsic output immediately upon success.

Otherwise if $j<r$ and $Z$ is nonempty, form the list of Lemma 2 on $Z$ and branch on adjoining each of its members as the next synthetic row. Stop unsuccessful branches at the depth limit or when no move is available. There are at most $4K$ choices per step regardless of whether the hypotheses of Lemma 2 hold.

To prove success follow a branch on which the synthetic rows approximate nonzero multiples of independent ideal rows away from $O$, with at most $3h$ errors per row. Write $P_*$ for those scaled ideal rows. Every nonzero combination of the observed synthetic rows has weight at least $\Delta-p-3rh>\Delta/4$. For a light site, membership of its ideal in the current span is therefore detected exactly. A true relation has at most $p+(3r+1)h<\Delta/8$ observed errors. A false relation passing the test would lead to a nonzero ideal combination of weight at most $\Delta/8+p+(3r+1)h<\Delta$.

While the ideal span is incomplete, at least $\Delta$ ideal rows lie outside it, since a functional vanishing on the chosen span but nonzero on the row space gives a nonzero column combination. At least $\Delta-\beta$ light sites therefore fail. At most $\beta$ failures are nonlight. Every light failure has a nonzero ideal. Lemma 2 gives a valid continuation.

At full ideal rank write $L=C_*P_*$ in its exact coefficients. Then $C$ agrees with $C_*$ on the light set. Since $P_*$ has full row rank, $C_*$ spans the column space of $L$, giving minimum nonzero prediction weight at least $\Delta-\beta$ for $C$. There is a symmetric invertible matrix $B_*$ such that $L=C_*B_*C_*^{\mathsf T}$, obtained using a left inverse of $C_*$. Hence $P_*^{\mathsf T}=C_*B_*$. The synthetic column fits recover precisely $B_*$ since the discrepancies in each number at most $3h+p+\beta<\Delta/8$. This step does not require actual site indices for the synthetic rows. The resulting candidate agrees with the ideal on the light square and passes. All arguments at rank zero have the empty-coordinate interpretation.

If $K$ is unknown, double guesses starting at one until a passing candidate is found. The tests are valid even with an underestimated guess. The cost is bounded by the stated expression using the first sufficient guess. This proves Theorem 1. $\square$

## 5. Scale of the site budget

A linear dependence on $\Delta$ in the permitted number of arbitrary sites is the correct order even for rank bound one. Take $\Delta$ even and a ground set of size $\Delta$. Split it into equal halves and put ones on the square of the first half and zeros elsewhere. This has both the all-ones ideal and the zero ideal with $p=\Delta/2$ and $m=0$, corrupting the second or first half, respectively. Both satisfy the support promise, but exact rank is no longer determined. This argument only concerns order, not the numerical constant.
