# How many rows specify an erasure pattern?

Let $1\le s\le k$, and prescribe a nonempty family $H\subseteq\binom{[k]}s$. On $k$ distinguished binary coordinates take a baseline row of zeros allowing no flips and a row of ones allowing $k-s$ flips. All rows allow $s$ visible erasures. These two rows have a common transcript exactly when it erases precisely $s$ positions and replies zero on the remainder. Additional rows may have arbitrary binary values and individual nonnegative integral flip allowances. We require that the sets of erased positions on which every row can agree be exactly $H$. Write $b(H)$ for the minimum number of additional rows.

**Cover theorem.** Write $G=\binom{[k]}s\setminus H$. Then $b(H)$ is the least number of families
$$
 \{E\in\textstyle\binom{[k]}s:|E\cap U|\ge j\},
 \qquad U\subseteq[k],\quad 1\le j\le s,
$$
whose union is $G$. Each family must be contained in $G$.

*Proof.* If the new row is zero on $U$ and one elsewhere, on the transcript erasing $E$ it disagrees $k-|U|-s+|E\cap U|$ times. Giving this row allowance $k-|U|-s+j-1$ excludes exactly the displayed family. For a family contained in $G$, the allowance is nonnegative since there is at least one admissible $E$ outside the family and its disagreement count is nonnegative. Conversely every extra row gives such a threshold, after dropping vacuous exclusions. A threshold at most zero would exclude all of $H$. $\square$

These rows, extended by zeros on the extra coordinates in the shared table construction, still allow every fixed selection of at most $k$ support positions to have a common transcript. Inject those positions into $[k]$ fixing distinguished coordinates and erase the preimage of any edge in $H$. Each additional row has no more disagreements than on the full distinguished set with this edge erased. The original pair, with the second row one on the entire support, still precludes agreement on any $k+1$ support positions. Thus the compression preserves the fixed law and the common transcripts on the distinguished positions used in the adaptive construction.

## Exact graph formula

Take $s=2$. Let $I$ be the isolated vertices of $H$, $V=[k]\setminus I$ and $G_0=G[V]$. Denote the least number of complete subgraphs covering the edges of $G_0$ by $c(G_0)$, zero for an empty edge set. Then
$$
 b(H)=c(G_0)+\mathbf1_{\{I\ne\varnothing\text{ and }G_0\text{ has an isolated vertex}\}}.
$$

Indeed threshold one can only remove pairs incident to vertices of $I$, while threshold two removes a clique of $G$. Thus at least $c(G_0)$ rows are needed. Enlarge each clique in a minimum cover by all of $I$. If every vertex of $V$ lies on a covered edge, this accounts for every missing pair. If $I$ is empty nothing more is needed either. Otherwise some vertex $v\in V$ is isolated in $G_0$. For $u\in I$ the pair $uv$ cannot occur in any clique covering an edge of $G_0$, and the one extra row of threshold one on $I$ suffices.

For $k\ge4$ the largest possible $b(H)$ is exactly $\lfloor k^2/4\rfloor$. For the upper bound use the elementary edge clique partition bound of Erdős, Goodman and Pósa on $G$. To see it directly, remove the endpoints of one edge. Keep them as a clique and for each remaining vertex form one more clique consisting of that vertex and whichever of the two endpoints are its neighbors, dropping singletons. This covers all removed edges. Induction costs at most
$$
 1+(k-2)+\lfloor(k-2)^2/4\rfloor=\lfloor k^2/4\rfloor .
$$
Edgeless graphs need nothing. For equality take $G$ complete bipartite with the sizes differing by at most one. Its complement has no isolated vertex, and every clique of $G$ covers at most one edge.

## Higher uniformity

When every $(s-1)$-subset lies in a member of $H$, the minimum is exactly the number of complete $s$-uniform subhypergraphs needed to cover $G$. Indeed a nonempty exclusion of threshold $j<s$ contains every $s$-set extending some fixed $j$-set. Extend that set first to size $s-1$, then to an edge of $H$, a contradiction. Threshold $s$ gives exactly the clique exclusions.

For every fixed $s\ge2$ and $k\ge2s$ there are examples requiring at least $\lfloor k/s\rfloor^s$ rows. Partition the coordinates into $s$ nearly equal classes and take $G$ to be the transversals. Every $(s-1)$-set extends to a nontransversal, using an extra member of an occupied class when needed. No clique in $G$ has more than $s$ vertices, since among $s+1$ vertices some pair shares a class and can be extended to an $s$-set there. Hence every transversal requires its own exclusion. Together with one row per missing edge, this gives the sharp order $k^s$ for the worst case. For $s=1$ a single row can exclude any prescribed nonempty proper set of singleton erasures.
