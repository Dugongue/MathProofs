# A prefix construction tolerating errors of unbounded support

Use [the response identity and conventions](Pivots.md). This criterion tolerates errors affecting any number of sites, with different difficult sites on different queries. We only bound the number of terminal responses that use a failing check. The terminal orders in the construction need never be supplied to the logic.

## Two families of chords

Use two disjoint arcs of a circle. Inside each draw $n$ nested chords with their endpoints on that arc. Order each chain from the outermost to the innermost. Points in the consecutive gaps have each possible depth. For $1\le i,j\le n$ join a point of depth $i$ on the first arc to one of depth $j$ on the second. Perturb endpoints within the gaps to avoid coincidences. The new chord $m_{ij}$ crosses exactly the first $i$ terminals of the first chain and the first $j$ of the second. Include any desired isolated chords on another unused arc. The entire intersection graph is a circle graph, hence available as a vertex-minor at sufficiently large rank-width by [Geelen, Kwon, McCarty and Wollan](https://arxiv.org/abs/1909.08113). We allow additional vertices before deleting down to this display.

Write $W_1,W_2$ for the terminal chains and $B$ for the final adjacency before deletions. We may use any guard set $Z$ on which all designated marker columns vanish, including isolated chords of the display. Fix checks $C_v$ as in the pivot calculation. Consider external representations, for each $w\in W_l$,
$$
 X_w=h_l+\sum_{v\in I_w} u_v+\sum_{s\in Z}\lambda_{ws}X_s. \tag{2}
$$
Here $h_1,h_2$ are arbitrary vectors common on the respective chains. The lists $I_w$, coefficients and shifts need no logical descriptions. A marker $m$ spoils terminal $w$ if some check in $I_w$ fails on the exact trial $M^{-1}(e_m,Be_m)$.

**Theorem.** Suppose there are displays with $m_0$ distinct designated marker pairs each spoiling at most $k$ terminals, and
$$
 \frac{m_0}{n(k+1)}
$$
unbounded, for fixed supplied check tests. Then the host is universal in ordinary MSO and has the [sharp minimum-width growth](Tower.md).

For example a positive fraction of all pairs and $k=o(n)$ suffice. With singleton checks and no guards, the hypothesis for a marker holds if after discarding $k$ terminals all the vectors $X_w$ agree separately on each chain on its hard rows **with the fixed shifts** $h_l$. Indeed take $I_w$ to be the support of $X_w+h_l$. A hard row is a row failing the singleton check on that marker's true trial.

## Proof

Put $L=2(k+1)$ and assume $n\ge L$ since $m_0\le n^2$. Divide both chains into consecutive full blocks of length $L$, ignoring a short final remainder. Select one terminal uniformly in each full block. A marker survives if no spoiled terminal was selected. By the union bound its probability of survival is at least $1-k/L\ge 1/2$. Fix a selection with at least $m_0/2$ surviving markers. Write $T_l$ for the selected terminals on each shore.

Mark $T_1,T_2$, the surviving markers, the guard and the union of $I_w$ over all selected terminals. The last mark uses a fixed number of unary sets because the check indices lie on boundedly many copies. For a surviving marker require $M(x,z)=(e_m,Y)$, all marked checks, and $Y|Z=0$. The true answer is possible. For **every** passing trial, the response identity and (2) give
$$
 Y_w=B_{wm}+h_l^\top(z+Ax)\quad(w\in T_l).
$$
Thus we can read the two traces separately up to complementation. To test equality of two markers' coordinates on a shore, quantify passing trials for both and ask if their traces there agree everywhere or disagree everywhere. This test is independent of the trials on the intended advice.

Here survival is tested only among the designated markers. Each exact prefix trace on the selection occurs at most $2L$ times as the original depth varies, by the gap bound including the two ends. Modulo complementation the bound is $4L$. Thus at least $m_0/(32L^2)$ distinct coordinate pairs occur. There are at most $2(\lfloor n/L\rfloor+1)\le 4n/L$ coordinates in total on the two tagged shores. Give one name per coordinate by unary transversals on the corresponding copies of the marker set. Incidence of a marker with both its names is supplied by the two equivalence tests. The resulting bipartite graph has edge-to-vertex ratio at least $m_0/(128nL)$. Moreover **every subset of its edges** is selectable by one additional unary mark on witnesses. We finish by the following elementary argument.

## Density with selectable edges

A finite nonempty simple graph of edge-to-vertex ratio at least $2^{t-2}$ contains a $K_t$ minor for $t\ge2$. The case $t=2$ is immediate. For $t>2$ take a minor with fewest vertices meeting the ratio. Contracting an edge loses one edge plus the number of common neighbors. The loss must exceed $2^{t-2}$ by minimality. Hence each nonempty open neighborhood induces a graph of minimum degree at least $2^{t-2}$ and ratio at least $2^{t-3}$. Use induction in one neighborhood and add its center.

For a clique minor choose one tree spanning each connected branch set. Mark the branch union and select the tree edges by one witness predicate. MSO connectivity on these selected edges recovers the branch sets, including singleton sets. Mark a representative per component. A second witness predicate selects one crossing edge for each desired adjacent pair of components. This gives any prescribed graph on $t$ points. The formulas do not depend on $t$. This proves the theorem.

## Generalization to other errors

One may replace the two common shifts by a fixed number $r$ of arbitrary vectors with arbitrary coefficients per terminal. Mark the coefficient masks on the selected terminals. In the trace comparison allow the difference to be any of the $2^r$ combinations of their restrictions to the shore. The multiplicity bound becomes $2L\cdot 2^r$, again sufficient.

More generally suppose each shore of the selected terminals admits a supplied equivalence given by equality modulo a subspace of binary vectors. Suppose every passing answer differs from the true trace by a vector in that subspace, a passing answer always exists on marked markers, and each equivalence class contains at most $b$ of the **distinct selected prefix words**. The same proof gives ratio at least $m_0/(32nLb^2)$, enough when unbounded. Indeed there are at most $2Lb$ original depths in one class. The dimension of the subspace need not be bounded. For example the subspace of words vanishing on every second selected position has growing dimension while at most two selected prefixes have any given projection there. Those positions can be named by one mark.

The circle graph theorem guarantees the chord display. It supplies no guarantee on the success of the ordinary checks in (2).
