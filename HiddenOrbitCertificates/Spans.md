# Hidden comparisons in a binary span test

The [binary wire construction](../TwoStepReturnsAndOrbitCertificates/Orbits.md) realizes the following question inside common vertex orbits with elementary abelian automorphism group and orbit sizes in $\{1,2,4\}$. Columns of a binary matrix are enabled by isomorphism of pairs of rooted rigid colored graphs. Decide whether a target $t$ belongs to the span of the enabled columns. A positive comparison has exactly one map. Choosing which comparisons to use can still be ambiguous.

The certificates below use neither supplied active dependencies nor a negative comparison test. They concern this explicitly presented family, so they apply to the constructed graphs with their roles identified. The arguments do not assume that an arbitrary graph with the same orbit sizes comes with that presentation.

## Minimal sets of required maps

First consider an abstract extension of the test. The graph construction above is invoked only for the single-comparison columns. Allow a list of base comparisons. A column may require all maps for a specified subset of the list, followed by any fixed polynomial-time predicate of those maps. For a set $D$ of true comparisons, the enabled columns within $D$ are exactly those with requirement set contained in $D$ and predicate satisfied. These columns can be determined from the maps for $D$. Call $D$ feasible if these columns span $t$.

Guess a sorted set $D$ with the unique maps. Test feasibility and require failure after deleting any single member, dropping all columns requiring that member. Feasibility is monotone. Thus the number of accepting words is exactly the number of inclusion-minimal feasible sets of true comparisons. In particular a least feasible set on each positive input suffices. Coefficients of a solution are never guessed.

A different verifier uses forced comparisons. Begin with every column optimistic. Discard columns whose requirements have all been established and whose predicate fails. If the certified enabled columns already span $t$, stop successfully. If even the optimistic span misses $t$, reject. Otherwise, in input order find the first unverified base comparison whose removal with its dependent columns destroys optimistic feasibility. Require its unique map, then repeat. If there is no such comparison, reject. At success the recorded maps are unique by induction. On any positive input each requested comparison is true since it is needed even with the remaining optimism. Thus this works whenever the process does not stall on positive inputs. Redundant enabled columns need not be individually forced.

## Exploiting transitivity instead of individual comparisons

Suppose a single list of rooted rigid colored graphs is given. A column is indexed by an edge $e$ between two list positions and is active exactly for an isomorphic pair. Repetitions are allowed. Let $E$ be the true equivalence partition. For a partition $S$ refining $E$, retain all columns internal to its classes. Write $M_S$ for the retained matrix. Call $S$ feasible if
$$
M_S z=t
$$
has a binary solution. Certify $S$ by giving, within each class, the unique maps from the first position to the others. This establishes refinement of $E$ without any assertion that different classes are nonisomorphic.

Feasibility increases under coarsening inside $E$. A feasible partition is minimal precisely when **every** solution has support connecting every class. If some support disconnects a class, split that class into its connected components and keep the solution. Conversely any proper feasible refinement gives a solution with disconnected support in some class. The true partition itself need not be minimal.

### Two ways to certify minimality

For a class of size at most $c\log_2(n+2)$, where $n$ is the total input length and $c$ is fixed, try every nontrivial binary split and reject if the remaining columns still span $t$. Any proper feasible refinement witnesses some successful binary split. This gives an exact minimality test for those classes.

For larger classes choose a fixed integer $d\ge0$. By elimination express all solutions as $z(u)=z_0+D u$, using independent binary parameters $u_1,\ldots,u_s$. Write $B$ for the binary incidence matrix of the retained comparison edges. For each representative $r$ and other position $v$ in its class test for the existence of polynomials $f_e(u)$ of degree at most $d$ such that
$$
B\operatorname{diag}(z(u)) f(u)=\mathbf e_r+\mathbf e_v
\quad\bmod (u_1^2-u_1,\ldots,u_s^2-u_s).
$$
Use multilinear representatives. Equality of the reduced coefficients is a linear system in polynomially many unknowns for fixed $d$. Test consistency deterministically. Do not guess these polynomials.

At any binary assignment, this is a flow along selected edges. Summing the incidence equations on the component of $r$ shows that $v$ must be in it. Thus a passing test guarantees connectivity for every solution. Conversely if connectivity always holds, one may choose flows pointwise and interpolate on the binary cube to get degree at most $s$. Only existence at the fixed degree $d$ is assumed for this test.

**Theorem.** On positive inputs suppose there is a least feasible partition refining $E$. For each of its classes require either the logarithmic size bound or the stated flow identities of fixed degree. Then the problem has exactly one positive certificate, regardless of the number of dependencies or the sizes of the true isomorphism classes.

Indeed the least partition passes and every passing partition must be minimal. A least feasible partition is the unique minimal one. On a negative input no refinement of $E$ can be feasible.

For example, inside each of arbitrarily many disjoint large classes take two edge-disjoint spanning trees. Use binary linear equations tying all coefficients on the first tree to a bit $a$ and all on the other to $1+a$, with a separate parameter in each class. Such equations specify the rows of the matrix and the target. Require the internal graph comparisons to be true. The class partition is least even if different classes contain isomorphic graphs, because every solution selects a tree in each class. For the flow from $r$ to $v$, take the sum of the two tree paths as the constant vector $f$. Multiplication by the selected coefficients retains just the appropriate path. Thus degree zero suffices with unboundedly many free parameters and no forced tree edge.

Independent disjunction illustrates the remaining distinction. For two disjoint comparisons with equal nonzero columns and target that column, if both comparisons are true then each one separately gives a minimal set, and the two corresponding partitions are incomparable. Neither least-object hypothesis follows just from rigidity of the inputs.
