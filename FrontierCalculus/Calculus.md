# Comparing, transforming and composing frontiers

An inventory is $x\in\mathbb N^d$. A frontier $F$ is the antichain of minimal successful inventories for an upward-closed task. Its successful set is $U(F)=\{x : \exists f\in F,\ f\le x\}$ in coordinate order. Dickson's lemma makes every frontier finite. Write $\min$ on sets of vectors for keeping only minimal elements. The empty list means impossible and the list containing the zero vector means free. Boolean resources use just indicator vectors, with excess copies ignored.

## A complete comparison calculus

Say $F$ guarantees $G$ if every inventory sufficient for $F$ is sufficient for $G$. This is precisely
$$
\forall f\in F\ \exists g\in G,\quad g\le f.
$$
A failing $f$ is itself a separating inventory. For an ordered list of nested grades compare their threshold frontiers separately. This decides pointwise comparison of the entire diagrams. It compares capability under the chosen resource convention. An actual simulation of one mathematical object by another requires a specified transformation, as in [Boolean tensor maps](Geometry.md).

| Operation | Minimal inventories |
|---|---|
| Either task | $\min(F\cup G)$ |
| Both tasks, stock reusable | $\min\{f\vee g:f\in F,g\in G\}$ |
| Both tasks, stock consumed separately | $\min\{f+g:f\in F,g\in G\}$ |
| Additions needed at $x$ | $\min\{(f-x)_+:f\in F\}$ |
| Uniform supplement making $F$ guarantee $G$ | $\displaystyle\bigwedge_{f\in F}\min\{(g-f)_+:g\in G\}$ |

Here $\vee$ inside a vector formula takes coordinatewise maxima. The large meet uses the reusable-both operation, starting from the free task. The first four formulas follow by choosing witnesses to the inventory inequalities. The last one has a stronger characterization. Denote it by $G:F$. Then

$$
U(H+F)\subseteq U(G)
\quad\Longleftrightarrow\quad
U(H)\subseteq U(G:F),
$$

where the left plus is the consumed-separately operation. Indeed for every $h$ the requirement is $h+f\in U(G)$ for every minimal $f$. This is exactly simultaneous satisfaction of all the residual requirements. In particular $(G:F):H=G:(F+H)$. These are also the sum, intersection, product and ideal quotient rules for [monomial ideals](https://www.math.uni-sb.de/ag/schreyer/images/PDFs/teaching/ws1617ag/book.pdf#page=55), by sending a vector to its exponent monomial.

### Adaptive versus uniform cost

For nonnegative linear prices $w$, the least worst-case cost when the supplement can depend on the observed inventory is
$$
d_w(F,G)=\max_{f\in F}\min_{g\in G}w\cdot(g-f)_+.
$$
Use zero for an empty outer maximum and infinity for an empty minimum. It suffices to inspect minimal $f$ because extra inventory never increases the cost. The least uniform cost is the minimum price of a vector in $G:F$. Both directed costs obey the triangle inequality. Compose the supplements sequentially, using the intermediate inventory in the adaptive case. With positive prices zero cost is precisely guarantee. The maximum of the two directions of either distance is therefore an extended metric on frontiers.

The gap is unbounded. Let $G$ require all $d$ unit resources and let $F$ consist of all vectors missing exactly one of them. Unit prices give adaptive cost one and uniform cost $d$. In general the uniform cost is at most $|F|$ times the adaptive cost when the latter is finite, by taking the coordinatewise maximum of individually optimal supplements. The example is sharp.

## Transformation rules

A fixed additive conversion $x\mapsto Mx$ with a nonnegative integer matrix carries $F$ to the minimal image vectors $\min\{Mf\}$. This describes the upward closure after allowing extra output stock. To pull back $G$, solve $Mx\ge g$ for each $g$. For a minimal solution every positive coordinate $x_i$ has some row $j$ where removing one copy violates the inequality. Thus $M_{ji}>0$ and
$$
(x_i-1)M_{ji}<g_j,
$$
so $x_i\le\max_j g_j$. Enumerate that finite box and minimize across all targets. This bound includes zero columns. Conversion pullbacks compose in reverse order, commute with union and reusable intersection, and need not preserve disjoint consumption: one input producing both outputs can simultaneously meet two different demands.

For a library of **consumable** implementations, each unit of type $i$ costs one recipe from a frontier $P_i$ on the source inventory. The compiled frontier is
$$
\min\bigcup_{f\in F}\left(f_1P_1+\cdots+f_dP_d\right)
$$
where $kP$ is a $k$-fold sumset with $0P$ free. Expand a witness tree into its leaves to prove the formula and associativity of substitution. Minimizing intermediate lists is safe by monotonicity. For Boolean installations with sharing, replace repeated consumption by reusable intersection over the required types. This gives ordinary substitution of monotone Boolean functions and again composes associatively. The two semantics are different. If combinations create new joint capabilities, one must first include those alternatives in the target frontier.

## Exact topological cost for monotone observations

Suppose one free readout interferes with a computation by an unknown sum of independent integer coordinates. An optional observer kills a specified subset of coordinates by requiring each to be zero. The underlying equality is recovered exactly when no coordinate survives. The safe sets form a simplicial complex $K$ on the observer labels. For each hidden coordinate, the labels missing it form a face, and the safe sets are the union of the corresponding full simplices. Therefore at least one coordinate per facet of $K$ is necessary, and one per facet is sufficient. This counts coordinates in the independent-coordinate model.

For [nested grades](Grades.md), write $K_B$ for the inactive complex of a given depth and $K_A$ for its nonexact complex. A common bank of independent coordinate filters, reused with different weight rows at different depths, needs precisely one coordinate per **distinct** facet among all these complexes, allowing weights $0,1,2$. Indeed at each depth the nonexact states are the union of the simplices for nonzero weights and the inactive states the union for odd weights, assuming only the three prescribed ideals. Hence every facet must occur. Conversely assign weight one on facets of $K_B$, two on the remaining facets of $K_A$ and zero otherwise. Each maximal inactive face lies in a nonexact face. This proves the exact count, including repeated and empty complexes. General linear observations can do better, so this equality is architecture-specific.

### Exact compression of arbitrary correction ideals

More generally request a nonnegative ideal generator $g_j(S)$ at each depth $j$ and installation $S$, with $g_j(S)$ dividing $g_j(T)$ for $S\subseteq T$. Use the convention that zero divides only zero. In the independent-coordinate model with arbitrary integer weights, keep a single column labeled $S$ precisely if at some depth
$$
g_j(S)\ne\gcd\{g_j(T):T\supsetneq S\},
$$
taking the empty gcd as zero. Give this column weight $g_j(S)$ at each depth. A column labeled $T$ survives precisely on subsets of $T$.

This realizes the entire array and has the minimum number of columns in that architecture. For sufficiency descend from larger sets. The gcd of all weights on strictly larger labels is the gcd of their realized generators, by taking the union of their surviving column sets. An omitted column is therefore redundant, and an included column sets the desired gcd by divisibility. Conversely, without a column labeled exactly $S$, every column surviving at $S$ survives on some strict superset. The displayed equality would have to hold at every depth. This proof counts a column once even if it is indispensable at several depths. For the three-ideal table it reduces to the distinct-facets count.

## Inverse design on numerical budgets

Any finite chain of nested upward subsets of $\mathbb N^d$ can be implemented at the level of **best available grade** with a finite set of colored installations. For each minimal vector of each grade create a separate bundle with $f_i$ distinct labels of color $i$. A subset earns the grade when it contains an entire bundle of that grade or a higher one. Empty bundles are allowed. Feed these upward families to [the integer game](Grades.md). An inventory can install any subset respecting its color counts. It reaches a specified grade exactly when it dominates a minimal vector at that grade. This proves the construction, including incomparable recipes. It is a budget for selecting different instruments of the same color. Identical grouped tensor copies obey stronger restrictions, used in [the repeated-task analysis](Capacity.md).