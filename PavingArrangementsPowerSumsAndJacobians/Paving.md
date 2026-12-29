# The two smallest counts of Rota arrangements in paving matroids

Let $B_1,\ldots,B_n$ be disjoint bases of a rank-$n$ paving matroid. Restrict to their union throughout. Permute each row $B_i$ independently and uniformly across $n$ labelled columns. Let $P$ be the probability that every column is a basis. The count of good arrangements is $(n!)^n P$.

Put $p_0=n!/n^n$ and $s=n^2-n-\max_H|H|$, with $H$ ranging over hyperplanes. Each row has at least one letter outside each hyperplane, so $s\ge0$.

**Theorem 1.** For all sufficiently large $n$ the least and second least possible probabilities are

$$
p_0,\qquad p_0\,\frac{n+2}{2}\left(1-\frac1{n-1}\right).
$$

The minimum occurs exactly when $s=0$. The second minimum occurs only at $s=1$, and examples attaining it exist for every sufficiently large $n$.

**Theorem 2.** Uniformly for $1\le s\le n/10$,

$$
\frac{P}{p_0}=\frac{n^s}{2^s s!}\exp(O(s^2/n)).
$$

In particular the relative error tends to zero for $s=o(\sqrt n)$. For $s>n/10$ the ratio is at least $\exp(\Omega(n))$. For each fixed nonnegative integer $a$, along any sequence of instances $P/p_0=O(n^a)$ holds exactly when eventually $s\le a$.

[Geelen and Humphries](https://ir.canterbury.ac.nz/server/api/core/bitstreams/1ef09ac1-abf7-4162-ada8-248f19c238d6/content) proved existence in a more general paving setting. Our counting question concerns a single matroid. Related recent work includes [Ercan on prescribed placements](https://arxiv.org/abs/2612.11136) and [Harvey on Kahn's generalization](https://arxiv.org/abs/2612.37886). Section 5 gives a separate sharp threshold with simultaneous constraints.

## 1. Covering by exceptional letters

Every $(n-1)$-set is independent and spans a unique hyperplane. Distinct hyperplanes therefore meet in at most $n-2$ letters. An $n$-set fails precisely when contained in a hyperplane.

Fix a largest hyperplane $H$. Call the $n+s$ letters outside $H$ exceptional. Mark one exceptional letter in each row and any $r$ further exceptional letters, with $0\le r\le\min(s,n/10)$. Write $b_i$ for the number marked in row $i$. For $r>0$ the probability that the marks hit every column is

$$
p_0\,\frac{n^r}{2^r r!}\exp(O(r^2/n)). \tag{1}
$$

The same estimate holds if only single and double hits are allowed. For $r=0$ both probabilities are $p_0$.

Indeed there are $\prod_i(n)_{b_i}=n^{n+r}\exp(O(r^2/n))$ equally likely placements, using falling factorials and $\sum_i b_i(b_i-1)\le r(r+1)$. A covering induces a partition of the marks into $n$ nonempty blocks and a labelling by columns. There are at most $\binom{\binom{n+r}{2}}r$ partitions, by retaining the edges of a canonical spanning tree in each block. For a lower bound pair $2r$ of the at least $n-r$ marks in rows with just one mark and leave all others single. This gives at least $(n-r)_{2r}/(2^r r!)$ partitions, all allowed. The upper and lower estimates give (1) after including the $n!$ labellings. In particular the lower bound for the ratio to $p_0$ is at least

$$
\frac{(n-r)_{2r}}{2^r r!\,n^r}\ge
\left(\frac{(n-3r)^2}{2rn}\right)^r\ge 2^r. \tag{2}
$$

When $s\le n/10$ mark every exception and condition on any covering. A column with $t$ exceptions has conditional failure probability at most $(t-1)/(n-1-s)$. Leave one inside letter unexposed. The other $n-1$ letters span a hyperplane different from $H$, already containing $n-t-1$ inside letters. At most $t-1$ further inside letters belong to it, and the unexposed row offers at least $n-1-s$ equally likely choices. There is an inside letter since $t\le s+1$. Summing gives a loss at most $s/(n-1-s)$. This proves the near-extremal estimate and proves $P=p_0$ for $s=0$.

## 2. The exact second level

For $s=1$ one special row has two exceptions and all others have one. If the $n-1$ ordinary exceptions occupy distinct columns, the special row must cover the missing column. This contributes $2p_0$. If two ordinary exceptions collide, the other ordinary exceptions must occupy distinct new columns and the special row must fill both empty columns. This contributes

$$
\binom{n-1}{2}\frac{n!/2}{n^{n-1}}\frac{2}{n(n-1)}
=\frac{n-2}{2}p_0 .
$$

These exhaust the coverings. The unique double column has an inside letter from an ordinary row for $n\ge4$. Leaving that letter last gives failure probability at most $1/(n-1)$.

For equality, give the inside letters of each ordinary row all distinct labels in $\mathbb Z/(n-1)$ and those of the special row distinct labels omitting one residue. Give each row's exceptions distinct labels within that row. Declare forbidden all $n$-subsets of $H$ and the transversals with exactly two exceptions whose label sum is zero. Two different forbidden transversals of the latter kind cannot differ in just one position, since that position would have to keep both its inside or outside status and its label. Each meets $H$ in $n-2$ letters.

In general, for proper sets of size at least $n$ meeting pairwise in at most $n-2$ letters, the $n$-sets contained in none are bases of a paving matroid provided one exists. For exchange, the $(n-1)$-set left after deletion is contained in at most one forbidden set. Some letter of the second basis outside the first must escape that set. Every $(n-1)$-set extends by the same reasoning. A hyperplane of size at least $n$ must be one of the specified sets by uniqueness of the span. In our construction each row is a basis. Conditional on any covering, the double column has a uniform label sum by the ordinary inside letter, giving equality in both cases. Taking just a hyperplane with one exception in each row realizes the first minimum.

## 3. Two random rows

We record a permutation estimate. In each of two rows independently fill the remaining positions by a uniform permutation of the remaining letters, with at least $0.9n$ positions free per row. In a column with two positions free forbid a bipartite graph of pairs of maximum degree at most $\delta n$, where $\delta=1/100$. In a column with one free position forbid at most $\delta n$ letters. Assume at most $O(\log n)$ columns of the latter kind, and none with both positions fixed. If $\lambda$ is the expected number of violations, the probability of none is at least $e^{-4\lambda}$ for large $n$.

Split prohibitions into individual assignments of probability $p$. Link assignments sharing a position or sharing a letter of the same row. For any assignment the sum of neighbor probabilities is below $1/4$. In each row a position or letter belongs to at most $\delta n^2$ pair assignments, each of probability at most $(0.9n)^{-2}$. Single assignments contribute at most $\delta/0.9$ at a given position and $O(\log n/n)$ for a given letter.

Force an assignment by swapping each required letter into place. This sends the uniform law to the conditional uniform law and preserves every occurring nonneighbor. Thus by Bayes' rule conditioning on avoiding any collection of nonneighbors gives probability at most $p$ for the assignment. Inductively the conditional probability given avoidance of any other collection is at most $2p$. First condition on avoiding its nonneighbors in the collection, then divide by the conditional probability of avoiding its neighbors, at least $1-\sum 2p_{\rm neighbor}\ge1/2$ by induction. Multiplication and $1-2p\ge e^{-4p}$ prove the estimate.

Suppose first that every hyperplane misses at least $Cn\log n$ letters, for a sufficiently large absolute $C$. Expose $n-2$ rows. With probability $1-o(1)$ every column has maximum forbidden degree at most $\delta n$ in the last two rows. To see this fix a column, a choice of one remaining row and a letter there. The resulting $(n-1)$-tuple spans a hyperplane $J$. We must bound the chance that $J$ contains more than $\delta n$ letters of the last row.

Independently erase $k=\lfloor cn\rfloor$ of the random tuple entries uniformly, where $0<c<\delta^2/8$. Given a full tuple witnessing the event, the sum of misses of $J$ in the erased rows is at least $cCn\log n/3$ with probability at least $1/2$ for large $n$. Indeed the mean is at least $cCn\log n/2$, since only two rows were excluded. The variance is at most $n$ times the mean by nonpositive covariance of distinct sampling indicators and weights in $[0,n]$.

Expose instead the erasure set and just the retained entries. At most $O_\delta(1)$ candidate hyperplanes through these $n-1-k$ letters meet the last row in more than $\delta n$ letters. Their intersections there have size at most $k-1$ pairwise. For $b$ candidates Cauchy–Schwarz on incidence counts gives $b^2\delta^2 n\le bn+b(b-1)k$. For each candidate with enough erased misses the probability of filling all erased entries inside it is at most $\exp(-cC\log n/3)$ by independence across rows. Taking $cC/3>6$, doubling for the erasure probability and summing over $2n^2$ tests proves the claim.

On these good exposures $\lambda\le\delta n$. Thus $P\ge(1-o(1))e^{-4\delta n}$, exponentially larger than $p_0$ by Stirling's estimate.

## 4. A large hyperplane with many exceptions

It remains to treat $s>n/10$ and $n+s<Cn\log n$. Use $r=\lfloor n/10\rfloor$ in (2), conditioning on any placement covering the columns by single and double marks. At least $n-3r$ rows have a single mark in a singly marked column. Reserve two such rows with $O(\log n)$ exceptions each, possible by averaging. Their marked columns differ.

Reveal all remaining exceptional positions. At any column the additional count is a sum of independent indicators of mean in total at most $s/(n-r-1)=O(\log n)$. By the Chernoff bound and a union bound every column has $O(\log n)$ exceptions with probability $1-o(1)$. Also the two reserve rows have disjoint exceptional positions with probability $1-o(1)$, by a union bound costing $O((\log n)^2/n)$.

On these events expose all letters except the inside letters of the reserve rows. Each reserve row has $n-O(\log n)$ free positions. In a column with $t$ exceptions and two free letters, fixing either one leaves at most $t-1$ forbidden choices for the other by the intersection argument in Section 1. The same bound applies to a single free position. There are $O(\log n)$ single positions. Section 3 applies with $\lambda=O(\log n)$, giving a conditional success probability at least $\exp(-O(\log n))$. By (2) the ratio $P/p_0$ is exponentially large.

Finally for $s\le n^{1/3}$ the leading term in Theorem 2 increases by a factor $n/(2(s+1))$ per step with uniform relative error tending to zero. For $n^{1/3}<s\le n/10$ use (2) and the conditional loss from Section 1. This proves the polynomial criterion and excludes $s\ge2$ from the two smallest levels.

## 5. A sharp simultaneous threshold

Suppose $n\ge3$ and any $n-2$ rows are already placed. At each column impose up to $d$ rank-$n$ sparse paving matroids on the same ground set, all having the original rows as bases. Lists may vary by column. Every instance has a completion for $d<n/2$, and this threshold is exact even if the first rows can be rearranged.

Each constraint forbids at most one partner per letter since distinct hyperplanes meet in at most $n-2$ letters and every hyperplane has size at most $n$. The allowed bipartite graph at every column has minimum degree greater than $n/2$. [Bradshaw, Theorem 1.5](https://arxiv.org/pdf/2002.10014#page=3) gives a perfect matching with one edge from each column graph.

For sharpness take $d=\lceil n/2\rceil$. Split each row into two bit classes of sizes $\lfloor n/2\rfloor,\lceil n/2\rceil$. Within each class assign distinct residues modulo $d$. Prescribe column bit parities whose total disagrees with the total bit sum of all letters. At each column divide the transversals of wrong parity by their residue sum modulo $d$. Each of the $d$ families defines the circuit-hyperplanes of a sparse paving matroid by Section 2. Indeed changing one letter while preserving both sums forces that letter to stay fixed. All original rows are bases, and total parity prevents a solution.
