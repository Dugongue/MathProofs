# Absorbing an extra edge color inside clique blocks

[ProofAtlas 420](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for a total coloring with at most $\Delta+2$ colors for every finite simple graph. Two recent preprints announce results for [sufficiently large maximum degree](https://arxiv.org/abs/2612.22204) and [maximum degree six](https://arxiv.org/abs/2612.22113). Neither is an input here. We give an explicit sufficient condition for a family of clique partitions and a reusable method for prescribing the missing colors at the vertices of a clique. This leaves the general conjecture unresolved. No priority claim is intended.

## A sufficient condition with no order bound

Partition the vertices into cliques of the same size $k\equiv2\pmod4$. Call the remaining graph $B$, write $q=\Delta(B)$, and let $\mu$ be the largest size of a matching of crossing edges between any two blocks, with default zero. Thus $\Delta=k-1+q$. Define

$$r=\left\lfloor\frac{q(k+2)}{q+1}\right\rfloor.$$

**Theorem.** The total coloring bound holds if $r+\mu\le k$ and either

1. $k-1\ge 8 e q$, or
2. the blocks can be ordered so that each meets at most $t$ earlier blocks by crossing edges and $k\ge 2((t+1)q+1)$.

In fact the numerical hypothesis $r+\mu\le k$ can be dropped whenever a proper $(q+1)$-edge coloring of $B$ has a color class whose edges, after contracting the blocks, admit a proper $k$-edge coloring. An empty class qualifies.

An example of the second route consists of three $k$-cliques with the corresponding vertices joined into $k$ disjoint triangles. The crossing graph needs three edge colors despite maximum degree two. Use the same coloring on each triangle. Contracting any one color gives $k$ parallel edges, which accept $k$ colors. Here $t=2$ and the theorem works from $k=14$ in the stated congruence class. The construction also succeeds for $k=6,10$ in the tests. For examples of the first route, take any number of blocks with at most one crossing edge per block pair and $k\ge 8eq+1$. No restriction on the number of neighboring blocks is needed.

## Step 1. Balance the crossing colors

We use Vizing's edge coloring bound for loopless multigraphs, maximum degree plus maximum multiplicity, including its simple graph case. For background see [Vizing's and Shannon's theorems for defective edge colouring](https://arxiv.org/abs/2201.11548).

**Balancing lemma.** Given any partition of the vertices of a properly edge-colored graph, one can preserve the palette while making every two color incidence counts in each part differ by at most two. An internal edge contributes twice.

**Proof.** Suppose color $a$ exceeds $b$ by at least three at one part. Pair up the two incidences at every vertex having both colors. In each part pair off as many remaining opposite-color incidences as possible. The unmatched ends in any one part all have its surplus color. Start at an unmatched $a$ in the selected part and traverse its edge, then the edge paired at the far end, and continue. The edge links and pairing links form paths and circuits, so this ends at a second unmatched incidence. Exchange the colors along this path. At any vertex with both colors either both edges switch or neither does, preserving properness. Paired incidences in a part cancel in its counts.

If the ends are in different parts, changing one incidence from surplus to deficit at difference $d$ changes the sum of the two squares by $2-2d$. This is negative at the start and nonpositive at the end. If they belong to the same part the change is $8-4d<0$. Hence the sum of squared counts over all parts and colors strictly decreases. Iteration terminates. This proves the lemma.

Apply it to a Vizing coloring of $B$ with $q+1$ colors. If the largest block count is $s$ in a given block, then $s+q(s-2)\le kq$. Thus every class contracts to a multigraph of maximum degree at most $r$. Its multiplicity is at most $\mu$ since the uncontracted class is a matching. Vizing gives the required $k$-edge coloring under the numerical hypothesis.

Choose one such class $F$. Reserve $q$ colors for the remaining crossing edges. Use a separate set of $k$ labels and a further color $*$ inside the blocks. Color $F$ with the contracted edge coloring using the labels. At every vertex on $F$ prescribe the incident label as its **hole**, the color to be left free by the clique's total coloring. These prescriptions are injective within each block. Complete them to a bijection $h$ from each block to the labels.

## Step 2. Pair the holes in any order

**Clique lemma.** For any perfect matching $P$ of the vertices inside a block, there exists a total coloring of the clique with prescribed holes $h(v)$ and vertex colors $h(P(v))$, where $P(v)$ denotes the mate of $v$.

**Proof.** Let $m=k/2$ be odd. Index the matched pairs by $x\in\mathbb Z/m$ and the two vertices of each pair by bits. Color each matched edge $*$. Between pairs $x\ne y$ color the edge with endpoint bits $i,j$ by the hole of vertex

$$((x+y)/2,\ i\mathbin{\mathrm{xor}} j).$$

Division by two is invertible modulo $m$. From any fixed vertex of pair $x$, varying the opposite pair and bit gives each label outside pair $x$ exactly once. The vertex takes the mate's hole, leaving exactly its own hole unused. The vertex colors are distinct since the mate map is a permutation. This proves the lemma, including the single-pair case.

It remains to avoid equal vertex colors across $B$. The edges of $F$ already use the correct holes at both ends, and the other crossing edges use disjoint colors.

## Step 3. Two ways to avoid collisions

For the ordered condition, work in the given order. A vertex forbids at most $q$ possible mate labels due to earlier neighbors. Conversely any fixed label is forbidden at at most $tq$ vertices, since each earlier neighboring block uses it once as a vertex color. Keep a pair exactly if both directions are allowed. The minimum degree is at least $k-1-(t+1)q\ge k/2$. This guarantees a perfect matching. Indeed if two vertices of a maximum matching are left unmatched, they have no unmatched neighbors, and each matched edge receives at most two incidences from them or it yields an augmenting path. Their combined degree would be at most $k-2$.

For the order-free condition, choose independent uniform perfect matchings inside the blocks. For each crossing edge $uv$ and label $c$ different from both holes, the bad event prescribes the pairs matching $u$ and $v$ to the vertices carrying hole $c$ in their respective blocks. It has probability $p=(k-1)^{-2}$. Join events sharing any vertex in their prescribed pairs. Each vertex appears as an endpoint in at most $q(k-1)$ events and as a prescribed mate in at most $(k-1)q$. Thus a closed event neighborhood has size at most $8q(k-1)$.

We give the conditioning detail behind the [matching version of the lopsided local lemma](https://people.math.sc.edu/lu/papers/matchings.pdf). Force a desired pair $xy$ by replacing $xx',yy'$ with $xy,x'y'$ if absent. This produces the uniform conditional matching, by symmetry on the remaining vertices. Force both prescribed pairs in their separate blocks. This preserves every already occurring nonneighbor event, as no deleted edge is disjoint from the forced endpoints in its block. Thus for avoidance $A$ of any set of nonneighbors of event $E$ we have $\Pr(A\mid E)\le\Pr(A)$, hence $\Pr(E\mid A)\le p$ whenever defined.

For completeness take $D=8q(k-1)$, ignoring the trivial case $q=0$, and $x=1/D$. Our hypothesis gives $p\le 1/(eD)\le x(1-x)^{D-1}$. Induct on the number of avoided events. Condition first on avoiding nonneighbors and then on avoiding neighbors. The numerator for occurrence and neighbor avoidance is at most $p$ under the first conditioning. The denominator for neighbor avoidance is at least $(1-x)^{D-1}$ by the chain rule and induction, with value one when there are no neighbors. Therefore every such conditional occurrence probability is at most $x$. Positivity of avoidance follows at each length by multiplying the preceding conditional avoidance probabilities. In particular a collision-free choice exists. This completes the theorem.

## Engine replay

[total.py](total.py) takes consecutive blocks numbered from zero. Vertex $v$ belongs to block $\lfloor v/k\rfloor$. Each crossing edge appears once. For example, the three cliques with triangles at size six have maximum degree seven.

```python
import total
s = {"blocks": 3, "size": 6,
     "cross": [[6*j+i, 6*((j+1)%3)+i] for i in range(6) for j in range(3)]}
result = total.solve(s)
assert result["palette"] == 9 and result["method"] == "paired holes"
```

The solver balances the coloring, tries contracted classes and searches for compatible pairings. Failure of this construction triggers exact coloring of the total graph, so the Boolean answer refers to the full finite instance. Small conflict graphs use the Universal Engine graph solver and certificate checker. Larger ones use recursive search introducing colors in first-use order, which preserves a representative under every color permutation. Every positive result includes vertex colors and parallel lists of edges and edge colors checked directly. The search can be exponential and is subject to Python recursion and memory limits. The existence proof does not require running it. [Tests](test_total.py) independently check the coloring conditions, the balance operation and malformed inputs. These are written proofs without formal verification.
