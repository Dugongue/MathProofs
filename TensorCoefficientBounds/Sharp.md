# A sharp packet bound with one common larger row

This note uses a restricted family to isolate the obstacle in the clipping argument. It gives a sharp bound for the family. The restriction on full packets below is automatic when there is a single full packet type.

## 1. Statement

A packet has nonnegative entries in either two or three of the rows $A,B,C$, summing to one. Work with a finite list of packets and arbitrary nonnegative masses. A packet with two entries is a pair, and a packet with three entries is full. Let $b,c$ be the masses of pairs and full packets. For each row use the measure of its present entries, with the original masses. Write $H$ for the product measure of triples of entries with sum strictly less than one.

Suppose **every pair has a largest entry in row $A$**. Thus pairs have types $B$ and $C$ according to the row of their other entry. Write $b_B,b_C$ for their masses, summing to $b$. For brevity write an omitted row as $*$.

For three labelled packets call an assignment of the three different rows to them a success if all three assigned entries are present and their sum is strictly less than one. Impose the following additional condition. In it one must also interchange rows $B,C$.

* For $D=(u,v,z)$ and $Q$ full and $E=(1-e,e,*)$ a pair, if $v<e$, $u<1-e$, and $z\ge e$, the three packets have at most two successes.

**Theorem.** Under these hypotheses,

$$
 H\le \frac{(2c+b)^3}{12}-\frac{|b_B-b_C|^3}{12}.                 \tag{1}
$$

In particular the conjectured sharp inequality holds for this family with no cubic error term. The hypothesis above holds, for example, if all full packets satisfy $p_B\le2p_C$ and $p_C\le2p_B$. It also holds if the full packets have a single type, without any relation between its entries. The proof explains why.

The bound is sharp even with no full packets. For example take $m$ equally weighted pairs with small entries $4^{-j}$, $1\le j\le m$, alternating between rows $B$ and $C$, and total mass one. For three distinct levels, a success occurs exactly once if the two smallest entries are on different rows and not at all otherwise. Indeed row $A$ must come from the largest of the three small entries. In increasing order of the small entries the two type masses among any prefix differ by at most $1/m$. The integral in Section 2 therefore gives $H\to1/12$, as repeated levels have probability at most $3/m$.

## 2. Reference counts

Use ordered draws with product measure, dividing the number of successes by six and integrating to obtain $H$. Equivalently integrate the number of successes over unordered triples. Independent continuous auxiliary marks distinguish all draws, even in a repeated packet, so a pair of unordered neighbours of the same type contributes half the square of its mass.

For three, two, one or zero full packets take respective reference counts $4,2,1,1/2$. Their integrated sum is $(2c+b)^3/12$. We will bound the signed differences from these counts. The argument modifies the neighbour counts of the clipping method and uses cancellation along the order of the smaller entries.

Order pairs by increasing smaller entry with the marks breaking ties. At a pair let $X,Y$ be the earlier masses of type $B,C$, respectively, and let $S=X+Y$, $\Delta=Y-X$. Along this ordered list, splitting masses continuously by their marks, $S$ runs from zero to $b$. For three pairs, success requires that the row $A$ entry come from the last pair, since the other two entries sum to less than its smaller entry. The two earlier pairs must have opposite types. The integrated count is therefore at most

$$
 \int_0^b XY\,dS
 =\frac{b^3}{12}-\frac14\int_0^b\Delta^2\,dS.                      \tag{2}
$$

## 3. Local estimates

Fix a full centre $D=(u,v,z)$. Define three sets relative to the omitted row $C$.

* $I$ consists of the pairs $E=(a,e,*)$, $a=1-e$, with $a>u$, $e>v$ and $z<e$.
* $M$ consists of pairs satisfying the same first two inequalities but with $z\ge e$.
* $O$ consists of full packets or pairs $Q$ with $Q_C$ present, $2Q_C<z$ and either $Q_B+u>1$ or $Q_A+v>1$ using a present coordinate.

Use both choices of distinguished row, $C$ and $B$, by interchanging them throughout. For each centre and row use the following corrections to the reference.

1. Add one for neighbours in $I,O$. Subtract one for two neighbours in $I$, or two in $O$.
2. For a pair $E$ subtract one if both full packets are centres with $E$ in their respective $M$ for the omitted row.
3. For a full centre and a **later** pair $E$ in $M$, add one if the earlier pair is of the other type, subtract one if it is of the same type.

We show that the corrected reference bounds the number of successes for every triple containing a full packet.

**Three full packets.** The six assignments split into two cyclic classes with total of the three assigned sums equal to three per class. Thus there are at most four successes. If $Q,R$ are both in $O$ for $D$ and $C$, each forces a failure using its high coordinate with row $A$ or $B$ of $D$. The failures are distinct, since fixing those two assigned packets and rows fixes the third row, which is $C$ on the remaining neighbour. In addition, the two assignments using $D_C$ have combined sum $2z+2-Q_C-R_C>2$, so at least one fails. There is only one possible centre for a subtraction, since each outside neighbour is smaller than the centre in two coordinates. If both distinguished rows work, each neighbour must be high in the same third row $A$, forcing four distinct failures with the two other rows of $D$. These are all needed subtractions.

**Two full packets and one pair.** Take $D,Q$ full and $E=(a,e,*)$. The four possible successes have tests

$$
 Q_C<a-u,\qquad Q_C<e-v,\qquad z<a-Q_A,\qquad z<e-Q_B.
$$

The first two together force $2Q_C<z$, and the last two together force $2z<Q_C$. For three successes we may take the first two true by exchanging centres. Then $a>u$ and $e>v$. The hypothesis excludes $z\ge e$, so $E\in I$. If $z<a-Q_A$, then $Q_C<e-v$ implies $Q_B>z+v=1-u$. Otherwise $z<e-Q_B$ and $Q_C<a-u$ give $Q_A>1-v$. Hence $Q\in O$ as needed. In the excluded case $z\ge e$, the test $z<e-Q_B$ is impossible, so the only way to obtain three successes with the first two true requires $Q_B>z>2Q_C$. If the last two tests hold instead and $E\in M$ at $D$, neither of them can include $z<e-Q_B$. This proves the sufficient ratio condition from Section 1. Identical full packets cannot give three successes by the two incompatible double tests.

For two outside neighbours with one pair, relabel so the pair is $F=(1-g,*,g)$ and the distinguished row is $C$. Its small entry must be on the distinguished row since $2(1-g)\ge1$. We have $g<v$ and $2g<z$. Thus the large entry of $F$ fails with either $D_B$ or $D_C$. When $F_C$ is used at least one choice fails by the high coordinate of the other outside neighbour. This allows subtraction of one, and the centre is unique by the two-coordinate comparison. If instead $E$ lies in $M$ for both full packets then $z,Q_C\ge e$, so the second and fourth tests fail. The first and third cannot both hold, as they would give $Q_C<z$ and $z<Q_C$. Again at most one success remains. The two subtractions cannot coincide because a pair inside $I$ or $M$ has both present coordinates larger than those of its centre and hence cannot belong to any outside set of that centre.

**One full packet and two pairs.** Two pairs missing $C$ give at most one success, since this requires that their smaller entries differ by more than $z$. For two in $I$ the smaller entries both lie in $(v,v+z)$, so there is no success. If the later one is in $M$, the difference is at most its smaller entry, hence at most $z$, also giving no success. Two in $O$ for the same distinguished row have large entries that fail with either other row of $D$, and the two smaller entries require the same row. Thus they have no success. These three subtractions are disjoint by the definitions and the observation about outside sets.

Finally let $E=(a,e,*)$ be later and $F=(1-g,*,g)$ earlier, so $g\le e$. There are at most two successes. In fact the three tests are $1-g>a+v$, $a>1-g+z$, $1-g+a>1+u$. The middle test is impossible. If both others hold then $g<\min(e-v,a-u)$, so $E$ is in $I$ or $M$. For $M$ this gives the third correction. For $I$ we have $z<e$, so $a-u=v+z-e<v$, and $2g<z$ by adding the inequalities. Hence $F\in O$. No subtraction applies to opposite pair types.

## 4. Integration

The first corrections have integral at most zero, since for fixed centre and row the two neighbour masses $i,o$ give $io-i^2/2-o^2/2$. For each pair $E$ let $m(E)$ be the mass of centres giving membership in $M$. The second correction contributes $-m(E)^2/2$ per unit mass of $E$. The third contributes $m(E)\Delta$ for type $B$ and $-m(E)\Delta$ for type $C$.

Maximizing their sum over nonnegative $m(E)$ bounds the total by

$$
 \frac12\int\left(\Delta_+^2\,dX+\Delta_-^2\,dY\right)
 =\frac14\int\Delta^2\,dS-\frac1{12}|b_C-b_B|^3 ,
$$

where $\Delta_+=\max(0,\Delta)$ and $\Delta_-=\max(0,-\Delta)$. Indeed $dX=(dS-d\Delta)/2$, $dY=(dS+d\Delta)/2$, and the derivative of $|\Delta|^3$ is $3\Delta|\Delta|$. The path of cumulative masses is piecewise linear, so the calculation also covers repeated packet types. Combining this identity with (2) proves (1).
