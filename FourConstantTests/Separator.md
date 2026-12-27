# Counting lattice walks by the size of their occupied set

Fix $d\ge2$. Let $c_n$ be the number of $n$-step self-avoiding walks from zero in $\mathbb Z^d$. Let $b_n$ count those strictly above their initial first coordinate at all positive times and ending at a maximum of that coordinate.

**Theorem.** Both numbers admit deterministic exact algorithms using polynomial space and
$$
  2^{O_d(n^{1-1/d})}
$$
bit operations. Consequently one can enclose the connective constant $\mu_d$ in a rational interval of length $\epsilon$ in polynomial space in $1/\epsilon$ and time
$$
 2^{O_d(\epsilon^{-2+2/d})}
$$
for $\epsilon=1/k$ with $k\ge2$ an integer. In particular the exponent is $4/3$ for cubic walks and $1$ for square walks. These estimates concern computation. They do not identify the limiting scalar in closed form.

The distinction is between the volume of a host box and the number of sites **used** by a path. A host here can have order $n^d$. A separator chosen after seeing the path poses a counting problem because it can count a path many times. We give the separator a deterministic selection rule whose decisions can be recovered from a small number of subset counts. Then a signed sum replaces connectivity pairings on the separator.

## 1. An adaptive separator with a short record

Let $V\subseteq[-n,n]^d\cap\mathbb Z^d$ and let an unknown $A\subseteq V$ have known size $m>0$. Write $\alpha=1-1/d$ and $\delta=1/(2\cdot4^d)$. A query asks for $|A\cap D|$ for a specified set $D$. In $O_d(\log(n+2))$ queries we choose a partition of $V$ into an inside, a separating shell and an outside such that

* no nearest-neighbor edge joins the inside to the outside,
* both open sides have at most $(1-\delta)m$ occupied sites,
* for each query transcript the occupied subset of its shell has at most $2^{O_d(m^\alpha)}$ possibilities.

Start with an integer cube of power-of-two side $R=O(n+1)$ containing $V$. Side length counts lattice sites per axis. Maintain that the current cube contains at least $\delta m$ occupied sites. When $R\ge2$, enlarge it on every side by $R/2$ layers. Tile this enlarged cube by $4^d$ cubes of side $R/2$. Query their counts in lexicographic order. If one contains at least $\delta m$, descend to the first such cube and repeat. Otherwise stop. If $R=1$, use its one occupied site as shell, with empty inside. Here $\delta m\le1$, so removing one site suffices.

In the remaining case the enlargement contains less than $m/2$ occupied sites. The outer layers at sup distance $1,\ldots,R/2$ from the current cube are disjoint shells. Bisect this list repeatedly, retaining the half with smaller total occupied count, preferring the first in ties. Each decision uses two queries and the final shell has at most $2m/R$ occupied sites. The inside includes the current cube and is contained in the enlargement. This gives the stated balance. All sets are intersected with $V$.

The shell has at most $C_dR^{d-1}$ sites, while $R^d\ge\delta m$. Write $u=R/m^{1/d}$. If $u\le2$, enumerating all subsets costs $2^{O_d(m^\alpha)}$. For $u>2$ the logarithm of the number of choices of at most $2m/R$ sites is at most
$$
 O_d\left(\frac{m}{R}\log(2+R^d/m)\right)
 = O_d\left(m^\alpha\frac{\log(2+u^d)}u\right)
 = O_d(m^\alpha)
$$
by the elementary binomial sum bound, with just one option if $2m/R<1$. This proves all three properties.

## 2. A local signed expansion

Fix distinct start and target vertices in an induced lattice subgraph $V$. Select $m$ occupied vertices including both endpoints. On them choose directed nearest-neighbor edges. The start has indegree zero and outdegree one, the target the reverse, and other occupied sites have both degrees one. Unoccupied sites have no edges. Thus the configuration consists of a directed simple path and possibly directed cycles disjoint from it. Oppositely oriented uses of one edge are allowed in a two-cycle.

Give each occupied site a bit, constant across every chosen edge. Require zero at the endpoints. Define a permutation $\pi$ of **all** sites of $V$ by taking the outgoing edge at each bit-one site and the identity elsewhere. Weight the assignment by
$$
 (-1)^{\#\text{ bit-one sites}}\operatorname{sgn}(\pi).
$$
Marking an entire cycle of length $l$ contributes $(-1)^l(-1)^{l-1}=-1$. Summing over markings cancels every configuration with a cycle. The remaining sum counts each required path exactly once. Each site has only a bounded number of local states for fixed $d$, recording occupancy, bit, and incoming and outgoing directions when present. Compatibility of states can be tested on neighboring pairs.

## 3. Recursive evaluation

Fix one lexicographic order of host vertices. A subproblem has a remaining region, a required count $m$ of occupied sites, local state restrictions and prescribed counts on a list of vertex subsets. For the permutation sign it has ordered sets of remaining rows and columns, both subsets of its region in inherited order. Evaluate the sign of the remaining bijection between these ordered sets. Initially both sets are the entire host. Recursion maintains the following rule. Every removed row or column within the current region already has its permutation edge fixed to a previously processed site, enforced by its local restrictions. All other permutation edges yet to be fixed must give a bijection of the remaining rows onto the remaining columns.

Branch on the possible answers to the separator queries, running the deterministic procedure on those answers. Add each query and its answer to the prescribed counts. Discard inconsistent bounds, including any branch violating the proved balance or shell size estimates. Equivalently, require the total child sizes and shell occupancy to satisfy those bounds before recursing. A fixed configuration produces exactly one answer transcript.

For each branch enumerate the occupied subset of the shell and all states at those occupied sites. The other shell states are forced empty. Enforce compatibility within the shell and pass restrictions to its neighbors. Assign the local sign factors $(-1)$ for the shell's bit-one sites. Every still-unassigned permutation edge meeting the shell is now known, including incoming edges since the local state includes the predecessor. If a row or column was previously removed, its already assigned edge is checked but not reassigned. Reject conflicts. Remove all newly assigned rows and columns. Each remaining edge must be internal to one open side. Reject if either side has unequal numbers of remaining rows and columns.

For precision about signs, reorder the current rows into the newly assigned rows in increasing order, then the remaining inside rows, then the remaining outside rows, each in inherited order. Reorder columns by putting the images of those newly assigned rows first in corresponding order, then the remaining inside and outside columns in inherited order. Multiply by the signs of the two reorderings. The permutation matrix after these reorderings has three diagonal blocks, the identity and the two child bijections. Thus the factors just charged and the two recursive signs give exactly the parent sign. This computation does not guess a pairing of ports.

For every prescribed count including the total, subtract its known contribution on the shell and split the remainder between the two open sides in all possible ways. Pass each set intersected with the corresponding side and the specified share to the child. The split is unique on any complete configuration. Multiply child sums and the known signs, then sum over choices. When $m=0$ there is only the all-empty state to check against every restriction, count and remaining permutation requirement. This proves correctness by induction.

## 4. Cost and application

The depth is $O_d(\log(n+2))$ for $m\le n+2$. There are at most $O_d(\log^2(n+2))$ count constraints at a node. The query guesses and the splits of all counts therefore cost at most $2^{O_d(\log^3(n+2))}$ branches at that node. They can be checked and stored in polynomial space. The shell choices with local states cost $2^{O_d(m^\alpha)}$ by Section 1. At each child $m$ decreases by a constant factor. On every branch the sum of $m^\alpha$ is $O_d(n^\alpha)$, and the accumulated $O_d(\log^4(n+2))$ overhead is also $O_d(n^\alpha)$. Counting both children at each step adds at most a factor exponential in the depth. Depth-first traversal uses polynomial space. All intermediate integer bit lengths are polynomial since the host has polynomial size and the absolute sum is bounded by the number of local assignments, or by that bound times the number of branches. This proves the bit estimate.

Apply the algorithm in the radius-$n$ box with $m=n+1$, summing over possible targets. To obtain $b_n$, for each target with first coordinate $h>0$ keep just the origin and sites with first coordinate in $[1,h]$. Both operations preserve the complexity bound. In particular the method avoids assuming that a separator of the entire box is small.

## 5. Certified accuracy

Here is the quantitative unfolding argument in the conventions above. Concatenating strict-start bridges proves $b_j\le\mu_d^j$ by repetition. Submultiplicativity gives $\mu_d^n\le c_n$.

For a positive half-space walk of length $j$ (strictly positive first coordinate after time zero), cut at the last maximum of that coordinate, then the last minimum on the remaining walk, and so on until finished. The successive spans are positive strictly decreasing integers of sum at most $j$. Reflect the negative-going pieces in the first coordinate. They concatenate to a strict-start bridge. Given the ordered spans, the cuts are the last visits to the successive cumulative levels, so the original walk is recovered. The number of possible lists for $j>0$ is at most
$$
 e^{tj}\prod_{s\ge1}(1+e^{-ts})\le e^{tj+1/t}\le e^{2\sqrt j}
 \quad(t=1/\sqrt j).
$$
Use the empty list at zero. Cut a general walk at its first minimum of the first coordinate. Reverse its prefix to get a positive half-space walk. Prepend a positive first-coordinate step to the translated suffix to get another. Their lengths add to $n+1$. Unfold both and concatenate. Given the split time the two unfolded bridges are recovered by length. Therefore
$$
 c_n\le (n+1)e^{2\sqrt{2(n+1)}} b_{n+1}.
$$
In particular
$$
 b_{n+1}^{1/(n+1)}\le\mu_d\le c_n^{1/n},\qquad
 \log\frac{c_n^{1/n}}{b_{n+1}^{1/(n+1)}}
 \le \frac{\log(n+1)+2\sqrt{2(n+1)}+\log(2d)}{n}.
$$
Both endpoints are at most $2d$. Taking $n=O_d(\epsilon^{-2})$ sufficiently large and rounding both roots outward by rational bisection gives the advertised time and space.

## Context and finite checks

The unfolding goes back to Hammersley and Welsh. See also [Hutchcroft](https://arxiv.org/abs/1708.09460). For related counting methods see [determinants and bounded treewidth](https://arxiv.org/abs/1211.1505), [small patterns in planar graphs](https://arxiv.org/abs/1904.11285) and [counting cycles in planar graphs](https://arxiv.org/abs/2208.09948). The geometric argument here uses the occupied volume and the lattice shell bound, with no planarity requirement. The signed expansion draws on the distinction between matching layers and chronological states in *Layer-matching circuits versus chronological walk states*. The subset-count records specify which adaptive decisions can be recovered after separating the regions.

[Finite checks](separator_checks.py) test the separator, the cancellation, and the row and column signs. They are independent small-instance checks. They do not constitute a full implementation of the asymptotic counting algorithm or a verification of its running time.
