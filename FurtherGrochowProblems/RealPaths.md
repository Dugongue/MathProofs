# A superlinear lower bound for unrestricted directed path extensions of tours

For the traveling salesman part of [Grochow, Question 5.3](https://arxiv.org/pdf/1510.08417#page=10), use the directed conventions of [the precision bounds](GraphPolytopes.md). A word lists the internal vertices of a simple directed path from $s$ to $t$ on a complete digraph with $m$ internal vertices.

**Theorem.** Any real affine map $F$ taking the entire path polytope onto the directed traveling salesman polytope of order $n$ requires
$$
m=\Omega(n^{3/2}).
$$
There is no precision assumption on coefficients or images. This leaves open polynomial size of higher order.

We write $F(w)$ for a path image. All such matrices are convex combinations of permutations with one cycle. For a target $n$-cycle $\pi$ put
$$
d_\pi(Y)=n-\sum_i Y_{i,\pi(i)}.
$$
On a path image this is the expected number of changed rows in any decomposition into tours. In particular each row deficit $1-Y_{i,\pi(i)}$ is at most $d_\pi(Y)/3$, since every other tour differs in at least three rows.

## 1. A budget on deletion costs

On distinct symbols let
$$
D(u,v,w)=F(uvw)-F(uw),\qquad
t(u,v,w)=\tfrac12\sum_{i,j}|D(u,v,w)_{ij}|.
$$
These are internal symbols only. The difference is unchanged if the same prefix and suffix are added to both words, since it comes from replacing two arcs by one. For a triple $e$, write $t_i(e)$ for the half absolute sum in row $i$ of its difference, and similarly for columns.

There are nonnegative weights $a_u$ with
$$
\sum_u a_u\le 3n,\qquad t(u,v,w)\le a_u+a_v+a_w .
\tag{1}
$$
Indeed on any collection of symbol-disjoint triples the sum of $t_i$ is at most one. Concatenating and independently deleting middle symbols puts a whole translated subset sum in the row simplex. In each coordinate the base value pays for all negative changes there, so their total absolute mass is at most one. The row sums of the differences vanish. The same holds for columns. Thus the sum of $t$ on disjoint triples is at most $n$. Greedily choose a heaviest remaining triple, put its weight on all three symbols and discard triples touching it. The chosen triples are disjoint and every discarded weight is covered. This proves (1).

## 2. Significant changes on a random tour

Fix $\eta=1/100$ and $\theta=\eta/16$. For an $n$-cycle $\pi$ call a triple significant if $t>0$ and at least three distinct entries $D_{i,\pi(i)}$ are at least $\theta t$. Let $H(\pi)$ be the largest sum of $t$ on a symbol-disjoint family of significant triples. In the rest of the proof one may suppose $m\le n^{3/2}$.

For a uniform tour $\pi$, except on a set of probability $o(1)$, the following holds **simultaneously for all triples**. Among the positive entries $D_{i,\pi(i)}$ those smaller than $\theta t$ have sum at most $\eta t$. To see this for one triple with $t>0$, divide the indicated small positive entries of the full matrix by $t$, putting all other entries to zero. The resulting array has sum at most one. If the entries on $\pi$ have sum greater than $\eta$, the sum of products over ordered lists of eight distinct selected arcs on $\pi$ exceeds $(\eta/2)^8$. Indeed each successive choice loses at most $7\theta$ of available mass. But the expectation of this product sum is at most
$$
\frac{1}{(n-1)(n-2)\cdots(n-8)}
$$
because eight prescribed distinct arcs have at most this probability of lying on the tour, by contraction. A union bound over at most $m^3\le n^{9/2}$ triples suffices.

We next claim that for any $0<\alpha\le1$,
$$
\mathbb E H(\pi)\le m\alpha+C n^{3/4}\alpha^{-1/2}
$$
with absolute $C$. We give details of the weighted count. For each dyadic threshold $h=2^j\alpha$, $j\ge0$, consider triples of weight in $[h,2h)$. In each row choose a maximal disjoint family of triples with row weight at least $\theta h$, and similarly in each column. For a symbol $u$ let $I(u)$ be the set of indices for which it was chosen in the row or column family. Then
$$
\sum_u |I(u)|\le 6n/(\theta h)
$$
by the simplex bound. Each significant triple at this scale has three distinct arcs of $\pi$ with both endpoint labels in the union of its three sets $I$, by maximality and the vanishing row and column sums.

For $h\le1$ set $L=n^{1/4}h^{1/2}$. In a disjoint family at most $6n/(\theta h L)$ triples involve a symbol with $|I|>L$. For the others assign each endpoint of the three arcs to one of the symbols carrying it. The three resulting undirected edges on at most three symbols contain a cycle, possibly a loop or a pair of parallel edges. For $r=1,2,3$, any ordered list of $r$ distinct symbols of set sizes at most $L$ can witness such a cycle with probability at most
$$
\frac{2^r\prod_{j=1}^r |I(u_j)|^2}{(n-1)\cdots(n-r)}.
$$
There are at most the numerator many choices of orientations and endpoints, and the prescribed arcs must be distinct. No list can serve two symbol-disjoint triples. Summing and using $\sum_{|I|\le L}|I|^2\le 6Ln/(\theta h)$ bounds the expected maximum number in the scale by
$$
O\left(n/(h L)+\sum_{r=1}^3(L/h)^r\right)=O(n^{3/4}h^{-3/2}).
$$

For $1<h\le 1/\theta$ use the same estimate with threshold $1$ in the choice of the sets and in $L$, giving $O(n^{3/4})$. Higher scales contain no significant triples as every entry of a difference is at most one. Multiplying by $2h$ and summing the geometric series, including at most $m\alpha$ for triples below the first threshold, gives
$$
\mathbb E H(\pi)\le m\alpha+C n^{3/4}\alpha^{-1/2}.
\tag{2}
$$

## 3. Controlling successive deletions

Suppose $\pi$ satisfies the simultaneous small-entry bound. Choose a word mapping to its permutation matrix, possible by extremality. Keep its first and last symbols for now. A gap between two retained symbols has a cost defined by deleting **just** the original symbols in that gap from the original word and applying $d_\pi$ to the result. Adjacent original symbols have cost zero. For several gaps the costs add, since the changed sets of original arcs are disjoint even for gaps sharing an endpoint. The sum is precisely the deficit of the shortened word.

Consider two consecutive gaps with retained endpoints $u,v,w$. Write $a$ for the sum of their costs and $b$ for the cost of their union after removing $v$. Delete these gaps in isolation from the original word, getting matrices $Y$ before removing $v$ and $Z$ after. Then $Y-Z=D(u,v,w)$ and
$$
t\le a+b,\qquad b-a=\sum_i D_{i,\pi(i)} .
$$
The first inequality is the triangle inequality through the permutation matrix, since half the entrywise distance to it is exactly the deficit. Also $D_{i,\pi(i)}\le 1-Z_{i,\pi(i)}\le b/3$. Thus on a nonsignificant triple
$$
b-a\le 2b/3+\eta(a+b),\qquad b\le4a.
$$
For a significant triple $b\le a+t$. The use of isolated gaps ensures that other deletions cannot supply extra deficit to this estimate.

In a round delete alternating interior symbols, choosing either parity. Each gap is used at most once and the triples of deleted symbols with their two neighbors split into two symbol-disjoint families by alternating along the deletion list. Thus a total deficit $d$ becomes at most $4d+2H(\pi)$. After any fixed $k$ rounds the deficit is at most $2(4^k-1)H(\pi)/3$. At each round choose the parity leaving at most half the interior weight in (1). The remaining interior has total weight at most $3n/2^k$.

We can now shorten the word to $O(\log(m+2))$ symbols at additional deficit at most $12n/2^k$. Keep the two outer symbols fixed and take the remaining interior as an active interval. While it has at least three symbols, keep its endpoints permanently, and delete one parity of its interior, retaining at most half the interior weight. Continue on that retained interior. The active length at least halves up to rounding and the active weight at least halves. In one round the increase is at most the sum of $t$ on the deletion triples. By (1) this is at most twice the current active weight, since each active symbol occurs at most twice. Summing proves the estimate. If an interval has fewer than three symbols simply keep it. Words originally of length at most two already meet the conclusion.

## 4. Counting approximate lifts

Fix $k$ so large that $12/2^k<1/32$, then choose an absolute $\delta>0$ so small that $2(4^k-1)\delta/3<1/32$. Suppose $m\le c n^{3/2}$ for a sufficiently small positive constant $c$. In (2) take $\alpha=B/\sqrt n$ for a sufficiently large **constant** $B$. Then
$$
\mathbb E H(\pi)\le (c B+C/\sqrt B)n .
$$
Choose $B$ and then $c\le1$ to make this below $\delta n/4$. For all sufficiently large $n$, at least half the tours satisfy the simultaneous bound and have $H(\pi)\le\delta n$. Each of these has a word of length $O(\log n)$ whose image has deficit at most $n/16$.

A fixed doubly stochastic matrix of deficit at most $n/16$ relative to $\pi$ determines $\pi(i)$ by the largest entry of row $i$ in all but at most $n/8$ rows. Indeed each exception has deficit at least one half. Fixing a deterministic tie rule, that matrix can therefore serve at most $2^n n^{n/8}$ permutations by choosing the exceptional rows and their values. There are at most $(m+1)^{O(\log n)}$ short words. Multiplying these two bounds gives $o((n-1)!)$, contradicting coverage of half the tours. This proves the theorem.
