# Simultaneous induced path removal via connected colour classes

The [Lovász path removal question](https://www.openproblemgarden.org/op/lovasz_path_removal_conjecture) asks whether high vertex connectivity alone guarantees an induced path between two given vertices whose removal leaves a highly connected graph. We give sufficient conditions using matchings across cuts. The estimates are independent of graph order. For related work on sampling vertices while retaining connectivity see [Christoph, Hunter and Sudakov](https://arxiv.org/abs/2609.30165).

## Statement

Fix $D\ge 1$. There exist constants $C,d_0$ depending only on $D$ with the following property. Take a finite simple graph on $n$ vertices with degrees between $d$ and $d^D$, where $d\ge d_0$. Take integers $r\ge 2$ and $b\ge 1$ with
$$
d\ge C r^3\log^2 d,\qquad b\le d/(32r).
$$
For each $U$ with $d\le |U|\le 3n/4$ assume there is a matching across the cut of size at least
$$
C\left(br^2+\frac{r^3\log^2 d}{d}|U|\right). \tag{1}
$$

**Partition theorem.** There is an $r$-colouring in which each colour induces a $b$-vertex-connected graph and every vertex has at least $d/(2r)$ neighbours of every colour.

**Path consequence.** Set $b=k+2(r-1)$ for $k\ge1$. Given $r-1$ prescribed pairs of distinct vertices, there are induced paths joining them with disjoint interiors avoiding all prescribed endpoints. Deleting any subset of the union of their vertex sets leaves a $k$-connected graph.

Indeed reserve one colour and allocate a different remaining colour to each pair. Remove the set $T$ of all prescribed endpoints from each class. Each class remains $k$-connected and every vertex still has at least $k$ neighbours in each remaining class. For each pair take a shortest path in the graph induced by its two endpoints and its remaining class. This path is induced. The reserved class outside $T$ survives intact under every allowed deletion. After fewer than $k$ further deletions it remains connected and every other surviving vertex has a neighbour in it.

For example, if every cut admits a matching of size at least $h$ times the smaller shore for a fixed $h>0$, one can take $r$ of order $(d/\log^2 d)^{1/3}$ and $k$ of order $d/r^2$. Indeed the smaller shore in (1) has size at least $|U|/3$. Choose the constant in $r$ sufficiently small, then the constant in $k$ sufficiently small, using $r^3/d=o(1)$ to absorb the endpoint allowance. For fixed $r,k$, even matching size proportional to $|U|\log^2 d/d$ with sufficiently large constant suffices in (1).

## Proof of the partition theorem

Give vertices independent uniform colours. Write $N[S]$ for a closed neighbourhood. Consider all nonempty sets $S$ connected in the third power of the graph and satisfying
$$
j=|S|\le 10r|U|\log d/d,\qquad U=N[S].
$$
In particular $|U|\ge d+1$. For each such set with $|U|\le 3n/4$, fix one matching as in (1) and denote its size by $m$.

For each colour separately forbid the following events. The quantity $L$ measures the exponent of the probability estimate.

| Event | $L$ |
| --- | --- |
| A specified vertex has fewer than $d/(2r)$ neighbours of this colour | $d/r$ |
| The total number of vertices of this colour exceeds $7n/(6r)$ | $n/r$ |
| For a specified $S$ with $|U|>3n/4$, at most $2n/(3r)$ vertices in $U$ have this colour | $n/r$ |
| For a specified $S$ with $|U|\le3n/4$, fewer than $b$ edges of its matching have both ends of this colour | $m/r^2$ |

Each probability is at most $\exp(-cL)$ with $c=1/500$ by the binomial Chernoff bounds. In the last row disjointness gives independence and the mean is at least $Cb$.

### Simultaneous avoidance

Use the actual sets of exposed vertices as event supports, in particular only the $2m$ endpoints in the last row. Events with disjoint supports use independent variables. Assign weight $x=\exp(-cL/2)$ to each event.

At any vertex $v$, the sum of weights of events containing $v$ in their support is at most $d^{-D-5}$ for sufficiently large $C,d_0$. To see this, the first two rows contribute at most $r(d^D+1)\exp(-cd/(2r))$. For the other rows, some member of $S$ lies within distance two of $v$. Starting there, a depth-first traversal of a spanning tree on $S$ in the third power takes $2(j-1)$ steps. Hence the number for each $j$, including colour choices, is bounded by
$$
r(1+d^D)^{2+6j}\le \exp(B_D j\log d)
$$
for a constant $B_D$. In the last row (1) gives $L\ge (C/10)j\log d$. The same bound in the third row follows from $j\le10rn\log d/d$ and $d\ge Cr^3\log^2 d$. Summing the resulting geometric series proves the claim.

Every support has size at most $2d^{D+2}L$. Thus the sum of weights of other events with intersecting supports is at most $cL/4$ for large $d$. All weights are at most $1/2$. Since $1-x\ge\exp(-2x)$ in this range, the weight of each event times the product of one minus each neighbouring weight is at least $\exp(-cL)$. The asymmetric Lovász local lemma gives a colouring avoiding all four rows.

### Connectivity

Each colour has more than $b$ vertices by the first row. Suppose deleting a set $Z$ of fewer than $b$ vertices disconnects a colour class. Take a smallest component $A$ in the remaining class. Its internal minimum degree is at least $d/(2r)-b\ge d/(4r)$.

There is a set $S\subseteq A$ dominating $A$ with $|S|\le10r|A|\log d/d$. Select vertices of $A$ independently with probability $8r\log d/d$ and add all undominated vertices. Each vertex needs adding with probability at most $d^{-2}$, giving the bound by expectation. Assign each vertex to a dominating member of $S$, assigning members to themselves. Adjacent vertices have representatives at distance at most three, so connectivity of $A$ gives connectivity of $S$ in the third power.

Now $A\subseteq U=N[S]$, and every vertex of this colour in $U$ outside $Z$ belongs to $A$. If $|U|\le 3n/4$, every matching edge of this colour must meet $Z$, contradicting the last row. Otherwise the third row gives
$$
|A|>2n/(3r)-b>7n/(12r).
$$
This exceeds half the total size of the class by the second row, contradicting the choice of $A$. This proves the theorem.
