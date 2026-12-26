# Exact asymmetric rank identification and simultaneous repair near the strong support threshold

In rectangular error correction one side can be much less robust than the other. We show how to remove the dependence on the relative gap in the **weaker** support bound even when that side does not survive three omissions. For identifying rank alone no gap parameter on either side is needed.

## 1. Setting and results

An observation $A$ over an arbitrary field is partitioned into row and column sites of arbitrary local dimensions. Sites have positive rational masses. Write $|S|$ for mass and count support by nonzero sites. The height of a family of spaces is the largest number of successive strict span increases by adjoining members starting at zero.

An explanation has an ideal $L$ with row and column heights at most $h\ge1$ for the respective site spaces of scalar rows and columns. The minimum supports of nonzero column and row combinations are at least $D,E>0$ respectively. On a trusted rectangle $I_0\times J_0$ missing at most $p,q$ mass on the two sides, each row site has errors on column mass at most $a$, each column site on row mass at most $b$. Outside the rectangle observations are unrestricted. Assume at least one explanation exists. Take rational bounds with $D,E$ at most the corresponding total masses. Suppose
$$
 D>2p+2b,\qquad E>2q+2(h+1)a,\qquad E>3q. \tag{1}
$$
One may transpose the data and hypotheses.

**Theorem 1.** The scalar rank of the ideal is determinable deterministically in $2^{\operatorname{poly}(h)}N^{O(1)}$ operations for explicit input length $N$, with no parameter for scalar rank, site dimensions, field size, mass ratios or distance from equality.

**Theorem 2.** If in addition
$$
 E-2q-2(h+1)a\ge\eta E,\qquad 0<\eta\le1,
$$
one can return a single matrix of the true rank agreeing with every explanation on its whole trusted rectangle, in $2^{\operatorname{poly}(h,1/\eta)}N^{O(1)}$ operations. No relative gap in $D-2p-2b$ or $E-3q$ is required.

The distinction matters when $D$ is arbitrarily close to $2p$ and $E$ supplies both the strong and triple bounds. [Asymmetric simultaneous repair](../RectangularRankRepair/RectRank42.md) required a gap on $D$ in that case. The new argument samples columns and permits different row sets in different samples. A second comparison recovers the exact row budget before testing columns, even for arbitrarily small positive $b$.

## 2. Preliminary searches

Use the height prefix search and fit consequence of [Simultaneous correction at bounded site height, Section 1](../HeightMixedRepair/HeightRepair61.md). For clarity, a search on a side of support scale $S$ lists a good spanning prefix of length at most $h$ when hidden good site spaces have height at most $h$, every proper generated span misses at least $S/3$ good mass, bad mass is at most $S/2$, and on good increasing prefixes a test detects exactly the escaping good sites with arbitrary answers elsewhere. This also lists every linear fit whose correct predictor sites have full column rank, height at most $h$, minimum prediction support at least $S/3$ and remaining mass at most $S/2$. Use exact rational masses in all tolerance checks.

Fix an explanation of rank $k$. List candidate products as follows. Search for trusted row prefixes at scale $D$. At a prefix scan scalar rows for pivots, inserting when a fit to the preceding observed pivots at tolerance $q+(h+1)a$ fails. Report a row site as escaping if any scalar row there fails that fit against the final pivots. Use scale $E$ in the fits. On a good prefix, whenever the current scalar pivots are ideal independent, every true dependence at a trusted row holds off mass at most $q+(h+1)a<E/2$. Correct predictor sites retain support greater than $E/2$ and have height at most $h$ by projection of the column spaces. A passing relation holds in the ideal because its failure would have weight at most $2q+2(h+1)a<E$. Thus induction proves the tests correct. Trusted sites escaping any proper span have mass at least $D-p$ by a separating functional.

For each prefix assemble the coefficient matrix of all row fits, using identity on pivots and zero on failures. Fit each scalar column to these coefficients at tolerance $p+b$ using scale $D$ and zero on failure. Form the candidate by multiplication. A good spanning prefix gives a rank-$k$ candidate exact on $I_0\times J_0$. Indeed on $I_0$ the row coefficients are true. For a trusted column the correct predictor has height at most $h$ and support at least $D-p-b>p+b$, so its true fit is found and no alternative passes. The product is of rank $k$ since its trusted restriction already has rank $k$.

If rows of observed support at most $q+a$ miss mass at most $p$, return zero. This test is necessary for rank zero and sufficient because on their intersection with $I_0$ those rows have ideal support at most $2q+2a$, hence vanish, and the intersection spans. Henceforth use positive-rank proposals $T=P Q^{\mathsf T}$ with full column rank factors.

## 3. A family of small column domains

Use $l=h$ for Theorem 1 and $l=h+1$ for Theorem 2. Choose respectively $\gamma=1/(3(h+1))$ and $\gamma=\eta$. Then
$$
 E-2q-2la\ge\gamma E
$$
by (1), using $E-2q>E/3$ for the first choice. Set $\tau=\gamma/(32(h+1))$.

For each generated product create one column domain. For $n$ original column sites take $R=\lceil 4n/\tau\rceil$. Make $\lceil R\min(1,w/E)\rceil$ copies of each column site of mass $w$, keeping the original observations on copies. Each copy has mass $E/R$. In this paragraph measure mass in units of $E$. The new mass of any subset exceeds its old mass by at most $\tau/4$, and original support at least one remains at least one. From the column factor $Q$ retain pivots in $2R$ rounds on unused copies, greedily inserting copies increasing the span within the round and stopping at $h+1$ pivots or scan exhaustion. Remove those pivots before the next round. Include the pool as a domain. One may pad to at least $R$ copies by dummy columns with all values zero on every matrix.

**For every explanation there is a domain on which the trusted ideal column sites retain minimum support at least $1-q/E-\tau/4$** in these units, with the same rank. Use the product exact at rank $k$ on its trusted rectangle. Its trusted column spaces in factor coordinates are the true spaces in one frame. On trusted copies their minimum support is at least the displayed bound. Fewer than $R$ rounds touch untrusted pivots. Every other round scans fully by height. A functional witnessing any loss below that support misses all pivots of one fully trusted round, which spans all discarded trusted sites. This is impossible. All domains have at most $2R(h+1)+R$ copies.

## 4. Balanced lists with simultaneous error control

For a domain pad by zeros as in [Recovering unbounded matrix rank, Section 3](../SiteHeightRank/SiteHeight60.md) to $M$ positions. Write $B=M/R$, so $1\le B\le B_0=C(2h+3)$ for the padding constant $C$. Sample lists of length $t$, and on each list give a set of positions of count $u$ the normalized mass $Bu/t$. All probabilities refer to uniform enumeration of the lists. The list length is polynomial in $h,1/\gamma$ and the total cost singly exponential in a polynomial of those parameters times a fixed polynomial in input length.

We specify the needed estimates. With $\beta=\tau^2/(10^6 B_0^2)$ the list family has exact uniform marginal, mean sample minimum support at least the original minimum minus $\beta B$ for any assignment of height at most $h$, and for every set of fraction $f$ on the padded domain the variance of its **sample fraction** is at most $\beta^2 f$. To see the latter strengthening, take the endpoint walk in the cited sampler with centered norm at most $\beta/2$, and the independent subsample length at least $4/\beta^2$, increasing the other lengths as needed for the minimum estimate. The variance of the conditional mean is at most $\beta^2 f/4$ by the norm bound, and expected conditional variance is at most $f/t$. The sampler proof allows both increases within the asserted costs.

Fix an explanation. The following statements hold on every domain except that the minimum support assertion uses the special domain of Section 3.

1. Except on a fraction less than $1/100$ of lists the actual untrusted column mass on the list is at most $q/E+\tau$.
2. For any fixed trusted row the fraction of lists where its actual errors on trusted positions exceed $a/E+\tau$ is less than $1/100$. Moreover except on a fraction less than $1/100$ the **total original mass** of trusted rows exceeding that bound is at most $b/8$.
3. In the special domain, except on a fraction less than $1/100$, the list of trusted positions preserves the original ideal column span with minimum normalized support at least $1-q/E-2\tau$.

For the first two claims the rounded means are at most the corresponding bounds with $\tau/4$ in place of $\tau$. The variance inequality bounds the exceptional fraction for a set of fraction $f$ by $4B_0^2\beta^2 f/\tau^2$. The sum of the error fractions $f$ over trusted rows weighted by their original masses is at most $b$ by the column budget. Thus the mean overloaded row mass is at most $4B_0^2\beta^2 b/\tau^2$, which gives the second assertion by Markov, and if $b=0$ no overload occurs. For the third claim let $Z$ be a minimum support set on the trusted pool, taking other spaces zero. Its list mass dominates the list minimum and has mean equal to its original mass. Their expected difference is at most $\beta B$, and the mean absolute deviation of the list mass of $Z$ is at most $\beta B$. Markov gives the stated bound by Section 3. Call lists satisfying the second claim's total mass test and the third claim **safe** in the special domain. No algorithm needs to recognize safety.

## 5. Sample choices and rank

For a candidate $T$ and one list, enumerate choices of positions to omit of normalized mass at most $q/E+\tau$. The row set $U$ of a choice consists of all rows where $T$ and the observation differ on remaining normalized mass at most $a/E+\tau$. Keep the choice only if
$$
 |U^c|\le p+b/8.
$$
The complement here and all row costs below use original masses. Call a kept choice a state. In each domain require that at least half the lists admit a state.

Every genuine candidate, meaning one of rank $k$ exact on $I_0\times J_0$, passes. Omit the untrusted positions. On at least $98$ percent of lists this works and $U$ contains every trusted row except the overloaded ones of total mass at most $b/8$. Call those choices genuine states.

On a safe list let $G$ be $U$ intersected with the trusted rows after exclusion of overloaded rows. It misses mass at most $2p+b/4<D$, so its ideal rows span. Every relation of $T$ involving scalar rows from at most $l$ sites in $G$ is true in $L$. Indeed a nonzero ideal result has normalized mass at least $1-q/E-2\tau$ on the trusted list. Its mass there could be at most
$$
 q/E+\tau+2l(a/E+\tau)
$$
by the omitted positions and the two error estimates. This is strictly smaller by the choice of $\tau$.

Take an ideal spanning family of at most $h$ sites in $G$ by successive strict increases. An ideal scalar basis there stays independent in $T$, so the candidate rank is at least $k$. Every passing product has such a state in the special domain, because fewer than $2$ percent of lists are unsafe. Taking the smallest passing rank proves Theorem 1. In Theorem 2 keep only passing products of this smallest rank.

## 6. How to recover exact row and column budgets

We now have $l=h+1$. On any safe state the row coordinates $P$ of $T$ on $G$ agree with the ideal row factor in one frame. Indeed the basis just chosen is also a basis for $T$, and expressing any further row in it uses at most $h+1$ sites. The relation result proves the assertion. The frame is unique by spanning.

Call two states in the same domain compatible when their row sets satisfy
$$
 |(U_1\cap U_2)^c|\le p+b/4 .
$$
Any two genuine states are compatible. Two compatible safe states have the same frame, since their two good sets $G$ intersect off mass at most $2p+b/2<D$.

For each state $S$ define $W_S$ as follows. Include a row if on at least half the lists of this domain there exists a compatible state containing the row in its $U$. For a genuine state this includes all trusted rows by the individual overload estimate and the abundance of genuine states. For a safe state every trusted row in $W_S$ has the correct coordinates in its frame. Indeed choose a witnessing list that is safe and on which this particular row is not overloaded. Its compatible state has the same frame.

Require $|W_S^c|\le p$. Now define $V_S$ to be the columns $y$ satisfying
$$
 |W_S^c|+|\{i\in W_S:T_{iy}\ne A_{iy}\}|\le p+b.
$$
Require $|V_S^c|\le q$. Use original sites throughout this test. Genuine states pass both requirements with $J_0\subseteq V_S$, since missing rows and untrusted discrepancies cost together at most $p$ and trusted discrepancies at most $b$.

For any safe state passing both checks, every $y\in V_S\cap J_0$ has the correct column coordinates in the same frame. On $W_S\cap I_0$ a column difference is in the true column space restricted there. Its support is at most $p+2b-|W_S^c|$, strictly below the minimum $D-p-|W_S^c|$. Thus it vanishes, giving the claimed coordinates by full rank. This is where restoring the exact omission charge matters.

All safe states passing both checks in the special domain now have the same frame, even if incompatible. Indeed the intersection of two column sets $V_S$ with $J_0$ misses at most $3q<E$, so the column coordinates alone determine their transition.

Certify a row or column for $T$ if in **each** domain at least half its lists admit a state passing both checks and containing that site in $W_S$ or $V_S$ respectively. Write $U_T,V_T$ for the two certified sets. Keep the candidate if these sets miss mass at most $p,q$. Genuine candidates cover both trusted sets. In the special domain every certified site has a safe witness, so all surviving factors are correct on their certified trusted sites in a single frame for the fixed explanation.

## 7. Combining candidates

For each survivor $T$ and each certified site require a passing comparison to every survivor $Z$. On $V_T\cap V_Z$ fit $Q_Tg=Q_Z$ by the linear fit list of Section 2 with scale $E$. Require $g$ invertible and
$$
 |V_T^c|+|\{y\in V_T\cap V_Z:Q_T(y)g\ne Q_Z(y)\}|\le q.
$$
If the requested site is also certified by $Z$, require agreement there under the same transformation, using $g^{-{\mathsf T}}$ for row coordinates.

In frames aligned with the fixed explanation every passing transformation is identity. Its agreeing trusted columns miss at most $3q$ mass, counting the test, the complement of $V_Z$ and the complement of $J_0$. A genuine source passes for every trusted site. Indeed the true map agrees on $J_0\cap V_Z$, where the prediction support is at least $E-2q>E/3$ with height at most $h$. The remaining domain has mass at most $q<E/2$. The fit is listed and omissions and mismatches together cost at most $q$.

Choose a reference survivor. Transport each passing site from a successful source to the reference, using inverse transpose on rows. Two such choices agree by their pairwise comparison. Use zeros elsewhere and return the product. For each explanation it agrees on the trusted rectangle, which already has full rank. The number of domains is at most the candidate count. All enumerations on lists, pairwise state comparisons and further fit calls fall within the stated costs. This proves Theorem 2. $\square$

The output off the prescribed rectangles is not claimed to be canonical. The argument for rank uses a strict improvement in the number of participating sites, and does not by itself remove the strong-side gap parameter for full reconstruction.
