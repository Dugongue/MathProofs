# Decidable ambient hits and the halting degree

Let $U$ be a computable subset of $\mathbb N$. Tests $T_i$ are subsets of $U$ with uniformly decidable membership, computable Boolean operations and effective singleton codes. Suppose **nonemptiness of a test is decidable**. We impose no decision procedure for finiteness. For a computable selection $S\subseteq U$ let

$$
H_S=\{i:T_i\cap S\ne\varnothing\},\qquad A=\{T_i:i\in\mathbb N\}/\mathrm{Fin}.
$$

The quotient identifies sets with finite symmetric difference. Names in the quotient are test codes. Write $K$ for the halting set and $\mathbf 0'$ for its Turing degree.

## Theorem 1. A threshold without decidable finiteness

The following are equivalent.

1. Some computable selection has undecidable hits.
2. A computable selection has hit degree $\mathbf 0'$.
3. With oracle $K$ one can list infinitely many pairwise disjoint nonzero elements of $A$.

Consequently the spectrum always has a greatest degree, either zero or the halting degree. This asserts no classification of the intermediate degrees. In particular the conclusion about the greatest degree uses unrestricted computable selections.

**Proof.** Nonemptiness on a tail is decidable by subtracting the finite initial segment. Finiteness is therefore c.e., by searching for an empty tail, and decidable with $K$. Hit sets for computable selections are c.e. and therefore computable from $K$.

Given an undecidable hit set, greedily seek a test missed by $S$ with infinite remainder outside the finite union $V$ of the previously chosen tests. Start with $V$ empty. Each trial is decidable with $K$. Output that remainder and enlarge $V$. If the procedure stopped finding tests, hardcode the resulting $V$. On any query subtract $V$ and run two searches, one for a selected point and one for an empty tail. An empty tail permits exhaustive inspection below the cutoff. Every infinite remainder must meet $S$ by the stopping condition. This decides hits, a contradiction.

Conversely subtract earlier representatives from each term of the sequence in (3). The resulting $K$-computable sequence names genuinely disjoint infinite tests. Approximate its codes computably at stage $s$ by simulating each of the first $s+1$ oracle computations for $s$ steps with the stage approximation to $K$, using the empty test on timeout. Each fixed code stabilizes since its final computation uses finitely many answers.

At the beginning of stage $s$, membership below $s$ is settled. Keep a finite initial segment of installed rows. Each row $i$ records its guessed code and a reserved test $R_i$ contained in that guess. The reservations are disjoint, contain no previously selected point and each has a member at least $s$. Installations, including those later discarded, have individually recorded test codes. We also keep a finite set of **scheduled** future selected points, outside all current reservations.

* Cancel the suffix starting with the first changed guess, if any. For each canceled row schedule its least reserved point at least $s$. This guarantees a future hit on the entire old reservation.
* Extend the retained prefix toward length $s+1$ in order. From each guessed test remove the points below $s$, the scheduled points and the earlier current reservations. If the resulting test is empty stop extending. Otherwise install it as $R_i$. All these checks are decidable.
* Starting at the first row for which either $i$ has entered $K$ or $R_i$ has no member strictly above $s$, cancel the entire suffix by the same scheduling rule, with the following modification. Rows already known to be in $K$ must eventually stop causing repeated cancellations. For that purpose, at installation of a row already known positive, install an inert row with the current guessed code and empty reservation, without any availability check. Skip inert rows in this step and never schedule a point for them. The nonempty-reservation invariant concerns active rows only.
* Select $s$ if scheduled, remove it from the schedule and settle it negatively otherwise.

The scheduling rule never conflicts with an active reservation. Every scheduled point is eventually selected. An active row kept through the last step has a member at least $s+1$. All operations terminate, so membership is computable by replay through the requested stage.

Each fixed prefix eventually stays installed. Induct on the row index after stabilization of the earlier rows, its guess and its entry status. A positive row becomes inert. A negative row newly installed under these conditions has an infinite reservation, since the final guessed tests are disjoint and only finitely many additional points are removed. An older installation that survives until then either lasts forever or is replaced under these conditions. Thus a permanent negative row exists for each negative input. Its reservation never hits, since it excluded earlier selections and schedules and is protected thereafter. Every canceled active reservation hits. To decide $i\in K$, replay while watching for entry and ask $H_S$ about each active installation of row $i$. A negative answer certifies nonentry. Otherwise keep replaying until entry or the next installation. This terminates by stabilization. The implication from (2) to (1) follows by undecidability of $K$. $\square$

## Theorem 2. Presentation of periodic quotients

For every nontrivial countable Boolean algebra $B$ with operations and equality computable in $K$, there exists a unary deterministic logarithmic-space domain $U\subseteq\{3,4,\ldots\}$ such that

* nonemptiness of ultimately periodic tests restricted to $U$ is decidable,
* the quotient of these tests modulo finite sets is isomorphic to $B$ with $K$-computable translations of names in both directions.

Here an ultimately periodic test is given by a threshold, an initial truth table, a positive period and a table of accepted residues. The converse presentation bound is immediate from the c.e. finiteness test in Theorem 1.

**Proof.** List the elements of $B$ with oracle $K$ as $a_0,a_1,\ldots$, allowing repetitions. Build the finite partitions generated by successive elements. Label the unit by the empty string. When introducing $a_i$, split every current nonzero cell by $a_i$ and its complement, discarding zero pieces. If both survive, give the part inside $a_i$ bit 1 and the other bit 0. If just one survives, give it bit 0 regardless of which it is. Record which children lie in $a_i$. Thus **every existing cell has a zero child**. Finite descriptions of these successive refinement steps are uniformly computable in $K$.

Use a computable process with an ordered list of currently accepted refinement steps. At logical stage $s$ approximate the first $s$ steps by simulating the oracle procedure with a finite approximation to $K$ for $s$ steps, keeping only the longest initial sequence of completed, structurally valid refinements. Truncate the accepted list to its common prefix with this approximation and append the missing steps in order. Each true initial segment eventually remains forever by convergence on finite oracle computations. Every appended step receives a fresh coordinate, never reused even if the refinement later recurs.

We specify a clock to control space. Implement the process by a fixed ordinary machine emitting single events, a pop of the last step or a push of one completed refinement, with at most one event per transition. A push uses as coordinate the number of that transition, numbering from zero. Its full description must already be stored by the machine. The machine keeps the current list with coordinates. Binary time stamps may be supplied by an external counter at each event and copied during subsequent transitions before another event. After $n$ transitions the list and records occupy $O(n)$ bits if stored on ordinary tapes with at most a constant number of cells written per transition. Equivalently recover the coordinate list separately by keeping an $n$-bit vector of surviving push positions, clearing the largest on each pop. In this implementation the machine needs only refinement descriptions, with no time stamps.

Let $W_n$ be the binary words of length $n$ obtained by putting a current partition leaf's bits in the corresponding active coordinates and zeros elsewhere. Membership in $W_n$ uses $O(n)$ work bits by replay and inspection. For $m\ge n$, every prefix of length $n$ of a word in $W_m$ belongs to $W_n$. Indeed a push adds one new bit, an idle step adds a zero, and a pop replaces a discarded last bit by zero. The latter operation is legal precisely because every cell had a zero child. The sets of prefixes of any fixed length $r$ therefore decrease, eventually stabilizing. Their final list is exactly the leaf table for the surviving coordinates below $r$ padded with zeros. To see this, wait for each of the finitely many pushes in those positions that will ever be popped to disappear. Later refinements project onto all leaves. Oracle $K$ identifies these surviving coordinates by deciding whether each will ever be popped.


For $n\ge3$ let $M_n$ be the product of odd positive integers at most $n$. In band $n$ take precisely the numbers

$$
t=M_n(2^n+c),\quad 0\le c<2^n,\quad
(\operatorname{bit}_0(t),\ldots,\operatorname{bit}_{n-1}(t))\in W_n .
$$

Their union is $U$. Multiplication by an odd integer permutes residues modulo $2^n$, so every listed word occurs once in the band. The bands are disjoint and increasing by their bounds. On unary input $t$, search $3\le n\le\lfloor\log_2 t\rfloor$, computing band endpoints with saturation at $t+1$, checking divisibility and the indicated word. The arithmetic counters and replay use logarithmic space.

For a test of threshold $h$ and period $2^r d$ with $d$ odd, put $N=\max(3,h,r,d)$. In every band $n\ge N$ the length is divisible by $d$ and at least $h$. The low $r$ bits thus determine its residue, since two such lengths agreeing modulo $2^r$ differ by a multiple of $2^r d$. The decreasing prefix property implies that every residue occurring at or beyond band $N$ already occurs in band $N$. Consequently direct finite inspection through that band decides nonemptiness.

For the quotient, use instead the stabilized $r$-bit table. Send the test to the join of its accepting cells in $B$. Refinements preserve these joins. Taking common thresholds and multiples of periods verifies the Boolean operations. An accepting surviving cell yields infinitely many accepted lengths, one in each sufficiently late band. No accepting surviving cell means eventual emptiness. Thus the kernel is exactly the finite tests. To represent $a_i$ in reverse, find with $K$ the surviving push for step $i$ by searching for a push at that depth never popped. Read the child labels in its refinement description, and accept precisely the bit patterns for its children inside $a_i$ on those active coordinates. This is a periodic test by using a power of two beyond the last coordinate. Any given element is found in the enumeration by $K$-decidable equality. This proves surjectivity and the two translations. $\square$

## Corollary. Infinite quotient and trivial spectrum

There are two unary logspace domains with decidable ambient periodic hits and abstractly isomorphic infinite quotients, both the finite–cofinite algebra. In one, every computable selection has decidable hits. In the other, every c.e. degree occurs even for unary logspace selections.

**Proof.** We detail the relativized tree argument of [Cervelle, Gaudelier and Patey](https://doi.org/10.1017/jsl.2023.27) for the first domain. There is an infinite $K$-c.e. prefix-closed binary tree $T$ in which children occur in pairs, with one infinite path and no $K$-computable infinite antichain. Here are the details.

Identify strings with natural numbers by length and lexicographic order. For every $K$-oracle program $e$ define $B_e$ by putting $x$ in it automatically if either some computation through input $x$ diverges or no input beyond $x$ outputs 1. Otherwise include $x$ just when its output is 1. Each $B_e$ is infinite and every infinite $K$-computable set occurs. These predicates are uniformly decidable by the jump $K'$ of $K$, since convergence of a finite list and existence of a later output 1 are both search questions relative to $K$. Simulate using the $K$-enumeration of $K'$ through stage $s$, with timeout $s$ and default 0, to obtain $K$-computable approximations $g(e,x,s)$ converging pointwise.

Start with the root. At each stage $s$ start at $v$ equal to the root, and visit $e=0,\ldots,s$. Take the least $x<s$ with $g(e,x,s)=1$ whose string is absent from the current tree or extends $v$. If such a string exists and belongs to the tree, let $u$ be that string. Otherwise let $u=v$. Add both children of $u$ and pass $v=u0$ to the next visit. Depth increases at each visit.

Inductively the incoming node for each $e$ stabilizes to some $v_e$ whose cone contains cofinitely many tree nodes. This holds at the root. Only finitely many members of $B_e$ can be in the final tree outside that cone. Hence the least eligible member in the limit exists. Approximations to all smaller or equal codes stabilize, as does their tree membership. Thus the chosen string and outgoing node stabilize. Earlier visits then add no new nodes and all later visits extend the outgoing node. This proves the induction. Whenever $B_e\subseteq T$, a member of $B_e$ therefore has cofinite cone, excluding antichains. Every infinite cone in the tree contains an infinite $K$-computable subset by taking successively larger enumerated codes. Such a cone must consequently be cofinite. There cannot be two paths, and an infinite path exists by recursively choosing a child with infinitely many descendants.

Form a Boolean algebra with generators the cones of nodes, identifying each parent with the disjoint union of its children whenever split. More concretely use the finite leaves at each enumeration stage as partition cells and transport subsets forward by replacing split cells by both children. These maps are injective, so operations and equality on stage names are $K$-computable by passing to a common stage. An infinite disjoint sequence computable in $K$ would allow one to choose one leaf per nonempty named subset, giving a $K$-computable infinite sequence of pairwise incomparable nodes, whose increasing-code subsequence has $K$-computable range. This is impossible. The algebra is finite–cofinite on the terminal nodes. Each partition has exactly one cell on the path, all others have finite subtrees. There are infinitely many terminal nodes from the finite side branches. Every cell contains a terminal node, and each terminal singleton occurs. This proves the assertion about the abstract algebra. Apply Theorems 2 and 1.

For the second domain take all $s!+r!$ for $2\le r<s$. A periodic test is constant eventually in each fixed row $r$, and has a common constant value on all sufficiently large rows, because both factorials there are divisible by its period. The row $r$ is isolated by residue $r!$ modulo $(r+1)!$. Indeed a smaller outer index gives a sum below $r!$, equality of the outer index gives a sum strictly between $r!$ and $(r+1)!$, and a larger outer index leaves only the smaller factorial modulo $(r+1)!$. This proves the finite–cofinite quotient. For threshold $h$ and period $p$, checking outer indices up through $m=\max(3,h,p)$ and one large row at $s=m+1,r=m$ decides ambient hits.

Given a c.e. set $D$, select all even rows and those points in odd row $2x+3$ where $x$ has appeared by step $s$ of a fixed enumeration of $D$. Decode the unique outer factorial by $s!<t<(s+1)!$ and the smaller by subtraction, using capped arithmetic. Simulating $s$ steps takes $O(s)=O(\log t)$ space. Thus both domain and selection are unary logspace. The row queries compute $D$. In reverse check $s<m$ directly, then for $s\ge m,r<m$ ask $D$ only for accepting odd rows, accepting immediately for an accepting even row. For $r\ge m$ the zero residue is always realized by an even row. This proves equality of degrees. $\square$

## Context

The tree avoidance method above is inherited from the cited literature. Related presentation problems include [computable Stone spaces](https://doi.org/10.1016/j.apal.2023.103304) and [degree spectra of relations on Boolean algebras](https://www.math.uchicago.edu/~drh/Papers/Papers/boolean.pdf). Here the variables are computable selections in a fixed domain. The periodic case is a unary instance of [regular realizability](https://arxiv.org/abs/2311.15381). The extra requirements in the representation above are a unary logspace domain, decidable ambient nonemptiness and preservation of quotient names relative to the halting set.
