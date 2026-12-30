# Local translations and pair colors

Use the matrix $M$ with $s$ columns from [the sparse row lemma](../PrimeShiftCertificates/Rigidity.md). It is stacked from a constant number of partitions into seven-element sets. It has full column rank over both prime fields, more rows than columns, and any $u\le R=\lfloor\delta s\rfloor$ rows meet at least $5u$ columns. In particular a combination of $u$ rows with nonzero coefficients has support at least $3u$ by the columns used just once. Additionally take all distinct rows to intersect in at most two columns. Indeed two rows from independent partitions have probability $O(s^{-3})$ of an intersection of size at least three, and there are $O(s^2)$ pairs. This extra condition holds simultaneously with the earlier high-probability properties.

In a gadget for $q$ there are three separately colored variable fibers $x_{j,t},y_{j,t},z_{j,t}$ for each $j$, with $t\in\mathbb F_q$. Join consecutive points of $x_{j,t},y_{j,t},z_{j,t},x_{j,t+1}$. For row $i$ on $S_i$ give one private row color to its assignments $a$ satisfying $\sum_{j\in S_i}a_j=b_i$, joined to all $x_{j,a_j}$ in that row. The colors encode indices but no field values. Isomorphisms between two such gadgets are exactly translations solving $Mt=b'-b$.

## Extending a partial translation

For $|U|\le R$ let

$$
W_U=\{w:|\operatorname{supp}w|\le R,\quad
\operatorname{supp}(M^\top w)\subseteq U\}.
$$

Each such $w$ has weight at most $|U|/3$, so sums stay within the original weight cap. Thus $W_U$ is linear and $M^\top$ is injective there. Allow translations $t_U$ satisfying

$$
(M^\top w)|_U\cdot t_U=w\cdot(b'-b)\quad(w\in W_U).
$$

These equations are consistent by injectivity. For $U\subseteq U'$ of allowed sizes the larger solution set projects onto the smaller one. Elimination of the extra coordinates retains exactly the combinations indexed by $W_U$, because $W_{U'}$ is linear and the eliminated coordinates must vanish.

Use $k=\lfloor R/7\rfloor$ pairs of pebbles. Match the hub, roots and slots according to any prescribed root bijection and any slot choices respecting positions. Pair the gadgets accordingly. Maintain translations on the union of supports of pebbled vertices inside each gadget, using a singleton support for a variable point. After removing one pebble, extend separately for each potential next color fiber in each gadget. A row translation carries its assignment fiber bijectively onto the corresponding target fiber by the equation for the row itself. Together these choices define one bijection before the next point is selected. They preserve all pebbled equalities, colors and edges. Every new position retains the invariant, proving the game assertion even with matched roots individually colored.

## The information in two points

For two distinct rows $i,j$, the space $W_{S_i\cup S_j}$ is spanned by their coordinate vectors. Subtract their entries from a putative combination. If $u$ nonzero rows remain, every column outside $S_i\cup S_j$ in them must occur at least twice. One remaining row has at least three outside columns. Two remaining rows would have to share at least three. Both cases are impossible. For $u\ge3$ the union of the $u+2$ rows has size at most $14+7u/2<5(u+2)$, also impossible. Here $u+2\le R$ since the original weight is at most $14/3$ and $s$ is large. A row and a singleton reduce to this case using another row containing the singleton, with the other row coefficient necessarily zero when its support does not fit. Two singleton supports allow no nonzero row combination.

Consequently for two points in specified fibers of one gadget all pair predicates invariant under the game depend only on their coordinate differences on the overlap. Indeed two prescribed point images with matching differences specify a consistent translation on the union, and the only required equations there are the row sums already satisfied. Inside one row the full difference vector is used. For points in different gadgets there is no overlap requirement. Skeleton vertices have empty support. These statements compare corresponding fiber pairs across the graphs and within either graph. They apply to every counting-logic pair predicate with at most $k$ variables by the bijective game characterization, or directly by induction on formulas using the available extension bijection for each counting quantifier.
