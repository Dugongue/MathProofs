# Reducing additive EFX to local progress

**Scope.** This is a test of theorem composition. The bound through
four extra goods is known for even more general valuations. The key
source is [Cui, Wang and Wei, The Exact Threshold for EFX with Monotone
Valuations](https://arxiv.org/html/2612.20620v1), especially Section 2
and Lemma 2.1. We use their outside-singleton framework and priority
argument. The seven-good step below invokes that lemma as a mathematical
dependency. Switching it off exposes the gap it fills. For context on
using distinct goods to improve partial allocations, see [Improving EFX
Guarantees through Rainbow Cycle Number](https://arxiv.org/abs/2103.01628).
We prove the distinct-spares rule used here directly.

## States and transitions

There are $n$ additive agents and $m=n+k$ distinct goods. If $k\le0$,
give goods to distinct recipients. Otherwise break ties to make every
two different bundles strictly ordered while preserving strict comparisons
and positivity. For integer values $v_g$ with indices starting at zero use

$$
 v'_g=(m+2)2^m v_g + 2^m+2^g .
$$

The perturbation in any bundle is less than $(m+1)2^m$. For real
values multiply the two tie-breaking terms by a sufficiently small
positive number instead, using finiteness of the comparisons. All
conclusions then transfer back to the original weak inequalities.

Let $S$ be the active set of goods. A partial allocation is admissible if

* every agent has a nonempty bundle, and every good outside $S$ is an
  assigned singleton,
* everyone covers every individual good in $S$ with her current utility,
* every observer covers each assigned bundle after any one deletion.

The last condition is EFX, including goods originally worth zero.
Initialize by letting agents take a favorite remaining singleton in
sequence. The leftover $k$ goods form $S$. All were available to
every picker. Whenever there is a spare and an inside singleton,
append the spare to it. Both possible remainders are individual
active goods, so admissibility persists. Repeat until complete or
until every inside bundle has at least two goods.

For an incomplete state after this normalization write $t$ for the
number of inside bundles, $u$ for the spares and $h$ for the sum of
the inside bundle sizes beyond two per bundle. Then

$$
 |S|=k+t=2t+u+h,\qquad t+u+h=k,\qquad u\ge1.
$$

If $t=0$ then $h=0$. A progress rule must produce a complete allocation
or an admissible normalized allocation of one of two kinds.

1. Add one outside good to $S$. Then $t$ increases by one and $u+h$
   decreases by one. The new spare count can increase.
2. Keep $S$ and decrease $u$. Then $t$ and $u+h$ stay fixed.

These are precisely the abstract updates in the [descent problem](Descent.md).
The discovered rank $(u+h,u)$ drops in lexicographic order. The last
enlargement never takes $|S|$ past $2k$. This bound does not restrict
the number of observers or outside goods.

## The matching constructor

For either candidate active set enumerate the allowed spare counts,
spare subsets and unordered partitions of the assigned active goods
into $|S|-k$ slots. Require size at least two for incomplete states
and at least one for complete ones. Add one slot per outside singleton.
For each observer calculate the maximum of all active singleton values
and every inside bundle value minus its cheapest item. Join the
observer to exactly those slots worth at least this floor.

Perfect matching is equivalent to admissibility for these slots.
The floor includes every possible deletion remainder since values
are additive. Outside singletons leave zero. Conversely each assigned
edge in an admissible allocation reaches that floor. The constructor
tries all enlargements and all smaller spare counts at fixed $S$.
Any conclusion of a progress lemma therefore gives a successful
candidate. It may choose a different one.

For fixed $k$, at most $2k$ active goods are partitioned at a time.
The number of slot patterns per choice of active set is bounded by
$2^{2k}$ times the Bell number of $2k$. There are at most $m+1$
choices of active set per step. Matching and floor calculations cost
polynomial time in $m,n$ per pattern, and the rank takes at most
$(k+1)^2$ values. The resulting bound is useful when $k$ is small.
The optional cap counts patterns and also checks the initial excess.
The uncapped mathematical search and a budgeted execution are distinct.

## Proof of the progress rules

Suppose progress is impossible. At fixed $S$ maximize the vector of
utilities lexicographically in a fixed priority order over **all**
admissible allocations, without requiring normalization. This finite
maximum cannot be complete. An inside singleton could be augmented
using a spare, so there are none. Its spare count $u'$ satisfies
$u'\ge u$, since otherwise the constructor already has progress.

Draw a directed edge to a bundle owner when the tail strictly prefers
that owner's bundle. A cycle would improve all participants by rotating
the bundles and preserve every test. The graph is acyclic. An outside
source would permit attaching a spare to its unenvied singleton and
bringing that singleton good into $S$. The two new remainders were
covered by the source property and the active floor. After normalization
this gives progress. Thus every source is inside, and each agent is
reachable from at least one source.

### Distinct spares

If $u\ge t$, give each source $s$ a different spare $g_s$ for a
proposed move. Choose an inclusion-minimal subset $Z_s$ of the source
bundle together with $g_s$ that someone strictly prefers to her present
bundle. Such a set exists because the owner wants the whole augmented
bundle. No observer strictly prefers any proper subset. All $Z_s$ are
disjoint and inside $S$.

Choose one incoming envy edge per nonsource to make a rooted forest.
For each $s$ pick a person wanting $Z_s$ and draw an auxiliary arrow
from her forest root to $s$. Every source has an incoming auxiliary
arrow, so there is a directed cycle, possibly a loop. For each arrow
on this cycle follow the forest path to its chosen person. These paths
lie in distinct trees. Shift each path so all predecessors receive
the next bundle and the last person receives the corresponding $Z_s$.
The vacated root bundles supply exactly the old goods needed for these
sets, with unused active goods returned to the pool. Those who moved
strictly improve, every outside singleton remains assigned, and every
new deletion test holds by minimality. This contradicts maximality.

### At most two inside bundles

The preceding argument also works whenever there is just one source.
The remaining case with $t\le2$ has two inside sources $A,B$, with
$A$ earlier in priority. Write $X_i$ for the current bundles. Choose
a spare $g$ and a minimal desired $Z\subseteq X_B\cup\{g\}$ as above.
If a person desiring it is reachable from $B$, the same single path
is an improvement. Hence everyone desiring it is reachable from $A$.
It uses $g$ since $B$ is a source. It omits some good of $X_B$ because
$B$ herself does not desire it.

Temporarily replace $X_B$ by $Z$. This releases a spare. The utility
of $B$ falls strictly and she retains her outgoing arrows. A path from
$A$ to a person desiring $Z$ avoids $B$ and now extends to $B$.
Thus $A$ reaches everyone. Only $B$ might fail admissibility. In
particular the only problematic old nonsingleton is $X_A$.

If $B$ falls below the active floor, shift along a path from $A$ to
$B$, ending with a favorite active singleton for $B$. This good is
outside $Z$, so is spare or released from $X_A$. Otherwise augment
$X_A$ with a released spare and find a minimal desired subset against
the temporary utilities. Shift along a path from $A$ to a person
desiring that subset, ending with the subset. In both cases $X_A$
has disappeared. Every new deletion test is safe by minimality or
singleton size. If $Z$ is still assigned, $B$ covers it and everyone
else covers all its proper subsets. All floors are restored. Agent
$A$ improves and only the later $B$ could have lost relative to the
priority maximum. This contradiction proves the rule.

### Three pairs

Use this rule when $t=3$ and $h=0$ at the original normalized state.
We first need a seven-good subset preserving the individual floors.
Omitting arbitrary spares could lower one of those floors.

Designate one favorite in $S$ for each of the three pair holders.
Whenever two or more **distinct** designated goods are spare, choose
one such good and an agent designating it. At most one designated
good is currently in any of the pairs combined, since there are at
most three designations. Exchange a nondesignated good from this
agent's pair for her favorite. The new pair still covers her entire
floor. No other utility changes and every pair remainder is an active
singleton. Thus admissibility persists and one fewer distinct
designated good is spare. Iterate until at most one is spare.

Use the six assigned goods and the last designated spare, or any
spare if there is none designated. The seven selected goods preserve
all three pair holders' floors. Temporarily omit the remaining
spares. Lemma 2.1 of Cui, Wang and Wei now supplies an admissible
completion on the restricted ground set, or three pairs with a spare
and an unenvied outside singleton. In both alternatives the three
original pair holders meet their preserved floors. The original
outside agents retain at least their singleton values, which cover
even the omitted spares.

In the second alternative attach the selected spare to the unenvied
outside singleton and enlarge $S$. Every observer covers the former
singleton by lack of envy. Restore the omitted spares in either
alternative and normalize. Without an enlargement at least one spare
was consumed. This proves progress even when there were several
spares. The function `core.seven` checks and constructs this smaller
input for three specified pair holders.

## What is still missing

The first uncovered excess is five. The equation $t+u+h=5$ and
failure of all three guards give precisely the following possibilities.

| Inside bundles | Spares | Surplus | Sizes of inside bundles |
| --- | --- | --- | --- |
| 3 | 1 | 1 | 2, 2, 3 |
| 4 | 1 | 0 | 2, 2, 2, 2 |

These are sufficient targets for additional progress lemmas in this
method. They can have arbitrarily many outside observers. A numerical
state alone cannot certify that local progress is impossible, or even
that a specific starting allocation reaches it. A stronger rule may
use the values, the envy graph or which slots admit a matching.
Proving both cases would extend this approach through five extra goods.
The unrestricted question also needs coverage at every larger excess.
