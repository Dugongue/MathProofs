# Eight and nine irrevocable rows in ranks fourteen and sixteen

In the online Rota problem with rank queries each incoming row is a basis of $n$ labelled elements. The player knows ranks of subsets of disclosed elements and must permute the row immediately into $n$ columns, keeping the columns independent. Repeated occurrences are parallel copies. Arbitrary extensions preserving disclosed ranks are allowed. Let $K(n)$ be the number of whole rows that can always be placed.

**Theorem.** $K(14)=8$ and $K(16)=9$.

[E. Ercan, *Rota's basis conjecture in dimension and characteristic p*, §4 and Appendix B](https://arxiv.org/pdf/2612.11136) gives the upper bounds in Theorem 20 and obtains the optimal value in odd rank and even ranks through twelve. We extend the two-block and paired-column method of Appendix B with two schedules of forced choices and joint rank bounds. The all-even-ranks question and the full offline Rota conjecture remain outside these finite conclusions.

## Rank certificates

A pair means two whole columns. Its name also denotes its entries. Write $UV$ for union and $r$ for rank. After $t$ rows each column has rank $t$. In a pair of rank at least $h>t$ the two column closures meet in rank at most $2t-h$ by submodularity.

A pair required to reach $2t+2$ starts with rank $2t$. Some such pairs receive one or two **forced** elements from the incoming basis. These choices are distinct and independent over the respective old pair. Remove them from the available basis. Finish each such pair by contracting its augmented set $U$ of rank $u=2t$ or $2t+1$ and truncating to the remaining capacity $c=2t+2-u$. Filled pairs require nothing further. Joint independence allows either orientation into the columns.

For the other pairs the target $k$ is the old lower bound $h$ or $h+1$. If the actual rank already reaches $k$, use the transversal matroid of the two columns, an element being eligible when outside the corresponding column closure. Otherwise the rank is $h$ and must increase. Use the rank-two truncation of the partition matroid having loops in the intersection of the column closures, one class on the rest of the pair closure, and singleton classes outside the pair closure. In a full selection one element lies outside the pair closure. Give the other element a column it extends, then use the outside element.

By Edmonds's matroid partition theorem it suffices to check that the sum of the available matroid ranks on each subset $X$ of the remaining basis is at least $x=|X|$. Capacities sum to the number of remaining elements. Use two rules.

1. A pair with bounds $h,k$ as in the preceding paragraph contributes at least
   $$
   [x>2t-h]+[x>b],\qquad b=\begin{cases}t&k=h,\\h&k=h+1.\end{cases}
   $$
   Indeed for $x>t$ both columns have a neighbour and at least two elements lie outside the intersection. In the gain-one case with $x>t$, contribution one requires rank exactly $h$ and $X$ contained in the pair closure. Thus two gain-one pairs at floor $h$ with joint rank at least $j$ supply one extra unit for $\max(t,2h-j)<x\le h$.
2. For each contraction write $a_U=r(UX)-u$. Its contribution is $\min(c,a_U)$. Minimize the sum of these contributions over integers satisfying
   $$
   \max(0,x-u)\le a_U\le x,\qquad
   a_U+a_V\ge x+j-u-v\quad\text{if }r(UV)\ge j.
   $$
   The second inequality follows by submodularity applied to $UX,VX$. When $u$ is odd and $x=u$, also require $a_U\ge1$, since $U$ includes a forced basis element independent of $X$.

Lower bounds on joint ranks persist. Relabelling whole pairs only changes future requirements.

Split the first basis into equal halves. Put the second basis into these blocks so each enlarged block is a basis. Indeed the contractions by the halves have rank sum at least $x$ on every $X$ by rule 2 with joint rank $n$, and each has rank at most $n/2$. Permute inside blocks as desired.

## Rank fourteen

The first block gives three pairs $A_1,A_2,A_3$ and one spare column. The second gives $P_1,P_2,P_3$ and a spare. Designate the spares after seeing row two and pair them as $E$. The placements of row one remain fixed. Make $E$ independent by fixing the first spare and choosing one element of each row in the second block successively outside its span and then the enlarged span. There are seven independent choices in each row of that block. The joint rank of $E$ with each ordinary pair is at least six from the same-block entries.

The entries are rank floors after each row.

| Row | $A_1,A_2,A_3$ | $P_1,P_2,P_3$ | $E$ | $A_1A_2$ | $P_1P_2$ |
|---|---|---|---|---|---|
| 2 | 4,4,4 | 4,4,4 | 4 | 8 | 8 |
| 3 | 6,6,6 | 6,6,6 | 6 | 11 | 11 |
| 4 | 8,8,8 | 8,8,8 | 6 | 14 | 11 |
| 5 | 10,10,10 | 9,9,9 | 6 | 14 | 11 |
| 6 | 12,12,11 | 10,10,9 | 7 | 14 | 11 |
| 7 | 14,13,12 | 11,10,9 | 8 | 14 | 11 |

**Row 3.** Give $A_2$ an element outside the old rank-twelve union of the three $A$ pairs. Extend it by two more independent modulo $A_1A_2$ and put these in $A_1$. For $P_1P_2$ take three unused elements independent modulo that union, two for $P_1$ and one for $P_2$. The remaining eleven basis elements have rank at least three modulo the old rank-eight union. A prime denotes augmentation by one forced element. We have $r(A_2'A_3)=9$ and $r(P_2'P_3)\ge8$. The three $A$ pairs now span at least thirteen.

**Row 4.** Relabel $A_1,A_2$ so $r(A_2A_3)\ge10$. Their two ranks with $A_3$ sum to at least $13+6$ by submodularity. Give $A_1,A_2$ respectively two and one forced elements to make their joint rank fourteen. If the old joint rank is eleven take three independent modulo the union. If twelve take two independent modulo the union, one for each pair, then one more outside the enlarged $A_1$. The unfilled contraction $A_2'$ still has joint rank at least ten with $A_3$.

**Rows 5 and 6.** No forced choices are needed. On row 5 use the extra unit from $P_1,P_2$ at $x=8$.

## Rank sixteen

Partition the two blocks into $A_1,A_2,A_3,A_4$ and $P_1,P_2,P_3,E$ respectively.

| Row | $A_1,A_2,A_3,A_4$ | $P_1,P_2,P_3$ | $E$ | $A_1A_2$ | $P_1P_2$ |
|---|---|---|---|---|---|
| 2 | 4,4,4,4 | 4,4,4 | 4 | 8 | 8 |
| 3 | 6,6,6,6 | 6,6,6 | 6 | 11 | 12 |
| 4 | 8,8,8,8 | 8,8,8 | 7 | 15 | 12 |
| 5 | 10,10,10,9 | 10,10,9 | 7 | 15 | 14 |
| 6 | 12,12,12,10 | 11,11,10 | 7 | 16 | 14 |
| 7 | 14,14,13,11 | 12,12,10 | 8 | 16 | 14 |
| 8 | 16,15,14,11 | 13,12,10 | 9 | 16 | 14 |

**Row 3.** Take two elements independent modulo $P_1P_2P_3$ and give one to each of $P_1,P_2$. Complete to four independent modulo $P_1P_2$, giving each pair two in total. This also makes both joint ranks with $P_3$ at least nine. From the remaining twelve basis elements take three independent modulo $A_1A_2$, two for $A_1$ and one for $A_2$.

**Row 4.** Force four elements independent modulo $A_1A_2$, two for each pair. Its previous rank was between eleven and twelve.

**Row 5.** Choose the names $P_1,P_2$ so $r(P_2A_3)\ge10$, since the two ranks with $A_3$ sum to at least $12+8$. Put two forced elements independent modulo $P_1P_2$ into $P_1$ if the old joint rank is at most fourteen. Otherwise take two independent modulo $P_1$.

**Row 6.** Name $A_2$ so $r(A_2A_3)\ge13$, using $15+10=25$. Force one element into $A_1$ outside $A_1A_2$ if the joint rank is fifteen, and outside $A_1$ otherwise. Use the extra unit from $P_1,P_2$ for $7\le x\le10$.

**Row 7.** Use the extra unit from $P_1,P_2$ for $9\le x\le11$.

## Last paired move and the final row

For either rank take $m=n/2$ and $t=m-1$. At this point $A_1,A_2$ have rank $n-2$ and joint rank $n$. The intersection $T$ of their closures has rank at most $n-4$. Put $q=n-4$. Both $P_1,P_2$ have rank at least $q$, and their joint rank exceeds $q$. Name one whose closure is not contained in $T$ as $P_1$. This choice only uses the old ranks and persists in any extension.

At $q\le x\le n-2$ add one to the elementary rank sum in rules 1 and 2, using only the individual contraction bound for $A_1$. Indeed if $A_1$ supplies zero and $A_2$ supplies only one, then $X$ lies in $T$. This is impossible for $x>q$. At $x=q$ a contribution of one from $P_1$ would make $X$ span that pair, impossible by its choice.

After this move the pair ranks in decreasing order are at least $n,n-1,\ldots,m+1$. For $1\le x\le m$ the first $x$ pairs have column closure intersections of ranks at most $0,\ldots,x-1$. Each supplies at least one available column for any $x$ incoming elements. For $x>m$ every column is available. Hall's theorem places row $m+1$.

## Arithmetic audit

Here are the total lower bounds for $x=1,2,\ldots$ up to the size of the remaining basis. The row number identifies the incoming row. Compute each entry by adding the two rules above with the indicated extra units. For contractions use only the joint bounds below. This is a finite calculation of at most five integer variables, reproduced in `OnlineChecks.py` with Python 3 and assertions enabled.

| Rank | Row | Joint tests on contractions | Total bounds |
|---|---|---|---|
|14|3|$A_2'A_3:9,\ P_2'P_3:8,\ A_3E:6,\ P_3E:6$|1 2 3 4 6 8 8 8|
|14|4|$A_2'A_3:10,\ P_1P_2:11,\ P_1P_3:8,\ P_2P_3:8$|1 2 3 5 6 7 9 11 11 11 11|
|14|5|$A_1A_2:14$|3 3 5 6 7 7 7 8 12 14 14 14 14 14|
|14|6|$A_1A_2:14$|1 4 4 4 5 6 8 9 9 11 13 14 14 14|
|14|7|none|1 2 4 5 5 6 8 9 9 10 11 12 13 14|
|16|3|$A_3A_4:8,\ P_3E:8$|2 4 4 4 7 9 9 9 9|
|16|4|$A_3A_4:8,\ P_1P_2:12,\ P_1P_3:9,\ P_2P_3:9$|2 3 3 4 6 7 10 12 12 12 12 12|
|16|5|$A_1A_2:15,\ P_2A_3:10$|2 4 5 5 6 6 7 8 12 14 14 14 14 14|
|16|6|$A_1'A_2:16,\ A_2A_3:13$|2 4 4 5 5 7 8 9 9 11 14 15 15 15 15|
|16|7|$A_1A_2:16$|1 3 5 5 5 6 7 8 10 11 12 13 15 16 16 16|
|16|8|none|1 2 4 5 6 6 7 10 11 11 11 12 13 14 15 16|

Every entry is at least its position. The check establishes the numerical implications of the stated constraints. Existence of the forced choices and validity of the constraints use the arguments above. The schedules depend on the particular ranks. The same last-move idea needs enough earlier joint-rank growth to keep one candidate outside the intersection while leaving sufficient capacity for each intermediate placement. A construction achieving that balance in all even ranks remains open here.
