# Three colors for the edge neighborhoods of Eulerian graphs

**Theorem.** Every finite simple graph of even degrees has an edge coloring with three colors in which, for each edge, each color occurs on at most half of its adjacent edges.

This gives an affirmative answer to [Conjecture 5, page 3, of Sylwia Antoniuk, Magdalena Prorok and Nika Salia, *Strong Majority Edge-Coloring*](https://arxiv.org/pdf/2607.00212v1#page=3). The proof below includes an exhaustive finite step with the complete verification code. The theorem concerns the Eulerian case. It leaves the four-color question for arbitrary admissible graphs separate.

## 1. Passages through vertices

Work in a connected component $G$ with edges. At each vertex, group incident edge ends into blocks. A block is balanced if each color occurs on at most half its ends. In checking an edge $e$, whole balanced blocks of adjacent edges can be set aside whenever the remaining adjacent edges also meet the half bound. Simplicity ensures that no adjacent edge is counted at both ends of $e$.

Take an Euler circuit of length $m$. If $m$ is divisible by three, use the periodic colors $0,1,2$ as in the cited paper. Each passage through a vertex is a balanced pair, and the predecessor and successor of each edge are differently colored. These two edges, together with all other passages at its ends, partition its neighborhood.

More generally, let $s$ be the remainder of $m$ modulo three. If we can select $s$ pairwise nonadjacent vertices of degree two, increment the color modulo three at each transition of the circuit except at these selected vertices, where the color stays fixed. This is consistent around the circuit. Two successive transitions contain one or two increments, so the predecessor and successor still differ. A repeated-color passage occurs only at a degree-two vertex and can never occur as a whole extra block in the check of any edge. This proves the assertion in this case.

Henceforth there are at most two degree-two vertices, adjacent if there are two. Indeed, three pairwise adjacent vertices of degree two would form the entire triangle component. A component consisting only of a cycle is already covered, since every cycle of length at least four has a nonadjacent pair.

## 2. Finding a star

Suppress the degree-two vertices to obtain a connected even multigraph $H$ of minimum degree at least four. At most one edge is artificial, representing the suppressed path, possibly a loop. There are at least five vertices, since for $n$ vertices the total degree is at most $n(n-1)+2$.

We construct an auxiliary even multigraph $J$ with every nontrivial cut of size at least four. If $H$ has no two-edge cut, take $J=H$, marking the artificial edge if present. Otherwise choose a shore $X$ of a two-edge cut with no artificial edge internal to $X$, minimal by inclusion under this condition. Such a shore exists since at most one edge is artificial. The induced graph on $X$ is simple and $4|X|\le |X|(|X|-1)+2$, so $|X|\ge5$. Add to this induced graph one marked edge between the two attachment points in $X$, allowing a loop. This is $J$. Both shores were connected, since every nonempty proper set has positive even boundary. A cut of $J$ can be measured on a shore missing at least one attachment point, and on that shore its size agrees with the boundary size in $H$. Minimality excludes a two-edge cut of $J$. All its cuts are even.

Choose a vertex $z$ away from the marked edge such that $J-z$ is connected. For example, start a maximal simple path by traversing the marked edge, or start at its vertex for a loop, or anywhere if unmarked. Its last vertex has no neighbor off the path, hence deleting it leaves a connected graph. For a nonloop marked edge its second endpoint has another neighbor, by minimum degree four and simplicity of all unmarked edges. Thus the path can be extended past both marked endpoints. In the original graph $G$, deletion of $z$ also leaves a connected graph, because any suppressed path and the complementary shore simply restore connections through the marked edge. All edges at $z$ are original edges to distinct vertices.

## 3. Reduction to six trails

Here are elementary splitting rules for an even multigraph with all nontrivial cuts of size at least four. Discard loops whenever they arise. A split at $x$ replaces $xu,xv$ by $uv$.

* At degree at least six we can lower the degree by two while keeping the cut bound, even when one specified incident edge must be preserved. Fix an unprotected edge $xu$. A split with $xv$ can hurt the bound only if a set excluding $x$ and containing $u,v$ has boundary four. Among boundary-four sets containing $u$ and missing $x$, the union of any two again has boundary four, by cut submodularity and the lower bound on the intersection and union. Here submodularity follows by counting edges, since the two original boundaries exceed the intersection and union boundaries in total by twice the number of edges between the two differences. Thus if such sets exist, their union contains at most four ends from $x$. At least two edges from $x$ go outside the union and we may choose an unprotected one. If no such sets exist any other unprotected edge works.
* At degree four we can delete $x$ and pair its four incident edges through it, keeping the cut bound on the remaining vertices. For a cut of the remaining vertices with $t$ of the four labeled ends on one side, there were at least $4-\min(t,4-t)$ crossing edges away from $x$, by putting $x$ on either side. For $t=1,3$ a pairing adds one crossing, and for $t=0,4$ none is needed. For $t=2$ the number of crossings away from $x$ is even by degree parity. Only a $2+2$ partition with exactly two crossings away from $x$ can forbid a pairing, namely the pairing within its sides. There cannot be two distinct forbidden partitions. Choose shores $A,B$ excluding $x$ realizing them. Both have boundary four before deletion, their intersection contains one labeled end, and their union contains three. The fourth end lies in the remaining vertices outside the union, so the union has at least three crossings away from $x$ and three to $x$. This contradicts submodularity since the intersection has boundary at least four.

First lower the degree of $z$ to four by splitting at $z$. The four remaining edges at $z$ are our spokes, with four distinct leaves. Remove all vertices other than the center and leaves by the two rules. This cannot consume any spoke. Finally lower each leaf degree to four, protecting its spoke. The center retains exactly its four spokes throughout.

Deleting the center in the resulting graph leaves a loopless cubic multigraph on four vertices. A triple edge would give a cut of size two in the graph before deletion, isolating those two leaves. Therefore up to labeling the only patterns are the complete graph and two disjoint double edges joined by a matching. Indeed a double edge leaves one spare end at each endpoint, which must go one to each of the other two vertices by their degree requirements.

Each of these six edges lifts to a trail between its leaves, and the trails are edge-disjoint since every split concatenated two distinct trails and removed their old representatives. To lift the marked edge if used, traverse its suppressed path or use the cut edges and a connecting path through the complementary shore, restoring any suppressed path. Loops discarded in splitting need not be lifted. All unused original edges together have even degrees, since the spokes and six trails have used four ends at each star vertex plus pairs of transit ends everywhere. Each nonempty component of unused edges meets one of the trails. Indeed $G-z$ is connected, all four leaves lie on trails and all edges of $G-z$ outside the trails are unused. Splice an Euler tour of each such component into a trail at a common vertex. The six trails and four spokes now partition all edges, allowing repeated vertices on a trail.

## 4. A finite coloring problem

At each leaf group the spoke and three trail ends into one block of four, and group all four spokes at the center. All other passages, including internal visits of trails to star vertices, are pairs. Require each four-end block to use each color at most twice. Call a color saturated at such a block when used twice.

On each trail use a periodic permutation of the three colors, with phase and direction chosen separately. For a trail of length $L$ and residue $r=L\bmod 3$, choose distinct colors $a,b$ in $\mathbb Z/3$. The values at the first, second, last and penultimate positions of the periodic sequence are
$$
 a,\qquad b,\qquad c=a+(r-1)(b-a),\qquad e=c-(b-a).
$$
Even for length one we define $b,e$ by these formulas. Impose two additional rules.

1. For each spoke, no color other than its own is saturated at both endpoint blocks.
2. On each oriented trail $uv$, color $b$ is unsaturated at $u$ and color $e$ is unsaturated at $v$.

These conditions suffice. Whole extra pairs and blocks may be set aside. For a spoke, the six remaining adjacent edges have at most three of any color by rule 1, since its own color loses two occurrences. For a trail edge internal to the sequence the predecessor and successor have different colors. For a first or last edge of a trail of length at least two, there are three other edges in its end block plus the neighboring trail edge. Rule 2 bounds each color by two among these four. For a one-edge trail $a=c$, and $b,e$ are precisely the other two colors in some order. Thus rule 2 guarantees rule 1's condition on this edge as well. This covers every case.

## 5. Reproducible verification

The following Python 3 code takes each of the two patterns and all $3^6$ length residues. It fixes the first spoke by color symmetry, tries the other three, and assigns ordered pairs of distinct colors to successive trails. The array `C` counts ends. The array `forbidden` counts reasons why a color cannot be saturated at a leaf. After adding a trail, only the two changed color counts and the two new prohibitions need checking. Failed branches undo all four changes. Thus every successful branch supplies a coloring satisfying the stated conditions. Both counts returned are 729.

```python
from itertools import product, permutations

def feasible(edges, lengths):
    # The first spoke is fixed by color symmetry.
    C = [[0]*3 for _ in range(5)]
    forbidden = [[0]*3 for _ in range(4)]

    def trails(i):
        if i == 6:
            return True
        u, v = edges[i]
        r = lengths[i]
        for a, b in permutations(range(3), 2):
            # Colors at first, second, last and penultimate positions.
            d = b - a
            c = (a + (r-1)*d) % 3
            e = (c - d) % 3
            C[u][a] += 1
            C[v][c] += 1
            forbidden[u][b] += 1
            forbidden[v][e] += 1
            if (C[u][a] + bool(forbidden[u][a]) <= 2 and
                C[v][c] + bool(forbidden[v][c]) <= 2 and
                C[u][b] <= 1 and C[v][e] <= 1 and trails(i+1)):
                return True
            forbidden[v][e] -= 1
            forbidden[u][b] -= 1
            C[v][c] -= 1
            C[u][a] -= 1
        return False

    for rest in product(range(3), repeat=3):
        spokes = (0,) + rest
        C[4] = [spokes.count(j) for j in range(3)]
        if max(C[4]) > 2:
            continue
        for u, a in enumerate(spokes):
            C[u] = [int(a == j) for j in range(3)]
            forbidden[u] = [int(j != a and C[4][j] == 2) for j in range(3)]
        if trails(0):
            return True
    return False

for pattern in ("01 02 03 12 13 23", "01 01 02 13 23 23"):
    edges = [tuple(map(int, pair)) for pair in pattern.split()]
    count = sum(feasible(edges, r) for r in product(range(3), repeat=6))
    print(pattern, count)
    assert count == 729
```
