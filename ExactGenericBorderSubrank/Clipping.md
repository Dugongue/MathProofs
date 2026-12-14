# An upper bound for generic border subrank in order three

Let $Q_3(n)$ denote generic border subrank over an algebraically closed field for tensors of format $n\times n\times n$. We obtain

$$
 L_0 Q_3(n)^2 \le n,\qquad L_0=\frac{467191943}{3951000000}.
$$

In particular the upper asymptotic coefficient is **less than 2.9081**. We use the flag formula of [the main proof](Proof.md) and the box estimate in [Limits.md](Limits.md). [Reciprocal.md](Reciprocal.md) sharpens the estimate below.

## 1. Cutting the distributions

Consider a finite table of three rows with zero column sums. Give its columns equal probabilities. Sample the three rows independently. In each row retain the smallest fraction $x=1-t$ of its entries, breaking ties arbitrarily. We allow rational cuts by repeating columns. Let $P_x$ be the probability that all three sampled entries are retained and their sum is nonpositive.

**Claim.** For $0\le t<1/3$,

$$
 P_x\ge x^3-\frac{(3x-1)^3}{12}-t^3. \tag{1}
$$

At $t=61/500$ this gives $P_x/(3x)\ge L_0$. For the transfer, Section 1 of [Limits.md](Limits.md) gives a strict table of width $r=Q_3(n)$ with $L(w)r^2\le n$. The ratio of the retained nonpositive mass to the sum of retained masses is at most $L(w)$ even at a fractional cutoff, by multiaffinity. Thus (1) gives $L_0r^2\le n$.

Choose thresholds $b_i$ with retained weights $w_i\le b_i$ and discarded weights $w_i\ge b_i$. If $B=\sum b_i\le0$, then $P_x=x^3$. Otherwise put $p_i=(b_i-w_i)/B$. The entries of each column sum to one. Its retained entries are nonnegative and have sum at least one. Divide the retained entries in each column by their sum, omitting discarded entries. Call the resulting column a packet. Its entries are nonnegative and sum to one.

Let $H$ be the probability of drawing three independent packets and reading respectively coordinates 1, 2, 3 with all three present and their sum **strictly less than one**. Every retained triple whose original weights sum to a positive number is counted, so $x^3-P_x\le H$. Singletons contribute nothing. Write $c$ for the total mass of full packets and $b$ for the total mass of pairs. Then $2c+b=3x-1$ by counting coordinates in excess of one per packet. Each kind of pair, classified by its omitted coordinate, has mass at most $t$.

We will prove $H\le(2c+b)^3/12+t^3$. Give each draw an independent continuous auxiliary label to order ties without changing probabilities. Call a bijective assignment of the three coordinates to three packets a success if all assigned entries are present and their sum is less than one. Thus $H$ is the integral of the number of successes divided by six under three independent draws. This allows unordered counting, including repetitions. For triples without singletons use the reference numbers

| Number of full packets | 3 | 2 | 1 | 0 |
|---|---|---|---|---|
| Reference successes | 4 | 2 | 1 | $1/2$ |

These integrate to $(2c+b)^3/12$ with the factor $1/6$. The last column is an average bound.

## 2. Triples of pairs

Order pairs by increasing smaller coordinate, breaking ties by their labels. Choose a smaller coordinate arbitrarily when equal. At a pair with smaller value $\delta$ on row $j$, larger value $1-\delta$ on row $i$ and missing row $k$, let $r_l$ denote the mass of preceding pairs whose smaller coordinate lies on row $l$. Put $S=\sum r_l$.

In a successful assignment at most one larger coordinate occurs. If it occurs, the other two entries are strictly less than $\delta$, hence smaller coordinates on preceding pairs. Charge this success to the pair furnishing the larger entry. Charge a success with three smaller entries to the last pair in order. The sum of the two contributions at the given pair, in unordered counting, is at most

$$
 r_j r_k+r_i r_k \le S^2/4.
$$

Indeed each of the two other coordinates is specified, so the two orders cancel the factor for the unordered pair. Integrating with respect to pair mass is integrating $S$ from zero to $b$ by continuous tie breaking. This gives at most $b^3/12$.

## 3. Local counting rules

Use row names $A,B,C$, permuted as necessary. Fix a full packet $D=(u,v,z)$ and the distinguished row $C$. Define two sets of neighbours.

* $I_{D,C}$ consists of pairs $E=(a,b',*)$ with $a>u$ and $b'>v$. Here the star denotes omission and $a+b'=1$.
* $O_{D,C}$ consists of full packets or pairs $Q$ with $Q_C$ present, $2Q_C<z$, and either $Q_A+v>1$ or $Q_B+u>1$ using a present coordinate.

Use $I,O$ also for the masses when the centre and row are fixed.

For triples containing a full packet we give corrections to the reference whose sum with the reference bounds the number of successes from above. Add one for each triple $D,E,Q$ with $E\in I_{D,C}$ and $Q\in O_{D,C}$. Subtract one for each triple with centre $D$ and two neighbours in $I_{D,C}$, or two in $O_{D,C}$. Count all choices of centre and distinguished row, treating two like neighbours as unordered. Two additional corrections will be given below.

**Three full packets.** There are at most four successes by grouping permutations into two cyclic classes, since each class has total sum three. If $Q,R\in O_{D,C}$, each forces one failure using its high coordinate with $D_B$ or $D_A$. Of the two assignments using $D_C$ at least one more fails because $Q_C+R_C<z$. This gives at most three successes. The centre is unique because $Q\in O_{D,C}$ has two coordinates strictly smaller than the corresponding entries of $D$. If two distinguished rows work for both neighbours, each neighbour has the same unique high row (the third row) and forces failures with both other rows of $D$. There are then at least four failures, as required. No third distinguished row can occur.

**Two full packets and one pair.** Take $D,Q$ full and $E=(a,b',*)$. The four tests for success are

$$
 Q_C<a-u,\quad Q_C<b'-v,\quad
 z<a-Q_A,\quad z<b'-Q_B.
$$

The first two together require $2Q_C<z$, and the last two together require $2z<Q_C$. If there are three successes we may interchange $D,Q$ to make the first two true. Then $E\in I_{D,C}$. If $z<a-Q_A$, the inequality $Q_C<b'-v$ gives $Q_B>z+v=1-u$. The remaining case gives $Q_A>1-v$ by symmetry. Thus $Q\in O_{D,C}$.

If instead two neighbours of $D$ are in $O_{D,C}$, write the pair as $F=(1-g,*,g)$ after interchanging $A,B$ if necessary. Then $g<v$ and $2g<z$. The larger entry of $F$ fails with either $D_B$ or $D_C$. With $F_C$ chosen at least one of the two remaining assignments fails by the high coordinate of the full neighbour. Thus at most one success remains. This centre is unique by the comparison of full packets above and the distinguished row is forced by the pair's smaller entry.

An additional negative correction is available when $E$ is inside both full packets, meaning $E\in I_{D,C}\cap I_{Q,C}$. Subtract one from the reference for each of $a,b'$ strictly less than $\min(z,Q_C)$. Indeed each such threshold disables one test from each of the two groups above. With one disabled in each group the remaining two cannot both succeed, since that would require $Q_C<z$ and $z<Q_C$. If both thresholds are disabled there is no success. A pair inside a full packet cannot also belong to any of its outside sets, because one of its two present entries would have to be less than half the corresponding full entry. Thus the extra deficit cannot overlap the preceding deficit or a positive correction.

**One full packet and two pairs.** Two pairs missing the same row $C$ give at most one success, since success needs a difference between their $A$ entries strictly greater than $z$ in one direction. For two neighbours inside $I_{D,C}$ this is impossible since their $A$ entries both lie in $(u,1-v)$, of length $z$.

Two pairs in $O_{D,C}$ each have a large entry that cannot be assigned with either of the other coordinates of $D$. Indeed for $F=(1-g,*,g)$ we have $g<v$ and $g<z$, and similarly for a pair missing $A$. Only the small entries could contribute, and both need row $C$. This gives no success. The subtractions here have unique row in each case and cannot overlap.

For pairs missing different rows write $E=(a,b',*)$ and $F=(f,*,g)$. The tests are

$$
 f>a+v,\qquad a>f+z,\qquad a+f>1+u.
$$

Only one of the first two can hold. To have two successes, exchange $E,F$ and $B,C$ if needed so that the first and third hold. These are equivalent to

$$
 g<\min(a-u,b'-v).
$$

Hence $E\in I_{D,C}$, $2g<z$ and $g<\min(a,b')$. If $g<v$ then $F\in O_{D,C}$, giving the positive correction already specified. Otherwise $z=(a-u)+(b'-v)>g+b'-v\ge b'$.

In this last case allow an additional positive correction of one. For convenience count it whenever $E\in I_{D,C}$, $z>b'$ and $F$ is missing $B$ with its smaller entry on $C$ strictly below both entries of $E$. Use the same rule with $A,B$ interchanged. These looser conditions only add to the upper bound.

## 4. Combining the corrections

For each centre $D$ and distinguished row, the first corrections give

$$
 IO-\tfrac12 I^2-\tfrac12 O^2\le0
$$

after integration over the other two draws. The factor one half is exactly the unordered count for two neighbours of the same kind. This calculation applies also when some packets repeat, since the draws are labelled.

Fix a pair $E$ missing row $C$. For $j=A,B$ let $m_j(E)$ be the mass of full packets $D$ with $E\in I_{D,C}$ and $D_C>E_j$. Let $f_j(E)$ be the mass of pairs missing $j$ with their smaller entry on $C$ strictly below both entries of $E$. The additional corrections together contribute at most the following quantity, integrated against the original measure on pairs and summed over omitted rows $C$,

$$
 \sum_{j\ne C}\left(f_j(E)m_j(E)-\tfrac12 m_j(E)^2\right)
 \le \tfrac12\sum_{j\ne C} f_j(E)^2.
$$

Here the positive term counts the looser exceptional rule at the end of Section 3. The negative term uses precisely the rule for two full packets containing the same pair with the specified threshold smaller than both distinguished entries.

For $t>0$ pad each class of pairs missing a given row to mass $t$ using dummy entries. Draw one independent sample from each of the three normalized classes. Draw an arrow from the sample missing $j$ to the one missing $C$ exactly when both are real and the former qualifies in the definition of $f_j$ for the latter. Each real sample has at most one outgoing arrow, determined by the row of its smaller entry. Arrows strictly increase the smaller value, so at most two arrows occur. Taking expectations gives

$$
 \sum_C\int_{E\text{ missing }C}\sum_{j\ne C} f_j(E)\,d\mu(E)\le 2t^2,
$$

where $\mu$ is the original packet measure. Since $f_j(E)\le t$, the total correction is at most $t^3$, as desired. For $t=0$ there are no pairs. This proves (1).

## 5. Scope and verification

The loss $t^3$ comes solely from accounting for certain triples with two pairs. Omitting it without a further argument would change the bound. The proof also gives, for possibly unequal retained fractions $x_i$ whose sum exceeds two, the estimate

$$
 P\ge x_1x_2x_3-\frac{(x_1+x_2+x_3-1)^3}{12}
       -\left(\max_i(1-x_i)\right)^3.
$$

Here $P$ is the joint probability of retention and a nonpositive sum. Indeed the same argument applies with $2c+b=\sum x_i-1$ and dummy masses padded to the largest discarded fraction.

[ClippingChecks.py](ClippingChecks.py) checks the local counting rules on a rational grid including boundary values and repeated packets. The code uses the stricter exceptional condition $g\ge v$, $2g<z$ along with the looser tests. It also checks the final rational comparison. These finite tests are independent checks of examples and arithmetic. The inequalities on arbitrary distributions rely on the argument above.
