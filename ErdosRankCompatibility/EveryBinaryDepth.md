# A copy at full dimension with periodic masks at every binary depth

**Theorem.** Fix $0<\alpha<\beta<1$. There exists a strictly decreasing positive sequence $(a_i)$ tending to zero with the following property.

At every integer $n\ge1$ choose a finite interval partition of $[0,1]$. In each interval $I$ delete the points
$$
                \{y\in I: 2^n y\bmod 1\in A_{n,I}\}.
$$
Let $p_n=\max_I |A_{n,I}|$, with $|\cdot|$ denoting normalized circle length. Each mask is a finite union of arcs. For all sufficiently large $n$ require
$$
               |I|\ge 2^{-n+n^\beta},
      \qquad \#\{\text{arcs in } A_{n,I}\}\le 2^{n^\alpha}.
               \tag{1}
$$
Endpoint conventions may be arbitrary. Suppose the remaining set $E$ has positive length and $\sum_n p_n<\infty$. Then for every $\eta>0$,
$$
 \{(x,t):0<t<\eta,\ x\in E,\ x+t a_i\in E\ \text{for all }i\}
                 \tag{2}
$$
has Hausdorff dimension two. Given any gauge $g$ with $g(r)/r^2\to\infty$ as $r\downarrow0$ before choosing the sequence, one can require infinite Hausdorff $g$-measure as well.

Masks can be chosen after the sequence, with no independence or separation hypotheses on the levels. For example they may vary from cell to cell in a partition into dyadic intervals of depth $\lfloor n-n^\beta\rfloor$, so the deleted later digits can depend on nearly all the earlier digits. With one arc per cell the fractions need only be summable, even for masks at every depth.

The construction combines the local averaging of [Separated local masks](SeparatedLocalMasks.md) with the prefix estimate of [Conditional trees](../ErdosInfiniteCompatibility/ConditionalTrees.md). A single depth may affect too many rows for a direct union bound. We group the expensive depths into separated intervals and condition on simultaneous passage there. The remaining depths are treated using relative probabilities under that conditioned law. The missing dependence on a block of digits in (1) is a real restriction. We do not obtain a theorem for all measurable hosts.

For the proof assign partition endpoints to either neighbor and use the corresponding mask there. Any further exceptional endpoints at all levels together form a countable set. We can discard every parameter hitting such a point at an observation in (2) at the end, since the resulting countable union of lines has Hausdorff dimension at most one. More precisely the cover bound proved below uses a gauge dominated by $O_s(r^s)$ for every $s<2$, so these lines also have zero measure for that bound.

## 1. Parameters

All logarithms inside exponential estimates are natural unless marked otherwise. Fix
$$
                     \alpha<\gamma<\delta<\beta .
$$
For positive integer $h$ sufficiently large choose nondecreasing integers $M_h\to\infty$ so slowly that
$$
 \exp(500 M_h)\le h^{1/10},\qquad
 \inf_{0<r\le 2^{-2^{h-3}}}g(r)/r^2
                       \ge \exp(\exp(500 M_h)).
 \tag{3}
$$
Take the slopes $a_i=2^{1/2^i}/d_i<1/8$ of Section 2 of [Separated local masks](SeparatedLocalMasks.md), with $D(z)=w(z)=\log z$ for large $z$. By taking each positive integer denominator $d_i$ sufficiently large, require also
$$
         \#\{i:a_i\ge 2^{-2^{h+5}}\}\le M_h
             \quad\text{for all sufficiently large }h.       \tag{4}
$$
Indeed for each $i$ one need only require $a_i<2^{-2^{h+5}}$ for the finitely many relevant $h$ with $M_h<i$.

In the sequel we work on the dyadic tree of simultaneous prefixes of $(x,t)\in[0,1]^2$. A prefix of depth $d$ corresponds to a dyadic square of side $2^{-d}$. Use infinite bit strings and their continuous evaluation map to the closed square, so the image of a cylinder includes its boundary. A uniform choice of later bits gives normalized area on that square. Write $Y_0=x$, $Y_i=x+a_i t$ for $i\ge1$. The initial prefixes used below guarantee that all observations lie in $[0,1]$.

## 2. Grouping the levels

Choose integers $N_h\in[2^h,(5/4)2^h]$ for all large $h$ such that
$$
             \sum_{|n-N_h|\le 2^{\delta h}}p_n
                          \le C\,2^{-(1-\delta)h}.
 \tag{5}
$$
Average over the choices, using summability. Work within the ranges of integers $[N_h,N_{h+1})$. Subdivide each into consecutive blocks of lengths between $L_h=\lceil2^{\gamma h}\rceil$ and $2L_h$, possible for large $h$. Give each block $C=[a,b]$ of integer levels weight
$$
                 u(C)=\sum_{n=a}^b p_n+2^{-L_h/2}.
$$
The sum of all these weights is finite, and by starting late we take its tail to be at most one. Write
$$
            \theta_h=e^{-300 M_h},\qquad R_h=\lceil2^{\sqrt h}\rceil.
$$

In each range designate each block of weight greater than $\theta_h$ as a cluster. For any cluster $J$ write $l(J)$ for its length in integer levels. Apply the following operations until neither is possible.

* If the distance between two clusters is at most $10R_h$ times the larger length, take their interval hull, merging all clusters between them.
* Otherwise if the blocks outside the clusters within distance $10R_h l(J)$ of some $J$ have total weight greater than $\theta_h$, include all these nearby blocks in $J$ and take the interval hull, merging any clusters it meets.

Every cluster remains a union of blocks. The number of starting clusters plus the number of operations of the second type is at most $1/\theta_h$, since each draws more than $\theta_h$ from previously unassigned blocks. Mergers of the first type are at most this numerous. Thus every final length is bounded by
$$
             2L_h(40 R_h)^{2/\theta_h}=2^{\gamma h+o(h)} . \tag{6}
$$
Indeed the maximum length grows by at most $40R_h$ per operation, and $\exp(300 M_h)\sqrt h=o(h)$ by (3).

A starting cluster stays out of the endpoint strips from (5) up to its own length, since the total $p_n$ in each strip and the weight surcharge of one block are $o(\theta_h)$. Each final cluster contains a starting cluster. Hence each $J=[a,b]$ lies far enough inside its range that the enlarged time interval
$$
         [s_J,e_J]=[a-R_h l(J),\ b+R_h l(J)]
         \tag{7}
$$
and even the interval with twice this enlargement stay inside the range by (6). The intervals (7) are mutually disjoint by the merger rule. All remaining blocks will be called light. Each has weight at most $\theta_h$, and those within distance $10R_h l(J)$ of any given $J$ have combined weight at most $\theta_h$.

## 3. Conditioning on a whole cluster

For a cluster $J=[a,b]$, put $l=l(J)$ and $P_J=\sum_{n\in J}p_n$. Given any prefix of depth $s_J$, the fraction of uniform continuations to depth $e_J$ whose closed square passes every level of $J$ at every observation is at least
$$
              q_J=\exp\big(-40(M_h+1)(P_J+e^{-l})\big).
              \tag{8}
$$

To verify this, the parent square has side $2^{-a+R_h l}$. Every observation on it meets at most two partition intervals at each level $n\in J$, even when grouping $x$ together with all $Y_i$ having $a_i<2^{-2a}$. Indeed by (6) the variation is at most $3\cdot2^{-a+R_h l}$, much smaller than $2^{-n+n^\beta}$. For each individual or grouped observation, use the union of both possible masks at that level. Pull all these masks back to **one phase** $2^a y\bmod1$ by multiplication by $2^{n-a}$ on the circle. For each observation the union in this phase has length at most $2P_J$ and at most
$$
                   2\sum_{n\in J}2^{n-a+n^\alpha}\le 2e^{4l}
$$
arcs for large $h$ by $\alpha<\gamma$.

We detail how the local estimate applies with these parameters. Use $z=a\log2$, $D=4l$, $w=h$ and $B=R_h l\log2$ in Sections 2–3 of [Separated local masks](SeparatedLocalMasks.md). The number $m$ of slopes at least $2^{-2a}$ is at most $M_h$ by (4). We have $2^m\le h$ and $\sum_{i<m}\log d_i\le\log z\le D$, by (3) here and the slope choice. The algebraic lower bound there is therefore valid. Also $B\ge1000w^2D$, so the Fourier error estimate holds with room to spare. Replacing the parent by its depth-$e_J$ subcubes costs no more phase displacement than the bound there since $e_J\ge a+R_h l$. Thus the lower bound (5) there applies with $p=P_J$ and $e^{-3D}\le e^{-l}$. This proves (8).

## 4. The probability on the tree and the light events

Take a large starting range $h_0$, put $N=N_{h_0}$ and let $d_0=N+L_{h_0}$. Begin with $t$ uniform in $[2^{-d_0},2^{1-d_0}]$ and $x$ uniform on the union of the dyadic intervals of depth $d_0$ whose closed $2^{-d_0}$-neighborhoods are contained in $[0,1]$ and avoid all deletions at $n<N$. Take these choices independently. The available length in $x$ is at least $|E|/2$ for sufficiently large $h_0$. Indeed the number of endpoints of those deletions is $O(N2^{N+N^\alpha})$ by counting periods in the partition intervals as in Section 4 of the local estimate, and $N^\alpha=o(L_{h_0})$. The unavailable part inside $E$ is contained in the $3\cdot2^{-d_0}$-neighborhood of the endpoints, including zero and one. Early observations all pass by $a_i<1/8$. The initial $t$-band lies below $\eta$ if $h_0$ is large. Choose binary prefixes with these probabilities at depth $d_0$.

Continue with fair bits except that from $s_J$ to $e_J$ choose uniformly among the passing continuations from (8). These windows are disjoint and after $d_0$ by the endpoint strips. This defines a probability $\nu$ on paths, with every cluster passed. Relative to fair bits, conditioning within one window costs at most $q_J^{-1}$, even for a partial window when starting at its beginning. In particular a depth-$d$ cylinder $C$ has
$$
            \nu(C)\le 4^{d_0-d}\prod_{J:s_J<d}q_J^{-1}
                  \quad(d\ge d_0).
            \tag{9}
$$

A light block $C=[a,b]$ in range $h$ gives an event $A_C$ determined at depth $e_C=b+L_h$. It occurs if the closed square at that depth has some point failing a test at some level of the block, at any observation. We start by bounding its probability after a prefix of depth
$$
                       s_C^0=a-L_h
$$
under fair continuations. When this prefix is after the initial choice, the bound is $C_1(M_h+1)u(C)$ with $C_1$ absolute.

Indeed at each $n$ in the block the square of side $2^{-a+L_h}$ meets at most two mask cells per observation, grouping all slopes below $2^{-2a}$ with the base. This follows from (1), since $\gamma<\beta$. Use the union of the possible masks as in Section 3. A failure somewhere in a depth-$e_C$ square forces the corresponding phase everywhere in it to be within
$$
                    2\cdot 2^{n-e_C}+2^{n-2a}
                         \le 3\cdot2^{-L_h}
$$
of that union, where the second term accounts for the grouped tail. Its enlarged length is at most $2p_n+O(2^{n^\alpha-L_h})$. For each fixed $t$, uniform $x$ on the prefix interval makes $2^n Y_i$ uniform modulo one by integrality of $2^{n-s_C^0}$. Sum these bounds, using $n^\alpha=o(L_h)$ and $b-a+1\le2L_h$, to obtain the assertion.

If $s_C^0<d_0$, take the trivial prefix instead. No cluster window meets these first few blocks, by (5)–(7). The same bound holds with a constant depending on $|E|$. Indeed condition on the chosen $t$-interval and first use fair $x$ on all of $[0,1]$, splitting into intervals of depth $s_C^0$. The preceding integration estimate still holds, extending the end cells of each partition slightly if an observation crosses an endpoint of $[0,1]$. Restricting $x$ to its allowed initial intervals costs at most $2/|E|$.

For all remaining blocks, if $s_C^0$ is strictly inside a cluster window move it back to that window's beginning. Write $s_C$ for the adjusted depth, using zero in the preceding initial case. A light window can meet at most one cluster window since the original light window has length at most $4L_h$ and clusters are separated as in Section 2. No such interaction crosses between ranges because of the endpoint strips. For a prefix of positive $\nu$-probability at $s_C$, conditioning on the one possible cluster costs at most its $q_J^{-1}$, by comparison with fair bits. Averaging the fair estimate over any earlier prefix preserves it. Thus
$$
             \nu(A_C\mid\text{prefix through }s_C)
                \le b_C=C_2 (M_h+1)e^{80(M_h+1)}u(C),
             \tag{10}
$$
with $C_2$ depending at most on $|E|$. This deliberately uses the coarser bound $P_J+e^{-l}\le2$.

For every light window $[s_C,e_C]$ the sum of $b_{C'}$ over all light windows meeting it, including itself, is at most $1/100$ after starting sufficiently late. To see this, unadjusted windows within one range meet only boundedly many others by the block lengths. At neighboring ranges the lengths are comparable, with only boundedly many intervals crossing the boundary. The initial adjustment to zero extends only boundedly many windows and introduces no further events before the start. Near a cluster, all windows meeting the cluster or within $10L_h$ of it come from light blocks within $10R_h l(J)$ of $J$, hence their *combined* weight is at most $\theta_h$. An adjusted window can encounter only one such cluster and its neighboring blocks, by the separation from other clusters. These estimates give the claim by (10) and $(M_h+1)e^{80(M_h+1)}\theta_h\to0$.

## 5. A covering estimate on paths

We supply the prefix argument since the reference probability is now $\nu$. Put
$$
             v_d=2\sum_{C:e_C=d} b_C,\qquad
             Q_d=\prod_{j=1}^d (1-v_j),\quad Q_0=1.
$$
The preceding overlap bound implies $v_d\le1/50$ and $Q_{s_C}/Q_{e_C}\le2$, since the sum of the $v_j$ over such an interval is at most $1/50$. In particular
$$
 \sum_{C:e_C=d} b_C Q_{s_C}/Q_{d-1}\le v_d,\qquad
 \sum_{C:s_C<j<e_C} b_C Q_{s_C}/Q_{e_C}\le1/2.
 \tag{11}
$$
For the second inequality, all windows in the sum meet one another.

Every cylinder cover of the support paths avoiding all light events has cost at least $1/2$ if a depth-$d$ cylinder $V$ costs $\nu(V)/Q_d$. To prove it, compactness reduces to a finite test of emptiness on the support, with finitely many light events and covering cylinders. The claim is immediate for a depth-zero covering cylinder. Let $F_d$ denote the probability of avoiding these finite constraints through depth $d$, $F_0=1$, and $c_d$ the sum of covering probabilities at that depth. By (10),
$$
            F_d\ge F_{d-1}-\sum_{C:e_C=d} b_C F_{s_C}-c_d.
$$
One can include all the light blocks at these depths in the subtractive sum. With $V_d=F_d/Q_d$ and $D_d=(V_{d-1}-V_d)_+$, the first estimate in (11) gives
$$
 D_d\le\sum_{C:e_C=d} b_C\frac{Q_{s_C}}{Q_d}
                      \sum_{s_C<j<d}D_j+c_d/Q_d .
$$
Indeed replace $V_{s_C}$ by the upper bound $V_{d-1}+\sum_{s_C<j<d}D_j$ when dividing the preceding recurrence by $Q_d$. Sum to the final depth, where $V_d=0$. By the second estimate in (11),
$$
                1\le\sum_d D_d\le\tfrac12\sum_d D_d+\sum_d c_d/Q_d .
$$
This proves the covering estimate.

## 6. Dimension and gauge

For $2^{h-1}\le d<2^h$ at sufficiently large $h$, only ranges up to $h+1$ can contribute to (9) and $Q_d$. The total block weight was taken at most one, and $e^{-l(J)}$ for each cluster is bounded by the surcharge on any one of its blocks. Thus (8)–(10) and $-\log(1-v_j)\le2v_j$ give, for all cylinders $V$ of depth $d$,
$$
           \frac{\nu(V)}{Q_d}\le
              4^{-d}\exp(\exp(200 M_{h+1}))
           \tag{12}
$$
eventually, absorbing the fixed initial factor and the constant depending on $E$. By (3) this is $o(g(2^{-d}))$, and it is $O_s(2^{-sd})$ for every $s<2$.

Each ball of small radius $r$ meets a bounded number of dyadic squares of side $2^{-d}\in(r/2,r]$, counting closed boundaries. Their corresponding cylinders therefore cover all paths landing in that ball. By (12) their combined cost is $o(g(r))$ and $O_s(r^s)$ uniformly as $r\downarrow0$. In particular all paths landing on countably many exceptional lines can be covered with arbitrarily small cost, using any $s\in(1,2)$. Every remaining surviving path gives a parameter in (2). Since covering the surviving paths costs at least $1/2$, the asserted dimension and infinite Hausdorff $g$-measure follow by considering arbitrarily fine ball covers. $\square$
