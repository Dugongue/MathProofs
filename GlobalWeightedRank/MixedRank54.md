# Identifying rank with arbitrary outlier sites and a global error budget

An observed rectangular array of bilinear forms can have arbitrary corruption on hidden rows and columns in addition to errors scattered elsewhere. We give a deterministic rank decision procedure near the exact information threshold. It works over arbitrary fields with no parameter for the field size, local dimensions or error budgets.

## 1. Result

Let row and column sites have positive rational masses. Support counts mass, and a wrong block costs the product of its endpoint masses. An ideal $L$ of rank at most $r\ge1$ has minimum nonzero column and row combination supports at least $D,E$ respectively. These are positive rationals no larger than the respective total masses. On an unknown rectangle $I_0\times J_0$ omitting at most $p$ row mass and $q$ column mass, the observation $A$ differs from $L$ in weight at most $m$. Outside this rectangle no restrictions apply. Set
$$
 d=D-2p,\quad e=E-2q,\quad f_r=(2r-1)/r^2 .
$$

**Theorem.** Suppose for rational parameters $0<\lambda,\eta\le1$ that
$$
 d\ge\lambda D,\qquad e\ge\lambda E,\qquad
 2m\le(1-\eta) f_r de.
$$
The exact rank of $L$ can be determined deterministically in
$$
 2^{\operatorname{poly}(r,1/\lambda,1/\eta)}N^{O(1)}
$$
field and elementary operations, including polynomial bit costs for the rational data, where $N$ is the explicit input size. The exponent of $N$ is absolute. In particular the parameter factor is independent of all site mass ratios.

The strict threshold $2m<f_rde$ is sharp for rank identification by [Exact Rank Distance, Theorem 3](../ExactRankDistance/RankDistance46.md). The present result reaches every fixed fraction below it when the relative support remaining after two omission budgets is bounded below. The claim concerns the rank alone.

We first prove the unit-mass case with integral bounds. Compared with [Global Rank Identification](../GlobalRankIdentification/RankDecode53.md), the procedure must deal with unrestricted exceptional sites in both the restriction scans and the local minor tests. We also reduce large samples to polynomial size before enumerating local block masks.

## 2. A pair of small working domains

Write $\sigma=\eta/64$. Scan row sites for pivots as follows. On each round use only sites not already retained. Scan scalar rows fitting them to the observed scalar pivots of this round over all columns, at tolerance $q+\sigma e$ in column sites. Insert a scalar pivot on failure. Stop the round at $r+1$ pivots or exhaustion. Retain all pivot sites and start another round. Use at most
$$
 D+p+\lceil m/(\sigma e)\rceil
$$
rounds, stopping earlier if all sites have been retained.

The linear fit procedure is [Rank-Only Mixed Repair, Section 1](../RankOnlyMixedRepair/RankOnly40.md). It returns only verified fits and finds a fit whenever on some set of correct sites every nonzero prediction has support at least $v>0$, with at most $2v$ other sites present. Test zero directly when there are no predictors. The cost per fit is $(r+2)^{O(r^2)}N^{O(1)}$.

For analysis suppose the true rank is positive. Call a round good if all pivot sites belong to $I_0$ and their combined errors toward $J_0$ number at most $\sigma e$. At most $p$ rounds can use exceptional pivot sites and at most $m/(\sigma e)$ others can exceed the combined bound, by disjointness. In a good round the ideal pivots are independent. Otherwise at the first dependent insertion the true relation has correct positions retaining prediction weight at least $E-q-\sigma e>q+\sigma e$, since all its sites are among the final pivot sites. It would therefore have been found. Good rounds never stop early with $r+1$ pivots.

The original ideal column combinations retain weight at least $D-p$ on $I_0$. Let $z$ be their loss below this guarantee on the retained trusted rows, meaning the nonnegative shortfall of the minimum weight of a nonzero **original** combination. If $z>0$, a witnessing functional on rows is nonzero at fewer than $D-p$ retained trusted sites, and at least $z$ discarded trusted sites. Some good round has all pivots annihilated by the functional, since there are at least $D$ good rounds unless every site was retained. A seen scalar row in each of those discarded sites passed its fit in that round while its ideal was outside the pivot span. The resulting false ideal relation has support at least $E$. Removing the $q$ untrusted columns, the at most $q+\sigma e$ fit discrepancies and the $\sigma e$ trusted pivot errors leaves at least
$$
 E-2q-2\sigma e=(1-2\sigma)e
$$
actual errors in this discarded row site toward $J_0$. Thus $m\ge (1-2\sigma)ze$, giving $z< 3d/5$.

Write $d'=d-z>2d/5$. On retained trusted rows the column support is at least $p+d'$ and full rank persists, so row support remains at least $E$ before column restriction. Now run the transposed scans on all retained rows with fit tolerance $p+\sigma d/4$ and
$$
 E+q+\lceil 4m/(\sigma d)\rceil
$$
rounds. The trusted row positions here are the retained members of $I_0$. The prediction weight on the correct ones in a good round is at least $p+d'-\sigma d/4>p+\sigma d/4$. Thus the same reasoning holds with the new scale. If $y$ column mass is lost below the guarantee $E-q$ on retained trusted columns, the new charges are at least $(d'-2\sigma d/4)y\ge(1-2\sigma)d'y$. They use only retained trusted rows, disjoint from the first charges.

Consequently $ze+d'y\le m/(1-2\sigma)<3de/5$, which implies $y<3e/5$. With $e'=e-y$, we retain rank and the two support guarantees $p+d',q+e'$ on the retained trusted rectangle. Its actual error count $m'$ satisfies
$$
 m'\le m-(1-2\sigma)(de-d'e').
$$
Write $n_I,n_J$ for the numbers of all retained sites. Counting at most $r+1$ per round gives
$$
 n_I\le Kd,\qquad n_J\le Ke,\qquad K=1024(r+1)/(\eta\lambda).
$$
These size bounds hold even in rank zero. If either side is empty, return zero since the positive-rank argument excludes this outcome.

## 3. Samples controlling both rank and outlier counts

We need a balanced family for an arbitrary ground set of size $n$, with parameters $r$ and $0<\alpha<1/2$. Pad to $M\le Cn$ by zero sites, where $C$ is absolute. There is a collection of lists of common length $b=\operatorname{poly}(r,1/\alpha)$ with exact uniform marginal, meaning that a random position of a uniform list is uniform on the padded set. We can take $b\ge1/\alpha$. It satisfies both estimates below, simultaneously for any fixed data of the indicated kinds.

- Assign subspaces in dimension at most $r$ to the sites, zero on padded sites. If the global minimum functional support is $s_0$, and the minimum count on a list with repetitions is $s_*$, then
$$
 \mathbb E(s_*/b)\ge s_0/M-\alpha .
$$
- For any set of $u$ exceptional sites with count $u_*$ on the list,
$$
 \mathbb E|u_*/b-u/M|\le\alpha .
$$

Here expectations are arithmetic averages over explicit finite lists. Construction and collection size are bounded by $2^{\operatorname{poly}(r,1/\alpha)}n^{O(1)}$.

To see this, start with the endpoint lists of [Exact Rank Mixed Repair, Lemma 2](../ExactRankMixedRepair/ExactRank41.md) at tolerance $\alpha/3$. As detailed in [Robust Basis Game, Section 1](../RobustBasisGame/RobustGame43.md) these have length $b_0\le ((r+2)/\alpha)^{O(r^2)}$ and exact uniform marginal. Use a walk long enough also to have centered norm at most $\alpha/3$, increasing its length by $O(\log(1/\alpha))$ if needed. The minimum-support estimate still holds since the cited lemma proves it at all sufficiently large lengths. For the exceptional-set indicator the mean absolute deviation of its list averages from the global mean is at most $\alpha/3$ by the centered norm and Cauchy-Schwarz.

From each endpoint list take all ordered $b$-tuples of positions with replacement, with equal multiplicities. For a fixed assignment, there are at most $(b_0+1)^{r+1}$ distinct sets of positions seen by a functional on the endpoint list. Indeed its zero positions are determined by the sum of their subspaces, generated by at most $r$ of them. In independent draws each proportion differs from its endpoint-list value by more than $\alpha/3$ with probability at most $2\exp(-b\alpha^2/18)$. This follows from the exponential moment bound $\cosh t\le\exp(t^2/2)$ for the centered indicators by convexity. Take $b$ polynomially large so the sum of these bounds over the displayed number of ranges is at most $\alpha/3$, and also $1/\sqrt b\le\alpha/3$. Thus the expected minimum fraction decreases by at most $2\alpha/3$. The exceptional-set fraction has conditional expected absolute deviation at most $1/\sqrt b$ by variance. This proves both estimates. The number $b_0^b$ of tuples per starting list is only singly exponential in a polynomial of the parameters.

## 4. Testing a proposed rank

Use the lists of Section 3 separately for the two retained domains, with
$$
 B=CK,\qquad \alpha=\eta/(256rB^2).
$$
Write $M_I,M_J$ for their padded ground sizes, bounded by $Bd,Be$, and $b_I,b_J$ for list lengths. Pad observations by zero. For each pair of lists give the sampled array local omission allowances
$$
 P=\left\lceil p\,b_I/M_I\right\rceil,\qquad
 Q=\left\lceil q\,b_J/M_J\right\rceil .
$$
Repeated sites are separate positions.

For proposed rank $h\in\{1,\ldots,r\}$, minimize the number $T_h$ of blocks to forbid on this sample after omitting up to $P,Q$ sites respectively, subject to no fully allowed subrectangle having rank at least $h$. This is an explicit finite test. Enumerate omissions, block masks and subsets of the remaining sites on both sides, and use scalar elimination for the ranks. The site counts are polynomial in the parameters. Define
$$
 S_h=M_I M_J\ \mathbb E\left(\frac{T_h}{b_I b_J}\right)
$$
over the product of the list families. Return the largest $h$ satisfying
$$
 S_h>m+2\alpha M_I M_J,
$$
or zero if there is none.

If $h$ exceeds the true rank, omit the sampled exceptional sites up to the allowances. Forbid blocks touching any excess exceptional positions, and forbid actual trusted errors. The mean excess fractions on each side are at most $\alpha$ by Section 3. The trusted errors contribute in expectation at most $m/(M_I M_J)$ by the exact uniform marginals and independent pairing of lists. Thus $S_h$ is at most the decision threshold. This includes the rank-zero case.

Suppose the true rank is $k>0$. Assign each trusted retained row site the local row span of its full ideal column factor in a rank-$k$ factorization, setting exceptional sites to zero. Similarly assign column sites their spans in the opposite factor. The two minimum supports are at least $p+d',q+e'$ by Section 2. Let $s_I,s_J$ be the minimum functional counts on the two lists and put $u=[s_I-P]_+$, $v=[s_J-Q]_+$.

After **any** allowed sample omissions the trusted sample rectangle retains supports at least $u,v$. If both are positive it has full rank $k$. Its actual error copies together with the forbidden blocks must destroy every whole full-rank minor of the ideal there. Therefore [Matroid Basis Blocking, Theorem 2](../MatroidBasisBlocking/MatroidProduct52.md) gives
$$
 T_k\ge f_k uv-\text{number of trusted error copies on the sample}.
$$
If either support vanishes the inequality is automatic. Include all trusted error copies before local omissions on the right. Their normalized contribution is exactly $m'$. Using the two separate list averages gives
$$
 S_k\ge f_k\left(M_I\mathbb E(u/b_I)\right)
              \left(M_J\mathbb E(v/b_J)\right)-m'.
$$
The first factor in parentheses is at least $d'-2\alpha M_I$ by the support estimate and $1/b_I\le\alpha$, and likewise the second is at least $e'-2\alpha M_J$. Both lower bounds are positive. Hence
$$
\begin{aligned}
 S_k &\ge f_kd'e'-m'-4\alpha Bde\\
 &\ge (1-2\sigma) f_rde-m-4\alpha Bde\\
 &\ge m+(\eta-2\sigma)f_rde-4\alpha Bde
 >m+2\alpha M_I M_J.
\end{aligned}
$$
The second line uses the disjoint charges of Section 2 and $f_k\ge f_r$. The last strict comparison uses $f_r\ge1/r$ and the displayed choice of $\alpha$. This proves the test.

## 5. Rational masses

Clip each row mass at $D$ and each column mass at $E$, then divide them by $D,E$ respectively. The ideal support bounds in the new units are at least one. Omission budgets become $p/D,q/E$ and the global budget is at most $m/(DE)$. Write $n$ for the larger original site count. Choose
$$
 \delta=\eta\lambda^2/(128r),\qquad
 H=\lceil4n^2/\delta\rceil .
$$
Replace a site of normalized mass $w$ by $\lceil Hw\rceil$ copies, with identical data on repeated indices. This preserves ranks and gives unit-count support bounds $H,H$. In units of $H$ the total added mass per side is at most $n/H\le\delta$, and the added product mass in units of $H^2$ is at most $2n^2/H+(n/H)^2\le\delta$. Thus use integer budgets
$$
 \lfloor H(p/D+\delta)\rfloor,\qquad
 \lfloor H(q/E+\delta)\rfloor,\qquad
 \lfloor H^2(m/(DE)+\delta)\rfloor .
$$
The two remaining support fractions are at least $\lambda-2\delta\ge\lambda/2$, and their product is at least $de/(DE)-4\delta$. The new doubled normalized error budget is at most
$$
 (1-\eta) f_r\, de/(DE)+2\delta
 \le (1-\eta/2) f_r\big(de/(DE)-4\delta\big),
$$
using $de/(DE)\ge\lambda^2$ and $f_r\ge1/r$. Hence the unit procedure applies with parameters $\lambda/2,\eta/2$.

The number of copies per site is polynomial in the input size and parameters. All subsequent list enumeration and local tests have singly exponential cost in a polynomial of those parameters, times a fixed polynomial in input length. Only the rank is returned, so all sampling, ordering and rounding choices disappear from the result. $\square$
