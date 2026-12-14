# Three additional goods with arbitrary internal rankings

## Result

Fix a complete EFX0 allocation of old goods among any positive number of agents with nonnegative additive values. Suppose each of at most three additional goods is weakly below every old good for every observer. The agents may disagree arbitrarily about the order of the new goods. There is a **complete EFX0 extension** in which no agent loses utility and every old bundle stays intact, possibly changing hands. Section 4 relaxes the smallness condition using the slack in the old inequalities.

This gives exact existence for any number of layers of size at most three under a common order *between* layers, starting with any head admitting EFX0. There is no bound on the number of agents, goods, different values or distinct valuations. The unrestricted additive question remains open here.

The starting points are single-good insertion for common rankings in [Plaut and Roughgarden, Appendix B](https://arxiv.org/abs/1707.04769) and the [AFTD two-good extension](https://rainwangphy.github.io/aftd-platform/blog/2026-11-01-op-7/), including its formulation as an assignment with bonuses. We give a proof for three bonuses. The last step uses Hall's theorem to repair a possible loss of utility at one position. No priority claim is made.

## 1. An assignment lemma

There are $n\ge 1$ agents, $n$ distinct positions, and a set $K$ of at most three bonuses. An assignment gives each agent one position, bijectively. A position $p$ can carry a set $D_p$ of bonuses, with the sets pairwise disjoint. Some bonuses may be unused. Agent $i$ assigns an arbitrary real score $w_i(p,D)$ to a decorated position, weakly increasing with $D$ under inclusion at each fixed $p$. No additivity of these scores is needed.

An initial bijection with no bonuses gives each agent a floor $f_i$ equal to the score of her initial position. Call an assignment admissible when its scores $u_i$ satisfy

$$
u_i\ge f_i,\qquad
u_i\ge w_i(p,D_p\setminus\{d\})
\quad (i,\ p,\ d\in D_p).
$$

Every agent is tested against every deletion, including from her own position. Bare positions have no deletion constraints.

**Lemma.** There is an admissible assignment using all bonuses.

*Proof.* Among admissible partial assignments maximize the sum of scores, then the number of bonuses used. The initial assignment is feasible and the search is finite. Give the positions temporary names according to their current owners. Write $i\to j$ when $i$ strictly prefers $j$'s current decorated position to her own. A directed cycle would improve every participant by rotation, with all deletion bounds unchanged. Thus the graph is acyclic. Every vertex is reachable from at least one source, with paths of length zero allowed. A source position is worth at most $u_i$ to every $i$.

Suppose $y$ is unused. At a source $s$, try appending $y$. If every deletion score there is at most the corresponding $u_i$, this improves the objective by monotonicity and the tie break. Otherwise choose an inclusion-minimal subset of the augmented bonus set whose decoration of $s$ is **demanded**, meaning its score exceeds $u_i$ for some agent $i$. Such a subset exists inside a failing deletion. It contains $y$ since $s$ is a source. Every deletion from this subset is safe by minimality.

If a demanding agent is reachable from $s$, shift the agents on that path to their successors' old decorated positions, giving the endpoint the newly decorated $s$. Release the omitted bonuses. This strictly improves every agent on the path, with all deletion scores bounded by the old $u_i$. This contradicts maximality. Consequently there are at least two sources. Each has a bonus, since appending $y$ to a bare source would be safe. With at most three bonuses the only possibility is exactly two sources $s,t$, carrying single bonuses $x,z$ respectively, and only $y$ unused. All other positions are bare.

## 2. Exchanging the two source bonuses

Write $s+y$ for the position $s$ with just $y$, and similarly elsewhere. Appending $y$ to $s+x$ can only fail by a demand for $s+y$. Every agent demanding $s+y$ is reachable from $t$ and unreachable from $s$. Symmetrically every agent demanding $t+y$ is reachable from $s$ alone among the two sources. Both demands occur.

We claim that at least one of $t+x$ and $s+z$ is undemanded. First, no agent demanding $t+x$ can be reachable from $s$. Otherwise take a path from $s$ to such an agent and a path from $t$ to an agent demanding $s+y$. The paths are vertex-disjoint, since an intersection would let $s$ reach the second endpoint. Shift along both paths as above, giving the first endpoint $t+x$ and the second $s+y$, and releasing $z$. The positions are used once each. Both new decorations have safe deletions since the bare source positions are dominated by the old source decorations. This gives a strict improvement. The same argument rules out any demand for $s+z$ reachable from $t$.

If both demands occur, take paths from $t$ to an agent demanding $t+x$ and from $s$ to one demanding $s+z$. Again the paths are disjoint by the reachability exclusions. Give those endpoints $t+x$ and $s+z$ respectively, shifting the others along the paths. This again strictly improves the sum while preserving admissibility. The claim follows.

## 3. Repairing a possible loss by matching

Relabel so $t+x$ is undemanded. Place the bonuses as

$$
s+y,\qquad t+\{x,z\}.
$$

All other positions are bare. For each $i$ set

$$
h_i=\max\{f_i,\ w_i(s,\varnothing),\
w_i(t,\{x\}),\ w_i(t,\{z\})\}.
$$

These are exactly the thresholds for admissibility. They satisfy $h_i\le u_i$ by the choice of $t+x$, the source property and the old floors. Join each agent to every newly decorated position worth at least $h_i$. Every agent except possibly $s$ has an edge to her current position, because only the decoration at $s$ could have decreased in value.

If a subset $U$ of agents violates Hall's condition, then $s\in U$ and the neighbor set is exactly the positions named by $U\setminus\{s\}$. In particular $s+y$ has no neighbor in $U$. Take an old envy path from $t$ to a demander of $s+y$. The endpoint is outside $U$. If $t$ belonged to $U$, the entire path would stay in $U$, since it avoids the other source $s$ and every edge along it points to a position whose value has not decreased and exceeds the preceding agent's threshold. Hence $t$ too is outside $U$.

Neither decorated position has a neighbor in $U$. For every $i\in U$ both decorated scores are strictly below $h_i$. By monotonicity these scores dominate all three deletion terms in the maximum defining $h_i$. Thus $h_i=f_i$ throughout $U$. But the **initial** bijection supplies distinct positions worth at least $f_i$ to all $i\in U$, even after decoration. This contradicts the supposed Hall violation. A perfect matching now gives an admissible assignment using all bonuses, as required. $\square$

The matching may lower an agent's score relative to the chosen partial optimum. The guaranteed comparison is to the original floor. This distinction is why the matching argument is needed.


## 4. Application to additive goods and a sharper test

For each old position $p$ let $B_p$ be its old bundle and take
$w_i(p,D)=v_i(B_p\cup D)$. Here $v_i$ sums the nonnegative item values assigned by observer $i$. The initial floors are the agents' old utilities. The lemma checks all bonus deletions. A bare old bundle already satisfies every single deletion inequality against those floors, including for its initial owner by monotonicity. From a decorated bundle, deleting an old good removes at least as much value as deleting a bonus whenever all bonuses are universally small. This proves the stated EFX0 extension, including for empty old bundles and zero values.

More generally, for each observer $i$ and each nonempty $B_p$ write

$$
a_{ip}=\min_{g\in B_p}v_i(g),\qquad
r_{ip}=v_i(B_p)-a_{ip},\qquad
H_{ip}=\{d\in K:v_i(d)>a_{ip}\}.
$$

It suffices that

$$
r_{ip}+v_i(H_{ip})\le f_i
\qquad\text{for all such }i,p.
$$

Indeed if the attached bonuses include one outside $H_{ip}$, its deletion dominates every old deletion in residual value. Otherwise every old deletion has residual at most the displayed bound. Equivalently, the test is exact for the local implication that, for every possible attached subset, the maximum of the floor and the bonus deletion scores controls all old deletions. To see necessity for this implication, when the test fails, $H_{ip}$ is nonempty by old EFX0. Attach precisely $H_{ip}$ and delete an old minimum. This leaves more than the floor and strictly more than every bonus deletion. The test need not be necessary for existence, since one can avoid some attachments.

For example, start with one old good per agent valued at 100 by its owner and 1 by the others. Each agent can value the three additional goods in any permutation of 9, 8, 7. The test passes despite all three outranking every other agent's old item.

**Iteration.** Apply the theorem repeatedly to ordered blocks of up to three goods, provided each agent weakly prefers any earlier item to any later one, with no within-block restrictions. The head can itself be any instance with a complete EFX0 allocation so long as the later items satisfy the same separation or pass the sharper test at each step. In particular, using [Alkassar, Fouz and Mehlhorn, Theorem 1](https://arxiv.org/abs/2608.08590) as input gives the four-agent case with an arbitrary head of nine goods and any such sequence of subsequent blocks. This application takes their computer-assisted result as given. Our assignment lemma does not depend on that computation.

For fixed block size three one can find an extension in polynomial time. Enumerate at most $n^3$ placements of the bonuses, compute each observer's maximum of the floor and all bonus deletion scores, and find a perfect matching using positions that meet these thresholds. The existence proof guarantees success. This enumeration uses no ordering of the agents' real scores beyond exact comparisons. The small exhaustive tests accompanying this note enumerate bijections too for simplicity.

## 5. Why the repair matters

Here is an additive instance showing that retaining the utilities at the intermediate two-bonus assignment can be impossible. There are five single-item old positions $s,t,j,i,r$ and three bonuses $x,z,y$. Each row gives the values of one agent.

| Agent | $s$ | $t$ | $j$ | $i$ | $r$ | $x$ | $z$ | $y$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $s$ |100|10|111|10|105|10|0|0|
| $t$ |10|100|10|111|10|0|10|0|
| $j$ |10|105|110|10|111|0|0|10|
| $i$ |105|10|10|110|10|0|0|10|
| $r$ |10|10|10|10|110|0|0|0|

All bonuses are universally small relative to the five old items. Start with $s,r$ holding each other's old positions and all others at like-named positions. A partial admissible assignment puts everyone at the like-named position and attaches $x$ to $s$ and $z$ to $t$, giving everyone 110.

Even if both placed bonuses can move, a complete admissible assignment with all scores at least 110 is impossible. Agent $r$ would have to retain $r$. Agent $j$ could then only keep $j$ or take $t$ with $y$. The latter forces $t$ to take $i$, forcing $i$ to need $s$ with the same $y$. The symmetric obstruction rules out $i$ taking $s$ with $y$. Hence everyone stays in place, $x$ at $s$ and $z$ at $t$ are forced, and every placement of $y$ fails. At $s,t$ the witnesses are $i,j$ respectively after deleting the previous bonus. At $j,i,r$ the witnesses are $s,t,j$ respectively after deleting $y$.

The decoration $s+y,t+\{x,z\}$ works upon returning to the initial bijection. Merely changing the decorations at the intermediate bijection would leave agent $s$ below her original floor. This example separates the two floor guarantees within the assignment model. It gives no counterexample to unrestricted complete EFX0.

## 6. Checks and boundary

Run `python Check.py` with Python 3.10 or later and assertions enabled. The script exhausts all $6^3\cdot5!$ partial decorations and bijections for the repair example, obtaining optimal partial and complete total scores of 550 and 540 under the original floors. It also tests the lemma on all 1,024 binary two-agent additive matrices with three bonuses, 500 seeded monotone position-dependent instances, and 100 six-layer instances with direct checks of all actual EFX0 inequalities. These are checks on the arguments and examples, independent of the mathematical proof.

The cap of three enters at the count of source positions. With four bonuses there could be three marked sources or a source carrying two bonuses. The exchange and matching argument above gives no guarantee in those cases. With unrestrictedly many bonuses and initially empty bundles the additive extension question would already include the full existence problem.


### An upper limit for the monotone assignment lemma

For arbitrary monotone scores the assignment lemma already fails with **seven** bonuses. Here is a finite certificate adapted from the eight-good example of [Akrami et al., Section 3.1.1](https://arxiv.org/abs/2604.18216v4). Their EFX obstruction tests every good for deletion. We check separately that it survives when one special item is protected from deletion.

Take agents of types $A,B,C$. Give one of three positions a permanent symbol $y$, and give the other two no symbol. The seven distinct bonuses carry symbols $A,A,B,B,C,C,x$. To score a position for type $T$ with other types $U,V$, form the set of its symbols, ignoring repetitions. Take the maximum of the baseline 1 and all scores whose required sets are present.

| Required symbols | Score |
|---|---:|
| $TU$ or $TV$ | 2 |
| $Uy$ or $Vy$ | 3 |
| $Tx$ | 4 |
| $UV$ | 5 |
| $Ty$ | 6 |
| $UVx$ | 7 |

The scores are monotone and every initial floor is 1. The final check in `Check.py` exhausts $3^7\cdot 3!=13{,}122$ choices. For each map of the labeled bonuses to positions and each bijection, it computes the three scores and tests them against the scores after each of the seven bonus deletions. No choice succeeds. The symbol $y$ is never deleted. This is a computational upper bound for the abstract monotone statement only. The scores here are nonadditive. The cases of four through six bonuses are left undecided by this argument.
