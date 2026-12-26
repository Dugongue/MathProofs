# Equivariant recovery of hidden flips with a linear deletion budget

## Scope

Let a finite simple graph $G$ be given, possibly with vertex colors. A hidden representation consists of a graph $F$ on the same vertices, a map $a:V\to[k]$, and a symmetric binary matrix $B$ of order $k$ such that for distinct vertices

$$G(x,y)=F(x,y)\oplus B_{a(x),a(y)}.$$

We take $k\ge1$ and assume $F$ is $d$-degenerate. All adjacency rows use zero on the diagonal. The representation is used only in the proof.

**Theorem 1 (linear recovery).** Given $G$ and a bound $k$ on the number of types, a deterministic polynomial-time transformation produces a vertex-colored graph $T_k(G)$ with a distinguished copy of the original vertex set. Restriction induces a bijection on isomorphisms for every pair of inputs with the same public bound. For every representation as above, deleting $O(k(d+1))$ vertices, including all auxiliary vertices, leaves exactly the restriction of $F$ on the surviving original vertices, ignoring colors. No bound on $d$ is needed. The deletion set may depend on the representation.

**Theorem 2 (uniform recovery).** A single transformation with neither parameter supplied has the same isomorphism property and deletion bound $O((1+k+d)^2)$ simultaneously for every representation.

The sparse recovery algorithm of [GK] is an antecedent of [C]. The starting point here is Theorem 10.1 of [C], with deletion bound $O((1+k+d)^4)$. We retain its synchronized peeling and three-vertex encoding. The quantitative changes are a small sample valid at all times, a fractional packing test, and a proof that a previously unreliable center can be used safely after sufficiently many good matches. The last step matters when the successful trial underestimates degeneracy.

## Two estimates

Put $b\ge 2d+1$ integral and $L_j(z)=B_{j,a(z)}$. Write $e(A,C)$ for the number of ordered pairs in $A\times C$ with $G(x,z)\ne L_{a(x)}(z)$. For overlapping sets as well,

$$e(A,C)\le b(|A|+|C|). \tag{1}$$

Indeed the subgraph of $F$ on their union has at most $d|A\cup C|$ edges by successive deletion. Count both directions and allow diagonal errors. Consequently if at least $4b$ rows have ideal labels agreeing on a set of columns, their strict majority (ties zero) differs from this common label on at most $4b$ of those columns. Apply (1) with these rows and the set of erroneous columns, where at least half of the rows err at every column.

**Lemma 3 (simultaneous temporal sample).** Given a nested decreasing sequence of active vertex sets $W$ starting with $V$ and a positive integer $D$, some $S\subseteq V$ of size at most $D(k-1)$ has the following property at every time. If $L_i,L_j$ differ anywhere on $W\setminus S$, they differ at least $D$ times on $S\cap W$.

*Proof.* Process the vertices in the reverse order of disappearance, starting with the final set and breaking ties arbitrarily, so each $W$ is a prefix. Maintain $D$ partitions of the types, initially indiscrete. A column $z$ defines a binary partition by $j\mapsto L_j(z)$. Refine the first partition it strictly refines by taking the common refinement, retaining the column. If it splits no cell of any partition, discard it. Each retention increases the total number of cells. A discarded column distinguishing two types finds those types separated in every partition by a previously retained column, one distinct witness per partition. This proves the assertion. $\square$

For any such sequence use $D=400b$. Call a row bad if on the entire set $S$ it makes more than $4b$ errors relative to its own ideal label. By (1) the number of bad rows is at most $|S|/3$. All others are good. In particular two good rows that are within $320b$ of one another on a current domain $W$ have identical ideal labels on $W\setminus S$, since the labels differ at most $328b$ times on $S\cap W$. This remains true if the two rows were selected at different times and the distance bound is established only on the later domain.

## The trial

Use guesses $p\ge1$ for the number of types and $q\ge0$ for degeneracy, and put $r=2q+1$. Use Hamming distance on the current $W$, restricting previously stored rows to $W$. Start with $W=V$ and no centers. Repeat the first applicable operation.

1. If $|W|\le16pr$, finish successfully.
2. Remove simultaneously every row in $W$ within $80r$ of at least one stored center. Record removal time and every matching component index, meaning that some center in that component matched the row.
3. Otherwise declare as centers all rows with at least $8r$ rows of $W$ within $4r$, including themselves. Fail if none exist. Connect centers at distance at most $80r$ and give each connected component its own index. Store the center rows on this domain, the center set of each component, its time, and its strict majority row $P_i$ over the centers in it. For this insertion compute

$$
 \lambda=\max\left\{\sum_c u_c: \ u_c\ge0,\quad
 \sum_{c: \,\operatorname{dist}(c,z)\le40r}u_c\le1 \quad(z\in W)\right\},
$$

where $c$ ranges over the new centers. Fail if the running sum of these optima exceeds $35p$.

Here a vertex in a distance expression denotes its observed row. Only the optimum value is used, so rational linear programming gives a polynomial-time invariant test. Each insertion is followed by removal of at least its centers. The number of steps is polynomial. The optimum bounds the cardinality of any subset of new centers at pairwise distances greater than $80r$, by assigning them weight one. In particular it bounds the number of components.

## Success at the promised parameters

Suppose $p\ge k$ and $q\ge d$. At an insertion at least half the vertices in $F[W]$ have degree at most $4d$. Some type accounts for more than $8r$ of them since $|W|>16pr$. Their mutual row distances are at most $8d+2\le4r$, so centers exist.

To rule out a packing failure, consider the sequence through any proposed insertion, including one that would trigger failure. Use the sample with $b=r$. For each center consider the rows within $4r$. If at least $4r$ are good, choose one of their types as its representative. These good rows have identical ideal labels off $S$ on this domain. Their majority differs there from the representative label on at most $4r$ coordinates by (1), and from the center on at most $8r$ coordinates by averaging distances. On $S\cap W$ the center is within $8r$ of the representative label by comparison with the chosen good row. Thus its total distance from the representative label is at most $20r$.

Centers with the same representative type lie within $40r$ of each other. This also holds on the later domain for centers created at different steps, which precludes such different steps because removal has priority. Hence the total feasible weight of these centers over all steps is at most $k$, by the constraint at one center of each representative type.

Every remaining center has at least $4r$ bad rows within $4r$. For each bad row the total weight of centers this close to it is at most one at a step, and it cannot occur this close at two insertions, since it is removed immediately after the first. Summing charges, the remaining weight is at most $|S|/(12r)\le(400/12)k$. In total this is less than $35p$. This argument applies to optimal weights independently chosen at each insertion. Thus the trial succeeds.

## Reversible encoding

Use the encoding of [C, Section 10.2] with center sets as its first incidence. Give final remaining vertices time infinity and empty match sets. For a distinct pair $x,y$, set $M(x,y)=0$ if both remain. Otherwise, for each endpoint removed first (both for a tie), take the values of all its matching component majorities at the opposite endpoint. Define $M(x,y)$ to be their conjunction. Each read is on the stored domain.

Use $G\oplus M$ on original vertices, with original colors and removal times. For each index $i$ add a path of three vertices distinguished by position, creation time, and sorts separate from the original vertices. Join these three vertices respectively to its center set, the vertices recording its index as a match, and the ones of $P_i$ on its domain. Every input isomorphism preserves all steps and extends uniquely, since nonempty center sets of the same step are disjoint. Every output isomorphism recovers the indices, times and all bits needed to undo $M$. This proves bijectivity.

## Error analysis for an arbitrary successful trial

Suppose the true representation has parameters $k,d$, possibly larger than the guesses. Set $b=\max(r,2d+1)$ and take the temporal sample for the actual sequence of active sets. Delete $S$, all bad rows, all auxiliary vertices and the final remainder.

At each insertion choose any maximal set of centers with pairwise distances greater than $80r$. Assign each center to such a net point at distance at most $80r$, assigning net points to themselves. This choice is solely for analysis. Each assignment stays within a component. In total there are at most $35p$ net points. We control two costs.

**From a majority to the net.** In a component with $m$ net points, contracting the assignments gives a connected graph on these points, with adjacent rows at distance at most $240r$ by the triangle inequality. Delete the differing coordinates of the edges of a spanning tree, at most $240r(m-1)$ columns. Elsewhere all net rows agree. Their common bit differs from the majority $P_i$ on at most $160r$ additional columns, since each center differs from its assigned net row in at most $80r$ places. Delete those columns too.

**From the net to true labels.** For each net point $v$ consider all removed rows ever matching some center assigned to $v$. Every such row is within $160r$ of the stored row of $v$ on its removal domain. In this list order the good rows by removal time, breaking ties arbitrarily, and delete the first $4b$ good rows or the whole good list if shorter. Lists may overlap. For any later good row $x$, all first $4b$ good rows and $x$ have pairwise distances at most $320r$ on the domain of removal of $x$. Hence their true labels agree there off $S$.

For a single deletion set valid for all such $x$, take the domain at removal of the last of the first $4b$ good rows. On this domain those first rows already agree in their true labels off $S$. Their majority is within $320r$ of the net row by averaging and differs from the common label off $S$ on at most $4b$ columns by (1). Delete these at most $320r+4b$ columns once for the net point. All later removal domains are subsets, so the net row now agrees with every later good row's true label on the surviving coordinates of its removal domain.

Every surviving removed row therefore reads the correct bit from every matching component at every surviving opposite endpoint still present. For simultaneous removals symmetry of $B$ makes the bits identical in both directions. Since the final remainder was deleted, this covers all surviving pairs. The total number of deletions is

$$O(kb+pr+pb)=O((k+p)\max(d+1,q+1)).$$

This analysis needs no knowledge of the sample, the net or the representation in the output algorithm.

For Theorem 1 fix $p=k$ and try $q=0,1,\ldots$ until success. The first success has $q\le d$. For Theorem 2 try $p=q=1,2,\ldots$ until success. Here $p\le\max(1,k,d)$. On $n$ vertices the searches can always stop by $n+1$ because the finishing test then applies. Empty inputs are immediate.

## Optimality and algorithmic transfer

**Proposition 4 (order of the deletion bound).** No single output with distinguished original vertices can guarantee $o(kd)$ deletions simultaneously for all representations when $d\ge1$, even with both parameters supplied.

*Proof.* On $k(d+1)$ vertices the empty graph has both the empty base and a base consisting of $k$ disjoint cliques of order $d+1$, using within-part flips for the second representation. The intersection of two surviving sets must be independent in the clique union, hence has size at most $k$. The sum of the two deletion costs is at least $kd$. $\square$

**Proposition 5 (sharp cost of parameter uncertainty).** The uniform quadratic bound in Theorem 2 is optimal in order, even if a common upper bound on $k+d$ is public. In particular no uniform transformation can guarantee $O(k(d+1))$ deletions simultaneously over representations.

*Proof.* Let $G$ be the union of $t$ disjoint cliques of size $t+1$. The first representation uses $F=G$, one type, no flips and $d=t$. The second uses the empty base, one type per clique, within-type flips and $d=0$. Both have $k+d\le t+1$. The intersection of the two surviving original sets has size at most $t$, so one deletion cost is at least $t^2/2$. In contrast each representation has $k(d+1)\le t+1$. $\square$

**Corollary 6 (canonization and witnesses).** A graph obtained by a hidden $k$-flip from a graph excluding a subdivision of $K_h$, $h\ge3$, admits deterministic canonical labeling, a canonical form and automorphism generators in $n^{O(\log(k+h))}$ time, using [G, Theorem A]. Neither parameter nor any representation is required. This includes a base of treewidth $w$ with $h=w+2$ for $w\ge1$ and $h=3$ for $w=0$.

*Proof.* The excluded-subdivision degree bound used in [C, Corollary 10.3] gives degeneracy $O(h^2)$. By Theorem 2 the transformed graph loses $s=O((1+k+h^2)^2)$ vertices to become a subgraph of the base. A subdivision of $K_{h+s}$ would survive as a subdivision of at least $K_h$ by discarding each deleted branch vertex and one endpoint of every path suffering an internal deletion. Apply [G] to the colored output, whose order is polynomial in $n$. Order the original vertices by their canonical positions and output the original graph in that order. Bijectivity on isomorphisms proves canonicity and allows restriction of generators. A graph of treewidth $w$ excludes a $K_{w+2}$ minor. $\square$

With $k$ public the transformed treewidth is $O(k(w+1))$ by inserting the exceptional vertices into every bag, since treewidth $w$ implies $w$-degeneracy. The excluded-subdivision parameter is similarly $O(h+k h^2)$. The canonization exponent alone also follows from [C] and [G] with the earlier quartic bound. The quantitative improvement here concerns deletion and the structural parameters of the intermediate graph.

## References

- [C] Radu Curticapean (contributor), [Graph isomorphism parameterized by rank-width, treewidth and leafage](https://hexagonmath.org/pdf/2612.07401v1), Section 10.
- [G] David Ganz (contributor), [Deterministic graph canonization in n^(O(log h)) time for graphs excluding a topological K_h](https://hexagonmath.org/pdf/2612.06960v1), Theorem A.
- [GK] Jakub Gajarský and Daniel Král’, [Recovering sparse graphs](https://arxiv.org/abs/1709.09985).
## A minimax law for partial information

**Theorem 7.** Let the public promise be any finite nonempty set of possible upper-bound pairs for type count and degeneracy. Write $K$ and $D$ for the respective coordinate maxima, with $D\ge1$. Among transformations with the simultaneous recovery requirement, the optimal worst-case deletion budget over graphs of arbitrary size is $\Theta(KD)$, even if no allowed pair contains both maxima.

*Proof.* Use the single trial $(K,D)$. Its success and error analysis apply to every promised representation. For the lower bound take $K$ disjoint cliques of order $D+1$. The pair attaining the second maximum permits these cliques themselves as the unflipped base with one type. The pair attaining the first maximum permits the empty base with one type for each clique and diagonal flips. The surviving intersection has at most $K$ vertices, so the two costs sum to at least $KD$. The argument uses only recovery, even without equivariance or time restrictions. $\square$

**Adaptation when only degeneracy is supplied.** Fix $q=d$ and try $p=1,2,\ldots$ until success. Then $p\le k$ and the arbitrary-success estimate again gives $O(k(d+1))$. Thus either individual bound suffices for the product estimate, while a bound on their sum alone can cost quadratically.
