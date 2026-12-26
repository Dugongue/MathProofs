# Asymmetric simultaneous repair with unbounded omission budgets

We consider a rectangular array of bilinear forms over any field. Row sites $I$ and column sites $J$ have arbitrary finite local dimensions with explicit bases. The observation is $A$. An explanation has ideal $L$ of rank at most $r\ge1$, trusted sets $I_0,J_0$ missing at most $p,q$ sites, and at most $a$ wrong blocks per row site and $b$ per column site on $I_0\times J_0$. The lower bounds for nonzero column and row combination supports, in sites, are respectively $D$ and $E$. Take $1\le D\le |I|$ and $1\le E\le |J|$.

**Theorem 1.** Put $s=r+1$ and take $0<\eta\le1$ rational. Assume
$$
 D>2p+2b,\qquad E>2q+2sa,\qquad
 D>3p\ \text{or}\ E>3q,\qquad D>(2+\eta)p.
$$
In deterministic $f(r,1/\eta)N^{O(1)}$ operations one can return a single matrix having the true rank and agreeing with every admissible explanation on its entire trusted rectangle. Here $N$ is the explicit input size. One may transpose all data and promises.

When $D>3p$ this gives the exact conditions of [Asymmetric Repair Threshold](../AsymmetricRepairThreshold/RectangularThreshold37.md) for the indicated choice of strong side and opposite triple side, in the rank parameter alone. The same rank-only bound applies when $b\ge p/(2r)$ by taking $\eta=1/r$. In the general same-side case the result retains the indicated slack on $D$. We make no equivariance claim for the unspecified entries.

## 1. Two ingredients

We use [Rank-Only Mixed Repair, Section 1](../RankOnlyMixedRepair/RankOnly40.md) and [Exact Rank Mixed Repair, Lemma 2](../ExactRankMixedRepair/ExactRank41.md).

- For hidden subspaces of dimension collectively at most $r$, if for any proper span at least half as many good sites escape as there are bad sites, one can list a good spanning prefix among $f(r)N^{O(1)}$ choices. On good increasing prefixes a test must detect exactly the good sites escaping their span, with arbitrary behavior on the bad sites. This also gives whole-site linear fitting by listing correct spanning sites of the predictors. It finds any fit on a good set on which every nonzero coefficient vector gives weight at least $v>0$ when at most $2v$ further sites are present. We solve on the listed bases and verify all answers on the full domain.
- For a pool of $m$ sites one may pad to $M\le Cm$ sites by zeros for an absolute $C$, and form $M$ samples of $u=u(r,\epsilon)$ positions each, every site occurring exactly $u$ times. Given any subspaces in dimension $k\le r$ attached to the pool, suppose every nonzero functional sees at least $d$ sites. Then the sum over samples of their respective minimum weights divided by $u$ is at least $d-\epsilon M$. This follows by subtracting the average maximum mass of a proper flat from one. The samples are independent of the subspaces and hence work even after an unknown set of subspaces has been zeroed, provided $d$ refers to the resulting list. The time is $f(r,1/\epsilon)N^{O(1)}$.

The first ingredient generates candidates. The second forces enough genuine witnesses for each site separately. The last comparison uses a side that survives three omissions, which may differ from the side supplying those witnesses.

## 2. Generating both factors

Fix an explanation of rank $k$. For any set missing $d<D$ row sites the restricted ideal still has full rank, by injectivity on its column space, and the analogous assertion holds for column sites with bound $E$. The trusted rows therefore span, and at least $D-p$ trusted sites escape any proper span of ideal rows. Indeed a separating functional produces a nonzero column combination.

Use the prefix search on row sites. Scan their scalar rows to obtain pivots by testing linear fits to earlier observed pivots at tolerance $q+sa$. On failure insert the row, aborting an invalid scan above rank $r$. Mark as escaping each site having any scalar row failing against the resulting pivots. For trusted independent pivots, a trusted row dependence is correct on positions retaining prediction weight at least $E-q-sa>q+sa$, so its fit is found. Any passing relation is true since its ideal weight is at most $2q+2sa$. This proves the required test behavior, giving a good spanning prefix.

For each prefix put the resulting row coefficients into a matrix $C_0$, with zero on failures and identity pivot rows. Fit all observed scalar columns against $C_0$ at tolerance $p+b$. In case of failures use zero and retain failure flags. Let the product of $C_0$ with the coefficient matrix be a candidate $T$. At the good prefix, $C_0$ is correct on $I_0$ and spans the ideal column space there. In each trusted column the correct sites in $I_0$ retain weight at least $D-p-b>p+b$, so the true fit is found. Any alternative gives a difference of weight at most $p+2b<D-p$ on $I_0$. Thus this candidate is exact on $I_0\times J_0$ and has rank $k$.

If at least $|I|-p$ row sites of $A$ have weight at most $q+a$ then return zero. Indeed the ideal rows in their intersection with $I_0$ have weight at most $2q+2a$, so vanish, and these sites span. The zero explanation necessarily passes this test.

## 3. Certifying sites on both sides from the same row samples

Take a positive-rank candidate $T=P Q^{\mathsf T}$ with both factors of full column rank $j$. For a set $B$ of at most $j$ row sites on which $P$ spans, take any independent $j$ scalar pivot rows $R$ there. Perform the two fitting steps in Section 2 directly using those pivots, retaining success flags and writing the resulting factors as $C_B,Z_B$ in the convention $C_B Z_B^{\mathsf T}$.

Let $U_B$ consist of row sites with all fits successful and $C_B(i)=P(i)P_R^{-1}$. Let $V_B$ consist of column sites with all fits successful and $Z_B(y)=Q(y)P_R^{\mathsf T}$. Require
$$
 |U_B|\ge |I|-p,\qquad |V_B|\ge |J|-q
$$
for validity. For a candidate exact on the trusted rectangle of the correct rank, every $B$ as above inside $I_0$ is valid and these two domains contain $I_0,J_0$. This follows by the same fit guarantees since the pivots then really form an ideal basis.

Conversely suppose $j\le k$ and $B\subseteq I_0$ is valid. On $U_B\cap I_0$ the row relations are true since their ideal weights are at most $2q+2sa$. This intersection misses at most $2p$ sites and spans, so $j=k$ and the scalar pivot rows are an ideal basis. Both stages of the fit are therefore exact on their respective trusted sites. In the frame of $L$ matching $P_R$ on the pivots, the candidate coordinates agree with the ideal ones on $U_B\cap I_0$ and $V_B\cap J_0$.

Any two such valid trusted bases induce the same frame, since the corresponding triple intersections lose at most $3p$ and $3q$ sites. At least one preserves spanning. Agreement of the coordinates there determines the transformation, using the inverse transpose on column coordinates.

Take a pool from $P$ by removing a basis of the remaining row span for $D$ rounds or until the span is zero, using at most $j$ sites per round. Set $\epsilon=\eta/(8Cr)$. On this pool of size at most $rD$ use the samples of Section 1. In each sample for each site on either side find the minimum number of sample positions to remove to kill every valid $B$ present for which the site belongs to $U_B$ or $V_B$, respectively. A basis is present if each of its real sites still occurs. These are bounded subset searches. Certify a site if the sum of these costs divided by $u$ exceeds $p$ on **either** side, meaning the threshold is $p$ even for column sites because the sampled bases are row bases.

Write $U_T,V_T$ for the certified sites on the respective sides. Keep the candidate only if these sets miss at most $p,q$ sites respectively. Every certified site has a valid witness $B$ entirely in $I_0$, since otherwise removing the copies of the missing row sites suffices. Thus for $j\le k$ a kept candidate has true rank and admits a common frame correct on $U_T\cap I_0,V_T\cap J_0$.

For completeness the genuine candidate's $P$ on $I_0$ has minimum weight at least $D-p$. This persists in the pool restricted to $I_0$, since a functional either exhausts its support during the rounds or sees $D$ sites in all, at most $p$ outside $I_0$. Conceptually zero the untrusted sites and apply the sampling guarantee. For each trusted site on either side one must hit every trusted basis in the sample, so the normalized sum of costs is at least
$$
 D-p-\epsilon M\ \ge\ D-p-\eta D/8>p .
$$
Indeed $D-2p>\eta D/(2+\eta)$. Thus both trusted sets are covered for this candidate. Retain all minimum-rank survivors.

## 4. A comparison on the triple side alone

Use the row side when $D>3p$, otherwise the column side. Denote the chosen ground set by $S$, its omission budget by $c$, its minimum support by $d_*$, and each survivor's certified domain and coordinates on this side by $S_T,F_T$. Thus $d_*>3c$. Denote by $F'_T$ the opposite factor.

For each survivor $T$ and each certified site $i$ on either side, test against every survivor $V$. List linear fits of $F_V$ against $F_T$ on $S_T\cap S_V$. Require a nonsingular returned $g$ with
$$
 |S\setminus S_T|+
 |\{x\in S_T\cap S_V:F_T(x)g\ne F_V(x)\}|\le c.
$$
When $V$ also certifies $i$, require agreement there as well, using $g$ on the chosen side and $g^{-{\mathsf T}}$ on the opposite side. The fit list can be generated independently of the extra condition and then checked.

Align survivors with the fixed ideal on their certified trusted coordinates for analysis. Any passing transformation is the identity in this frame. Indeed the sites of agreement on the chosen side inside the trusted set miss at most $3c$ positions, charging the displayed test, the omissions of $S_V$, and the hidden omissions once each. They therefore span.

A genuine survivor covering both trusted sets as in Section 3 succeeds as source for every trusted site. The true transformation agrees throughout the intersection of the chosen trusted set with $S_V$. This leaves weight at least $d_*-2c>c$ there and at most $c$ further sites on the tested domain, so the list contains this transformation. Moreover every source omission and every mismatch in the displayed cost is outside the trusted set and these two charges are disjoint. The extra agreement at the requested trusted site holds whenever required.

Use any survivor as reference and transport each passing site's coordinates from a successful source to that reference, using inverse transpose as appropriate. If two successful sources cover the same requested site they agree there by the comparison test. Use zero on remaining sites. The resulting product has the true rank and is correct on every trusted rectangle. The rank follows already on any one such rectangle, and every factor has just $k$ columns.

All calls and loops take the asserted time since samples have parameter-bounded size, the number of sites and candidates is polynomial apart from rank factors, and the linear fitting procedure is independent of local dimensions in its parameter factor. $\square$
