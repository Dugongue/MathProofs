# Seeing proofs one radius at a time

We construct one fixed word-automatic graph of degree at most three. A word $z$ specifies a root $r_z$. The graph is planar and every simple cycle is a triangle. In one mode the first Betti number of the induced ball counts accepted witnesses. In a second mode all rooted components are isomorphic as unlabelled graphs. One fixed binary transport on their edges carries the same information.

Write $B_R(r)$ for the induced graph on vertices of graph distance at most $R$. A binary transport labels an edge by the identity or the swap of two states. A section assigns a state to every vertex consistently with the labels.

## 1. The fixed graph

Use a fixed deterministic universal verifier with read-only input $(z,w)$, where $z$ contains a program and its data and $w$ is a freely chosen finite binary word. Each verification runs along an infinite ray. Acceptance, if it occurs, is an event at a single step $t$. After a halt add dummy steps forever, with no further acceptance. Use a distinct initial symbol in $z$ to choose one of two graph modes.

At $r_z$ put the empty prefix of a binary coding tree. Encode a data bit by $00$ or $01$, and finish the word with a single $1$ at a codeword boundary. The prefix tree has maximum degree three. The leaf for $w$ has depth $2|w|+1$. Attach it by one edge to the start of its verification ray. Each configuration at time $t$ is represented by consecutive vertices $a_t,b_t$, with edges $a_tb_t$ and $b_ta_{t+1}$.

Attach a private triangle by a single bridge from $a_t$ to one vertex of that triangle, according to the following rules.

* In counting mode do this only at acceptance.
* In transport mode do this at every step. Label one distinguished triangle edge by the swap exactly at acceptance. All remaining edges carry the identity.

The maximum degree is three. Removing the triangles leaves a forest, and each triangle meets its bridge at just one vertex. Such a graph is planar, for example by embedding a rooted tree in nested sectors and placing each attached triangle in a private sector. The transport-mode components have exactly the same rooted graph shape for every launch.

### A finite automatic description

Here word-automatic means that vertex names form a regular language and edge and label relations are recognized synchronously with end padding. There is no acceptance oracle in the description. The test for the label of a triangle reads the current finite control and, for timed acceptance, compares two aligned clock tracks.

Use the immutable input track $z\#\operatorname{enc}(w)$ with a delimiter and the finished encoding above. Use parallel tracks for the work tapes, a little-endian binary clock and a history stack. Normalize ends, mark one head per tape and encode the finite control by a fixed tag. Each step appends one history symbol recording the old state, overwritten symbols and moves. Dummy steps do the same. Undoing an actual step is unique, including the head positions and old tape ends, using the canonical blank convention. A transition, a stack append and a binary increment are synchronous regular relations. The finite control may also compare the clock to a designated aligned binary target track by a regular test.

Take **all** well-formed configurations, not only those reachable from an initial state. Their domain is regular. Each has at most one predecessor, since the history token determines the inverse, and there are no cycles because history length increases. Empty-history initial configurations have no predecessor. The attachment relation to a tree leaf checks that the immutable input is exactly the leaf name and all work tracks are initial. This is a synchronous regular comparison, using a shared fixed tag width. Thus two launched rays never meet, and additional components from noninitial configurations cannot affect a launch. The extra tags for the two ray vertices and triangle vertices are finite. This proves automaticity and the asserted component structure.

## 2. Exact radius law

At the accepting time the vertex $a_t$ has depth $2|w|+2+2t$. The farthest two vertices of its triangle have depth
$$
R(z,w)=2|w|+2t+4 .
$$
In counting mode the rank of $H_1(B_R(r_z);\mathbb Z)$ is exactly
$$
\#\{w\mid w\text{ is accepted and }R(z,w)\le R\}.
$$
Indeed each completed triangle supplies one independent cycle, no incomplete triangle supplies one, and there are no others. The maps from smaller balls retain all generators. In transport mode the same count is the number of triangles with nontrivial transport in the ball, or the first Betti number after attaching disks to all balanced triangles there.

A section exists on a transport ball exactly when the count is zero. A reversed triangle precludes a section, and otherwise propagation from the root works on the tree and extends across each completed triangle. If the first positive radius is $b$, the shortest closed walk from the root returning the opposite state has length $2b+1$. Indeed a reversing walk must go around some unbalanced triangle an odd number of times after cancellations. Its nearest triangle vertex has distance at least $b-1$, and going there, traversing the triangle and returning attains the bound.

## 3. Exact counts by raw proof length

Let $V(x,w)$ be any fixed polynomial-time proof checker. There are launches $z=z(x)$ of length $O(|x|+1)$ and positive constants $C,k$ such that acceptance for a valid proof occurs exactly at
$$
t=C(|z|+|w|+2)^k .
$$

To arrange this, use a verifier program that writes this target onto the clock comparison tape and finishes checking $V$ before that time. On success it waits for equality, using the graph's regular clock comparison to signal the unique event at equality. Otherwise it never signals. The timed event at a configuration is exactly “ready and current clock equals target”. It is tested on that configuration, without a transition to a separate accepting state. The target is stable during the wait. The fixed interpreter has polynomial overhead. The target can be formed by counting the input length and using ordinary binary arithmetic, with an exponent in the running-time estimate independent of the fixed power $k$ since repeated multiplication uses numbers of $O(k\log(|z|+|w|+2)+\log C)$ bits. Choose $k$ larger than the time exponent and then $C$ sufficiently large. Its binary description can be supplied in $z$, with self-delimiting parameters, so its length is included in the bound. The clock need not be copied at each step by the simulated program.

Put
$$
R_z(\ell)=2\ell+2C(|z|+\ell+2)^k+4 .
$$
At this radius the count is exactly the number of proofs of length at most $\ell$. Consecutive differences give the exact count at every length, taking the initial previous count to be zero. This counts different proof strings separately.

For any computably enumerable theory in a standard effective language one can also use a direct untimed program checking finite derivations with explicit certificates for enumerated axioms. A triangle eventually appears in counting mode exactly when the input sentence is provable. A computable bound on the first positive radius as a function of input length for provable sentences exists exactly when theoremhood is decidable. A bound permits finite search by the radius law. Given a decider, run the searches only on the finitely many positive instances up to a specified length and take the largest first radius, using zero for the empty list.

## 4. Complexity and simulation

For arbitrary launches the positive-count question is NP-complete with unary radius and NEXP-complete with binary radius. The count is respectively complete for $\#\mathrm P$ and $\#\mathrm{EXP}$ under parsimonious reductions, where the latter counts accepting computations in nondeterministic time $2^{n^{O(1)}}$.

For membership, guess the self-delimiting word using one branch for each next code bit, stopping immediately on a terminator and rejecting overlong choices. Each permitted word has exactly one guess. Simulate the verifier for the remaining time budget and check the radius inequality. The history and clock need only polynomial overhead in $|z|+R+1$. For hardness, fix a machine for the given language or count. Take $w$ to record exactly its binary nondeterministic choices, rejecting missing or unused bits. Require acceptance within the machine's specified time bound. This gives exactly one accepted word per accepting computation. A uniform polynomial overhead in that time bound suffices for verification and the radius. Print a large enough polynomial radius in unary or singly exponential radius in binary. No extraneous word can be accepted. Without a bound the existence problem is computably enumerable complete by taking a program that accepts only the empty witness, precisely if a specified simulation halts.

Finally let $P,Q$ be [Cook–Reckhow proof systems](https://www.cs.utoronto.ca/~sacook/homepage/cook_reckhow.pdf), polynomial-time maps onto the tautologies. Use the check $P(w)=\varphi$ and similarly for $Q$. Write $b_P(\varphi)$ for the first positive radius at the corresponding counting launch. Then $P$ simulates $Q$ in the sense of polynomial proof lengths exactly when
$$
b_P(\varphi)\le \operatorname{poly}(b_Q(\varphi)+|\varphi|)
$$
on tautologies. This follows from the length formula and the polynomial bound on the output length of a proof system in terms of its input length. Likewise polynomial-time proof translation is equivalent to polynomial-time translation of explicit paths from the root to an accepting triangle, preserving the target formula. Use the unique simple path ending at the attachment vertex and list the triangle there. The prefix recovers $w$, and a proof gives that path with polynomially many polynomial-length vertex names. This distinguishes control of the shortest length from the task of finding a short proof.
