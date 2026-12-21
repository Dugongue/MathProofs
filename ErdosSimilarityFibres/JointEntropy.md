# Simultaneous avoidance of coordinatewise choices by local entropy

Here is a version of the finite routing argument in which each point of the pattern may be chosen independently. In the classical similarity problem there is one scale parameter shared by all points. Even if the number of available choices at each coordinate grows without bound, one can sometimes defeat *all* the resulting sequences at once.

**Theorem 1.** Let $b_i>0$, $b_{i+1}\le b_i/16$. Let $F_i$ be arbitrary nonempty finite subsets of $[1,2]$. Suppose
$$
 \log (b_i/b_{i+1})\le(\log\log i)^{1/2},\qquad |F_i|=o(\log\log\log i)
$$
eventually. The exponent $1/2$ can be replaced by any fixed exponent between zero and one.

For each $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ such that for every $x\in E$ and every real $t\ne 0$,
$$
 E\cap(x+t b_i F_i)=\varnothing
 \quad\text{for infinitely many }i.
$$
In particular, one $E$ avoids all nonconstant affine copies of all tails of every sequence $(b_i f_i)$ with $f_i\in F_i$. Indeed a copy in $E$ would have its limit in $E$.

For example take $b_i=16^{-i}$ and any $2+\lfloor\sqrt{\log\log\log(i+20)}\rfloor$ equally spaced points across $[1,2]$ at each level. The missing shells become progressively finer meshes. The assertion concerns the sampled points, with no claim that whole intervals are missed.

The proof follows the geometric-sequence routing construction of OpenAI as explained by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454) and its [extension to adjacent ratios bounded below](https://arxiv.org/abs/2610.11449). Compare the growing logarithmic gaps and superexponential results reported as aiXiv 2610.01475 and 2610.02448 in the [problem index](https://aixiv.online/problems/erdos-120). The point here is the uniformity over a family. Taking a union of separately constructed null exceptional sets would not justify it.

## 1. A test for an arbitrary family of patterns

Take the same $b_i$ with only the factor 16 condition, and let $\mathcal V$ be any nonempty family of sequences $v$ of nonempty finite sets of real displacements with
$$
 b_i\le |w|\le 4 b_i\quad(w\in v_i).
$$
For each large integer $N$ consider $N$ consecutive indices $[N,2N-1]$. Let $L_N$ bound the size of each $v_i$ in these indices uniformly over the family. For a collection of pairwise disjoint index intervals $J_k=[a_k,c_k]$ in this block, use the distance
$$
 \max_k\max_{i\in J_k}d_H(v_i,v_i')/b_{c_k},
$$
where $d_H$ is Hausdorff distance. Write $H_N((J_k))$ for the log covering number of $\mathcal V$ in this pseudometric at radius $N^{-3}$ with representatives in $\mathcal V$. This counts all the windows *jointly*. A shared parameter is charged only once.

**Theorem 2.** Suppose that along some $N\to\infty$,
$$
  \beta_N=\max_{(J_k)}\frac{H_N((J_k))}{\max_k |J_k|}
 \quad\text{satisfies}\quad
 \beta_N\,C^{L_N}=o(\log\log N)
$$
for each fixed $C>1$, with $L_N=o(\log\log\log N)$, where the maximum is over nonempty collections of at most $\log\log N$ disjoint intervals of length at least $\sqrt N$. For every $\eta>0$ one compact $E\subset[0,1]$ of measure greater than $1-\eta$ satisfies
$$
 x\in E,\ v\in\mathcal V
 \quad\Longrightarrow\quad (x+v_i)\cap E=\varnothing
 \text{ for infinitely many }i .
$$
The conclusion also holds if the family is a countable union of families satisfying the test, possibly for different sequences $b_i$ and different subsequences of $N$.

**Parameters.** Fix a desired loss $0<\varepsilon<1$, put $\tau=\varepsilon/10$, and take
$$
 M=\lfloor(\log\log N)/4\rfloor,\qquad
 d=\lceil 2^{M}\log(1/\tau)\rceil,\qquad
 g=\lceil 10\log N\rceil.
$$
Use a full ordered tree of depth $d$ with $M$ children at each internal vertex. List edges in preorder, each edge immediately followed by its child subtree before the next sibling. Give the edges disjoint consecutive windows of indices in this order, leaving $g$ unused indices between successive windows. At a vertex of height $h$ (distance to a leaf), every outgoing edge has window length $r_h$. Put $r_1=\lceil\sqrt N\rceil$ and choose $r_h=r_1+g+\sigma_{h-1}$ for $h\ge2$, where $\sigma_j$ is the total span in indices of a subtree of height $j$, including internal gaps.

Since $\sigma_1\le M(r_1+g)$ and $\sigma_h\le M(r_h+\sigma_{h-1}+2g)$, we have $\sigma_d\le (5M)^d(r_1+g)=N^{1/2+o(1)}$. Indeed $d\log(5M)=o(\log N)$. Start the first window at $N$. For large $N$ the entire tree fits. An edge window and all windows below it lie in one interval of length at most $2r_h$, including gaps.

**Grids.** The grid for an edge with window ending at $j$ has half-open cells of length $b_j/8$ with a boundary at zero. Discard from $[0,1]$ the points within $2N^{-3} b_j$ of any such boundary for each edge. This costs $O(N^{-2})$ since there are fewer than $N$ edges and $b_j\le 1$ for large $N$. A remaining point $x$ belongs to the same cell as every point in $x+v_i$ in every grid preceding the window containing $i$, because $4\cdot16^{-g}<N^{-3}$. For fixed $v$, within a window ending at $j$ the sets $x+v_i$ for different $i$ occupy disjoint collections of cells on its grid and every later grid and none shares the cell of $x$. Indeed the magnitudes of successive displacements decrease by at least a factor of four and the least is at least $b_j$.

**Random tests.** Give each of the first $M-1$ outgoing edges at each vertex a separate table of independent fair bits indexed by its grid cells. At each leaf give an independent table of Bernoulli bits of mean $\tau$, indexed by the grid of its incoming edge. All tables are mutually independent. One may restrict to cells meeting $[-1,2]$ for large $N$. For a point $z$ start at the root and at each vertex choose the first edge showing one at $z$, defaulting to child $M$ if all show zero. Mark $z$ when its leaf bit is one. The expected measure of marked points in $[0,1]$ is $\tau$.

At a fixed remaining $x$ reveal only the selector bits read along its path, stopping at the first one at each vertex or after $M-1$ zeros. The probability of never defaulting is
$$
 (1-2^{1-M})^d<\tau.
$$
Condition on any such transcript with a first default at a vertex $U$ of height $h$. Write $r=r_h$. For each child $k<M$ test the displacements from its edge window $W_k$. Each point in $x+v_i$, $i\in W_k$, follows the path of $x$ to $U$ and rejects every earlier sibling there, by the grid stability just proved. If it sees one on edge $k$ and a one at the leaf reached inside child $k$, it is marked.

Let $J_k$ be the interval comprising $W_k$ through the end of its subtree, $1\le k<M$. Fix a single representative $v$ in a joint cover. For a given $i\in W_k$ require **all** points in $x+v_i$ to see a one on edge $k$ and a terminal one in that subtree. Conditional on the transcript, the probability of this event is at least $(\tau/2)^{L_N}$. The selector entries at these positions on edge $k$ are fresh and number at most $L_N$. After conditioning on selectors, at most $L_N$ independent terminal ones suffice. Coincidences within a single set can only help. These events for different $i$ are independent under the original transcript conditioning. Within each child the sets read disjoint cells in every grid they might use, and different children use independent tables.

The probability that some representative has no such success is therefore bounded by
$$
 \exp\big(2r\beta_N-(M-1)r(\tau/2)^{L_N}\big)<\tau
$$
for all sufficiently large $N$. This estimate is uniform over transcripts having a default. If every representative succeeds, a member of the family covered by that representative also has a missing shell after the deletions. Indeed use the successful index $i\in W_k$. Each point of the actual shell is within $N^{-3} b_{c_k}$ of some point of the representative shell where $c_k$ is the end of $J_k$. If the actual point lies in $[0,1]$ and survives the grid boundary deletion then both points agree in all grid cells used by the local test. The actual point reaches $U$ and rejects all preceding children there by stability. Hence it too is marked.

Delete the boundaries, the marked points and the centers $x$ with no default or a failed representative test at the first default. This is measurable since the tests use finitely many representatives per vertex. By integration the expected cost is at most $O(N^{-2})+3\tau<\varepsilon$. Take a realization below budget and enlarge the deletion to a relatively open set still below budget. Repeating on disjoint blocks with summable losses totaling less than $\eta$ proves Theorem 2. A further summable division deals with countable unions.

## 2. Applications

**Proof of Theorem 1.** Group scales into $2^j\le |t|\le2^{j+1}$. For each fixed $j$ use Theorem 2 with reference lengths $2^j b_i$ and $v_i=t b_i F_i$. On each sign a mesh for $t/2^j$ with step
$$
 (2N^3)^{-1}\min_k b_{c_k}/b_{a_k}
$$
suffices for the entire joint cover. Hence writing $r_*=\max_k|J_k|$ gives
$$
 H_N((J_k))\le O(\log N)+r_*\max_{N\le i<2N}\log(b_i/b_{i+1}).
$$
Now $C^{L_N}=(\log\log N)^{o(1)}$ for every fixed $C$, and $r_*\ge\sqrt N$. This proves the assertion including the alternative exponents.

**Factorial scales.** Even where the ratio hypothesis fails one can use the same proof with a thinner set of dilations. Take $b_i=1/i!$ for $i\ge16$. Let $S\subset[1,2]$ consist of the numbers
$$
 1+\sum_{h=16}^\infty e_h/h!,\qquad
 0\le e_h<\lfloor\exp(\sqrt{\log\log h})\rfloor,\quad e_h\in\mathbb Z.
$$
For each $j\in\mathbb Z$ take $t\in\pm 2^j S$. For $r_*\ge\sqrt N$ the required mesh above is at least $(2N^3)^{-1}(2N)^{-r_*}$. Truncating after $10r_*$ digits gives error at most $1/(10r_*)!$ by the factorial expansion tail bound. This is smaller than the required mesh for large $N$ since the final $5r_*$ factors are at least $\sqrt N$. Thus
$$
 H_N((J_k))=O(r_*\sqrt{\log\log N}).
$$
The same bound on $|F_i|$ as in Theorem 1 still works. In fact the multiplicative constants in the entropy bound can depend on the family, so each fixed finite sum or difference of dilations from these sets works too after restriction to a dyadic band. Indeed for a sum of a fixed number of terms with fixed dyadic factors, truncations give a product cover with the same order of log cardinality. Choose one actual representative per nonempty tuple of prefixes in the band. This increases the tail bound by at most a fixed factor.

The available parameter entropy here is superlinear in the digit count. At resolution $1/(3r!)$ the truncated sums through $r$ are mutually separated by at least $1/r!$, with log cardinality of order $r\sqrt{\log\log r}$. This illustrates why counting representatives once across many windows matters. The argument does not cover the whole interval of factorial dilations, nor does it establish nonuniversality for arbitrary infinite sets.
