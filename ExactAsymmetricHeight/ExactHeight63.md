# Exact asymmetric simultaneous repair in the height parameter alone

We prove deterministic simultaneous reconstruction at the full asymmetric threshold. The rank and both site dimensions can be unbounded. The key is to sample a second time **only among rows already using a substantial portion of their error allowance**. If the first sample fails to determine a common coordinate frame, every active trusted row in its proposed domain must be among these rows. The reverse error budget then bounds their total mass.

## 1. The result

An observation $A$ over any field is grouped into row sites $I$ and column sites $J$ with arbitrary dimensions and positive rational masses. Use $|S|$ for mass. The height of a family of subspaces is the largest number of successive strict increases of span by adjoining members, starting at zero.

An explanation consists of a matrix $L$ and a rectangle $I_0\times J_0$ omitting row mass at most $p$ and column mass at most $q$. The family of spans of scalar rows in each row site and the analogous family of column spaces have heights at most $h\ge1$. Each nonzero column combination has support on row sites of mass at least $D$ and each nonzero row combination on column sites of mass at least $E$. In the rectangle each row site has erroneous blocks on column mass at most $a$ and each column site on row mass at most $b$. Outside the rectangle observations are unrestricted. Use rational bounds, with $D,E$ positive and at most the corresponding total masses.

**Theorem.** Suppose at least one explanation exists. Assume
$$
 D>2p+2b,\qquad E>2q+2a,
$$
$$
 D>2p+2(h+1)b\quad\text{or}\quad E>2q+2(h+1)a,
$$
$$
 D>3p\quad\text{or}\quad E>3q.
$$
A single matrix having the true scalar rank and agreeing with every explanation on its whole trusted rectangle can be constructed deterministically in
$$
 2^{\operatorname{poly}(h)} N^{O(1)}
$$
field and elementary operations, with polynomial bit costs on rational data, for explicit input size $N$. There is no dependence in the parameter factor on distance from equality, scalar rank, mass ratios, field or local dimensions.

If either ordinary error budget vanishes, replace both by zero first. Sharpness as universal constants follows already from the scalar rational examples of [The exact asymmetric threshold, Section 5](../AsymmetricRepairThreshold/RectangularThreshold37.md), whose ranks and therefore heights are at most $h$. The output outside the trusted rectangles need not be canonical.

Transpose to assume $E>2q+2(h+1)a$. The case $D>3p$ is dealt with in Section 6. Our main case is
$$
 E>3q,\qquad D>2p+2b,\qquad E>2q+2(h+1)a. \tag{1}
$$
Here rank identification was proved in [Exact asymmetric rank identification](../AsymmetricHeightRank/StrongRank62.md), cited below as the rank theorem. Its reconstruction argument required a fixed relative gap in the last inequality. We give the additional selection argument that removes this gap.

## 2. Preparations from the rank theorem

Fix any explanation for analysis, of rank $k$. Use the rank theorem to determine $k$, returning zero when $k=0$. Generate its preliminary list of rank-$k$ products $T=P Q^{\mathsf T}$ with full column rank factors by Section 2 there, keeping all proposals of this rank. For each explanation at least one product is **genuine**, meaning exact on its trusted rectangle. In particular its two factors there are the true ones in some common frame. Build one column domain from each proposal, as in Sections 3 and 4 of the rank theorem, with
$$
 \tau=\frac{1}{1000(h+1)^2},\qquad c=\frac{1}{32(h+1)}.
$$
The cited construction and sampling estimates apply unchanged with this smaller tolerance. We recall the details needed here to specify the units and quantifiers.

Use $R=\lceil 4|J|_{\rm count}/\tau\rceil$ and $\lceil R\min(1,w/E)\rceil$ copies of a column of mass $w$. Extract pivots of the proposal column factor in $2R$ disjoint rounds taking at most $h+1$ copies per round. Pad by zeros to at least $R$ positions and use the balanced list family there. With padding size $M$, each position on a list of length $t$ has normalized mass $M/(Rt)$. The total normalized mass $B=M/R$ is at most $B_0=C(2h+3)$ for an absolute $C\ge1$. True errors on copies are those on the original block and dummy positions give zero everywhere. A row is **overloaded** on a list when its true trusted errors on that list exceed $a/E+\tau$. Only trusted rows are counted in this definition.

The following estimates hold in each domain.

* Except on fewer than $1/100$ of lists the untrusted column mass on the list is at most $q/E+\tau$.
* Except on fewer than $1/100$ of lists the original mass of overloaded rows is at most $b/8$. For any fixed trusted row its overload frequency is below $1/100$.

Moreover one domain for the fixed explanation has the following property. Except on fewer than $1/100$ of lists its trusted positions preserve the full ideal column span with minimum normalized support at least $1-q/E-2\tau$. This is the domain from a genuine proposal. Call it the special domain, and call lists there satisfying the last property and the total overload bound **safe**. Thus more than $98$ percent of its lists are safe.

These estimates require control of total overload even when the number of rows is arbitrarily large. As in the rank theorem the variance of an indicator fraction on the lists is bounded by $\beta^2$ times its original fraction for $\beta=\tau^2/(10^6 B_0^2)$. The sum of row error fractions weighted by original trusted row masses is at most $b$ by the column budget. This gives the total overload bound independently of the number of rows. All dimensions in the sampling parameters are heights.

## 3. A dichotomy on a safe list

For a proposal $T$ and a column list choose any omitted positions of normalized mass at most $q/E+\tau$. Let $U$ consist of rows where $T$ differs from the observation on remaining normalized mass at most $a/E+\tau$. Write $u=|U^c|$, $w=p-u$ and require $u\le p+b/8$. Call this a first choice. Define $H\subseteq U$ as the rows where the same discrepancy on remaining positions is at least $c$. Require also
$$
 |H|\le K b+w+b/8,\qquad K=B_0/c. \tag{2}
$$
All row masses are original. The genuine choice omitting precisely the untrusted positions for a genuine proposal satisfies both requirements whenever the omission and total overload bounds hold. Indeed $U$ contains all nonoverloaded trusted rows. At most $w+b/8$ mass inside $U$ is untrusted, and the sum of discrepancies over trusted rows weighted by row mass is at most $B_0 b$.

On a safe list put $G=U\cap I_0$ minus overloaded rows. For every nonzero original column combination its support there has mass at least
$$
 D-p-u-b/8>w+15b/8. \tag{3}
$$
This is positive since $w\ge-b/8$, with strict positivity also when $b=0$. In particular the ideal rows there span.

**Lemma 1.** On $G$, either the row factor $P$ agrees with the ideal row coordinates in a single frame, or all of the following hold.

1. Every active ideal row site of $G$ belongs to $H$ and also has true errors on trusted list positions of normalized mass greater than $c$.
2. $b>0$, $w<Kb$ and $|H|\le(2K+1)b$.

*Proof.* A relation in $T$ using at most $h$ sites in $G$ holds in the ideal. Otherwise its nonzero ideal result on trusted list positions has normalized support at least $1-q/E-2\tau$, while its support is bounded above by
$$
 q/E+\tau+2h(a/E+\tau).
$$
The latter is strictly smaller since $1-2q/E>1/3$ and $2(h+1)a/E<1-2q/E$.

Take any active ideal site of $G$, and extend it by strict increases to a spanning family of at most $h$ sites in $G$. An ideal scalar basis there remains independent in $T$ by the preceding implication. Both ranks equal $k$. Expressing an additional row in this basis uses at most $h+1$ sites. If either the chosen site's true error mass or its proposal discrepancy on the indicated positions is at most $c$, the union bounding the support of any such relation in the ideal is at most
$$
 q/E+\tau+(2h+1)(a/E+\tau)+c.
$$
This bound counts the whole spanning family even when not all its sites occur. It is strictly below $1-q/E-2\tau$, since
$$
 1-2q/E-(2h+1)a/E
 > \frac{1}{6(h+1)}
 > c+(2h+4)\tau.
$$
Thus every expression holds in the ideal, giving one frame on $G$. If no such frame exists every active site must satisfy the two lower bounds in item 1.

In that case the total active mass in $G$ is at most $B_0 b/c=Kb$ by summing true errors using the column budget. Equation (3) forces $b>0$ and $w<Kb$, after which (2) gives the stated size of $H$. $\square$

## 4. The second sample

When $b=0$ or $w\ge Kb$, use a single trivial second list and keep the domain $U'=U$. The same is allowed for empty $H$. By Lemma 1 these cases on safe lists already have the required frame.

Otherwise $|H|\le(2K+1)b$. Construct balanced row lists on $H$ with positions measured in original mass units. We need two properties.

* For any set in $H$ of mass at most $w+b/8$, its list mass is at most $w+b/4$ on more than $99$ percent of lists.
* If Lemma 1's second alternative occurs, the trusted nonoverloaded rows of $H$ span the ideal row space on more than $99$ percent of lists, even after arbitrary list deletions of mass at most $w+b/4$.

For explicit construction take $R'=1024\max(1,|H|_{\rm count})$, replacing mass $v$ by $\lceil vR'/b\rceil$ copies of mass $b/R'$. Total upward rounding is at most $b/1024$, and the number of copies is at most $(2K+2)R'$. Pad with zeros and use the same sampler as in Section 2 with centered indicator standard deviation at most $\beta'$ and mean minimum-support loss in fractions at most $\beta'$, for
$$
 \beta'=\frac{1}{10^6 C(2K+2)} .
$$
Each list has total mass equal to the padded mass, at most $C(2K+2)b$. Thus the mean absolute deviation for any fixed set is at most $b/10^6$, proving the first assertion by Markov. In the second alternative the trusted nonoverloaded sites in $H$ have minimum support greater than $w+15b/8$ by (3) since every active site of $G$ belongs to $H$. Assign other sites zero space. The minimum on the copied pool is at least that large. Its mean downward deviation on the lists is at most $2b/10^6$ by comparing to a fixed minimizing support set on the pool. Indeed the set's list mass dominates the list minimum, has mean the original minimum, and has mean absolute deviation at most $b/10^6$. Markov gives the second assertion. No recognition of the second alternative is required.

For a row list enumerate deletions of mass at most $w+b/4$ and let $Z$ be the set of original sites still represented, ignoring padding. Define $U'\subseteq U$ by the following test at each $i\in U$. For every subset of at most $h+1$ sites of $Z\cup\{i\}$ the union of their column discrepancies between $T$ and $A$ must have mass at most
$$
 q+(h+1)a .
$$
Use **all original columns**, counting each just once in the union. Require $|(U')^c|\le p+b/8$. Call the completed choice a state.

For a genuine first choice on a list obeying the two bounds of Section 2, the untrusted sites of $H$ have mass at most $w+b/8$. On more than $99$ percent of second lists we may delete all their copies. Then $Z\subseteq I_0$, so every trusted row of $U$ passes. This gives a genuine state, including every trusted row except possibly overloaded ones. The trivial case has the same conclusion.

In the special domain on a safe first list and **for each first choice**, call a second list safe if the frame of Lemma 1 already exists or if the second sampling guarantee holds there. More than $99$ percent are safe for that choice. For every state on safe first and second lists,
$$
 G'=U'\cap I_0\ \text{minus overloaded rows}
$$
has its proposal row coordinates correct in one frame. If Lemma 1 gives the frame, restriction suffices. Otherwise the trusted nonoverloaded survivors in $Z$ include an ideal spanning family of at most $h$ sites by the second guarantee. They are in $G$, so an ideal scalar basis there is independent in $T$ by the first relation implication of Lemma 1. Express any row at a site in $G'$ in that basis in $T$. The expression uses at most $h+1$ sites. Its failure in the ideal would have original support at most
$$
 q+(h+1)a+q+(h+1)a<E
$$
by the full-column test and the actual errors on those trusted sites. This is impossible. Thus all of $G'$ has the claimed common frame. It spans by (3) with $U'$ in place of $U$.

The first sample established independence with slack. The second sample is used only to locate a basis for testing exact relations on the full column set.

## 5. Restoring the exact budgets and combining proposals

For a property of states in one domain, say it is frequent if on at least half the first lists there is a first choice for which on at least half its second lists some state has the property. In the special domain a frequent property has a witness on safe lists at both levels. This remains true if the first list must additionally avoid overloading any one specified trusted row. The order of these quantifiers is important, since second lists depend on the first choice.

Two states in a domain are compatible if their $U'$ sets intersect off at most $p+b/4$ mass. Genuine states are pairwise compatible. Compatible safe states have the same frame, since their $G'$ sets intersect off at most $2p+b/2<D$ mass. For each state $S$ let $W_S$ consist of all rows for which it is frequent to have a compatible state including that row in its $U'$. On genuine states $W_S$ covers $I_0$ by the individual overload estimate and the abundance of genuine choices at both levels. On a safe state in the special domain every row of $W_S\cap I_0$ has correct coordinates in its frame. Use a compatible safe witness avoiding overload at that particular row.

Require $|W_S^c|\le p$ and form
$$
 V_S=\{y: |W_S^c|+|\{i\in W_S:T_{iy}\ne A_{iy}\}|\le p+b\}.
$$
Require $|V_S^c|\le q$. Genuine states pass with $J_0\subseteq V_S$. For a passing safe state each column of $V_S\cap J_0$ has correct coordinates in the same frame. On $W_S\cap I_0$ a difference lies in the true column design and has support at most $p+2b-|W_S^c|<D-p-|W_S^c|$, forcing zero. Any two passing safe states have the same frame since their $V_S$ sets intersect $J_0$ jointly off mass at most $3q<E$.

Certify each row or column for the proposal if in every domain it is frequent to have a passing state with that site in $W_S$ or $V_S$, respectively. Keep the proposal if its certified sets $U_T,V_T$ miss at most $p,q$ mass. Genuine proposals cover both trusted sets and every surviving proposal has a single correct frame on its certified trusted sites by the special domain argument.

Use the directed comparisons of the rank theorem, Section 7. For a site certified by a source $T$, test against every survivor $Z$ by fitting $Q_T g=Q_Z$ on $V_T\cap V_Z$, requiring invertible $g$ and
$$
 |V_T^c|+|\{y\in V_T\cap V_Z:Q_T(y)g\ne Q_Z(y)\}|\le q .
$$
If $Z$ certifies the requested site require agreement there under $g$ on columns and $g^{-{\mathsf T}}$ on rows. A passing map is identity in the aligned frames since agreement on trusted columns misses at most $3q$ mass. Genuine sources pass at every trusted site by the height fit list at scale $E$ on a correct set retaining support at least $E-2q>E/3$, with at most $q$ remaining mass. Transport each successful site to one reference survivor, using zeros elsewhere. Passing sources agree by their direct comparison. The resulting product agrees on each trusted rectangle and has rank $k$ since any such rectangle already does.

## 6. When the triple bound holds on the row side

Suppose $D>3p$ in place of $E>3q$. We give the shorter argument to make the parameter dependence explicit. Use the same preliminary proposals at all positive ranks and the preliminary zero test of the rank theorem. The generation uses only $D>2p+2b$ and $E>2q+2(h+1)a$.

For a proposal $T=P Q^{\mathsf T}$ of rank $j$, test bases of at most $h$ row sites on which $P$ spans. Pick $j$ independent scalar rows $R$ there. As in [Asymmetric simultaneous repair, Section 3](../RectangularRankRepair/RectRank42.md), fit observed rows to the observed pivots at tolerance $q+(h+1)a$ and then observed columns to the resulting coefficient matrix at tolerance $p+b$. Use the height fit list at the respective scales $E,D$, with zero on failure and separate flags. Write the resulting factors as $C,Z$. The validated domains of the basis consist of sites where all fits succeeded and
$$
 C_i=P_iP_R^{-1},\qquad Z_y=Q_yP_R^{\mathsf T}
$$
on the respective sides. Require at most $p,q$ missing masses respectively.

A genuine proposal has every trusted basis valid and covering the trusted rectangle. Conversely a valid trusted basis with $j\le k$ gives true row relations on the validated trusted rows by the bound $2q+2(h+1)a<E$. These rows span since they miss at most $2p$. Thus $j=k$ and the scalar pivots are independent. Both fitting stages now give correct coordinates on the corresponding validated trusted sites. Any two valid trusted bases induce the same frame since their validated rows jointly intersect the trusted rows off at most $3p$ mass.

Find enough witnesses by the copied pool of [Simultaneous correction at bounded site height, Section 3](../HeightMixedRepair/HeightRepair61.md) applied to $P$ with scale $D$. Explicitly, for $n$ row sites and $R_0=64n$ use $\lceil R_0\min(1,v/D)\rceil$ copies of mass-$v$ rows, extract at most $h+1$ pivots per round in $2R_0$ disjoint rounds and use the height sampler at tolerance $1/(32C(h+1))$. On every list minimize the number of positions hitting all valid bases certifying a requested site, whether a row or a column. The scaled mean fraction hit, multiplied by the padded pool size, must exceed $R_0p/D+n$. This guarantees a trusted witness by exact marginal balance. On genuine products the trusted pool retains minimum support at least $R_0(1-p/D)$ by the clean-round argument of the cited proof. Thus each trusted request attains scaled cost at least $R_0(1-p/D)-R_0/16>R_0p/D+n$. Keep products certifying all but $p,q$ mass respectively, then retain minimum rank. The preceding alignment proof applies. Use the directed comparisons of Section 5 on rows instead, interchanging factors and budgets. This proves the other case.

All list lengths are polynomial in $h$ and the families have size at most $2^{\operatorname{poly}(h)}N^{O(1)}$. The nested choices, fixed-depth comparisons and subset searches on lists preserve this bound. The exact relation test uses subsets of a bounded list plus one site, never unrestricted tuples from the original input. The preliminary searches and final fits have the same complexity by the height search theorem cited above. This completes the proof. $\square$
