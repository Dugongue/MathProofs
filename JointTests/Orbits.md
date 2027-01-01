# One locally finite group for every particle count and every finite-energy law

Let $A\subset\mathbb R^3$ be bounded Borel with nonempty interior, with normalized volume $\mu$. Assume a volume-preserving Borel bijection from a half-open cube onto $A$ by finitely many pieces of orientation-preserving rigid motions. For the cube this needs no hypothesis. For general $A$ as above it follows from [Li, Theorem 1.1](https://hexagonmath.org/pdf/2612.09233v1).

**Theorem.** There is one countable locally finite group $\Gamma$ of everywhere defined, finitely piecewise rigid Borel automorphisms of $A$, preserving $\mu$, with ergodic hyperfinite orbit relation, such that the following holds simultaneously.

For every finite group $F$ of order $N\ge2$ and every symmetric coupling $\pi$ of $N$ copies of $\mu$ with finite Coulomb cost, there are embeddings of $F$ in $\Gamma$ acting freely everywhere whose randomly ordered orbit laws tend to $\pi$ in Wasserstein distance of order one and in Coulomb cost. For targets supported on pair distances at least $s>0$ one can keep a common positive separation everywhere, depending on $s,N$ and the chart.

In particular the infimum over those subgroups gives exactly the multimarginal minimum for every particle count. The ambient action is fixed before specifying even the number of particles. On the cube translations alone suffice.

## Finite fibres

Use cube coordinates, subdividing each side into $m$ equal parts with $m$ running through factorials. Write a point as $(i,t)$ with $i$ one of $M=m^3$ boxes and $t$ the relative position in the half-open unit cube. Conditional on $t$ the labels are uniform. Write $x_i(t)$ for the corresponding point of $A$.

Allow permutations of the labels depending in a Borel way on $t$. Each such map uses finitely many translations before transport by the chart. It is also of this form at every finer divisible level, since a box translation preserves finer relative position. Any finitely many such maps generate a finite group. At a common level there are only finitely many possible lists of permutations, and the generated group embeds in a finite product of symmetric groups, one per list.

The constant permutations alone act ergodically. Invariance gives the same conditional mean of an indicator in each box at every level, and the box partitions generate. Their orbit relation is the increasing union of the finite relations of equal relative position. Allowing variable permutations does not change that relation.

Two facts about the fibres will be used.

1. For any finite Borel partition of $A$, its empirical cell frequencies on these fibres converge to the cell volumes in $L^1(dt)$. For functions constant on a coarser box partition the averages are exact. Pull back the indicators to the cube and approximate by such functions, using the averaging contraction.
2. For some $C$ independent of $t,m,y$, the fraction of labels in $B(y,r)$ is at most $C(r+1/m)^3$. Pull the ball back by each of the finitely many motions. A translated cubic grid satisfies the estimate by disjoint small boxes. No regularity of the chart pieces is needed.

## Rounding and repair

Use a threshold $\delta>0$ small enough for the second fact below and a finite Borel partition into cells of diameter $h<\delta/4$. Discard the tuples of $\pi$ having a pair distance below $2\delta$, of mass $p_\delta$. Write $p_I$ for the remaining masses indexed by ordered cell words $I$ of length $N$. For $N\mid M$ request $\lfloor Mp_I/N\rfloor$ groups of labels of type $I$. Each coordinate requests its own label. The total demand for each cell is at most $M$ times its volume by the marginal identity.

If a cell is oversubscribed, delete requested groups containing it until its demand fits. Each deletion pays for at least one unit of the original total positive discrepancy, and never increases a discrepancy. Fill the remaining requests with distinct labels, then group unused labels arbitrarily in sets of size $N$. Call this last batch exceptional. The expected fraction of labels in exceptional groups is at most
$$
 p_\delta + N\,(\#\text{words})/M +
 N\sum_C \int |\mu_t(C)-\mu(C)|\,dt ,
$$
where $\mu_t$ denotes the empirical measure. The last two terms tend to zero at fixed mesh. Every requested group has separation at least $\delta$.

Repair all groups at this separation, even on atypical fibres. For a conflicting pair in a group $P$ choose one member $x$. Find a label $y$ in another group $Q$ such that $y$ stays at least $\delta$ from $P\setminus\{x\}$ and $x$ stays at least $\delta$ from $Q\setminus\{y\}$. The first prohibition excludes at most $(N-1)CM(\delta+1/m)^3$ labels. The second can be met by excluding all groups meeting the ball around $x$, at cost at most $NCM(\delta+1/m)^3$. Exclude $P$ too. For small $\delta$ and large $m$ a choice remains uniformly in $t$.

Swap $x,y$. The number of conflicting pairs strictly drops and no new conflict arises. There are at most $\binom N2$ times the initial number of exceptional groups in swaps. Thus only a constant depending on $N$ times that number of groups need be discarded from the original matching. All choices can use the first available label or word in finite orders, giving Borel maps.

Identify the positions of each resulting group with $F$ and transport its regular action. This acts freely at every point by the allowed permutations.

## Joint convergence

Conditionally on $t$, match each untouched requested group to mass $N/M$ of its original cell word in the retained law, taking disjoint portions in the sense of submeasures. Apply the same random ordering to the two tuples. The target remains $\pi$ by symmetry after completing the unmatched portions. On the matched part the maximum displacement is at most $h$ and the change in total cost is at most $2\binom N2 h/\delta^2$.

The expected unmatched mass is $O_N(p_\delta+o_m(1))$ for fixed $\delta,h$. The orbit cost there is at most $\binom N2/\delta$ per tuple. If $c$ denotes the Coulomb sum, then
$$
 p_\delta/\delta\le 2\int_{\{\min d_{ij}<2\delta\}} c\,d\pi\longrightarrow0 .
$$
The unmatched target submeasure is dominated by $\pi$ after averaging, so its cost tends to zero by integrability as its mass vanishes. Take $\delta$ decreasing, $h=o(\delta^2)$ and then $m$ sufficiently large at each step. Bounded diameter controls the unmatched contribution to the Wasserstein distance. For a separated law keep $2\delta<s$ fixed.

Finally the space of such laws with the sum of Wasserstein distance and absolute cost difference is separable, as a subspace of the product of the probability space with the real line. For each $N$ and group type choose countable dense sets also separately for each rational positive lower separation. Include the approximating actions for those targets and all constant permutations in $\Gamma$. This is countable, locally finite and has the stated orbit relation. Approximation by the dense sets gives the theorem for every target. This countability step does not require a measurable choice indexed by target laws.
