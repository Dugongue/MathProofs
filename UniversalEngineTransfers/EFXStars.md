# A finite population test for local progress in additive EFX

Fix the excess $k=m-n\ge1$ of indivisible goods over agents. Valuations are nonnegative and additive. A complete allocation is EFX if each agent values her own bundle at least as much as what remains of any bundle after any single deletion. Even deletions of goods worth zero count.

We give a population bound for a sufficient proof of EFX. The test permits unrelated rankings and gives every good its own value in each row. The important reduction is from arbitrary outside envy paths to stars. The number of outside agents in the test is bounded in terms of the active goods alone.

**Scope.** The finite test decides whether a particular progress principle works for all populations at excess $k$. Passing it proves complete EFX at that excess. Failing it supplies a counterexample to that principle only. This note does not claim a test outcome at excess five or a solution of general additive EFX.

## The local principle

For the test assume all item values positive and distinct subsets have distinct values within each row. Fix an order of priority on the agents. A state has an active set $S$. All goods outside $S$ are assigned as singleton bundles, one per outside agent. The other $t$ agents have nonempty bundles inside $S$, and unused goods, called spares, are in $S$. Thus $|S|=t+k$. A state is admissible if

* every agent's utility covers the value to that agent of each individual active good, and
* the allocation is EFX on assigned goods.

The order of priority and the active set stay fixed in comparing two states. The identities of the $t$ inside agents can change. Write an arrow $i\to j$ if $i$ strictly prefers the bundle of $j$ to her own.

Consider the following principle at fixed $k$.

> In every admissible state with a spare and at least two goods in each inside bundle, at least one of the following is possible. There is an unenvied outside singleton. There is a lexicographically better admissible state at the same $S$. Or there is a complete admissible state at the same $S$.

Here better means the vector of agents' own utilities increases lexicographically. The second alternative may change the number of spares in either direction. A complete state in the third alternative need not improve anyone.

**Population theorem.** Fix $t\ge1$, and even fix the initial inside bundle sizes and number of spares. Set $s=t+k$. The principle at these parameters holds for all populations and priorities if and only if it holds on the following tests.

1. There are at most
   $$
   t+(t+1)\binom{s}{\lfloor s/2\rfloor}
   $$
   agents.
2. Each outside agent is attached to one inside agent. Among outside singleton goods she values only her own above the least active singleton value in her row. Each inside agent values the outside singletons attached to her above her current utility and all other outside singletons below her least active singleton value.

This gives at most 283 agents for three inside bundles of sizes $2,2,3$ and one spare, and at most 634 for four pairs and one spare. The bound counts agents, not preference profiles.

## How the principle gives a complete allocation

This argument uses the outside-singleton approach of [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620). We include the reasoning to specify the exact role of the new test.

Let each agent in turn take a favorite remaining good and declare the $k$ leftovers active. This is admissible. At each active set choose an admissible allocation maximizing the utility vector lexicographically. If complete, stop. If an inside agent has a singleton, append a spare to it. Both deletions leave individual active goods, and the recipient improves, a contradiction. Also the envy graph is acyclic, since a cycle rotation raises all participants' utilities while leaving the list of bundles unchanged.

If the principle holds, there is a complete admissible allocation at this set, or some outside singleton is unenvied. This conclusion holds also when $t=0$ since the acyclic graph has a source. In the latter case add that singleton good to $S$ and append a spare to it. Everyone already covered the old singleton and the spare. Thus the state remains admissible. The active set strictly grows. In any incomplete normalized state $2t+1\le t+k$, so $t\le k-1$. Hence the procedure terminates. Testing all normalized shapes with $1\le t\le k-1$ suffices.

For general nonnegative valuations, perturb each row to be positive and to avoid all subset ties, preserving all earlier strict comparisons. This is possible because there are finitely many comparisons. A complete EFX allocation for the perturbed profile is EFX in the original one since every original violation would persist.

## Retaining the outside tests

Suppose a state violates the principle. The envy graph is acyclic as above. Every outside vertex has an incoming arrow. Choose one incoming arrow at each outside vertex and none at inside vertices. The selected arrows form a forest rooted at exactly the inside agents. Paths from different roots are disjoint.

For $D\subseteq S$ define

$$
B(D)=\{i\text{ outside}:v_i(D)>u_i\},
$$

where $u_i$ is the initial utility. We will retain a set $R$ of outside agents such that

$$
|B(D)\cap R|\ \ge\ \min(t+1,|B(D)|)
\qquad\text{for every }D\subseteq S.
\tag{1}
$$

It suffices to take at most $(t+1)\binom{s}{\lfloor s/2\rfloor}$ agents. Process subsets in increasing cardinality. At $D$ add just enough members of $B(D)$ to reach the required count. If the count increases from $l$ to $r$, charge the additions once each to levels $l+1,\ldots,r$. For each level $j$ charged here, $D$ is inclusion-minimal among sets with $|B(D)|\ge j$. Indeed every proper subset was already processed and $B$ is monotone. These minimal sets form an antichain. Any antichain has size at most the middle binomial coefficient, since a random permutation of $S$ has a given $D$ as an initial segment with probability $1/\binom{s}{|D|}$ and cannot have two different antichain members as initial segments. Summing over the levels proves the bound.

Only sets that can occur as deletion remainders need be processed. For instance one may restrict to sizes at most $k$, since each of the other $t-1$ active positions needs at least one good. The bound (1) as stated uses the full family.

## Compressing paths and lifting solutions

Keep the inside agents, the active goods, the retained agents $R$ and their outside goods. Keep all values on $S$, each retained outside agent's own singleton value and the induced order of priority. Attach each retained agent directly to her forest root. Choose the remaining outside singleton values as in condition 2 of the theorem, using small positive values on forbidden links and sufficiently high values on the specified root links. These open choices can avoid all subset ties, since the unchanged coordinates in each row already have distinct subset sums. Use the same initial inside allocation and spares. Admissibility is unchanged, and every outside singleton in the compressed state is envied by its root.

Consider any admissible redistribution in this smaller system. An outside good can only be kept by its owner or taken by its root, since no one else covers even the least active good by taking it. A root takes at most one such good. Thus in each tree either the root receives an active bundle and all leaves keep their goods, or one leaf receives an active bundle and the root takes its singleton. The latter move will be expanded into the original path.

For each active bundle in the redistribution, consider any one-good deletion remainder $D$. Every retained member of $B(D)$ must have left her outside good, or the deletion would violate EFX. There are only $t$ active recipients. By (1), $B(D)$ contains no omitted agent. Consequently every omitted outside agent already covered every new deletion at her initial utility. This is why retaining only a single objector per remainder could lose information.

Return to the original system. Keep the new active bundles with their specified recipients. If a root took a leaf's singleton in the smaller system, follow the original forest path from the root to that leaf. Give each predecessor its successor's original singleton and give the leaf its prescribed active bundle. Use all these paths simultaneously. Restore all other outside agents to their own goods. Each internal path vertex strictly gains relative to the original assignment because each path edge is an original envy arrow. In particular it covers all new deletion tests, since at its old score it passed them either as an omitted agent or as a retained agent left at her own singleton in the smaller system. Each moving root strictly gains too, but its initial utility might not cover the new deletions.

To handle this last point, **choose each high root value in the compressed system below the value of the first singleton on the original path to that leaf**, still strictly above the root's original utility. This is an open interval by the envy arrow. It allows the same avoidance of subset ties as before. Then the moving root receives at least its compressed utility. All other recipients of active goods have exactly their compressed utilities. The active floors and all EFX comparisons hold, and the list of spares is unchanged.

If the compressed redistribution improved the priority vector, its lift improves that vector in the original system. The initial scores of all retained agents and roots are identical in both systems. Their lifted final scores are at least their compressed final scores, and omitted agents never lose. Thus a first strict gain cannot be preceded by a loss. A complete redistribution likewise lifts to a complete one. Either possibility would contradict the chosen failure. The smaller star system therefore fails, which proves the population theorem.

## A finite mathematical decision procedure

For each bounded size there are finitely many assignments, subsets and priority orders. In each row prescribe a strict ordering of all subsets and require positive item values and the indicated strict comparisons of subset sums. These are homogeneous rational linear inequalities. Feasibility is decidable by scaling all required gaps to at least one and eliminating real variables, pairing lower and upper bounds at every step. Back substitution yields rational values in the feasible case, which can be scaled to integers. The star conditions and all three alternatives are determined by the orders alone. This proves decidability without bounding numerical precision in advance.

The construction is a reduction of the local principle. It does not assert that a smallest instance without a complete EFX allocation is itself a star, nor that one can replace an arbitrary instance by a star for every possible observation.
