# Tolerant Tverberg partitions for unions of intervals

Fix integers $r\ge2$, $s\ge1$, $t\ge0$. Color distinct points with $r$ colors. After any deletion of at most $t$ points every color must survive, and **every** choice of a union of at most $s$ convex sets covering each surviving color must have a point common to all $r$ unions. Let $N_d$ be the least size guaranteeing such a coloring for every point set in $\mathbb R^d$, with infinity allowed. This combines the [union problem of Alon and Smorodinsky](https://arxiv.org/abs/2506.17777) with [Tverberg tolerance](https://arxiv.org/abs/1306.3452).

Write $L_r$ for the shortest length of a word containing every permutation of the alphabet as a subsequence. Then

$$
rt+2r-1+(s-1)(L_r-1)\le N_1\le rt+2r-1+r(r-1)(s-1).
$$

In particular $N_1=2t+2s+1$ for two colors and $N_1=3t+6s-1$ for three. For $s>1$, $(N_1-rt-2r+1)/((s-1)r^2)$ tends to one uniformly in $s,t$ by the classical $L_r\ge(1-o(1))r^2$ of Kleitman and Kwiatkowski, *A lower bound on the length of a sequence containing all permutations as subsequences*, JCTA 21 (1976), 129–136.

## The word test

Read the survivors in increasing order. Suppose all colors occur. Let $m$ be the latest first occurrence and $M$ the earliest last occurrence. The ordinary hulls intersect precisely when $m\le M$, identifying positions with points. In this case the test is that the word strictly after $m$ through $M$ contains every sequence that

* starts with a color different from the one at $m$,
* has distinct adjacent letters, and
* uses each color at most $s-1$ times.

Indeed we can shrink each component of a cover to the hull of the points it covers of its own color, discarding empty components. This removes at most $s-1$ open gaps between consecutive points of that color from its hull. Conversely any such gap selection is allowed. Failure means the selected gaps cover $[m,M]$. Starting at $m$, take a gap containing the current point and jump to its right endpoint until past $M$. Each jump is the first available occurrence of the requested color. Gaps cannot repeat and adjacent colors differ. These greedy matches end too late, so their sequence is missing. Conversely, for a missing sequence perform the greedy jumps until past $M$. Each requested color has an earlier occurrence and a later one while the current point is at most $M$ and has a different color. The corresponding open gaps cover the whole segment, including the last point. This proves the test.

## Two bounds

In any successful coloring each color occurs at least $t+1$ times. Choose the color whose $(t+1)$st occurrence comes last and delete its first $t$ copies. Using original indices on $n$ points gives $m\ge r(t+1)$ and $M\le n-r+1$.

Request $s-1$ successive permutation blocks, each beginning differently from the preceding endpoint color $c$, initially the color at $m$. After any chosen blocks matched greedily, every eligible next permutation must fit by the test. The shortest prefix of the remaining segment realizing all these permutations has length at least $L_r-1$. Indeed prepending $c$ also realizes permutations starting with $c$, since each required tail followed by $c$ was eligible. Choose a permutation whose greedy match ends at the final position of this shortest prefix. Iteration gives $M-m\ge(s-1)(L_r-1)$, proving the lower bound.

For the upper bound repeat $1,\ldots,r$ to the claimed upper length $n$. Every color survives. If $a$ deletions precede $m$, then $m\le r(a+1)$ by counting copies of its color. Similarly $M\ge n+1-r(e+1)$ for $e$ deletions after $M$. To see first that $m\le M$, if $m>M$ the two endpoint colors differ. Count only deletions of the first endpoint color before $m$ and of the second after $M$ in these two inequalities. Their sum is at most $t$, contradicting $m>M$. Now with $b$ deletions strictly between the endpoints,

$$
M-m\ge r(r-1)(s-1)+rb.
$$

Each greedy jump costs at most $r-1$ positions plus $r$ per skipped deleted copy. Formally restore deletions beyond $M$ and continue the periodic word indefinitely. At most $r(s-1)$ jumps then end by $M$, since skipped copies are charged only once. The test applies.

Finally $L_2=3$ and $L_3=7$. For three letters the suffix after the latest first occurrence must realize both orders of the other two letters. Length six would force a prefix $abc$ up to relabeling and a suffix $aba$ or $bab$, missing $bac$. The word $abcabca$ suffices.

## Higher dimensions

For $d\ge1$ even general position admits the lower bound

$$
N_d\ge (d+1)(r-1)+1+rt+
\lfloor(d+1)/2\rfloor(s-1)(L_r-1).
$$

Pair the vertices of a $d$-simplex as far as possible. Put $2r-2+(s-1)(L_r-1)$ interior points on each paired edge, with $rt$ extra on the first. Put $r-1$ labeled copies at any unpaired vertex. In any coloring the first edge can be made bad by at most $t$ deletions, the others are bad already, and the singleton vertex misses a color. A missing color locally permits an empty cover.

For each block choose compact interval covers witnessing failure and pad with empty pieces to length $s$. For each color separately take the convex hull of all pieces in position $j$ across blocks, for each $j$. A common point would have positive barycentric mass on some block. Normalizing its coordinates there to sum to one places it in the corresponding local piece for every color by convexity, a contradiction.

Each piece can be taken as a hull of assigned input points. For any fixed coloring the same assignments still witness failure after sufficiently small perturbation, since otherwise compactness gives a limiting common point. There are finitely many colorings, so one perturbation into general position works for all. Success is monotone under adding points by extending the coloring, which completes the bound.
