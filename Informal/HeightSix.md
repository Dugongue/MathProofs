# Frankl’s conjecture for families of height at most six after removal of the empty set

## Abstract

We give a proof that a finite nonempty union-closed family of nonempty finite sets with no chain of seven members has a point in strictly more than half its members. In the complementary intersection-closed family, we first show that the singletons are present after identification of equivalent points, and that every pair generates a set of rank two. The main step is a counting inequality inside each principal ideal of rank at most five. We count ways to generate its maximum by a pair and a closed set disjoint from that pair. We select one pair per line and distribute the deficit of any selected pair with no witness among other lines. A matching of points to nonincident lines in each plane controls the number of choices.

## 1. Statement and plan

The height of a family is the largest number of members in a strictly increasing chain.

**Theorem 1.** Let $G$ be a nonempty finite union-closed family of nonempty finite sets. If $G$ has height at most six, some point belongs to strictly more than half its members.

Consequently, for a finite union-closed family $\mathcal F$ with nonempty union, if $\mathcal F\setminus\{\varnothing\}$ has height at most six, some point belongs to at least half of $\mathcal F$. Indeed, apply the theorem to the nonempty members and use integrality.

For background on the height approach see [Tian](https://arxiv.org/abs/2608.25147). Our initial reductions use two-point avoidance as in [Malek, Section 1](https://hexagonmath.org/pdf/2612.00751v1#page=2), and incidence and height-three counts related to [the height-five argument, Sections 4–5](https://we-solve.github.io/contributions/frankl-s-union-closed-sets-conjecture-964c25bb/attempt-3/r1/). All arguments needed here are included.

Suppose throughout the reductions that the conclusion fails. Write $U=\bigcup G$, $n=|U|$. In the complement family $\mathcal H=\{U\setminus A:A\in G\}$, every point occurs in at least half the members. Consequently for any two points, at least as many members contain both as avoid both. Our aim is to prove the opposite inequality, strictly, after summing over a selection of pairs.

Inside an intersection-closed family a set of points having a common closed superset generates the least such superset. We will count an avoiding member against a containing member by adjoining the pair and taking this closure. Once the reductions are complete, the central issue is the number of representations of a fixed closed set $X$ in this way. Sections 4–6 prove that this number is at least the number of lines contained in $X$, using one selected pair per line.

## 2. Reduction to all singletons in the complement

Write $G(x)=\{A\in G:x\in A\}$. By keeping one representative of each class of points with identical occurrence families, we may assume the $G(x)$ distinct. Restriction preserves unions, nonemptiness, the inclusion order and the frequencies of the representatives. No singleton $\{x\}$ belongs to $G$, since adjoining $x$ would inject the members avoiding $x$ into those containing $x$ while missing this singleton.

Call a point $s$ terminal when $G(s)$ is inclusion-maximal among the occurrence families. There are at least two terminals, since a unique terminal would occur in every member. The union $T_x$ of all members avoiding $x$ belongs to $G$. It omits $y$ exactly when $G(y)\subseteq G(x)$. Hence these maxima $T_x$ are distinct, and every terminal occurs in every one except its own.

For distinct terminals $x,y$, the number of members of $G$ avoiding both is at least the number containing both, by the frequency assumption. The latter number is at least $n-1$, from $U$ and the $T_z$ for $z\notin\{x,y\}$. In particular the union $T_{xy}$ of the members avoiding both is a member.

**Lemma 2.** Every point is terminal.

**Proof.** Otherwise choose a nonterminal $z$ and a terminal $s$ with $G(z)\subsetneq G(s)$. Then $T_s\subsetneq T_z\subsetneq U$. Thus the family $\mathcal A$ avoiding $s$ has height at most four.

If $x,y$ are distinct terminals and $s\notin T_{xy}$, no member $D$ can satisfy
$$
 T_{xy}\subsetneq D\subsetneq T_s. \tag{1}
$$
In fact the members inside $T_{xy}$ would have height at most two. In any union-closed family of height at most two, distinct proper members have union the maximum, so their complements in that maximum are nonempty and disjoint. Here $T_{xy}$ omits $x,y,z$ because absence of $s$ implies absence of the nonterminal $z$, distinct from both terminals. Thus the family would have size at most $1+|T_{xy}|\le n-2$, contradicting the lower bound $n-1$.

Let $V$ be the terminals other than $s$. For $x\in V$, the member $T_{sx}$ is maximal proper in $\mathcal A$ by (1). The distinct sets $V\setminus T_{sx}$ partition $V$, since distinct maximal proper members have union $T_s$. A member of $\mathcal A$ omitting $x$ lies inside $T_{sx}$ and therefore omits its entire part.

Restriction to $V$ determines the members of $\mathcal A$ and reflects inclusion. Indeed, for a nonterminal $w\in T_s$ take a terminal $x$ with $G(w)\subseteq G(x)$. Necessarily $x\ne s$. If some $A\in\mathcal A$ contained $x$ but omitted $w$, then $T_{sx}\subsetneq T_{sx}\cup A\subsetneq T_s$, contradicting (1). Thus $w$ and $x$ agree throughout $\mathcal A$.

Choose a set $W$ of one representative per part of $V$, and write $m=|W|\le n-2$. The family
$$
 \mathcal K=\{W\setminus A:A\in\mathcal A\}
$$
is in inclusion-reversing bijection with $\mathcal A$. It is intersection-closed of height at most four and contains the empty set and every singleton of $W$.

Call the inclusion-minimal members of $\mathcal K$ of size at least two lines for this proof only. They meet pairwise in at most one point. Let $b$ be their number, $r_q$ the number through $q\in W$, and $r=\min r_q$. Each line $L$ gives a witness $T_{xy}$ for any two distinct $x,y\in L$. The corresponding member of $\mathcal A$ with omitted representatives $L$ is inside $T_{xy}$, so
$\{x,y\}\subseteq W\setminus T_{xy}\subseteq L$. Also $T_{xy}$ contains $s$, since otherwise $T_{xy}\subseteq T_{sx}$, strictly because $y\in T_{sx}$, contradicting (1). The witnesses are distinct across lines and differ from $U$ and the one-point maxima.

Counting members avoiding $s,q$ against those containing both now gives
$$
 n-1+b-r_q\le |\{K\in\mathcal K:q\in K\}|\le m+\binom{r_q}2. \tag{2}
$$
For the upper bound, members of size at least two other than lines are maximal, since each strictly contains a line and the height is at most four. Two such distinct members intersect in at most one point or in a line. Beyond the singleton and the $r_q$ lines, charge each member containing two lines through $q$ to a pair of these lines, without repetition. Each remaining member through $q$ contains another point outside all lines through $q$. Indeed, meeting such a line in a second point implies containing the line by minimality, and the member itself is not a line. This outside point cannot serve two members, by the intersection observation. There are at most $m-1-r_q$ available points, proving (2).

It follows that $b<\binom{r+1}2$, which is already impossible if $r=0$. Otherwise $1\le r\le m-1$, and $\sum_{L\ni q}|L|\le m-1+r_q$. Cauchy–Schwarz gives
$$
 b=\sum_{q\in W}\sum_{L\ni q}\frac1{|L|}
 \ge\sum_{q\in W}\frac{r_q^2}{m-1+r_q}
 \ge\frac{mr^2}{m-1+r}
 =\binom{r+1}2+\frac{r(r-1)(m-1-r)}{2(m-1+r)}.
$$
This is a contradiction. $\square$

## 3. Every pair generates a line

We now work in $\mathcal H$. Call its members closed sets. By Lemma 2, the sets $T_x$ are the one-point omissions, so $\mathcal H$ contains every singleton as well as the empty set. It is intersection-closed and has height at most six. Define the rank $\rho(S)$ of a closed set $S$ as the largest number of strict inclusions from $\varnothing$ to $S$. Thus $\rho(S)\le5$, and rank increases strictly under strict inclusion. We write $\langle D\rangle$ for the intersection of the closed supersets of $D$ whenever at least one exists. Commas inside angle brackets denote union of the indicated sets and points.

Every pair $e$ has a closure $P$, since there are at least $n-1$ members of $\mathcal H$ containing it. Indeed, the number containing it is at least the number avoiding it, and the empty set and singletons already give $n-1$ avoiding members. Its rank is at least two and at most three. If the rank were at least four, the family above $P$ would have height at most two, with distinct proper extensions having disjoint differences from $P$ by intersection closure. There would be at most $1+n-|P|<n-1$ members above $P$, counting $P$ itself.

**Lemma 3.** The closure of every pair has rank two.

**Proof.** Let $\mathcal P$ be the family of distinct rank-three pair closures. For each $P\in\mathcal P$ fix a generating pair $e_P$. The interval of all closed supersets of $P$ has height at most three. Its minimal strict extensions, called covers of $P$, have pairwise disjoint nonempty differences from $P$. Let $D_P$ be the set of points outside $P$ in none of these covers.

Except for $P$ and its covers, the members of the interval are maximal. Any two of these distinct maximal members intersect in $P$ or a cover of $P$. Thus at most $|D_P|$ of them meet $D_P$. Write $\mathcal E_P$ for those among them disjoint from $D_P$. Since the number of covers is at most $n-|P|-|D_P|$, we obtain
$$
 |\{S\in\mathcal H:P\subseteq S\}|\le 1+n-|P|+|\mathcal E_P|. \tag{3}
$$

We assign to every $(P,X)$, $X\in\mathcal E_P$, a distinct ordered pair $(P',Z)$ with $P'\in\mathcal P$, $Z\in\mathcal H$, $|Z|\ge2$, and $Z\cap e_{P'}=\varnothing$. These are additional avoiding members for the frequency comparisons.

Every point of $X\setminus P$ lies in a cover of $P$ contained in $X$. Indeed, intersect that point's cover with $X$. There must be at least two such covers, as $X$ is not itself a cover. Choose $a,b$ in the differences of two of them and put $Q=\langle a,b\rangle$. The only closed set containing both $P$ and $Q$ is $X$. Any such set contains both covers, and the intersection of two distinct such sets would have to contain both, which is impossible at height three above $P$.

If $Q\cap e_P=\varnothing$, assign $(P,Q)$. Otherwise let $p\in Q\cap e_P$. The set $\langle p,a\rangle$ is properly inside $Q$, since it lies in the cover containing $a$ and this cover misses $b$. Thus $Q$ has rank three and lies in $\mathcal P$. It is distinct from $P$, so it omits the other point $q$ of $e_P$. Every generating pair of $Q$ avoids $P$. Otherwise it would lie in $P$ or in one of the covers inside $X$, none of which contains both $a,b$. Assign $(Q,P)$ in this case.

Within either assignment rule the ordered pair recovers $P,Q$ and hence $X$. A collision across the two rules would require the second rule at $P$ and the first rule at $Q$, with the same $X$, since $X$ is the only closed set containing both. Yet if $X\in\mathcal E_Q$, the point $q\in X\setminus Q$ lies in a cover of $Q$ properly inside $X$. That cover would contain $p,q$, and hence $P$, contradicting uniqueness of $X$. This proves injectivity.

Summing the frequency comparisons for the chosen pairs, the number of avoiding members is at least
$$
 (n-1)|\mathcal P|+\sum_{P\in\mathcal P}|\mathcal E_P|.
$$
By (3) the number of containing members is at most
$(n-2)|\mathcal P|+\sum_P|\mathcal E_P|$, since $|P|\ge3$. Therefore $\mathcal P$ is empty. $\square$

## 4. A counting inequality inside one closed set

From now on call a rank-two closed set a **line** and a rank-three closed set a **plane**. By Lemma 3 every pair generates a line. Any two distinct points of a line generate that line, since a proper closed subset has rank at most one. Thus distinct lines share at most one point. No assumption that the closure defines a matroid is made.

**Lemma 4.** For each plane $A$ one can assign to its points $p$ distinct lines $\lambda_A(p)\subseteq A$ with $p\notin\lambda_A(p)$.

**Proof.** The points and lines inside $A$ form a finite linear space. Every pair belongs to exactly one line and no line contains the whole plane. Every point is on at least two lines. If $M$ is the point-by-line incidence matrix, $MM^{\mathsf T}$ is the all-ones matrix plus a diagonal matrix with entries $\deg(p)-1>0$, hence is positive definite. Thus there are at least $|A|$ lines. Every point has a nonincident line, since if all lines contained $p$, a pair chosen off $p$ on two different lines through it could not have a joining line. Any proper subset of at least two points has at most one line containing the entire subset. Hence at least $|A|-1$ lines miss at least one point of that subset. For the full plane every line misses some point. Hall's marriage theorem applied to nonincidence proves the assertion. $\square$

Fix such assignments once and for all. Also choose **one** unordered pair $e_P$ on each line $P$ of $\mathcal H$, arbitrarily. If $P\subseteq X$ with $X$ closed, call $Z$ a witness for $P$ in $X$ if
$$
 Z\in\mathcal H,\quad Z\subseteq X,\quad Z\cap e_P=\varnothing,\quad
 \langle P,Z\rangle=X.
$$
Write $w_X(P)$ for the number of these witnesses. Note that $\langle P,Z\rangle=\langle e_P,Z\rangle$.

**Lemma 5.** For every closed set $X$, writing $\mathcal L_X$ for the lines contained in $X$, we have
$$
 \sum_{P\in\mathcal L_X} w_X(P)\ge |\mathcal L_X|. \tag{4}
$$

Fix $X$ and abbreviate $w_X(P)$ by $w(P)$. Call a line $P\in\mathcal L_X$ deficient if $w(P)=0$. To prove (4), we will distribute one unit from every deficient line among other lines $R$ in $\mathcal L_X$, so that each receiving line gets at most $w(R)-1$ units.

## 5. The choices for a deficient line

Take a deficient line $P$. Choose a minimum number of points of $X$ which, adjoined to $P$, generate $X$. Each addition increases rank by at least one in any order, so at most three are needed. Zero or one would give an empty or singleton witness. Two points $a,b$ would also give a witness, namely $\langle a,b\rangle$. If this line contained an endpoint $p$ of $e_P$, the points $p,a$ would generate the same line, so adjoining $a$ alone to $P$ would suffice.

Thus exactly three points are needed and $X$ has rank five. For any triple $a,b,c$ generating $X$ over $P$, in any order the ranks starting at $P$ increase successively from two to three, four and five. Also, for every $z\in X\setminus P$,
$$
 \rho(\langle P,z\rangle)=3. \tag{5}
$$
Indeed at rank five $z$ alone would suffice, and at rank four we could add one point outside $\langle P,z\rangle$.

Here are two ways to choose a receiving line $R$. In either case it will satisfy
$$
 R\cap P=\varnothing,\qquad Y=\langle R,P\rangle\text{ has rank four}. \tag{6}
$$

**First case.** Some triple $a,b,c$ generating $X$ over $P$ has $Q=\langle a,b,c\rangle\subsetneq X$. Then $Q$ contains exactly one endpoint $p$ of $e_P$. With neither it would be a witness, and with both it would contain $P$ and equal $X$.

Put $A=\langle p,a,b\rangle$ and $Y=\langle P,a,b\rangle$. The point $p$ is outside the line $\langle a,b\rangle$, since otherwise adjoining $a$ to $P$ would give $b$ as well. Thus $A$ has rank at least three. Also $A$ is properly inside $Y$ since it lies in $Q$, which misses the other endpoint. As $Y$ has rank four, $A$ is a plane. In particular $A\cap P=\{p\}$.

Call $(A,p)$ an admissible choice for $P$. We use **all distinct choices of this form**, varying the triple and its order. For each such choice use the receiving line $R=\lambda_A(p)$. It lies in $A$ and avoids $p$, so it is disjoint from $P$, and $\langle R,p\rangle=A$ by the ranks. It follows that $\langle R,P\rangle=Y$, proving (6).

If there are $d(P)$ admissible choices, send weight $1/d(P)$ for each choice to its receiving line.

**Second case.** For every triple $a,b,c$ generating $X$ over $P$, the triple alone generates $X$. Choose one such triple. Send the whole unit to $R=\langle a,b\rangle$. This line cannot meet $P$, since otherwise $a$ alone over $P$ would generate $b$ as well. Thus (6) again holds. In this case there is the additional property
$$
 z\in X\setminus Y\quad\Longrightarrow\quad \langle R,z\rangle=X. \tag{7}
$$
Indeed $\langle P,a,b,z\rangle=X$ because $Y$ has rank four, so the defining condition of this case applies to $a,b,z$.

## 6. Bounding the weight received by a line

Fix a line $R$ receiving positive weight. Each contributing deficient line $P$ defines $Y_P=\langle R,P\rangle$ of rank four. Write $\mathcal Y$ for the distinct such sets, $k=|\mathcal Y|$, and $m_Y$ for the number of distinct contributing lines $P$ with $Y_P=Y$.

**Witness bound.** For each $Y\in\mathcal Y$,
$$
 w(R)\ge 1+m_Y. \tag{8}
$$
Fix $z\in X\setminus Y$. For every contributing $P$ with $Y_P=Y$ put $C_P=\langle P,z\rangle$. This plane, by (5), meets $Y$ exactly in $P$, since it is not contained in $Y$ and $P$ has rank two. Thus these planes are distinct and disjoint from $R$. Moreover $\langle R,C_P\rangle=\langle Y,z\rangle=X$, so they all witness $R$.

To obtain one more witness, take any one of these $P$. The closed set $\langle R,z\rangle$ must meet $e_P$, since it generates $X$ together with $P$ and $P$ is deficient. If $p$ is an endpoint it contains and $q$ is the other endpoint, the line $\langle q,z\rangle$ lies in $C_P$ and is disjoint from $R$. Together with $R$ it generates both endpoints and $z$, hence $X$. Its rank distinguishes it from the planes. This proves (8).

If $k=1$, each contributing $P$ sends at most one unit, so (8) suffices. We treat $k\ge2$.

**Common plane.** For every $Y\in\mathcal Y$ and $z\in X\setminus Y$, we have
$$
 \rho(\langle R,z\rangle)\ge4. \tag{9}
$$
Indeed take $P$ with $Y_P=Y$. As above, $\langle R,z\rangle$ must contain some endpoint $p\in e_P$. This endpoint lies outside $R$ by (6), so $\langle R,p\rangle$ has rank at least three. It lies inside $Y$ and therefore is properly inside $\langle R,z\rangle$, giving (9).

No contribution can be from the second case of Section 5. Otherwise (7) would hold for its $Y$. Taking a different $Y'$ and $z\in Y'\setminus Y$ would give $\langle R,z\rangle\subseteq Y'\subsetneq X$, a contradiction.

For each admissible choice sending weight here we have $A=\langle R,p\rangle$ of rank three. By (9) its point $p$ belongs to every $Y\in\mathcal Y$. Thus every $Y\in\mathcal Y$ contains $A$. Two distinct rank-four members containing $A$ have intersection exactly $A$. Consequently all these choices have the same plane $A$, and, by injectivity of $\lambda_A$, the same point $p$. Each contributing $P$ therefore sends to $R$ for exactly one admissible choice.

**Number of choices.** We show that for every contributing line $P$,
$$
 d(P)\ge 1+2(k-1). \tag{10}
$$
Put $Y=Y_P$. Take any two distinct points $t,u\in R$, so $\langle t,u\rangle=R$. For every other $Y'\in\mathcal Y$, choose $v\in Y'\setminus Y$. The set $\langle R,v\rangle$ lies inside $Y'$ and has rank at least four by (9), so it equals $Y'$. In particular
$$
 \langle P,t,u,v\rangle=X,\qquad
 \langle t,u,v\rangle=Y'\subsetneq X.
$$
This is a triple of the first case in Section 5. Its unique endpoint of $e_P$ in $Y'$ is $p$, since $p\in A\subseteq Y'$. Hence it yields the two further admissible choices with planes
$$
 A'_t=\langle p,t,v\rangle,\qquad A'_u=\langle p,u,v\rangle.
$$
Both planes contain $v$, so neither is $A$. They are distinct, since otherwise their common plane would contain $t,u,v$, which generate $Y'$ of rank four. Choices coming from distinct $Y'$ also have different planes, since two such $Y'$ meet in $A$ and each new plane contains a point outside $A$. This proves (10).

The weight received by $R$ is now at most
$$
 \frac{\sum_{Y\in\mathcal Y}m_Y}{2k-1}
 \le\frac{k}{2k-1}\max_{Y\in\mathcal Y}m_Y
 \le w(R)-1
$$
by (8). Each deficient line sent exactly one unit. Every receiving line has at least two witnesses, so the sum of the surpluses above one is at least the number of deficient lines. This proves Lemma 5. $\square$

## 7. Completion of the proof

Let $Z_0$ be a maximal member of $\mathcal H$. Its complement has at least two points, as no member of $G$ is empty or a singleton. Choose a pair $e\subseteq U\setminus Z_0$. In choosing the fixed pairs on the lines, prescribe $e_{\langle e\rangle}=e$ and make all other choices arbitrarily.

Count ordered pairs $(P,Z)$ with $P$ a line, $Z\in\mathcal H$ and $e_P\cap Z=\varnothing$. Whenever $P$ and $Z$ have a common closed superset, this pair contributes to exactly one witness count, for $X=\langle P,Z\rangle$. The pair $(\langle e\rangle,Z_0)$ has no common closed superset by maximality. Hence, using (4),
$$
\begin{aligned}
 \sum_P|\{Z\in\mathcal H:e_P\cap Z=\varnothing\}|
 &>\sum_{X\in\mathcal H}\ \sum_{P\in\mathcal L_X} w_X(P)\\
 &\ge\sum_{X\in\mathcal H}|\mathcal L_X|\\
 &=\sum_P|\{Z\in\mathcal H:e_P\subseteq Z\}|.
\end{aligned}
$$
The last equality uses that a closed set contains $e_P$ precisely when it contains $P$. But for each fixed pair $e_P$, at least as many members of $\mathcal H$ contain both endpoints as avoid both. This contradicts the strict inequality and completes the proof of Theorem 1. $\square$
