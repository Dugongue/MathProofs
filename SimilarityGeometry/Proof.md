# Sharp counts of missing blocks for families of contracting trajectories

We study simultaneous avoidance in the Erdős similarity problem. We allow trajectories in Euclidean space to turn, their radii to vary with an entire symbolic word, and the choice among finitely many alternatives to change at each index. A single large compact set forces every trajectory, at every base point in the set, to miss it on many whole blocks in the same logarithmic windows. The number of disjoint missing blocks can be prescribed up to any sublinear rate. A positive linear rate is impossible even for one fixed geometric sequence.

The proof uses the finite routing construction of OpenAI, as presented by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454). See also [Jiang and Xi](https://arxiv.org/abs/2610.11449) for null sequences with adjacent ratios bounded below. We use physical scales and simultaneous alternatives as in *Simultaneous missing blocks in the Erdős similarity problem*. We give the full argument, including a covering criterion that permits nonparametric families, and applications to products of matrices. The unrestricted conjecture for arbitrary infinite sets is open here.

## 1. Trajectories and their covering numbers

Use the maximum norm on $\mathbb R^d$. Fix $B\ge2$ and a positive integer $K$. A trajectory consists of real numbers $s_n$ increasing to infinity and $K$ vectors $u_{n,i}$ at each positive integer $n$, with
$$
 B^{-1}\le s_{n+1}-s_n\le B,\qquad
 B^{-1}\le\|u_{n,i}\|\le B .
$$
Its displacements are $2^{-s_n}u_{n,i}$. Consider a family of such trajectories with $s_1$ bounded above. At an integer level $m$ above this bound, start each trajectory at its first $s_n\ge m$. Let $\mathcal W_{m,L}$ consist of the next $L$ entries including this first one, recording $(s_n-m,(u_{n,i})_{i=1}^K)$ at each index. Use maximum distance over all recorded components.

Assume there is a constant $D<\infty$ such that for every fixed $\delta>0$, uniformly for all such $m$ and integers $r\ge\delta L$,
$$
 \log N(\mathcal W_{m,L},2^{-r})\le Dr+o_\delta(L)
 \quad (L\longrightarrow\infty).
\tag{1}
$$
Here $N$ counts balls covering the displayed family, centered in it, and logarithms are natural. The same $D$ must work for arbitrarily small fixed $\delta$. In particular, a subexponential number of discrete records can be combined with a bounded number of real parameters of subexponential sensitivity.

**Theorem.** Prescribe $0<\eta<1$, a nonnegative sequence $\rho_j\to0$ and nonnegative integers $g(N)=o(N)$. There is a compact $E\subset[0,1]^d$ of volume greater than $1-\eta$ with the following property. For each positive integer $H$ there are pairwise disjoint windows $[m,m+N]$ with $m,N\to\infty$, common to all trajectories and base points. In each window, for **every** trajectory and **every** $x\in E$, at least $g(N)$ disjoint blocks of $H$ consecutive indices have all $s_n$ in that window and satisfy
$$
 E\cap\left(x+2^{-s_n}\big(u_{n,i}+[-\rho_m,\rho_m]^d\big)\right)=\varnothing
 \qquad\text{for every index in the block and every }i.
\tag{2}
$$
The blocks themselves may vary. The widths $N$ can be selected from any prescribed unbounded set of positive integers. Countably many families satisfying (1) can share the same $E$, using their own windows.

In particular, even if a trajectory is selected after seeing $E$, a sequence approaching $x$ cannot stay in $E$ by changing alternatives or making the indicated errors. If the base is outside $E$, eventual avoidance follows from closedness.

## 2. One window

Fix $H$ and a deletion budget $0<4p<1$. We construct one arbitrarily late window of any sufficiently large width $N$, using measure less than $4p$. Constants below may depend on the fixed data and $p$.

Choose integers $A,F$ with $A>10+\log_2 B$ and $F>10A+4B(H+1)$. An interval $[a,a+r]$ of logarithmic scales will supply blocks from a representative trajectory. At target levels
$$
 a+r/3+jF\quad (0\le j<\lfloor r/(4F)\rfloor)
$$
use the first index at or beyond the level and the following $H-1$ indices. For large $r$ all the selected scales are between $a+r/3$ and $a+3r/4$. Different blocks are disjoint, and the norms of the displacements in a later block are at most one quarter of every norm in an earlier block. This follows from the gap bound, since consecutive targets are separated by $F$ and a block reaches at most $BH$ beyond its target. Thus on cubes of side $2^{-(a+r)}$, the representative points of distinct blocks use disjoint cells and none uses the cell of the base, for large $r$.

### Layout and gates

Choose an integer $M\ge2$ shortly. Choose an integer $h_0$ so large that
$$
 (1-2^{-M})^{h_0}<p/2.
$$
Use a full tree of height $h_0$ with $M$ ordered children at every internal node. Write $h$ for height above the leaves. Each edge out of height $h$ receives an interval of integer length
$$
 r_h=(4M)^{h-1}R.
$$
List the edges in depth-first order, an edge before its entire subtree and that subtree before its next sibling. Place their intervals consecutively starting at $m$. Their total length is $C R$ for an integer $C$ determined by the tree, so take $R=\lfloor N/C\rfloor$. The interval of an edge out of height $h$, together with its subtree, has length at most $2r_h$, by summing the geometric series with ratio $1/4$. In particular, all used scales lie in the chosen window.

For each edge $e$ with interval $[a,a+r_h]$ use the dyadic grid of side $2^{-(a+r_h)}$ in $\mathbb R^d$. Place an independent fair bit on each relevant cell of this grid, separately for each edge. At an internal node a point takes the first edge with bit one at its cell. If all bits are zero the point takes the last edge by default. Call the first such node on its route its stopping node for testing purposes. The route itself continues to a leaf. A point reaching a leaf is deleted when a further independent mark of probability $p$ is present at its cell of the last edge grid, separately for each leaf. All marks and bits are mutually independent. It suffices to use cells meeting $[-2,3]^d$ by taking $m$ sufficiently large. Write $U$ for the deleted part of the unit cube. Its expected volume is at most $p$.

At every grid remove also from the unit cube the layer within $2^{-R/8}$ times its mesh of a grid boundary. Their union $Z$ has volume $o(1)$ as $N\to\infty$ since the tree is fixed. This deterministic deletion will allow a constant margin in every test.

### Testing the representatives

Fix $x\in[0,1]^d\setminus Z$ and expose only the gate bits of its own cells on all edges. The probability that $x$ has no stopping node is less than $p/2$. Otherwise fix its stopping node, of height $h$. Put $r=r_h$. Use (1) with
$$
 L=\lceil B(N+2)\rceil+2,\qquad r'=4r
$$
in place of $L,r$ there. These records reach the end of the window. The ratio $4r/L$ is bounded below by a positive constant after the tree is fixed. The number of representatives is at most
$$
 \exp(4Dr+o(r)).
\tag{3}
$$
Indeed the error $o_\delta(L)$ is $o(r)$ for this fixed tree. The representative net can depend on $m,N,h$.

For each representative use the blocks described above on all $M$ edges at the stopping node. For a block on edge $e$, require all its $KH$ representative points, translated by $x$, to have bit one on $e$ and then to reach a marked leaf in that subtree. These points follow exactly the decisions of $x$ leading up to the stopping node and reject its earlier siblings. Indeed all grids used for those decisions end at or before $a$, while the points are at distance at most $B2^{-a-r/3}$ from $x$, within its boundary margin. The bit on $e$ and every subsequent bit read by these points are outside the exposed cells of $x$, by separation on $e$ and refinement of the grids.

Conditional on the exposed bits, each block passes with probability at least
$$
 \alpha=(p/2)^{KH}.
$$
Indeed the first gate requirement costs at most $KH$ fair bits. Conditional on all routing choices the leaf requirement costs at most $KH$ independent marks. Sharing a cell within a block can only reduce either number. For a fixed representative the tests are independent between blocks. Blocks at the same edge use disjoint cells from that edge onward, and those at different edges use disjoint subtrees for their random choices.

There are at least $Mr/(5F)$ tests for large $N$. By the elementary Chernoff bound, the probability of fewer than $\alpha Mr/(10F)$ passes is at most $\exp(-\alpha Mr/(40F))$. Choose $M$ initially so large that $\alpha M/(40F)>4D+1$. By (3) the conditional probability of failure for any representative is $o(1)$, uniformly in the stopping node, $m$ and $x$. Hence the set $V$ of bases outside $Z$ without a stopping node or failing at some representative has expected volume less than $p$ for large $N$. This is a measurable set since all tests involve finite lists and half-open cells.

Take a realization with $|U\cup V\cup Z|<4p$, which exists by the expectation bounds. Delete this union.

### Passing to all trajectories

At any remaining base $x$, use the representative within $2^{-4r}$ of the actual trajectory at the height of its stopping node. The chosen indices on the representative still lie inside the corresponding intervals for the actual trajectory, by the unused margins. Take $m$ sufficiently late, after $N$ is fixed, that $\rho_m\le2^{-4N}$. The distance from any point in the corresponding box of (2) to its representative point on an edge starting at $a$ is at most
$$
 C_B\,2^{-a-4r}.
$$
This follows by varying both the exponent and the normalized vector by at most $2^{-4r}$, then allowing the stated error. All grids read by that representative end by $a+2r$. Thus the distance is less than the deleted boundary margin at every grid read, for large $R$. If the actual point survived, its distance from each boundary would exceed this margin, so it must follow the same route to the same marked cell as the passing representative. This contradicts survival. There are at least $\alpha MR/(10F)$ passing blocks, more than $g(N)$ for sufficiently large $N$.

This finishes the one-window proof. Run it with a summable sequence of budgets totaling less than $\eta$, taking every family and $H$ infinitely often, with widths increasing and starting scales beyond the preceding windows. Take a compact subset of the remainder of measure greater than $1-\eta$. All missing-block assertions persist. $\square$

## 3. Sharpness of the rate

Consider even the fixed displacements $2^{-n}e_1$ with $H=K=1$, where $e_1$ is the first coordinate vector. If a measurable $E$ has positive finite volume, then
$$
 \frac1N\int_E
 \#\{m\le n\le m+N:x+2^{-n}e_1\notin E\}\,dx
 \le\frac{N+1}{N}\sup_{n\ge m}|E\setminus(E-2^{-n}e_1)|\longrightarrow0
$$
as $m\to\infty$, by continuity of translations in $L^1$. Thus on common late windows no positive linear lower bound can hold even almost everywhere in $E$. Requiring avoidance of boxes only makes the demand stronger.

## 4. Products with arbitrary symbolic order of low complexity

Fix a finite alphabet. For each $L$ prescribe a collection of words of length $L$ of cardinality $\exp(o(L))$ as $L\to\infty$. Allow all infinite words whose length-$L$ factors belong to the prescribed collection for every $L$. One may also vary the collections, provided their union at each length satisfies the same bound.

Assign an invertible contracting similarity $A_j=\lambda_j O_j$ to each letter, with $0<\lambda_j<1$ and $O_j$ orthogonal. For any allowed word $j_1j_2\ldots$ put
$$
 v_n=A_{j_n}\cdots A_{j_1}v_0,\qquad v_0\ne0 .
$$
Allow a menu of displacements $T_i v_n$ with arbitrary invertible linear maps $T_i$ and $K$ arbitrary but finite. One compact $E$ as in the theorem works simultaneously for every such assignment, starting vector, word and menu. Use $s_n=-\log_2|v_n|_2$, with Euclidean length in this formula, and $u_{n,i}=T_i v_n/|v_n|_2$.

To see this, exhaust the continuous data by countably many bounds keeping the contraction ratios away from zero and one, the starting length away from zero and infinity and the maps and inverses bounded. This gives uniform trajectory bounds within each class. At a window start, keep the first direction, first logarithmic offset in $[0,B]$, matrices and the following word of length $L-1$. For fixed word the records vary at most $O(L)$ times the change in the continuous data, by telescoping products of orthogonal matrices and adding logarithmic increments. Bounded subsets of a fixed finite-dimensional space have nets of cardinality at most $(C L 2^r)^D$ at the required precision, with constants adjusted to take centers in each realized parameter set. The word count contributes $\exp(o(L))$. This proves (1).

A second example uses arbitrary strictly positive matrices, all of whose row sums are less than one, in place of the similarities. Start with a strictly positive vector and use $s_n=-\log_2\|v_n\|$ and $u_{n,i}=T_i v_n/\|v_n\|$. The matrix entries may be restricted to be at least $c>0$, row sums at most $1-c$, by another countable exhaustion. Each norm ratio then lies in $[c,1-c]$. Every normalized direction after one step has entries at least $c$. Changing matrix entries and the initial normalized direction in a window by at most $h<c/2$ changes every subsequent coordinate by a multiplicative factor between $(1-h/c)^{L+1}$ and $(1+h/c)^{L+1}$, by positivity. Thus for $Lh$ small the logarithmic sizes and normalized directions change by $O_c(Lh)$, proving the same covering estimate. No invertibility of these positive matrices is needed.

For instance the allowed words can include all binary words read from arbitrary rotations of the circle with an arbitrary interval as observation set. In a length-$L$ window the starting phase, rotation angle and interval endpoints range over a bounded four-dimensional box. Membership comparisons are determined by signs of $O(L^2)$ affine forms obtained by subtracting an endpoint and an integer from the successive lifted phases. The resulting arrangement has polynomially many faces in fixed dimension, including the boundary faces, by the hyperplane arrangement bound. This gives one common collection of polynomial size. Independent alterations of letters in at most $b(L)=o(L)$ positions per length-$L$ factor still give subexponential size by the binomial bound.

In either matrix example the same conclusion excludes nonlinear images $x+f_i(v_n)$ whenever $f_i(0)=0$, the linear parts $T_i$ are invertible and the errors obey
$$
 \|f_i(v)-T_i v\|\le C\|v\|\omega(\|v\|)
$$
near zero, for any prescribed nondecreasing modulus $\omega$ tending to zero. Indeed in the window the normalized errors are at most $C\omega(2^{-m})$, so include each positive integer bound on $C$ among the countably many choices of error sequence. This last statement uses the theorem for countably many prescribed error sequences by the same budget allocation. The rate of convergence cannot be dropped altogether. At a density point $x$ of a compact set of positive volume, the distance of $x+2^{-n}e_1$ from the set is $o(2^{-n})$, since a contrary subsequence gives empty cubes of fixed relative size. Thus for the fixed geometric sequence some vanishing relative error always permits an entire tail to stay in the set.
