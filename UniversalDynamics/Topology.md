# Undecidable attraction with prescribed homotopy type

**Theorem.** For every nonempty connected finite simplicial complex $L$, there are fixed finite action sets, a fixed pair of weak preference lists against pure opponents, and a fixed union $K$ of product faces homotopy equivalent to $|L|$, with the following properties. The preference graph has just one sink and $K$ is its content. From an empty-input machine one can compute integer bimatrix payoffs of those orders such that

* on halting, $K$ is a minimal attractor for the two-population replicator flow,
* on nonhalting, an orbit outside $K$ approaches it in both time directions, and $K$ is Lyapunov unstable.

Thus even after fixing the entire target and both preference lists, attraction, minimal attraction and Lyapunov stability are simultaneously $\Sigma^0_1$-hard. The construction of the order type uses an existential choice of a finite color. If the preference lists may vary, the construction is uniform in $L$ as well. Ties are allowed.

A second result below places the same prescribed topology on a fixed set of probability matrices cut out by quadratic and linear equations, with undecidable attraction under conservative catalytic copying at rates arbitrarily close to one.

## Input and conventions

Use [the fixed-size interpreter and game construction](../FixedReplicator/README.md), F1 and F2, stopping at Section 8 of [Yuan and Sun](https://hexagonmath.org/pdf/2612.05984v1) before their strict modification. This distinction matters. With the original Section 2 tables in **forward** time, the dummy row $o$ weakly maximizes row payoff in every column, and all column payoffs against $o$ are equal. Indeed their reverse row payoff there is $-\Lambda$, and their reverse column payoff is zero. Subtract the dummy row payoff in each column from all row payoffs in that column and normalize the column player's constant against $o$ to zero. Rescale both tables by the same positive rational so the entries lie in $[-1/4,1/4]$. These operations preserve trajectories up to constant speed and all unilateral comparisons.

Write $I$ for the other rows and $J$ for all old columns. The old sink consists of all pairs except a single star corner with row in $I$. Its content $K_0$ is the union of the two faces where at least one star probability vanishes. It is contractible by straight-line contraction to a common vertex. The reduction from [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92) followed by the interpreter gives attraction in the halting case. Otherwise a nonstationary exterior orbit approaches $K_0$ in both time directions by Yuan and Sun, Theorem 1.3. We rely on these inputs throughout.

For row and column distributions $x,y$, each action's logarithmic growth rate is its expected payoff minus the population mean. All supports persist for finite time. A sink is a terminal strongly connected component for weak unilateral improvements. Its content consists of distributions whose support rectangle lies in the component. We use uniform attraction on a neighborhood.

## Attaching the complex

Identify one vertex of $L$ with $o$. Add its remaining vertices as rows $U$ and its maximal faces as columns $V$. On $(U\cup\{o\})\times  V$ pay both players zero on incidence and $-1$ on nonincidence. On $I\times  V$ and $U\times  J$ pay both players $-1$. Keep the old game unchanged. Clear denominators at the end.

The union of the old sink with the incidence pairs is the unique sink. Indeed incidence pairs communicate by ties along the connected incidence graph. The pairs with row $o$ in these two parts communicate by column ties. No unilateral improvement leaves the union. Every added forbidden pair can improve into it by changing the row, and the old omitted corner already has a path into it.

Write $P$ for the content of the incidence pairs in the new rectangle. The full content is exactly

$$
K=K_0 \cup (\{o\}\times \Delta(J\cup V_o)) \cup P,\qquad
V_o=\{v\in V:o\in v\},
$$

where $\Delta$ denotes a probability simplex. Indeed a rectangle using both old and new columns must use only row $o$. The middle simplex intersects the other two pieces in disjoint nonempty simplices. Its union with $K_0$ is contractible and intersects $P$ in a contractible subcomplex. Hence $P\hookrightarrow K$ is a homotopy equivalence. Here we use the elementary gluing fact for finite polyhedra that attaching a contractible subcomplex along a nonempty contractible subcomplex preserves homotopy type. The inclusion of the intersection into the attached piece is a cofibration and a homotopy equivalence, hence admits a strong deformation retraction.

For each vertex $i$ take the subcomplex of $P$ where the column support consists of facets containing $i$. These subcomplexes cover because any used row works. Their intersection for a nonempty vertex set $S$ is nonempty exactly when $S$ is a face of $L$. Within a nonempty intersection one can move the row distribution linearly to any chosen vertex of $S$, then contract the column simplex on facets containing $S$. Thus the finite subcomplex nerve lemma gives $P\simeq |L|$.

## Why the attachment introduces no new obstruction

The old product face is invariant, so its exterior witness survives in the nonhalting case. For the halting case we prove attraction by the full-past criterion of Yuan and Sun, Lemma 1.5. Take a compact neighborhood of $K$ so small that its intersection with the old face lies in a compact neighborhood testing attraction there. This is possible by compactness and $K$ intersecting that face exactly in $K_0$.

Write $a=x(I)$, $d=x(U)$, $r=x_o$, $b=y(J)$ and $c=1-b$. Shrink the neighborhood so that throughout it

$$
ac<1/100,\qquad db<1/100.
$$

Both products vanish on $K$. Consider an orbit staying in this neighborhood for its entire past. Use backward time $s$ increasing from zero.

**Case $a>0$.** Against old columns $o$ weakly beats all rows in $I$. Against new columns it beats them by one on $V_o$ and ties them elsewhere.

Let $w=y(V\setminus V_o)$. Also require $rw<1/100$ throughout the neighborhood. When $r>0$ the ratio $a/r$ is nondecreasing backward, with logarithmic derivative at least $y(V_o)$. If $r$ does not tend to zero, monotonicity and $a\le 1$ imply a bounded ratio and hence finite integral of $y(V_o)$ over the past. This coordinate sum tends to zero by bounded derivative.

We give the remaining estimates explicitly to handle possible changes in $r$. Whenever $b\in[1/10,9/10]$, the two product bounds imply $a,d<1/10$, hence $r>4/5$ and $w<1/80$. Thus $y(V_o)>1/10-1/80$. Consequently if $r$ does not tend to zero, eventually $b$ avoids the entire middle interval. If $r$ tends to zero or is identically zero, the same conclusion follows immediately from $r>4/5$ on that interval. By continuity either $b<1/10$ for the whole tail or $b>9/10$ for the whole tail.

In the low-$b$ tail the mean forward payoff of rows in $I$ is at most $-9/10$. Require additionally that the total mass of nonincident pairs in $(U\cup\{o\})\times  V$ be less than $1/100$ throughout the neighborhood, again possible since it vanishes on $K$. The population mean row payoff is at least
$-a/4-ac-db-1/100\ge-1/4-3/100$.
Thus $\log a$ grows at a uniformly positive rate backward, impossible.

In the high-$b$ tail each row of $U$ earns at most $-9/10$, so the identical population bound forces $d=0$. Now every old column weakly beats each new column against $o$, and beats it by at least $3/4$ against $I$. If $c>0$, the backward logarithmic derivative of $c/b$ is at least $3a/4$. Since $d=0$, either $a=1$ or monotonicity of $a/r$ bounds $a$ below by a positive constant on the tail. This contradicts $b>9/10$. Hence $c=0$, and the entire orbit lies in the old face. The choice of neighborhood puts it in $K_0$.

**Case $a=0$.** The restricted game pays both players zero on allowed pairs and $-1$ on forbidden ones. Each old column now represents a singleton facet $\{o\}$. Let $Z$ be the total forbidden mass. In forward time the derivative of the common expected payoff $-Z$ equals the sum of the two variances of pure-action expected payoffs under their own distributions, by the replicator equations. Equality holds exactly at stationary points. There are only finitely many stationary values. For any fixed pair of supports and two stationary profiles on them, crossing the first row distribution with the second column distribution gives both original values by indifference. Shrink the neighborhood once more so $Z$ on this face is below every positive stationary value, imposing no restriction if there are none. This works because here $K$ is precisely $Z=0$. Along a full past $Z$ increases weakly to a limit. Every accumulation point has constant $Z$ along its orbit by continuity and thus is stationary. The limit must be zero, proving membership in $K$.

This proves attraction. Yuan and Sun, Lemma 1.6 gives minimality. Uniform attraction gives stability by continuity on bounded time intervals, whereas an exterior orbit approaching the set backward contradicts stability. Finally apply the finite-color argument of F3 to the complete lists of weak orders of the constructed games, including ties. The sink and content are unchanged by this selection.

## A fixed quadratic target in a probability simplex

For every $L$ as above, fix the resulting dimensions and sink $H$. In the simplex of probability matrices take

$$
E=\{Z\mid \text{every two-by-two minor vanishes and } Z_{ij}=0\text{ for }(i,j)\notin H\}.
$$

For any positive rational $\epsilon$ there is a computable reduction with exactly the same dichotomy for $E$ under conservative bimolecular copying with rational rates in $[1,1+\epsilon]$. This holds simultaneously in the whole simplex and in every ordinary or nonnegative rank bound at least one. The reaction list is fixed.

Indeed apply [the copying realization and phase map](../FixedReplicator/Geometry.md), G1 and G2. The product map $(x,y)\mapsto xy^T$ identifies $K$ homeomorphically with $E$ by taking marginals. All the indicated phase spaces are forward invariant and contain every independent product. Uniform attraction pulls back to a neighborhood under the continuous phase map by its uniform exponential tracking bound. Any smaller attracting invariant subset of $E$ would restrict to one within independent products, contradicting minimality. The two-sided exterior orbit lifts by the product map and still witnesses instability in every indicated space. This proves the claim without any promise of global pointwise convergence in the enlarged game.
