# Linear traces from the pair bound

Fix FO or ordinary vertex-set MSO, with the transduction conventions of [the pair lemmas](Pairs.md).

**Theorem.** For any graph class the following conditions are equivalent, with constants allowed to depend on each fixed supply.

1. For every supplied incidence the number of distinct two-element row traces on $n$ selected columns is $O(n)$.
2. For every supplied incidence the number of all distinct row traces on $n$ selected columns is $O(1+n)$.
3. For every supplied incidence with a supplied partition $\mathcal P$ of the rows, let $r_P$ count the distinct column words on part $P$ among the $n$ selected columns. Then
$$
 \sum_{P\in\mathcal P} r_P=O(n+|\mathcal P|).
$$

The third assertion implies the second by transposing and using one part. Empty sorts cause no issue. The second implies the first. We prove the forward direction from the first condition. The Hamming graph descent is motivated by [Dreier, Mählmann, McCarty, Pilipczuk and Toruńczyk, Lemmas 8–11](https://arxiv.org/pdf/2607.10941). The estimate below uses the largest trace ratio itself to control the number of relevant size scales.

## A partition estimate

For a matrix on $n\ge1$ columns $A$, let $\mathcal F(Y)$ consist of all distinct row traces on $Y\subseteq A$. Put
$$
 R=\max_{\varnothing\ne Y\subseteq A}|\mathcal F(Y)|/|Y| .
$$
We prove for supplied row partitions that
$$
 \sum_P r_P\le C\big(n+|\mathcal P|\log(2+R)\big). \tag{1}
$$
All auxiliary relations below have fixed formulas, with the samples marked by unary predicates. The scale of the sampling never enters a formula.

Let $m$ be the common-column bound from [the pair lemmas](Pairs.md). For any nonempty sample $Y$, at most $C_1|\mathcal F(Y)|$ parts distinguish at least $m$ columns of $Y$, allowing a different choice of columns for every part. Indeed in each such part choose at most $\binom m2$ rows distinguishing a chosen list, one per pair. Mark all these witnesses simultaneously, possible since the parts are disjoint. Mark one row per distinct trace on $Y$ as its name. Relate a part to the trace names of its witnesses by equality of traces. These are supplied nonempty bounded-size supports, hence only $O(|\mathcal F(Y)|)$ distinct supports occur. A support can occur in fewer than $m$ parts. Otherwise the $m$ columns distinguished using that support in the first part are distinguished in the others as well. For empty $Y$ the number of successful parts is zero.

For each part form its classes of columns with equal trace on the part. Let $c_{Pj}$ count such classes of sizes in $[2^j,2^{j+1})$, for integers $j\ge0$. For an arbitrary sample $Y$ join $P$ to $y\in Y$ when $y$ is alone in its class on this sample. A biclique of side $m$ is impossible by the common-column bound. Therefore the graph on part names and $Y$ has bounded degeneracy $D$. Restricting to parts of degree greater than $D$ gives
$$
 \sum_P(\deg_Y(P)-D)_+\le D|Y| .
$$
Sample independently at rate $2^{-j-1}$. Each class in the indicated range has probability at least $1/8$ of contributing one point, by the binomial formula. Taking expectations and using convexity of the positive part gives
$$
 \sum_P(c_{Pj}-8D)_+\le 8Dn\,2^{-j-1}.
$$
These excesses sum to $O(n)$.

To count the remaining $\min(c_{Pj},8D)$, call a part large at scale $j$ if it has at least $m$ classes of size at least $2^j$. Sample at rate $2^{-j}$. Each large part distinguishes at least $m$ sampled columns with probability at least $(1-e^{-1})^m$ by hitting one point of each of $m$ disjoint classes. The first sample estimate bounds the expected number of successes by $C_1 R n\,2^{-j}$. Hence there are $O(R n\,2^{-j})$ large parts at scale $j$.

Up through $\lceil\log_2(2+R)\rceil$ charge $8D$ per part and scale. At higher scales the large parts cost $O(n)$ altogether by the geometric series. For a given part, from the first scale at which it is no longer large all remaining classes together number fewer than $m$. This proves (1).

## Closing the estimate

Each supplied matrix family has bounded row VC dimension, since a shattered column set realizes all its pairs. We prove (2) of the theorem by induction on a VC dimension bound $d$, simultaneously as an assertion for every fixed supply, with no uniform constant across different supplies. Dimension zero gives at most one trace for a nonempty row set.

For each instance choose a maximizing $Y$ in the definition of $R$, now writing $n=|Y|$. We may assume $n\ge2$ and $R>0$. Mark a representative of each trace on $Y$. Their Hamming graph joins rows differing at exactly one column. It is supplied. The number of its edges on any subset of rows is at most $d$ times the size of that subset, by the unit-distance bound [Lemma 8](https://arxiv.org/pdf/2607.10941). To recall the proof, split on a column and project both sides to the other columns. The union has dimension at most $d$, the intersection at most $d-1$. Edges within the two sides are counted at most by the sum for union and intersection, and the crossing edges number exactly the intersection size. Induction on the number of columns gives the bound.

Thus a degeneracy orientation of outdegree at most $2d$ can be encoded by [the pair lemmas](Pairs.md). Each edge has an individual name on one of a bounded number of copies of its tail, using the color of its head. Make one row per edge, carrying the trace of its endpoint with zero in the differing coordinate. Group these new rows into parts $P_y$ by the differing coordinate $y$. Both the incidence and partition are supplied. The new trace ratio on any column subset is bounded by $R$, since all the words are old words.

For each $y$, deleting $y$ merges exactly $|P_y|$ pairs of the old traces. Maximality of the ratio gives
$$
 |P_y|\ge nR-(n-1)R=R.
$$
Within $P_y$ the rows are distinct and have VC dimension at most $d-1$. A shattered set cannot contain $y$, and using both endpoints would shatter that set together with $y$ in the original matrix. Restrict this one strip to one marked column per distinct column word. Its rows remain distinct. By induction $|P_y|\le C_2 r_{P_y}$, with a single constant since taking a part and a column restriction is one fixed supply. The choices of representatives here need only work on a single part at a time.

Applying (1) to the edge matrix therefore gives
$$
 nR\le\sum_y|P_y|\le C_2\sum_y r_{P_y}
 \le C_3 n(1+\log(2+R)).
$$
This forces a uniform bound on $R$. As the maximizing set was chosen among all subsets of the initial marked columns, the desired trace estimate follows. Now (1) gives the full partition bound (3). $\square$
