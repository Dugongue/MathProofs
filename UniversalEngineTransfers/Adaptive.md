# Sharp small witnesses for adaptive decisions with many possible answers

A world $x$ supplies one bit for each of $m$ questions. It admits a set $A_x$ of valid answers from a common nonempty universe. The answer universe may be infinite. A deterministic strategy asks up to $b$ questions adaptively and gives one answer at each leaf. It succeeds on a set of worlds if its answer belongs to $A_x$ for every world in the set. A path counts even when no world follows it.

Assume the following Helly property with $h\ge2$. Whenever a family of worlds has no common valid answer, at most $h$ of its members already have none. This includes infinite families. For example, closed convex subsets of a fixed compact convex subset of $\mathbb R^{h-1}$ qualify by compactness and Helly's theorem.

Let $W_h(m,b)$ be the largest possible minimum size of a set of worlds witnessing failure at depth $b$, over all failing systems satisfying this property. We allow arbitrary answer sets in taking this maximum.

**Theorem.** For each fixed $b\ge1$ there is a constant $\gamma_b$ independent of $h$ such that

$$
W_h(m,b)=(\gamma_b+o(1))h\binom mb,\qquad
\gamma_1=1,\quad \gamma_2=2,\quad \gamma_3=41/9.
$$

The error after division by $h\binom mb$ is uniform in $h$. We give a finite extremal problem on colored subsets whose decreasing densities converge to $\gamma_b$ for every $b$. It also supplies finite upper bounds. In particular, this replaces a count of ordered paths by a count of sets with a bounded number of sign patterns. At depth three the leading constant drops from six to $41/9$.

The lower bounds use finite but potentially large answer universes. We make no assertion that the same constants hold for a fixed number of answers or for convex sets.

## From answers to subsets of questions

A conflict is a collection of at most $h$ worlds without a common answer. Record for each question whether all members give zero, all give one, or both values occur. There are at most $3^m$ such records. A tree can be labeled successfully if and only if every conflict is split by its questions, since exactly the unsplit conflicts fit inside a leaf. This reduces arbitrary answer geometry to a finite problem even for infinitely many worlds.

Take an inclusion-minimal family of records that cannot be split by a single depth-$b$ tree. Select one representing conflict per record. Their union still witnesses failure, so it suffices to bound the number of records in this family. We assume $1\le b\le m$. We may use full-depth trees with no repeated question along a path, removing repeats and padding short paths.

For each question subset $J$ of size at most $b$, let $L(J)$ consist of bit assignments on $J$ at which the records still unsplit along that path cannot all be split with the remaining $b-|J|$ questions. The remaining menu excludes $J$. A record survives exactly if it is unanimous with the prescribed bit at every queried question. Thus

* $L(\varnothing)$ contains the empty assignment.
* For each $u\in L(J)$ with $|J|<b$ and each new question $i$, at least one of the two extensions of $u$ lies in $L(J\cup\{i\})$.

Call any family of sets with these two properties admissible. Call a terminal assignment **forced** if some ordering of its $b$ questions reaches it from the empty assignment with exactly one admissible extension at every step, for the next question in that order. Here admissible extension means membership in the specified $L$.

Every record of the minimal family has its own forced terminal assignment. Indeed delete that record and take a tree splitting all the others. The deleted record must survive along one path, since otherwise the tree splits the entire family. At each node along this path the other child is solvable using its subtree. Starting at the root the extension rule therefore forces this path. No other record survives its terminal assignment, proving distinctness.

Write $F(m,b)$ for the maximum total number of forced terminal assignments over admissible families on $m$ questions. We have proved

$$
W_h(m,b)\le h F(m,b).
$$

Each ordering gives at most one forced assignment, and at least one assignment per terminal set can be forced by using only zeros. In particular

$$
1\le F(m,b)/\binom mb\le\min(b!,2^b).
$$

Restriction to a subset of the questions preserves admissibility and the forced status of every terminal assignment within that subset. Averaging over restrictions shows that the displayed ratio decreases weakly with $m$. Denote its limit by $\gamma_b$.

## Returning from subsets to worlds

Fix $k\ge b$ and an optimal admissible family on $k$ colors. Use $k$ groups of ordinary questions of sizes as equal as possible, together with $b$ extra reserve questions of each color, for a total of $m$ questions. For every set $J$ of exactly $b$ distinct questions, include all records unanimous exactly on $J$ whose bits are constant within each color and give a member of $L(C)$ on the set $C$ of colors appearing. Every full tree leaves some record unsplit. Answer each new color by an admissible extension and repeat the color's bit whenever seen again. The terminal transcript itself gives a surviving record.

Now take $b$ ordinary questions of distinct colors with a forced assignment on their colors. Its record is indispensable. Ask these questions in a forcing order until the first deviation. After a deviation fill the remaining depth with fresh reserve questions using only colors already asked. No record can then survive, because any surviving record would have its unanimous set equal to the full path set, and its assignment on the colors seen at the deviation would have to be admissible. This is impossible, since no new color was used afterward. On the path with no deviation only the selected record survives.

To realize the records as actual conflicts, use a disjoint block of $h$ worlds for each. On unanimous questions give them the required common bit. On other questions give both bits within the block. An answer chooses one excluded world in each block. A world accepts the answer if it was not excluded. Thus a family of worlds has no common answer exactly when it contains an entire block. In particular the Helly property holds and every failure witness contains all $h$ worlds of each indispensable record.

There are at least $F(k,b)\lfloor(m-bk)/k\rfloor^b$ indispensable records for $m$ sufficiently large. Divide the resulting lower bound by $h\binom mb$, let $m$ tend to infinity, then let $k$ tend to infinity. The factors $b!\binom kb/k^b$ tend to one. This proves the asserted limit for all fixed depths.

## Computing the first three constants

Depth one is immediate. For depth two choose zero on each singleton and both $01,10$ on each pair. Each order forces a different terminal, giving two.

For depth three we can reduce to singleton bit zero throughout, after interchanging bit names and discarding one choice at any singleton with two choices. No previously forced path uses a discarded singleton. On a pair keep only $00$ if present, otherwise keep just $01,10$, which are required to extend both singleton zeros. This retains all previously forced paths, since their pair assignment had to be the unique extension of its first bit. The covering requirements at higher levels only weaken. Call pairs of the second kind edges of a graph.

For a triple with $j$ edges the maximum number of forced terminals is respectively

$$
f(0)=3,\qquad f(1)=3,\qquad f(2)=5,\qquad f(3)=4.
$$

Here are the details. Each allowed pair assignment is reachable by a forcing order. It requires at least one of its two extensions, and it can force at most one. View the two possible extensions as the endpoints of an edge on the cube of triple assignments. The chosen terminals must cover all these cube edges. A chosen vertex is forced precisely when it has an unchosen neighbor across a required edge.

* With no graph edges there are three pair assignments. Choose $001,010,100$.
* With just the edge $23$, four pair assignments are available. To obtain four forced vertices all four cube edges would need distinct private chosen endpoints. But the edge extending the zeros on $12$ has endpoints $000,001$, shared respectively with the edge extending zeros on $13$ and the edge extending $01$ on $23$. Either choice precludes four. The set $000,101,110$ gives three.
* With just $12$ a nonedge there are five pair assignments. Choose $000,011,100,101,010$. Each of the five required edges has exactly one chosen endpoint and they are different.
* With all three graph edges the required cube edges form the six-cycle on words of weights one and two. With five or six selected cycle vertices at most two have an unselected neighbor. Four are attained by omitting two opposite cycle vertices. Isolated cube vertices cannot be forced.

Triple choices are independent once the graph is fixed. It remains to maximize the average of $f$.

## The graph extremum

Give a triple score $f(j)-3$, so the scores are $0,0,2,1$. A maximum is attained on a complete multipartite graph. To prove this, for any nonadjacent $u,v$ compare replacing $u$ by a twin of $v$ and the reverse replacement. On triples containing exactly one of the two vertices, the average total score of the replacements equals the old total. On a triple containing both, the score stays fixed if their adjacencies to the third vertex agree, and otherwise increases on average from zero to one. Thus in any maximizer nonadjacent vertices have identical neighborhoods. This gives the partition.

Let the part proportions be $y_i$. Sampling three vertices independently, the expected excess score is

$$
2\cdot 3\sum_i y_i^2(1-y_i)+1-3\sum_i y_i^2+2\sum_i y_i^3
=1+3\sum_i y_i^2-4\sum_i y_i^3 .
$$

Sampling without replacement changes this by $O(1/m)$ uniformly. At fixed sum $a+b$ the variable part for a pair of proportions is $(12(a+b)-6)ab$. Choose a maximizer with as few positive proportions as possible. Any two positive parts must sum to more than $1/2$, since otherwise merging does no harm. They must also be equal since then equalization is optimal. Hence there are at most three parts. Comparing one, two and three equal parts gives maximum $14/9$ at three. Balanced tripartite graphs approach this bound, proving $\gamma_3=3+14/9=41/9$.

## Using the bound in both directions

For fixed $m,b$ and a known Helly bound, success on every set of at most $hF(m,b)$ worlds implies a single successful tree on all worlds. To construct it, at a partial transcript keep the surviving conflict records. At depth $b$ accept exactly when none survive. Earlier, accept if some unused question has both extensions accepting. Backtracking gives the questions and each resulting leaf has a common answer by the Helly property. This requires access to the records and a means of choosing common answers. With a finite explicit input one can simply inspect each leaf. For other presentations those operations have their own cost.

More generally any conversion preserving which signed partial transcripts fit an entire conflict preserves the full recursion and therefore the optimal depth. This observation also works with unequal nonnegative question prices by tracking remaining budget. It does not require a bijection of the original answer sets. The asymptotic constants above are for unit prices only.
