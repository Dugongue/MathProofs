# Graph evasiveness through orbits and block restrictions

**Status.** These research proofs give sufficient conditions for full evasiveness and lower bounds on other families of orders. The unrestricted Aanderaa–Karp–Rosenberg conjecture remains open here. The proofs are for independent review. No priority claim is intended.

Let $P$ be an isomorphism-invariant increasing Boolean property of simple graphs on $n$ vertices, rejecting the empty graph and accepting the clique. Write $D(P)$ for deterministic worst-case adjacency-query depth. Evasiveness means $D(P)=\binom n2$. Changing the answer treats decreasing properties. Every test can also be applied to the increasing dual $P^\vee(G)=1-P(\overline G)$. When a graph is used as a witness, missing vertices are isolated.

## Principal results

| Hypothesis | Conclusion | Proof |
|---|---|---|
| Even $n$, acceptance of a perfect matching | Evasive, with arbitrary additional accepted graphs allowed subject to monotonicity and symmetry | [Pair action](Witnesses.md) |
| Odd $n\ge7$, acceptance of a maximum matching and rejection of $K_{n-3}$ | Evasive | [Three extra points](Witnesses.md) |
| Odd $n$, acceptance of a matching leaving $n/R$ vertices uncovered, where $R$ is the larger of the largest prime power divisor and the product of the least and greatest distinct prime divisors, with $R=n$ for prime powers | Evasive | [Divisor identity](Divisors.md) |
| $n$ a product of two primes or twice a prime power, acceptance of the spanning cycle | Evasive | [Independent and diagonal actions](Cells.md) |
| $n=qQ$ for a prime $q$ and prime power $Q$, acceptance of the spanning cycle | Nonevasiveness would require rejection of $qK_Q$ and acceptance of $QK_q$ | [Cell comparison](Cells.md) |
| Even $n$, the answer on circulants is determined by a degree threshold except for one genuinely mixed layer | Evasive at every such order | [Orbit polynomials and constant terms](Circulants.md) |
| Containment of one linear forest with at most $n-n^{1-c}$ nonisolated vertices and paths of order at most $n^c$ | Evasive for all sufficiently large $n$ and some absolute $c>0$ | [Two and three parts](Witnesses.md) |
| $n=ks$ with $s$ a prime power and $k=4$ or $k$ an odd prime with $(k-1)/2$ one or a prime power | $D(P)\ge\binom k2s^2$ for **every** such $P$ | [Equal cells](Depth.md) |

The circulant result also handles **no mixed layer** at even orders except possibly $n=12$ with the precise threshold six. At odd orders a strict threshold on circulants already gives a nonzero partial binomial sum. A circulant is a graph with a cyclic automorphism transitive on all vertices. A mixed layer contains both an accepted and a rejected circulant of the same degree.

Two other reusable consequences are the [odd-order test with a vertex-cover condition](Cells.md) and the [weighted degree bound](Depth.md). For the latter, fix a graph on $r$ outside vertices. Attach a variable subset of them to all vertices of a prime-power block of size $q=n-r$, and take the difference of the answers for complete and empty block interiors. If that difference is a nonzero Boolean function of real multilinear degree $d$, then $D(P)\ge\binom q2+qd$.

## Relation to earlier methods

The common step is to pass to graphs fixed by a group action and retain a signed sum of orbit selections. [Kahn, Saks and Sturtevant](https://doi.org/10.1007/BF02579140) supply the topological foundation. The [fixed-point exposition by Miller](https://arxiv.org/abs/1306.0110) explains how collapse, Smith theory and the Lefschetz formula enter. The signs count selected **orbits**. A group of prime-power order acting on these selections also gives a congruence, with the modulus and hypotheses stated at each use.

[Angel and Borja](https://arxiv.org/abs/1603.04412) use the pair action for twice a prime. The cycle decomposition of an arbitrary distance permits the same matching argument at every even order. For the single matching-containment property, [Linusson, Shareshian and Welker](https://arxiv.org/abs/math/0410345) give the homotopy type of the rejected complex. The present matching criteria allow other witnesses. The [earlier degree-sequence argument](../GraphEvasivenessTheorems/CombDegrees.md) tests vertex-transitive graphs, and the [earlier linear-forest argument](../EvasivenessBeyondHomomorphisms/Forests.md) treats a witness with support below half the order. The change to nearly full support in the individual containment theorem uses the signed sum over a union of simplices.

[The local comparison theorem of Ganz, Section 13](https://hexagonmath.org/pdf/2612.05897v1#page=38) transfers information by matching the restricted property on a symmetric test family. Here the relevant data can instead be a witness in every nonempty orbit, a degree layer, or the difference between two answers after changing a block. No general monotonicity under graph homomorphisms is assumed. For the quantitative bounds, compare the general-order result of [Scheidweiler and Triesch](https://doi.org/10.1137/120888703).

## Where the argument stops

Even at order $2Q$ with $Q$ an odd prime power, [the two-cell analysis](Cells.md) leaves three possible rules on one eight-graph family. A hypothetical nonevasive property could agree there with one of two individual orbit bits or their three-bit majority. Compatibility on this family gives no construction of a nonevasive property. Likewise the lower bound for equal cells counts all cross edges while leaving internal queries unresolved. Arbitrary restrictions of a nonevasive function cannot be assumed nonevasive. Each use of a restriction here has either a reachable query prefix or an explicit bound on the original depth.
