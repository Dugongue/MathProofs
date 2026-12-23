# Finite certificates joining the three formulations

The following combines [the size schedules](Envelopes.md), [binary probes](Probes.md), [localization](Balls.md) and [external coloring](Connected.md). It gives a second family of finite tests with a positive outcome for bounded width. All quantifiers over programs below mean finite syntactic descriptions. We use no oracle for ranks, for graph classes or for the meaning of a formula.

## A locally verifiable Gram identity

A recipe specifies finitely many colors by unary predicates, a fixed number of copies of the vertex domain and an ordinary MSO formula $f(v,X)$ taking a vertex and a set on these copies. Subsort restrictions can be implemented by making other coordinates inactive. Require for each vertex
$$
 f(v,\varnothing)=0,\qquad f(v,X\triangle Y)=f(v,X)+f(v,Y)
$$
for all sets $X,Y$. Define $S_v$ by the singleton tests $f(v,\{z\})=1$. Require for every ordered pair
$$
 A(u,v)=f(u,S_v).
$$
The equalities of bits use only Boolean operations and the sets $S_v$ are given extensionally. Thus validity with some choice of the colors is one ordinary MSO sentence. The identity checks $A=FF^\top$ because additivity over the binary field is linearity and $F(v,z)=[z\in S_v]$. It avoids counting the overlap of two arbitrary sets.

On any nonuniversal host a fixed recipe valid on every supplied graph gives bounded width by the Gram criterion. Conversely every bounded-width family has one such recipe. This uses the linear form of the reverse construction there. For a finite union of recipes the same conclusion follows by taking the largest of the individual bounds, since selected subfamilies are allowed.

## Three lists of sentences

Each of the following lists can be generated effectively, allowing repetitions. For each list a nonuniversal class has bounded width exactly when a finite initial segment covers it, meaning that each graph satisfies at least one sentence in the segment.

1. The recipe sentences just described.
2. For each recipe, require every induced radius-two ball to admit that recipe. Quantify advice inside the center quantifier, relativizing to the ball. The bound is uniform over all balls for a given recipe because balls are supplied by marking the center. Use the [radius-two theorem](Balls.md) for sufficiency. For necessity take a uniform recipe for all induced subgraphs.
3. Use the two copies of the adjacency matrix. Enumerate fixed MSO descriptions of two auxiliary graphs on the shores, with unary advice, a transversal biclique threshold $t$, a ladder threshold $h$, and a recipe for strips. Permit a fixed number of unary colors per shore as marks, with one color per point. Take parts to be monochromatic connected components in the respective auxiliary graphs. Require no auxiliary biclique of side $t$ on distinct parts, no ladder of length $h$ on simultaneous transversals, and validity of the recipe on each individual strip. Use fresh recipe parameters inside the part quantifier. Each test is MSO by connectivity and bounded pattern tests. The [two-shore theorem](../SeeseCovers/Both.md) and [joint interpretation](../SeeseOneSided/Covers.md) with the copy matching give sufficiency. For necessity one may take complete auxiliary graphs and one color, threshold two, and a recipe for adjacency matrices on copies.

The third list also accepts families given initially by externally chosen connected parts, with no palette bound, if both exclusions hold uniformly and the strips have bounded width. Indeed the [recovery theorem](Connected.md) produces bounded palettes making those very parts monochromatic components. This is where arbitrary assignments of color names become legitimate unary advice. In particular success of the [finite laminar coloring tests](Colors.md) for fixed thresholds on a nonuniversal class implies coverage by some fixed sentence of the third list.

## A finite test for each prefix

Fix one list $\theta_1,\theta_2,\ldots$ and a computable size schedule $b$. Let $j(n)$ be the least positive integer with $q_{j(n)}$ at least the maximum quantifier rank of the first $n$ sentences. Test whether there is a graph $G$ of size at most $b_{j(n)}$ admitting the representatives of [the envelope construction](Envelopes.md) for $i<j(n)$ and falsifying every $\theta_1,\ldots,\theta_n$.

This is finite 3-SAT. Use the graph and comparison circuits of that construction. Compile each fixed sentence with point quantification expanded over vertices, set quantification over subsets and Boolean connectives implemented by gates. Force each output false. Gate conversion to clauses is the same as there. Reflection proves that satisfiability is exactly lack of coverage of $\mathcal E_b$ by that prefix. In particular this is an exact finite verification of a **uniform assertion over an infinite class**.

For each computable schedule the envelope has decidable theory, hence is nonuniversal by [finite satisfiability](../SeeseBoundaries/Logic.md). Consequently the following four stopping conditions are equivalent for the same schedule.

* Some terminal instance $\Phi$ is unsatisfiable.
* Some prefix of the global linear recipes passes the coverage test.
* Some prefix of the radius-two recipes passes.
* Some prefix of the partition and strip recipes passes.

Indeed all four mean that the envelope has bounded width. Thus the conjecture asks whether one of these searches must terminate for every total computable schedule. The procedures test proposals and do not select a successful proposal in advance.
