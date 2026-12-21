# Avoiding sequences with vanishing logarithmic density

For a set $A$ of positive numbers accumulating at zero put
$$
 S(A)=\{j\ge1:A\cap(2^{-j-1},2^{-j}]\ne\varnothing\},\qquad
 d_A(N)=\sup_{L\ge1}\frac{|S(A)\cap[L,L+N)|}{N},
$$
with integer indices. All logarithms without subscripts are natural.

**Theorem.** Suppose
$$
                    \limsup_{N\to\infty} d_A(N)\log\log N=\infty.
$$
Given $\eta>0$ there exists a compact $E\subset[0,1]$ of measure greater than $1-\eta$ such that for every $x$, every $s\ne0$, every $\alpha>0$, and every $C<\infty$, there are arbitrarily small $a\in A$ for which
$$
             [x+sa-Ca^{1+\alpha},x+sa+Ca^{1+\alpha}]\cap E=\varnothing
$$
when $C\ge0$. In particular the one set excludes all nondegenerate affine copies and all images under maps with nonzero derivative at zero and a power-saving first-order remainder there.

For example one can take $a_n=2^{-\lfloor n\sqrt{\log\log(n+10)}\rfloor}$. Here the ratio tends to zero, the occupied indices have zero upper Banach density since successive gaps tend to infinity, and the initial segments already give the required limsup. The result leaves open general sequences, including the doubly exponential pattern.

We use the selector tree from OpenAI's geometric case, as presented by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454), and the scale separation idea of [Jiang and Xi](https://arxiv.org/abs/2610.11449). Their adjacent-ratio hypothesis gives bounded gaps of occupied indices. Here a density increment makes room for the whole tree inside a single irregular block. The costs of finding the block and of navigating its missing levels are included below.

## Finite deletion lemma

Work modulo one. Fix $0<p<1/10$, $0<\delta\le1$ and integers
$$
 M=\lceil 1000/(p\delta)\rceil,\quad
 d=\lceil 2^{M-1}\log(1/p)\rceil,\quad B=2M,\quad
 K=\sum_{h=1}^d M^h .
$$
Take $g=\lceil\log_2(1000K/p)\rceil$. Use the complete ordered $M$-ary tree of height $d$. Each edge has an integer interval of length $r$ starting at $u\ge10$, all siblings having the same length. The intervals are disjoint in preorder. Require that the edge and all its descendants lie in $[u,u+2r)$. On each edge use probes with indices $j$ in its interval, omitting its first $g$ levels. Each probe is a positive displacement in $(2^{-j-1},2^{1-j}]$. On the same edge require index gaps of at least three. Probe lists may depend on a parameter, with at least $\delta r/12$ probes on each edge for every parameter.

Use the grid of depth $u+r+5$ at that edge (dyadic cells on the circle). For fixed center $x$, an outgoing edge's record consists of the indices and the cells of the translated probes at depth $u+2r+5$. Assume here that the parameter set is finite or that the probe lists have fixed indices and vary continuously on a separable metric parameter space. Suppose at each vertex the **joint** record of all its outgoing edges takes at most $\exp(10r)$ values as the parameter varies. Assume also $e^{-10r}<p$.

Then one can delete an open set on the circle of measure at most $5p$ meeting either the center or at least one translated probe for every center and parameter. More precisely, for each center outside a fixed open exceptional set, one translated probe lands in a common union of half-open grid cells for finite parameter sets, or their closures in the continuous case. If the largest depth used by any edge is $D$, all those cells may be enlarged by radius $p\,2^{-D-2}$ within the same bound.

**Proof.** Each edge except the last sibling has independent fair selector bits on its cells. A point takes the first outgoing edge reporting one, or the last by default. At its leaf a terminal table on the incoming edge grid rejects it independently with probability $p$ per cell. All tables are independent. The set of rejected points has expected measure $p$ by conditioning on selectors.

Exclude centers within $2^{1-u-r-g}$ of the boundaries of any edge grid. The total measure lost is at most $128 K 2^{-g}<p$. Later probes cannot then change the center's decision at an earlier queried edge. Expose for each selector only the entry at the center. The probability the center takes no default step is $(1-2^{1-M})^d\le p$.

At the first default vertex consider the probes on each nondefault outgoing edge. For each of these probes the path has already reached this vertex and declined the earlier siblings. This follows because on the path above the vertex every chosen child is nondefault and all selectors needed for these decisions precede the probe edge. The probe can therefore cause rejection by activating its own selector and reaching a rejecting terminal within that child subtree. On its own edge each probe has a cell distinct from the center's and all the other probes' cells by the gap and displacement bounds. This distinction persists at all finer grids. Consequently for a fixed record the tests are independent with probability $p/2$ each, even after the center exposures. The child subtrees use disjoint tables, and within a subtree all test addresses avoid the exposed entries. Every test outcome is determined by the record and the tables since all relevant grids are coarser than or equal to the record grid. Failure on some record thus costs at most
$$
           \exp(10r-p(M-1)\delta r/24)<p.
$$

The exceptional set of centers can be taken measurable by using a countable dense parameter subset when probes vary continuously, or finite parameter lists. For the continuous case first restrict to the countable subset, include the geometric exceptions and all centers with no default, and pass to the closure of the rejected cells for the remaining parameters. The conclusion in this case uses the enlarged open cells, with the pre-enlargement assertion interpreted using closed cells. This covers both applications below. More generally the same estimate holds whenever the failure set is measurable.

Averaging gives a realization with measure of rejected cells plus exceptional measure at most $4p$. The rejected set is a union of depth-$D$ cells. Its open enlargement costs at most $p/2$ extra, and the exceptional set can be covered by an open set at extra cost below $p/2$. This proves the lemma.

## Finding the tree

Suppose $S\subset\mathbb N$ occupies a fraction at least $\delta$ of a block of length $N$ beginning at index at least ten. Let
$$
 l=d+\lceil4Bd/\delta\rceil+2,\qquad
 R=\left\lceil (1000/p)(M+g+1)^2\right\rceil .
$$
If $N\ge 4 B^l R/\delta$, one can embed the required tree with $r\ge R$ and enough probes of the form $s a_j$, $1\le s\le2$, where $a_j\in(2^{-j-1},2^{-j}]$ is fixed for every $j\in S$.

First trim the length to a multiple of $B^l$ while retaining at least $3\delta/4$ density. At a node divide the available interval into $B$ consecutive equal blocks. If one block has density below the current density minus $\delta/(4d)$, some other block has density at least the current density plus $\delta/(4dB)$. Move into this latter block and retry the same node. Otherwise pair the successive blocks, using the first in each pair as an edge and the second for that child subtree. At every step along any path the density remains at least $\delta/2$. The total downward loss is at most $\delta/4$, and the total upward gain is at most one since the starting density exceeds this loss. Thus at most $4dB/\delta$ retries occur, and there are enough levels. The placement has the order and span properties in the lemma.

On each edge discard its first $g$ indices and take a largest residue class modulo three among the remaining occupied levels. This retains at least $\delta r/12$ indices. For fixed $x$ each record coordinate changes at most $2^{2r+6}+2$ times as $s$ goes from one to two, by counting crossed grid boundaries, including wraparound. Thus even counting boundary parameters separately the number of records at a vertex is at most
$$
        1+2 M r(2^{2r+6}+2)\le\exp(10r)
$$
by $r\ge R$.

In particular there is a constant $C_p$ such that the size hypothesis holds as soon as $\delta\log\log N\ge C_p$. Indeed $M=O_p(1/\delta)$, $\log d=O_p(1/\delta)$, $\log g=O_p(1/\delta)$, and $\log l=O_p(1/\delta)$. Thus $\log\log(4B^lR/\delta)=O_p(1/\delta)$. This includes the cost of all density increments.

## Perturbations and a single compact host

First fix $\alpha>0$, $C>0$, and $1\le s\le2$. We construct a single periodic deletion for the entire scale band. Choose arbitrarily large $N$ with $d_A(N)\log\log N$ arbitrarily large. In a maximizing interval remove the first $\lfloor d_A(N)N/4\rfloor$ indices. Subdivide the rest into intervals of length $L=\lfloor\sqrt N\rfloor$, omitting a final remainder. At least one has density at least $d_A(N)/2$ since the discarded total is at most $d_A(N)N/4+L$. Write $J$ for its first index. We have $J/L\to\infty$ and the density times $\log\log L$ can be arbitrarily large. Apply the lemma inside this interval, where $D\le J+L+5$. Every permitted perturbation of a selected probe has magnitude at most
$$
               C2^{-(1+\alpha)J}<p\,2^{-(J+L+5)-2}
$$
for sufficiently large $N$. Hence either the base or some entire permitted perturbation interval is deleted. The first selected index can be required to exceed any given bound.

To cover arbitrary scales take bands $2^k\le |s|\le2^{k+1}$, integers $k$, and reflect and dilate the open sets by $\pm2^k$, using the corresponding adjusted error constant $2^{-k}C$. On $[0,1]$ each such deletion costs at most $5p\max(1,2^k)$ by periodicity. Use countably many tests with $C$ a positive integer, $\alpha$ a positive reciprocal integer, and arbitrarily late starting thresholds. Assign each test a positive $p<1/10$ making the total cost less than $\eta$. Take the compact complement in $[0,1]$. A base outside this compact set automatically has all sufficiently late perturbations outside, and a base inside it must pass every test by losing an entire perturbation interval. This proves the theorem.

### Arbitrary prescribed modulus at positive upper density

If $\limsup_N d_A(N)>0$, the error $Ca^{1+\alpha}$ can be replaced by $Ca\omega(a)$ for any fixed function $\omega(a)\to0$ with nonnegative values. Indeed for each fixed test one may choose a sufficiently large but **fixed** length $L$ exceeding the tree threshold for half a fixed positive density witness. There are length-$L$ intervals arbitrarily far out at this reduced density, by partitioning the arbitrarily long witnessing intervals and ignoring the fixed initial segment. Then $C\sup_{a\le2^{-J}}\omega(a)<p\,2^{-L-7}$ as needed.

The hypotheses concern one prescribed $A$ at a time. A different construction below handles whole families of ratios simultaneously.
