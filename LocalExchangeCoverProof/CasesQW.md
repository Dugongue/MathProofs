# A proof of the short-witness rewrites from four-local delta exchange

**Theorem.** Let $f$ be a two-coloring of an $n$-cube. In each color, assume ordinary delta exchange whenever the same-color endpoints differ on at most four coordinates. Then every even-neighbor component of each color satisfies even delta exchange. Any two vertices of such a component at Hamming distance two can be joined by even-neighbor moves in a face of dimension at most three. Four is the least sufficient distance cutoff for either conclusion. The theorem about full delta-matroid fibers follows because the exchange axiom applies to all pairs in those fibers. [Definitions and cover theorem](https://arxiv.org/pdf/1602.03124#page=5)

## Short witnesses

Give the starting color sign $+$. Say that an ordinary cube edge is cut when its endpoints have different colors. Inside a single color, an even-neighbor move is a length-two cut path between its endpoints. Thus an even-neighbor path lifts to a cut path in the ordinary cube, and a cut path between same-color vertices of the same parity gives an even-neighbor path by taking every second vertex.

A short witness connects two vertices of the starting color at Hamming distance two by a cut path inside a face of dimension at most three. Write a word of coordinate names for the flips along the cut path. If the two differing coordinates are $i,j$, a short witness exists exactly when there is an alternating path with a word of one of these two forms.

- A direct word $ij$ or $ji$.
- A detour word $kijk$ or $kjik$, with $k$ distinct from $i,j$.

One direction follows by reading these paths. For the other, the two-dimensional face on $i,j$ contains the endpoints and two intermediate vertices. If either intermediate vertex has the opposite color, it gives a direct word. Otherwise the whole face has the starting color. In any three-dimensional witnessing face, each of the four vertices of the base face then has cut degree at most one, because only a flip in the third coordinate $k$ can leave it. A simple cut path must take $k$ first and last, and all internal vertices are in the translated square. A simple path between opposite corners of a square has length two, giving one of the detour words.

## Two local rewrites

Consider a pair of successive short witnesses, from $x$ to $u$ to $y$. Let $A$ and $B$ be the two coordinates changed by the respective steps, and let $W$ be the union of the coordinates mentioned in their words. All vertices of both words lie in the face on $W$ through $x$. The following implications take place entirely inside that face.

1. If $A=B$, then $x=y$.
2. If $A,B$ have one axis in common, there is a short witness from $x$ to $y$ on their two differing coordinates.
3. If $A,B$ are disjoint, fix any $i\in A\cup B$. There is another $j\in A\cup B$ such that both $x$ to $x^{\{i,j\}}$ and $x^{\{i,j\}}$ to $y$ have short witnesses.

The first implication is cancellation. The next section certifies the other two using four-local ordinary exchange in both colors.

## Symbolic case certificate

Translate the start to vertex $0$, encode vertices by bit masks, and name the axes by order of their first appearance in the two words. The first word is then $01$ or $0120$, and the second is a direct or detour word formed from axes numbered 0 through 5. Keep only canonical renamings and cases with two or four differing axes at the end. In the four-axis case, mark each of its four axes in turn as the prescribed $i$. There are at most six axes because each word uses at most three axes. This enumeration is over word patterns and marked axes.

For a vertex $v$, write $p_v$ for the proposition that $v$ has the starting color. The premises are units forcing the two words to alternate in color, beginning with $p_0$. The clauses for exchange in the starting color, for $x,y$ at Hamming distance three or four and $i$ a differing axis, have the following form, where $D$ is the set of differing coordinates.

\[
\neg p_x\ \lor\ \neg p_y\ \lor\ p_{x^{\{i\}}}\ \lor\
\bigvee_{j\in D\setminus\{i\}}p_{x^{\{i,j\}}}.
\]

Negate all literals in this clause to get the exchange condition for the opposite color. At distance one or two a move directly to $y$ always supplies the required exchange. For each candidate conclusion word, add a clause saying at least one of its required colors is absent. In the four-axis case the candidate consists of a pair of words with the same intermediate vertex $x^{\{i,j\}}$. For each $j$ and every ordered pair of words, add a clause saying that at least one required color from their union is absent. An inconsistent union can be discarded because its negation holds on every coloring. This is precisely the negation of the corresponding rewrite.

The attached checker generates these clauses and refutes the resulting conjunctions by unit propagation. The following counts include all shape cases after renaming.

| Free axes | Rewrite when the two steps overlap | Rewrite when the steps are disjoint | Cases needing extra clauses |
|---:|---:|---:|---:|
| 3 | 16 | 0 | 0 |
| 4 | 20 | 36 | 0 |
| 5 | 4 | 28 | 6 |
| 6 | 0 | 4 | 2 |
| Total | 40 | 68 | 8 |

For the 100 other cases, repeated unit propagation derives a contradiction directly. Here are the eight additional proof rows. A signed integer $t$ represents $p_{t-1}$ for $t>0$ and $\neg p_{-t-1}$ for $t<0$. Each tuple is a disjunction. The checker verifies each tuple in its listed order by forcing all of its literals false and propagating to a contradiction. It then adds the tuple as a proven clause. The final round of propagation derives a contradiction in each row.

| First word | Second word | Prescribed axis | Additional clauses in order |
|---|---|---:|---|
| $01$ | $2342$ | 3 | $(12)$ |
| $01$ | $2342$ | 4 | $(30,-26),(-26),(-25)$ |
| $0120$ | $0340$ | 3 | $(-14,-29),(-29),(13)$ |
| $0120$ | $0340$ | 4 | $(28),(19,21,-18),(21,-18),(-20)$ |
| $0120$ | $34$ | 3 | $(-3)$ |
| $0120$ | $34$ | 4 | $(5,-19),(-3)$ |
| $0120$ | $3453$ | 4 | $(23,-19,-3),(5,-23),(-3),(-23)$ |
| $0120$ | $3453$ | 5 | $(23,-49,-3,-37),(-36,-33,-3),(-33,-3),(-3),(-39)$ |

The checker needs only the Python standard library for verification. From the directory containing both files, run `python CasesQW.py`. Successful verification reports 108 patterns and 23 additional clauses. [Certificate checker](CaseCertificate.md)

## Global exchange

In a fixed component, join any two vertices $x,y$ by a shortest walk in which each step has a short witness. Such a walk exists because every even-neighbor move has a direct witness. Adjacent step pairs cannot overlap, since the first two rewrites would shorten the walk. If one coordinate appears in several steps, choose two consecutive appearances and move the later one left using the disjoint rewrite. Each move preserves the length, hence again gives a shortest walk. Just before the two appearances meet, adjacent steps overlap, a contradiction. The changed coordinates therefore appear exactly once and are precisely the coordinates on which $x,y$ differ.

Fix any differing coordinate $i$. Moving its occurrence to the first step produces a first intermediate vertex $x^{\{i,j\}}$ for a second differing coordinate $j$. That vertex lies in the original component because all short witnesses lift to even-neighbor paths. This is even exchange. If $x,y$ differ in two coordinates, their shortest walk has one step, proving the three-dimensional bridge assertion.

For a full delta-matroid fiber, each of its even-neighbor components can serve as its own cover. The component contains every reachable tuple and includes no tuple outside the fiber, so the additional local condition on cover tuples is vacuous. The stronger hypothesis with exchange only through distance four suffices for the component assertions. For example, $\{0^n,1^n\}$ when $n\ge 5$ satisfies this local hypothesis and fails ordinary exchange on its antipodes. Its complement satisfies full exchange because any second flip after reaching either omitted tuple returns to the complement.

## Sharpness

In four coordinates let $M=\{0,6,15\}$, in integer bit-mask notation. Its only distinct feasible pairs at distance at most three are $0,6$ and $6,15$, both at distance two. Thus $M$ satisfies ordinary exchange through distance three. Its complement satisfies full exchange. An even tuple in the complement has every odd neighbor in the complement. From an odd tuple, a first flip landing in $M$ can be followed by any second differing flip to reach another odd tuple. In that situation the target differs in at least two coordinates because the first flip leaves the complement.

The three tuples of $M$ form a single even-neighbor component along $0,6,15$. For the pair $0,15$, even exchange in the least significant coordinate fails. The sole feasible two-flip step from $0$ is to $6$, which does not flip that coordinate.

In the complement, $1,2,7,11$ is an even-neighbor path, with opposite-color intermediates $0,6,15$, respectively. The endpoints $1,11$ differ in the coordinates of weights $2,8$ and their square $\{1,3,9,11\}$ lies wholly in the complement. The remaining axes have weights $1,4$. The first cannot provide the needed cut edge at $11$, since $11\mathbin{\mathrm{xor}}1=10$ stays in the complement. The second cannot provide the needed cut edge at $1$, since $1\mathbin{\mathrm{xor}}4=5$ stays in the complement. Hence there is no three-dimensional short witness for that pair.
