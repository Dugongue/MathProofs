# Every terminal point in a counterexample to Frankl’s conjecture has a long avoiding chain

## Abstract

Suppose a finite union-closed family of nonempty sets has no point in strictly more than half its members. If the sets containing a point $s$ form an inclusion-maximal occurrence family among the points, we prove that five strictly nested members avoid $s$. This is a local condition, with no hypothesis on the height of the whole family. It implies the strict-majority theorem through height five. At height six it rules out all proper containments between occurrence families, including the case of a single forcing arrow. The proof compresses one avoiding family and uses a partial linear space whose lines give distinct witnesses outside that family.

## 1. The local statement

Let $G$ be a finite nonempty union-closed family of nonempty finite sets. Write $U=\bigcup G$ and $G(x)=\{A\in G:x\in A\}$. Call $s\in U$ **terminal** when $G(s)$ is inclusion-maximal among the families $G(x)$. Height counts members in a strictly increasing chain.

**Theorem.** Suppose $|G(x)|\le |G|/2$ for every point $x$. For every terminal point $s$ there are members
$$
A_1\subsetneq A_2\subsetneq A_3\subsetneq A_4\subsetneq A_5
\qquad\text{with }s\notin A_5.
$$

Adjoining the empty set converts the strict-majority requirement for $G$ to the ordinary half-frequency requirement for $G\cup\{\varnothing\}$. For background on height and two-point avoidance see [Tian](https://arxiv.org/abs/2608.25147). Two ingredients of the argument are related to [Malek’s terminal-pair counting](https://hexagonmath.org/pdf/2612.00751v1#page=2) and the [line-incidence and height-three estimates in the height-five proof, Sections 4–5](https://we-solve.github.io/contributions/frankl-s-union-closed-sets-conjecture-964c25bb/attempt-3/r1/). Here we work inside a single avoiding family. Its lines need not cover all pairs, and we count their witnesses in the complementary family. The proof is self-contained.

## 2. Compression at a terminal point

Keep one representative of each equivalence class of points having identical occurrence families, choosing $s$ in its class. Restriction of members to these representatives preserves unions, nonemptiness, membership of the chosen $s$, and the entire inclusion order. We can therefore assume that the occurrence families are distinct. Put $n=|U|$.

No singleton $\{x\}$ is a member, since adjoining $x$ would inject members avoiding $x$ into those containing $x$ while missing the singleton. In particular $n\ge3$, since for smaller ground sets a nonempty family without singletons cannot meet the frequency condition.

For each $x$, the union $T_x$ of the members avoiding $x$ exists and is a member. A point $y$ is absent from $T_x$ precisely when $G(y)\subseteq G(x)$. Thus the $T_x$ are distinct, and a terminal point lies in every $T_x$ except its own. There are at least two terminals, since a unique maximal occurrence family would contain every member.

For distinct terminals $x,y$, the number of members avoiding both is at least the number containing both, by adding the two frequency bounds. The latter number is at least $n-1$, from $U$ and the $T_z$ for $z\notin\{x,y\}$. Denote by $T_{xy}$ the union of the members avoiding both. In particular $T_{xy}\in G$.

Fix a terminal $s$ and suppose, towards a contradiction, that the family
$$
\mathcal A=\{A\in G:s\notin A\}
$$
has height at most four. Its maximum is $T_s$.

**Local obstruction.** If $x,y$ are distinct terminals and $s\notin T_{xy}$, there cannot be a member $D$ with
$$
T_{xy}\subsetneq D\subsetneq T_s.
$$
Indeed, the members inside $T_{xy}$ would then have height at most two. In a union-closed family of height at most two with maximum $T$, distinct proper members have union $T$. Their complements in $T$ are pairwise disjoint and nonempty, so there are at most $1+|T|$ members in all. Here the two strict extensions within $T_s$ imply $|T_{xy}|\le n-3$, contradicting the lower bound of $n-1$ members inside $T_{xy}$.

Let $V$ consist of the terminals other than $s$. For $x\in V$, $T_{sx}$ is a maximal proper member of $\mathcal A$ by the obstruction, since $x\in T_s$. The distinct sets
$$
V\setminus T_{sx}\quad(x\in V)
$$
partition $V$. They cover $V$, and distinct maximal proper members have union $T_s$. Every $A\in\mathcal A$ contains either all or none of each part. In fact if $A$ omits $x$, it lies inside $T_{sx}$; if $y\in V\setminus T_{sx}$, then $T_{sy}=T_{sx}$ by the partition property.

Restriction to $V$ already determines every $A\in\mathcal A$ and reflects inclusion. To see this, take any nonterminal $z\in T_s$. Choose a terminal $x$ with $G(z)\subseteq G(x)$; necessarily $x\ne s$. If $A\in\mathcal A$ contained $x$ but omitted $z$, then
$$
T_{sx}\subsetneq T_{sx}\cup A\subsetneq T_s,
$$
since $T_{sx}$ omits $x,z$ and $T_s$ contains $z$. This contradicts the obstruction. Hence on $\mathcal A$ the point $z$ occurs exactly when $x$ occurs. Points outside $T_s$ never occur there.

Choose one representative from each part of the partition of $V$, forming a set $W$ of size $m$, where $1\le m\le n-1$. Form the family of omitted representatives
$$
\mathcal H=\{W\setminus A:A\in\mathcal A\}.
$$
The correspondence reverses the inclusion order and is bijective. In particular $\mathcal H$ is intersection-closed, has height at most four, contains $\varnothing$ and every singleton, and omits $W$, since no member of $\mathcal A$ is empty.

## 3. Lines inside and witnesses outside

Call the inclusion-minimal members of $\mathcal H$ of size at least two **lines**. Write $b$ for their number and $r_x$ for the number through $x\in W$. Distinct lines meet in at most one point, by intersection closure and minimality. Some pairs may be uncovered.

Each line $L$ gives a distinct member $P_L\in G(s)$ satisfying
$$
2\le |W\setminus P_L|,\qquad W\setminus P_L\subseteq L.
$$
Indeed choose distinct $x,y\in L$ and put $P_L=T_{xy}$. The member of $\mathcal A$ corresponding to $L$ avoids $x,y$, so is contained in $P_L$, giving the stated trace condition. If $P_L$ omitted $s$, we would have $P_L\subseteq T_{sx}$, necessarily with equality by the local obstruction. But $T_{sx}$ contains $y$, since $x,y$ represent different parts. Thus $P_L$ contains $s$. Distinctness follows since two different lines cannot share two points. None of these witnesses is $U$ or any $T_z$, each of which misses at most one representative.

For $q\in W$, put $a_q=|\{H\in\mathcal H:q\in H\}|$. This counts members of $G$ avoiding $s,q$. Comparing with those containing both gives
$$
a_q\ge n-1+b-r_q. \tag{1}
$$
Here we use the $n-1$ initial members and the witnesses for lines avoiding $q$.

**Local upper bound.** For each $q\in W$,
$$
a_q\le m+\binom{r_q}2. \tag{2}
$$
To prove this, note that any member of size at least two which is not a line strictly contains a line. It is maximal in $\mathcal H$, since the empty set, a singleton, that line and the member itself already give a chain of four. Consequently the intersection of two distinct such maximal members, if of size at least two, must be a line.

In counting the members through $q$, first count the singleton and the $r_q$ lines. A remaining member containing at least two lines through $q$ can be charged to one pair of them. No two such members can use the same pair, by the intersection observation. A remaining member containing at most one line through $q$ contains a point $y\ne q$ outside all the lines through $q$. Indeed, its intersection with any line through $q$ containing a second common point must be that entire line, by minimality. If there is just one contained line through $q$, choose $y$ outside it, possible because the member is not itself a line. If there is none, any other point works. Two such members cannot use the same $y$, because their intersection would be a line through $q,y$. The number of available $y$'s is at most $m-1-r_q$, as the lines through $q$ have disjoint nonempty remainders after deleting $q$. Adding the bounds proves (2).

## 4. Incidences and the equality case

Take $r=\min_{q\in W}r_q$. From (1) and (2),
$$
b\le \binom{r+1}2-(n-1-m). \tag{3}
$$
If $r=0$, then $b=0$, so $\mathcal H$ contains only the empty set and singletons. This contradicts (1), since $a_q=1<n-1$.

For $r\ge1$, we have $r\le m-1$. For each $q$,
$\sum_{L\ni q}|L|\le m-1+r_q$. Cauchy–Schwarz gives
$$
 b=\sum_{q\in W}\sum_{L\ni q}\frac1{|L|}
 \ \ge\ \sum_{q\in W}\frac{r_q^2}{m-1+r_q}
 \ \ge\ \frac{mr^2}{m-1+r}
 =\binom{r+1}2+\frac{r(r-1)(m-1-r)}{2(m-1+r)}. \tag{4}
$$
In the second inequality the summand is strictly increasing in the degree. Comparison with (3) forces $m=n-1$, every $r_q=r$, $b=\binom{r+1}2$, and either $r=1$ or $r=m-1$.

If $r=1$, the unique line contains every point, contradicting $W\notin\mathcal H$. Hence $r=m-1\ge2$. Every pair of representatives is a line, since the $m-1$ lines through each point must have disjoint nonempty remainders on $m-1$ other points. Moreover $U=W\cup\{s\}$, and all points are terminal. Each $T_z$ now equals $U\setminus\{z\}$, and for a pair $x,y\in W$ its witness is $U\setminus\{x,y\}$, by the trace condition and the presence of $s$.

Equality holds in (1) and (2) for every $q$. Therefore $G(s)$ consists exactly of $U$, the $m$ one-point omissions from $W$, and the $\binom m2$ two-point omissions from $W$. Any additional member containing $s$ would contain some $q\in W$, since $\{s\}\notin G$, and would make (1) strict. On the other hand $\mathcal H$ contains the empty set, every singleton and every pair, and **at least one additional member**, since (2) is an equality and $a_q=m+\binom{m-1}2>m$. Thus $|\mathcal A|=|\mathcal H|>|G(s)|$.

This is impossible. Equality in (1) means that for each $q$ the numbers avoiding both $s,q$ and containing both are equal. Their difference is $|G|-|G(s)|-|G(q)|$. Both frequencies are at most half, so both must be exactly half. In particular $|\mathcal A|=|G(s)|$. The contradiction proves the theorem. $\square$

## 5. Consequences for height six

The five-member chain given by the theorem extends to a six-member chain by appending $U$. Thus every such family of height at most five has a strict majority point.

Suppose now that $G$ has height at most six and has no strict majority. If $G(z)\subsetneq G(s)$ for some terminal $s$, then $T_s\subsetneq T_z\subsetneq U$. The first strict inclusion follows because every member avoiding $s$ avoids $z$, while some member avoids $z$ and contains $s$. The five-member chain avoiding $s$ can now be extended by $T_z$ and $U$, giving seven members. This contradiction rules out every proper containment of occurrence families, since any nonmaximal one lies properly inside a maximal one.

In particular, after identifying points that always occur together, every one-point omission is a member. For each point $s$ the avoiding family has height exactly five. This excludes the last one-arrow case as well as all larger nonempty forcing graphs. It leaves the case in which all occurrence families are pairwise incomparable.
