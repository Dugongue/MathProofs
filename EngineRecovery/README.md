# Optimal recovery from priced comparisons

A real 1-Lipschitz function on a metric space has value zero at a base point. We can purchase bits comparing differences of its values with rational thresholds. What is the least uniform error we can guarantee for several signed averages with a common worst-case budget?

The [solver and tests](Source.md) extend the Universal Engine's observation planner. They give exact minimax error, an adaptive tree of least price attaining that error, and certificates for the continuous optimization in every observation cell. The proof below is mathematical. The code uses rational arithmetic and finite tests.

## Input and example

Write $x_i=f(p_i)$ at all sampled points, including $x_0=0$. Set bounds $D_{uv}=d(p_u,p_v)$ for the metric case. More generally any finite rational matrix imposing $x_v-x_u\le D_{uv}$ is allowed if the system is consistent. Question $[u,v,w,c]$ asks if $x_v-x_u\le w$ at positive integral cost $c$. Each output row $a$ requests $a\cdot x$. Loss is the largest absolute coordinate error. The budget is a nonnegative integer. Use integers or fraction strings for rational data.

Save this input as case.json and run `python recovery.py < case.json`. Run `python test_recovery.py` for the checks.

```json
{"bounds":[[0,1,2],[1,0,1],[2,1,0]],"questions":[[0,1,0,1],[1,2,0,1],[0,2,0,2]],"outputs":[[0,"1/2","1/2"],[0,2,-1]],"budget":2}
```

Of eight bit strings only six occur. The first two tests recover $( (x_1+x_2)/2,2x_1-x_2 )$ to error $1$. For example, when both replies are false the output is $(3/4,0)$. The second coordinate is the difference of two increments. Even after both signs are given it ranges over an interval of length two, and the third question alone allows at least that much variation. The exact optimum is $1$. For a single value in $[-1,1]$ with three unit tests at $-1/2,0,1/2$, two adaptive queries attain error $1/4$. Any two fixed tests leave an interval of length at least one.

Plan question labels are zero-based decimal strings. A leaf returns a JSON string encoding the vector of rational estimates. The verifier checks the continuous certificates and reruns finite optimization. Inconsistent initial bounds are rejected.

## Why finite computation suffices

**From functions to potentials.** Any feasible sample vector in the metric case extends by $f(p)=\min_i(x_i+d(p,p_i))$. The triangle inequality shows this is 1-Lipschitz, and the bounds show equality at each sample. Thus even on an infinite ambient space we lose no adversarial inputs. In particular the output can be the integral against any specified finitely supported signed measure.

**Strict bits.** For each reply string take arcs $u\to v$ of weight $w$ for weak bounds and reversed arcs of weight $-w$ with strict inequality for negative replies. Let $L$ clear all denominators and $n$ be the number of variables. Subtract $1/((n+1)L)$ from strict arc weights. A feasible original assignment implies each simple cycle containing a strict arc has positive weight, hence weight at least $1/L$. The decrease is smaller than that. Other cycles stay nonnegative. Shortest distances from an auxiliary source with zero arcs to all vertices now give a feasible potential after subtracting its zeroth coordinate. Conversely, any such potential obeys the strict conditions. Negative cycles certify impossible strings.

For a feasible string the closure is precisely the polytope obtained by simply weakening strict inequalities. Indeed convex interpolation toward the strict witness approximates every point of the weak polytope. The tightened weights used for feasibility must be discarded before optimizing.

**Linear extrema.** Adjust $a_0$ so $\sum_i a_i=0$. For any nonnegative arc flow with net inflow $a$,

$$a\cdot x=\sum_{uv} h_{uv}(x_v-x_u)\le\sum_{uv}h_{uv}D'_{uv},$$

where $D'$ denotes the weak arc weights including the chosen comparisons. Equality holds for a feasible potential tight on every positive-flow arc. The verifier checks these two objects for both signs of each target. In the metric case without comparisons this is the transport expression for a Lipschitz integral.

To find the pair, initially send the required balance on arcs incident to zero. Include a reverse arc of opposite weight for every positive flow, with capacity that flow. Cancel negative cycles by the minimum reverse capacity. Forward arcs alone cannot give a negative cycle. Each cancellation strictly decreases cost. All flows and costs remain on fixed rational grids by the update rule, and any feasible potential bounds cost below. Thus cancellation terminates. Shortest distances in the final residual graph are tight on all positive arcs as required.

**Budget optimization.** At a leaf, take extrema over all reachable strings consistent with its transcript. Coordinatewise midpoints attain half the greatest coordinate width. The two extrema of that coordinate force at least this error, even for open endpoints by taking limits. Thus a candidate radius always comes from half a difference between two computed extrema in the same coordinate. For a fixed radius, a full string wider than twice the radius rules it out. Otherwise scanning all tests succeeds. The Engine's planner recursively stops at a legal midpoint or minimizes price plus the greater child cost over all splitting tests. Induction on the number of remaining strings proves optimality because positive-price nonsplitting tests can be omitted. Binary search over candidate radii gives the least affordable one.

There are $2^m$ strings for $m$ tests, at most $3^m$ subproblems per radius, and at most $k4^m$ candidate radii for $k$ coordinates. Cycle cancellation can itself take many iterations. This is an exact finite procedure with no polynomial-time guarantee.

The tests compare 72 small integer instances against independent grid optimization on the closures and direct recursion for two unit-cost queries. They also alter cycle, point, extremum, price and plan data to check rejection.
