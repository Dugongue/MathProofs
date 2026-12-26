# Reversible cellular sources, local rewrites and exact block factors

## 1. The result

Let $F$ be a one-dimensional nearest-neighbour cellular automaton with finite alphabet $S$, specified by its local table. Fix a target map $\tau:T\to T$ on a finite alphabet, acting pointwise. A block map at length $N\ge1$ is a function $P:S^N\to T$ satisfying
$$
P((F^N x)_{[0,N-1]})=\tau(P(x_{[0,N-1]}))
$$
for every configuration $x\in S^{\mathbb Z}$. Thus both time and space use the same scale as in [Song and Grochow, Section II](https://arxiv.org/abs/2012.12153).

**Theorem.** Suppose $\tau$ has a fixed point and its set $C$ of periodic letters has at least two elements. The existence of a nonconstant block map is PSPACE-complete at a prescribed unary length, and computably enumerable complete when any length is allowed. Both statements hold even with the following promise.

* The source is reversible.
* In the negative case it is topologically mixing.
* In the positive case a block map onto $C$ exists at the required length, and the source has a nontrivial invariant clopen set.

In particular one may ask for an onto map if $\tau$ is a permutation. For reversible sources all block maps use only periodic letters, by taking arbitrarily long prehistories. Thus if there is only one periodic letter no nonconstant block map exists, and an onto map to the full alphabet is impossible whenever there is a transient letter.

We use the standard meaning of topological mixing. Given any two nonempty cylinders, there are configurations in the first sent into the second at every sufficiently large time. Such a source cannot have a nonconstant block map. Indeed one initial label would have to reach two distinct labels at the same large multiple of $N$.

[Lukkarila](https://www.oldcitypublishing.com/journals/jca-home/jca-issue-contents/jca-volume-5-number-3-2010/jca-5-3-p-241-272/) proved undecidability results for mixing, transitivity and sensitivity of reversible cellular automata. Here the positive alternative requires exact local observations at a common prescribed or existential block scale. Our construction uses three streams to schedule arbitrary finite reversible changes to stored words. We give the details for arbitrary supplied source alphabets.

## 2. Upper bounds

Enumeration suffices with no length bound, since three consecutive blocks determine the updated middle one. For prescribed length form the implicit directed graph on words with $u\to v$ when $v$ is a possible output in the middle from $u$. Edges are testable in polynomial space by enumerating outside blocks. Each edge imposes $P(v)=\tau(P(u))$.

Identify all pairs reached at equal path lengths from a common vertex, then take equivalence closure. Labels must agree on each class. Extending both paths by one shows arbitrary successors of an identified pair are identified. Hence the quotient is a function graph. Reachability from diagonal pairs in the synchronous square tests the initial relation, and connectivity then gives its closure. Both take polynomial space by the recursive midpoint test for paths of length bounded by the number of vertices. Recursion depth and vertex descriptions are polynomial in the input size. Enumerate least representatives to access the quotient.

Pin two vertices to distinct labels in all possible ways. Propagate them forward and test for consistency, iterating only up to repetition of a vertex-label pair. For each forced label at the end of a path of length $j$ require that label to lie in $\tau^j(T)$. Only $j\le |T|$ are needed since the images stabilize. Every cycle without a forced label must have length divisible by a cycle length of $\tau$. All tests use enumeration, with polynomial space counters. They suffice since the forced set is forward closed. Label the remaining cycles periodically, then extend back through trees. A vertex with longest incoming path of length $h$ has a successor already labelled from $\tau^{h+1}(T)$, so choose a preimage in $\tau^h(T)$. This also proves the upper bound with no promise. To require the image to cover $C$, pin one vertex per desired letter.

## 3. A reversible implementation of local rewrites

A rewrite is a transposition of two words of equal bounded length, applicable at any site of a data row. We take a finite list of such rules. Let $\phi$ be a fixed permutation on data symbols, applied at each site, of finite order $d$ and fixing a designated background symbol $o$. A finite row means a row equal to $o$ outside a finite set.

**Scheduling lemma.** If all finite data rows are connected by finite rewrite sequences, the following reversible cellular automaton is topologically mixing.

Give each site three control registers, with symbols blank or a rule name. At a site with three copies of the same nonblank name request that rule starting there. Suppress any request with another request within the maximum word length. Apply all remaining transpositions on the data, then apply $\phi$ everywhere. Advance the three control streams to the right at speeds $1,2,3$ respectively. This is reversible: undo the shifts, undo $\phi$, and repeat the same disjoint transpositions. Both the radius and the number of registers are bounded by constants for bounded rewrite length.

To prove the lemma specify initial and final cylinders at times $0$ and $L$, extending each to a finite row with blank controls outside its prescribed interval. Retain the specified control pulses and their trajectories. Each trajectory in stream $v$ has position $b+vt$. The initial pulses have fixed intercepts $b$ and the final pulses have intercepts $b=x-vL$ with fixed $x$.

There is a constant $K$ such that all triple coincidences among the initial pulses occur before time $K$ in the forward evolution, and those among the final pulses occur at or after $L-K$ when considering times up to $L$. This uses distinct speeds. Evolve the finite initial data forward $K$ steps with only initial pulses and the final data backward $K$ steps with only final pulses. The two resulting finite data rows are independent of $L$. Take $L>2K$.

Use data coordinates transformed at time $t$ by $\phi^{-t}$. With no requests these coordinates stay constant. At a time divisible by $d$ they undergo exactly the requested rewrites. The two required endpoint rows in these coordinates at $K$ and $L-K$ depend only on $L\bmod d$. For each residue fix a finite sequence of rewrites joining them, including the sites. It remains to schedule each step by three pulses meeting at its site $x_i$ and time $t_i$ with
$$
 K<t_1<\cdots<t_s<L-K,\qquad d\mid t_i .
$$
Keep these times sufficiently far from both ends that the new pulses lie outside the prescribed windows at times $0,L$.

Group the pulses by their origin, one group for the initial window, one for the final window and one per commanded rewrite. Exclude equal intercepts within one stream from different groups. Also exclude every mixed triple coincidence, regardless of names. Such a coincidence requires
$$
 b_1-2b_2+b_3=0.
$$
Each intercept has form $x-vt_i$, taking the endpoint times to be $0,L$. The coefficients of a given group's time are sums from $-1,4,-3$. No nonempty proper subsum vanishes. Thus each exclusion involving a command is a proper affine hyperplane in the command times. Exclusions involving only the two endpoint groups rule out at most finitely many $L$.

For every sufficiently large remaining $L$, choose times in disjoint ordered intervals of lengths proportional to $L$ within its middle third. A grid of multiples of $d$ in these intervals has order $L^s$, while each forbidden hyperplane contains at most $O(L^{s-1})$ choices by fixing all but one coordinate. For $s=0$ there are no command times to choose. This leaves precisely the intended single commands in the middle, without changing either endpoint evolution. The resulting orbit connects the cylinders and proves the lemma.

## 4. Constructing the rewrite rules

Use a deterministic one-tape machine on the half-line with a blank start at cell $1$. On success it returns home to a persistent accepting state. Use no accepting state otherwise. We construct bounded-length rewrites with the following properties.

* On nonacceptance every finite data row can be reduced to background.
* On acceptance a finite interval of work between delimiters can persist. For every fixed location and length, the presence of such a persistent interval is invariant under every rewrite in both directions.

First ignore the permutation $\phi$. Use background $q$, delimiters $L,R$ and work letters. In the following construction a forward move will always be included as a transposition between its local input and output patterns. A move reading other sites as guards includes them unchanged in both patterns. Thus the move may be used in either direction.

### Format and erasure

Require $L$ to have work immediately on the right, and $R$ to have work immediately on the left. Give each work letter a clock symbol in $\{l,r,H^+,H^-\}$. Check at each work site that both incident pairs are permitted in
$$
 L\, l^* H^\pm r^*\, R .
$$
This enforces exactly one head inside each correctly delimited interval: $l$ cannot be followed by $r$ or $R$, and the head can be followed only by $r$ or $R$. A site violating its check can be replaced by $q$ without changing its neighbours. In particular, a hole at a work site permits erasing the whole work run and its two delimiters. In a finite row where all checks pass, all nonbackground symbols belong to disjoint intervals of the displayed form. Delimiters make no outward checks.

### One directed move at the head

On an interval of $m\ge1$ work sites define a deterministic computation, each step a single local move. The head $H^+$ moves right leaving $l$, turning to $H^-$ in place at the right end. Similarly $H^-$ moves left leaving $r$, turning to $H^+$ at the left end. Each site stores one counter bit and current and scratch tape entries. A tape entry includes a tape symbol and optionally a machine head and state. The clock head carries a bit.

* On the rightward sweep write to scratch at the head site the result there of one ordinary machine step computed from the three current tape entries. Do not change the current tape. This uses the usual radius-one rule, with the old machine head and symbol determining every head transfer. Use the half-line left end, supply a blank beyond the right end, and lose the machine head permanently on an attempted right exit. Fix arbitrary total defaults on malformed inputs, with headless tapes remaining headless.
* On the same sweep increment the binary counter, least significant bit first on the left. Start with carry one. Write the exclusive or with the incoming carry and send the conjunction as the next carry. At the right turn retain the outgoing carry as an overflow flag.

* On the leftward sweep retain the overflow flag. At the head site, replace current by scratch if there was no overflow, or by the clean starting entry on overflow. The latter is blank except at the first site. Clear scratch. At the left turn initialize the new carry to one. On overflow at that turn require the **old current** entry at site one to have the accepting machine head. On failure replace the work site by $q$ instead of turning.

These moves include the writes at the turning sites. They read only a triple about the head, with the receiving site in that triple. In particular the tape never needs a simultaneous update. Every permitted move on a valid interval with no failure preserves its clock format. Use the corresponding rule only with the required head, receiving clock symbol or turning delimiter and the allowed neighbouring clock symbols. The case $m=1$ uses both turns without a head displacement.

Call a valid interval persistent when the directed computation never fails. In any infinite computation a complete increment with correct initial carry must eventually occur, followed within $2^m$ complete increments by overflow. A successful complete overflow sweep produces the clean initial clock and tape with counter zero. The next overflow tests the machine after exactly $2^m-1$ steps, since the last scratch update was discarded. A head leaving on the right cannot cause acceptance. Consequently persistence requires true machine success, and conversely a successful run taking at most $2^m-1$ steps and using at most $m$ sites gives persistence from the clean state.

### Why taking inverses is safe

In a persistent interval neither an erasure nor its reverse applies at an internal site or delimiter. The failure rule is also unavailable there in either direction. An ordinary clock move never changes a delimiter and cannot cross it. Backwards from a valid word the inverse of a head displacement still produces a valid clock: it replaces $lH^+$ by $H^+r$ or $H^-r$ by $lH^-$, and the inverse turns stay at an end. All data changes are allowed only by reversing the actual guarded local step. Thus inside a persistent interval any applicable inverse move gives a valid predecessor whose deterministic next step returns to that interval. It too is persistent. No exterior guard can change the computation, since every step reads only through the delimiters.

This proves persistence invariant in both directions, since all rules are involutions. On nonacceptance first erase violations in any finite row until none remain, reducing the nonbackground count at every erasure. In each remaining interval follow the directed moves until failure. Erase the resulting broken interval. This gives a finite path to background.

## 5. The reduction

Add a tag from $C$ to every site. The permutation $\phi$ advances the tags by $\sigma=\tau|_C$ and keeps the underlying symbols. Use as designated background $o$ the letter $q$ tagged by a fixed point $p$. Realize every rule above for every assignment of tags on its sites, leaving the tags unchanged. At a $q$ site allow all transpositions of tags. These extra rules do not change which intervals persist. On nonacceptance every finite row now reduces to $o$ everywhere by clearing the remaining tags. The scheduling lemma gives topological mixing.

On acceptance place a clean persistent interval at fixed coordinates. The event that those exact endpoints enclose a persistent interval is clopen, since only the finitely many letters of the interval are involved. It is nonempty and proper. Every time step preserves the event, since all simultaneous disjoint rewrites affecting it could be applied sequentially and the tag permutation does not affect the base symbols. On that event the tag at the left delimiter experiences exactly $\sigma$ at every step, since this delimiter is never $q$.

Group consecutive fine sites in packets of a fixed size $g$ at least the local radius. This is a topological conjugacy with a radius-one cellular automaton, preserving reversibility and mixing. For any $N$ large enough that the $gN$ fine sites of the observed block include the chosen interval, and satisfying $N\equiv1\pmod d$ for $d$ the order of $\sigma$, read the delimiter tag on the event and return $p$ off it. This maps onto $C$ since the initial tag is arbitrary. The event is invariant and $\sigma^N=\sigma$, proving the block equation.

For unrestricted length use a machine simulating any halting instance, returning home upon halting. Every successful computation fits the indicated time and space for some sufficiently large $m$. For prescribed length compile an input to any deterministic polynomial-space decider into a machine writing that input on blank tape before starting the decision procedure. Return home and accept only on positive instances. A polynomial bound on the cells used also gives an exponential bound $2^{s(n)}$ on the time, by counting configurations and allowing for initialization and return. Choose $m$ polynomial in the input size $n$, larger than the cell bound and $s(n)+1$. Choose $N\ge m+2$ congruent to one modulo $d$, still polynomial.

There are only polynomially many states in the compiled machine. The rewrite words have length at most three. The number of fields, control streams, and fine sites in a packet are absolute constants. Consequently the alphabet and the explicit nearest-neighbour table have polynomial size and can be constructed in polynomial time. This proves both reductions.

In particular, among reversible sources the existence of a nontrivial clopen invariant set is itself computably enumerable complete. For the upper bound, any clopen set is determined by a finite window by compactness. A spatial translate of that window lies in a sufficiently large observed block, and one-step invariance can be checked on its one-step light cone. For hardness, the same two cases give a nontrivial invariant set versus mixing.
