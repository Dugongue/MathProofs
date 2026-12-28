# Two oracle separations for choosing a witness bit

## 1. The obstruction

Fix a deterministic polynomial-time verifier $V(x,w)$, with a fixed polynomial witness length at each input size and canonical padding. A prefix $z$ is **live** if $V$ accepts some extension, and **dead** otherwise. The language of the verifier is the set of inputs with a live root. We use three conditions on total languages, with the verifier allowed to change from one condition to another.

* $\mathcal M$ requires a polynomial-time computable nonnegative integer score with a polynomial bound on its value. On each positive input exactly one accepted witness has highest score.
* $\mathcal B$ requires a single #P function $m(x,z)$ on proper witness prefixes. If only one child is live, $m$ equals the index of that child. No condition is imposed when both or neither are live.
* $\mathcal E$ requires the language of live prefixes to be in SPP.

Here #P counts accepting witnesses and GapP is the difference of two such counts. A language belongs to SPP if its characteristic function is in GapP. For background see [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000%2805%2980024-8). For related promise reductions in isomorphism see [Köbler, Schöning and Torán, Theorem 3.4](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/toran/gi-low.pdf#page=11).

These classes satisfy
$$
 \mathsf P\subseteq\mathcal M\subseteq\mathcal B\subseteq\mathcal E
 \subseteq\mathsf{NP}\cap\mathsf{SPP}.
$$
The middle arrows are the subject of this note. The first change permits spurious counts on dead prefixes. The second change permits signed counts.

**Theorem 1.** There is a single oracle $O$ such that
$$
 \mathcal B^O\not\subseteq\mathsf P^{O,\mathcal M^O},
 \qquad
 \mathcal E^O\not\subseteq\mathsf P^{O,\mathcal B^O}.
$$
In particular $\mathcal M^O\subsetneq\mathcal B^O\subsetneq\mathcal E^O$. In these statements $\mathsf P^{O,\mathcal C^O}$ allows deterministic polynomial time with direct access to $O$ and adaptive access to one fixed total language in $\mathcal C^O$. One can combine finitely many fixed languages in each of these classes by tagging. All machines defining a class superscripted by $O$ may access $O$.

The second exclusion holds even for a stronger model of adaptive queries. Each query is specified by its string and a fixed polynomial-time verifier with oracle access. The answer must be zero at count zero and one at count one, while either bit is allowed at any larger count. Require correctness for every consistent selection of the allowed bits. The theorem concerns relativizing arguments only. It proves no ordinary strict separation, and no priority claim is made.

## 2. Why these are exactly the two changes

We recall the prefix argument to specify which features of the verifier the separations address.

**Scores and dead prefixes.** The class $\mathcal M$ is precisely the variant of $\mathcal B$ that requires $m(x,0^j)=0$ on dead proper all-zero prefixes, including the empty prefix. Equivalently one may require zero whenever child one is dead.

For the forward direction, let the score bound be $K$ and witness length $p\ge1$. In phase $r$, starting at $r=0$, ask for an accepting score-$r$ witness, one bit at a time. After every bit, including the last, read a flag. Zero discards the guess and starts phase $r+1$, failing beyond $K$. One keeps the current bit and continues. A keep flag after the last bit checks the whole witness and score, and then requires zero padding. Allow $2p(K+1)$ bits overall.

Before a witness bit use the count of accepting score-$r$ words extending the partial guess followed by one. Before a flag count accepting score-$r$ words extending the partial guess so far. Use zero on padding and failed prefixes. Every positive count supplies a continuation through child one without a restart. When a higher score occurs, every restart has a successful continuation. Both witness-bit children are then live, and a flag's zero child is live. The only possible forced case has value zero. Without a higher score there is at most one accepting word of the current score, so each count gives exactly the required indicator. This proves the strongest zero condition.

Conversely, if $0^p$ accepts, give its unique special certificate score $p+1$. For $0\le j<p$ also offer one certificate of score $j$ per path counted by $m(x,0^j)$. On a negative input all counts vanish. In the absence of the special certificate, on a positive input the longest live all-zero prefix has only its one child live. Its count is exactly one and every longer all-zero prefix has count zero. This gives a unique maximum.

**Signed counts.** Replacing #P by GapP in $\mathcal B$ gives exactly $\mathcal E$. An SPP test for liveness of child one supplies a signed count. Conversely, give the edges out of a prefix the respective weights $1-m$ and $m$. Starting at any specified prefix, sum the products of edge weights over accepting continuations. Every dead subtree has value zero. Every live subtree has value one by induction, because the sole live child has weight one in a forced case, and the two weights sum to one when both children are live. The sum is in GapP by guessing the completion and then one signed term per weight and multiplying signs. The weights are evaluated only on prefixes of the guessed completion. This also proves that each such characteristic has a signed expansion with no contributing term on a dead prefix.

**Adaptive queries.** A $\mathcal B$ representation suffices to recover a valid witness, if one exists, using the stronger query model in Theorem 1. At each node query the verifier for $m$ and follow the answer. On a live node with only one live child the answer is forced to the correct bit. If both children are live, either answer preserves liveness. Check the final word directly. A simulation of an adaptive $\mathcal B$ language oracle can perform this procedure separately on each query. In particular the second assertion of Theorem 1 follows once the stronger query model is excluded.

## 3. Common conventions for the two constructions

Two distinct tags give two unary languages. At a fresh input $1^n$ write $N=2^n$. Each oracle block consists of a polynomial-length addressing scheme for bits grouped into rows, with $N$ positions per row. The tags, $1^n$, row identifiers and $n$-bit positions are delimited unambiguously. All addresses of the block have length at least $n$. A mark means a bit set to one.

Enumerate clocked deterministic reductions and their purported inner verifiers, including score bounds when appropriate. Each diagonal stage uses $n$ sufficiently large for its candidate, beyond every earlier frozen length. Outside the designated block keep all previously fixed bits unchanged and set other fresh bits provisionally to zero. After each stage fix the block and all bits through the maximum query length of the outer computation and all inner computations within the clocks. This includes every possible witness, transcript, score and verifier computation involved in the stage. Later choices cannot affect the failure. Use empty blocks at unused lengths, and reject nonunary inputs in both separating languages.

A legal block is an allowed setting at a stage. Legality ensures the upper class description for the separating language on the final oracle. For the first separation we may assume every relevant inner query has a valid unique-maximum representation for **every** legal setting of the block. Otherwise fix any failing setting, disqualifying that purported inner verifier. A binary score outside its declared polynomial bound likewise disqualifies it. The second separation has no semantic condition on the inner verifier other than a polynomial clock. The outer algorithm there must handle all allowed replies.

## 4. Dead prefixes versus unique optimization

### The legal inputs

Use one group of $N$ positions for each $u\in\{0,1\}^n$. A group has at most one mark. A witness is a group address $u$ and a marked position in that group, using $2n$ bits. For every proper prefix $z$ of a group address use an additional row of $N$ positions, called its hint row. Liveness refers only to the marked groups. The legality conditions on the hint counts are the following.

* If only the zero child below $z$ is live, the hint row is empty.
* If only the one child below $z$ is live, the hint row has exactly one mark.
* If both children are live or both are dead, the hint row is arbitrary.

This puts the nonemptiness language in $\mathcal B^O$. Before the group address is complete, count marks in the corresponding hint row. Within a group count marks in the indicated subrange extending the prefix by one. The group has at most one mark.

### A family of placements preserved during the reduction

Keep a set $U$ of allowed groups, initially all groups. Groups outside $U$ have no mark. Individual positions can also be forbidden in allowed groups. At each node having allowed groups in both children its hint row is **free**, subject only to prohibitions of individual positions. A node having allowed groups in only one child has a fixed hint row, empty for the zero child and a prescribed singleton for the one child. If no allowed groups remain below a node we may retain any already fixed row there, or fix a formerly free row to empty.

When removing groups, a free node that becomes one-sided is fixed according to this rule. A required singleton can be placed outside the polynomially many positions forbidden so far. Fixed rows remain fixed. All choices made this way further restrict the family of legal placements. In particular we never make a previously fixed negative answer positive.

Two types of placement will be used repeatedly.

1. The baseline has all groups empty and all free rows empty, with the already fixed rows retained. This is legal because all nodes are dead.
2. A full placement puts one mark in every allowed group and respects the prohibitions. Then **every** choice on free rows is legal because both children of every free node are live.

We show how to answer any proposed $\mathcal M$ query stably by imposing only polynomially many further restrictions, still admitting both types. Let $t\ge1$ bound all probes made in verifying and scoring one proposed witness and let $K$ bound the score. Both bounds are polynomial in $n$ over the whole outer computation. The argument may use existence choices, since this is a construction of an oracle.

### Eliminate the scores in descending order

At any time, if the query accepts at the current baseline, preserve one accepting computation by forbidding all positions it probes in allowed groups and free rows. They are all zero there. The query remains yes throughout the remaining family. Otherwise proceed in descending score order, starting at $K$. Once no accepting witness of the current score occurs on any member of the family, pass to the next score. Higher scores stay impossible under restriction.

At a score $h$ still possible, choose an accepting computation $P$ of score $h$ on some legal member. The baseline rejects, so $P$ must probe a positive position in an allowed group or a free row. Perform two operations.

* Remove every allowed group probed by $P$, even if the probes were all negative.
* Forbid every position probed by $P$ in the then-free rows, including the positions on which $P$ saw one. Fix newly one-sided rows as specified above **after** imposing these prohibitions.

The recorded computation no longer survives. Before continuing, use the baseline yes test again. If all scores eventually disappear, every remaining placement makes the answer no.

**Bound on repetitions.** At one score $h$, at most $t+1$ computations can be recorded. For each recorded $P$ let $S_P$ be the set of positive positions it read in groups and free rows at the time of its choice. This omits positives in already fixed rows. The nonempty sets $S_P$ are disjoint, and each is held at zero after its operation.

Let $Q$ be a later recorded computation at this same score. We claim $Q$ must probe some member of $S_P$. Otherwise realize $P,Q$ together at the time immediately before removing $P$'s groups. For every then-fixed row their answers agree. On then-free rows all positions probed by $P$ have been forbidden for $Q$, so contradictory answers could occur only on a positive of $P$ read by $Q$. In groups probed by $P$, the later computation can only have negative answers. If $P$ read a mark, use that mark. If it did not, and that group was then allowed, choose a fresh mark outside both sets of probes. Elsewhere use each positive read by $Q$ in its group. In every remaining then-allowed group place one mark avoiding both computations' negative probes. This is possible since each group has $N$ positions with only polynomially many restrictions. Free rows can meet both sets of answers at once. This constructs a full legal placement in the earlier family.

Both computations now survive with score $h$. They have distinct witness strings. Indeed $P$ read a positive in $S_P$ which $Q$ did not probe, and verification and scoring on a fixed string are deterministic. No higher score is possible in that family, contradicting uniqueness of the maximum. This proves the claim. Each later computation therefore probes a different position for each predecessor at the same score, giving the bound.

There are at most $(K+1)(t+1)$ removals of batches of groups per query, each removing at most $t$ groups and forbidding at most $t$ free positions. The extra restrictions for a baseline yes answer also cost at most $t$. The bound can be applied to every initial segment while the required space remains available, so taking $N$ larger than the resulting polynomial for all outer queries justifies the construction throughout.

### Adaptive conclusion

Follow the deterministic outer computation using those stable answers. For a direct probe use its baseline answer, forbidding the position if the relevant group is allowed or the row free. If at any point a candidate inner representation fails on a legal setting, that setting already suffices for the diagonalization. Otherwise the restrictions use only polynomially many groups and positions. Both an empty baseline and a full placement with at least one allowed group remain, giving identical transcripts and opposite correct answers. Select the failing one. This proves the first separation.

There is an essential use of the dead prefixes here. Once a free row becomes one-sided, a positive hint can be fixed there even on the empty baseline. A rule demanding zero at every dead node would invalidate that baseline.

### Extension to polynomial lists

There is a stronger exclusion for this same block family. Write $\mathcal I_{\rm poly}$ for languages given by polynomially many uniform #P counts, all zero on a negative input and at least one equal to one on a positive input. Then we can achieve
$$
 \mathcal B^O\not\subseteq\mathsf P^{O,\mathcal I_{\rm poly}^O}.
$$
This also implies the first separation since $\mathcal M\subseteq\mathcal I_{\rm poly}$ by taking one count per score. We give the argument independently of the descending score argument above.

Use the same family of legal placements and the same adaptive protocol, now answering each query to a total list language. Fix a query with $k\ge1$ counts and at most $t\ge1$ probes per verification. As before, if on any legal placement the list has a positive count but none equal to one, permanently fix that placement to disqualify the list. We may thus suppose a valid yes or no on every legal placement. If at any time a count is positive at the baseline, preserve one of its accepting paths by forbidding its negative probes in allowed groups and free rows. This suffices for a stable yes, since some count stays positive. Otherwise all baseline counts are zero.

For a fixed count, consider all accepting computations possible anywhere in the current family. Associate to each such computation a set of resources.

* For every positive probe in a group take its **whole group address** as a resource.
* For every positive probe in a free hint row take its **individual position** as a resource.

An allowed group and a free hint slot are different types of resources. Probes in fixed rows give no resources. Every set is nonempty because the baseline rejects. Each has at most $t$ elements. A packing for a count is a collection of its accepting computations with pairwise disjoint resource sets.

Take $L=10k^2(t+1)$. If some count that can be positive has a maximal packing of size less than $L$, remove all groups and forbid all slots in the union of its resource sets. Fix newly one-sided nodes as before. Every earlier possible accepting computation of this count has lost a required positive by maximality. All later placements belonged to the earlier family, so the count is now identically zero. Repeat, checking the baseline again each time. This costs at most $kLt$ individual group removals or slot prohibitions per query, since each step permanently eliminates one count.

It remains to justify that we cannot get stuck with active counts, meaning counts positive somewhere in the current family, all admitting packings of size $L$. For each such count fix a packing of size $L$. Choose two of its computations uniformly without replacement, independently across counts. For any ordered pair of distinct draws, conditional on the first, the probability that some probe of the first touches a resource of the second is at most $t/(L-1)$. Count a probe anywhere in a group as touching that group address. Indeed each probed resource lies in at most one member of the second packing, with at least $L-1$ possibilities for the second draw. There are fewer than $4k^2$ ordered pairs. A union bound gives a selection in which no such touch occurs.

Realize these computations together in a full legal placement. The fixed rows already agree. Use the selected positive positions in free rows, avoiding all specified negatives. In any group with a prescribed positive mark use that mark, since no other computation probes that group. In the remaining allowed groups choose marks outside the polynomially many negative probes. This realizes two distinct accepting computations of each active count. They are distinct within their count because they had disjoint nonempty resource sets and now run on the same input. All inactive counts remain zero. This contradicts validity of the list.

Thus every query can be answered stably, either by preserving one baseline witness or by eliminating all its counts. The common empty and full placements after polynomially many queries give the desired separation. Interleave the requirements for these reductions using the same first tag. This argument uses total list validity on all possible placements. Off-promise replies to a single verifier of count greater than one require the different argument of Section 5.

## 5. Signed versus nonnegative choices

### The legal inputs

Use one row of $N$ positions for witnesses. For every binary prefix $z$ of length at most $n$, including the root, provide two separate hint rows, positive and negative. A placement is legal when
$$
 \#\text{positive hints at }z-\#\text{negative hints at }z
 =
 [\text{some marked witness extends }z].
$$
The verifier guesses an $n$-bit marked witness. Its entire extension language is in $\mathsf{SPP}^O$ by reading the difference of the two hint counts, so this is an $\mathcal E^O$ language. The zero block is legal.

We establish a lemma with all other oracle bits fixed. Let $c_1,\ldots,c_k$ be polynomially many #P counts on fixed queries, each zero on the zero block, and let $t\ge1$ bound their probes per computation. Forbid in advance polynomially many positions in the block. For large $n$ there is a **legal positive** placement avoiding all these prohibitions on which none of the $c_i$ equals one.

### Preserving positive paths

Call a count blocked when we have frozen two distinct accepting computations for it, retaining all the block answers along them. Each other count will be zero at the current provisional placement. Maintain also that the signed difference of every hint pair is zero. These conditions hold initially. Intermediate placements need not be legal.

A trial adds marks at fresh positions outside all prohibitions, earlier marks and frozen probes. Initially take a singleton witness with a positive hint at every prefix along its path. If the provisional placement already has witnesses, leave them fixed and add one positive hint at each live prefix. Since all differences were zero, either kind of trial is legal and positive. We can arrange polynomially many such trials with pairwise disjoint sets of newly marked positions. For the initial trials use different witnesses, and for every hint row use a distinct fresh position for each trial needing it.

If any trial has no count one, the lemma is proved. Otherwise choose for each trial a count one and its accepting computation. This count was unblocked and hence zero before the trial. The chosen computation probes at least one of the new marks. Let
$$
 m=kt+1.
$$
Take $(2t+1)m$ trials. Draw an edge when one chosen computation probes a position added by another trial. The graph and all its induced subgraphs have average degree at most $2t$, since a computation has at most $t$ probes and the addition sets are disjoint. Repeatedly pick a vertex of degree at most $2t$ and remove it and its neighbors. Keep $m$ independent trials so obtained.

For each newly added positive hint of every retained trial choose a fresh **negative** hint in its paired row. Use distinct new positions outside all retained computations' probes, all earlier marks, prohibitions and frozen probes. Augment each trial with its own negative hints. The augmented trials are still pairwise disjoint in their additions. The signed difference stays zero for any subset of these trials, and each chosen computation survives whenever its trial is included. This last assertion uses independence for the original additions and avoidance for the new negative hints.

### A degree argument and the final repair

Turn all additions of each augmented trial on or off with a single Boolean variable $X_i$. Each count is an integer polynomial of degree at most $t$ on the resulting $m$-dimensional cube. Indeed sum over accepting transcripts the product of the literals giving each prescribed oracle answer. All bits outside the trial sets are fixed, and tying multiple positions to a single variable does not increase degree.

Write $J$ for the unblocked indices. Suppose on every nonempty subset of trials at least one $c_j$ for $j\in J$ equaled one. Then
$$
 1-\prod_{j\in J}(1-c_j)
$$
would agree with OR everywhere, since at zero all unblocked counts vanish. Its degree is at most $kt<m$. Yet the unique multilinear form of OR is $1-\prod_i(1-X_i)$ of degree $m$. Multilinearization cannot increase degree, and uniqueness follows by successively restricting each variable to zero and one. This gives a contradiction.

Choose a nonempty subset on which no unblocked count equals one. Some such count is positive, since a chosen computation survives. For every newly positive count freeze two accepting computations. This restores the invariant with strictly more blocked indices, preserving all signed differences at zero. After the first such step the witness set is nonempty and never changes again.

Repeat at most $k$ times, stopping earlier if a legal trial already succeeds. Once all counts are blocked, add one fresh positive hint per live prefix to obtain a legal positive placement. If $k=0$ just use an initial singleton trial. Each row receives at most $m$ new marks in a provisional update. The number of witnesses after the first update is at most $m$, giving at most $m(n+1)$ live prefixes. Frozen probes number at most $2kt$, and in each round at most $mt$ probes of the selected computations also need to be avoided by the new mates. Thus every required choice of fresh positions is possible for large $n$. This proves the lemma.

### Adaptive conclusion

Follow the proposed robust deterministic reduction on the zero block. On a count query return yes precisely when its count is positive. These answers are consistent and legal. If the reduction accepts, the zero block defeats it. Otherwise record the rejecting transcript. Forbid all directly probed block positions and those probed by one accepting computation per yes query. The no queries give a polynomial list of counts vanishing at zero. Apply the lemma to that list with the stated prohibitions.

On the resulting legal positive placement every old yes answer is allowed because its preserved path still accepts. Every old no answer is allowed because its count is different from one. Direct probes agree, and repeated queries had identical replies. The full rejecting transcript is therefore consistent with some legal selection, a contradiction. This applies even if the reduction sometimes uses queries of count greater than one. Section 2 gives the result against adaptive $\mathcal B^O$ queries. This finishes the proof of Theorem 1. $\square$

The same argument also excludes adaptive access to a total language in $\mathcal I_{\rm poly}^O$, where a polynomial list of counts all vanish on a negative input and at least one equals one on a positive input. Query each count separately and take the OR of the allowed answer bits. If one of the rows has count one this forces yes, while a list of all zeros forces no.

## 6. Consequences and limits

The following implications use the same witness formulations as in Section 2.

* Requiring dead-prefix vanishing only along the all-zero prefixes suffices for the first lower bound. A relativizing procedure that replaced every nonnegative selector by such a representation, even after changing the verifier, would contradict the first separation.
* The second lower bound applies to deciding nonemptiness, even though the signed tests give the full extension language. In fact in the second construction the same signed tests allow witness search by adaptive SPP queries.
* The equality $\mathcal E=\mathsf{NP}$ is equivalent to $\mathsf{NP}\subseteq\mathsf{SPP}$. One direction is immediate. For the other, every NP verifier's prefix extension question is itself in NP. The same observation shows that any separation of $\mathcal B$ from $\mathcal E$ without oracles would imply $\mathsf P\ne\mathsf{NP}$.

The additional information in these two oracle problems consists of hidden counts. The constructions do not rule out methods using the explicit description of a verifier in a way that fails in the presence of an arbitrary oracle.
