# Exact delivery from bounded pile counts

This addresses items 15–18 of [the post](https://x.com/App0zai/status/2133669008687902995). Eventual linearity itself is [known](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v18i1p153/). The result below gives explicit per-vertex cut bounds for a finite representation of the entire delivery function. No priority claim is intended.

Fix a finite connected simple undirected graph with root r. Let F(x) be the maximum number of pebbles at r reachable from configuration x by moves consuming two at a vertex and adding one at a neighbor. Put

- p(v) = 2 raised to the distance from r, D = max p, w(v) = D/p(v).
- R = sum of w over nonroots. Orient geodesic arcs one layer closer to r.
- L(v) = sum of D − w(b) over distinct arcs a → b along *any* shortest path from v to r, counting the union once.
- c(v) = floor((2R + L(v))/D) for nonroots, with c(r) = 0.

**Exact cancellation.** Write k(v) = max(0, floor(x(v)/p(v)) − c(v)) and y(v) = x(v) − k(v)p(v). Then

    F(x) = sum k(v) + F(y).

**Proof.** Weight W(x) = sum w(v)x(v) never increases. Processing layers from the outside inward along a shortest path tree leaves at most one pebble per nonroot. Thus W(x) − D F(x) ≤ R. In an optimal schedule this difference equals total move loss plus final nonroot weight. A nongeodesic move loses at least half of its consumed weight.

Call an inward arc a → b heavy if used at least p(b) times. Let S consist of vertices reachable from v along heavy arcs, including v itself. If r lies outside S, sum weighted balances over S. Initial weight there is at most final weight there plus internal losses and consumed weight of exiting moves, since incoming contributions are nonnegative. Final weight, internal losses and nongeodesic exits together cost at most 2R. Every geodesic exit is light, so consumes at most (p(b) − 1)w(b) = D − w(b) in total, and lies on a shortest path from v to r. Hence w(v)x(v) ≤ 2R + L(v).

If k(v) > 0 for a nonroot, this bound fails. Follow a heavy path to r and subtract p(b) uses on each arc a → b. Starting with p(v) fewer pebbles at v preserves all final balances except for a decrease of one at r. The residual arc counts suffice. Indeed, canceling directed cycles one copy at a time only increases balances, then executing in topological order is legal by nonnegative balances. Conversely, a reserved packet delivers one along a shortest path. For v = r the empty path gives the same conclusion when x(r) > 0, using cycle removal if needed. Iterate to prove the identity.

**Engine interface.** The finite state y has 0 ≤ y(v) < (c(v)+1)p(v). To decide F(x) ≥ t, reduce to graph pebbling on exactly the same graph with configuration y and demand max(0,t − sum k). The residual demand may be clipped to M+1, where B = sum over all vertices of D − w(v) and M = sum c + floor(B/D), since W(y) ≤ D sum c + B. This is an explicit observation map for Mathproof.Computability.EnginePeriodic, theorem EnginePeriodic.fiberBudget. For queries that factor through the state and clipped demand, the Boolean answer is constant on each fiber, so the theorem preserves decision-tree feasibility at every budget. Raw pile queries need not factor. The argument is mathematical, without a Lean compilation claim.

**All demands.** Let a(y) be the largest p(v) for which floor(y(v)/p(v)) = c(v). The root always qualifies. The rooted t-pebbling number for t ≥ 1 is

    π_t = 1 + max over y with F(y) < t of [ |y| + a(y)(t − 1 − F(y)) ].

Indeed a preimage adds packets only at saturated coordinates, and a largest failing preimage spends the entire packet allowance at the most expensive such coordinate. This gives a finite envelope with explicit entry times F(y)+1. Take the maximum over roots for ordinary pebbling.

For each possible slope a < D define H(a) = sum over p(v) > a of (p(v) − a)c(v). Since F(y) ≥ sum floor(y(v)/p(v)) by reserving packets, and the residues have total size at most B (indeed p−1 ≤ D−w), each such line including the outer 1 is bounded by

    1 + B + H(a) + a(t − 1).

Take T to be the maximum of M+1 and all ceil((B+H(a))/(D−a)). For t ≥ T all lines are active and every smaller slope contributes at most Dt. A single pile of Dt−1 at distance log₂ D fails by weight. Thus π_t ≥ Dt, and the slope-D lines attain at least Dt (their maximum includes the reduced form of that single pile for t > M). Consequently π_(t+1) − π_t = D throughout this tail. Any proposed global increment bound for this root may therefore be tested on a finite prefix and D.

**Kneser example.** On the 35 triples of a seven-element set, with disjointness as adjacency, the packet sizes 1, 2, 4, 8 have multiplicities 1, 4, 12, 18 and caps 0, 14, 15, 17. This gives R = 58, B = 214, M = 568 and T = 569. Vertex transitivity transfers the conclusion to ordinary pebbling. This does not certify the posted value π₁ = 35.

Run python -B growth.py for 2,880 comparisons against exhaustive raw move search on a path, triangle and square, tests of the envelope through selected demands up to one million, and a direct computation of the Kneser parameters. The search is exponential and recursive. Only the parameters are computed for the Kneser example.
