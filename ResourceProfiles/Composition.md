# Compiling and composing a finite multilevel diagram

Use stock in $\mathbb N^d$ and channels with a finite chain of grades including off. A port for threshold $k$ is on when the grade is at least $k$. Keep the antichain of minimal successful stocks for each port. The ports of one channel must be nested. Write $\uparrow F$ for the upward closure of an antichain and $\min$ for removing dominated vectors. The empty frontier never activates and $\{0\}$ always activates.

## A compilation and replacement theorem

For the independently graded engine of [Degrees](Degrees.md), every finite nested table can be compiled into a family of placed two-terminal tensor tests with the following properties.

1. At each stock the deliverable diagonal thresholds recover exactly the desired table.
2. The resulting channels uniformly simulate a second such engine exactly when they dominate its grades at every stock. The test uses only finite antichains.
3. This order is also replacement in every typed context built from the positive port operations below, including feedback. Failure has a finite stock and a single port as a separating experiment.

**Construction and proof.** Apply [network synthesis](Networks.md) separately to each port. Connect the diagonal **feasibility predicate** to the enable input for that threshold. This is a decision interface. The engine can evaluate it by finite integer arithmetic on stock. The network proves physical realizability of the requested equality tensor whenever enabled. The streams and jump languages are external services. Neither their contents nor the solution to a halting question is encoded by finite cut capacities.

To replace $B$ by $A$, for each minimal vector $b$ of each port of $B$ find a vector of the corresponding $A$ port below $b$. This is equivalent to upward inclusion. Successful comparisons yield the single-query compiler of the representation theorem. Failure gives the concrete stock $b$ at which a witness stream is missing. A tester can select that port alone. For contextual sufficiency every operation below is monotone in the ports used positively. Apply the representation theorem to the resulting diagrams. The identity context proves necessity. This also works with a single common grade for all externally selected streams using the common-depth theorem and its stream-presence ports.

## Exact operations

For two port antichains $F,G$:

| Operation | Result |
|---|---|
| Either test | $\min(F\cup G)$ |
| Both with shared stock | $\min\{f\vee g\}$ |
| Both with stock split between them | $\min\{f+g\}$ |
| Stock translation $x\mapsto Mx$ | minimal $x$ satisfying some $Mx\ge f$ |

Pairs range over $F\times G$ and $\vee$ is coordinatewise maximum. For the last row assume a nonnegative integral matrix. When $F$ is nonempty, truncate every input coordinate at the largest target coordinate across $F$. Each output sum that changes still meets its target since one positive contribution already reaches that bound. This gives a terminating enumeration. The other rows follow directly by allocating witnesses. Simultaneous thresholdwise use preserves nesting. Split stock here defines tests for individual demands. Delivering a whole menu simultaneously requires a joint demand port with all allocations accounted for.

**Substitution.** Suppose producing one unit of input $i$ has frontier $L_i$. Replace each recipe $f$ by the sum of $f_i$ copies of $L_i$ for each $i$, taking the union over recipes and minimizing. This is exact for independently paid units because expanding a witness lists precisely these choices. Nested substitutions associate by flattening the witness tree. When a single upstream output can be shared across all consumers, evaluate the joint demands first. For Boolean ports this means substituting monotone formulas with shared conjunction. One bit required by two consumers costs two units under split and one under sharing.

**Feedback.** On a finite list of ports specified by positive formulas in these operations with fixed stock translations, start at empty and iterate simultaneously. This ascending sequence stabilizes after finitely many steps. Otherwise one port changes infinitely often, and a new vector from each strict increase in it has no earlier vector below it, contradicting Dickson's lemma. The stable value is least by induction against any solution. Induction on iterations identifies it with finite derivations when each formula uses finite witnesses. Thus a cycle cannot activate itself without a seed. The construction is uniform on finite syntax. Negated feedback is outside this result.

## Optimal adapters

A single reserve vector $z$ must allow every successful stock of $B$ to run $A$ at stock increased by $z$, at every port. Its complete feasible region is
$$
 \bigcap_{i,k}\ \bigcap_{b\in F^B_{i,k}}
 \uparrow\min\{(a-b)_+ : a\in F^A_{i,k}\}.
$$
Necessity follows by trying $b$. Sufficiency follows by monotonicity. Empty intersections are universal. Minimize any computable nondecreasing cost on its minimal vectors, reporting infeasible for an empty region. Composition of two reserves adds their vectors by applying the two inclusions successively. In particular the least linear cost obeys the directed triangle inequality. These residuals are antitone in the obligations and are used as optimizers outside positive feedback.

For a concrete two-level comparison, let $B$ require $(1,0)$ at its lower threshold and $(1,1)$ at its upper one. Let $A$ require either $(2,0)$ or $(0,2)$ below and $(2,2)$ above. The lower test allows reserves $(1,0)$ or $(0,2)$ and everything above either. The upper requires $(1,1)$, which suffices for both. The cheapest unit-price uniform reserve therefore costs two. The compiler routes all original queries after adding this reserve, independently of the original stock.

## Coarsening to familiar complexity labels

The [integer game construction](../FrontierCalculus/Grades.md) can use these gates on any finite stock diagram by making each threshold predicate a switch. At depth $j$ take correction $z+2w$ with $z$ killed on the Boolean threshold and $w$ killed on the exact threshold. The unrestricted, parity and exact ideals follow immediately. The nested Boolean and exact chains then give the polynomial hierarchy, polynomial space and arithmetic grades under that construction's hypotheses. This consequence supplies ordinary finite arithmetic realizations of the gates. The converse simulation statement proved above uses the richer oracle interfaces. It supplies no separation of polynomial complexity classes.
