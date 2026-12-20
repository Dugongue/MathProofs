# Repeated activation, hidden recipes and nonlinear prices

## Resource model

Consider a frontier consisting of doubles $2e_i$ on $r$ types and squarefree mixed recipes $\mathbf1_E$ for an antichain $\mathcal C$ of subsets of size at least two. Each task consumes its inventory separately. This is a packing problem for independent implementations. One installed universal device can of course be reused under a different convention.

Here is how the shape arises in a grouped tensor model. A nonempty support passes two finite tests when every nonempty restriction to an index box is connected by single-site changes, and whenever two indices in one slot share a completing tuple, a third index (possibly one of them) accepts that tuple and has its completion set contained in both. Call failure activation. With joint indices at shared sites these failures persist on adding nonempty factors: freeze new indices at an allowed tuple for disconnection, and project any proposed joint refinement to recover a refinement in the old support. Rectangles just filter or duplicate indices and cannot cause failure. For connectivity lift projected paths choosing available copies at each site and adjust duplicates one site at a time. Refinement lifts by taking a productive duplicate.

Every connected nonrectangular support contains three corners of a two-slot square with the fourth absent. Otherwise adjacent changes in distinct slots commute along supported paths. Grouping changes in any chosen slots first realizes every hybrid of two supported tuples and forces rectangularity. In the grouped square of a triangle, label the missing corner $11$ and restrict the two joint indices at each active site to $01,10$. Only opposite choices survive, witnessing disconnection. Thus individually failing types give unit recipes and can be counted separately, while nonrectangular passing types give all the doubles. Remaining minimal recipes must be squarefree. The packing results below depend only on this frontier shape.

For context, when entries are finite subsets of naturals and the tensor unions their sumsets, these two tests distinguish interval replacement from the ability to synthesize union. We use the inventory explicitly as input below. No general tensor-rank multiplicativity assumption is involved.

## The exact correction to linear growth

Let $\nu(x)$ be the maximum number of tasks for nonnegative integer stock $x$. For a subfamily $S$ let $d_i(S)$ count the chosen mixed recipes using type $i$. Then

$$
\nu(x)=\max_{S\subseteq\mathcal C,\ d(S)\le x}
\left(|S|+\sum_i\left\lfloor\frac{x_i-d_i(S)}2\right\rfloor\right).
$$

Indeed two uses of the same mixed recipe can be replaced by a double at each of its types, freeing no less capacity and serving at least two tasks. Fill the remainder with doubles. Equivalently
$$
2\nu(x)=\sum_i x_i-\min_{S:d(S)\le x}
\left(\sum_{E\in S}(|E|-2)+\sum_i((x_i-d_i(S))\bmod 2)\right).
$$

Consider an optimal selection with the fewest mixed recipes. No two chosen sets share two or more types, since removing both would free at least two doubles. At any used type the unused remainder after subtracting mixed uses is even: otherwise removing one incident recipe would allow another double, contradicting minimality. On $s$ positive stock types this gives $d_i\le s-1$ since the other members of sets through $i$ are pairwise disjoint and nonempty.

**Sharp stabilization.** For fixed stock $x$, every even $n$ gives $2\nu(nx)=n\sum x_i$. For odd $n$ the deficit from $n\sum x_i$ is constant once $n$ reaches the largest odd integer at most $s-1$, for $s\ge2$. With fewer active types there is nothing to mix.

To prove it minimize the displayed deficit without the numerical stock bounds, using only types in the support and using parity $x\bmod2$. Among minimizers take the fewest sets. Removing two sets with intersection size $k\ge2$ cannot increase the deficit: the size term drops by $|E|+|F|-4$, and at most $|E|+|F|-2k$ parity entries can worsen. Removing a set incident to a mismatched parity likewise cannot increase it: at least one toggled entry improves and at most $|E|-1$ worsen. Thus the same degree and parity bounds hold. At odd stock coordinates the used degree is odd and at most the stated cutoff. Positive even stock coordinates supply at least twice the cutoff, enough for $s-1$. Hence a relaxed optimum is feasible.

For sharpness let $l$ be that largest odd integer and take $l$ different pair recipes from a central type to distinct leaves, with remaining types isolated. Give every type stock one. At odd dilation $n$, choosing $k\le\min(n,l)$ edges gives gain $\lceil k/2\rceil$ over doubles alone. The stable gain is first attained at $n=l$. This is an explicit period-two result. For general background on eventual quasipolynomial behavior see [Shen, Parametrizing an integer linear program by an integer](https://arxiv.org/abs/1510.01343).

## Recovering all interactions from the odd correction

For every odd $n$ and every subset $A$,
$$
\nu(n\mathbf1_A)>|A|\lfloor n/2\rfloor
\quad\Longleftrightarrow\quad
A\text{ contains a mixed recipe}.
$$
One mixed use fits in the otherwise unused units. Without it only doubles are available. Therefore the minimal positive-gain subsets recover the whole antichain, even from **one bit per subset** at a single odd scale. On a minimal mixed subset the gain is exactly one. All even scales and the limiting linear rate erase this information.

## A complete price threshold

Charge for a purchased stock $y$ by
$$
C(y)=\sum_i w_i\phi(y_i),\qquad w_i>0,
$$
with $\phi(0)=0$, $\phi(1)=1$, strictly positive increments and
$$
\phi(t+2)-\phi(t)\le c(\phi(t+1)-\phi(t)),\qquad c=\phi(2).
$$
Examples include $\phi(t)=t^p$ for real $p\ge1$, with $c=2^p$ by integrating the derivative and using $t+2u\le2(t+u)$. Another is $\phi(t)=t+\lambda\binom t2$, $\lambda\ge0$, with $c=2+\lambda$.

**Theorem.** For fixed type set and all its doubles, two antichains give the same minimum purchase prices for every positive weight vector and every positive demand exactly when their mixed recipes of size strictly below $c$ coincide.

In any purchase plan remove a use of $E$ with $|E|\ge c$, writing $y$ for the remaining consumption. Its incremental cost was the sum over $E$ of $w_i(\phi(y_i+1)-\phi(y_i))$. Buy a double at a type attaining the smallest of these increments. It costs at most $c$ times that minimum, so replacement never raises total cost. Iterate. This holds even at equality, where a mixed implementation may tie.

Conversely take a recipe $E$ with size below $c$. Give weight one on $E$ and weight larger than both $r$ and $c$ outside. At demand one the unique cheapest recipe is $E$ by the antichain property. More generally reading prices with unit weights on each subset and large weights outside detects whether it contains a recipe of size below $c$, by testing for price strictly below $c$. Take minimal positive subsets to recover exactly the visible recipes.

Thus powers of exponent $p$ recover all possible frontiers on $r\ge2$ types exactly when $p>\log_2 r$. Necessity uses the full-set recipe versus no mixed recipe. Arbitrarily many demand queries do not move this threshold.

## Optimizing nonlinear purchases

For fixed rational $\lambda\ge0$ use the quadratic price above, positive rational weights, explicitly listed recipes and demand $m$ in unary. At $\lambda\le1$ discard recipes of size at least three. Build $2m$ clones of every type with vertex costs its successive weighted marginal prices. Join distinct clones of the same type and all clones of each allowed pair of types. A size-$m$ matching uses one edge per task. Replacing the used clones of each type by its cheapest prefix is always possible, so the least sum of endpoint costs is exactly the purchase optimum. Reduce to minimum-weight perfect matching by adding enough independent dummy vertices to absorb all unused clones at zero cost, joined to every original clone. Use the [polynomial-time weighted matching algorithm](https://homepages.cwi.nl/~lex/files/dict.pdf#page=85).

For $\lambda>1$ the decision problem is NP-complete even with unit weights and triples as the only mixed recipes. Each triple costs at least three marginal units. Every double costs at least $2+\lambda>3$, and any repeated positive use of a type raises the cost strictly above its linear count. Total price at most $3m$ is therefore equivalent to $m$ disjoint triples, giving [three-dimensional matching](https://mathworld.wolfram.com/Three-DimensionalMatchingProblem.html). A list of $m$ recipes is a polynomial certificate. This transition concerns procurement from an explicit frontier, independently of the undecidability of the activated tasks.