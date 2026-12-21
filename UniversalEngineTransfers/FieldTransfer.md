# Compiling arbitrary binary rounding tests simultaneously over all real subfields

Consider arbitrary finite or countable systems of tests on binary sites. A test uses distinct sites, has any finite arity, a rational cost table, a rational threshold and any set of forbidden outputs. Its expected cost uses independent input laws. Each site has one supported deterministic rule shared across all its tests. The inclusive convention requires avoidance of its forbidden outputs whenever the test cost is at most its threshold.

**Theorem.** There is a system using just the complementary triple tests of [Operation.md](Operation.md) at threshold $1/2$ such that, for **every** subfield $F$ of the reals, the original system admits rules on probabilities in $F$ exactly when the new system does. The new system can have planar incidence graph, with three triples per site at most and at most one common site per pair of distinct triples. Finite systems give finite systems.

Equivalently, the possible feasibility conditions of countable binary systems on $F$ are exactly membership of $F\cap\mathbb A$ in a closed downward set of subfields of the real algebraic numbers $\mathbb A$. Give subfields the topology of their indicator functions in $\{0,1\}^{\mathbb A}$. For finite systems replace closed by clopen. These statements concern feasibility across fields. No claim of efficient size or preservation of the number of rules is made.

## A finite test for dense domains

First let the system be finite. Even allow an arbitrary dense domain $D_i\subseteq [0,1]$ containing both endpoints separately at each site. Choose one full center $c_i\in[0,1]$ per site and also the singleton centers zero and one. A full center has indexing set $\{0,1\}$ even if its value is an endpoint. Singleton centers have the corresponding singleton indexing sets.

Call a vector of full centers weak if, for each test, every choice of one center at each involved site has cost at least the threshold whenever the product of its indexing sets contains a forbidden tuple. Existence of such a vector is necessary even on the dense domains. Indeed the closures in $[0,1]$ of the two output sets cover the interval by density, so they intersect. Choose a point in this intersection independently at each site. Approximate the prescribed forbidden tuple by laws approaching these points at the full-center sites and use the indicated pure laws at the other sites. Continuity gives the weak inequalities.

Fix **any** weak vector $c$. Keep at each site only the endpoints and the full center if it belongs to $D_i$, identifying repeated points. Then

$$
\text{feasibility on all the }D_i
\quad\Longleftrightarrow\quad
\text{feasibility just on these retained points}.
$$

Necessity follows by restriction. For sufficiency use the given labels at the retained points, select zero below $c_i$ and one above it. Any probability distinct from $c_i$ is a convex combination of $c_i$ and the endpoint of its selected label, with positive weight on the endpoint. At $c_i$ use just that point with its chosen label.

If a forbidden tuple is selected, expand the cost by separate affinity. Each contributing product of indexing sets contains that tuple. Thus every term is at least the threshold. Taking the selected endpoints at all sites of strict inequality to their centers and the retained points at all sites of equality gives a term with positive weight and exactly the forbidden labels. Its cost strictly exceeds the threshold by the assumed finite feasibility. This proves the equivalence, including degenerate centers at the endpoints.

For the strict convention just the weak vector suffices over every dense domain. Without a weak vector a finite rational obstruction exists even under strict comparisons. Indeed on the compact cube of vectors, the maximum shortfall among all required weak inequalities has a strictly positive minimum. If the list of inequalities is empty there is already a weak vector. Otherwise use a uniform rational grid of sufficiently small mesh. At each site choose neighboring grid values with labels zero then one, which exist by support. Taking the lower values as full centers, a failed weak inequality with at least the minimum shortfall persists when each chosen center shifts to either neighbor by uniform continuity. Choose the neighbors giving the specified forbidden tuple and use the indicated singleton laws. This contradicts feasibility on the grid.

## A single list of algebraic laws suffices

The weak vector conditions for rational data are polynomial over the rationals, so whenever feasible they have a real algebraic solution by real quantifier elimination. Choose one. For all subfields at once, the finite domain test above uses just the endpoints and at most one additional algebraic point per site when that point lies in the field. In particular when a weak vector exists, failure over any field is witnessed on at most three laws per site belonging to its algebraic part. Without a weak vector the preceding rational grid works over all fields.

As a function of the available algebraic points, infeasibility is upward closed. For every subset $E$ of the finite chosen algebraic list that already causes infeasibility on the retained points, impose the clause $E\not\subseteq F$. These clauses characterize feasibility. If no weak vector exists use the empty-set clause. For countable systems take the conjunction over finite subsystems, using compactness of the product of supported label choices on any given field. This proves the transfer to the single triple predicate by [AlgebraicFields.md](AlgebraicFields.md), which realizes all these clauses with the stated incidence bounds.

## The topology of the field condition

The space of subfields of $\mathbb A$ is compact. Failure to contain zero or one or failure of any field operation is witnessed by finitely many membership decisions, so its complement in the compact indicator cube is open. Every clause above gives a clopen downward condition. Conversely take a closed downward family and a subfield $K$ outside it. Choose a basic neighborhood of $K$ missing the family, specifying finite positive and negative membership lists. Let $E$ be the positive list. No member $L$ of the family can contain $E$, since otherwise $L\cap K$ would also belong to the family by downward closure and lie in that neighborhood. Thus the clause $E\not\subseteq F$ excludes $K$ while preserving the family. There are only countably many finite lists. If the family is clopen, its compact complement needs only finitely many of these exclusion neighborhoods $\{K:E\subseteq K\}$. This proves both exact classifications.
