# The first two counts in the Geelen–Humphries paving theorem

Let $B_1,\ldots,B_n$ be disjoint rows of $n$ letters each. On their union take rank-$n$ paving matroids $M_1,\ldots,M_n$, requiring only that $B_i$ be a basis of $M_i$. Permute the rows independently and uniformly among $n$ labelled columns. Let $P$ be the probability that column $i$ is a basis of $M_i$ for every $i$. The count is $(n!)^n P$.

**Theorem.** For all sufficiently large $n$, the two smallest possible values of $P$ are

$$
p_0=n^{-n},\qquad \left(2-\frac1{(n-1)^2}\right)p_0 .
$$

Both are attained. We also characterize the minimum below.

[Geelen and Humphries, Theorem 1.1](https://ir.canterbury.ac.nz/server/api/core/bitstreams/1ef09ac1-abf7-4162-ada8-248f19c238d6/content) prove existence with precisely these hypotheses. Recent related work includes [Harvey's counterexample to Kahn's conjecture](https://arxiv.org/abs/2612.37886) and [Ercan on prescribed placements](https://arxiv.org/abs/2612.11136). The independent column constraints change even the scale of the minimum compared with the single-matroid problem.

## 1. Pinning exceptions

Each $(n-1)$-set spans a unique hyperplane. Consequently distinct hyperplanes of one matroid meet in at most $n-2$ letters. A column fails exactly when contained in a hyperplane of its matroid.

Set $\epsilon=10^{-7}$ and $\delta=10^{-3}$. Call column $i$ large when $M_i$ has a hyperplane $H_i$ missing at most $\epsilon n^2$ letters. It is unique. Write $O_i$ for its complement. There are $q$ large columns and $b=n-q$ others. Choose $d_i\in B_i\cap O_i$ for each large column, possible by the basis condition. Let $D$ consist of these $q$ letters.

Take a maximum matching of large columns to distinct letters in $O_i\setminus D$. Write $m$ for its size. Each unmatched column has at most $m$ choices outside $D$. Select $k=\min(m,\lfloor n/100\rfloor)$ matching edges. At each selected column pin either the matched letter or $d_i$, forbidding the other there. At all other large columns pin $d_i$. These $2^k$ events are disjoint with the prohibitions enforced. Each pin pattern alone has probability at least $n^{-q}$, since the letters and columns are distinct. Each row receives at most $k+1$ pins.

Condition on the pins alone. The unpinned parts of the rows remain independent uniform permutations. Let $t_i$ count letters of $O_i$ not pinned anywhere. It is at most $m+k$ for unmatched columns and at most $\epsilon n^2$ for matched columns.

For a large column its failure probability is at most $3t_i/n^2$. Indeed among the $n-1$ rows without a pin in this column choose one with at most $t_i/(n-1)$ available letters of $O_i$ and expose it last. The preceding $n-1$ letters include the pin. If they have $u$ letters of $O_i$, their span differs from $H_i$, so contains at most $u-1$ further letters of $H_i$. The expectation of $u-1$ is at most $t_i/(n-k-1)$. The last row has at least $n-k-1$ choices. This proves the bound, and summing gives a mean at most

$$
4(\epsilon m+2m/n). \tag{1}
$$

The same individual argument applies whenever one distinct outsider per large column is pinned and at most $k+1$ pins occur in each row, with $k$ replaced by a suitable bound.

## 2. Leaving two rows random

Reserve two rows with at most one pin each, possible since there are at most $n$ pins. No column has both reserved positions pinned. Expose all other rows. With probability $1-o(1)$ uniformly in the pin pattern, the following holds. In each column with both reserved positions free, the forbidden pairs form a bipartite graph of maximum degree at most $\delta n$. With one reserved position free there are at most $\delta n$ forbidden letters.

To prove this, fix a column and fill one of the reserved positions by any available letter, or use its pin if one is present, leaving a free position to test. The span of the resulting $n-1$ letters cannot be $H_i$ at a large column because its pin is present. Every possible offending hyperplane therefore misses at least $\epsilon n^2$ letters. At least $n-3$ entries of the tuple are independent random choices in separate rows. After excluding the other rows and all unavailable letters these random rows still have at least $\epsilon n^2-O(n)$ available misses in total.

Erase $l=\lfloor\delta^2 n/10\rfloor$ random entries uniformly among the independent ones. For any offending tuple, with probability at least $1/2$ the erased rows contain $\Omega(n^2)$ available misses of its span. Indeed the mean has this order and the variance is at most $n$ times the mean by nonpositive covariance of sampling indicators.

Instead expose just the erasure set and the retained entries. There are $O_\delta(1)$ candidate hyperplanes containing those entries and meeting the last row in more than $\delta n$ letters. Their intersections within that row have size at most $l-1$ pairwise, since they already share $n-1-l$ entries. For $a$ candidates Cauchy–Schwarz on the incidence counts gives $a^2\delta^2 n\le an+a(a-1)l$. For each candidate with enough erased misses the probability that all erased entries land inside is $\exp(-\Omega(n))$ by independence. Double the bound to account for erasure and sum over at most $2n^2$ tests. This proves the assertion.

On such exposures the conditional mean of failures in the $b$ other columns is at most $2\delta b$. By (1) and Markov, except with probability at most $1/20$, the corresponding mean for large columns is at most $80(\epsilon m+2m/n)$. The chance of violating a counterpart prohibition already in exposed rows is at most $k/(n-k-1)$. Hence with probability at least $0.9$ all these conditions hold. The counterpart prohibitions still to be tested add at most $k/(n-1)$ to the conditional mean.

We give the avoidance argument explicitly. Split prohibitions into elementary assignments in the two uniform remaining permutations. Link assignments sharing a position or sharing a letter in the same row. For any assignment the sum of neighbor probabilities is less than $1/4$ for large $n$. Each position or letter belongs to at most $\delta n^2$ pair assignments, each of probability at most $(n-1)^{-2}$. For single assignments from columns with a pin in reserve, at most two columns are involved, giving mass at most $\delta n/(n-1)$ per position and $2/(n-1)$ per letter. Counterpart prohibitions add at most one per position or letter. An assignment uses at most four such positions and letters altogether.

Force an assignment by swapping its letters into place. This produces the conditional uniform law and preserves all occurring nonneighbors. Thus conditioning on avoidance of any collection of nonneighbors gives probability at most the unconditional probability $p$ of the assignment, by Bayes' rule. Inductively the conditional probability given avoidance of any collection of other assignments is at most $2p$. Condition first on avoiding its nonneighbors in the collection, then divide by the probability of avoiding the neighbors given that condition, at least $1-\sum 2p_{\rm neighbor}\ge1/2$ by induction. Multiplying the resulting avoidance bounds and using $1-2p\ge e^{-4p}$ gives probability at least $e^{-4\lambda}$ for no violations, where $\lambda$ is their mean.

Consequently

$$
\frac P{p_0}\ge 0.9 n^b 2^k
\exp\left(-4\left[2\delta b+80(\epsilon m+2m/n)+k/(n-1)\right]\right).
$$

This exceeds two for large $n$ if $b\ge1$ or $m\ge2$. Indeed the $b$ factor grows as $(ne^{-8\delta})^b$. For $m\le\lfloor n/100\rfloor$ the net logarithmic gain per matching edge exceeds $0.6$, and above that cutoff it is enough to use $m\le n$ in the losses, leaving a positive linear gain.

## 3. The remaining incidence patterns

Now $b=0$. Success requires an injection assigning to each column $i$ one letter of $O_i$ there. If $m=0$, only letters in $D$ are available as outsiders. Every successful injection uses all of them, each column then has exactly one outsider and is automatically a basis by the intersection bound. Thus each injection contributes exactly $p_0$, disjointly. The minimum occurs precisely here with a unique matching. Equivalently the directed graph with arrows $i\to j$ for $i\ne j$ and $d_j\in O_i$ has no directed cycle.

Let $m=1$. There is a baseline injection and another replacing $d_j$ at column $j$ by some $e\notin D$. If there are at least three injections we can choose three with at most two pins per row. Indeed use any other edge to a letter outside $D$, any nonidentity permutation of $D$ allowed by the incidences, or move the freed $d_j$ to another accepting column in place of its own pin. If none is possible, any injection using $e$ leaves $d_j$ unused and replacing $e$ by $d_j$ gives the baseline, proving there are only two.

For the chosen three injections each pin event has probability between $p_0$ and $p_0 n/(n-1)$ by their construction. All edges outside $D$ share a column or share a letter since the matching number is one. In the shared-letter case at most two outsiders per column remain unpinned, giving conditional loss $O(1/n)$ by Section 1. In the shared-column case that one column costs at most $3\epsilon$ and the others together cost $O(1/n)$. Pairwise overlaps cost at most $p_0 n/((n-1)(n-2))$ since one further placement is required or the events conflict. Thus the union of successful completions exceeds $2p_0$.

With exactly two injections the only extra edge is $e$ at $j$, and no other column accepts $d_j$. All other $d_i$ are pinned to their own columns in both events. Outside column $j$ there is exactly one outsider at each column. If $e\in B_j$ the events are disjoint and contribute $2p_0$. Otherwise $e\in B_h$, $h\ne j$, and the baseline, replacement and intersection probabilities are respectively

$$
p_0,\qquad p_0 n/(n-1),\qquad p_0/(n-1).
$$

The union has mass $2p_0$. Only on the intersection can column $j$ fail, since only then does it have two outsiders. The remaining $n-2$ entries there independently have $n-1$ choices each. Fixing all but one leaves at most one failing choice by the hyperplane intersection bound. This proves the claimed gap.

## 4. Attainment

For each $i$ choose a single $d_i\in B_i$. Forbid all $n$-sets in the complement of $\{d_i\}$ in matroid $i$. This realizes the minimum. For the second value replace the singleton at $j$ by $\{d_j,e\}$ with $e\in B_h$, $h\ne j$. In $M_j$ additionally forbid transversals containing both these letters, using letters in $B_i\setminus\{d_i\}$ for $i\ne j,h$, whose latter letters sum to zero under fixed bijections of those sets with $\mathbb Z/(n-1)$.

These forbidden transversals meet pairwise in at most $n-2$ letters by uniqueness of the missing residue and meet the large hyperplane in $n-2$. Such a family of forbidden sets defines a paving matroid by allowing all $n$-sets contained in none. Every $(n-1)$-set lies in at most one forbidden set and extends outside it. For basis exchange the second basis has a letter escaping any forbidden set containing the retained $(n-1)$ letters. Each required row is a basis. Conditional on the intersection above, the residue sum is uniform, giving the full loss $p_0/(n-1)^2$.
