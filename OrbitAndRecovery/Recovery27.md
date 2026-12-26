# Rank-sensitive recovery under degenerate errors

Let $A$ be a symmetric zero-diagonal matrix on $n$ vertices over a fixed ordered alphabet of field elements of $\mathbb F_q$. A hidden representation is $A=L+F$ off the diagonal, with $L$ symmetric of rank at most $r$ and the off-diagonal support of $F$ a $d$-degenerate graph. The diagonal of $L$ is arbitrary. Every induced subgraph on $m$ vertices thus has at most $dm$ error edges, even though individual rows may have arbitrarily many errors.

**Theorem 1.** Given $A$ and $r\ge1$ alone, one can deterministically and equivariantly obtain a symmetric matrix $M$ such that for every representation there is a set $Z$ of $O(r(d+1))$ vertices with $M=L$ on the full principal submatrix outside $Z$. The same output works for every representation with its own exceptional set. In particular $M$ has rank $O(r(d+1))$. With $t=4d+1$ the cost is
$$
 2^{O(rt(r\log q+\log(t+1)))} n^{O(1)}.
$$
One may instead give $d$ alone with the same bounds. Equivariance means that relabeling the input simply relabels the output.

The $q^r$ distinct possible rows of the low-rank part would incur an exponential deletion budget if treated as unrelated flip types. We use a linear span, extending the synchronized peeling of [C, Section 10] and the reverse-order sampling idea for hidden flips. Compare [C, Corollary 16.4] for low rank with bounded errors in every row and column. The recovery proof here is self-contained.

## An invariant approximation lemma

**Lemma 2.** Among $m$ field rows of length $m$ call a row a center if it has at least $\alpha m$ rows within Hamming distance $2t$, where $0<\alpha\le1$. In polynomial time one can form an invariant family of at most $(q/\alpha)^{O(t)}$ vectors covering every center within $40t$.

*Proof.* For each column count ordered row pairs at distance at most $24t$ disagreeing there. Let $S$ consist of columns of count at least $\alpha^2m^2/2$. Thus $|S|\le48t/\alpha^2$. Centers at distance at most $20t$ differ at most $8t$ times outside $S$. Indeed choose independently a uniform row within $2t$ of each. Their distance is at most $24t$. On a differing column outside $S$ the probability they disagree is at most half, by the count. Thus at least one of the two rows differs from its center there with probability at least half. Their total expected distance from their centers is at most $4t$.

Group centers by exact restriction to $S$. Within each group join those at distance at most $10t$. Each component has diameter at most $8t$, by induction along a path from a fixed member. A new step brings the distance to at most $18t$, so the preceding estimate reduces it to $8t$. Take the coordinatewise most frequent symbol in each component with fixed field tie breaking. Every disagreement with a given member costs at least half the component size in total distance from it. Thus this vector is within $16t$ of every member.

For the count only take a maximal set of centers at mutual distances greater than $4t$. Their $2t$ neighborhoods are disjoint, giving at most $1/\alpha$ centers. Every occurring restriction lies within $4t$ of one of their restrictions. Each such ball has size at most $(q/\alpha)^{O(t)}$ by summing $\binom{|S|}{j}(q-1)^j$ through $4t$ and using the binomial bound. Each restriction gives at most $1/\alpha$ components by the same disjointness argument. Only occurring restrictions are needed. $\square$

## The search

First use guesses $r,d$ and put $B=41rt$, $\alpha=1/(4q^r)$. The active set $W$ starts full. A branch may insert at most $r$ vectors, each defined on its insertion domain and restricted as needed later, and discard at most $B$ individual vertices. Succeed when $W$ is empty.

1. If any current row on $W$ lies within $t$ of the span of the inserted vectors on $W$, peel all such rows simultaneously. Record for each every approximating combination within $t$ on this domain.
2. Otherwise branch over inserting any member of Lemma 2 for the current square submatrix or discarding any one heavy column and its corresponding row, subject to the budgets. Fail when no choice is available.

For each active row and each coefficient tuple count its discrepancy set against the corresponding combination if its size is at most $B+t$. A column is heavy if it belongs to at least $|W|/(4B)$ counted occurrences. There are at most $4Bq^r(B+t)$ heavy columns.

A successful branch predicts zero at any pair touching a discarded vertex. On all other pairs, including the diagonal, read the predictions from the earlier peeled endpoint at the other, using both endpoints for ties. Use the common value if unanimous and zero otherwise. Take $M$ entrywise by plurality over successful leaves with fixed field tie breaking. Every step commutes with relabeling.

## Existence

Track linearly independent full rows of $L$ whose restrictions agree with the inserted vectors on the active domain outside a common set $E$. Start empty. Each insertion will charge at most $41t$ new columns to $E$, and discards will only remove members of $E$.

At a branching step at least half the $m=|W|$ vertices have induced error degree at most $4d$, hence row error weight at most $t$ including the diagonal. If at least $m/4$ of these light vertices have full ideal rows outside the tracked span, some one such row occurs at least $\alpha m$ times among them. These observed rows are mutual $2t$ neighbors. Insert a family member within $40t$ of one, charging its at most $41t$ differences from that ideal to $E$. Full independence ensures the insertion budget.

Otherwise at least $m/4$ light rows have ideals in the tracked span. Use their corresponding coefficient tuples. Each observed discrepancy set has size at most $t+|E|\le t+B$ and must hit $E$, since otherwise the row would peel. Thus some member of $E$ is heavy. Discard it. The total number of charged columns is at most $B$ and discarded vertices never return. Peeling simply restricts the invariant. This proves success at the promised bounds.

## Soundness for all successful branches

Write $r_0,d_0$ for the true bounds, possibly exceeding the guesses. Put $b=2d_0+1$ and $D=t+4b+1$. Fix a successful branch. Extend all inserted vectors by zeros outside their domains. Let $U$ be their span together with the full rows of $L$, of dimension at most $r+r_0$.

There exists a sample $S$ of at most $D(r+r_0)$ columns valid on every active set $W$ of the branch. Whenever $u\in U$ is nonzero anywhere in $W\setminus S$, it is nonzero at least $D$ times in $W\cap S$. Indeed process vertices in reverse disappearance order with arbitrary tie breaking, so each domain is a prefix. Maintain $D$ independent lists of coordinate functionals on $U$. Insert each functional into the first list whose span does not contain it, placing that vertex in $S$. Any skipped functional lies in the span of each list already. If it is nonzero on $u$, each list has a distinct witness.

Call a vertex bad if its row of $A-L$ has more than $4b$ nonzeros on $S$. There are at most $|S|/3$ bad vertices. For any sets $X,Y$ the number of nonzeros in their rectangle is at most $b(|X|+|Y|)$ by counting the induced error edges twice and allowing the diagonal. Apply this with the bad vertices and $S$.

For a good peeled vertex every recorded combination differs from its ideal row on at most $t+4b$ sampled active columns. Their difference belongs to $U$, hence vanishes everywhere else on the active domain. Delete the sample, bad vertices and discards. The branch prediction agrees with $L$ on the surviving square, at cost $O((r+r_0)(t+d_0+1))$.

For each vertex let its weight be the fraction of successful leaves deleting it in this analysis. Delete all vertices of weight at least $1/4$. The total cost increases by at most a factor four. Each remaining pair has strictly more than half its predictions correct by the union bound. This proves the claim for plurality. A matrix supported on rows and columns of a set of size $z$ has rank at most $2z$, proving the rank estimate.

With supplied rank try degeneracy guesses from zero until success. With supplied degeneracy start rank guesses at one. Success occurs by the promised bounds. In a branch there are at most $r$ insertion choices of family size $2^{O(t(r+1)\log q)}$ and $B$ discard choices of size $4Bq^r(B+t)$. The order of these two types costs at most $2^{B+r+1}$ possibilities and peeling is deterministic. Each step takes $q^{O(r)}n^{O(1)}$ operations and every branch has at most $n+r$ steps. Summing trials gives the asserted time. $\square$

## Sharpness and canonization

**Theorem 3.** The simultaneous deletion bound is optimal in order for $d\ge1$, even over a fixed field with both bounds given. With neither bound supplied the optimal uniform order in $1+r+d$ is quadratic.

*Proof.* Use the zero input on $r$ disjoint blocks of order $d+1$. Ideals zero and block diagonal with all-ones blocks both qualify. The surviving intersection has at most one vertex per block, forcing at least $rd$ total deletions. For the uniform upper bound try $r=d=1,2,\ldots$ until success and apply the arbitrary-branch estimate. For the lower bound take the adjacency matrix of $s$ cliques of order $s+1$. It has zero ideal and degeneracy $s$, or all-ones diagonal blocks as ideal of rank $s$ and zero errors. Both have rank plus degeneracy at most $s+1$ allowing rank bound one for zero. The same intersection argument forces one cost at least $s^2/2$. $\square$

**Theorem 4.** Suppose the binary residual support excludes a subdivision of $K_h$, with $h\ge3$. With rank bound $r\ge1$ given, canonical labeling and automorphism generators of the observed graph are obtainable in
$$
 2^{O(r^2h^4)} n^{O(\log(r+h))}
$$
assuming [G, Theorem A]. The representation and $h$ need not be given.

*Proof.* The excluded-subdivision degree estimate used in [C, Corollary 10.3] gives degeneracy $O(h^2)$. The recovered residual on the original vertices thus loses $z=O(rh^2)$ vertices to become an induced subgraph of the true residual. It excludes a subdivision of $K_{h+z}$, since each deletion costs at most one branch vertex by discarding a deleted branch vertex or an endpoint of a damaged path.

For $R=\operatorname{rank}M=O(rh^2)$ enumerate all ordered bases of the column space of $M$, at most $2^{R^2}$ choices. For each basis matrix $C$ write $M=CJC^{\mathsf T}$. Indeed for a left inverse $P$ of $C$ take $J=PMP^{\mathsf T}$, which is unique since multiplication by $P$ recovers it. Color each vertex of the recovered residual by its row of $C$ and any original colors. Apply [G] and minimize the ordered pair of $J$ and the resulting canonical colored graph. Under an input isomorphism the bases correspond bijectively, so the minimum is invariant. Conversely it decodes the ordered input by adding back the matrix determined by the row colors and $J$ off the diagonal. Keep the minimizing labeling. To obtain generators, successively fix vertices by fresh colors and test all possible images of the next point by paired individualizations. Matching canonical labelings supply orbit transversals, which generate by stabilizer descent. The polynomially many tests preserve the bound. $\square$

## Sources

- [C] [Graph isomorphism parameterized by rank-width, treewidth and leafage](https://hexagonmath.org/pdf/2612.07401v1), contributed by Radu Curticapean, Sections 10 and 16.
- [G] David Ganz, [Deterministic graph canonization for graphs excluding a topological clique](https://hexagonmath.org/pdf/2612.06960v1), Theorem A.
