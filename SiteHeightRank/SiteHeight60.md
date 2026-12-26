# Recovering unbounded matrix rank at bounded height of site spans

Consider a rectangular block matrix over any field. A row site consists of all scalar rows at one block index. Its space is the span of those rows, and likewise for column sites. Define the **row height** as the largest number of strict increases in span attainable by successively adjoining row sites starting from zero. Define column height in the same way.

Height can stay bounded while rank tends to infinity. Even when every site has the same dimension, partial overlaps of arbitrary dimensions are allowed. The theorem below recovers the actual scalar rank with a parameter cost independent of that rank. It also strengthens the error bound by using height in place of rank.

## 1. Statement

Give sites positive rational masses. A nonzero vector has support the total mass of its nonzero sites. A block error costs the product of the corresponding masses. Suppose the hidden matrix $L$ has row and column heights at most $r,s\ge1$ and nonzero column and row combinations have supports at least $D,E>0$ respectively. Both support bounds are at most the corresponding total masses. An observation $A$ differs from $L$ at cost at most $m$ on some rectangle of trusted sites obtained by omitting up to $p$ row mass and $q$ column mass. Other blocks are arbitrary. Put
$$
 d=D-2p,\qquad e=E-2q,\qquad F=\frac{r+s-1}{rs}.
$$

**Theorem 1.** Given rational bounds as above and $0<\lambda,\eta\le1$ with
$$
 d\ge\lambda D,\qquad e\ge\lambda E,\qquad 2m\le(1-\eta)Fde,
$$
one can determine the scalar rank of $L$ deterministically in
$$
 2^{\operatorname{poly}(r+s,1/\lambda,1/\eta)}N^{O(1)}
$$
field and elementary operations for explicit input size $N$, with polynomial bit costs on rational data. The exponent of $N$ is absolute. Neither height needs to be attained. No bound on individual site dimensions, field size or relative support in the entire array enters the parameter factor.

The strict information bound $2m<Fde$ suffices for uniqueness. For $r=s$ and $p=q=0$ the constant is sharp, even with unbounded scalar rank over every field, by [Block rank rigidity, Theorem 3 and Corollary 4](../IntegralBlockRigidity/BlockRigidity59.md) and direct sums within the same sites. For height one use the two constant matrices zero and one with two equally weighted duplicate rows and an observation taking each on one row.

The proof replaces scalar fitting in [Identifying rank with arbitrary outlier sites](../GlobalWeightedRank/MixedRank54.md) by a rank comparison on whole sites. The comparison must tolerate an arbitrarily corrupted new site, even if the earlier pivots are almost clean.

## 2. Height and blocking

Restriction to a subset of sites and linear projection of all site spaces cannot increase height. Indeed every strict increase after projection required a strict increase before it. After quotienting by a nonzero site the remaining height drops by at least one since we may prepend that site to any increasing chain.

**Lemma 2.** In two nonzero configurations of site spaces of heights at most $r,s$, let $D,E$ be the least masses whose deletion prevents spanning. Any set of pairs meeting every product of spanning families costs at least $FDE$.

*Proof.* Discard zero sites. If either bound on height is one, each active site on that side spans and must have forbidden neighbors of at least the opposite deletion mass. The active mass on its side is at least its own deletion mass. This proves the claim in that case.

Otherwise let $xE,yD$ be the two minimum forbidden degrees measured in opposite masses. A ratio at least one proves the claim immediately. Choose a minimizing row site. Deleting its forbidden neighbors retains the column span with deletion mass at least $(1-x)E$. Quotienting the row spaces by this site leaves a nonzero configuration, since a spanning site would have $x\ge1$. Its deletion mass is at least $D$ because spanning there is equivalent to spanning originally with the chosen site adjoined. Every product of spanning families remaining must still meet the forbidden pairs, and the deleted columns cost at least $xyDE$.

By induction and transposition the normalized cost is at least
$$
 xy+z,\qquad z=\max\{A(1-x),B(1-y)\},
 \quad A=\frac{r+s-2}{(r-1)s},\quad B=\frac{r+s-2}{r(s-1)}.
$$
If $z\ge\min(A,B)$ this suffices. Otherwise
$$
 xy+z\ge(1-z/A)(1-z/B)+z
 =F+\frac{(z-(r+s-2)/(rs))^2}{AB}.
$$
This proves the lemma. $\square$

For a matrix the product of spanning families has full rank by rank factorization. Two explanations of distinct ranks on their common trusted rectangle retain both original ranks, with supports at least $d,e$. Their differences must block all spanning products for the higher rank. This proves information uniqueness.

## 3. Sampling with height in place of dimension

We record the precise modification of the balanced sampler of [Identifying rank with arbitrary outlier sites, Section 3](../GlobalWeightedRank/MixedRank54.md). Given $n$ sites, a height bound $h\ge1$ and $0<\alpha<1/2$, pad to $M\le Cn$ with zero sites for an absolute constant $C$. There is a deterministic family of lists of common length $b=\operatorname{poly}(h,1/\alpha)\ge1/\alpha$, with exact uniform marginal on positions, having these properties.

* For every assignment of site spaces of height at most $h$ spanning a nonzero space, the minimum number $a_*$ of list positions whose removal destroys spanning of that original space satisfies
$$
 M\,\mathbb E(a_*/b)\ge a-\alpha M,
$$
where $a$ is the original minimum deletion count. In particular $a_*=0$ on lists failing to span.
* For any exceptional set of size $u$ with count $u_*$ on a list, $\mathbb E|u_*/b-u/M|\le\alpha$.

The family and construction cost are bounded by $2^{\operatorname{poly}(h,1/\alpha)}n^{O(1)}$. All expectations here and below average explicit finite families.

To verify the modification, in the endpoint-list proof of [Exact rank mixed repair, Lemma 2](../ExactRankMixedRepair/ExactRank41.md) use only subspaces generated by subsets of sites. Every proper subspace has an identical set of contained sites to such a proper span. Grade these spans by the longest chain of strict additions generating them. Strict inclusion strictly increases grade, because a generating family of the larger span can be appended. Every proper span has grade at most $h-1$.

In the heavy-subspace induction, at grade $l$ a nonexceptional endpoint distribution gives every lower-grade span mass at most the previous threshold. Each grade-$l$ span exceeding that threshold by $\delta$ has probability at least $\delta^l$ of being generated by $l$ independent draws. At each step there is at least $\delta$ mass inside it and outside the current proper span, or at least $\delta$ inside it if already generated. These generation events are disjoint. This yields the identical list bound $\delta^{-l}$. In the propagation step allow a witnessing name of **any** grade at most $l$, without extending it. Lower grades cannot meet the listing threshold at nonexceptional endpoints, so the same mixing estimate applies. Grade zero has just the zero space. Thus the endpoint proof and its length bound apply with $h$ in place of dimension. In the subsequent independent subsampling of the cited Section 3, every zero set on a list of length $b_0$ is determined by at most $h$ generating positions, so the same range count $(b_0+1)^{h+1}$ applies. The exceptional-set estimate does not involve dimension. This proves both assertions.

## 4. A one-sided comparison independent of scalar rank

For now use unit masses with integer budgets and support bounds. Consider an observed matrix of columns grouped into sites. Its hidden ideal has column height at most $h$. At most $P$ sites are exceptional. Among trusted sites the ideal has minimum row combination support at least $P+v$ if nonzero, and at most $c$ trusted sites contain any error. Assume $P+v\le S$ where $S$ is a positive integer. Only $P,S,h$ and a tolerance $0<a<S$ need be supplied.

**Lemma 3.** There is a deterministic integer score $R$ with the following guarantees, writing $k$ for the true scalar rank.
$$
 c\le a\ \Longrightarrow\ R\le k,\qquad
 c<v-2a\ \Longrightarrow\ R\ge k .
$$
The cost is $2^{\operatorname{poly}(h,S/a)}N^{O(1)}$.

*Proof.* Retain a small set of column sites in $2S$ rounds. In each round greedily insert an unused site if it increases the observed span of this round's pivots. Stop at exhaustion of the scan or $h+1$ pivots. Remove all pivots from availability for the next round and retain them. The retained set has size at most $2S(h+1)$.

Apply Section 3 on this set with $\alpha=a/(2CS(h+1))$. For each positive proposed rank $j$ up to the scalar dimensions of the original input, compute on each list the least number of positions to delete to make the observed rank less than $j$. Enumerate all subsets of positions and use elimination. Let $U_j$ be the mean fraction deleted times $M$. Return the largest $j$ with $U_j>P+a$, or zero if none or if the set is empty.

For $j>k$, deleting all exceptional and erroneous positions suffices. Hence $U_j\le P+c$ by exact marginal balance. This gives the first assertion.

For the second assume $k>0$ and $c<v-2a$. The correct trusted sites have minimum support at least $P+v-c>0$. Moreover at most $P+c<S$ rounds use any incorrect or exceptional pivot. Each remaining round scans fully, since a clean chain has length at most $h$. The retained correct sites still have minimum support at least $P+v-c$. Otherwise a nonzero functional witnessing the loss meets fewer than $S$ retained correct sites, so misses all pivots of one clean round. That round spans every discarded correct site with its clean pivots, contradicting the witnessed loss. Apply the sampler to the correct retained spaces with others set to zero. To drop observed rank below $k$ one must destroy spanning by the correct positions alone. Thus $U_k\ge P+v-c-\alpha M>P+a$, as required. $\square$

This score applies to **any** restriction to a set of rows. Projection preserves the height bound, and every nonzero combination of the selected ideal rows is a nonzero combination of original rows. The number of errors $c$ can be bounded by the sum of trusted block errors on the selected rows.

## 5. Retaining small domains without knowing the correct rank

Put $\sigma=\eta/128$. Scan unretained row sites in
$$
 D+p+\lceil m/(\sigma e)\rceil
$$
rounds. Each begins with an empty pivot set. Insert a site precisely when adjoining it strictly increases the score from Lemma 3 on the selected rows, using $P=q,S=E,h=s,a=\sigma e$ and all columns. Stop a round at $r+1$ pivots or scan exhaustion. Retain all its pivots, never using them in later rounds.

In a good round every pivot is trusted and their combined errors toward trusted columns are at most $a$. At most $p+m/a$ rounds are not good by disjointness. Every pivot prefix of a good round has its actual ideal rank as score by Lemma 3 with $v=e$. Thus such a round has at most $r$ pivots and scans fully.

Suppose the true rank is positive. Let $z$ be the shortfall below $D-p$ of the minimum support of an original nonzero column combination on retained trusted rows, truncated below by zero. If $z>0$, a witnessing functional misses the pivots of one good round and is nonzero on at least $z$ discarded trusted sites. At the time each such site was scanned its inclusion would strictly increase the ideal rank. Yet its inclusion did not increase the score. By Lemma 3 the enlarged set has at least $e-2a$ trusted column sites in error, of which at most $a$ can be attributed to earlier pivots. Therefore
$$
 m\ge (1-3\sigma)ze,\qquad d'=d-z>2d/5 .
$$
In particular the trusted retained rows preserve rank and minimum column support at least $p+d'$.

Run the transposed selection on the retained rows with
$$
 E+q+\lceil4m/(\sigma d)\rceil
$$
rounds, cap $s+1$, and score parameters $P=p,S=D,h=r,a=\sigma d/4$. Here $v=d'$ is valid, and $v>3a$. The original column-site deletion threshold on all columns remains at least $E$, since restriction to retained trusted rows preserved full rank. The identical argument charges loss $y$ below $E-q$ on retained trusted columns at least $(d'-3\sigma d/4)y\ge(1-3\sigma)d'y$ errors on retained trusted rows. These charges are disjoint from the first. Thus
$$
 ze+d'y\le m/(1-3\sigma)<3de/5,\qquad e'=e-y>2e/5 .
$$
The second conclusion follows by subtracting $ze$ and using $d'=d-z$. The retained trusted rectangle has full rank, supports at least $p+d',q+e'$ and error count
$$
 m'\le m-(1-3\sigma)(de-d'e').
$$
By the caps and round counts the retained domains have sizes at most $Kd,Ke$ with $K=2048(r+s+1)/(\eta\lambda)$. Empty domains imply rank zero. These size bounds also hold in rank zero.

## 6. Final test

Use Section 3 independently on the two retained domains with heights $r,s$, $B=CK$ and $\alpha=\eta/(256(r+s)B^2)$, increasing $C$ to at least one. Write $M_I,M_J$ for padded sizes and $b_I,b_J$ for list lengths. On each pair of lists omit up to
$$
 P_I=\lceil p b_I/M_I\rceil,\qquad P_J=\lceil q b_J/M_J\rceil
$$
positions respectively. For each proposed positive scalar rank $j$ minimize the number of further individual blocks to forbid so no fully allowed rectangle has rank at least $j$. Minimize over omissions as well. Call the result $T_j$. This uses enumeration on bounded lists and polynomial scalar elimination. Return the largest $j$ with
$$
 S_j=M_IM_J\,\mathbb E(T_j/(b_I b_J))>m+2\alpha M_I M_J
$$
or zero if there is none. It suffices to try ranks through the original scalar dimensions.

Above the true rank omit actual exceptional positions up to the allowances and forbid blocks touching any excess, as well as trusted errors. Each mean excess fraction is at most $\alpha$ and actual errors contribute at most $m$ after scaling by marginal balance. Hence all these proposals fail.

At true positive rank $k$, use trusted retained ideal spaces with exceptional sites set to zero on both sides. Let $u,v$ be their sample minimum deletion counts less the respective allowances, clipped at zero. After any omissions the trusted positions preserve supports at least $u,v$ and have rank $k$ if both are positive. Lemma 2 gives $T_k\ge Fuv$ minus the actual trusted error copies before omissions, also valid if either factor vanishes. Independent list pairing and Section 3 give
$$
 \begin{aligned}
 S_k&\ge F(d'-2\alpha M_I)(e'-2\alpha M_J)-m'\\
 &\ge (1-3\sigma)Fde-m-4\alpha Bde\\
 &> m+2\alpha M_IM_J.
 \end{aligned}
$$
Here one $\alpha$ on each side pays for rounding the allowance, the factors are positive by Section 5, and the last line uses $F\ge1/(r+s)$ and the chosen constants. This proves the unit case.

Finally apply the clipping and duplication argument of [Identifying rank with arbitrary outlier sites, Section 5](../GlobalWeightedRank/MixedRank54.md) with $r+s$ in the rounding precision and $F$ in the budget bound. Explicitly, normalize masses by $D,E$ respectively and cap each normalized mass at one. This preserves both unit support bounds. With $n$ the larger site count take $\delta=\eta\lambda^2/(128(r+s))$, $H=\lceil4n^2/\delta\rceil$ and replace mass $w$ by $\lceil Hw\rceil$ copies. Duplication leaves both heights unchanged. In normalized units the extra mass on either side and extra product mass are each at most $\delta$. Increase omission and error budgets by $\delta$ in these units and round down after scaling by $H,H,H^2$ respectively. The residual fractions remain at least $\lambda/2$ and their product decreases by at most $4\delta$. Since $F\ge1/(r+s)$ the doubled error bound holds with $\eta/2$. This gives the claimed complexity and completes the proof. $\square$
