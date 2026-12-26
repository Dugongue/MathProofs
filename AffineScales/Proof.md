# Growing menus of nonlinear images under an average logarithmic gap bound

We give a quantitative extension of [Kovač's criterion for the Erdős similarity problem](https://hexagonmath.org/pdf/2610.00176v1). Each sample point can be sent through a different map from a growing menu, with additional independent multipliers from a perfect compact set of packing dimension one. We count the indices missed by every choice at once, uniformly over all common translations and all admissible menus. There are no exceptional dilation parameters.

## 1. The criterion

Let $A\subset\mathbb R$. Suppose that for arbitrarily large $n$ it contains a sample
$$
 b+z_1,\ldots,b+z_n,\qquad 1\ge z_1>\cdots>z_n>0 .
$$
The center $b$ may vary. Put $s_i=-\log_2 z_i$ and $L=s_n-s_1$. Suppose along these samples that for some $B=B_n\ge1$,
$$
 z_i-z_{i+1}\ge 2^{-B}z_i,\quad B=o(n),\qquad
 L=o\big(n\log\log(n/B)\big).
\tag{1}
$$
Unmarked logarithms are natural.

**Scalar conclusion.** For every $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ which contains no $x+tA$ with $t\ne0$.

For example, for uniformly separated logarithms it suffices to find arbitrarily many of them, say $n$, in intervals anywhere of length $o(n\log\log n)$. The same span condition works when the minimum relative spacing is as small as $2^{-n^\gamma}$ for any fixed $\gamma<1$. One can apply the test on either side of moving centers by reflection.

The finite random deletion method goes back to [Kolountzakis](https://doi.org/10.1112/S0024609397003056). We use OpenAI's finite routing tree as explained by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454). Compare [Jiang and Xi](https://arxiv.org/abs/2610.11449) on adjacent ratios bounded below and [Zhang](https://aixiv.online/abs/2610.01475) on growing gaps and filled windows. The span and spacing criterion (1), the concentrated block alternative and averaging shifted windows at a random stopping vertex come from [Kovač, Theorem 1 and its proof](https://hexagonmath.org/pdf/2610.00176v1), where the scalar configuration also contains its center. Our emphasis is on growing menus, independent compact choices and simultaneous quantitative estimates. We use a surviving sample point as anchor and adapt simultaneous testing as in *Sharp counts of missing blocks for families of contracting trajectories*. All needed arguments are included. The criterion does not settle the conjecture for arbitrary infinite sets.

## 2. A uniform quantitative version

Use the maximum norm on $\mathbb R^d$. Fix a class $\mathcal F$ of maps $f:[0,1]\to\mathbb R^d$ with $f(0)=0$ and
$$
 C^{-1}|u-v|\le\|f(u)-f(v)\|\le C|u-v|
$$
for a common $C\ge1$. In the distance
$$
 d_*(f,g)=\sup_{0<z\le1}\|f(z)-g(z)\|/z
$$
assume the covering number at radius $0<\xi<1$ is at most $(C/\xi)^D$ for a fixed $D\ge1$, using centers in $\mathcal F$. Increasing constants is allowed.

**Theorem.** For samples as in (1), write
$
 T=\frac{n\log\log(n/B)}{n+L}.
$
Then $T\to\infty$. Prescribe any positive integers $K=K_n$ with $K=o(\log T)$. Every $\eta>0$ admits one compact $E\subset[0,1]^d$ of volume greater than $1-\eta$ with the following property. Fix any $\alpha>0$. Along an infinite subsequence of samples, for every $x\in\mathbb R^d$ and every $f_1,\ldots,f_K\in\mathcal F$, at least
$$
 n\exp\big(-(\log(n/B))^\alpha\big)
\tag{2}
$$
indices $i$ satisfy $x+f_l(z_i)\notin E$ for **all** $1\le l\le K$. The subsequence is common to every $x$ and menu for the fixed growth rate and $\alpha$. Countably many classes and sample sequences may share the same compact set, using their own subsequences, as may countably many prescribed menu growth rates.

Linear maps $f(z)=tz$ on each compact range $0<c\le |t|\le c^{-1}$ satisfy these assumptions. Use a countable exhaustion and absorb $tb$ in the translation to obtain the scalar conclusion. Another example is the class of polynomial maps of bounded degree and bounded coefficients satisfying the two Lipschitz inequalities, by covering coefficient space with cubes. The alternatives may be chosen after the set $E$ is constructed, and a different choice can be used for each index. None works at a missed index.

## 3. Parameters and a concentrated sample

It suffices to use an arbitrarily small deletion budget on one sufficiently large sample, for the prescribed $K_n$ and $0<\alpha<1$. Set
$$
 U=n/B,\qquad W=\exp((\log U)^{\alpha/2}),\qquad
 R=\lfloor n/W\rfloor,\quad G=\lfloor n/W^2\rfloor,\quad
 b_0=\lceil B+10\log_2 n+10\log_2(2C)\rceil .
$$
Then $U,W$ tend to infinity, $b_0=o(G)$, $G=o(R)$ and (2) is $o(G)$. We prove the assertion even for balls of radius
$$
 \tau_n z_i,\qquad \tau_n=2^{-n/\sqrt W}
\tag{3}
$$
about the indicated points. Fix $0<p<1/20$. We will spend less than $5p$ in volume. For any fixed $a>0$, the menu hypothesis gives
$
 (2/p)^{aK}(1+K)^a=T^{o(1)}=W^{o(1)}
$
since $T\le\log\log U$. All estimates below are for sufficiently large sample size, after fixing $p$.

On every dyadic grid used below discard the part of the unit cube within $2^{-b_0}$ times the mesh of any grid boundary. For up to $n$ grids this costs $O_d(n2^{-b_0})=o(1)$. In particular if an actual point survives and differs from a representative point by less than the boundary margin then the two use the same cell. Use half-open cubes for all cell assignments.

First suppose some $G$ indices have logarithms in $[s,s+10b_0]$. Use one grid of mesh $2^{-\lceil s+12b_0\rceil}$. Mark each relevant cell independently with probability $p$ and delete the marked part of the unit cube. All random tables in this proof can be restricted to a fixed bounded neighborhood of the cube since every displacement is bounded by $C$.

To allow arbitrary translations, choose any surviving point $y$ from a ball at one of the $G$ indices, say index $j$ and alternative $l_0$. If none survives we are done. For fixed $y\in[0,1]^d$ test the representative points
$$
 y+g_l(z_i)-g_{l_0}(z_j)\qquad (1\le l\le K)
\tag{4}
$$
over those $G$ indices, using each choice of $j,l_0$ and every menu in a $2^{-16b_0}$ net in $d_*$. Here and below take the product of $K$ nets. With one fixed alternative $l$ the points of distinct indices have distances at least $C^{-1}2^{-s-10b_0-B}$, so use distinct cells. Thus each cell participates in at most $K$ row tests. Greedy selection gives at least $G/K^2$ rows with pairwise disjoint cell lists, since each list meets at most $K^2$ lists counting itself. On these rows the events that all cells of the row are marked are independent, each of probability at least $p^K$.

By the Chernoff bound the chance of fewer than $p^KG/(2K^2)$ completely marked rows is at most $\exp(-p^KG/(8K^2))$. There are only $\exp(O_{C,D}(K b_0+\log n))$ choices, so the probability of failure at this $y$ tends to zero. Indeed $b_0/G=O(W^2/U+W^2(\log n)/n)=o(W^{-1})$. The successful count threshold exceeds $G/W$ and hence (2). Discard bases $y$ failing any test. Their expected volume tends to zero by integration. The exceptional sets are measurable since there are finitely many representatives and all cell conditions are Borel. Including boundary margins, some realization costs less than $5p$.

For each actual menu use the corresponding representative and anchor $y$. The distance of any point in the indicated actual ball from (4) is at most
$$
 2\cdot 2^{-s}(2^{-16b_0}+\tau_n),
$$
less than the margin for large $n$. A surviving point would then be in a marked cell. Thus all the completely marked rows are missed, proving the required bound in this case.

## 4. A random translation in index space

Henceforth no interval of length $10b_0$ contains $G$ of the $s_i$. Skipping $G$ indices now guarantees separation by more than $10b_0$ on the logarithmic scale.

Set
$$
 M=\lfloor (\alpha/8)\log\log U\rfloor,\qquad
 H=\lceil 2^M\log(1/p)\rceil+1 .
$$
We take $n$ large enough that $M\ge2$. Use a full ordered tree of height $H$ with $M$ children at each internal node. Assign the edges in depth-first order, each before all its descendants, its subtree before its next sibling. An edge out of a node of height $h$ above the leaves uses first $G$ guard indices and then
$$
 r_h=R(4M)^{h-1}
$$
test indices. These are consecutive disjoint allocations. An edge with its subtree uses at most $4r_h$ indices including guards by the geometric series with ratio $1/4$. The whole tree uses at most $4Mr_H=o(n/\sqrt W)$ indices, since
$$
 H\log(4M)=o((\log U)^{\alpha/2}).
\tag{5}
$$

Start the allocation at $1+J$, where $J$ is uniform on the integers from zero to $\lfloor n/3\rfloor$. It fits before $n/2$. Reserve the final $G$ indices of the sample as possible anchors. For an edge $e$ let $a_e$ be the first test logarithm, $b_e$ the last test logarithm and $c_e$ the last logarithm in its whole subtree including the edge itself. Use the grid of mesh
$$
 2^{-\lceil b_e+2b_0\rceil}.
$$
All grids are nested in the order of allocation.

For any fixed edge out of height $h$,
$$
 \mathbb E_J(c_e-a_e)\le 12r_h L/n .
\tag{6}
$$
Indeed each successive difference in the original list of logarithms is included for at most $4r_h$ shifts. Put $\beta=(p/2)^K$ and $\epsilon=\beta/(100 D K^3)$. Call the edge short if $c_e-a_e\le\epsilon M r_h$. For each fixed internal node the probability that fewer than half its edges are short is at most
$$
 \frac{24L}{\epsilon M n}=o(1)
\tag{7}
$$
by (1), (6) and Markov's inequality, since $L/(M n)=O_\alpha(1/T)$ and $1/\epsilon=T^{o(1)}$. We will not take a union bound over the tree.

## 5. Testing one node

Independently of $J$, put independent fair bits on all edge cells, with a separate table at each edge. Each point follows the first edge with bit one at its own cell, taking the last edge by default if all are zero. At the leaf reached, delete the point if its cell in the final edge grid is marked in a separate table of independent marks of probability $p$ for this leaf. All marks are independent of the routing tables. The expected deleted volume is $p$.

Fix a possible anchor $y\in[0,1]^d$. Expose only the bits at its cells in all edge tables. Use the first node on its path where all $M$ bits are zero. The probability of no such node is $(1-2^{-M})^H<p$. Conditional on each shift, the law of the entire list of exposed bits is the same. In particular the selected node, including the possibility of no selection, is independent of the shift. By (7) the chance that a node is selected but has fewer than half its edges short is $o(1)$.

Discard bases with either failure. Also discard the grid margins as before. For the remaining cases fix the shift, the anchor and all its exposed bits. Let $h$ be the height of its selected node and put $r=r_h$. For all anchor indices $j$ in the final $G$, all $l_0$ and all menus from the net of radius
$$
 \xi=2^{-2\epsilon M r}
$$
test (4) for every tested index $i$ of every short edge at this node.

For clarity, the following separation properties hold for large $n$.

* A representative displacement from $y$ has norm at most $2C2^{-a_e}$ and at least $(2C)^{-1}2^{-b_e}$ for $i$ on $e$, using the gap before the anchor indices. At all grids earlier than $e$, this displacement is below the boundary margin at $y$, by the guard before $e$. Hence the representative follows the decisions leading to this node and rejects all earlier siblings there. At $e$ itself the representative is in a different cell from $y$, and likewise at all subsequent grids.
* With $l$ fixed, two distinct indices on $e$ give points at distance at least $C^{-1}2^{-b_e-B}$, hence distinct cells at $e$ and thereafter.

For one fixed net menu and anchor choice, greedily retain at least $r/K^2$ rows per short edge with disjoint lists of cells on the edge, as before. Require all $K$ points in the row to have bit one at that edge and then reach marked leaf cells in its subtree. Conditional on the exposed bits the chance of success is at least
$$
 \beta=(p/2)^K .
$$
At most $K$ unexposed fair bits are required at the edge. Conditional on all routing, at most $K$ marks are required at the leaves. These row tests are independent because within an edge their cell lists stay disjoint under refinement, and different edges at the node have separate tables and disjoint subtrees. Thus the probability of fewer than $\beta Mr/(4K^2)$ successes is at most
$$
 \exp(-\beta Mr/(16K^2)).
$$
The logarithm of the number of choices tested at this node is at most
$$
 \log(nK)+DK\big(\log C+2\epsilon Mr\log2\big).
$$
Our choice gives $2DK\epsilon\log2<\beta/(32K^2)$. Since $r\ge R$ and $\log(nK)+DK\log C=o(\beta MR/K^2)$, the conditional probability of failure for any choice is $o(1)$ uniformly in the selected node.

Remove all failing bases as well. The total expected volume removed, including marks, bases and margins, is at most $2p+o(1)$. Fix a realization costing less than $5p$.

## 6. Transfer and examples

If none of the balls of the last $G$ indices meets the remainder, the desired count already holds. Otherwise use a surviving point $y$ of one of them as anchor, with its actual index and alternative. Choose the representative menu at its selected node. For a successful row on $e$ the error in (4) compared with any point in the corresponding actual ball is at most
$$
 2\cdot 2^{-a_e}(\xi+\tau_n).
$$
Every grid read in the test has boundary margin at least $2^{-c_e-3b_0-1}$. The error is less than this, since $c_e-a_e\le\epsilon Mr$, $b_0=o(\epsilon R)$ and $Mr\le Mr_H=o(n/\sqrt W)$ by (5). A surviving point would follow the route of its representative and be deleted by the leaf mark. This proves the simultaneous misses. The count exceeds (2) because $G$ and $\beta MR/(4K^2)$ both do so.

Repeat the finite construction on increasing sample sizes with summable budgets, considering every prescribed class, sample sequence, menu growth rate and rational $\alpha\in(0,1)$ infinitely often. Smaller $\alpha$ gives the stronger count. Inner regularity gives a compact subset of the common remainder with volume greater than $1-\eta$. This proves the theorem. $\square$

Here is an example with gaps tending to infinity and with very large jumps recurring at every one of infinitely many spacings. Write $\nu_2(k)$ for the exponent of two dividing $k$, take $s_1=1$, and put
$$
 s_{k+1}-s_k=1+\sqrt{\log\log(k+10)}+2^{\nu_2(k)/2}.
$$
The last terms sum to $O(n)$ up to $n$ by counting multiples of powers of two. Thus $z_i=2^{-s_i}$ satisfies (1) with $B=1$. In contrast every block of $m\ge2$ consecutive gaps contains one of size at least $\sqrt{m/2}$, since it contains a multiple of the largest power of two at most $m$.

The tolerance in (3) also allows a fixed perfect compact set of independent **radial multipliers** of packing dimension one. More precisely, for fixed data of the theorem there is such a $P\subset[1,2]$, independent of $\eta$, for which (2) holds with each missed row excluding
$$
 x+\lambda f_l(z_i)\qquad (1\le l\le K,\ \lambda\in P).
$$
We give the argument using the nested alphabet method of *Independent compact choices in rows of the Erdős similarity problem*.

Run the countable schedule above simultaneously for target budgets $2^{-j}$, $j\ge1$, allocating summable costs separately within each target. Start with the interval $[1,2]$. At each step use the midpoints of the current finite list of disjoint closed nondegenerate intervals as extra alternatives. This enlarges the menu by a fixed finite factor for this step. The enlarged menu length is still $o(\log T)$ when selecting a new sample for this step, since the number of midpoints has already been fixed. The finite union of the corresponding scaled classes still satisfies the covering and Lipschitz bounds with adjusted constants. Select a sufficiently large sample and perform the finite test. Shrink all current intervals concentrically so that multiplying any $f(z_i)$ by a retained scalar instead of the midpoint changes the vector by less than $\tau_n z_i$, using $\|f(z_i)\|\le Cz_i$. The test now holds for all subsequent subsets of the intervals.

After shrinking at stage $k$, choose $0<\lambda_k<2^{-k}$ small enough that each interval holds at least two and at least $\lambda_k^{-1+1/k}$ nondegenerate closed subintervals of length at most $\lambda_k/4$ with pairwise distances at least $\lambda_k$. Continue with these children. The intersection is compact and perfect. Each nonempty relatively open part contains the descendants of a fixed interval, hence has upper box dimension one by the separated counts at subsequent stages. By Baire's theorem and the countable-cover characterization of packing dimension the intersection has packing dimension one, since in any countable cover some piece has relative closure with interior and closure preserves upper box dimension. For the required $\eta$ use only the deletions for one target below $\eta$ and apply inner regularity as before.
