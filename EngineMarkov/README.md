# Buying information before a Markov decision

A hidden parameter $t$ belongs to $[0,1]$. Each transition row interpolates linearly between two rational probability vectors. A planner pays for signs of chosen rational polynomials in $t$ before selecting a deterministic stationary policy. The selected policy must maximize the probability of ever reaching success from **every** initial state, for the actual parameter. A leaf must therefore work across its whole transcript. The benchmark allows randomized, history-dependent policies that know $t$.

[Implementation and tests](Source.md) compute the minimum worst-case price and a tree, or detect that all available questions together are insufficient. These are mathematical proofs with exact rational code. Verification recomputes the decomposition and the discrete optimum.

## An irrational switching point

Save this as case.json and run `python markov.py < case.json`. Run `python test_markov.py` for the checks.

```json
{"rows":[[[[0,0,0,1],[0,1,0,0]],[[0,0,"1/2","1/2"],[0,0,"1/2","1/2"]]],[[[0,0,0,1],[0,0,1,0]]]],"tests":[[[-1,0,2],2],[[1,0,-2],1]],"budget":0}
```

The outer array indexes ordinary states. Each action lists the two endpoint rows, with columns for the ordinary states followed by success and failure. Both terminal states are absorbing. Tests list coefficients in ascending order and a positive integer price. True means nonnegative. Give probabilities and coefficients as integers or fraction strings. The budget is a nonnegative integer.

Action zero at the first state succeeds with probability $t^2$. Action one succeeds with probability $1/2$. Both actions are optimal at $1/\sqrt2$, where both tests return true. The cheaper test alone suffices and zero cost fails. The planner returns price one with an over-budget rating. A leaf encodes the list of zero-based action indices as a JSON string.

An endpoint can differ from every nearby parameter. Suppose the first action returns to the same state with probability $1-t$ and succeeds with probability $t$. The second succeeds with probability $1/2$ and otherwise fails. The first wins for all $t>0$ but loses at zero. A test of $-t\ge0$ suffices. The example also explains why only checking local Bellman equalities against a guessed value is unsafe. At zero, the first action would preserve a guessed value of one while never succeeding.

## Proof

**Policy evaluation.** Fix a stationary policy. For $0<t<1$ the transition support is constant. Mark states having a path to success. Other states have value zero. On marked states let $Q$ be the restricted transition matrix and $b$ the probabilities of immediate success. From each marked state a positive-probability path exits within $n$ steps for $n$ ordinary states. At a fixed parameter the smallest such path probability is positive, so powers of $Q$ decay geometrically in blocks of $n$ steps. Hence $I-Q$ is invertible. Its determinant is positive by continuity along $I-sQ$ for $0\le s\le1$, which stays invertible by the same bound.

The true hitting probabilities solve $(I-Q)v=b$ by first-step conditioning. The determinant and each numerator in Cramer's rule have degree at most $n$. The program recovers these polynomials exactly using $n+1$ interior rational evaluations. At the two endpoints it recomputes support and solves separately.

**Optimality test.** Include success and failure values one and zero in $v$. For every ordinary state and every alternative action require

$$v_i-\sum_j P_{iaj}v_j\ge0.$$

This is necessary, since a positive improvement is realized by changing the first action and following the policy thereafter. It is sufficient by induction on the horizon. The probability of success by time zero is bounded by $v$. Conditioning on the first action preserves this upper bound for every strategy, and increasing horizons exhaust eventual success. Multiplying by the positive determinant makes each comparison polynomial of degree at most $n+1$.

For completeness a stationary simultaneous optimum exists. Discount success at its first hitting time $T$ by $\gamma^T$ for $0<\gamma<1$, with nonarrival worth zero. Starting at zero on ordinary states and fixing the terminal values, iterate the maximum of $\gamma$ times the expected successor value. Successive differences shrink in maximum norm by a factor at most $\gamma$, so the iterates converge to a fixed point. They optimize finite horizons by induction. A maximizing stationary selector at the limit achieves that limit by the same contraction for its fixed rows. Since any strategy's discounted value is the limit of its finite-horizon values, this selector is optimal. One selector occurs along a subsequence $\gamma\uparrow1$ because the set is finite. Its inequalities against every competing strategy pass to the limit by monotone convergence.

**Exact sign cells.** Take the monic least common multiple $P$ of the square-free parts of all nonconstant interior comparison and test polynomials after removing endpoint roots. For a square-free polynomial use the chain starting with it and its derivative, then taking negative remainders scaled by positive constants. Sign variations ignoring zeros decrease by one at each root of the first polynomial. Indeed the derivative fixes the crossing orientation, at an internal zero the neighbors have opposite signs by the remainder relation, and adjacent zeros cannot occur because the last remainder is a nonzero constant. Thus the variation difference counts roots between nonroot endpoints.

Subdivide at rational nonroots until each retained interval contains a single interior root and has both endpoints strictly inside $(0,1)$. Trying fractions $1/j$ of the current interval from $j=2$ onward reaches a nonroot within a degree-dependent bound. The intervals shrink geometrically, so distinct roots separate. The endpoints sample all open components, with half used if there are no roots. At a root, counting roots of the gcd with each polynomial detects zeros. Other signs equal those at the isolating interval's left endpoint. Identically zero polynomials are handled separately.

**Price.** These samples, root cells and endpoints realize precisely the combinations needed for decisions. All points represented by a cell have the same replies and the same set of optimal policies. Conversely each representative is attainable. The Universal Engine can therefore use them directly as worlds. A transcript permits stopping exactly when the policy sets intersect. At a split the price is the query cost plus the larger child price. Minimizing over nonconstant questions is exact by induction on the number of remaining cells. Complete reply strings without common policies witness insufficient coverage.

Policy enumeration can be exponential. With $h$ alternative-action inequalities across all policies and total test degree $d$, there are at most $h(n+1)+d$ distinct interior roots. The code can keep more than one representative of an open component. The planner has at most $3^m$ distinct transcripts up to order for $m$ tests. Polynomial arithmetic and root separation can be expensive even with few tests.

The tests cover a discontinuous endpoint, irrational ties, coincident and repeated roots, a root close to zero, and direct determinant comparisons at rational representatives of 18 random instances with positive termination probabilities.
