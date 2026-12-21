# Completing the probability simplices in norm

The compatible witnesses of [Towers.md](Towers.md) can be realized on a single closed sublevel in a product of complete metric spaces. Infinite-support laws are allowed here and continuity is measured in the ordinary total variation topology.

Let $C$ be a countable zero-one matrix. A finite set of rows is **covered** if some column is zero on all of it. Suppose every uncovered finite set contains an uncovered set of at most four rows. Assume there is a marked identity block of size four with disjoint-support sphere $D$. Use probability laws $p,q$ in the respective $\ell^1$ spaces. Their expected cost $E=p^\top Cq$ is absolutely convergent and continuous.

**Completion theorem.** Fix $0\le t<1/4$. Write $Y=\{E\le t\}$ with its norm topology. Take any increasing finite rectangular exhaustion containing the mark from the start, and let $Y_j$ be the corresponding finite sublevels. Give $Y_{\mathrm{fin}}=\bigcup_j Y_j$ the final topology of these finite stages. Inclusion $Y_{\mathrm{fin}}\to Y$ is a homotopy equivalence relative to $D$. A homotopy inverse takes a neighborhood of each point into some finite stage, continuously in that stage.

## Moving inside the cost bound

For $t>0$ we first move boundary points strictly inside the bound. At any point with $0<E\le t$, either a pure row or a pure column strictly improves the cost against the other law.

Indeed, if no row improves, every row of positive probability has conditional cost exactly $E$, by averaging. For any four or fewer such rows, the sum of their conditional costs is less than one. A union bound under $q$ gives a column covering them. The hypothesis now implies every finite subset of the support of $p$ is covered. Choose one of mass greater than $1-E$. A covering column then has cost strictly below $E$, proving the claim.

The strict improvement regions indexed by pure actions give an open cover of the positive-cost part of $Y$. Use a locally finite continuous partition of unity subordinate to this cover, available for metric spaces. Average the proposed improving pairs $(\delta_i,q)$ or $(p,\delta_j)$ with these weights to obtain $(P,Q)$. Then

$$
\Delta=2E-P^\top Cq-p^\top CQ>0.
$$

With $\chi$ continuous, zero for $E\le t/3$ and positive for $E>t/3$, valued in $[0,1]$, interpolate simultaneously toward $(P,Q)$ to fraction $\chi(E)\Delta/4$. Extend by the identity at zero. At fraction $s$ the cost is

$$
E-s\Delta+s^2(P-p)^\top C(Q-q).
$$

The quadratic coefficient has absolute value at most two, by expanding into four costs in $[0,1]$. Thus cost never increases during this interpolation and every boundary point ends strictly inside. All exact points are fixed.

Locally only finitely many new pure actions occur, including near zero where the interpolation is constant. On each compact finite stage this homotopy therefore uses only finitely many added coordinates, so it is continuous into a finite stage when restricted there.

## Trimming infinite tails continuously

At the resulting point write $\delta=(t-E)/2$ when $t>0$. For $t=0$ skip the first step and use $\delta=1/4$. Given a law $p$, choose $\lambda>0$ so that

$$
\sum_i\min(p_i,\lambda)=\delta/2.
$$

There is a unique such value by continuity and strict increase until the sum reaches one. The sum changes uniformly in $\lambda$ by at most the $\ell^1$ change of the law, so the solution depends continuously on the law and on $\delta$. Replace every entry outside the marked rows by $[p_i-\lambda]_+$, retaining the marked entries, and renormalize. Apply the corresponding construction independently to the column law.

Each law changes by at most $\delta/2$ in total variation since the discarded mass is at most that large. During straight interpolation to the new laws the cost increase is at most $\delta$ by the sum of the two total variation distances. At zero cost, only existing support is used, so cost remains zero throughout. The distinguished sphere is fixed. The endpoint has locally finite support in the following strong sense. Near the given law the cutoff stays bounded below by a positive number, and all but finitely many entries of all nearby laws are below this number by $\ell^1$ closeness. Thus the endpoint map locally lands continuously in one finite stage.

Combining the two steps gives the asserted map $Y\to Y_{\mathrm{fin}}$ and its homotopy to the identity after inclusion. The same homotopy restricts continuously to $Y_{\mathrm{fin}}$, since on each compact stage throughout the parameter interval it takes values in a finite stage and the final topology is preserved on taking product with the compact interval. This proves the relative equivalence.

## Actual retractions and exact classes

Write $\mathcal R(Y)$ for retractions onto $D$ with the compact-open topology. Restriction gives a continuous map to the space of compatible retractions of the finite stages, with its product subspace topology. In the other direction compose the assembled finite-support map with the homotopy inverse just constructed. This is continuous on mapping spaces because each compact subset of $Y$ maps into a single finite stage, by the local property and a finite subcover. The two composites preserve path components in the sense that each object and its image under the composite are joined by precomposing with the indicated homotopies. These paths are continuous in the compact-open topology, and on the compatible side this holds stage by stage. Hence the induced maps of path-component quotients are mutually inverse homeomorphisms. Degrees on any further marked blocks agree by homotopy.

For the towers constructed in [Towers.md](Towers.md) the covering hypothesis holds. The columns are all nonempty faces in the increasing union of complexes. If a minimal finite nonface had more than four vertices, all its proper faces would already be present together at some finite stage, contradicting the nonface bound there. Thus **every closed subset of integer sequence space is the quotient by path components of the retraction space of one such closed norm sublevel**, with a continuous section and degree coordinates as in that note.

## Projected observations

For any matrix satisfying the covering hypothesis with countably many further disjoint marked blocks, the set of all simultaneous recorded degrees of retractions is analytic in integer sequence space. Choose an exhaustion including the first $j$ marks by stage $j$. At each finite stage the relative homotopy classes of retractions form a countable set, by compatible triangulation and relative simplicial approximation. Equivalently, the retraction space is a subspace of a separable space of continuous maps on a compact metric domain with the uniform topology, and each component is open by normalized straight interpolation on a round target sphere.

Give these countable class sets the discrete topology. Sequences obeying the restriction equations form a closed subset of their product. Every compatible sequence of classes has compatible representatives by the homotopy extension property at each finite step. The completion theorem then gives a retraction on $Y$ with those degrees. The output list is a continuous image of this closed sequence space, proving analyticity. Injectivity on classes is unnecessary for this direction.

Conversely every analytic subset of integer sequence space is a projection of a closed subset of two copies of integer sequence space. Interleave their coordinates, use the construction for closed subsets, and mark for observation only the first list. This gives exactly the prescribed analytic set, on the ordinary norm sublevels for all $0\le t<1/4$ with the same matrix.
